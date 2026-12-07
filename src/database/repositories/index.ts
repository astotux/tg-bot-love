import Database from 'better-sqlite3';
import { UsersRepository } from './usersRepository.js';
import { GamesRepository } from './gamesRepository.js';
import { QuestionsRepository } from './questionsRepository.js';
import { SessionsRepository } from './sessionsRepository.js';
import { AnswersRepository } from './answersRepository.js';
import { UserStatesRepository } from './userStatesRepository.js';
import { UserMessagesRepository } from './userMessagesRepository.js';
import { HistoryRepository } from './historyRepository.js';
import { CouplesRepository } from './couplesRepository.js';

export interface Repositories {
  users: UsersRepository;
  couples: CouplesRepository;
  games: GamesRepository;
  questions: QuestionsRepository;
  sessions: SessionsRepository;
  answers: AnswersRepository;
  userStates: UserStatesRepository;
  userMessages: UserMessagesRepository;
  history: HistoryRepository;
}

export function createRepositories(db: Database.Database): Repositories {
  return {
    users: new UsersRepository(db),
    couples: new CouplesRepository(db),
    games: new GamesRepository(db),
    questions: new QuestionsRepository(db),
    sessions: new SessionsRepository(db),
    answers: new AnswersRepository(db),
    userStates: new UserStatesRepository(db),
    userMessages: new UserMessagesRepository(db),
    history: new HistoryRepository(db),
  };
}
