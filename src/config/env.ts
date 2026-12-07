import dotenv from 'dotenv';
import path from 'path';

dotenv.config();

export type LogLevel = 'debug' | 'info' | 'warn' | 'error';

export interface EnvConfig {
  botToken: string;
  user1Id?: number;
  user2Id?: number;
  user1Name: string;
  user2Name: string;
  dbPath: string;
  logLevel: LogLevel;
}

function parseTelegramId(name: string, raw: string): number {
  const trimmed = raw.trim();
  if (!/^\d+$/.test(trimmed)) {
    throw new Error(`Environment variable ${name} must be a positive numeric Telegram ID`);
  }
  const parsed = Number(trimmed);
  if (!Number.isSafeInteger(parsed) || parsed <= 0) {
    throw new Error(`Environment variable ${name} is not a valid Telegram ID`);
  }
  return parsed;
}

function parseLogLevel(raw: string | undefined): LogLevel {
  const value = (raw ?? 'info').trim().toLowerCase();
  if (value === 'debug' || value === 'info' || value === 'warn' || value === 'error') {
    return value;
  }
  return 'info';
}

export function loadEnvConfig(env: NodeJS.ProcessEnv = process.env): EnvConfig {
  const botToken = env.BOT_TOKEN?.trim();
  if (!botToken) {
    throw new Error('Missing required environment variable: BOT_TOKEN');
  }

  const rawU1 = env.USER_1_ID?.trim();
  const rawU2 = env.USER_2_ID?.trim();

  let user1Id: number | undefined;
  let user2Id: number | undefined;

  if (rawU1 || rawU2) {
    if (!rawU1 || !rawU2) {
      throw new Error('Both USER_1_ID and USER_2_ID must be set together, or leave both empty to pair inside the bot');
    }
    user1Id = parseTelegramId('USER_1_ID', rawU1);
    user2Id = parseTelegramId('USER_2_ID', rawU2);
    if (user1Id === user2Id) {
      throw new Error('USER_1_ID and USER_2_ID must be two distinct Telegram IDs');
    }
  }

  const user1Name = env.USER_1_NAME?.trim() || 'Партнёр 1';
  const user2Name = env.USER_2_NAME?.trim() || 'Партнёр 2';
  const dbPath = path.resolve(env.DB_PATH?.trim() || './data/bot.sqlite');
  const logLevel = parseLogLevel(env.LOG_LEVEL);

  return {
    botToken,
    user1Id,
    user2Id,
    user1Name,
    user2Name,
    dbPath,
    logLevel,
  };
}
