import { Repositories } from '../../database/repositories/index.js';
import { GameActionResult, GameContext, GameModule, RenderedView, SessionRecord } from '../../types/index.js';
import { FantasyMatchHandlers } from './handlers.js';
import { FantasyMatchRenderer } from './renderer.js';
import { FantasyMatchService } from './service.js';

export class FantasyMatchGame implements GameModule {
  public readonly id = FantasyMatchService.GAME_KEY;
  public readonly name = 'Совпадение фантазий';
  public readonly emoji = '🔥';
  public readonly description =
    'Тайное голосование по идеям 18+: общие желания открываются только при совпадении обоих.';

  private readonly service: FantasyMatchService;
  private readonly renderer: FantasyMatchRenderer;
  private readonly handlers: FantasyMatchHandlers;

  constructor(repos: Repositories) {
    this.service = new FantasyMatchService(repos);
    this.renderer = new FantasyMatchRenderer();
    this.handlers = new FantasyMatchHandlers(repos, this.service, this.renderer);
  }

  start(ctx: GameContext): Promise<GameActionResult> {
    return this.handlers.start(ctx);
  }

  handleCallback(ctx: GameContext, action: string, args: string[]): Promise<GameActionResult> {
    return this.handlers.handleCallback(ctx, action, args);
  }

  handleMessage(): Promise<GameActionResult> {
    return this.handlers.handleMessage();
  }

  render(session: SessionRecord, viewerTelegramId: number, isGroupView = false): RenderedView {
    return this.handlers.render(session, viewerTelegramId, isGroupView);
  }
}
