import Database from 'better-sqlite3';
import { UserMessageRecord } from '../../types/index.js';

export class UserMessagesRepository {
  constructor(private readonly db: Database.Database) {}

  get(userId: number): UserMessageRecord | null {
    const row = this.db
      .prepare('SELECT user_id, chat_id, message_id, updated_at FROM user_messages WHERE user_id = ?')
      .get(userId) as UserMessageRecord | undefined;
    return row ?? null;
  }

  set(userId: number, chatId: number, messageId: number): void {
    this.db
      .prepare(
        `INSERT INTO user_messages (user_id, chat_id, message_id, updated_at)
         VALUES (?, ?, ?, datetime('now'))
         ON CONFLICT(user_id) DO UPDATE SET
           chat_id = excluded.chat_id,
           message_id = excluded.message_id,
           updated_at = datetime('now')`
      )
      .run(userId, chatId, messageId);
  }
}
