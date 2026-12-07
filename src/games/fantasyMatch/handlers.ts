import { Repositories } from '../../database/repositories/index.js';
import { GameActionResult, GameContext, RenderedView, SessionRecord } from '../../types/index.js';
import { isQuestionLevel } from '../../utils/helpers.js';
import { FantasyMatchRenderer } from './renderer.js';
import { FantasyMatchService, isFantasyVote } from './service.js';

export class FantasyMatchHandlers {
  constructor(
    private readonly repos: Repositories,
    private readonly service: FantasyMatchService,
    private readonly renderer: FantasyMatchRenderer
  ) {}

  async start(ctx: GameContext): Promise<GameActionResult> {
    const [u1, u2] = ctx.coupleIds;
    this.service.getOrStartSession(u1, u2);
    return {
      handled: true,
      renderActorOnly: true,
    };
  }

  render(session: SessionRecord, viewerTelegramId: number, isGroupView = false): RenderedView {
    const data = this.service.getViewData(session);
    return this.renderer.render(data, viewerTelegramId, isGroupView);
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
        const res = this.service.selectLevel(session.id, levelArg);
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
    if (!session || session.game_key !== FantasyMatchService.GAME_KEY) {
      return {
        handled: true,
        alertText: 'Активная игровая сессия не найдена. Начните игру из меню.',
        returnToMainMenu: true,
      };
    }

    switch (action) {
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
        const res = this.service.selectLevel(session.id, level);
        if (!res.ok) {
          return { handled: true, alertText: res.reason };
        }
        return { handled: true, syncBoth: true, moveGroupMessageToBottom: true };
      }

      case 'vote': {
        if (session.status !== 'active' || session.current_question_id === null) {
          return { handled: true, alertText: 'Сейчас нет активной карточки.', renderActorOnly: true };
        }
        const vote = args[0];
        if (!isFantasyVote(vote)) {
          return { handled: true, alertText: 'Некорректный выбор.' };
        }

        const res = this.service.saveVote(
          session,
          session.current_question_id,
          ctx.actorTelegramId,
          vote
        );

        if (res.alreadyFinalized) {
          return {
            handled: true,
            alertText: 'Оба уже проголосовали за эту карточку.',
            renderActorOnly: true,
          };
        }

        return {
          handled: true,
          syncBoth: true,
          moveGroupMessageToBottom: res.bothVoted,
        };
      }

      case 'next': {
        if (session.status !== 'active' || session.current_question_id === null) {
          return { handled: true, alertText: 'Раунд уже переключён.', renderActorOnly: true };
        }
        const answers = this.repos.answers.getAnswersForQuestion(
          session.id,
          session.current_question_id
        );
        const u1Ok = answers.some((a) => a.user_id === session.user_1_id);
        const u2Ok = answers.some((a) => a.user_id === session.user_2_id);
        if (!u1Ok || !u2Ok) {
          return {
            handled: true,
            alertText: 'Дождитесь выбора обоих партнёров или нажмите «Пропустить».',
            renderActorOnly: true,
          };
        }

        this.service.advanceOrComplete(session, false);
        return {
          handled: true,
          syncBoth: true,
          moveGroupMessageToBottom: true,
          preservePreviousIfRevealed: true,
        };
      }

      case 'skip': {
        if (session.status !== 'active') {
          return { handled: true, alertText: 'Игра сейчас не активна.', renderActorOnly: true };
        }
        this.service.advanceOrComplete(session, true);
        return {
          handled: true,
          syncBoth: true,
          moveGroupMessageToBottom: true,
          preservePreviousIfRevealed: false,
        };
      }

      case 'matches': {
        const data = this.service.getViewData(session);
        return {
          handled: true,
          actorView: this.renderer.renderMatchesList(data),
        };
      }

      case 'back_to_game': {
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

  async handleMessage(): Promise<GameActionResult> {
    // FantasyMatch is purely button-driven and never intercepts chat messages
    return { handled: false };
  }
}
