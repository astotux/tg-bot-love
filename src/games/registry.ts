import { GamesRepository } from '../database/repositories/gamesRepository.js';
import { GameModule } from '../types/index.js';
import { logger } from '../utils/logger.js';

export class GameRegistry {
  private readonly modules = new Map<string, GameModule>();

  register(module: GameModule, gamesRepo?: GamesRepository): void {
    if (this.modules.has(module.id)) {
      throw new Error(`GameModule with id "${module.id}" is already registered`);
    }
    this.modules.set(module.id, module);

    if (gamesRepo) {
      gamesRepo.upsertGame(module.id, module.name, module.description, true);
    }

    logger.info('Registered game module', { gameId: module.id, name: module.name });
  }

  get(id: string): GameModule | undefined {
    return this.modules.get(id);
  }

  has(id: string): boolean {
    return this.modules.has(id);
  }

  list(): GameModule[] {
    return Array.from(this.modules.values());
  }
}
