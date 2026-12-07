import { Bot, Context, InlineKeyboard } from 'grammy';
import { isGroupChatType } from '../../core/accessControl.js';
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
import { attemptJoinWithCode, renderOnboardingForUser, renderViewInContext } from './pairing.js';
import { HandlerDeps } from './start.js';

const HISTORY_PAGE_SIZE = 5;

export function registerCallbackHandlers(bot: Bot<Context>, deps: HandlerDeps): void {
  const { repos, accessControl, sessionManager, gameManager } = deps;

  bot.on('callback_query:data', async (ctx) => {
    const userId = ctx.from.id;
    const chatId = ctx.chat?.id ?? userId;
    const inlineMessageId = ctx.callbackQuery.inline_message_id;
    const isInlineMode = Boolean(inlineMessageId);
    const isGroupChat = !isInlineMode && isGroupChatType(ctx.chat?.type);
    const botUsername = ctx.me?.username;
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

        if (action === 'accept') {
          const code = parts[2] ?? '';
          const joinRes = await attemptJoinWithCode(ctx.api, deps, userId, chatId, code, {
            isGroupChat,
            inlineMessageId,
          });
          if (!joinRes.joined) {
            await ctx.answerCallbackQuery({
              text: joinRes.errorText,
              show_alert: true,
            });
            return;
          }
          await ctx.answerCallbackQuery({ text: '❤️ Вы теперь в паре!' });
          return;
        }

        if (action === 'invite' || action === 'refresh') {
          repos.userStates.clear(userId);
          const res = repos.couples.createOrRefreshInvite(
            userId,
            action === 'refresh',
            isGroupChat ? chatId : undefined
          );
          if (!res.ok) {
            if (res.reason === 'group_taken_by_other') {
              await ctx.answerCallbackQuery({
                text: 'Эта беседа уже привязана к другой паре.',
                show_alert: true,
              });
              return;
            }
            const couple = accessControl.getActiveCouple(userId);
            const ongoing = sessionManager.getOngoingSession(userId);
            const gameName = ongoing ? gameManager.getModule(ongoing.game_key)?.name : undefined;
            await renderViewInContext(
              ctx.api,
              deps,
              { isGroupChat, inlineMessageId, chatId, userId, couple, session: ongoing },
              buildMainMenuView(ongoing, gameName)
            );
            await ctx.answerCallbackQuery({ text: 'Вы уже в паре!' });
            return;
          }

          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            isGroupChat,
            inlineMessageId,
            botUsername,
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
            isGroupChat,
            inlineMessageId,
            botUsername,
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
          if (isInlineMode) {
            await ctx.answerCallbackQuery({
              text: 'В личной переписке используйте кнопку «🤝 Принять приглашение» или введите код в самом боте.',
              show_alert: true,
            });
            return;
          }
          repos.userStates.set(
            userId,
            'awaiting_pair_code',
            null,
            isGroupChat ? JSON.stringify({ groupChatId: chatId }) : null
          );
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, chatId, userId },
            buildEnterPairCodeView()
          );
          await ctx.answerCallbackQuery(
            isGroupChat ? { text: 'Отправьте 6-значный код в беседу.' } : undefined
          );
          return;
        }

        if (action === 'back') {
          repos.userStates.clear(userId);
          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            isGroupChat,
            inlineMessageId,
            botUsername,
          });
          await ctx.answerCallbackQuery();
          return;
        }

        if (action === 'unbind_group') {
          const couple = accessControl.getActiveCouple(userId);
          if (!couple) {
            await ctx.answerCallbackQuery();
            return;
          }
          const updated = repos.couples.unbindGroupChat(couple.id) ?? couple;
          const counts = repos.questions.countByLevel('intimate_night');
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple: updated },
            buildSettingsView(repos, updated, userId, counts)
          );
          await ctx.answerCallbackQuery({ text: 'Беседа отвязана. Можно играть в личных чатах.' });
          return;
        }

        if (action === 'unpair_ask') {
          const couple = accessControl.getActiveCouple(userId);
          if (!couple) {
            await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
              isGroupChat,
              inlineMessageId,
              botUsername,
            });
            await ctx.answerCallbackQuery();
            return;
          }
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple },
            buildUnpairConfirmView()
          );
          await ctx.answerCallbackQuery();
          return;
        }

        if (action === 'unpair_yes') {
          const unpaired = repos.couples.unpairUser(userId);
          if (isInlineMode && inlineMessageId) {
            await deps.renderer.renderToInline(ctx.api, inlineMessageId, {
              text: '💔 <b>Связь с парой разорвана.</b>\n\nВы можете вызвать бота заново через @' + (botUsername || 'бота') + ' или открыть личку с ботом.',
              replyMarkup: new InlineKeyboard(),
              parseMode: 'HTML',
            });
          } else if (isGroupChat) {
            await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
              isGroupChat: true,
              botUsername,
              noticeText: 'Связь с парой разорвана.',
            });
          } else if (unpaired) {
            const members = [unpaired.user_1_id, unpaired.user_2_id].filter(
              (id): id is number => id !== null
            );
            for (const memberId of members) {
              await renderOnboardingForUser(
                ctx.api,
                deps,
                memberId,
                memberId === userId ? chatId : memberId,
                {
                  botUsername,
                  noticeText: memberId === userId ? undefined : 'Партнёр отвязался от пары.',
                }
              );
            }
          } else {
            await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
              botUsername,
            });
          }
          await ctx.answerCallbackQuery({ text: 'Связь с парой разорвана.' });
          return;
        }
      }

      if (domain === 'menu') {
        const sub = parts[1];
        let couple = accessControl.getActiveCouple(userId);

        if (!couple || couple.user_2_id === null) {
          repos.userStates.clear(userId);
          if (isInlineMode) {
            await ctx.answerCallbackQuery({
              text: 'Сначала свяжитесь с партнёром в боте или через приглашение @бота.',
              show_alert: true,
            });
            return;
          }
          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            isGroupChat,
            botUsername,
            noticeText: 'Сначала свяжитесь с партнёром по коду или ссылке.',
          });
          await ctx.answerCallbackQuery({ text: 'Сначала подключите партнёра.' });
          return;
        }

        if (isGroupChat && couple.group_chat_id !== chatId) {
          const bindRes = repos.couples.bindGroupChat(couple.id, chatId);
          if (!bindRes.ok) {
            await ctx.answerCallbackQuery({
              text: 'Эта беседа привязана к другой паре.',
              show_alert: true,
            });
            return;
          }
          couple = bindRes.couple;
        }

        if (sub === 'main') {
          repos.userStates.clear(userId);
          const ongoing = sessionManager.getOngoingSession(userId);
          const gameName = ongoing ? gameManager.getModule(ongoing.game_key)?.name : undefined;
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple, session: ongoing },
            buildMainMenuView(ongoing, gameName)
          );
          await ctx.answerCallbackQuery();
          return;
        }

        if (sub === 'games') {
          repos.userStates.clear(userId);
          const ongoing = sessionManager.getOngoingSession(userId);
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple, session: ongoing },
            buildGamesMenuView(gameManager.getModules(), ongoing)
          );
          await ctx.answerCallbackQuery();
          return;
        }

        if (sub === 'resume') {
          repos.userStates.clear(userId);
          const rendered = await gameManager.renderOngoingSessionForUser(
            ctx.api,
            userId,
            chatId,
            { isGroupChat, inlineMessageId, botUsername }
          );
          if (!rendered) {
            await renderViewInContext(
              ctx.api,
              deps,
              { isGroupChat, inlineMessageId, chatId, userId, couple },
              buildMainMenuView(null)
            );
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
          const { result, unpaired } = await gameManager.startGame(
            ctx.api,
            gameKey,
            userId,
            chatId,
            { isGroupChat, inlineMessageId, botUsername }
          );
          if (unpaired && !isInlineMode) {
            await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
              isGroupChat,
              botUsername,
            });
          }
          await ctx.answerCallbackQuery(
            result.alertText ? { text: result.alertText, show_alert: true } : undefined
          );
          return;
        }

        if (sub === 'stats') {
          repos.userStates.clear(userId);
          const stats = repos.history.getStats(couple.user_1_id, couple.user_2_id!);
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple },
            buildStatsView(stats)
          );
          await ctx.answerCallbackQuery();
          return;
        }

        if (sub === 'history') {
          repos.userStates.clear(userId);
          const page = parsePositiveInt(parts[2]) ?? (parts[2] === '0' ? 0 : 0);
          const { items, total } = repos.history.listCompletedHistory(
            couple.user_1_id,
            couple.user_2_id!,
            HISTORY_PAGE_SIZE,
            page * HISTORY_PAGE_SIZE
          );
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple },
            buildHistoryListView(items, total, page, HISTORY_PAGE_SIZE)
          );
          await ctx.answerCallbackQuery();
          return;
        }

        if (sub === 'settings') {
          repos.userStates.clear(userId);
          const counts = repos.questions.countByLevel('intimate_night');
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple },
            buildSettingsView(repos, couple, userId, counts)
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

        const couple = accessControl.getActiveCouple(userId);
        const rounds = repos.history.getSessionRoundDetails(session.id);
        await renderViewInContext(
          ctx.api,
          deps,
          { isGroupChat, inlineMessageId, chatId, userId, couple },
          buildHistoryDetailView(session.id, rounds, roundIdx, session.game_key)
        );
        await ctx.answerCallbackQuery();
        return;
      }

      if (domain === 'settings') {
        const couple = accessControl.getActiveCouple(userId);
        if (!couple) {
          if (!isInlineMode) {
            await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
              isGroupChat,
              botUsername,
            });
          }
          await ctx.answerCallbackQuery({ text: 'Сначала подключите партнёра.' });
          return;
        }

        if (parts[1] === 'rename') {
          if (isInlineMode) {
            await ctx.answerCallbackQuery({
              text: botUsername
                ? `Откройте бота @${botUsername} и смените имя в Настройках.`
                : 'Сменить имя можно в личном чате с ботом в Настройках.',
              show_alert: true,
            });
            return;
          }
          repos.userStates.set(userId, 'awaiting_display_name', null, null);
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, chatId, userId, couple },
            buildRenamePromptView()
          );
          await ctx.answerCallbackQuery(
            isGroupChat ? { text: 'Отправьте новое имя в беседу.' } : undefined
          );
          return;
        }

        if (parts[1] === 'rename_cancel') {
          repos.userStates.clear(userId);
          const counts = repos.questions.countByLevel('intimate_night');
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple },
            buildSettingsView(repos, couple, userId, counts)
          );
          await ctx.answerCallbackQuery();
          return;
        }

        if (parts[1] === 'toggle_play_mode') {
          const updated = repos.couples.togglePlayMode(couple.id) ?? couple;
          const counts = repos.questions.countByLevel('intimate_night');
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple: updated },
            buildSettingsView(repos, updated, userId, counts)
          );
          await ctx.answerCallbackQuery({
            text:
              updated.play_mode === 'in_person'
                ? 'Формат игры: 🛋 Вживую (можно сразу листать вопросы).'
                : 'Формат игры: 🌐 Онлайн (ответы обоих скрыты до раскрытия).',
          });
          return;
        }

        if (parts[1] === 'toggle_autodelete') {
          const updated = repos.couples.toggleAutoDeleteGroupAnswers(couple.id) ?? couple;
          const counts = repos.questions.countByLevel('intimate_night');
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple: updated },
            buildSettingsView(repos, updated, userId, counts)
          );
          await ctx.answerCallbackQuery({
            text:
              updated.auto_delete_group_answers === 1
                ? 'Удаление ответов в беседе включено.'
                : 'Удаление ответов в беседе выключено.',
          });
          return;
        }

        if (parts[1] === 'toggle_keep_reveals') {
          const updated = repos.couples.toggleKeepGroupReveals(couple.id) ?? couple;
          const counts = repos.questions.countByLevel('intimate_night');
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple: updated },
            buildSettingsView(repos, updated, userId, counts)
          );
          await ctx.answerCallbackQuery({
            text:
              updated.keep_group_reveals === 1
                ? 'Раскрытые ответы будут оставаться в истории беседы.'
                : 'Старые ответы будут удаляться при переходе к следующему вопросу.',
          });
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
          data,
          { isGroupChat, inlineMessageId, botUsername }
        );

        if (result.unpaired && !isInlineMode) {
          await renderOnboardingForUser(ctx.api, deps, userId, chatId, {
            isGroupChat,
            botUsername,
          });
        } else if (result.returnToMainMenu) {
          const couple = accessControl.getActiveCouple(userId);
          const ongoing = sessionManager.getOngoingSession(userId);
          const gameName = ongoing ? gameManager.getModule(ongoing.game_key)?.name : undefined;
          await renderViewInContext(
            ctx.api,
            deps,
            { isGroupChat, inlineMessageId, chatId, userId, couple, session: ongoing },
            buildMainMenuView(ongoing, gameName)
          );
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
