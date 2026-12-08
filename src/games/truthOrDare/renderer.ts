import { InlineKeyboard } from 'grammy';
import { RenderedView, RenderViewContext } from '../../types/index.js';
import { escapeHtml, formatLevelBadge } from '../../utils/helpers.js';
import { TruthOrDareViewData } from './service.js';

const PREFIX = 'game:truth_or_dare';

export class TruthOrDareRenderer {
  render(
    data: TruthOrDareViewData,
    _viewerTelegramId: number,
    _isGroupView = false,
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
      return this.renderTurnChoice(data);
    }

    return this.renderCard(data, renderCtx);
  }

  private renderPlayModeSelect(): RenderedView {
    const text = [
      '🎲 <b>ПРАВДА ИЛИ ДЕЙСТВИЕ 18+</b>',
      '',
      'Как вы играете сегодня?',
      '',
      '🌐 <b>Онлайн</b> — задания под расстояние (голосовые, фото, кружочки, секстинг).',
      '🛋 <b>Вживую</b> — задания на прикосновения, поцелуи, позы и ласки рядом.',
      '',
      '<i>Формат всегда можно переключить перед стартом или в Настройках.</i>',
    ].join('\n');

    const kb = new InlineKeyboard()
      .text('🌐 Онлайн (на расстоянии)', `${PREFIX}:mode:online`)
      .row()
      .text('🛋 Вживую (рядом)', `${PREFIX}:mode:in_person`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderLevelSelect(data: TruthOrDareViewData): RenderedView {
    const { session, counts } = data;
    const isInPerson = session.play_mode === 'in_person';
    const modeLine = isInPerson
      ? 'Формат: <b>🛋 Вживую</b> (задания на близость рядом)'
      : 'Формат: <b>🌐 Онлайн</b> (задания на расстоянии)';
    const toggleBtnLabel = isInPerson
      ? '🔄 Переключить на: 🌐 Онлайн'
      : '🔄 Переключить на: 🛋 Вживую';

    const text = [
      '🎲 <b>ПРАВДА ИЛИ ДЕЙСТВИЕ 18+</b>',
      '',
      modeLine,
      '',
      'Выберите уровень смелости:',
      `🌸 <b>EASY</b> — флирт и нежные задания (${counts.total.EASY})`,
      `✨ <b>MEDIUM</b> — откровенно и чувственно (${counts.total.MEDIUM})`,
      `🔥 <b>HOT</b> — жёстко 18+ без тормозов (${counts.total.HOT})`,
    ].join('\n');

    const kb = new InlineKeyboard()
      .text(`🌸 EASY (${counts.total.EASY})`, `${PREFIX}:lvl:EASY`)
      .row()
      .text(`✨ MEDIUM (${counts.total.MEDIUM})`, `${PREFIX}:lvl:MEDIUM`)
      .row()
      .text(`🔥 HOT (${counts.total.HOT})`, `${PREFIX}:lvl:HOT`)
      .row()
      .text(toggleBtnLabel, `${PREFIX}:toggle_mode`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderTurnChoice(data: TruthOrDareViewData): RenderedView {
    const { session, turnUser } = data;
    const levelBadge = session.level ? formatLevelBadge(session.level) : '🎲';
    const modeBadge = session.play_mode === 'in_person' ? '🛋 Вживую' : '🌐 Онлайн';

    const text = [
      '🎲 <b>ПРАВДА ИЛИ ДЕЙСТВИЕ 18+</b>',
      '',
      `Раунд ${session.current_round} · ${levelBadge} · ${modeBadge}`,
      '',
      `Сейчас ход: <b>👤 ${escapeHtml(turnUser.display_name)}</b>`,
      '',
      'Выбирай карточку:',
    ].join('\n');

    const kb = new InlineKeyboard()
      .text('💬 Правда', `${PREFIX}:pick:truth`)
      .text('⚡ Действие', `${PREFIX}:pick:dare`)
      .row()
      .text('⏸ Пауза', `${PREFIX}:pause`)
      .text('🏁 Завершить', `${PREFIX}:finish`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderCard(data: TruthOrDareViewData, renderCtx?: RenderViewContext): RenderedView {
    const { session, question, cardType, turnUser, answers } = data;
    const levelBadge = session.level ? formatLevelBadge(session.level) : '';
    const modeBadge = session.play_mode === 'in_person' ? '🛋 Вживую' : '🌐 Онлайн';
    const typeTitle = cardType === 'truth' ? '💬 <b>ПРАВДА</b>' : '⚡ <b>ДЕЙСТВИЕ</b>';

    const lines = [
      '🎲 <b>ПРАВДА ИЛИ ДЕЙСТВИЕ 18+</b>',
      `Раунд ${session.current_round} · ${levelBadge} · ${modeBadge}`,
      '',
      `Ход: <b>👤 ${escapeHtml(turnUser.display_name)}</b>`,
      typeTitle,
      '',
      `«${escapeHtml(question!.question_text)}»`,
    ];

    if (answers.length > 0) {
      lines.push('', `✍️ <i>Ответ: «${escapeHtml(answers[0].answer_text)}»</i>`);
    }

    const kb = new InlineKeyboard()
      .text('✅ Выполнено', `${PREFIX}:done`)
      .row()
      .text('🔄 Заменить', `${PREFIX}:reroll`)
      .text('⏭ Пропуск', `${PREFIX}:skip`)
      .row();

    if (
      cardType === 'truth' &&
      session.play_mode === 'online' &&
      answers.length === 0 &&
      !renderCtx?.isInlineView
    ) {
      kb.text('✍️ Написать ответ в карточку', `${PREFIX}:ans`).row();
    }

    kb.text('⏸ Пауза', `${PREFIX}:pause`)
      .text('🏠 Главное меню', 'menu:main');

    return { text: lines.join('\n'), replyMarkup: kb, parseMode: 'HTML' };
  }

  renderAwaitingTruthAnswerPrompt(data: TruthOrDareViewData): RenderedView {
    const { session, question, turnUser } = data;
    const text = [
      '✍️ <b>ОТВЕТ НА «ПРАВДУ»</b>',
      '',
      `Раунд ${session.current_round} · 👤 ${escapeHtml(turnUser.display_name)}`,
      question ? `«${escapeHtml(question.question_text)}»` : '',
      '',
      'Напишите ваш ответ текстовым сообщением — он появится в карточке, и ход перейдёт дальше.',
    ].join('\n');

    const kb = new InlineKeyboard().text('↩️ Назад к карточке', `${PREFIX}:back`);
    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderPaused(data: TruthOrDareViewData): RenderedView {
    const { session } = data;
    const levelText = session.level ? formatLevelBadge(session.level) : '—';

    const text = [
      '⏸ <b>ИГРА НА ПАУЗЕ</b>',
      '',
      '🎲 <b>Правда или действие 18+</b>',
      `Уровень: ${levelText} · Раунд ${session.current_round}`,
      '',
      'Сессия сохранена. Продолжить можно в любой момент.',
    ].join('\n');

    const kb = new InlineKeyboard()
      .text('▶️ Продолжить игру', `${PREFIX}:resume`)
      .row()
      .text('🏁 Завершить игру', `${PREFIX}:finish`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderCompleted(data: TruthOrDareViewData): RenderedView {
    const { session } = data;
    const levelText = session.level ? formatLevelBadge(session.level) : '—';
    const playedRounds = Math.max(0, session.current_round - (session.current_question_id ? 0 : 1));

    const text = [
      '✨ <b>ИГРА ЗАВЕРШЕНА</b>',
      '',
      '🎲 <b>Правда или действие 18+</b>',
      `Уровень: ${levelText} · Сыграно ходов: ${playedRounds}`,
      '',
      'Хотите сыграть новый цикл или выбрать другой уровень?',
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
}
