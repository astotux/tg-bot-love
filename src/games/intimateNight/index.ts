import { Repositories } from '../../database/repositories/index.js';
import {
  GameActionResult,
  GameContext,
  GameModule,
  RenderedView,
  RenderViewContext,
  SessionRecord,
} from '../../types/index.js';
import { IntimateNightHandlers } from './handlers.js';
import { IntimateNightRenderer } from './renderer.js';
import { IntimateNightService } from './service.js';

export class IntimateNightGame implements GameModule {
  public readonly id = IntimateNightService.GAME_KEY;
  public readonly name = 'Наша интимная ночь';
  public readonly emoji = '🌙';
  public readonly description =
    'Парные вопросы с независимыми ответами и синхронным раскрытием результатов.';

  private readonly service: IntimateNightService;
  private readonly renderer: IntimateNightRenderer;
  private readonly handlers: IntimateNightHandlers;

  constructor(repos: Repositories) {
    this.service = new IntimateNightService(repos);
    this.renderer = new IntimateNightRenderer();
    this.handlers = new IntimateNightHandlers(repos, this.service, this.renderer);
  }

  start(ctx: GameContext): Promise<GameActionResult> {
    return this.handlers.start(ctx);
  }

  handleCallback(ctx: GameContext, action: string, args: string[]): Promise<GameActionResult> {
    return this.handlers.handleCallback(ctx, action, args);
  }

  handleMessage(ctx: GameContext, text: string): Promise<GameActionResult> {
    return this.handlers.handleMessage(ctx, text);
  }

  render(
    session: SessionRecord,
    viewerTelegramId: number,
    isGroupView = false,
    renderCtx?: RenderViewContext
  ): RenderedView {
    return this.handlers.render(session, viewerTelegramId, isGroupView, renderCtx);
  }
}
