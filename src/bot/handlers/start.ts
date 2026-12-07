import { Bot, Context } from 'grammy';
import { AccessControl, isGroupChatType } from '../../core/accessControl.js';
import { GameManager } from '../../core/gameManager.js';
import { MessageRenderer } from '../../core/messageRenderer.js';
import { SessionManager } from '../../core/sessionManager.js';
import { Repositories } from '../../database/repositories/index.js';
import { buildMainMenuView } from '../../keyboards/mainMenu.js';
import { parsePositiveInt } from '../../utils/helpers.js';
import { buildHelpView, buildStatsView } from '../views.js';
import { attemptJoinWithCode, renderOnboardingForUser, renderViewInContext } from './pairing.js';

export interface HandlerDeps {
  repos: Repositories;
  accessControl: AccessControl;
  sessionManager: SessionManager;
  gameManager: GameManager;
  renderer: MessageRenderer;
}

export function registerCommandHandlers(bot: Bot<Context>, deps: HandlerDeps): void {
  const { repos, accessControl, sessionManager, gameManager, renderer } = deps;

  const showHome = async (
    ctx: Context,
    forceNewMessage: boolean,
    noticeText?: string
  ): Promise<void> => {
    const userId = ctx.from!.id;
    const chatId = ctx.chat!.id;
    const isGroupChat = isGroupChatType(ctx.chat?.type);

    repos.userStates.clear(userId);
    let couple = accessControl.getActiveCouple(userId);

    if (!couple) {
      await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
        isGroupChat,
        botUsername: ctx.me?.username,
        forceNewMessage,
        noticeText,
      });
      return;
    }

    if (isGroupChat && couple.group_chat_id !== chatId) {
      const bindRes = repos.couples.bindGroupChat(couple.id, chatId);
      if (!bindRes.ok) {
        await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
          isGroupChat: true,
          botUsername: ctx.me?.username,
          forceNewMessage,
          noticeText: 'Эта беседа уже привязана к другой паре.',
        });
        return;
      }
      couple = bindRes.couple;
    }

    const ongoing = sessionManager.getOngoingSession(userId);
    const gameName = ongoing ? gameManager.getModule(ongoing.game_key)?.name : undefined;
    const view = buildMainMenuView(ongoing, gameName);

    await renderViewInContext(
      ctx.api,
      deps,
      { isGroupChat, chatId, userId, couple, session: ongoing, forceNewMessage },
      view
    );
  };

  bot.command('start', async (ctx) => {
    const userId = ctx.from!.id;
    const chatId = ctx.chat!.id;
    const isGroupChat = isGroupChatType(ctx.chat?.type);
    const payload = typeof ctx.match === 'string' ? ctx.match.trim() : '';

    if (payload.toLowerCase().startsWith('pair_')) {
      const code = payload.slice(5).trim();
      const joinRes = await attemptJoinWithCode(ctx.api, deps, userId, chatId, code, {
        isGroupChat,
        forceNewMessageForActor: true,
      });

      if (joinRes.joined) {
        return;
      }

      await showHome(ctx, true, joinRes.errorText);
      return;
    }

    if (!isGroupChat && payload.toLowerCase().startsWith('ans_')) {
      const sessionId = parsePositiveInt(payload.slice(4).trim());
      const session = sessionId ? sessionManager.getAuthorizedSession(sessionId, userId) : null;
      if (session && session.status === 'active') {
        await gameManager.handleGameCallback(
          ctx.api,
          session.game_key,
          'ans',
          [],
          userId,
          chatId,
          undefined,
          { isGroupChat: false, botUsername: ctx.me?.username, forceNewPrivateMessage: true }
        );
        return;
      }
      await showHome(ctx, true, 'Активный раунд для ответа уже завершён.');
      return;
    }

    await showHome(ctx, true);
  });

  bot.command('menu', async (ctx) => {
    await showHome(ctx, false);
  });

  bot.command('stats', async (ctx) => {
    const userId = ctx.from!.id;
    const chatId = ctx.chat!.id;
    const isGroupChat = isGroupChatType(ctx.chat?.type);
    const couple = accessControl.getActiveCouple(userId);

    if (!couple || couple.user_2_id === null) {
      await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
        isGroupChat,
        botUsername: ctx.me?.username,
        noticeText: 'Статистика станет доступна после подключения пары.',
      });
      return;
    }

    const stats = repos.history.getStats(couple.user_1_id, couple.user_2_id);
    await renderViewInContext(
      ctx.api,
      deps,
      { isGroupChat, chatId, userId, couple },
      buildStatsView(stats)
    );
  });

  bot.command('help', async (ctx) => {
    const userId = ctx.from!.id;
    const chatId = ctx.chat!.id;
    const isGroupChat = isGroupChatType(ctx.chat?.type);
    const couple = accessControl.getActiveCouple(userId);
    const view = buildHelpView();

    await renderViewInContext(
      ctx.api,
      deps,
      { isGroupChat, chatId, userId, couple },
      view
    );
  });

  bot.command('cancel', async (ctx) => {
    const userId = ctx.from!.id;
    const chatId = ctx.chat!.id;
    const isGroupChat = isGroupChatType(ctx.chat?.type);
    const couple = accessControl.getActiveCouple(userId);

    if (!couple) {
      repos.userStates.clear(userId);
      await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
        isGroupChat,
        botUsername: ctx.me?.username,
      });
      return;
    }

    await sessionManager.runLockedForCouple(couple.id, async () => {
      const cancelled = sessionManager.cancelOngoingSession(userId);
      const view = buildMainMenuView(null);

      if (isGroupChat) {
        await renderer.renderToGroup(ctx.api, chatId, view, {
          couple,
          session: cancelled?.session ?? null,
        });
        return;
      }

      if (cancelled && cancelled.couple.user_2_id !== null) {
        const members = [cancelled.couple.user_1_id, cancelled.couple.user_2_id];
        for (const memberId of members) {
          await renderer.renderForUser(ctx.api, memberId, view, {
            session: cancelled.session,
            fallbackChatId: memberId === userId ? chatId : memberId,
          });
        }
      } else {
        await renderer.renderForUser(ctx.api, userId, view, {
          fallbackChatId: chatId,
        });
      }
    });
  });

  bot.command('here', async (ctx) => {
    const userId = ctx.from!.id;
    const chatId = ctx.chat!.id;
    const isGroupChat = isGroupChatType(ctx.chat?.type);
    const couple = accessControl.getActiveCouple(userId);

    if (!couple) {
      await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
        isGroupChat,
        botUsername: ctx.me?.username,
        forceNewMessage: true,
      });
      return;
    }

    const rendered = await gameManager.renderOngoingSessionForUser(
      ctx.api,
      userId,
      chatId,
      isGroupChat,
      true
    );
    if (!rendered) {
      const view = buildMainMenuView(null);
      if (isGroupChat) {
        await renderer.renderToGroup(ctx.api, chatId, view, {
          couple,
          replaceMessage: true,
          deletePrevious: true,
        });
      } else {
        await renderer.renderForUser(ctx.api, userId, view, {
          fallbackChatId: chatId,
          forceNewMessage: true,
        });
      }
    }
  });

  bot.command('next', async (ctx) => {
    const userId = ctx.from!.id;
    const chatId = ctx.chat!.id;
    const isGroupChat = isGroupChatType(ctx.chat?.type);
    const couple = accessControl.getActiveCouple(userId);

    if (!couple) {
      await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
        isGroupChat,
        botUsername: ctx.me?.username,
        forceNewMessage: true,
      });
      return;
    }

    const session = sessionManager.getOngoingSession(userId);
    if (!session) {
      const view = buildMainMenuView(null);
      if (isGroupChat) {
        await renderer.renderToGroup(ctx.api, chatId, view, {
          couple,
          replaceMessage: true,
          deletePrevious: true,
        });
      } else {
        await renderer.renderForUser(ctx.api, userId, view, {
          fallbackChatId: chatId,
          forceNewMessage: true,
        });
      }
      return;
    }

    const res = await gameManager.handleGameCallback(
      ctx.api,
      session.game_key,
      'next',
      [],
      userId,
      chatId,
      undefined,
      isGroupChat
    );

    if (res.alertText) {
      // e.g. still waiting for both answers -> bring current round down cleanly so they don't scroll up
      await gameManager.renderOngoingSessionForUser(
        ctx.api,
        userId,
        chatId,
        isGroupChat,
        true
      );
    }
  });
}
