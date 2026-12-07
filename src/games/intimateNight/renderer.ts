import { InlineKeyboard } from 'grammy';
import { RenderedView, RenderViewContext } from '../../types/index.js';
import { escapeHtml, formatLevelBadge } from '../../utils/helpers.js';
import { IntimateNightViewData } from './service.js';

const PREFIX = 'game:intimate_night';

export class IntimateNightRenderer {
  render(
    data: IntimateNightViewData,
    viewerTelegramId: number,
    isGroupView = false,
    renderCtx?: RenderViewContext
  ): RenderedView {
    const { session } = data;

    if (session.status === 'selecting_level') {
      if (!data.playModeConfigured) {
        return this.renderPlayModeSelect();
      }
      return this.renderLevelSelect(data);
    }

    if (session.status === 'paused') {
      return this.renderPaused(data);
    }

    if (session.status === 'completed') {
      return this.renderCompleted(data);
    }

    if (!data.question) {
      return this.renderCompleted(data);
    }

    if (session.play_mode === 'in_person') {
      return this.renderInPersonQuestion(data);
    }

    const user1Answered = data.answers.some((a) => a.user_id === session.user_1_id);
    const user2Answered = data.answers.some((a) => a.user_id === session.user_2_id);

    if (user1Answered && user2Answered) {
      return this.renderReveal(data, renderCtx);
    }

    return this.renderQuestion(
      data,
      viewerTelegramId,
      user1Answered,
      user2Answered,
      isGroupView,
      renderCtx
    );
  }

  private renderPlayModeSelect(): RenderedView {
    const text = [
      '🌙 <b>НАША ИНТИМНАЯ НОЧЬ</b>',
      '',
      'Как вы играете сегодня?',
      '',
      '🌐 <b>Онлайн</b> — каждый отвечает текстом, ответы скрыты, пока не ответят оба.',
      '🛋 <b>Вживую</b> — вы рядом, читаете вопрос вслух и просто переходите к следующему.',
      '',
      '<i>Формат можно будет в любой момент переключить перед стартом или в Настройках.</i>',
    ].join('\n');

    const kb = new InlineKeyboard()
      .text('🌐 Онлайн (на расстоянии)', `${PREFIX}:mode:online`)
      .row()
      .text('🛋 Вживую (рядом)', `${PREFIX}:mode:in_person`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderLevelSelect(data: IntimateNightViewData): RenderedView {
    const { levelCounts, session } = data;
    const isInPerson = session.play_mode === 'in_person';
    const modeLine = isInPerson
      ? 'Формат: <b>🛋 Вживую</b> (читаем вопрос и жмём «Следующий»)'
      : 'Формат: <b>🌐 Онлайн</b> (ответы скрыты, пока не ответят оба)';
    const toggleBtnLabel = isInPerson
      ? '🔄 Переключить на: 🌐 Онлайн'
      : '🔄 Переключить на: 🛋 Вживую';

    const text = [
      '🌙 <b>НАША ИНТИМНАЯ НОЧЬ</b>',
      '',
      modeLine,
      '',
      'Выберите уровень близости на этот вечер:',
      `🌸 <b>EASY</b> — нежные и тёплые вопросы (${levelCounts.EASY})`,
      `✨ <b>MEDIUM</b> — откровенные разговоры (${levelCounts.MEDIUM})`,
      `🔥 <b>HOT</b> — самые смелые желания (${levelCounts.HOT})`,
    ].join('\n');

    const kb = new InlineKeyboard()
      .text(`🌸 EASY (${levelCounts.EASY})`, `${PREFIX}:lvl:EASY`)
      .row()
      .text(`✨ MEDIUM (${levelCounts.MEDIUM})`, `${PREFIX}:lvl:MEDIUM`)
      .row()
      .text(`🔥 HOT (${levelCounts.HOT})`, `${PREFIX}:lvl:HOT`)
      .row()
      .text(toggleBtnLabel, `${PREFIX}:toggle_mode`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderInPersonQuestion(data: IntimateNightViewData): RenderedView {
    const { session, question } = data;
    const levelBadge = session.level ? formatLevelBadge(session.level) : '🌙';

    const text = [
      '🌙 <b>НАША ИНТИМНАЯ НОЧЬ</b>',
      '',
      `Раунд ${session.current_round} · 🛋 Вживую`,
      levelBadge,
      '',
      '<b>Вопрос:</b>',
      `«${escapeHtml(question!.question_text)}»`,
      '',
      '<i>Обсудите ответ вживую и нажимайте «Следующий вопрос».</i>',
    ].join('\n');

    const kb = new InlineKeyboard()
      .text('🔥 Следующий вопрос', `${PREFIX}:next`)
      .row()
      .text('⏭ Пропустить', `${PREFIX}:skip`)
      .text('⏸ Пауза', `${PREFIX}:pause`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderQuestion(
    data: IntimateNightViewData,
    viewerTelegramId: number,
    user1Answered: boolean,
    user2Answered: boolean,
    isGroupView: boolean,
    renderCtx?: RenderViewContext
  ): RenderedView {
    const { session, question, user1, user2 } = data;
    const levelBadge = session.level ? formatLevelBadge(session.level) : '🌙';
    const isInlineView = Boolean(renderCtx?.isInlineView);
    const botUsername = renderCtx?.botUsername;

    const status1 = user1Answered
      ? `❤️ ${escapeHtml(user1.display_name)} — ответ получен`
      : `⏳ ${escapeHtml(user1.display_name)} — ожидаем ответ`;
    const status2 = user2Answered
      ? `❤️ ${escapeHtml(user2.display_name)} — ответ получен`
      : `⏳ ${escapeHtml(user2.display_name)} — ожидаем ответ`;

    const lines = [
      '🌙 <b>НАША ИНТИМНАЯ НОЧЬ</b>',
      '',
      `Раунд ${session.current_round}`,
      levelBadge,
      '',
      '<b>Вопрос:</b>',
      `«${escapeHtml(question!.question_text)}»`,
      '',
      '<b>Статус:</b>',
      status1,
      status2,
    ];

    const kb = new InlineKeyboard();

    if (isInlineView && botUsername) {
      lines.push(
        '',
        '<i>Нажмите «✍️ Ответить в боте», отправьте ответ там — эта карточка обновится сама.</i>'
      );
      kb.url('✍️ Ответить в боте', `https://t.me/${botUsername}?start=ans_${session.id}`).row();
    } else if (isGroupView) {
      lines.push(
        '',
        '<i>Нажмите «✍️ Ответить» или сделайте Reply на это сообщение, чтобы ответить.</i>'
      );
      kb.text('✍️ Ответить', `${PREFIX}:ans`);
      if (user1Answered || user2Answered) {
        kb.text('🔄 Изменить мой ответ', `${PREFIX}:edit`);
      }
      kb.row();
    } else {
      const viewerHasAnswered =
        (viewerTelegramId === session.user_1_id && user1Answered) ||
        (viewerTelegramId === session.user_2_id && user2Answered);

      if (viewerHasAnswered) {
        lines.push('', '<i>Ваш ответ сохранён и скрыт до ответа партнёра.</i>');
        kb.text('🔄 Изменить мой ответ', `${PREFIX}:edit`).row();
      } else {
        kb.text('✍️ Ответить', `${PREFIX}:ans`).row();
      }
    }

    kb.text('⏭ Пропустить вопрос', `${PREFIX}:skip`)
      .text('⏸ Пауза', `${PREFIX}:pause`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text: lines.join('\n'), replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderReveal(data: IntimateNightViewData, renderCtx?: RenderViewContext): RenderedView {
    const { session, question, user1, user2, answers } = data;
    const levelText = session.level ? formatLevelBadge(session.level) : '';
    const answer1 = answers.find((a) => a.user_id === session.user_1_id)?.answer_text ?? '—';
    const answer2 = answers.find((a) => a.user_id === session.user_2_id)?.answer_text ?? '—';
    const isInlineView = Boolean(renderCtx?.isInlineView);
    const botUsername = renderCtx?.botUsername;

    const text = [
      '❤️ <b>НАШИ ОТВЕТЫ</b>',
      '',
      `Раунд ${session.current_round} — ${levelText}`,
      `<i>«${escapeHtml(question!.question_text)}»</i>`,
      '',
      `👤 <b>${escapeHtml(user1.display_name)}:</b>`,
      `«${escapeHtml(answer1)}»`,
      '',
      `👩 <b>${escapeHtml(user2.display_name)}:</b>`,
      `«${escapeHtml(answer2)}»`,
    ].join('\n');

    const kb = new InlineKeyboard()
      .text('🔥 Следующий вопрос', `${PREFIX}:next`)
      .row();

    if (isInlineView && botUsername) {
      kb.url('🔄 Изменить ответ в боте', `https://t.me/${botUsername}?start=ans_${session.id}`).row();
    } else {
      kb.text('🔄 Изменить мой ответ', `${PREFIX}:edit`).row();
    }

    kb.text('🏁 Завершить игру', `${PREFIX}:finish`)
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderPaused(data: IntimateNightViewData): RenderedView {
    const { session } = data;
    const levelText = session.level ? formatLevelBadge(session.level) : '—';

    const text = [
      '⏸ <b>ИГРА НА ПАУЗЕ</b>',
      '',
      '🌙 <b>Наша интимная ночь</b>',
      `Уровень: ${levelText}`,
      `Текущий раунд: ${session.current_round}`,
      '',
      'Сессия сохранена. Вы можете продолжить в любой момент.',
    ].join('\n');

    const kb = new InlineKeyboard()
      .text('▶️ Продолжить игру', `${PREFIX}:resume`)
      .row()
      .text('🏁 Завершить игру', `${PREFIX}:finish`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderCompleted(data: IntimateNightViewData): RenderedView {
    const { session } = data;
    const levelText = session.level ? formatLevelBadge(session.level) : '—';

    const text = [
      '✨ <b>ЦИКЛ ВОПРОСОВ ЗАВЕРШЁН</b>',
      '',
      '🌙 <b>Наша интимная ночь</b>',
      `Уровень: ${levelText}`,
      `Сыграно раундов: ${session.current_round}`,
      '',
      'Вопросы этого уровня закончились или игра завершена. Хотите начать новый цикл?',
    ].join('\n');

    const kb = new InlineKeyboard();
    if (session.level) {
      kb.text('🔄 Начать новый цикл', `${PREFIX}:new_cycle:${session.level}`).row();
    }
    kb.text('🎯 Выбрать другой уровень', `${PREFIX}:new_lvl`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  renderAwaitingAnswerPrompt(
    data: IntimateNightViewData,
    isOverwrite: boolean
  ): RenderedView {
    const { session, question } = data;
    const title = isOverwrite ? '🔄 <b>ИЗМЕНЕНИЕ ОТВЕТА</b>' : '✍️ <b>ВАШ ОТВЕТ</b>';
    const questionText = question ? `«${escapeHtml(question.question_text)}»` : '';

    const text = [
      title,
      '',
      `Раунд ${session.current_round}`,
      questionText,
      '',
      'Отправьте ваш ответ текстовым сообщением в этот чат.',
      '<i>Партнёр не увидит его, пока не ответите вы оба.</i>',
    ].join('\n');

    const kb = new InlineKeyboard().text('↩️ Назад к вопросу', `${PREFIX}:back`);

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  renderConfirmOverwritePrompt(
    data: IntimateNightViewData,
    hasPendingNewText: boolean,
    actorName?: string
  ): RenderedView {
    const { question } = data;
    const questionText = question ? `«${escapeHtml(question.question_text)}»` : '';
    const who = actorName ? `<b>${escapeHtml(actorName)}</b>: ` : '';
    const promptLine = hasPendingNewText
      ? `${who}у вас уже есть сохранённый ответ на этот вопрос. Заменить его новым текстом?`
      : `${who}у вас уже есть сохранённый ответ на этот вопрос. Хотите перезаписать его?`;

    const text = [
      '⚠️ <b>ПОДТВЕРЖДЕНИЕ ИЗМЕНЕНИЯ</b>',
      '',
      questionText,
      '',
      promptLine,
    ].join('\n');

    const kb = new InlineKeyboard()
      .text('✅ Да, перезаписать', `${PREFIX}:ow_yes`)
      .text('↩️ Отмена', `${PREFIX}:ow_no`);

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }
}
