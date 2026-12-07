import { Repositories } from '../../database/repositories/index.js';
import {
  GameActionResult,
  GameContext,
  RenderedView,
  RenderViewContext,
  SessionRecord,
} from '../../types/index.js';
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
    if (!session || session.game_key !== IntimateNightService.GAME_KEY) {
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
        const res = this.service.selectLevel(session.id, level);
        if (!res.ok) {
          return { handled: true, alertText: res.reason };
        }
        return { handled: true, syncBoth: true, moveGroupMessageToBottom: true };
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
          const actorName = this.repos.users.findByTelegramId(ctx.actorTelegramId)?.display_name;
          return {
            handled: true,
            actorView: this.renderer.renderConfirmOverwritePrompt(data, false, actorName),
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

        if (ctx.isGroupChat) {
          // Keep the question visible in the shared group message so the partner isn't blocked
          return {
            handled: true,
            alertText: 'Напишите ответ в беседу (или сделайте Reply на сообщение с вопросом).',
            renderActorOnly: true,
          };
        }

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
          if (ctx.isGroupChat) {
            return {
              handled: true,
              alertText: 'Напишите ваш ответ в беседу (или сделайте Reply на вопрос).',
              renderActorOnly: true,
            };
          }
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
        const actorName = this.repos.users.findByTelegramId(ctx.actorTelegramId)?.display_name;
        return {
          handled: true,
          actorView: this.renderer.renderConfirmOverwritePrompt(data, false, actorName),
        };
      }

      case 'ow_yes': {
        if (session.status !== 'active' || session.current_question_id === null) {
          this.repos.userStates.clear(ctx.actorTelegramId);
          return { handled: true, renderActorOnly: true };
        }

        const userState = this.repos.userStates.get(ctx.actorTelegramId);
        if (!userState || userState.state !== 'confirming_overwrite') {
          return {
            handled: true,
            alertText: 'Эта кнопка подтверждения предназначена для другого партнёра.',
          };
        }

        let parsed: AwaitingPayload | null = null;
        if (userState.payload) {
          try {
            parsed = JSON.parse(userState.payload) as AwaitingPayload;
          } catch {
            parsed = null;
          }
        }

        if (parsed?.pendingText && parsed.questionId === session.current_question_id) {
          const saveRes = this.service.saveAnswer(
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
            moveGroupMessageToBottom: saveRes.bothAnswered,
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

        if (ctx.isGroupChat) {
          return {
            handled: true,
            alertText: 'Отправьте новый ответ в беседу (или сделайте Reply на вопрос).',
            syncBoth: true,
          };
        }

        const data = this.service.getViewData(session);
        return {
          handled: true,
          actorView: this.renderer.renderAwaitingAnswerPrompt(data, true),
        };
      }

      case 'ow_no': {
        const userState = this.repos.userStates.get(ctx.actorTelegramId);
        if (!userState || userState.state !== 'confirming_overwrite') {
          return {
            handled: true,
            alertText: 'Эта кнопка предназначена для партнёра, который меняет ответ.',
          };
        }
        this.repos.userStates.clear(ctx.actorTelegramId);
        return { handled: true, renderActorOnly: true };
      }

      case 'back': {
        this.repos.userStates.clear(ctx.actorTelegramId);
        return { handled: true, renderActorOnly: true };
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

      case 'next': {
        if (session.status !== 'active' || session.current_question_id === null) {
          return { handled: true, alertText: 'Раунд уже переключён.', renderActorOnly: true };
        }

        if (session.play_mode === 'in_person') {
          this.service.advanceOrComplete(session, false);
          return {
            handled: true,
            syncBoth: true,
            moveGroupMessageToBottom: true,
            preservePreviousIfRevealed: false,
          };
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
        return {
          handled: true,
          syncBoth: true,
          moveGroupMessageToBottom: true,
          preservePreviousIfRevealed: true,
        };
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
        return { handled: true, syncBoth: true };
      }

      default:
        return { handled: false };
    }
  }

  async handleMessage(ctx: GameContext, text: string): Promise<GameActionResult> {
    const session = ctx.session;
    if (
      !session ||
      session.status !== 'active' ||
      session.current_question_id === null ||
      session.play_mode === 'in_person'
    ) {
      this.repos.userStates.clear(ctx.actorTelegramId);
      return { handled: false };
    }

    const existingAnswers = this.repos.answers.getAnswersForQuestion(
      session.id,
      session.current_question_id
    );
    const bothAlreadyAnswered =
      existingAnswers.some((a) => a.user_id === session.user_1_id) &&
      existingAnswers.some((a) => a.user_id === session.user_2_id);

    const userState = this.repos.userStates.get(ctx.actorTelegramId);
    const isAwaitingState =
      userState?.state === 'awaiting_answer' && userState.session_id === session.id;

    // Never butt into post-reveal discussion unless the user explicitly clicked "Edit"
    if (bothAlreadyAnswered && !isAwaitingState) {
      return { handled: false };
    }

    if (!isAwaitingState && !ctx.isReplyAnswer) {
      return { handled: false };
    }

    let payload: AwaitingPayload = {
      questionId: session.current_question_id,
      mode: 'new',
    };
    if (isAwaitingState && userState?.payload) {
      try {
        payload = JSON.parse(userState.payload) as AwaitingPayload;
      } catch {
        // Keep default payload
      }
    }

    if (isAwaitingState && payload.questionId !== session.current_question_id) {
      this.repos.userStates.clear(ctx.actorTelegramId);
      return {
        handled: true,
        renderActorOnly: true,
      };
    }

    const trimmed = text.trim();
    if (!trimmed) {
      return { handled: false };
    }

    // If replying directly without pressing Edit when user already answered, ignore silently
    if (
      ctx.isReplyAnswer &&
      !isAwaitingState &&
      existingAnswers.some((a) => a.user_id === ctx.actorTelegramId)
    ) {
      return { handled: false };
    }

    const allowOverwrite = isAwaitingState && payload.mode === 'overwrite';
    const saveRes = this.service.saveAnswer(
      session.id,
      session.current_question_id,
      ctx.actorTelegramId,
      trimmed,
      allowOverwrite
    );

    if (!saveRes.saved && saveRes.alreadyExists) {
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
      const actorName = this.repos.users.findByTelegramId(ctx.actorTelegramId)?.display_name;
      return {
        handled: true,
        actorView: this.renderer.renderConfirmOverwritePrompt(data, true, actorName),
      };
    }

    this.repos.userStates.clear(ctx.actorTelegramId);
    return {
      handled: true,
      syncBoth: true,
      moveGroupMessageToBottom: saveRes.bothAnswered,
    };
  }
}
