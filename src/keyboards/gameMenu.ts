import { InlineKeyboard } from 'grammy';
import { GameModule, RenderedView, SessionRecord } from '../types/index.js';
import { escapeHtml } from '../utils/helpers.js';

export function buildGamesMenuView(
  modules: GameModule[],
  ongoingSession: SessionRecord | null
): RenderedView {
  const lines = [
    '🎮 <b>ИГРЫ ДЛЯ ДВОИХ</b>',
    '',
    'Выберите игровой режим:',
  ];

  const kb = new InlineKeyboard();

  if (ongoingSession) {
    kb.text('▶️ Вернуться в текущую игру', 'menu:resume').row();
  }

  for (const mod of modules) {
    lines.push('', `${mod.emoji} <b>${escapeHtml(mod.name)}</b>`, `<i>${escapeHtml(mod.description)}</i>`);
    kb.text(`${mod.emoji} ${mod.name}`, `menu:play:${mod.id}`).row();
  }

  kb.text('🏠 Главное меню', 'menu:main');

  return {
    text: lines.join('\n'),
    replyMarkup: kb,
    parseMode: 'HTML',
  };
}
