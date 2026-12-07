import Database from 'better-sqlite3';
import { GameHistoryRecord, QuestionLevel } from '../../types/index.js';

export interface CoupleStats {
  totalSessions: number;
  completedSessions: number;
  activeSessions: number;
  totalAnswers: number;
  totalQuestionsAnsweredTogether: number;
  levelDistribution: Record<QuestionLevel, number>;
}

export interface HistoryListItem {
  id: number;
  session_id: number;
  game_key: string;
  game_name: string;
  level: QuestionLevel | null;
  total_rounds: number;
  summary: string;
  completed_at: string;
}

export interface HistoryRoundDetail {
  round_number: number;
  question_id: number;
  question_text: string;
  level: QuestionLevel;
  status: 'active' | 'answered' | 'skipped';
  answers: Array<{
    user_id: number;
    display_name: string;
    answer_text: string;
  }>;
}

export class HistoryRepository {
  constructor(private readonly db: Database.Database) {}

  recordCompletedSession(sessionId: number, summary: string): GameHistoryRecord {
    this.db
      .prepare(
        `INSERT INTO game_history (session_id, summary)
         VALUES (?, ?)
         ON CONFLICT(session_id) DO UPDATE SET
           summary = excluded.summary,
           completed_at = datetime('now')`
      )
      .run(sessionId, summary);

    return this.db
      .prepare('SELECT id, session_id, summary, completed_at FROM game_history WHERE session_id = ?')
      .get(sessionId) as GameHistoryRecord;
  }

  getStats(user1Id: number, user2Id: number): CoupleStats {
    const sessionRow = this.db
      .prepare(
        `SELECT
           COUNT(*) as total,
           SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) as completed,
           SUM(CASE WHEN status IN ('selecting_level', 'active', 'paused') THEN 1 ELSE 0 END) as ongoing
         FROM sessions
         WHERE (user_1_id = ? AND user_2_id = ?) OR (user_1_id = ? AND user_2_id = ?)`
      )
      .get(user1Id, user2Id, user2Id, user1Id) as {
      total: number;
      completed: number | null;
      ongoing: number | null;
    };

    const answersRow = this.db
      .prepare(
        `SELECT COUNT(*) as total
         FROM answers a
         JOIN sessions s ON s.id = a.session_id
         WHERE (s.user_1_id = ? AND s.user_2_id = ?) OR (s.user_1_id = ? AND s.user_2_id = ?)`
      )
      .get(user1Id, user2Id, user2Id, user1Id) as { total: number };

    const mutualRow = this.db
      .prepare(
        `SELECT COUNT(*) as total
         FROM (
           SELECT a.session_id, a.question_id
           FROM answers a
           JOIN sessions s ON s.id = a.session_id
           WHERE (s.user_1_id = ? AND s.user_2_id = ?) OR (s.user_1_id = ? AND s.user_2_id = ?)
           GROUP BY a.session_id, a.question_id
           HAVING COUNT(DISTINCT a.user_id) >= 2
         )`
      )
      .get(user1Id, user2Id, user2Id, user1Id) as { total: number };

    const levelRows = this.db
      .prepare(
        `SELECT q.level as level, COUNT(DISTINCT sq.id) as cnt
         FROM session_questions sq
         JOIN sessions s ON s.id = sq.session_id
         JOIN questions q ON q.id = sq.question_id
         WHERE ((s.user_1_id = ? AND s.user_2_id = ?) OR (s.user_1_id = ? AND s.user_2_id = ?))
           AND sq.status = 'answered'
         GROUP BY q.level`
      )
      .all(user1Id, user2Id, user2Id, user1Id) as Array<{ level: QuestionLevel; cnt: number }>;

    const levelDistribution: Record<QuestionLevel, number> = {
      EASY: 0,
      MEDIUM: 0,
      HOT: 0,
    };
    for (const r of levelRows) {
      levelDistribution[r.level] = r.cnt;
    }

    return {
      totalSessions: sessionRow.total,
      completedSessions: sessionRow.completed ?? 0,
      activeSessions: sessionRow.ongoing ?? 0,
      totalAnswers: answersRow.total,
      totalQuestionsAnsweredTogether: mutualRow.total,
      levelDistribution,
    };
  }

  listCompletedHistory(
    user1Id: number,
    user2Id: number,
    limit = 10,
    offset = 0
  ): { items: HistoryListItem[]; total: number } {
    const countRow = this.db
      .prepare(
        `SELECT COUNT(*) as total
         FROM game_history gh
         JOIN sessions s ON s.id = gh.session_id
         WHERE (s.user_1_id = ? AND s.user_2_id = ?) OR (s.user_1_id = ? AND s.user_2_id = ?)`
      )
      .get(user1Id, user2Id, user2Id, user1Id) as { total: number };

    const items = this.db
      .prepare(
        `SELECT
           gh.id,
           gh.session_id,
           s.game_key,
           COALESCE(g.name, s.game_key) as game_name,
           s.level,
           s.current_round as total_rounds,
           gh.summary,
           gh.completed_at
         FROM game_history gh
         JOIN sessions s ON s.id = gh.session_id
         LEFT JOIN games g ON g.game_key = s.game_key
         WHERE (s.user_1_id = ? AND s.user_2_id = ?) OR (s.user_1_id = ? AND s.user_2_id = ?)
         ORDER BY gh.completed_at DESC, gh.id DESC
         LIMIT ? OFFSET ?`
      )
      .all(user1Id, user2Id, user2Id, user1Id, limit, offset) as HistoryListItem[];

    return { items, total: countRow.total };
  }

  getSessionRoundDetails(sessionId: number): HistoryRoundDetail[] {
    const rounds = this.db
      .prepare(
        `SELECT
           sq.round_number,
           sq.question_id,
           q.question_text,
           q.level,
           sq.status
         FROM session_questions sq
         JOIN questions q ON q.id = sq.question_id
         WHERE sq.session_id = ?
         ORDER BY sq.round_number ASC`
      )
      .all(sessionId) as Array<{
      round_number: number;
      question_id: number;
      question_text: string;
      level: QuestionLevel;
      status: 'active' | 'answered' | 'skipped';
    }>;

    const answersStmt = this.db.prepare(
      `SELECT a.user_id, COALESCE(u.display_name, CAST(a.user_id AS TEXT)) as display_name, a.answer_text
       FROM answers a
       LEFT JOIN users u ON u.telegram_id = a.user_id
       WHERE a.session_id = ? AND a.question_id = ?
       ORDER BY a.id ASC`
    );

    return rounds.map((round) => ({
      ...round,
      answers: answersStmt.all(sessionId, round.question_id) as Array<{
        user_id: number;
        display_name: string;
        answer_text: string;
      }>,
    }));
  }
}
