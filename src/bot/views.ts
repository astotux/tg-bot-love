import { InlineKeyboard } from 'grammy';
import { Repositories } from '../database/repositories/index.js';
import {
  CoupleStats,
  HistoryListItem,
  HistoryRoundDetail,
} from '../database/repositories/historyRepository.js';
import {
  formatFantasyVoteLabel,
  isFantasyVote,
} from '../games/fantasyMatch/service.js';
import { CoupleRecord, QuestionLevel, RenderedView } from '../types/index.js';
import { escapeHtml, formatDateTime, formatLevelBadge } from '../utils/helpers.js';

export function buildOnboardingView(options?: {
  inviteCode?: string | null;
  botUsername?: string;
  noticeText?: string;
}): RenderedView {
  const inviteCode = options?.inviteCode ?? null;
  const botUsername = options?.botUsername;
  const noticeText = options?.noticeText;

  if (inviteCode) {
    const lines = [
      '🔗 <b>ПРИГЛАШЕНИЕ ДЛЯ ПАРЫ</b>',
      '',
      'Отправьте партнёру этот код или персональную ссылку:',
      '',
      `🔑 Код: <code>${escapeHtml(inviteCode)}</code>`,
    ];

    if (botUsername) {
      const deepLink = `https://t.me/${botUsername}?start=pair_${inviteCode}`;
      lines.push(`🔗 Ссылка: ${escapeHtml(deepLink)}`);
    }

    lines.push(
      '',
      '<i>Как только партнёр перейдёт по ссылке или введёт код, ваши чаты автоматически свяжутся.</i>'
    );

    if (noticeText) {
      lines.push('', `⚠️ ${escapeHtml(noticeText)}`);
    }

    const kb = new InlineKeyboard()
      .text('🔄 Обновить код', 'pair:refresh')
      .row()
      .text('🔑 Ввести код партнёра', 'pair:join')
      .row()
      .text('❌ Отменить приглашение', 'pair:cancel');

    return { text: lines.join('\n'), replyMarkup: kb, parseMode: 'HTML' };
  }

  const lines = [
    '❤️ <b>ДОБРО ПОЖАЛОВАТЬ</b>',
    '',
    'Это приватное пространство для игр вдвоём.',
    'Создайте приглашение для своего партнёра или присоединитесь к нему по коду.',
  ];

  if (noticeText) {
    lines.push('', `⚠️ ${escapeHtml(noticeText)}`);
  }

  const kb = new InlineKeyboard()
    .text('🔗 Пригласить пару', 'pair:invite')
    .row()
    .text('🔑 Присоединиться по коду', 'pair:join');

  return { text: lines.join('\n'), replyMarkup: kb, parseMode: 'HTML' };
}

export function buildEnterPairCodeView(errorText?: string): RenderedView {
  const lines = [
    '🔑 <b>ПРИСОЕДИНЕНИЕ К ПАРЕ</b>',
    '',
    'Отправьте 6-значный код приглашения, который прислал вам партнёр (например: <code>A4B7C9</code>).',
  ];

  if (errorText) {
    lines.push('', `⚠️ ${escapeHtml(errorText)}`);
  }

  const kb = new InlineKeyboard().text('↩️ Назад', 'pair:back');
  return { text: lines.join('\n'), replyMarkup: kb, parseMode: 'HTML' };
}

export function buildUnpairConfirmView(): RenderedView {
  const text = [
    '💔 <b>РАЗОРВАТЬ СВЯЗЬ С ПАРОЙ?</b>',
    '',
    'Текущая активная игра будет остановлена, а вы сможете создать новое приглашение или подключиться к другому коду.',
    '<i>Сохранённая история игр останется в базе.</i>',
  ].join('\n');

  const kb = new InlineKeyboard()
    .text('✅ Да, отвязаться', 'pair:unpair_yes')
    .text('↩️ Отмена', 'menu:settings');

  return { text, replyMarkup: kb, parseMode: 'HTML' };
}

export function buildStatsView(stats: CoupleStats): RenderedView {
  const text = [
    '📊 <b>НАША СТАТИСТИКА</b>',
    '',
    `🎲 Всего игровых сессий: <b>${stats.totalSessions}</b>`,
    `🏁 Завершено игр: <b>${stats.completedSessions}</b>`,
    `⏳ Активных сейчас: <b>${stats.activeSessions}</b>`,
    '',
    `💬 Всего сохранено ответов: <b>${stats.totalAnswers}</b>`,
    `💞 Вопросов пройдено вместе: <b>${stats.totalQuestionsAnsweredTogether}</b>`,
    '',
    '<b>Пройдено по уровням:</b>',
    `• 🌸 EASY: <b>${stats.levelDistribution.EASY}</b>`,
    `• ✨ MEDIUM: <b>${stats.levelDistribution.MEDIUM}</b>`,
    `• 🔥 HOT: <b>${stats.levelDistribution.HOT}</b>`,
  ].join('\n');

  const kb = new InlineKeyboard()
    .text('📖 История игр', 'menu:history:0')
    .row()
    .text('🏠 Главное меню', 'menu:main');

  return { text, replyMarkup: kb, parseMode: 'HTML' };
}

export function buildHistoryListView(
  items: HistoryListItem[],
  total: number,
  page: number,
  pageSize: number
): RenderedView {
  const kb = new InlineKeyboard();

  if (items.length === 0) {
    const text = [
      '📖 <b>ИСТОРИЯ ИГР</b>',
      '',
      'Пока нет завершённых игровых сессий.',
      'Сыграйте раунды и завершите игру, чтобы сохранить воспоминания здесь.',
    ].join('\n');

    kb.text('🌙 Начать игру', 'menu:play:intimate_night')
      .row()
      .text('🏠 Главное меню', 'menu:main');

    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  const totalPages = Math.max(1, Math.ceil(total / pageSize));
  const lines = [
    '📖 <b>ИСТОРИЯ ИГР</b>',
    `<i>Страница ${page + 1} из ${totalPages} (всего: ${total})</i>`,
    '',
  ];

  items.forEach((item, idx) => {
    const num = page * pageSize + idx + 1;
    const dateStr = formatDateTime(item.completed_at);
    const levelText = item.level ? formatLevelBadge(item.level) : '—';
    lines.push(
      `${num}. <b>${escapeHtml(item.game_name)}</b> (${levelText})`,
      `   <i>${escapeHtml(dateStr)} · Раундов: ${item.total_rounds}</i>`
    );
    kb.text(`🔍 Сессия #${item.session_id}`, `history:view:${item.session_id}:0`).row();
  });

  if (page > 0 || (page + 1) * pageSize < total) {
    if (page > 0) {
      kb.text('⬅️ Назад', `menu:history:${page - 1}`);
    }
    if ((page + 1) * pageSize < total) {
      kb.text('Вперёд ➡️', `menu:history:${page + 1}`);
    }
    kb.row();
  }

  kb.text('🏠 Главное меню', 'menu:main');

  return { text: lines.join('\n'), replyMarkup: kb, parseMode: 'HTML' };
}

export function buildHistoryDetailView(
  sessionId: number,
  rounds: HistoryRoundDetail[],
  roundIndex: number,
  gameKey?: string
): RenderedView {
  const kb = new InlineKeyboard();

  if (rounds.length === 0) {
    const text = [
      `📖 <b>СЕССИЯ #${sessionId}</b>`,
      '',
      'В этой сессии не было сыгранных вопросов.',
    ].join('\n');

    kb.text('⬅️ К истории', 'menu:history:0')
      .text('🏠 Главное меню', 'menu:main');
    return { text, replyMarkup: kb, parseMode: 'HTML' };
  }

  const safeIdx = Math.max(0, Math.min(roundIndex, rounds.length - 1));
  const round = rounds[safeIdx];
  const levelBadge = formatLevelBadge(round.level);

  const lines = [
    `📖 <b>СЕССИЯ #${sessionId}</b>`,
    `Раунд ${round.round_number} (${safeIdx + 1}/${rounds.length}) · ${levelBadge}`,
    '',
    `❓ <b>Вопрос:</b>`,
    `«${escapeHtml(round.question_text)}»`,
    '',
  ];

  if (round.status === 'skipped' && round.answers.length === 0) {
    lines.push('<i>Вопрос был пропущен.</i>');
  } else if (round.answers.length === 0) {
    lines.push('<i>Ответов на этот вопрос нет.</i>');
  } else if (gameKey === 'fantasy_match') {
    const hasNo = round.answers.some((a) => a.answer_text === 'NO');
    if (hasNo && round.answers.length >= 2) {
      lines.push('🙈 <i>Не совпало (выборы скрыты).</i>');
    } else {
      for (const ans of round.answers) {
        const label = isFantasyVote(ans.answer_text)
          ? formatFantasyVoteLabel(ans.answer_text)
          : escapeHtml(ans.answer_text);
        lines.push(`💬 <b>${escapeHtml(ans.display_name)}:</b> ${label}`);
      }
    }
  } else {
    for (const ans of round.answers) {
      lines.push(
        `💬 <b>${escapeHtml(ans.display_name)}:</b>`,
        `«${escapeHtml(ans.answer_text)}»`,
        ''
      );
    }
  }

  if (rounds.length > 1) {
    if (safeIdx > 0) {
      kb.text('⬅️ Пред. раунд', `history:view:${sessionId}:${safeIdx - 1}`);
    }
    if (safeIdx < rounds.length - 1) {
      kb.text('След. раунд ➡️', `history:view:${sessionId}:${safeIdx + 1}`);
    }
    kb.row();
  }

  kb.text('📖 К списку игр', 'menu:history:0')
    .text('🏠 Главное меню', 'menu:main');

  return { text: lines.join('\n'), replyMarkup: kb, parseMode: 'HTML' };
}

export function buildSettingsView(
  repos: Repositories,
  couple: CoupleRecord,
  actorTelegramId: number,
  questionCounts: Record<QuestionLevel, number>
): RenderedView {
  const u1 = repos.users.findByTelegramId(couple.user_1_id);
  const u2 = couple.user_2_id ? repos.users.findByTelegramId(couple.user_2_id) : null;
  const actor = repos.users.findByTelegramId(actorTelegramId);

  const groupStatus = couple.group_chat_id
    ? `💬 Привязана (<code>${couple.group_chat_id}</code>)`
    : '📱 Не привязана (игра в личке)';
  const playModeLabel = couple.play_mode === 'in_person' ? '🛋 Вживую' : '🌐 Онлайн';
  const autoDeleteLabel = couple.auto_delete_group_answers === 1 ? 'Вкл' : 'Выкл';
  const keepRevealsLabel = couple.keep_group_reveals === 1 ? 'Вкл' : 'Выкл';

  const text = [
    '⚙️ <b>НАСТРОЙКИ ПАРЫ</b>',
    '',
    `👤 ${escapeHtml(u1?.display_name ?? 'Партнёр 1')} (<code>${couple.user_1_id}</code>)`,
    `👤 ${escapeHtml(u2?.display_name ?? 'Партнёр 2')} (<code>${couple.user_2_id ?? '—'}</code>)`,
    '',
    `Ваше имя в играх: <b>${escapeHtml(actor?.display_name ?? 'Партнёр')}</b>`,
    `Формат игры: <b>${playModeLabel}</b>`,
    `Беседа пары: ${groupStatus}`,
    `Удаление ответов в беседе: <b>${autoDeleteLabel}</b>`,
    `Оставлять раскрытые ответы в чате: <b>${keepRevealsLabel}</b>`,
    '',
    '<b>Вопросы в базе (Наша интимная ночь):</b>',
    `• 🌸 EASY: ${questionCounts.EASY}`,
    `• ✨ MEDIUM: ${questionCounts.MEDIUM}`,
    `• 🔥 HOT: ${questionCounts.HOT}`,
  ].join('\n');

  const kb = new InlineKeyboard()
    .text('✏️ Изменить моё имя', 'settings:rename')
    .row()
    .text(`🎮 Формат игры: ${playModeLabel}`, 'settings:toggle_play_mode')
    .row()
    .text(`🧹 Удалять ответы в беседе: ${autoDeleteLabel}`, 'settings:toggle_autodelete')
    .row()
    .text(`🗂 Оставлять ответы в чате: ${keepRevealsLabel}`, 'settings:toggle_keep_reveals')
    .row();

  if (couple.group_chat_id !== null) {
    kb.text('💬 Отвязать беседу', 'pair:unbind_group').row();
  }

  kb.text('💔 Отвязаться от пары', 'pair:unpair_ask')
    .row()
    .text('🏠 Главное меню', 'menu:main');

  return { text, replyMarkup: kb, parseMode: 'HTML' };
}

export function buildRenamePromptView(): RenderedView {
  const text = [
    '✏️ <b>ИЗМЕНЕНИЕ ИМЕНИ</b>',
    '',
    'Отправьте новое отображаемое имя текстовым сообщением (до 32 символов).',
  ].join('\n');

  const kb = new InlineKeyboard().text('↩️ Отмена', 'settings:rename_cancel');
  return { text, replyMarkup: kb, parseMode: 'HTML' };
}

export function buildHelpView(): RenderedView {
  const text = [
    'ℹ️ <b>ПОМОЩЬ</b>',
    '',
    'Это приватный бот для пар. Весь игровой процесс происходит в одном сообщении.',
    '',
    '<b>Как создать пару:</b>',
    '• Нажмите «🔗 Пригласить пару» и отправьте партнёру 6-значный код или ссылку.',
    '• Партнёр переходит по ссылке или вводит код через «🔑 Присоединиться по коду».',
    '',
    '<b>Команды:</b>',
    '/start — главное меню / подключение пары',
    '/menu — вернуться в главное меню',
    '/next — следующий вопрос (удобно в беседе после обсуждения)',
    '/here — перенести текущую карточку игры вниз чата',
    '/cancel — остановить текущую игру',
    '/stats — статистика вашей пары',
    '/help — эта справка',
    '',
    '<b>Как играть в «Наша интимная ночь»:</b>',
    '1. Выберите уровень (EASY, MEDIUM или HOT).',
    '2. Каждый нажимает «✍️ Ответить» в своём чате и пишет текст.',
    '3. Ответы скрыты, пока не ответят оба партнёра.',
    '4. После раскрытия нажмите «🔥 Следующий вопрос».',
  ].join('\n');

  const kb = new InlineKeyboard().text('🏠 Главное меню', 'menu:main');
  return { text, replyMarkup: kb, parseMode: 'HTML' };
}
