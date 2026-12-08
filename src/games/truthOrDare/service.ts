import { Repositories } from '../../database/repositories/index.js';
import {
  AnswerRecord,
  PlayMode,
  QuestionLevel,
  QuestionRecord,
  SessionRecord,
  UserRecord,
} from '../../types/index.js';

export type TruthOrDareChoice = 'truth' | 'dare';

export const TOD_TRUTH_KEY = 'tod_truth';
export const TOD_DARE_ONLINE_KEY = 'tod_dare_online';
export const TOD_DARE_IN_PERSON_KEY = 'tod_dare_in_person';

export interface TruthOrDareLevelCounts {
  truth: Record<QuestionLevel, number>;
  dare: Record<QuestionLevel, number>;
  total: Record<QuestionLevel, number>;
}

export interface TruthOrDareViewData {
  session: SessionRecord;
  question: QuestionRecord | null;
  cardType: TruthOrDareChoice | null;
  turnUser: UserRecord;
  user1: UserRecord;
  user2: UserRecord;
  answers: AnswerRecord[];
  counts: TruthOrDareLevelCounts;
  playModeConfigured: boolean;
}

export class TruthOrDareService {
  public static readonly GAME_KEY = 'truth_or_dare';

  constructor(private readonly repos: Repositories) {
    this.ensureSubGameKeys();
  }

  private ensureSubGameKeys(): void {
    const subKeys: Array<{ key: string; name: string }> = [
      { key: TOD_TRUTH_KEY, name: 'Правда или действие — Правда' },
      { key: TOD_DARE_ONLINE_KEY, name: 'Правда или действие — Действие (Онлайн)' },
      { key: TOD_DARE_IN_PERSON_KEY, name: 'Правда или действие — Действие (Вживую)' },
    ];
    for (const item of subKeys) {
      if (!this.repos.games.findByKey(item.key)) {
        this.repos.games.upsertGame(item.key, item.name, '', false);
      }
    }
  }

  getOrStartSession(user1Id: number, user2Id: number): { session: SessionRecord; created: boolean } {
    return this.repos.sessions.createOrGetOngoing(
      TruthOrDareService.GAME_KEY,
      user1Id,
      user2Id,
      'selecting_level'
    );
  }

  getCountsForMode(playMode: PlayMode): TruthOrDareLevelCounts {
    const truth = this.repos.questions.countByLevel(TOD_TRUTH_KEY);
    const dareKey = playMode === 'in_person' ? TOD_DARE_IN_PERSON_KEY : TOD_DARE_ONLINE_KEY;
    const dare = this.repos.questions.countByLevel(dareKey);

    return {
      truth,
      dare,
      total: {
        EASY: truth.EASY + dare.EASY,
        MEDIUM: truth.MEDIUM + dare.MEDIUM,
        HOT: truth.HOT + dare.HOT,
      },
    };
  }

  getTurnUserId(session: SessionRecord): number {
    return session.current_round % 2 === 1 ? session.user_1_id : session.user_2_id;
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

  selectLevel(
    session: SessionRecord,
    level: QuestionLevel
  ): { ok: true; session: SessionRecord } | { ok: false; reason: string } {
    const counts = this.getCountsForMode(session.play_mode);
    if (counts.total[level] === 0) {
      return {
        ok: false,
        reason: `В категории ${level} пока нет карточек для «Правды или действия».`,
      };
    }

    const updated = this.repos.sessions.startTurnBasedLevel(session.id, level);
    this.repos.userStates.clearForSession(session.id);
    return { ok: true, session: updated };
  }

  private getSubKey(choice: TruthOrDareChoice, playMode: PlayMode): string {
    if (choice === 'truth') return TOD_TRUTH_KEY;
    return playMode === 'in_person' ? TOD_DARE_IN_PERSON_KEY : TOD_DARE_ONLINE_KEY;
  }

  pickCard(
    session: SessionRecord,
    choice: TruthOrDareChoice,
    isReroll = false
  ):
    | { ok: true; session: SessionRecord; question: QuestionRecord }
    | { ok: false; bothExhausted: boolean; reason: string } {
    if (!session.level) {
      return { ok: false, bothExhausted: true, reason: 'Не выбран уровень.' };
    }

    const subKey = this.getSubKey(choice, session.play_mode);
    const question = this.repos.questions.pickRandomUnusedQuestion(
      subKey,
      session.level,
      session.id
    );

    if (!question) {
      const otherChoice: TruthOrDareChoice = choice === 'truth' ? 'dare' : 'truth';
      const otherSubKey = this.getSubKey(otherChoice, session.play_mode);
      const otherAvailable = this.repos.questions.pickRandomUnusedQuestion(
        otherSubKey,
        session.level,
        session.id
      );

      if (!otherAvailable) {
        this.completeSession(session.id);
        return {
          ok: false,
          bothExhausted: true,
          reason: 'Все карточки этого уровня закончились!',
        };
      }

      const label = choice === 'truth' ? 'Правда' : 'Действие';
      const otherLabel = otherChoice === 'truth' ? 'Правда' : 'Действие';
      return {
        ok: false,
        bothExhausted: false,
        reason: `Карточки «${label}» в этом уровне закончились — выберите «${otherLabel}».`,
      };
    }

    const updated = isReroll
      ? this.repos.sessions.replaceTurnQuestion(session.id, question.id)
      : this.repos.sessions.assignTurnQuestion(session.id, question.id);

    this.repos.userStates.clearForSession(session.id);
    return { ok: true, session: updated, question };
  }

  advanceTurn(session: SessionRecord, markSkipped: boolean): { session: SessionRecord; completed: boolean } {
    this.repos.userStates.clearForSession(session.id);
    const updated = this.repos.sessions.advanceTurn(session.id, markSkipped);

    if (!updated.level) {
      const completed = this.completeSession(updated.id);
      return { session: completed, completed: true };
    }

    const hasTruth = this.repos.questions.pickRandomUnusedQuestion(
      TOD_TRUTH_KEY,
      updated.level,
      updated.id
    );
    const dareKey = updated.play_mode === 'in_person' ? TOD_DARE_IN_PERSON_KEY : TOD_DARE_ONLINE_KEY;
    const hasDare = this.repos.questions.pickRandomUnusedQuestion(
      dareKey,
      updated.level,
      updated.id
    );

    if (!hasTruth && !hasDare) {
      const completed = this.completeSession(updated.id);
      return { session: completed, completed: true };
    }

    return { session: updated, completed: false };
  }

  completeSession(sessionId: number): SessionRecord {
    const session = this.repos.sessions.setStatus(sessionId, 'completed')!;
    this.repos.userStates.clearForSession(sessionId);

    const rounds = this.repos.sessions.getSessionQuestions(sessionId);
    const doneCount = rounds.filter((r) => r.status === 'answered').length;
    const skippedCount = rounds.filter((r) => r.status === 'skipped').length;
    const levelLabel = session.level ?? '—';
    const modeLabel = session.play_mode === 'in_person' ? 'Вживую' : 'Онлайн';

    const summary = `Правда или действие 18+ (${levelLabel} · ${modeLabel}): выполнено ${doneCount}, пропущено ${skippedCount}`;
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

  saveTruthTextAnswer(sessionId: number, questionId: number, userId: number, text: string): void {
    this.repos.answers.saveAnswer(sessionId, questionId, userId, text, true);
  }

  getViewData(session: SessionRecord): TruthOrDareViewData {
    const question =
      session.current_question_id !== null
        ? this.repos.questions.findById(session.current_question_id)
        : null;

    let cardType: TruthOrDareChoice | null = null;
    if (question) {
      cardType = question.game_key === TOD_TRUTH_KEY ? 'truth' : 'dare';
    }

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

    const turnUserId = this.getTurnUserId(session);
    const turnUser = turnUserId === user1.telegram_id ? user1 : user2;

    const answers =
      session.current_question_id !== null
        ? this.repos.answers.getAnswersForQuestion(session.id, session.current_question_id)
        : [];

    const couple = session.couple_id
      ? this.repos.couples.findById(session.couple_id)
      : this.repos.couples.findActiveCoupleForUser(session.user_1_id);
    const playModeConfigured = couple ? couple.play_mode_configured === 1 : true;

    return {
      session,
      question,
      cardType,
      turnUser,
      user1,
      user2,
      answers,
      counts: this.getCountsForMode(session.play_mode),
      playModeConfigured,
    };
  }
}
