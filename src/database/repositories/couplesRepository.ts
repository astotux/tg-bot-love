import crypto from 'crypto';
import Database from 'better-sqlite3';
import { CoupleRecord, PlayMode } from '../../types/index.js';

const CODE_ALPHABET = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
const CODE_LENGTH = 6;

function generateCode(): string {
  const bytes = crypto.randomBytes(CODE_LENGTH);
  let code = '';
  for (let i = 0; i < CODE_LENGTH; i++) {
    code += CODE_ALPHABET[bytes[i] % CODE_ALPHABET.length];
  }
  return code;
}

export type JoinCoupleResult =
  | { ok: true; couple: CoupleRecord }
  | {
      ok: false;
      reason: 'invalid_code' | 'self_invite' | 'already_in_couple' | 'group_taken_by_other';
    };

export class CouplesRepository {
  constructor(private readonly db: Database.Database) {}

  findById(coupleId: number): CoupleRecord | null {
    const row = this.db
      .prepare('SELECT * FROM couples WHERE id = ?')
      .get(coupleId) as CoupleRecord | undefined;
    return row ?? null;
  }

  findActiveCoupleForUser(telegramId: number): CoupleRecord | null {
    const row = this.db
      .prepare(
        `SELECT * FROM couples
         WHERE status = 'active'
           AND (user_1_id = ? OR user_2_id = ?)
         ORDER BY id DESC
         LIMIT 1`
      )
      .get(telegramId, telegramId) as CoupleRecord | undefined;
    return row ?? null;
  }

  findActiveByGroupChatId(groupChatId: number): CoupleRecord | null {
    const row = this.db
      .prepare(
        `SELECT * FROM couples
         WHERE status = 'active' AND group_chat_id = ?
         ORDER BY id DESC
         LIMIT 1`
      )
      .get(groupChatId) as CoupleRecord | undefined;
    return row ?? null;
  }

  findActiveByInlineMessageId(inlineMessageId: string): CoupleRecord | null {
    const row = this.db
      .prepare(
        `SELECT * FROM couples
         WHERE status = 'active' AND inline_message_id = ?
         ORDER BY id DESC
         LIMIT 1`
      )
      .get(inlineMessageId) as CoupleRecord | undefined;
    return row ?? null;
  }

  findPendingInviteByCreator(telegramId: number): CoupleRecord | null {
    const row = this.db
      .prepare(
        `SELECT * FROM couples
         WHERE status = 'pending' AND user_1_id = ?
         ORDER BY id DESC
         LIMIT 1`
      )
      .get(telegramId) as CoupleRecord | undefined;
    return row ?? null;
  }

  createOrRefreshInvite(
    creatorTelegramId: number,
    regenerate = false,
    groupChatId?: number
  ):
    | { ok: true; couple: CoupleRecord }
    | { ok: false; reason: 'already_in_couple' | 'group_taken_by_other' } {
    const tx = this.db.transaction(() => {
      const active = this.findActiveCoupleForUser(creatorTelegramId);
      if (active) {
        return { ok: false as const, reason: 'already_in_couple' as const };
      }

      if (groupChatId !== undefined) {
        const existingGroupCouple = this.findActiveByGroupChatId(groupChatId);
        if (existingGroupCouple) {
          return { ok: false as const, reason: 'group_taken_by_other' as const };
        }
      }

      const existingPending = this.findPendingInviteByCreator(creatorTelegramId);
      if (existingPending && !regenerate && existingPending.invite_code) {
        if (groupChatId !== undefined && existingPending.group_chat_id !== groupChatId) {
          this.db
            .prepare(
              `UPDATE couples SET group_chat_id = ?, updated_at = datetime('now') WHERE id = ?`
            )
            .run(groupChatId, existingPending.id);
          return { ok: true as const, couple: this.findById(existingPending.id)! };
        }
        return { ok: true as const, couple: existingPending };
      }

      let code = generateCode();
      for (let attempt = 0; attempt < 10; attempt++) {
        const collision = this.db
          .prepare('SELECT id FROM couples WHERE invite_code = ?')
          .get(code);
        if (!collision) break;
        code = generateCode();
      }

      if (existingPending) {
        this.db
          .prepare(
            `UPDATE couples
             SET invite_code = ?,
                 group_chat_id = COALESCE(?, group_chat_id),
                 updated_at = datetime('now')
             WHERE id = ?`
          )
          .run(code, groupChatId ?? null, existingPending.id);
        return { ok: true as const, couple: this.findById(existingPending.id)! };
      }

      const res = this.db
        .prepare(
          `INSERT INTO couples (user_1_id, user_2_id, invite_code, status, group_chat_id)
           VALUES (?, NULL, ?, 'pending', ?)`
        )
        .run(creatorTelegramId, code, groupChatId ?? null);

      return { ok: true as const, couple: this.findById(Number(res.lastInsertRowid))! };
    });

    return tx();
  }

  cancelPendingInvite(creatorTelegramId: number): void {
    this.db
      .prepare(
        `UPDATE couples
         SET status = 'unpaired', invite_code = NULL, group_chat_id = NULL, group_message_id = NULL, updated_at = datetime('now')
         WHERE status = 'pending' AND user_1_id = ?`
      )
      .run(creatorTelegramId);
  }

  joinByInviteCode(
    joinerTelegramId: number,
    rawCode: string,
    groupChatId?: number
  ): JoinCoupleResult {
    const code = rawCode.trim().toUpperCase();
    if (!/^[A-Z0-9]{6}$/.test(code)) {
      return { ok: false, reason: 'invalid_code' };
    }

    const tx = this.db.transaction((): JoinCoupleResult => {
      const existingActive = this.findActiveCoupleForUser(joinerTelegramId);
      if (existingActive) {
        return { ok: false, reason: 'already_in_couple' };
      }

      const invite = this.db
        .prepare(`SELECT * FROM couples WHERE invite_code = ? AND status = 'pending'`)
        .get(code) as CoupleRecord | undefined;

      if (!invite) {
        return { ok: false, reason: 'invalid_code' };
      }

      if (invite.user_1_id === joinerTelegramId) {
        return { ok: false, reason: 'self_invite' };
      }

      const creatorActive = this.findActiveCoupleForUser(invite.user_1_id);
      if (creatorActive) {
        return { ok: false, reason: 'invalid_code' };
      }

      const targetGroupId = groupChatId ?? invite.group_chat_id ?? null;
      if (targetGroupId !== null) {
        const groupOwner = this.findActiveByGroupChatId(targetGroupId);
        if (groupOwner) {
          return { ok: false, reason: 'group_taken_by_other' };
        }
      }

      // Cancel any pending invite that the joiner might have created previously
      this.cancelPendingInvite(joinerTelegramId);

      // Pair them and consume the invite code (single-use)
      this.db
        .prepare(
          `UPDATE couples
           SET user_2_id = ?,
               status = 'active',
               invite_code = NULL,
               group_chat_id = COALESCE(?, group_chat_id),
               updated_at = datetime('now')
           WHERE id = ?`
        )
        .run(joinerTelegramId, targetGroupId, invite.id);

      return { ok: true, couple: this.findById(invite.id)! };
    });

    return tx();
  }

  bindGroupChat(
    coupleId: number,
    groupChatId: number
  ): { ok: true; couple: CoupleRecord } | { ok: false; reason: 'group_taken_by_other' } {
    const tx = this.db.transaction(() => {
      const existingOwner = this.findActiveByGroupChatId(groupChatId);
      if (existingOwner && existingOwner.id !== coupleId) {
        return { ok: false as const, reason: 'group_taken_by_other' as const };
      }

      const current = this.findById(coupleId)!;
      const keepMessageId = current.group_chat_id === groupChatId ? current.group_message_id : null;

      this.db
        .prepare(
          `UPDATE couples
           SET group_chat_id = ?,
               group_message_id = ?,
               updated_at = datetime('now')
           WHERE id = ?`
        )
        .run(groupChatId, keepMessageId, coupleId);

      return { ok: true as const, couple: this.findById(coupleId)! };
    });

    return tx();
  }

  unbindGroupChat(coupleId: number): CoupleRecord | null {
    this.db
      .prepare(
        `UPDATE couples
         SET group_chat_id = NULL,
             group_message_id = NULL,
             updated_at = datetime('now')
         WHERE id = ?`
      )
      .run(coupleId);
    return this.findById(coupleId);
  }

  updateGroupMessageAnchor(coupleId: number, groupChatId: number, messageId: number): void {
    this.db
      .prepare(
        `UPDATE couples
         SET group_chat_id = ?,
             group_message_id = ?,
             updated_at = datetime('now')
         WHERE id = ?`
      )
      .run(groupChatId, messageId, coupleId);
  }

  updateInlineMessageAnchor(coupleId: number, inlineMessageId: string): void {
    this.db
      .prepare(
        `UPDATE couples
         SET inline_message_id = ?,
             updated_at = datetime('now')
         WHERE id = ?`
      )
      .run(inlineMessageId, coupleId);
  }

  toggleAutoDeleteGroupAnswers(coupleId: number): CoupleRecord | null {
    this.db
      .prepare(
        `UPDATE couples
         SET auto_delete_group_answers = CASE WHEN auto_delete_group_answers = 1 THEN 0 ELSE 1 END,
             updated_at = datetime('now')
         WHERE id = ?`
      )
      .run(coupleId);
    return this.findById(coupleId);
  }

  toggleKeepGroupReveals(coupleId: number): CoupleRecord | null {
    this.db
      .prepare(
        `UPDATE couples
         SET keep_group_reveals = CASE WHEN keep_group_reveals = 1 THEN 0 ELSE 1 END,
             updated_at = datetime('now')
         WHERE id = ?`
      )
      .run(coupleId);
    return this.findById(coupleId);
  }

  setPlayMode(coupleId: number, mode: PlayMode): CoupleRecord | null {
    const tx = this.db.transaction(() => {
      this.db
        .prepare(
          `UPDATE couples
           SET play_mode = ?,
               play_mode_configured = 1,
               updated_at = datetime('now')
           WHERE id = ?`
        )
        .run(mode, coupleId);

      // Sync any ongoing session for this couple immediately
      this.db
        .prepare(
          `UPDATE sessions
           SET play_mode = ?,
               updated_at = datetime('now')
           WHERE couple_id = ?
             AND status IN ('selecting_level', 'active', 'paused')`
        )
        .run(mode, coupleId);

      if (mode === 'in_person') {
        const couple = this.findById(coupleId);
        if (couple) {
          this.db
            .prepare(
              `UPDATE user_states
               SET state = 'idle', session_id = NULL, payload = NULL, updated_at = datetime('now')
               WHERE user_id IN (?, ?) AND state IN ('awaiting_answer', 'confirming_overwrite')`
            )
            .run(couple.user_1_id, couple.user_2_id);
        }
      }

      return this.findById(coupleId);
    });

    return tx();
  }

  togglePlayMode(coupleId: number): CoupleRecord | null {
    const couple = this.findById(coupleId);
    if (!couple) return null;
    const nextMode: PlayMode = couple.play_mode === 'online' ? 'in_person' : 'online';
    return this.setPlayMode(coupleId, nextMode);
  }

  ensurePreconfiguredCouple(user1Id: number, user2Id: number): CoupleRecord {
    const tx = this.db.transaction(() => {
      const existing = this.db
        .prepare(
          `SELECT * FROM couples
           WHERE status = 'active'
             AND ((user_1_id = ? AND user_2_id = ?) OR (user_1_id = ? AND user_2_id = ?))
           ORDER BY id DESC
           LIMIT 1`
        )
        .get(user1Id, user2Id, user2Id, user1Id) as CoupleRecord | undefined;

      let couple = existing;
      if (!couple) {
        const u1Active = this.findActiveCoupleForUser(user1Id);
        const u2Active = this.findActiveCoupleForUser(user2Id);
        if (u1Active) return u1Active;
        if (u2Active) return u2Active;

        this.cancelPendingInvite(user1Id);
        this.cancelPendingInvite(user2Id);

        const res = this.db
          .prepare(
            `INSERT INTO couples (user_1_id, user_2_id, invite_code, status)
             VALUES (?, ?, NULL, 'active')`
          )
          .run(user1Id, user2Id);
        couple = this.findById(Number(res.lastInsertRowid))!;
      }

      this.db
        .prepare(
          `UPDATE sessions
           SET couple_id = ?
           WHERE couple_id IS NULL
             AND ((user_1_id = ? AND user_2_id = ?) OR (user_1_id = ? AND user_2_id = ?))`
        )
        .run(couple.id, user1Id, user2Id, user2Id, user1Id);

      return couple;
    });

    return tx();
  }

  unpairUser(actorTelegramId: number): CoupleRecord | null {
    const tx = this.db.transaction(() => {
      const couple = this.findActiveCoupleForUser(actorTelegramId);
      if (!couple) return null;

      this.db
        .prepare(
          `UPDATE couples
           SET status = 'unpaired',
               invite_code = NULL,
               group_chat_id = NULL,
               group_message_id = NULL,
               updated_at = datetime('now')
           WHERE id = ?`
        )
        .run(couple.id);

      this.db
        .prepare(
          `UPDATE sessions
           SET status = 'cancelled', updated_at = datetime('now')
           WHERE (couple_id = ? OR ((user_1_id = ? AND user_2_id = ?) OR (user_1_id = ? AND user_2_id = ?)))
             AND status IN ('selecting_level', 'active', 'paused')`
        )
        .run(
          couple.id,
          couple.user_1_id,
          couple.user_2_id,
          couple.user_2_id,
          couple.user_1_id
        );

      this.db
        .prepare(
          `UPDATE user_states
           SET state = 'idle', session_id = NULL, payload = NULL, updated_at = datetime('now')
           WHERE user_id IN (?, ?)`
        )
        .run(couple.user_1_id, couple.user_2_id);

      return this.findById(couple.id);
    });

    return tx();
  }
}
