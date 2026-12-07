import { Api, GrammyError } from 'grammy';
import { Repositories } from '../database/repositories/index.js';
import { CoupleRecord, RenderedView, SessionRecord } from '../types/index.js';
import { logger } from '../utils/logger.js';

export interface RenderTargetOptions {
  session?: SessionRecord | null;
  fallbackChatId?: number;
  forceNewMessage?: boolean;
}

export interface GroupRenderOptions {
  couple?: CoupleRecord | null;
  session?: SessionRecord | null;
  forceNewMessage?: boolean;
}

function isMessageNotModifiedError(err: unknown): boolean {
  if (err instanceof GrammyError) {
    return err.description.toLowerCase().includes('message is not modified');
  }
  return false;
}

function isCannotInitiateChatError(err: unknown): boolean {
  if (err instanceof GrammyError) {
    const desc = err.description.toLowerCase();
    return (
      desc.includes('bot was blocked') ||
      desc.includes("bot can't initiate conversation") ||
      desc.includes('user is deactivated') ||
      desc.includes('chat not found')
    );
  }
  return false;
}

export class MessageRenderer {
  constructor(private readonly repos: Repositories) {}

  private resolveAnchor(
    userId: number,
    session?: SessionRecord | null
  ): { chatId: number; messageId: number } | null {
    if (session) {
      if (session.user_1_id === userId && session.user_1_chat_id && session.user_1_message_id) {
        return { chatId: session.user_1_chat_id, messageId: session.user_1_message_id };
      }
      if (session.user_2_id === userId && session.user_2_chat_id && session.user_2_message_id) {
        return { chatId: session.user_2_chat_id, messageId: session.user_2_message_id };
      }
    }

    const stored = this.repos.userMessages.get(userId);
    if (stored) {
      return { chatId: stored.chat_id, messageId: stored.message_id };
    }

    return null;
  }

  private saveAnchor(
    userId: number,
    chatId: number,
    messageId: number,
    session?: SessionRecord | null
  ): void {
    this.repos.userMessages.set(userId, chatId, messageId);
    if (session) {
      this.repos.sessions.updateMessageAnchor(session.id, userId, chatId, messageId);
    }
  }

  private resolveGroupAnchor(
    groupChatId: number,
    couple?: CoupleRecord | null,
    session?: SessionRecord | null
  ): number | null {
    if (session && session.group_chat_id === groupChatId && session.group_message_id) {
      return session.group_message_id;
    }
    if (couple && couple.group_chat_id === groupChatId && couple.group_message_id) {
      return couple.group_message_id;
    }
    return null;
  }

  private saveGroupAnchor(
    groupChatId: number,
    messageId: number,
    couple?: CoupleRecord | null,
    session?: SessionRecord | null
  ): void {
    if (couple) {
      this.repos.couples.updateGroupMessageAnchor(couple.id, groupChatId, messageId);
    }
    if (session) {
      this.repos.sessions.updateGroupMessageAnchor(session.id, groupChatId, messageId);
    }
  }

  async renderForUser(
    api: Api,
    userId: number,
    view: RenderedView,
    options: RenderTargetOptions = {}
  ): Promise<{ chatId: number; messageId: number } | null> {
    const { session = null, fallbackChatId, forceNewMessage = false } = options;
    const parseMode = view.parseMode ?? 'HTML';
    const anchor = forceNewMessage ? null : this.resolveAnchor(userId, session);

    if (anchor) {
      try {
        await api.editMessageText(anchor.chatId, anchor.messageId, view.text, {
          reply_markup: view.replyMarkup,
          parse_mode: parseMode,
        });
        this.saveAnchor(userId, anchor.chatId, anchor.messageId, session);
        return anchor;
      } catch (err) {
        if (isMessageNotModifiedError(err)) {
          this.saveAnchor(userId, anchor.chatId, anchor.messageId, session);
          return anchor;
        }
        logger.warn('Could not edit anchored message, falling back to sending a new one', {
          userId,
          chatId: anchor.chatId,
          messageId: anchor.messageId,
          err,
        });
      }
    }

    const targetChatId = fallbackChatId ?? anchor?.chatId ?? userId;
    try {
      const sent = await api.sendMessage(targetChatId, view.text, {
        reply_markup: view.replyMarkup,
        parse_mode: parseMode,
      });
      this.saveAnchor(userId, sent.chat.id, sent.message_id, session);
      return { chatId: sent.chat.id, messageId: sent.message_id };
    } catch (err) {
      if (isCannotInitiateChatError(err)) {
        logger.warn('Cannot deliver message to partner yet (partner may need to press /start)', {
          userId,
          err,
        });
        return null;
      }
      logger.error('Failed to send message to user', { userId, err });
      throw err;
    }
  }

  async renderToGroup(
    api: Api,
    groupChatId: number,
    view: RenderedView,
    options: GroupRenderOptions = {}
  ): Promise<{ chatId: number; messageId: number } | null> {
    const { couple = null, session = null, forceNewMessage = false } = options;
    const parseMode = view.parseMode ?? 'HTML';
    const anchorMessageId = forceNewMessage
      ? null
      : this.resolveGroupAnchor(groupChatId, couple, session);

    if (anchorMessageId) {
      try {
        await api.editMessageText(groupChatId, anchorMessageId, view.text, {
          reply_markup: view.replyMarkup,
          parse_mode: parseMode,
        });
        this.saveGroupAnchor(groupChatId, anchorMessageId, couple, session);
        return { chatId: groupChatId, messageId: anchorMessageId };
      } catch (err) {
        if (isMessageNotModifiedError(err)) {
          this.saveGroupAnchor(groupChatId, anchorMessageId, couple, session);
          return { chatId: groupChatId, messageId: anchorMessageId };
        }
        logger.warn('Could not edit group anchored message, sending a new one', {
          groupChatId,
          messageId: anchorMessageId,
          err,
        });
      }
    }

    try {
      const sent = await api.sendMessage(groupChatId, view.text, {
        reply_markup: view.replyMarkup,
        parse_mode: parseMode,
      });
      this.saveGroupAnchor(groupChatId, sent.message_id, couple, session);
      return { chatId: sent.chat.id, messageId: sent.message_id };
    } catch (err) {
      logger.error('Failed to send message to group chat', { groupChatId, err });
      return null;
    }
  }
}
