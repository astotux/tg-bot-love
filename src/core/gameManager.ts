import { Api } from 'grammy';
import { Repositories } from '../database/repositories/index.js';
import { GameRegistry } from '../games/registry.js';
import {
  CoupleRecord,
  GameActionResult,
  GameContext,
  GameModule,
  RenderedView,
  SessionRecord,
} from '../types/index.js';
import { AccessControl } from './accessControl.js';
import { MessageRenderer } from './messageRenderer.js';
import { SessionManager } from './sessionManager.js';

export interface GameTargetContext {
  isGroupChat?: boolean;
  inlineMessageId?: string;
  botUsername?: string;
  forceNewPrivateMessage?: boolean;
}

export class GameManager {
  constructor(
    private readonly registry: GameRegistry,
    private readonly repos: Repositories,
    private readonly accessControl: AccessControl,
    private readonly sessionManager: SessionManager,
    private readonly renderer: MessageRenderer
  ) {}

  getModules(): GameModule[] {
    return this.registry.list();
  }

  getModule(gameKey: string): GameModule | undefined {
    return this.registry.get(gameKey);
  }

  async syncSession(
    api: Api,
    module: GameModule,
    session: SessionRecord,
    couple: CoupleRecord,
    options?: {
      actorId?: number;
      actorChatId?: number;
      isGroupChat?: boolean;
      inlineMessageId?: string;
      botUsername?: string;
      moveGroupMessageToBottom?: boolean;
      preservePreviousIfRevealed?: boolean;
    }
  ): Promise<void> {
    const targetInlineId =
      options?.inlineMessageId ??
      (session.inline_message_id && couple.inline_message_id === session.inline_message_id
        ? session.inline_message_id
        : undefined);

    if (targetInlineId) {
      const inlineView = module.render(session, 0, true, {
        isGroupView: true,
        isInlineView: true,
        botUsername: options?.botUsername,
      });
      await this.renderer.renderToInline(api, targetInlineId, inlineView, {
        couple,
        session,
      });
      // If action originated directly in inline mode, do not also push to private chats
      if (options?.inlineMessageId) {
        return;
      }
    }

    const useGroupTarget =
      Boolean(options?.isGroupChat) ||
      (session.group_chat_id !== null && couple.group_chat_id === session.group_chat_id);

    if (useGroupTarget) {
      const targetGroupId = session.group_chat_id ?? couple.group_chat_id ?? options?.actorChatId;
      if (targetGroupId !== undefined && targetGroupId !== null) {
        const groupView = module.render(session, 0, true, {
          isGroupView: true,
          botUsername: options?.botUsername,
        });
        const replaceMessage = Boolean(options?.moveGroupMessageToBottom);
        const deletePrevious = !(
          options?.preservePreviousIfRevealed && couple.keep_group_reveals === 1
        );
        await this.renderer.renderToGroup(api, targetGroupId, groupView, {
          couple,
          session,
          replaceMessage,
          deletePrevious,
        });
        return;
      }
    }

    // If session is primarily inline-anchored and the actor submitted via ?start=ans_ in private chat,
    // avoid overwriting their private chat game board unless they have private message anchors
    if (targetInlineId && !options?.inlineMessageId) {
      return;
    }

    const coupleIds: [number, number] = [session.user_1_id, session.user_2_id];
    for (const userId of coupleIds) {
      const view = module.render(session, userId, false, {
        botUsername: options?.botUsername,
      });
      await this.renderer.renderForUser(api, userId, view, {
        session,
        fallbackChatId: userId === options?.actorId ? options?.actorChatId : userId,
      });
    }
  }

  async startGame(
    api: Api,
    gameKey: string,
    actorTelegramId: number,
    actorChatId?: number,
    target?: boolean | GameTargetContext
  ): Promise<{ result: GameActionResult; session: SessionRecord | null; unpaired?: boolean }> {
    const targetCtx: GameTargetContext =
      typeof target === 'boolean' ? { isGroupChat: target } : (target ?? {});

    return this.sessionManager.runLockedForUser(actorTelegramId, async () => {
      const couple = this.accessControl.getActiveCouple(actorTelegramId);
      if (!couple || couple.user_2_id === null) {
        return {
          result: { handled: false, alertText: 'Сначала свяжитесь с партнёром по коду или ссылке.' },
          session: null,
          unpaired: true,
        };
      }

      const module = this.registry.get(gameKey);
      if (!module) {
        return {
          result: { handled: false, alertText: 'Игра не найдена.' },
          session: null,
        };
      }

      const ongoing = this.getOngoingForCouple(couple);
      if (ongoing && ongoing.game_key !== gameKey) {
        const ongoingModule = this.registry.get(ongoing.game_key);
        const ongoingName = ongoingModule ? ongoingModule.name : ongoing.game_key;
        return {
          result: {
            handled: true,
            alertText: `Сейчас уже активна игра «${ongoingName}». Завершите её или нажмите /cancel.`,
          },
          session: ongoing,
        };
      }

      const ctx: GameContext = {
        api,
        actorTelegramId,
        coupleIds: [couple.user_1_id, couple.user_2_id],
        session: ongoing,
        isGroupChat: targetCtx.isGroupChat,
        isInlineMode: Boolean(targetCtx.inlineMessageId),
        inlineMessageId: targetCtx.inlineMessageId,
        botUsername: targetCtx.botUsername,
      };

      const result = await module.start(ctx);
      let updatedSession = this.getOngoingForCouple(couple);

      if (updatedSession && targetCtx.inlineMessageId) {
        this.repos.sessions.updateInlineMessageAnchor(updatedSession.id, targetCtx.inlineMessageId);
        this.repos.couples.updateInlineMessageAnchor(couple.id, targetCtx.inlineMessageId);
        updatedSession = this.repos.sessions.findById(updatedSession.id);
      } else if (
        updatedSession &&
        targetCtx.isGroupChat &&
        actorChatId !== undefined &&
        updatedSession.group_chat_id !== actorChatId
      ) {
        const anchorMsgId =
          couple.group_chat_id === actorChatId && couple.group_message_id
            ? couple.group_message_id
            : 0;
        if (anchorMsgId) {
          this.repos.sessions.updateGroupMessageAnchor(updatedSession.id, actorChatId, anchorMsgId);
          updatedSession = this.repos.sessions.findById(updatedSession.id);
        }
      }

      await this.applyResult(
        api,
        module,
        couple,
        updatedSession,
        actorTelegramId,
        actorChatId,
        result,
        targetCtx
      );
      return { result, session: updatedSession };
    });
  }

  async handleGameCallback(
    api: Api,
    gameKey: string,
    action: string,
    args: string[],
    actorTelegramId: number,
    actorChatId?: number,
    rawCallbackData?: string,
    target?: boolean | GameTargetContext
  ): Promise<GameActionResult & { unpaired?: boolean }> {
    const targetCtx: GameTargetContext =
      typeof target === 'boolean' ? { isGroupChat: target } : (target ?? {});

    return this.sessionManager.runLockedForUser(actorTelegramId, async () => {
      const couple = this.accessControl.getActiveCouple(actorTelegramId);
      if (!couple || couple.user_2_id === null) {
        return {
          handled: false,
          alertText: 'Сначала свяжитесь с партнёром.',
          unpaired: true,
        };
      }

      const module = this.registry.get(gameKey);
      if (!module) {
        return { handled: false, alertText: 'Игровой модуль не найден.' };
      }

      let session = this.getOngoingForCouple(couple);
      if (session && !this.accessControl.canAccessSession(session, actorTelegramId)) {
        return { handled: false, alertText: 'Нет доступа к сессии.' };
      }

      if (session && targetCtx.inlineMessageId && session.inline_message_id !== targetCtx.inlineMessageId) {
        this.repos.sessions.updateInlineMessageAnchor(session.id, targetCtx.inlineMessageId);
        this.repos.couples.updateInlineMessageAnchor(couple.id, targetCtx.inlineMessageId);
        session = this.repos.sessions.findById(session.id);
      }

      const ctx: GameContext = {
        api,
        actorTelegramId,
        coupleIds: [couple.user_1_id, couple.user_2_id],
        session,
        isGroupChat: targetCtx.isGroupChat,
        isInlineMode: Boolean(targetCtx.inlineMessageId),
        inlineMessageId: targetCtx.inlineMessageId,
        botUsername: targetCtx.botUsername,
        callbackData: rawCallbackData,
      };

      const result = await module.handleCallback(ctx, action, args);
      const refreshed = session
        ? this.repos.sessions.findById(session.id)
        : this.getOngoingForCouple(couple);

      await this.applyResult(
        api,
        module,
        couple,
        refreshed,
        actorTelegramId,
        actorChatId,
        result,
        targetCtx
      );
      return result;
    });
  }

  async handleUserMessage(
    api: Api,
    actorTelegramId: number,
    actorChatId: number,
    text: string,
    options?: { isGroupChat?: boolean; isReplyAnswer?: boolean; botUsername?: string }
  ): Promise<{
    handled: boolean;
    result?: GameActionResult;
    returnToMainMenu?: boolean;
    updatedInline?: boolean;
  }> {
    return this.sessionManager.runLockedForUser(actorTelegramId, async () => {
      const couple = this.accessControl.getActiveCouple(actorTelegramId);
      if (!couple || couple.user_2_id === null) {
        return { handled: false };
      }

      const isGroupChat = Boolean(options?.isGroupChat);
      const isReplyAnswer = Boolean(options?.isReplyAnswer);
      const userState = this.repos.userStates.get(actorTelegramId);

      let session: SessionRecord | null = null;
      if (userState && userState.state === 'awaiting_answer' && userState.session_id) {
        session = this.sessionManager.getAuthorizedSession(userState.session_id, actorTelegramId);
      } else if (isReplyAnswer) {
        session = this.getOngoingForCouple(couple);
      }

      if (!session || session.status !== 'active') {
        if (userState?.state === 'awaiting_answer') {
          this.repos.userStates.clear(actorTelegramId);
        }
        return { handled: false };
      }

      const module = this.registry.get(session.game_key);
      if (!module) {
        this.repos.userStates.clear(actorTelegramId);
        return { handled: false };
      }

      const ctx: GameContext = {
        api,
        actorTelegramId,
        coupleIds: [couple.user_1_id, couple.user_2_id],
        session,
        isGroupChat,
        isReplyAnswer,
        botUsername: options?.botUsername,
        messageText: text,
      };

      const result = await module.handleMessage(ctx, text);
      const refreshed = this.repos.sessions.findById(session.id);

      await this.applyResult(api, module, couple, refreshed, actorTelegramId, actorChatId, result, {
        isGroupChat,
        botUsername: options?.botUsername,
      });

      const updatedInline = Boolean(
        refreshed?.inline_message_id && couple.inline_message_id === refreshed.inline_message_id
      );

      return {
        handled: result.handled,
        result,
        returnToMainMenu: result.returnToMainMenu,
        updatedInline,
      };
    });
  }

  async renderOngoingSessionForUser(
    api: Api,
    actorTelegramId: number,
    actorChatId?: number,
    target: boolean | GameTargetContext = false,
    replaceMessage = false
  ): Promise<boolean> {
    const targetCtx: GameTargetContext =
      typeof target === 'boolean' ? { isGroupChat: target } : target;

    const couple = this.accessControl.getActiveCouple(actorTelegramId);
    const session = this.sessionManager.getOngoingSession(actorTelegramId);
    if (!couple || !session) return false;
    const module = this.registry.get(session.game_key);
    if (!module) return false;

    if (targetCtx.inlineMessageId) {
      const view = module.render(session, 0, true, {
        isGroupView: true,
        isInlineView: true,
        botUsername: targetCtx.botUsername,
      });
      await this.renderer.renderToInline(api, targetCtx.inlineMessageId, view, { couple, session });
      return true;
    }

    if (targetCtx.isGroupChat && actorChatId !== undefined) {
      const view = module.render(session, 0, true, {
        isGroupView: true,
        botUsername: targetCtx.botUsername,
      });
      await this.renderer.renderToGroup(api, actorChatId, view, {
        couple,
        session,
        replaceMessage,
        deletePrevious: true,
      });
      return true;
    }

    const view = module.render(session, actorTelegramId, false, {
      botUsername: targetCtx.botUsername,
    });
    await this.renderer.renderForUser(api, actorTelegramId, view, {
      session,
      fallbackChatId: actorChatId ?? actorTelegramId,
      forceNewMessage: replaceMessage,
    });
    return true;
  }

  private getOngoingForCouple(couple: CoupleRecord): SessionRecord | null {
    if (couple.user_2_id === null) return null;
    return this.repos.sessions.findOngoingSession(couple.user_1_id, couple.user_2_id, couple.id);
  }

  private async applyResult(
    api: Api,
    module: GameModule,
    couple: CoupleRecord,
    session: SessionRecord | null,
    actorTelegramId: number,
    actorChatId: number | undefined,
    result: GameActionResult,
    targetCtx: GameTargetContext
  ): Promise<void> {
    const isGroupChat = Boolean(targetCtx.isGroupChat);
    const inlineMessageId = targetCtx.inlineMessageId;

    if (result.actorView) {
      if (inlineMessageId) {
        await this.renderer.renderToInline(api, inlineMessageId, result.actorView, {
          couple,
          session,
        });
      } else if (isGroupChat && actorChatId !== undefined) {
        await this.renderer.renderToGroup(api, actorChatId, result.actorView, { couple, session });
      } else {
        await this.renderer.renderForUser(api, actorTelegramId, result.actorView, {
          session,
          fallbackChatId: actorChatId ?? actorTelegramId,
          forceNewMessage: targetCtx.forceNewPrivateMessage,
        });
      }
      return;
    }

    if (!session) {
      return;
    }

    if (result.syncBoth) {
      await this.syncSession(api, module, session, couple, {
        actorId: actorTelegramId,
        actorChatId,
        isGroupChat,
        inlineMessageId,
        botUsername: targetCtx.botUsername,
        moveGroupMessageToBottom: result.moveGroupMessageToBottom,
        preservePreviousIfRevealed: result.preservePreviousIfRevealed,
      });
    } else if (result.renderActorOnly) {
      if (inlineMessageId) {
        const view = module.render(session, 0, true, {
          isGroupView: true,
          isInlineView: true,
          botUsername: targetCtx.botUsername,
        });
        await this.renderer.renderToInline(api, inlineMessageId, view, { couple, session });
      } else if (isGroupChat && actorChatId !== undefined) {
        const view = module.render(session, 0, true, {
          isGroupView: true,
          botUsername: targetCtx.botUsername,
        });
        const deletePrevious = !(
          result.preservePreviousIfRevealed && couple.keep_group_reveals === 1
        );
        await this.renderer.renderToGroup(api, actorChatId, view, {
          couple,
          session,
          replaceMessage: Boolean(result.moveGroupMessageToBottom),
          deletePrevious,
        });
      } else {
        const view: RenderedView = module.render(session, actorTelegramId, false, {
          botUsername: targetCtx.botUsername,
        });
        await this.renderer.renderForUser(api, actorTelegramId, view, {
          session,
          fallbackChatId: actorChatId ?? actorTelegramId,
        });
      }
    }
  }
}
