import Database from 'better-sqlite3';
import { QuestionLevel, QuestionRecord } from '../../types/index.js';

export interface LevelQuestionCount {
  level: QuestionLevel;
  count: number;
}

export class QuestionsRepository {
  constructor(private readonly db: Database.Database) {}

  findById(id: number): QuestionRecord | null {
    const row = this.db
      .prepare(
        'SELECT id, game_key, level, question_text, enabled, created_at FROM questions WHERE id = ?'
      )
      .get(id) as QuestionRecord | undefined;
    return row ?? null;
  }

  countByLevel(gameKey: string): Record<QuestionLevel, number> {
    const rows = this.db
      .prepare(
        `SELECT level, COUNT(*) as count
         FROM questions
         WHERE game_key = ? AND enabled = 1
         GROUP BY level`
      )
      .all(gameKey) as LevelQuestionCount[];

    const counts: Record<QuestionLevel, number> = {
      EASY: 0,
      MEDIUM: 0,
      HOT: 0,
    };
    for (const row of rows) {
      counts[row.level] = row.count;
    }
    return counts;
  }

  pickRandomUnusedQuestion(
    gameKey: string,
    level: QuestionLevel,
    sessionId: number
  ): QuestionRecord | null {
    const row = this.db
      .prepare(
        `SELECT q.id, q.game_key, q.level, q.question_text, q.enabled, q.created_at
         FROM questions q
         WHERE q.game_key = ?
           AND q.level = ?
           AND q.enabled = 1
           AND NOT EXISTS (
             SELECT 1 FROM session_questions sq
             WHERE sq.session_id = ? AND sq.question_id = q.id
           )
         ORDER BY RANDOM()
         LIMIT 1`
      )
      .get(gameKey, level, sessionId) as QuestionRecord | undefined;

    return row ?? null;
  }

  insertQuestion(
    gameKey: string,
    level: QuestionLevel,
    questionText: string,
    enabled = true
  ): number {
    const result = this.db
      .prepare(
        `INSERT INTO questions (game_key, level, question_text, enabled)
         VALUES (?, ?, ?, ?)`
      )
      .run(gameKey, level, questionText, enabled ? 1 : 0);
    return Number(result.lastInsertRowid);
  }

  insertManyIfNotExists(
    items: Array<{ gameKey: string; level: QuestionLevel; questionText: string; enabled?: boolean }>
  ): { inserted: number; skipped: number } {
    let inserted = 0;
    let skipped = 0;

    const findExisting = this.db.prepare(
      'SELECT id FROM questions WHERE game_key = ? AND level = ? AND question_text = ?'
    );
    const insertStmt = this.db.prepare(
      'INSERT INTO questions (game_key, level, question_text, enabled) VALUES (?, ?, ?, ?)'
    );

    const tx = this.db.transaction(() => {
      for (const item of items) {
        const existing = findExisting.get(item.gameKey, item.level, item.questionText);
        if (existing) {
          skipped += 1;
          continue;
        }
        insertStmt.run(
          item.gameKey,
          item.level,
          item.questionText,
          item.enabled === false ? 0 : 1
        );
        inserted += 1;
      }
    });

    tx();
    return { inserted, skipped };
  }
}
