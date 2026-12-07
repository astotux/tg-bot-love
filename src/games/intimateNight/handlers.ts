import { Repositories } from '../../database/repositories/index.js';
import { GameActionResult, GameContext, RenderedView, SessionRecord } from '../../types/index.js';
import { isQuestionLevel } from '../../utils/helpers.js';
import { IntimateNightRenderer } from './renderer.js';
import { IntimateNightService } from './service.js';

interface AwaitingPayload {
  questionId: number;
  mode: 'new' | 'overwrite';
  pendingText?: string;
}

export class IntimateNightHandlers {
  constructor(
    private readonly repos: Repositories,
    private readonly service: IntimateNightService,
    private readonly renderer: IntimateNightRenderer
  ) {}

  async start(ctx: GameContext): Promise<GameActionResult> {
    const [u1, u2] = ctx.coupleIds;
    const { session, created } = this.service.getOrStartSession(u1, u2);

    if (created || session.status === 'selecting_level') {
      return {
        handled: true,
        renderActorOnly: true,
      };
    }

    return {
      handled: true,
      renderActorOnly: true,
    };
  }

  render(session: SessionRecord, viewerTelegramId: number): RenderedView {
    const data = this.service.getViewData(session);
    return this.renderer.render(data, viewerTelegramId);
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
        return { handled: true, syncBoth: true };
      }
      return { handled: true, syncBoth: true };
    }

    if (action === 'new_lvl') {
      const [u1, u2] = ctx.coupleIds;
      this.service.getOrStartSession(u1, u2);
      return { handled: true, syncBoth: true };
    }

    const session = ctx.session;
    if (!session || session.game_key !== IntimateNightService.GAME_KEY) {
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
        return { handled: true, syncBoth: true };
      }

      case 'ans': {
        if (session.status !== 'active' || session.current_question_id === null) {
          return { handled: true, alertText: 'Сейчас нет активного вопроса.', renderActorOnly: true };
        }
        const existing = this.service.getExistingAnswer(
          session.id,
          session.current_question_id,
          ctx.actorTelegramId
        );
        if (existing) {
          const payload: AwaitingPayload = {
            questionId: session.current_question_id,
            mode: 'overwrite',
          };
          this.repos.userStates.set(
            ctx.actorTelegramId,
            'confirming_overwrite',
            session.id,
            JSON.stringify(payload)
          );
          const data = this.service.getViewData(session);
          return {
            handled: true,
            actorView: this.renderer.renderConfirmOverwritePrompt(data, false),
          };
        }

        const payload: AwaitingPayload = {
          questionId: session.current_question_id,
          mode: 'new',
        };
        this.repos.userStates.set(
          ctx.actorTelegramId,
          'awaiting_answer',
          session.id,
          JSON.stringify(payload)
        );
        const data = this.service.getViewData(session);
        return {
          handled: true,
          actorView: this.renderer.renderAwaitingAnswerPrompt(data, false),
        };
      }

      case 'edit': {
        if (session.status !== 'active' || session.current_question_id === null) {
          return { handled: true, alertText: 'Сейчас нет активного вопроса.', renderActorOnly: true };
        }
        const existing = this.service.getExistingAnswer(
          session.id,
          session.current_question_id,
          ctx.actorTelegramId
        );
        if (!existing) {
          const payload: AwaitingPayload = {
            questionId: session.current_question_id,
            mode: 'new',
          };
          this.repos.userStates.set(
            ctx.actorTelegramId,
            'awaiting_answer',
            session.id,
            JSON.stringify(payload)
          );
          const data = this.service.getViewData(session);
          return {
            handled: true,
            actorView: this.renderer.renderAwaitingAnswerPrompt(data, false),
          };
        }

        const payload: AwaitingPayload = {
          questionId: session.current_question_id,
          mode: 'overwrite',
        };
        this.repos.userStates.set(
          ctx.actorTelegramId,
          'confirming_overwrite',
          session.id,
          JSON.stringify(payload)
        );
        const data = this.service.getViewData(session);
        return {
          handled: true,
          actorView: this.renderer.renderConfirmOverwritePrompt(data, false),
        };
      }

      case 'ow_yes': {
        if (session.status !== 'active' || session.current_question_id === null) {
          this.repos.userStates.clear(ctx.actorTelegramId);
          return { handled: true, renderActorOnly: true };
        }

        const userState = this.repos.userStates.get(ctx.actorTelegramId);
        let parsed: AwaitingPayload | null = null;
        if (userState?.payload) {
          try {
            parsed = JSON.parse(userState.payload) as AwaitingPayload;
          } catch {
            parsed = null;
          }
        }

        if (
          parsed?.pendingText &&
          parsed.questionId === session.current_question_id
        ) {
          this.service.saveAnswer(
            session.id,
            session.current_question_id,
            ctx.actorTelegramId,
            parsed.pendingText,
            true
          );
          this.repos.userStates.clear(ctx.actorTelegramId);
          return {
            handled: true,
            alertText: 'Ответ обновлён.',
            syncBoth: true,
          };
        }

        const payload: AwaitingPayload = {
          questionId: session.current_question_id,
          mode: 'overwrite',
        };
        this.repos.userStates.set(
          ctx.actorTelegramId,
          'awaiting_answer',
          session.id,
          JSON.stringify(payload)
        );
        const data = this.service.getViewData(session);
        return {
          handled: true,
          actorView: this.renderer.renderAwaitingAnswerPrompt(data, true),
        };
      }

      case 'ow_no':
      case 'back': {
        this.repos.userStates.clear(ctx.actorTelegramId);
        return { handled: true, renderActorOnly: true };
      }

      case 'skip': {
        if (session.status !== 'active') {
          return { handled: true, alertText: 'Игра сейчас не активна.', renderActorOnly: true };
        }
        this.service.advanceOrComplete(session, true);
        return { handled: true, syncBoth: true };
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
            alertText: 'Дождитесь ответов обоих партнёров или нажмите «Пропустить».',
            renderActorOnly: true,
          };
        }

        this.service.advanceOrComplete(session, false);
        return { handled: true, syncBoth: true };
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
        return { handled: true, syncBoth: true };
      }

      case 'finish': {
        this.service.completeSession(session.id);
        return { handled: true, syncBoth: true };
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
    if (!userState || userState.state !== 'awaiting_answer') {
      return { handled: false };
    }

    let payload: AwaitingPayload = {
      questionId: session.current_question_id,
      mode: 'new',
    };
    if (userState.payload) {
      try {
        payload = JSON.parse(userState.payload) as AwaitingPayload;
      } catch {
        // Keep default payload
      }
    }

    // If round moved forward while user was typing, discard stale prompt cleanly
    if (payload.questionId !== session.current_question_id) {
      this.repos.userStates.clear(ctx.actorTelegramId);
      return {
        handled: true,
        renderActorOnly: true,
      };
    }

    const trimmed = text.trim();
    if (!trimmed) {
      return { handled: true, renderActorOnly: true };
    }

    const allowOverwrite = payload.mode === 'overwrite';
    const saveRes = this.service.saveAnswer(
      session.id,
      session.current_question_id,
      ctx.actorTelegramId,
      trimmed,
      allowOverwrite
    );

    if (!saveRes.saved && saveRes.alreadyExists) {
      // Do not overwrite existing answer without explicit confirmation
      const confirmPayload: AwaitingPayload = {
        questionId: session.current_question_id,
        mode: 'overwrite',
        pendingText: trimmed,
      };
      this.repos.userStates.set(
        ctx.actorTelegramId,
        'confirming_overwrite',
        session.id,
        JSON.stringify(confirmPayload)
      );
      const data = this.service.getViewData(session);
      return {
        handled: true,
        actorView: this.renderer.renderConfirmOverwritePrompt(data, true),
      };
    }

    this.repos.userStates.clear(ctx.actorTelegramId);
    return {
      handled: true,
      syncBoth: true,
    };
  }
}
