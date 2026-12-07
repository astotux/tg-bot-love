-- Migration 005: Online vs In-person play mode setting

ALTER TABLE couples ADD COLUMN play_mode TEXT NOT NULL DEFAULT 'online' CHECK (play_mode IN ('online', 'in_person'));
ALTER TABLE couples ADD COLUMN play_mode_configured INTEGER NOT NULL DEFAULT 0 CHECK (play_mode_configured IN (0, 1));

ALTER TABLE sessions ADD COLUMN play_mode TEXT NOT NULL DEFAULT 'online' CHECK (play_mode IN ('online', 'in_person'));
