-- Migration 003: Group chat binding for two-person group play + optional auto-delete toggle

ALTER TABLE couples ADD COLUMN group_chat_id INTEGER;
ALTER TABLE couples ADD COLUMN group_message_id INTEGER;
ALTER TABLE couples ADD COLUMN auto_delete_group_answers INTEGER NOT NULL DEFAULT 0 CHECK (auto_delete_group_answers IN (0, 1));

CREATE INDEX IF NOT EXISTS idx_couples_group_chat ON couples(group_chat_id);

ALTER TABLE sessions ADD COLUMN group_chat_id INTEGER;
ALTER TABLE sessions ADD COLUMN group_message_id INTEGER;
