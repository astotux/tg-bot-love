-- Migration 004: Option to keep revealed answers in group chat history when advancing rounds

ALTER TABLE couples ADD COLUMN keep_group_reveals INTEGER NOT NULL DEFAULT 0 CHECK (keep_group_reveals IN (0, 1));
