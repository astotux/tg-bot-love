import { Repositories } from '../../database/repositories/index.js';
import {
  AnswerRecord,
  QuestionLevel,
  QuestionRecord,
  SessionRecord,
  UserRecord,
} from '../../types/index.js';

export type FantasyVote = 'YES' | 'MAYBE' | 'NO';

export interface FantasyMatchItem {
  roundNumber: number;
  level: QuestionLevel;
  questionText: string;
  matchType: 'strong' | 'open';
}

export interface FantasyMatchViewData {
  session: SessionRecord;
  question: QuestionRecord | null;
  user1: UserRecord;
  user2: UserRecord;
  answers: AnswerRecord[];
  levelCounts: Record<QuestionLevel, number>;
  matches: FantasyMatchItem[];
}

export type AdvanceFantasyResult =
  | { kind: 'advanced'; session: SessionRecord; question: QuestionRecord }
  | { kind: 'exhausted'; session: SessionRecord };

export function isFantasyVote(value: string | undefined): value is FantasyVote {
  return value === 'YES' || value === 'MAYBE' || value === 'NO';
}

export function formatFantasyVoteLabel(vote: FantasyVote): string {
  switch (vote) {
    case 'YES':
      return '🔥 Хочу';
    case 'MAYBE':
      return '🤔 Может быть';
    case 'NO':
      return '🚫 Не моё';
  }
}

export class FantasyMatchService {
  public static readonly GAME_KEY = 'fantasy_match';

  constructor(private readonly repos: Repositories) {}

  getOrStartSession(user1Id: number, user2Id: number): { session: SessionRecord; created: boolean } {
    return this.repos.sessions.createOrGetOngoing(
      FantasyMatchService.GAME_KEY,
      user1Id,
      user2Id,
      'selecting_level'
    );
  }

  getLevelCounts(): Record<QuestionLevel, number> {
    return this.repos.questions.countByLevel(FantasyMatchService.GAME_KEY);
  }

  selectLevel(
    sessionId: number,
    level: QuestionLevel
  ): { ok: true; session: SessionRecord; question: QuestionRecord } | { ok: false; reason: string } {
    const question = this.repos.questions.pickRandomUnusedQuestion(
      FantasyMatchService.GAME_KEY,
      level,
      sessionId
    );
    if (!question) {
      return {
        ok: false,
        reason: `В категории ${level} пока нет карточек фантазий. Добавьте их в questions.txt или SQLite.`,
      };
    }

    const updated = this.repos.sessions.setLevelAndFirstRound(sessionId, level, question.id);
    this.repos.userStates.clearForSession(sessionId);
    return { ok: true, session: updated, question };
  }

  saveVote(
    session: SessionRecord,
    questionId: number,
    userId: number,
    vote: FantasyVote
  ): { saved: boolean; bothVoted: boolean; alreadyFinalized: boolean } {
    const currentAnswers = this.repos.answers.getAnswersForQuestion(session.id, questionId);
    const alreadyBoth =
      currentAnswers.some((a) => a.user_id === session.user_1_id) &&
      currentAnswers.some((a) => a.user_id === session.user_2_id);

    if (alreadyBoth) {
      return { saved: false, bothVoted: true, alreadyFinalized: true };
    }

    this.repos.answers.saveAnswer(session.id, questionId, userId, vote, true);

    const updatedAnswers = this.repos.answers.getAnswersForQuestion(session.id, questionId);
    const bothVoted =
      updatedAnswers.some((a) => a.user_id === session.user_1_id) &&
      updatedAnswers.some((a) => a.user_id === session.user_2_id);

    if (bothVoted) {
      this.repos.sessions.markCurrentQuestionAnswered(session.id, questionId);
    }

    return { saved: true, bothVoted, alreadyFinalized: false };
  }

  advanceOrComplete(session: SessionRecord, markSkipped = false): AdvanceFantasyResult {
    this.repos.userStates.clearForSession(session.id);

    if (markSkipped) {
      this.repos.sessions.markCurrentQuestionSkipped(session.id);
    }

    if (!session.level) {
      const completed = this.completeSession(session.id);
      return { kind: 'exhausted', session: completed };
    }

    const nextQuestion = this.repos.questions.pickRandomUnusedQuestion(
      FantasyMatchService.GAME_KEY,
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

    const matches = this.getSessionMatches(session);
    const strongCount = matches.filter((m) => m.matchType === 'strong').length;
    const openCount = matches.filter((m) => m.matchType === 'open').length;
    const levelLabel = session.level ?? '—';

    const summary = `Совпадение фантазий (${levelLabel}): раундов ${session.current_round}, полных совпадений ${strongCount}, открытых ${openCount}`;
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

  getSessionMatches(session: SessionRecord): FantasyMatchItem[] {
    const details = this.repos.history.getSessionRoundDetails(session.id);
    const matches: FantasyMatchItem[] = [];

    for (const round of details) {
      const v1 = round.answers.find((a) => a.user_id === session.user_1_id)?.answer_text;
      const v2 = round.answers.find((a) => a.user_id === session.user_2_id)?.answer_text;

      if (!isFantasyVote(v1) || !isFantasyVote(v2)) {
        continue;
      }
      if (v1 === 'NO' || v2 === 'NO') {
        continue;
      }

      matches.push({
        roundNumber: round.round_number,
        level: round.level,
        questionText: round.question_text,
        matchType: v1 === 'YES' && v2 === 'YES' ? 'strong' : 'open',
      });
    }

    return matches;
  }

  getViewData(session: SessionRecord): FantasyMatchViewData {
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

    return {
      session,
      question,
      user1,
      user2,
      answers,
      levelCounts: this.getLevelCounts(),
      matches: this.getSessionMatches(session),
    };
  }
}
