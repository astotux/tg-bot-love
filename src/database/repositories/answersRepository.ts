import Database from 'better-sqlite3';
import { AnswerRecord } from '../../types/index.js';

export interface SaveAnswerResult {
  saved: boolean;
  alreadyExists: boolean;
  answer: AnswerRecord;
}

export class AnswersRepository {
  constructor(private readonly db: Database.Database) {}

  findAnswer(sessionId: number, questionId: number, userId: number): AnswerRecord | null {
    const row = this.db
      .prepare(
        `SELECT id, session_id, question_id, user_id, answer_text, created_at, updated_at
         FROM answers
         WHERE session_id = ? AND question_id = ? AND user_id = ?`
      )
      .get(sessionId, questionId, userId) as AnswerRecord | undefined;
    return row ?? null;
  }

  getAnswersForQuestion(sessionId: number, questionId: number): AnswerRecord[] {
    return this.db
      .prepare(
        `SELECT id, session_id, question_id, user_id, answer_text, created_at, updated_at
         FROM answers
         WHERE session_id = ? AND question_id = ?
         ORDER BY id ASC`
      )
      .all(sessionId, questionId) as AnswerRecord[];
  }

  /**
   * Saves a new answer atomically. Will NOT overwrite an existing answer unless allowOverwrite is true.
   */
  saveAnswer(
    sessionId: number,
    questionId: number,
    userId: number,
    answerText: string,
    allowOverwrite = false
  ): SaveAnswerResult {
    const tx = this.db.transaction(() => {
      const existing = this.findAnswer(sessionId, questionId, userId);
      if (existing && !allowOverwrite) {
        return { saved: false, alreadyExists: true, answer: existing };
      }

      if (existing && allowOverwrite) {
        this.db
          .prepare(
            `UPDATE answers
             SET answer_text = ?, updated_at = datetime('now')
             WHERE id = ?`
          )
          .run(answerText, existing.id);
        return {
          saved: true,
          alreadyExists: true,
          answer: this.findAnswer(sessionId, questionId, userId)!,
        };
      }

      this.db
        .prepare(
          `INSERT INTO answers (session_id, question_id, user_id, answer_text)
           VALUES (?, ?, ?, ?)`
        )
        .run(sessionId, questionId, userId, answerText);

      return {
        saved: true,
        alreadyExists: false,
        answer: this.findAnswer(sessionId, questionId, userId)!,
      };
    });

    return tx();
  }
}
