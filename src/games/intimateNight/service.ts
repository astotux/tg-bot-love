import { Repositories } from '../../database/repositories/index.js';
import {
  AnswerRecord,
  PlayMode,
  QuestionLevel,
  QuestionRecord,
  SessionRecord,
  UserRecord,
} from '../../types/index.js';

export interface IntimateNightViewData {
  session: SessionRecord;
  question: QuestionRecord | null;
  user1: UserRecord;
  user2: UserRecord;
  answers: AnswerRecord[];
  levelCounts: Record<QuestionLevel, number>;
  playModeConfigured: boolean;
}

export type AdvanceResult =
  | { kind: 'advanced'; session: SessionRecord; question: QuestionRecord }
  | { kind: 'exhausted'; session: SessionRecord };

export class IntimateNightService {
  public static readonly GAME_KEY = 'intimate_night';

  constructor(private readonly repos: Repositories) {}

  getOrStartSession(user1Id: number, user2Id: number): { session: SessionRecord; created: boolean } {
    return this.repos.sessions.createOrGetOngoing(
      IntimateNightService.GAME_KEY,
      user1Id,
      user2Id,
      'selecting_level'
    );
  }

  getLevelCounts(): Record<QuestionLevel, number> {
    return this.repos.questions.countByLevel(IntimateNightService.GAME_KEY);
  }

  selectLevel(
    sessionId: number,
    level: QuestionLevel
  ): { ok: true; session: SessionRecord; question: QuestionRecord } | { ok: false; reason: string } {
    const question = this.repos.questions.pickRandomUnusedQuestion(
      IntimateNightService.GAME_KEY,
      level,
      sessionId
    );
    if (!question) {
      return {
        ok: false,
        reason: `В категории ${level} пока нет активных вопросов. Добавьте их в SQLite.`,
      };
    }

    const updated = this.repos.sessions.setLevelAndFirstRound(sessionId, level, question.id);
    this.repos.userStates.clearForSession(sessionId);
    return { ok: true, session: updated, question };
  }

  advanceOrComplete(session: SessionRecord, markSkipped = false): AdvanceResult {
    this.repos.userStates.clearForSession(session.id);

    if (markSkipped) {
      this.repos.sessions.markCurrentQuestionSkipped(session.id);
    }

    if (!session.level) {
      const completed = this.completeSession(session.id);
      return { kind: 'exhausted', session: completed };
    }

    const nextQuestion = this.repos.questions.pickRandomUnusedQuestion(
      IntimateNightService.GAME_KEY,
      session.level,
      session.id
    );

    if (!nextQuestion) {
      const completed = this.completeSession(session.id);
      return { kind: 'exhausted', session: completed };
    }

    const updated = this.repos.sessions.advanceToNextRound(session.id, nextQuestion.id);
    return { kind: 'advanced', session: updated, question: nextQuestion };
  }

  completeSession(sessionId: number): SessionRecord {
    const session = this.repos.sessions.setStatus(sessionId, 'completed')!;
    this.repos.userStates.clearForSession(sessionId);

    const rounds = this.repos.sessions.getSessionQuestions(sessionId);
    const answeredCount = rounds.filter((r) => r.status === 'answered').length;
    const skippedCount = rounds.filter((r) => r.status === 'skipped').length;
    const levelLabel = session.level ?? '—';

    const summary = `Наша интимная ночь (${levelLabel}): раундов ${session.current_round}, отвечено ${answeredCount}, пропущено ${skippedCount}`;
    this.repos.history.recordCompletedSession(sessionId, summary);

    return session;
  }

  pauseSession(sessionId: number): SessionRecord {
    this.repos.userStates.clearForSession(sessionId);
    return this.repos.sessions.setStatus(sessionId, 'paused')!;
  }

  resumeSession(sessionId: number): SessionRecord {
    return this.repos.sessions.setStatus(sessionId, 'active')!;
  }

  getExistingAnswer(
    sessionId: number,
    questionId: number,
    userId: number
  ): AnswerRecord | null {
    return this.repos.answers.findAnswer(sessionId, questionId, userId);
  }

  saveAnswer(
    sessionId: number,
    questionId: number,
    userId: number,
    answerText: string,
    allowOverwrite: boolean
  ): { saved: boolean; alreadyExists: boolean; bothAnswered: boolean } {
    const res = this.repos.answers.saveAnswer(
      sessionId,
      questionId,
      userId,
      answerText,
      allowOverwrite
    );

    if (!res.saved) {
      return { saved: false, alreadyExists: res.alreadyExists, bothAnswered: false };
    }

    const answers = this.repos.answers.getAnswersForQuestion(sessionId, questionId);
    const session = this.repos.sessions.findById(sessionId);
    const bothAnswered =
      !!session &&
      answers.some((a) => a.user_id === session.user_1_id) &&
      answers.some((a) => a.user_id === session.user_2_id);

    if (bothAnswered) {
      this.repos.sessions.markCurrentQuestionAnswered(sessionId, questionId);
    }

    return { saved: true, alreadyExists: res.alreadyExists, bothAnswered };
  }

  setPlayMode(userId: number, mode: PlayMode): void {
    const couple = this.repos.couples.findActiveCoupleForUser(userId);
    if (couple) {
      this.repos.couples.setPlayMode(couple.id, mode);
    }
  }

  togglePlayMode(userId: number): PlayMode {
    const couple = this.repos.couples.findActiveCoupleForUser(userId);
    if (!couple) return 'online';
    const updated = this.repos.couples.togglePlayMode(couple.id);
    return updated?.play_mode ?? 'online';
  }

  getViewData(session: SessionRecord): IntimateNightViewData {
    const question =
      session.current_question_id !== null
        ? this.repos.questions.findById(session.current_question_id)
        : null;

    const user1 = this.repos.users.findByTelegramId(session.user_1_id) ?? {
      id: 0,
      telegram_id: session.user_1_id,
      display_name: 'Партнёр 1',
      created_at: '',
    };
    const user2 = this.repos.users.findByTelegramId(session.user_2_id) ?? {
      id: 0,
      telegram_id: session.user_2_id,
      display_name: 'Партнёр 2',
      created_at: '',
    };

    const answers =
      session.current_question_id !== null
        ? this.repos.answers.getAnswersForQuestion(session.id, session.current_question_id)
        : [];

    const levelCounts = this.getLevelCounts();
    const couple = session.couple_id
      ? this.repos.couples.findById(session.couple_id)
      : this.repos.couples.findActiveCoupleForUser(session.user_1_id);
    const playModeConfigured = couple ? couple.play_mode_configured === 1 : true;

    return {
      session,
      question,
      user1,
      user2,
      answers,
      levelCounts,
      playModeConfigured,
    };
  }
}
