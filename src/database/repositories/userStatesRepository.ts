import Database from 'better-sqlite3';
import { UserStateRecord, UserStateType } from '../../types/index.js';

export class UserStatesRepository {
  constructor(private readonly db: Database.Database) {}

  get(userId: number): UserStateRecord | null {
    const row = this.db
      .prepare('SELECT user_id, session_id, state, payload, updated_at FROM user_states WHERE user_id = ?')
      .get(userId) as UserStateRecord | undefined;
    return row ?? null;
  }

  set(
    userId: number,
    state: UserStateType,
    sessionId: number | null = null,
    payload: string | null = null
  ): void {
    this.db
      .prepare(
        `INSERT INTO user_states (user_id, session_id, state, payload, updated_at)
         VALUES (?, ?, ?, ?, datetime('now'))
         ON CONFLICT(user_id) DO UPDATE SET
           session_id = excluded.session_id,
           state = excluded.state,
           payload = excluded.payload,
           updated_at = datetime('now')`
      )
      .run(userId, sessionId, state, payload);
  }

  clear(userId: number): void {
    this.set(userId, 'idle', null, null);
  }

  clearForSession(sessionId: number): void {
    this.db
      .prepare(
        `UPDATE user_states
         SET state = 'idle', session_id = NULL, payload = NULL, updated_at = datetime('now')
         WHERE session_id = ?`
      )
      .run(sessionId);
  }
}
