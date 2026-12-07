import Database from 'better-sqlite3';
import { UserRecord } from '../../types/index.js';

export class UsersRepository {
  constructor(private readonly db: Database.Database) {}

  upsertUser(telegramId: number, defaultDisplayName: string): UserRecord {
    const existing = this.findByTelegramId(telegramId);
    if (existing) {
      return existing;
    }
    this.db
      .prepare('INSERT INTO users (telegram_id, display_name) VALUES (?, ?)')
      .run(telegramId, defaultDisplayName);
    return this.findByTelegramId(telegramId)!;
  }

  findByTelegramId(telegramId: number): UserRecord | null {
    const row = this.db
      .prepare('SELECT id, telegram_id, display_name, created_at FROM users WHERE telegram_id = ?')
      .get(telegramId) as UserRecord | undefined;
    return row ?? null;
  }

  updateDisplayName(telegramId: number, displayName: string): void {
    this.db
      .prepare('UPDATE users SET display_name = ? WHERE telegram_id = ?')
      .run(displayName, telegramId);
  }

  getAll(): UserRecord[] {
    return this.db
      .prepare('SELECT id, telegram_id, display_name, created_at FROM users ORDER BY id ASC')
      .all() as UserRecord[];
  }
}
