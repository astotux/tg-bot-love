-- Migration 006: Inline mode support (via @bot in private couple chats)

ALTER TABLE couples ADD COLUMN inline_message_id TEXT;
ALTER TABLE sessions ADD COLUMN inline_message_id TEXT;

CREATE INDEX IF NOT EXISTS idx_couples_inline_msg ON couples(inline_message_id);
