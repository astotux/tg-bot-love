import { Repositories } from '../../database/repositories/index.js';
import {
  GameActionResult,
  GameContext,
  GameModule,
  RenderedView,
  RenderViewContext,
  SessionRecord,
} from '../../types/index.js';
import { TruthOrDareHandlers } from './handlers.js';
import { TruthOrDareRenderer } from './renderer.js';
import { TruthOrDareService } from './service.js';

export class TruthOrDareGame implements GameModule {
  public readonly id = TruthOrDareService.GAME_KEY;
  public readonly name = 'Правда или действие 18+';
  public readonly emoji = '🎲';
  public readonly description =
    'Поочерёдные откровенные вопросы и задания под формат Онлайн или Вживую.';

  private readonly service: TruthOrDareService;
  private readonly renderer: TruthOrDareRenderer;
  private readonly handlers: TruthOrDareHandlers;

  constructor(repos: Repositories) {
    this.service = new TruthOrDareService(repos);
    this.renderer = new TruthOrDareRenderer();
    this.handlers = new TruthOrDareHandlers(repos, this.service, this.renderer);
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
