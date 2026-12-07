-- Migration 001: Initial schema for Private Couple Telegram Bot

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  telegram_id INTEGER NOT NULL UNIQUE,
  display_name TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS games (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  game_key TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  enabled INTEGER NOT NULL DEFAULT 1 CHECK (enabled IN (0, 1))
);

CREATE TABLE IF NOT EXISTS questions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  game_key TEXT NOT NULL,
  level TEXT NOT NULL CHECK (level IN ('EASY', 'MEDIUM', 'HOT')),
  question_text TEXT NOT NULL,
  enabled INTEGER NOT NULL DEFAULT 1 CHECK (enabled IN (0, 1)),
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (game_key) REFERENCES games(game_key) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_questions_game_level_enabled
  ON questions(game_key, level, enabled);

CREATE TABLE IF NOT EXISTS sessions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  game_key TEXT NOT NULL,
  level TEXT CHECK (level IS NULL OR level IN ('EASY', 'MEDIUM', 'HOT')),
  user_1_id INTEGER NOT NULL,
  user_2_id INTEGER NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('selecting_level', 'active', 'paused', 'completed', 'cancelled')),
  current_round INTEGER NOT NULL DEFAULT 0,
  current_question_id INTEGER,
  chat_id INTEGER,
  message_id INTEGER,
  user_1_chat_id INTEGER,
  user_1_message_id INTEGER,
  user_2_chat_id INTEGER,
  user_2_message_id INTEGER,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (game_key) REFERENCES games(game_key),
  FOREIGN KEY (user_1_id) REFERENCES users(telegram_id),
  FOREIGN KEY (user_2_id) REFERENCES users(telegram_id),
  FOREIGN KEY (current_question_id) REFERENCES questions(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_sessions_status ON sessions(status);
CREATE INDEX IF NOT EXISTS idx_sessions_game_key ON sessions(game_key);

CREATE TABLE IF NOT EXISTS session_questions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  session_id INTEGER NOT NULL,
  question_id INTEGER NOT NULL,
  round_number INTEGER NOT NULL,
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'answered', 'skipped')),
  FOREIGN KEY (session_id) REFERENCES sessions(id) ON DELETE CASCADE,
  FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE,
  UNIQUE (session_id, question_id)
);

CREATE INDEX IF NOT EXISTS idx_session_questions_session_round
  ON session_questions(session_id, round_number);

CREATE TABLE IF NOT EXISTS answers (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  session_id INTEGER NOT NULL,
  question_id INTEGER NOT NULL,
  user_id INTEGER NOT NULL,
  answer_text TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (session_id) REFERENCES sessions(id) ON DELETE CASCADE,
  FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(telegram_id),
  UNIQUE (session_id, question_id, user_id)
);

CREATE INDEX IF NOT EXISTS idx_answers_session_question
  ON answers(session_id, question_id);
CREATE INDEX IF NOT EXISTS idx_answers_user
  ON answers(user_id);

CREATE TABLE IF NOT EXISTS user_states (
  user_id INTEGER PRIMARY KEY,
  session_id INTEGER,
  state TEXT NOT NULL DEFAULT 'idle',
  payload TEXT,
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (user_id) REFERENCES users(telegram_id) ON DELETE CASCADE,
  FOREIGN KEY (session_id) REFERENCES sessions(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS user_messages (
  user_id INTEGER PRIMARY KEY,
  chat_id INTEGER NOT NULL,
  message_id INTEGER NOT NULL,
  updated_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (user_id) REFERENCES users(telegram_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS game_history (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  session_id INTEGER NOT NULL UNIQUE,
  summary TEXT NOT NULL,
  completed_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (session_id) REFERENCES sessions(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_game_history_completed
  ON game_history(completed_at DESC);
