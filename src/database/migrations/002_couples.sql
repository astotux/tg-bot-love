-- Migration 002: Dynamic couple pairing with 6-char invite codes and multi-couple isolation

CREATE TABLE IF NOT EXISTS couples (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_1_id INTEGER NOT NULL,
  user_2_id INTEGER,
  invite_code TEXT UNIQUE,
  status TEXT NOT NULL CHECK (status IN ('pending', 'active', 'unpaired')),
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (user_1_id) REFERENCES users(telegram_id),
  FOREIGN KEY (user_2_id) REFERENCES users(telegram_id)
);

CREATE INDEX IF NOT EXISTS idx_couples_users ON couples(user_1_id, user_2_id, status);
CREATE INDEX IF NOT EXISTS idx_couples_invite_code ON couples(invite_code);

ALTER TABLE sessions ADD COLUMN couple_id INTEGER REFERENCES couples(id);

CREATE INDEX IF NOT EXISTS idx_sessions_couple_status ON sessions(couple_id, status);
