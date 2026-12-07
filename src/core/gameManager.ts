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

  async syncSessionToBoth(
    api: Api,
    module: GameModule,
    session: SessionRecord,
    actorId?: number,
    actorFallbackChatId?: number
  ): Promise<void> {
    const coupleIds: [number, number] = [session.user_1_id, session.user_2_id];
    for (const userId of coupleIds) {
      const view = module.render(session, userId);
      await this.renderer.renderForUser(api, userId, view, {
        session,
        fallbackChatId: userId === actorId ? actorFallbackChatId : userId,
      });
    }
  }

  async startGame(
    api: Api,
    gameKey: string,
    actorTelegramId: number,
    actorChatId?: number
  ): Promise<{ result: GameActionResult; session: SessionRecord | null; unpaired?: boolean }> {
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
      };

      const result = await module.start(ctx);
      const updatedSession = this.getOngoingForCouple(couple);

      await this.applyResult(api, module, updatedSession, actorTelegramId, actorChatId, result);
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
    rawCallbackData?: string
  ): Promise<GameActionResult & { unpaired?: boolean }> {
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

      const session = this.getOngoingForCouple(couple);
      if (session && !this.accessControl.canAccessSession(session, actorTelegramId)) {
        return { handled: false, alertText: 'Нет доступа к сессии.' };
      }

      const ctx: GameContext = {
        api,
        actorTelegramId,
        coupleIds: [couple.user_1_id, couple.user_2_id],
        session,
        callbackData: rawCallbackData,
      };

      const result = await module.handleCallback(ctx, action, args);
      const refreshed = session
        ? this.repos.sessions.findById(session.id)
        : this.getOngoingForCouple(couple);

      await this.applyResult(api, module, refreshed, actorTelegramId, actorChatId, result);
      return result;
    });
  }

  async handleUserMessage(
    api: Api,
    actorTelegramId: number,
    actorChatId: number,
    text: string
  ): Promise<{ handled: boolean; result?: GameActionResult; returnToMainMenu?: boolean }> {
    return this.sessionManager.runLockedForUser(actorTelegramId, async () => {
      const couple = this.accessControl.getActiveCouple(actorTelegramId);
      if (!couple || couple.user_2_id === null) {
        return { handled: false };
      }

      const userState = this.repos.userStates.get(actorTelegramId);
      if (!userState || userState.state === 'idle' || !userState.session_id) {
        return { handled: false };
      }

      const session = this.sessionManager.getAuthorizedSession(
        userState.session_id,
        actorTelegramId
      );
      if (!session) {
        this.repos.userStates.clear(actorTelegramId);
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
        messageText: text,
      };

      const result = await module.handleMessage(ctx, text);
      const refreshed = this.repos.sessions.findById(session.id);

      await this.applyResult(api, module, refreshed, actorTelegramId, actorChatId, result);
      return {
        handled: result.handled,
        result,
        returnToMainMenu: result.returnToMainMenu,
      };
    });
  }

  async renderOngoingSessionForUser(
    api: Api,
    actorTelegramId: number,
    actorChatId?: number
  ): Promise<boolean> {
    const session = this.sessionManager.getOngoingSession(actorTelegramId);
    if (!session) return false;
    const module = this.registry.get(session.game_key);
    if (!module) return false;

    const view = module.render(session, actorTelegramId);
    await this.renderer.renderForUser(api, actorTelegramId, view, {
      session,
      fallbackChatId: actorChatId ?? actorTelegramId,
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
    session: SessionRecord | null,
    actorTelegramId: number,
    actorChatId: number | undefined,
    result: GameActionResult
  ): Promise<void> {
    if (result.actorView) {
      await this.renderer.renderForUser(api, actorTelegramId, result.actorView, {
        session,
        fallbackChatId: actorChatId ?? actorTelegramId,
      });
      return;
    }

    if (!session) {
      return;
    }

    if (result.syncBoth) {
      await this.syncSessionToBoth(api, module, session, actorTelegramId, actorChatId);
    } else if (result.renderActorOnly) {
      const view: RenderedView = module.render(session, actorTelegramId);
      await this.renderer.renderForUser(api, actorTelegramId, view, {
        session,
        fallbackChatId: actorChatId ?? actorTelegramId,
      });
    }
  }
}
