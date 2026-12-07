import { InlineKeyboard } from 'grammy';
import { RenderedView } from '../../types/index.js';
import { escapeHtml, formatLevelBadge } from '../../utils/helpers.js';
import {
  FantasyMatchViewData,
  FantasyVote,
  formatFantasyVoteLabel,
  isFantasyVote,
} from './service.js';

const PREFIX = 'game:fantasy_match';

export class FantasyMatchRenderer {
  render(
    data: FantasyMatchViewData,
    viewerTelegramId: number,
    isGroupView = false
  ): RenderedView {
    const { session } = data;

    if (session.status === 'selecting_level') {
      return this.renderLevelSelect(data);
    }

    if (session.status === 'paused') {
      return this.renderPaused(data);
    }

    if (session.status === 'completed' || !data.question) {
      return this.renderCompleted(data);
    }

    const a1 = data.answers.find((a) => a.user_id === session.user_1_id);
    const a2 = data.answers.find((a) => a.user_id === session.user_2_id);

    if (a1 && a2) {
      return this.renderReveal(data, a1.answer_text, a2.answer_text);
    }

    return this.renderCard(
      data,
      viewerTelegramId,
      Boolean(a1),
      Boolean(a2),
      a1?.answer_text,
      a2?.answer_text,
      isGroupView
    );
  }

  private renderLevelSelect(data: FantasyMatchViewData): RenderedView {
    const { levelCounts } = data;
    const text = [
      '🔥 <b>СОВПАДЕНИЕ ФАНТАЗИЙ</b>',
      '',
      'Выбирайте идеи втайне друг от друга: <b>Хочу</b>, <b>Может быть</b> или <b>Не моё</b>.',
      'Если кто-то нажмёт «Не моё», это не раскроется — вы увидите только <b>общие совпадения</b>!',
      '',
      `🌸 <b>EASY</b> — нежные и романтичные идеи (${levelCounts.EASY})`,
      `✨ <b>MEDIUM</b> — чувственные эксперименты (${levelCounts.MEDIUM})`,
      `🔥 <b>HOT</b> — смелые фантазии 18+ (${levelCounts.HOT})`,
    ].join('\n');

    const kb = new InlineKeyboard()
      .text(`🌸 EASY (${levelCounts.EASY})`, `${PREFIX}:lvl:EASY`)
      .row()
      .text(`✨ MEDIUM (${levelCounts.MEDIUM})`, `${PREFIX}:lvl:MEDIUM`)
      .row()
      .text(`🔥 HOT (${levelCounts.HOT})`, `${PREFIX}:lvl:HOT`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderCard(
    data: FantasyMatchViewData,
    viewerTelegramId: number,
    user1Voted: boolean,
    user2Voted: boolean,
    vote1Raw: string | undefined,
    vote2Raw: string | undefined,
    isGroupView: boolean
  ): RenderedView {
    const { session, question, user1, user2, matches } = data;
    const levelBadge = session.level ? formatLevelBadge(session.level) : '🔥';

    const status1 = user1Voted
      ? `❤️ ${escapeHtml(user1.display_name)} — выбор сделан`
      : `⏳ ${escapeHtml(user1.display_name)} — выбирает`;
    const status2 = user2Voted
      ? `❤️ ${escapeHtml(user2.display_name)} — выбор сделан`
      : `⏳ ${escapeHtml(user2.display_name)} — выбирает`;

    const lines = [
      '🔥 <b>СОВПАДЕНИЕ ФАНТАЗИЙ</b>',
      '',
      `Раунд ${session.current_round} · ${levelBadge}`,
      '',
      '<b>Фантазия:</b>',
      `«${escapeHtml(question!.question_text)}»`,
      '',
      '<b>Статус:</b>',
      status1,
      status2,
    ];

    if (!isGroupView) {
      const viewerVoteRaw =
        viewerTelegramId === session.user_1_id
          ? vote1Raw
          : viewerTelegramId === session.user_2_id
            ? vote2Raw
            : undefined;
      if (isFantasyVote(viewerVoteRaw)) {
        lines.push(
          '',
          `<i>Ваш выбор (${formatFantasyVoteLabel(viewerVoteRaw)}) скрыт до ответа партнёра. Можно поменять кнопками ниже.</i>`
        );
      }
    }

    const kb = new InlineKeyboard()
      .text('🔥 Хочу', `${PREFIX}:vote:YES`)
      .text('🤔 Может быть', `${PREFIX}:vote:MAYBE`)
      .text('🚫 Не моё', `${PREFIX}:vote:NO`)
      .row();

    if (matches.length > 0) {
      kb.text(`📋 Совпадения (${matches.length})`, `${PREFIX}:matches`).row();
    }

    kb.text('⏭ Пропустить', `${PREFIX}:skip`)
      .text('⏸ Пауза', `${PREFIX}:pause`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text: lines.join('\n'), replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderReveal(
    data: FantasyMatchViewData,
    rawVote1: string,
    rawVote2: string
  ): RenderedView {
    const { session, question, user1, user2, matches } = data;
    const levelBadge = session.level ? formatLevelBadge(session.level) : '';
    const v1: FantasyVote = isFantasyVote(rawVote1) ? rawVote1 : 'NO';
    const v2: FantasyVote = isFantasyVote(rawVote2) ? rawVote2 : 'NO';

    const lines = [
      '🔥 <b>РЕЗУЛЬТАТ РАУНДА</b>',
      '',
      `Раунд ${session.current_round} — ${levelBadge}`,
      `<i>«${escapeHtml(question!.question_text)}»</i>`,
      '',
    ];

    if (v1 === 'YES' && v2 === 'YES') {
      lines.push(
        '💖 <b>ПОЛНОЕ СОВПАДЕНИЕ!</b>',
        'Вы оба хотите это попробовать!',
        '',
        `👤 ${escapeHtml(user1.display_name)}: <b>${formatFantasyVoteLabel(v1)}</b>`,
        `👩 ${escapeHtml(user2.display_name)}: <b>${formatFantasyVoteLabel(v2)}</b>`
      );
    } else if (v1 !== 'NO' && v2 !== 'NO') {
      lines.push(
        '✨ <b>ЕСТЬ ОБЩИЙ ИНТЕРЕС!</b>',
        'Оба открыты к этой идее — отличный повод обсудить.',
        '',
        `👤 ${escapeHtml(user1.display_name)}: <b>${formatFantasyVoteLabel(v1)}</b>`,
        `👩 ${escapeHtml(user2.display_name)}: <b>${formatFantasyVoteLabel(v2)}</b>`
      );
    } else if (v1 === 'NO' && v2 === 'NO') {
      lines.push(
        '🙈 <b>НЕ СОВПАЛО</b>',
        'Эта идея не зацепила обоих — спокойно идём дальше.'
      );
    } else {
      // One voted YES/MAYBE and the other voted NO -> keep who voted what private!
      lines.push(
        '🙈 <b>НЕ СОВПАЛО</b>',
        '<i>Выборы скрыты, чтобы никому не было неловко — просто идём дальше.</i>'
      );
    }

    const kb = new InlineKeyboard()
      .text('🔥 Следующая фантазия', `${PREFIX}:next`)
      .row();

    if (matches.length > 0) {
      kb.text(`📋 Наши совпадения (${matches.length})`, `${PREFIX}:matches`).row();
    }

    kb.text('🏁 Завершить игру', `${PREFIX}:finish`)
      .text('🏠 Главное меню', 'menu:main');

    return { text: lines.join('\n'), replyMarkup: kb, parseMode: 'HTML' };
  }

  renderMatchesList(data: FantasyMatchViewData): RenderedView {
    const { matches } = data;
    const strong = matches.filter((m) => m.matchType === 'strong');
    const open = matches.filter((m) => m.matchType === 'open');

    const lines = ['📋 <b>НАШИ ОБЩИЕ ФАНТАЗИИ</b>', ''];

    if (matches.length === 0) {
      lines.push('Пока нет совпавших фантазий в этой сессии — продолжайте игру!');
    } else {
      if (strong.length > 0) {
        lines.push('💖 <b>Полное совпадение (хотим оба):</b>');
        strong.forEach((m, i) => {
          lines.push(`${i + 1}. «${escapeHtml(m.questionText)}»`);
        });
        lines.push('');
      }
      if (open.length > 0) {
        lines.push('✨ <b>Открыты к идее (есть интерес):</b>');
        open.forEach((m, i) => {
          lines.push(`${i + 1}. «${escapeHtml(m.questionText)}»`);
        });
      }
    }

    const kb = new InlineKeyboard()
      .text('↩️ Вернуться к игре', `${PREFIX}:back_to_game`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text: lines.join('\n'), replyMarkup: kb, parseMode: 'HTML' };
  }

  private renderPaused(data: FantasyMatchViewData): RenderedView {
    const { session, matches } = data;
    const levelText = session.level ? formatLevelBadge(session.level) : '—';

    const text = [
      '⏸ <b>ИГРА НА ПАУЗЕ</b>',
      '',
      '🔥 <b>Совпадение фантазий</b>',
      `Уровень: ${levelText}`,
      `Раунд: ${session.current_round} · Совпадений: ${matches.length}`,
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

  private renderCompleted(data: FantasyMatchViewData): RenderedView {
    const { session, matches } = data;
    const levelText = session.level ? formatLevelBadge(session.level) : '—';
    const strong = matches.filter((m) => m.matchType === 'strong');
    const open = matches.filter((m) => m.matchType === 'open');

    const lines = [
      '✨ <b>ИГРА ЗАВЕРШЕНА</b>',
      '',
      '🔥 <b>Совпадение фантазий</b>',
      `Уровень: ${levelText} · Раундов: ${session.current_round}`,
      '',
    ];

    if (matches.length === 0) {
      lines.push('Совпавших фантазий в этом раунде не оказалось. Попробуйте другой уровень!');
    } else {
      lines.push(`<b>Найдено общих фантазий: ${matches.length}</b>`, '');
      if (strong.length > 0) {
        lines.push('💖 <b>Хотим оба:</b>');
        strong.forEach((m, i) => lines.push(`${i + 1}. «${escapeHtml(m.questionText)}»`));
        lines.push('');
      }
      if (open.length > 0) {
        lines.push('✨ <b>Открыты к идее:</b>');
        open.forEach((m, i) => lines.push(`${i + 1}. «${escapeHtml(m.questionText)}»`));
      }
    }

    const kb = new InlineKeyboard();
    if (session.level) {
      kb.text('🔄 Начать новый цикл', `${PREFIX}:new_cycle:${session.level}`).row();
    }
    kb.text('🎯 Выбрать другой уровень', `${PREFIX}:new_lvl`)
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text: lines.join('\n'), replyMarkup: kb, parseMode: 'HTML' };
  }
}
