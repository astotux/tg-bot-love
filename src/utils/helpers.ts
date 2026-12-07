import { QuestionLevel } from '../types/index.js';

/**
 * Escapes HTML special characters for Telegram HTML parse_mode.
 */
export function escapeHtml(text: string): string {
  return text
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

/**
 * Validates callback_data strictly against allowed character set and max length (64 bytes in Telegram).
 */
export function isValidCallbackData(data: string): boolean {
  if (!data || Buffer.byteLength(data, 'utf8') > 64) {
    return false;
  }
  return /^[a-zA-Z0-9_:-]+$/.test(data);
}

/**
 * Parses a positive integer ID safely.
 */
export function parsePositiveInt(value: string | undefined): number | null {
  if (!value || !/^\d+$/.test(value)) {
    return null;
  }
  const num = Number(value);
  return Number.isSafeInteger(num) && num > 0 ? num : null;
}

export function isQuestionLevel(value: string | undefined): value is QuestionLevel {
  return value === 'EASY' || value === 'MEDIUM' || value === 'HOT';
}

export function formatLevelBadge(level: QuestionLevel): string {
  switch (level) {
    case 'EASY':
      return '🌸 EASY';
    case 'MEDIUM':
      return '✨ MEDIUM';
    case 'HOT':
      return '🔥 HOT';
  }
}

export function formatDateTime(isoString: string): string {
  const date = new Date(isoString);
  if (Number.isNaN(date.getTime())) {
    return isoString;
  }
  return date.toLocaleString('ru-RU', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
  });
}

/**
 * Simple async mutex to serialize concurrent operations on the couple's shared session.
 */
export class AsyncMutex {
  private queue: Promise<void> = Promise.resolve();

  async runExclusive<T>(fn: () => Promise<T>): Promise<T> {
    let release!: () => void;
    const next = new Promise<void>((resolve) => {
      release = resolve;
    });

    const previous = this.queue;
    this.queue = previous.then(() => next);

    await previous;
    try {
      return await fn();
    } finally {
      release();
    }
  }
}
