import { Context, MiddlewareFn } from 'grammy';
import { Repositories } from '../database/repositories/index.js';
import { CoupleRecord, SessionRecord } from '../types/index.js';
import { logger } from '../utils/logger.js';

export const PRIVATE_OR_GROUP_ONLY_MESSAGE =
  'Бот работает только в личных сообщениях или привязанной беседе пары.';

export function isGroupChatType(chatType?: string): boolean {
  return chatType === 'group' || chatType === 'supergroup';
}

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

  getActiveCoupleByGroupChat(groupChatId: number): CoupleRecord | null {
    return this.repos.couples.findActiveByGroupChatId(groupChatId);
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
      const chatId = ctx.chat?.id;
      const chatType = ctx.chat?.type;

      const allowedChatType =
        !chatType || chatType === 'private' || isGroupChatType(chatType);

      if (!this.isValidTelegramId(userId) || !allowedChatType) {
        logger.warn('Blocked invalid user or unsupported chat type', {
          userId: userId ?? null,
          chatType: chatType ?? null,
          updateId: ctx.update.update_id,
        });
        return;
      }

      if (isGroupChatType(chatType) && chatId !== undefined) {
        const boundCouple = this.repos.couples.findActiveByGroupChatId(chatId);
        if (
          boundCouple &&
          boundCouple.user_1_id !== userId &&
          boundCouple.user_2_id !== userId
        ) {
          logger.warn('Blocked outsider action in bound group chat', {
            userId,
            chatId,
            updateId: ctx.update.update_id,
          });
          if (ctx.callbackQuery) {
            try {
              await ctx.answerCallbackQuery({
                text: 'Эта беседа привязана к другой паре.',
                show_alert: true,
              });
            } catch {
              // ignore
            }
          }
          return;
        }
      }

      const inlineMsgId = ctx.callbackQuery?.inline_message_id;
      if (inlineMsgId) {
        const boundCouple = this.repos.couples.findActiveByInlineMessageId(inlineMsgId);
        if (
          boundCouple &&
          boundCouple.user_1_id !== userId &&
          boundCouple.user_2_id !== userId
        ) {
          logger.warn('Blocked outsider callback on bound inline message', {
            userId,
            inlineMsgId,
            updateId: ctx.update.update_id,
          });
          try {
            await ctx.answerCallbackQuery({
              text: 'Эта карточка принадлежит другой паре.',
              show_alert: true,
            });
          } catch {
            // ignore
          }
          return;
        }
      }

      const defaultName = ctx.from?.first_name?.trim().slice(0, 32) || 'Партнёр';
      this.repos.users.upsertUser(userId, defaultName);

      await next();
    };
  }
}
