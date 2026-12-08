import { Repositories } from '../../database/repositories/index.js';
import {
  GameActionResult,
  GameContext,
  RenderedView,
  RenderViewContext,
  SessionRecord,
} from '../../types/index.js';
import { isQuestionLevel } from '../../utils/helpers.js';
import { TruthOrDareRenderer } from './renderer.js';
import { TruthOrDareChoice, TruthOrDareService } from './service.js';

export class TruthOrDareHandlers {
  constructor(
    private readonly repos: Repositories,
    private readonly service: TruthOrDareService,
    private readonly renderer: TruthOrDareRenderer
  ) {}

  async start(ctx: GameContext): Promise<GameActionResult> {
    const [u1, u2] = ctx.coupleIds;
    this.service.getOrStartSession(u1, u2);
    return {
      handled: true,
      renderActorOnly: true,
    };
  }

  render(
    session: SessionRecord,
    viewerTelegramId: number,
    isGroupView = false,
    renderCtx?: RenderViewContext
  ): RenderedView {
    const data = this.service.getViewData(session);
    return this.renderer.render(data, viewerTelegramId, isGroupView, renderCtx);
  }

  private checkTurnOwner(
    session: SessionRecord,
    actorTelegramId: number
  ): { allowed: true } | { allowed: false; alertText: string } {
    const turnUserId = this.service.getTurnUserId(session);
    if (turnUserId === actorTelegramId) {
      return { allowed: true };
    }
    const turnUserName =
      this.repos.users.findByTelegramId(turnUserId)?.display_name ?? 'партнёра';
    return {
      allowed: false,
      alertText: `Сейчас ход ${turnUserName}.`,
    };
  }

  async handleCallback(
    ctx: GameContext,
    action: string,
    args: string[]
  ): Promise<GameActionResult> {
    if (action === 'new_cycle') {
      const levelArg = args[0];
      const [u1, u2] = ctx.coupleIds;
      const { session } = this.service.getOrStartSession(u1, u2);
      if (isQuestionLevel(levelArg)) {
        const res = this.service.selectLevel(session, levelArg);
        if (!res.ok) {
          return { handled: true, alertText: res.reason, syncBoth: true };
        }
        return {
          handled: true,
          syncBoth: true,
          moveGroupMessageToBottom: true,
          preservePreviousIfRevealed: false,
        };
      }
      return { handled: true, syncBoth: true, moveGroupMessageToBottom: true };
    }

    if (action === 'new_lvl') {
      const [u1, u2] = ctx.coupleIds;
      this.service.getOrStartSession(u1, u2);
      return { handled: true, syncBoth: true, moveGroupMessageToBottom: true };
    }

    const session = ctx.session;
    if (!session || session.game_key !== TruthOrDareService.GAME_KEY) {
      return {
        handled: true,
        alertText: 'Активная игровая сессия не найдена. Начните игру из меню.',
        returnToMainMenu: true,
      };
    }

    switch (action) {
      case 'mode': {
        const modeArg = args[0];
        if (modeArg !== 'online' && modeArg !== 'in_person') {
          return { handled: true, alertText: 'Некорректный формат игры.' };
        }
        this.service.setPlayMode(ctx.actorTelegramId, modeArg);
        return { handled: true, syncBoth: true };
      }

      case 'toggle_mode': {
        const nextMode = this.service.togglePlayMode(ctx.actorTelegramId);
        return {
          handled: true,
          alertText:
            nextMode === 'in_person'
              ? 'Выбран формат: 🛋 Вживую'
              : 'Выбран формат: 🌐 Онлайн',
          syncBoth: true,
        };
      }

      case 'lvl': {
        if (session.status !== 'selecting_level') {
          return {
            handled: true,
            alertText: 'Уровень уже выбран для текущей сессии.',
            renderActorOnly: true,
          };
        }
        const level = args[0];
        if (!isQuestionLevel(level)) {
          return { handled: true, alertText: 'Некорректный уровень.' };
        }
        const res = this.service.selectLevel(session, level);
        if (!res.ok) {
          return { handled: true, alertText: res.reason };
        }
        return { handled: true, syncBoth: true, moveGroupMessageToBottom: true };
      }

      case 'pick': {
        if (session.status !== 'active' || session.current_question_id !== null) {
          return { handled: true, alertText: 'Карточка для этого хода уже выбрана.', renderActorOnly: true };
        }
        const turnCheck = this.checkTurnOwner(session, ctx.actorTelegramId);
        if (!turnCheck.allowed) {
          return { handled: true, alertText: turnCheck.alertText };
        }

        const choiceArg = args[0];
        if (choiceArg !== 'truth' && choiceArg !== 'dare') {
          return { handled: true, alertText: 'Выберите Правду или Действие.' };
        }

        const res = this.service.pickCard(session, choiceArg, false);
        if (!res.ok) {
          return {
            handled: true,
            alertText: res.reason,
            syncBoth: res.bothExhausted,
            moveGroupMessageToBottom: res.bothExhausted,
          };
        }

        return { handled: true, syncBoth: true };
      }

      case 'reroll': {
        if (session.status !== 'active' || session.current_question_id === null) {
          return { handled: true, alertText: 'Сейчас нет активной карточки.', renderActorOnly: true };
        }
        const turnCheck = this.checkTurnOwner(session, ctx.actorTelegramId);
        if (!turnCheck.allowed) {
          return { handled: true, alertText: turnCheck.alertText };
        }

        const viewData = this.service.getViewData(session);
        const choice: TruthOrDareChoice = viewData.cardType ?? 'truth';
        const res = this.service.pickCard(session, choice, true);
        if (!res.ok) {
          return {
            handled: true,
            alertText: res.reason,
            syncBoth: res.bothExhausted,
            moveGroupMessageToBottom: res.bothExhausted,
          };
        }

        return { handled: true, syncBoth: true };
      }

      case 'done':
      case 'next': {
        if (session.status !== 'active' || session.current_question_id === null) {
          return { handled: true, alertText: 'Сначала выберите Правду или Действие.', renderActorOnly: true };
        }
        const turnCheck = this.checkTurnOwner(session, ctx.actorTelegramId);
        if (!turnCheck.allowed) {
          return { handled: true, alertText: turnCheck.alertText };
        }

        this.service.advanceTurn(session, false);
        return {
          handled: true,
          syncBoth: true,
          moveGroupMessageToBottom: true,
          preservePreviousIfRevealed: false,
        };
      }

      case 'skip': {
        if (session.status !== 'active' || session.current_question_id === null) {
          return { handled: true, alertText: 'Сейчас нет активной карточки.', renderActorOnly: true };
        }
        const turnCheck = this.checkTurnOwner(session, ctx.actorTelegramId);
        if (!turnCheck.allowed) {
          return { handled: true, alertText: turnCheck.alertText };
        }

        this.service.advanceTurn(session, true);
        return {
          handled: true,
          syncBoth: true,
          moveGroupMessageToBottom: true,
          preservePreviousIfRevealed: false,
        };
      }

      case 'ans': {
        if (session.status !== 'active' || session.current_question_id === null) {
          return { handled: true, alertText: 'Сейчас нет активного вопроса.', renderActorOnly: true };
        }
        const turnCheck = this.checkTurnOwner(session, ctx.actorTelegramId);
        if (!turnCheck.allowed) {
          return { handled: true, alertText: turnCheck.alertText };
        }

        this.repos.userStates.set(
          ctx.actorTelegramId,
          'awaiting_answer',
          session.id,
          JSON.stringify({ questionId: session.current_question_id })
        );

        if (ctx.isGroupChat) {
          return {
            handled: true,
            alertText: 'Напишите ваш ответ в беседу (или сделайте Reply на карточку).',
            renderActorOnly: true,
          };
        }

        const data = this.service.getViewData(session);
        return {
          handled: true,
          actorView: this.renderer.renderAwaitingTruthAnswerPrompt(data),
        };
      }

      case 'back': {
        this.repos.userStates.clear(ctx.actorTelegramId);
        return { handled: true, renderActorOnly: true };
      }

      case 'pause': {
        if (session.status !== 'active') {
          return { handled: true, renderActorOnly: true };
        }
        this.service.pauseSession(session.id);
        return { handled: true, syncBoth: true };
      }

      case 'resume': {
        if (session.status !== 'paused') {
          return { handled: true, renderActorOnly: true };
        }
        this.service.resumeSession(session.id);
        return { handled: true, syncBoth: true, moveGroupMessageToBottom: true };
      }

      case 'finish': {
        this.service.completeSession(session.id);
        return { handled: true, syncBoth: true, moveGroupMessageToBottom: true };
      }

      default:
        return { handled: false };
    }
  }

  async handleMessage(ctx: GameContext, text: string): Promise<GameActionResult> {
    const session = ctx.session;
    if (!session || session.status !== 'active' || session.current_question_id === null) {
      this.repos.userStates.clear(ctx.actorTelegramId);
      return { handled: false };
    }

    const userState = this.repos.userStates.get(ctx.actorTelegramId);
    const isAwaitingState =
      userState?.state === 'awaiting_answer' && userState.session_id === session.id;

    if (!isAwaitingState) {
      return { handled: false };
    }

    const trimmed = text.trim();
    if (!trimmed) {
      return { handled: false };
    }

    this.service.saveTruthTextAnswer(
      session.id,
      session.current_question_id,
      ctx.actorTelegramId,
      trimmed
    );
    this.repos.userStates.clear(ctx.actorTelegramId);

    return {
      handled: true,
      syncBoth: true,
    };
  }
}
