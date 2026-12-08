import { Bot, Context, InlineKeyboard, InlineQueryResultBuilder } from 'grammy';
import { buildMainMenuView } from '../../keyboards/mainMenu.js';
import { escapeHtml } from '../../utils/helpers.js';
import { logger } from '../../utils/logger.js';
import { buildStatsView } from '../views.js';
import { HandlerDeps } from './start.js';

export function registerInlineHandlers(bot: Bot<Context>, deps: HandlerDeps): void {
  const { repos, accessControl, sessionManager, gameManager } = deps;

  bot.on('inline_query', async (ctx) => {
    const userId = ctx.from.id;
    const query = ctx.inlineQuery.query.trim().toLowerCase();
    const botUsername = ctx.me?.username;

    try {
      const couple = accessControl.getActiveCouple(userId);

      if (!couple || couple.user_2_id === null) {
        const inviteRes = repos.couples.createOrRefreshInvite(userId, false);
        if (!inviteRes.ok || !inviteRes.couple.invite_code) {
          logger.info('Answered inline_query (unpaired, no invite)', { userId, resultsCount: 0 });
          await ctx.answerInlineQuery([], { cache_time: 0, is_personal: true });
          return;
        }

        const code = inviteRes.couple.invite_code;
        const inviteText = [
          '🔗 <b>ПРИГЛАШЕНИЕ В ПРИВАТНУЮ ПАРУ</b>',
          '',
          `Код приглашения: <code>${escapeHtml(code)}</code>`,
          '',
          'Нажмите кнопку ниже, чтобы связаться и играть вдвоём прямо в нашей переписке!',
        ].join('\n');

        const inviteKb = new InlineKeyboard().text(
          '🤝 Принять приглашение',
          `pair:accept:${code}`
        );

        const result = InlineQueryResultBuilder.article(
          `invite_${code}`,
          `🔗 Пригласить партнёра в пару (код ${code})`,
          {
            description: 'Отправь в личку собеседнику — он нажмёт 1 кнопку и вы станете парой',
            reply_markup: inviteKb,
          }
        ).text(inviteText, { parse_mode: 'HTML' });

        logger.info('Answered inline_query (unpaired invite)', { userId, resultsCount: 1 });
        await ctx.answerInlineQuery([result], {
          cache_time: 0,
          is_personal: true,
        });
        return;
      }

      const ongoing = sessionManager.getOngoingSession(userId);
      const ongoingModule = ongoing ? gameManager.getModule(ongoing.game_key) : undefined;
      const results = [];

      if (ongoing && ongoingModule) {
        const currentView = ongoingModule.render(ongoing, 0, true, {
          isGroupView: true,
          isInlineView: true,
          botUsername,
        });
        results.push(
          InlineQueryResultBuilder.article(
            `resume_${ongoing.id}`,
            `▶️ Продолжить: ${ongoingModule.emoji} ${ongoingModule.name}`,
            {
              description: `Раунд ${ongoing.current_round} · Откроет текущую карточку игры`,
              reply_markup: currentView.replyMarkup,
            }
          ).text(currentView.text, { parse_mode: 'HTML' })
        );
      }

      const mainView = buildMainMenuView(ongoing, ongoingModule?.name);
      results.push(
        InlineQueryResultBuilder.article('menu_main', '❤️ Главное меню пары', {
          description: 'Выбрать игру, статистику, историю или настройки',
          reply_markup: mainView.replyMarkup,
        }).text(mainView.text, { parse_mode: 'HTML' })
      );

      results.push(
        InlineQueryResultBuilder.article('play_fantasy_match', '🔥 Совпадение фантазий', {
          description: 'Тайное голосование по идеям 18+ (Хочу / Может быть / Не моё)',
          reply_markup: new InlineKeyboard()
            .text('🔥 Начать «Совпадение фантазий»', 'menu:play:fantasy_match')
            .row()
            .text('🏠 Главное меню', 'menu:main'),
        }).text(
          [
            '🔥 <b>СОВПАДЕНИЕ ФАНТАЗИЙ</b>',
            '',
            'Выбирайте идеи 18+ втайне друг от друга — откроются только общие желания!',
          ].join('\n'),
          { parse_mode: 'HTML' }
        )
      );

      results.push(
        InlineQueryResultBuilder.article('play_intimate_night', '🌙 Наша интимная ночь', {
          description: 'Вопросы для пары (онлайн или вживую)',
          reply_markup: new InlineKeyboard()
            .text('🌙 Начать «Наша интимная ночь»', 'menu:play:intimate_night')
            .row()
            .text('🏠 Главное меню', 'menu:main'),
        }).text(
          [
            '🌙 <b>НАША ИНТИМНАЯ НОЧЬ</b>',
            '',
            'Откровенные вопросы на сближение — онлайн (со скрытыми ответами) или вживую.',
          ].join('\n'),
          { parse_mode: 'HTML' }
        )
      );

      results.push(
        InlineQueryResultBuilder.article('play_truth_or_dare', '🎲 Правда или действие 18+', {
          description: 'Откровенные вопросы и смелые задания (Онлайн / Вживую)',
          reply_markup: new InlineKeyboard()
            .text('🎲 Начать «Правда или действие»', 'menu:play:truth_or_dare')
            .row()
            .text('🏠 Главное меню', 'menu:main'),
        }).text(
          [
            '🎲 <b>ПРАВДА ИЛИ ДЕЙСТВИЕ 18+</b>',
            '',
            'По очереди выбирайте 💬 Правду или ⚡ Действие — для расстояния или вживую.',
          ].join('\n'),
          { parse_mode: 'HTML' }
        )
      );

      const stats = repos.history.getStats(couple.user_1_id, couple.user_2_id);
      const statsView = buildStatsView(stats);
      results.push(
        InlineQueryResultBuilder.article('stats', '📊 Наша статистика', {
          description: `Сессий: ${stats.totalSessions} · Вопросов вместе: ${stats.totalQuestionsAnsweredTogether}`,
          reply_markup: statsView.replyMarkup,
        }).text(statsView.text, { parse_mode: 'HTML' })
      );

      const filtered = query
        ? results.filter((r) => r.title.toLowerCase().includes(query))
        : results;

      const finalResults = filtered.length > 0 ? filtered : results;
      logger.info('Answered inline_query (paired)', {
        userId,
        resultsCount: finalResults.length,
      });

      await ctx.answerInlineQuery(finalResults, {
        cache_time: 0,
        is_personal: true,
      });
    } catch (err) {
      logger.error('Error handling inline_query', { userId, err });
      try {
        await ctx.answerInlineQuery([], { cache_time: 0, is_personal: true });
      } catch {
        // ignore
      }
    }
  });

  bot.on('chosen_inline_result', async (ctx) => {
    const inlineMessageId = ctx.chosenInlineResult.inline_message_id;
    if (!inlineMessageId) return;

    const userId = ctx.from.id;
    const couple = accessControl.getActiveCouple(userId);
    if (!couple) return;

    repos.couples.updateInlineMessageAnchor(couple.id, inlineMessageId);
    const ongoing = sessionManager.getOngoingSession(userId);
    if (ongoing) {
      repos.sessions.updateInlineMessageAnchor(ongoing.id, inlineMessageId);
    }
  });
}
