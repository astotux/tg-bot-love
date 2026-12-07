import Database from 'better-sqlite3';
import { GameRecord } from '../../types/index.js';

export class GamesRepository {
  constructor(private readonly db: Database.Database) {}

  upsertGame(gameKey: string, name: string, description: string, enabled = true): GameRecord {
    this.db
      .prepare(
        `INSERT INTO games (game_key, name, description, enabled)
         VALUES (?, ?, ?, ?)
         ON CONFLICT(game_key) DO UPDATE SET
           name = excluded.name,
           description = excluded.description`
      )
      .run(gameKey, name, description, enabled ? 1 : 0);

    return this.findByKey(gameKey)!;
  }

  findByKey(gameKey: string): GameRecord | null {
    const row = this.db
      .prepare('SELECT id, game_key, name, description, enabled FROM games WHERE game_key = ?')
      .get(gameKey) as GameRecord | undefined;
    return row ?? null;
  }

  getEnabledGames(): GameRecord[] {
    return this.db
      .prepare('SELECT id, game_key, name, description, enabled FROM games WHERE enabled = 1 ORDER BY id ASC')
      .all() as GameRecord[];
  }
}
