import { Bot, Context } from 'grammy';
import { AccessControl } from '../../core/accessControl.js';
import { GameManager } from '../../core/gameManager.js';
import { MessageRenderer } from '../../core/messageRenderer.js';
import { SessionManager } from '../../core/sessionManager.js';
import { Repositories } from '../../database/repositories/index.js';
import { buildMainMenuView } from '../../keyboards/mainMenu.js';
import { buildHelpView, buildStatsView } from '../views.js';
import { attemptJoinWithCode, renderOnboardingForUser } from './pairing.js';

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

    repos.userStates.clear(userId);
    const couple = accessControl.getActiveCouple(userId);
    if (!couple) {
      await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
        botUsername: ctx.me?.username,
        forceNewMessage,
        noticeText,
      });
      return;
    }

    const ongoing = sessionManager.getOngoingSession(userId);
    const gameName = ongoing ? gameManager.getModule(ongoing.game_key)?.name : undefined;
    const view = buildMainMenuView(ongoing, gameName);

    await renderer.renderForUser(ctx.api, userId, view, {
      session: ongoing,
      fallbackChatId: chatId,
      forceNewMessage,
    });
  };

  bot.command('start', async (ctx) => {
    const userId = ctx.from!.id;
    const chatId = ctx.chat!.id;
    const payload = typeof ctx.match === 'string' ? ctx.match.trim() : '';

    if (payload.toLowerCase().startsWith('pair_')) {
      const code = payload.slice(5).trim();
      const joinRes = await attemptJoinWithCode(ctx.api, deps, userId, chatId, code, {
        forceNewMessageForActor: true,
      });

      if (joinRes.joined) {
        return;
      }

      await showHome(ctx, true, joinRes.errorText);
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
    const coupleIds = accessControl.getCoupleIds(userId);
    if (!coupleIds) {
      await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
        botUsername: ctx.me?.username,
        noticeText: 'Статистика станет доступна после подключения пары.',
      });
      return;
    }

    const stats = repos.history.getStats(coupleIds[0], coupleIds[1]);
    await renderer.renderForUser(ctx.api, userId, buildStatsView(stats), {
      fallbackChatId: chatId,
    });
  });

  bot.command('help', async (ctx) => {
    const userId = ctx.from!.id;
    const chatId = ctx.chat!.id;
    const view = buildHelpView();

    await renderer.renderForUser(ctx.api, userId, view, {
      fallbackChatId: chatId,
    });
  });

  bot.command('cancel', async (ctx) => {
    const userId = ctx.from!.id;
    const chatId = ctx.chat!.id;
    const couple = accessControl.getActiveCouple(userId);

    if (!couple) {
      repos.userStates.clear(userId);
      await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
        botUsername: ctx.me?.username,
      });
      return;
    }

    await sessionManager.runLockedForCouple(couple.id, async () => {
      const cancelled = sessionManager.cancelOngoingSession(userId);
      const view = buildMainMenuView(null);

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
}
