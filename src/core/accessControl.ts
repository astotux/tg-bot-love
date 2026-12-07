import { Context, MiddlewareFn } from 'grammy';
import { Repositories } from '../database/repositories/index.js';
import { CoupleRecord, SessionRecord } from '../types/index.js';
import { logger } from '../utils/logger.js';

export const PRIVATE_BOT_MESSAGE = 'Этот бот работает только в личных сообщениях.';

export class AccessControl {
  constructor(private readonly repos: Repositories) {}

  isValidTelegramId(telegramId: number | undefined | null): telegramId is number {
    return typeof telegramId === 'number' && Number.isSafeInteger(telegramId) && telegramId > 0;
  }

  getActiveCouple(telegramId: number): CoupleRecord | null {
    if (!this.isValidTelegramId(telegramId)) {
      return null;
    }
    return this.repos.couples.findActiveCoupleForUser(telegramId);
  }

  getCoupleIds(telegramId: number): [number, number] | null {
    const couple = this.getActiveCouple(telegramId);
    if (!couple || couple.user_2_id === null) {
      return null;
    }
    return [couple.user_1_id, couple.user_2_id];
  }

  getPartnerId(telegramId: number): number | null {
    const couple = this.getActiveCouple(telegramId);
    if (!couple || couple.user_2_id === null) {
      return null;
    }
    if (couple.user_1_id === telegramId) return couple.user_2_id;
    if (couple.user_2_id === telegramId) return couple.user_1_id;
    return null;
  }

  canAccessSession(session: SessionRecord, telegramId: number): boolean {
    if (!this.isValidTelegramId(telegramId)) {
      return false;
    }
    return session.user_1_id === telegramId || session.user_2_id === telegramId;
  }

  createMiddleware(): MiddlewareFn<Context> {
    return async (ctx, next) => {
      const userId = ctx.from?.id;
      const chatType = ctx.chat?.type;

      // Only allow private chats with valid numeric Telegram user IDs
      if (!this.isValidTelegramId(userId) || (chatType && chatType !== 'private')) {
        logger.warn('Blocked non-private or invalid update', {
          userId: userId ?? null,
          chatType: chatType ?? null,
          updateId: ctx.update.update_id,
        });

        try {
          if (ctx.callbackQuery) {
            await ctx.answerCallbackQuery({
              text: PRIVATE_BOT_MESSAGE,
              show_alert: true,
            });
          } else if (ctx.chat?.id) {
            await ctx.reply(PRIVATE_BOT_MESSAGE);
          }
        } catch (err) {
          logger.debug('Failed to notify blocked chat', { err });
        }
        return;
      }

      const defaultName = ctx.from?.first_name?.trim().slice(0, 32) || 'Партнёр';
      this.repos.users.upsertUser(userId, defaultName);

      await next();
    };
  }
}
