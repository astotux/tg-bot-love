import Database from 'better-sqlite3';
import {
  PlayMode,
  QuestionLevel,
  SessionQuestionRecord,
  SessionRecord,
  SessionStatus,
} from '../../types/index.js';

const ACTIVE_STATUSES: SessionStatus[] = ['selecting_level', 'active', 'paused'];

export class SessionsRepository {
  constructor(private readonly db: Database.Database) {}

  findById(sessionId: number): SessionRecord | null {
    const row = this.db
      .prepare('SELECT * FROM sessions WHERE id = ?')
      .get(sessionId) as SessionRecord | undefined;
    return row ?? null;
  }

  /**
   * Returns the single ongoing session (selecting_level | active | paused) for the couple, if any.
   */
  findOngoingSession(user1Id: number, user2Id: number, coupleId?: number): SessionRecord | null {
    if (coupleId !== undefined) {
      const byCouple = this.db
        .prepare(
          `SELECT * FROM sessions
           WHERE status IN ('selecting_level', 'active', 'paused')
             AND couple_id = ?
           ORDER BY id DESC
           LIMIT 1`
        )
        .get(coupleId) as SessionRecord | undefined;
      if (byCouple) return byCouple;
    }

    const row = this.db
      .prepare(
        `SELECT * FROM sessions
         WHERE status IN ('selecting_level', 'active', 'paused')
           AND ((user_1_id = ? AND user_2_id = ?) OR (user_1_id = ? AND user_2_id = ?))
         ORDER BY id DESC
         LIMIT 1`
      )
      .get(user1Id, user2Id, user2Id, user1Id) as SessionRecord | undefined;
    return row ?? null;
  }

  isUserInSession(session: SessionRecord, telegramId: number): boolean {
    return session.user_1_id === telegramId || session.user_2_id === telegramId;
  }

  /**
   * Creates a new session if no ongoing session exists. If one already exists, returns it.
   */
  createOrGetOngoing(
    gameKey: string,
    user1Id: number,
    user2Id: number,
    initialStatus: SessionStatus = 'selecting_level',
    coupleId?: number,
    groupChatId?: number | null
  ): { session: SessionRecord; created: boolean } {
    const tx = this.db.transaction(() => {
      const coupleRow = this.db
        .prepare(
          `SELECT id, play_mode FROM couples
           WHERE status = 'active'
             AND ((user_1_id = ? AND user_2_id = ?) OR (user_1_id = ? AND user_2_id = ?))
           ORDER BY id DESC LIMIT 1`
        )
        .get(user1Id, user2Id, user2Id, user1Id) as
        | { id: number; play_mode: PlayMode }
        | undefined;

      const resolvedCoupleId = coupleId ?? coupleRow?.id ?? null;
      const playMode: PlayMode = coupleRow?.play_mode ?? 'online';

      const existing = this.findOngoingSession(user1Id, user2Id, resolvedCoupleId ?? undefined);
      if (existing && ACTIVE_STATUSES.includes(existing.status)) {
        return { session: existing, created: false };
      }

      const result = this.db
        .prepare(
          `INSERT INTO sessions (couple_id, game_key, level, play_mode, user_1_id, user_2_id, status, current_round, group_chat_id)
           VALUES (?, ?, NULL, ?, ?, ?, ?, 0, ?)`
        )
        .run(
          resolvedCoupleId,
          gameKey,
          playMode,
          user1Id,
          user2Id,
          initialStatus,
          groupChatId ?? null
        );

      const createdSession = this.findById(Number(result.lastInsertRowid))!;
      return { session: createdSession, created: true };
    });

    return tx();
  }

  updateGroupMessageAnchor(sessionId: number, groupChatId: number, messageId: number): void {
    this.db
      .prepare(
        `UPDATE sessions
         SET group_chat_id = ?,
             group_message_id = ?,
             updated_at = datetime('now')
         WHERE id = ?`
      )
      .run(groupChatId, messageId, sessionId);
  }

  updateInlineMessageAnchor(sessionId: number, inlineMessageId: string): void {
    this.db
      .prepare(
        `UPDATE sessions
         SET inline_message_id = ?,
             updated_at = datetime('now')
         WHERE id = ?`
      )
      .run(inlineMessageId, sessionId);
  }

  updateMessageAnchor(
    sessionId: number,
    userId: number,
    chatId: number,
    messageId: number
  ): void {
    const session = this.findById(sessionId);
    if (!session) return;

    if (session.user_1_id === userId) {
      this.db
        .prepare(
          `UPDATE sessions
           SET user_1_chat_id = ?,
               user_1_message_id = ?,
               chat_id = COALESCE(chat_id, ?),
               message_id = COALESCE(message_id, ?),
               updated_at = datetime('now')
           WHERE id = ?`
        )
        .run(chatId, messageId, chatId, messageId, sessionId);
    } else if (session.user_2_id === userId) {
      this.db
        .prepare(
          `UPDATE sessions
           SET user_2_chat_id = ?,
               user_2_message_id = ?,
               chat_id = COALESCE(chat_id, ?),
               message_id = COALESCE(message_id, ?),
               updated_at = datetime('now')
           WHERE id = ?`
        )
        .run(chatId, messageId, chatId, messageId, sessionId);
    }
  }

  setLevelAndFirstRound(
    sessionId: number,
    level: QuestionLevel,
    questionId: number
  ): SessionRecord {
    const tx = this.db.transaction(() => {
      this.db
        .prepare(
          `UPDATE sessions
           SET level = ?,
               status = 'active',
               current_round = 1,
               current_question_id = ?,
               updated_at = datetime('now')
           WHERE id = ?`
        )
        .run(level, questionId, sessionId);

      this.db
        .prepare(
          `INSERT OR IGNORE INTO session_questions (session_id, question_id, round_number, status)
           VALUES (?, ?, 1, 'active')`
        )
        .run(sessionId, questionId);

      return this.findById(sessionId)!;
    });

    return tx();
  }

  advanceToNextRound(sessionId: number, questionId: number): SessionRecord {
    const tx = this.db.transaction(() => {
      const session = this.findById(sessionId);
      if (!session) {
        throw new Error(`Session ${sessionId} not found`);
      }

      if (session.current_question_id !== null) {
        this.db
          .prepare(
            `UPDATE session_questions
             SET status = CASE WHEN status = 'active' THEN 'answered' ELSE status END
             WHERE session_id = ? AND question_id = ?`
          )
          .run(sessionId, session.current_question_id);
      }

      const nextRound = session.current_round + 1;

      this.db
        .prepare(
          `UPDATE sessions
           SET current_round = ?,
               current_question_id = ?,
               status = 'active',
               updated_at = datetime('now')
           WHERE id = ?`
        )
        .run(nextRound, questionId, sessionId);

      this.db
        .prepare(
          `INSERT INTO session_questions (session_id, question_id, round_number, status)
           VALUES (?, ?, ?, 'active')`
        )
        .run(sessionId, questionId, nextRound);

      return this.findById(sessionId)!;
    });

    return tx();
  }

  startTurnBasedLevel(sessionId: number, level: QuestionLevel): SessionRecord {
    this.db
      .prepare(
        `UPDATE sessions
         SET level = ?,
             status = 'active',
             current_round = 1,
             current_question_id = NULL,
             updated_at = datetime('now')
         WHERE id = ?`
      )
      .run(level, sessionId);
    return this.findById(sessionId)!;
  }

  assignTurnQuestion(sessionId: number, questionId: number): SessionRecord {
    const tx = this.db.transaction(() => {
      const session = this.findById(sessionId);
      if (!session) throw new Error(`Session ${sessionId} not found`);

      this.db
        .prepare(
          `UPDATE sessions
           SET current_question_id = ?,
               status = 'active',
               updated_at = datetime('now')
           WHERE id = ?`
        )
        .run(questionId, sessionId);

      this.db
        .prepare(
          `INSERT OR IGNORE INTO session_questions (session_id, question_id, round_number, status)
           VALUES (?, ?, ?, 'active')`
        )
        .run(sessionId, questionId, session.current_round);

      return this.findById(sessionId)!;
    });

    return tx();
  }

  replaceTurnQuestion(sessionId: number, newQuestionId: number): SessionRecord {
    const tx = this.db.transaction(() => {
      const session = this.findById(sessionId);
      if (!session) throw new Error(`Session ${sessionId} not found`);

      if (session.current_question_id !== null) {
        this.db
          .prepare(
            `UPDATE session_questions
             SET status = 'skipped'
             WHERE session_id = ? AND question_id = ?`
          )
          .run(sessionId, session.current_question_id);
      }

      this.db
        .prepare(
          `UPDATE sessions
           SET current_question_id = ?,
               updated_at = datetime('now')
           WHERE id = ?`
        )
        .run(newQuestionId, sessionId);

      this.db
        .prepare(
          `INSERT OR IGNORE INTO session_questions (session_id, question_id, round_number, status)
           VALUES (?, ?, ?, 'active')`
        )
        .run(sessionId, newQuestionId, session.current_round);

      return this.findById(sessionId)!;
    });

    return tx();
  }

  advanceTurn(sessionId: number, markSkipped: boolean): SessionRecord {
    const tx = this.db.transaction(() => {
      const session = this.findById(sessionId);
      if (!session) throw new Error(`Session ${sessionId} not found`);

      if (session.current_question_id !== null) {
        this.db
          .prepare(
            `UPDATE session_questions
             SET status = ?
             WHERE session_id = ? AND question_id = ?`
          )
          .run(markSkipped ? 'skipped' : 'answered', sessionId, session.current_question_id);
      }

      const nextRound = session.current_round + 1;
      this.db
        .prepare(
          `UPDATE sessions
           SET current_round = ?,
               current_question_id = NULL,
               status = 'active',
               updated_at = datetime('now')
           WHERE id = ?`
        )
        .run(nextRound, sessionId);

      return this.findById(sessionId)!;
    });

    return tx();
  }

  markCurrentQuestionSkipped(sessionId: number): void {
    const session = this.findById(sessionId);
    if (!session || session.current_question_id === null) return;

    this.db
      .prepare(
        `UPDATE session_questions
         SET status = 'skipped'
         WHERE session_id = ? AND question_id = ?`
      )
      .run(sessionId, session.current_question_id);
  }

  markCurrentQuestionAnswered(sessionId: number, questionId: number): void {
    this.db
      .prepare(
        `UPDATE session_questions
         SET status = 'answered'
         WHERE session_id = ? AND question_id = ?`
      )
      .run(sessionId, questionId);
  }

  setStatus(sessionId: number, status: SessionStatus): SessionRecord | null {
    this.db
      .prepare(
        `UPDATE sessions
         SET status = ?,
             updated_at = datetime('now')
         WHERE id = ?`
      )
      .run(status, sessionId);
    return this.findById(sessionId);
  }

  resetUsedQuestionsForNewCycle(sessionId: number): void {
    // Only delete skipped entries or reset by clearing session_questions?
    // Wait: answers reference question_id, not session_questions!
    // However, keeping answers intact while clearing session_questions allows replaying questions
    // without losing historical answers if desired, OR better: start a fresh session cleanly!
    // We'll support starting a new session for a new cycle, and keep this helper if needed.
    this.db.prepare('DELETE FROM session_questions WHERE session_id = ?').run(sessionId);
  }

  getSessionQuestions(sessionId: number): SessionQuestionRecord[] {
    return this.db
      .prepare(
        `SELECT id, session_id, question_id, round_number, status
         FROM session_questions
         WHERE session_id = ?
         ORDER BY round_number ASC`
      )
      .all(sessionId) as SessionQuestionRecord[];
  }
}
