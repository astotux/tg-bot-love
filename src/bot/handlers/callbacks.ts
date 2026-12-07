import { Bot, Context } from 'grammy';
import { buildGamesMenuView } from '../../keyboards/gameMenu.js';
import { buildMainMenuView } from '../../keyboards/mainMenu.js';
import { isValidCallbackData, parsePositiveInt } from '../../utils/helpers.js';
import { logger } from '../../utils/logger.js';
import {
  buildEnterPairCodeView,
  buildHistoryDetailView,
  buildHistoryListView,
  buildRenamePromptView,
  buildSettingsView,
  buildStatsView,
  buildUnpairConfirmView,
} from '../views.js';
import { renderOnboardingForUser } from './pairing.js';
import { HandlerDeps } from './start.js';

const HISTORY_PAGE_SIZE = 5;

export function registerCallbackHandlers(bot: Bot<Context>, deps: HandlerDeps): void {
  const { repos, accessControl, sessionManager, gameManager, renderer } = deps;

  bot.on('callback_query:data', async (ctx) => {
    const userId = ctx.from.id;
    const chatId = ctx.chat?.id ?? userId;
    const data = ctx.callbackQuery.data;

    if (!isValidCallbackData(data)) {
      logger.warn('Rejected invalid callback_data', { userId });
      await ctx.answerCallbackQuery({ text: 'Некорректное действие.' });
      return;
    }

    const parts = data.split(':');
    const domain = parts[0];

    try {
      if (domain === 'pair') {
        const action = parts[1];

        if (action === 'invite' || action === 'refresh') {
          repos.userStates.clear(userId);
          const res = repos.couples.createOrRefreshInvite(userId, action === 'refresh');
          if (!res.ok) {
            const ongoing = sessionManager.getOngoingSession(userId);
            const gameName = ongoing ? gameManager.getModule(ongoing.game_key)?.name : undefined;
            await renderer.renderForUser(ctx.api, userId, buildMainMenuView(ongoing, gameName), {
              session: ongoing,
              fallbackChatId: chatId,
            });
            await ctx.answerCallbackQuery({ text: 'Вы уже в паре!' });
            return;
          }

          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            botUsername: ctx.me?.username,
          });
          await ctx.answerCallbackQuery(
            action === 'refresh' ? { text: 'Новый код создан.' } : undefined
          );
          return;
        }

        if (action === 'cancel') {
          repos.userStates.clear(userId);
          repos.couples.cancelPendingInvite(userId);
          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            botUsername: ctx.me?.username,
          });
          await ctx.answerCallbackQuery({ text: 'Приглашение отменено.' });
          return;
        }

        if (action === 'join') {
          if (accessControl.getActiveCouple(userId)) {
            await ctx.answerCallbackQuery({
              text: 'Вы уже состоите в паре.',
              show_alert: true,
            });
            return;
          }
          repos.userStates.set(userId, 'awaiting_pair_code', null, null);
          await renderer.renderForUser(ctx.api, userId, buildEnterPairCodeView(), {
            fallbackChatId: chatId,
          });
          await ctx.answerCallbackQuery();
          return;
        }

        if (action === 'back') {
          repos.userStates.clear(userId);
          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            botUsername: ctx.me?.username,
          });
          await ctx.answerCallbackQuery();
          return;
        }

        if (action === 'unpair_ask') {
          if (!accessControl.getActiveCouple(userId)) {
            await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
              botUsername: ctx.me?.username,
            });
            await ctx.answerCallbackQuery();
            return;
          }
          await renderer.renderForUser(ctx.api, userId, buildUnpairConfirmView(), {
            fallbackChatId: chatId,
          });
          await ctx.answerCallbackQuery();
          return;
        }

        if (action === 'unpair_yes') {
          const unpaired = repos.couples.unpairUser(userId);
          if (unpaired) {
            const members = [unpaired.user_1_id, unpaired.user_2_id].filter(
              (id): id is number => id !== null
            );
            for (const memberId of members) {
              await renderOnboardingForUser(ctx.api, deps, memberId, memberId === userId ? chatId : memberId, {
                botUsername: ctx.me?.username,
                noticeText: memberId === userId ? undefined : 'Партнёр отвязался от пары.',
              });
            }
          } else {
            await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
              botUsername: ctx.me?.username,
            });
          }
          await ctx.answerCallbackQuery({ text: 'Связь с парой разорвана.' });
          return;
        }
      }

      if (domain === 'menu') {
        const sub = parts[1];
        const coupleIds = accessControl.getCoupleIds(userId);

        if (!coupleIds) {
          repos.userStates.clear(userId);
          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            botUsername: ctx.me?.username,
            noticeText: 'Сначала свяжитесь с партнёром по коду или ссылке.',
          });
          await ctx.answerCallbackQuery({ text: 'Сначала подключите партнёра.' });
          return;
        }

        if (sub === 'main') {
          repos.userStates.clear(userId);
          const ongoing = sessionManager.getOngoingSession(userId);
          const gameName = ongoing ? gameManager.getModule(ongoing.game_key)?.name : undefined;
          const view = buildMainMenuView(ongoing, gameName);
          await renderer.renderForUser(ctx.api, userId, view, {
            session: ongoing,
            fallbackChatId: chatId,
          });
          await ctx.answerCallbackQuery();
          return;
        }

        if (sub === 'games') {
          repos.userStates.clear(userId);
          const ongoing = sessionManager.getOngoingSession(userId);
          const view = buildGamesMenuView(gameManager.getModules(), ongoing);
          await renderer.renderForUser(ctx.api, userId, view, {
            session: ongoing,
            fallbackChatId: chatId,
          });
          await ctx.answerCallbackQuery();
          return;
        }

        if (sub === 'resume') {
          repos.userStates.clear(userId);
          const rendered = await gameManager.renderOngoingSessionForUser(ctx.api, userId, chatId);
          if (!rendered) {
            const view = buildMainMenuView(null);
            await renderer.renderForUser(ctx.api, userId, view, { fallbackChatId: chatId });
            await ctx.answerCallbackQuery({ text: 'Активная сессия не найдена.' });
            return;
          }
          await ctx.answerCallbackQuery();
          return;
        }

        if (sub === 'play') {
          const gameKey = parts[2];
          if (!gameKey) {
            await ctx.answerCallbackQuery({ text: 'Не указана игра.' });
            return;
          }
          const { result, unpaired } = await gameManager.startGame(ctx.api, gameKey, userId, chatId);
          if (unpaired) {
            await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
              botUsername: ctx.me?.username,
            });
          }
          await ctx.answerCallbackQuery(
            result.alertText ? { text: result.alertText, show_alert: true } : undefined
          );
          return;
        }

        if (sub === 'stats') {
          repos.userStates.clear(userId);
          const stats = repos.history.getStats(coupleIds[0], coupleIds[1]);
          await renderer.renderForUser(ctx.api, userId, buildStatsView(stats), {
            fallbackChatId: chatId,
          });
          await ctx.answerCallbackQuery();
          return;
        }

        if (sub === 'history') {
          repos.userStates.clear(userId);
          const page = parsePositiveInt(parts[2]) ?? (parts[2] === '0' ? 0 : 0);
          const { items, total } = repos.history.listCompletedHistory(
            coupleIds[0],
            coupleIds[1],
            HISTORY_PAGE_SIZE,
            page * HISTORY_PAGE_SIZE
          );
          await renderer.renderForUser(
            ctx.api,
            userId,
            buildHistoryListView(items, total, page, HISTORY_PAGE_SIZE),
            { fallbackChatId: chatId }
          );
          await ctx.answerCallbackQuery();
          return;
        }

        if (sub === 'settings') {
          repos.userStates.clear(userId);
          const counts = repos.questions.countByLevel('intimate_night');
          await renderer.renderForUser(
            ctx.api,
            userId,
            buildSettingsView(repos, coupleIds, userId, counts),
            { fallbackChatId: chatId }
          );
          await ctx.answerCallbackQuery();
          return;
        }
      }

      if (domain === 'history' && parts[1] === 'view') {
        const sessionId = parsePositiveInt(parts[2]);
        const roundIdx = parts[3] === '0' ? 0 : (parsePositiveInt(parts[3]) ?? 0);

        if (!sessionId) {
          await ctx.answerCallbackQuery({ text: 'Некорректная сессия.' });
          return;
        }

        const session = sessionManager.getAuthorizedSession(sessionId, userId);
        if (!session) {
          await ctx.answerCallbackQuery({ text: 'Нет доступа к этой сессии.', show_alert: true });
          return;
        }

        const rounds = repos.history.getSessionRoundDetails(session.id);
        await renderer.renderForUser(
          ctx.api,
          userId,
          buildHistoryDetailView(session.id, rounds, roundIdx),
          { fallbackChatId: chatId }
        );
        await ctx.answerCallbackQuery();
        return;
      }

      if (domain === 'settings') {
        const coupleIds = accessControl.getCoupleIds(userId);
        if (!coupleIds) {
          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            botUsername: ctx.me?.username,
          });
          await ctx.answerCallbackQuery({ text: 'Сначала подключите партнёра.' });
          return;
        }

        if (parts[1] === 'rename') {
          repos.userStates.set(userId, 'awaiting_display_name', null, null);
          await renderer.renderForUser(ctx.api, userId, buildRenamePromptView(), {
            fallbackChatId: chatId,
          });
          await ctx.answerCallbackQuery();
          return;
        }
        if (parts[1] === 'rename_cancel') {
          repos.userStates.clear(userId);
          const counts = repos.questions.countByLevel('intimate_night');
          await renderer.renderForUser(
            ctx.api,
            userId,
            buildSettingsView(repos, coupleIds, userId, counts),
            { fallbackChatId: chatId }
          );
          await ctx.answerCallbackQuery();
          return;
        }
      }

      if (domain === 'game') {
        const gameKey = parts[1];
        const action = parts[2];
        const args = parts.slice(3);

        if (!gameKey || !action) {
          await ctx.answerCallbackQuery({ text: 'Некорректная команда игры.' });
          return;
        }

        const result = await gameManager.handleGameCallback(
          ctx.api,
          gameKey,
          action,
          args,
          userId,
          chatId,
          data
        );

        if (result.unpaired) {
          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            botUsername: ctx.me?.username,
          });
        } else if (result.returnToMainMenu) {
          const ongoing = sessionManager.getOngoingSession(userId);
          const gameName = ongoing ? gameManager.getModule(ongoing.game_key)?.name : undefined;
          await renderer.renderForUser(ctx.api, userId, buildMainMenuView(ongoing, gameName), {
            session: ongoing,
            fallbackChatId: chatId,
          });
        }

        await ctx.answerCallbackQuery(
          result.alertText ? { text: result.alertText, show_alert: true } : undefined
        );
        return;
      }

      await ctx.answerCallbackQuery({ text: 'Неизвестное действие.' });
    } catch (err) {
      logger.error('Error handling callback query', { userId, err });
      try {
        await ctx.answerCallbackQuery({
          text: 'Произошла ошибка. Попробуйте ещё раз.',
          show_alert: true,
        });
      } catch {
        // ignore secondary callback error
      }
    }
  });
}
