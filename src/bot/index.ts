import Database from 'better-sqlite3';
import { Bot, Context } from 'grammy';
import { EnvConfig } from '../config/env.js';
import { AccessControl } from '../core/accessControl.js';
import { GameManager } from '../core/gameManager.js';
import { MessageRenderer } from '../core/messageRenderer.js';
import { SessionManager } from '../core/sessionManager.js';
import { createRepositories, Repositories } from '../database/repositories/index.js';
import { FantasyMatchGame } from '../games/fantasyMatch/index.js';
import { IntimateNightGame } from '../games/intimateNight/index.js';
import { GameRegistry } from '../games/registry.js';
import { TruthOrDareGame } from '../games/truthOrDare/index.js';
import { logger } from '../utils/logger.js';
import { registerCallbackHandlers } from './handlers/callbacks.js';
import { registerInlineHandlers } from './handlers/inline.js';
import { registerMessageHandlers } from './handlers/messages.js';
import { registerCommandHandlers, HandlerDeps } from './handlers/start.js';

export interface BotApplication {
  bot: Bot<Context>;
  repos: Repositories;
  accessControl: AccessControl;
  registry: GameRegistry;
  sessionManager: SessionManager;
  gameManager: GameManager;
  renderer: MessageRenderer;
}

export function createBotApp(config: EnvConfig, db: Database.Database): BotApplication {
  const repos = createRepositories(db);

  // Optionally pre-pair the couple if USER_1_ID and USER_2_ID are set in .env
  if (config.user1Id && config.user2Id) {
    repos.users.upsertUser(config.user1Id, config.user1Name);
    repos.users.upsertUser(config.user2Id, config.user2Name);
    repos.couples.ensurePreconfiguredCouple(config.user1Id, config.user2Id);
  }

  const accessControl = new AccessControl(repos);
  const registry = new GameRegistry();
  const renderer = new MessageRenderer(repos);
  const sessionManager = new SessionManager(repos, accessControl);

  // Register modular games
  registry.register(new IntimateNightGame(repos), repos.games);
  registry.register(new FantasyMatchGame(repos), repos.games);
  registry.register(new TruthOrDareGame(repos), repos.games);

  const gameManager = new GameManager(
    registry,
    repos,
    accessControl,
    sessionManager,
    renderer
  );

  const bot = new Bot<Context>(config.botToken);

  // Private-chat & user registration middleware on EVERY incoming update
  bot.use(accessControl.createMiddleware());

  const deps: HandlerDeps = {
    repos,
    accessControl,
    sessionManager,
    gameManager,
    renderer,
  };

  registerCommandHandlers(bot, deps);
  registerInlineHandlers(bot, deps);
  registerCallbackHandlers(bot, deps);
  registerMessageHandlers(bot, deps);

  bot.catch((err) => {
    logger.error('Unhandled Grammy error', {
      updateId: err.ctx?.update?.update_id ?? null,
      err: err.error,
    });
  });

  return {
    bot,
    repos,
    accessControl,
    registry,
    sessionManager,
    gameManager,
    renderer,
  };
}
