import { createBotApp } from './bot/index.js';
import { loadEnvConfig } from './config/env.js';
import { createDatabase } from './database/db.js';
import { logger } from './utils/logger.js';

async function main(): Promise<void> {
  const config = loadEnvConfig();
  logger.setLevel(config.logLevel);

  const db = createDatabase(config.dbPath);
  const app = createBotApp(config, db);

  await app.bot.api.setMyCommands([
    { command: 'start', description: 'Главное меню' },
    { command: 'menu', description: 'Вернуться в главное меню' },
    { command: 'next', description: 'Следующий вопрос в текущей игре' },
    { command: 'here', description: 'Перенести текущую игру вниз чата' },
    { command: 'cancel', description: 'Остановить текущую игру' },
    { command: 'stats', description: 'Наша статистика' },
    { command: 'help', description: 'Справка и команды' },
  ]);

  const shutdown = (signal: string) => {
    logger.info('Shutting down bot', { signal });
    app.bot.stop();
    db.close();
    process.exit(0);
  };

  process.once('SIGINT', () => shutdown('SIGINT'));
  process.once('SIGTERM', () => shutdown('SIGTERM'));

  logger.info('Starting Private Couple Telegram Bot', {
    gamesRegistered: app.registry.list().map((g) => g.id),
  });

  await app.bot.start({
    onStart: (botInfo) => {
      logger.info('Bot polling started', { username: botInfo.username });
    },
  });
}

main().catch((err) => {
  logger.error('Fatal startup error', { err });
  process.exit(1);
});
