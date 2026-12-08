import { InlineKeyboard } from 'grammy';
import { RenderedView, SessionRecord } from '../types/index.js';
import { escapeHtml } from '../utils/helpers.js';

export function buildMainMenuView(
  ongoingSession: SessionRecord | null,
  ongoingGameName?: string
): RenderedView {
  const lines = [
    '❤️ <b>НАША ПАРА</b>',
    '',
    'Добро пожаловать в наше личное пространство.',
  ];

  if (ongoingSession) {
    const label = ongoingGameName ? escapeHtml(ongoingGameName) : escapeHtml(ongoingSession.game_key);
    const statusLabel = ongoingSession.status === 'paused' ? 'на паузе' : 'активна';
    lines.push('', `✨ <i>Текущая сессия (${statusLabel}): ${label}</i>`);
  }

  const kb = new InlineKeyboard();
  if (ongoingSession) {
    kb.text('▶️ Продолжить текущую игру', 'menu:resume').row();
  }

  kb.text('🎮 Игры', 'menu:games')
    .row()
    .text('🌙 Наша интимная ночь', 'menu:play:intimate_night')
    .row()
    .text('🔥 Совпадение фантазий', 'menu:play:fantasy_match')
    .row()
    .text('🎲 Правда или действие 18+', 'menu:play:truth_or_dare')
    .row()
    .text('📊 Наша статистика', 'menu:stats')
    .text('📖 История игр', 'menu:history:0')
    .row()
    .text('⚙️ Настройки', 'menu:settings');

  return {
    text: lines.join('\n'),
    replyMarkup: kb,
    parseMode: 'HTML',
  };
}
