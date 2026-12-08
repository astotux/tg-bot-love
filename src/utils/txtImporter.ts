import Database from 'better-sqlite3';
import { GamesRepository } from '../database/repositories/gamesRepository.js';
import { QuestionsRepository } from '../database/repositories/questionsRepository.js';
import { QuestionLevel } from '../types/index.js';
import { isQuestionLevel } from './helpers.js';

export interface ParsedTxtQuestion {
  gameKey: string;
  level: QuestionLevel;
  questionText: string;
}

export interface TxtParseResult {
  questions: ParsedTxtQuestion[];
  errors: string[];
}

export interface TxtImportResult {
  totalParsed: number;
  inserted: number;
  skipped: number;
  errors: string[];
}

const DEFAULT_GAME_KEY = 'intimate_night';

/**
 * Parses plain-text questions grouped by [EASY], [MEDIUM], [HOT] (or [game_key:LEVEL]).
 */
export function parseQuestionsTxt(content: string): TxtParseResult {
  const lines = content.replace(/^\uFEFF/, '').split(/\r?\n/);
  const questions: ParsedTxtQuestion[] = [];
  const errors: string[] = [];

  let currentGameKey = DEFAULT_GAME_KEY;
  let currentLevel: QuestionLevel | null = null;

  for (let idx = 0; idx < lines.length; idx++) {
    const line = lines[idx].trim();
    if (!line || line.startsWith('#')) {
      continue;
    }

    const sectionMatch = line.match(/^\[([^\]]+)\]$/);
    if (sectionMatch) {
      const inner = sectionMatch[1].trim();
      const colonIdx = inner.indexOf(':');
      if (colonIdx !== -1) {
        const gamePart = inner.slice(0, colonIdx).trim();
        const levelPart = inner.slice(colonIdx + 1).trim().toUpperCase();
        if (!gamePart || !isQuestionLevel(levelPart)) {
          errors.push(`Line ${idx + 1}: invalid section [${inner}]`);
          currentLevel = null;
        } else {
          currentGameKey = gamePart;
          currentLevel = levelPart;
        }
      } else {
        const levelPart = inner.toUpperCase();
        if (!isQuestionLevel(levelPart)) {
          errors.push(`Line ${idx + 1}: unknown level [${inner}] (expected EASY, MEDIUM, or HOT)`);
          currentLevel = null;
        } else {
          currentGameKey = DEFAULT_GAME_KEY;
          currentLevel = levelPart;
        }
      }
      continue;
    }

    if (!currentLevel) {
      errors.push(`Line ${idx + 1}: question appears before any [EASY] / [MEDIUM] / [HOT] header`);
      continue;
    }

    questions.push({
      gameKey: currentGameKey,
      level: currentLevel,
      questionText: line,
    });
  }

  return { questions, errors };
}

function escapeSqlString(value: string): string {
  return value.replace(/'/g, "''");
}

/**
 * Generates an idempotent seed.sql script from parsed questions.
 */
export function generateSeedSql(questions: ParsedTxtQuestion[]): string {
  const header = [
    '-- Auto-generated from questions.txt via `npm run sync:questions`',
    '-- Safe to run repeatedly after migrations',
    '',
    "INSERT OR IGNORE INTO games (game_key, name, description, enabled)",
    'VALUES (',
    "  'intimate_night',",
    "  'Наша интимная ночь',",
    "  'Парные вопросы с независимыми ответами и синхронным раскрытием результатов.',",
    '  1',
    ');',
    '',
    "INSERT OR IGNORE INTO games (game_key, name, description, enabled)",
    'VALUES (',
    "  'fantasy_match',",
    "  'Совпадение фантазий',",
    "  'Тайное голосование по идеям 18+: общие желания открываются только при совпадении обоих.',",
    '  1',
    ');',
    '',
    "INSERT OR IGNORE INTO games (game_key, name, description, enabled)",
    'VALUES (',
    "  'truth_or_dare',",
    "  'Правда или действие 18+',",
    "  'Поочерёдные откровенные вопросы и задания под формат Онлайн или Вживую.',",
    '  1',
    ');',
    '',
    "INSERT OR IGNORE INTO games (game_key, name, description, enabled) VALUES ('tod_truth', 'Правда или действие — Правда', '', 0);",
    "INSERT OR IGNORE INTO games (game_key, name, description, enabled) VALUES ('tod_dare_online', 'Правда или действие — Действие (Онлайн)', '', 0);",
    "INSERT OR IGNORE INTO games (game_key, name, description, enabled) VALUES ('tod_dare_in_person', 'Правда или действие — Действие (Вживую)', '', 0);",
    '',
  ];

  const blocks: string[] = [...header];
  const levels: QuestionLevel[] = ['EASY', 'MEDIUM', 'HOT'];

  for (const level of levels) {
    const levelQuestions = questions.filter((q) => q.level === level);
    if (levelQuestions.length === 0) continue;

    blocks.push(`-- ${level}`);
    for (const q of levelQuestions) {
      const gameSql = escapeSqlString(q.gameKey);
      const textSql = escapeSqlString(q.questionText);
      blocks.push(
        `INSERT INTO questions (game_key, level, question_text, enabled)`,
        `SELECT '${gameSql}', '${q.level}', '${textSql}', 1`,
        `WHERE NOT EXISTS (`,
        `  SELECT 1 FROM questions WHERE game_key = '${gameSql}' AND level = '${q.level}' AND question_text = '${textSql}'`,
        `);`,
        ''
      );
    }
  }

  return blocks.join('\n');
}

export function importQuestionsFromTxtContent(
  db: Database.Database,
  txtContent: string
): TxtImportResult {
  const parsed = parseQuestionsTxt(txtContent);
  const gamesRepo = new GamesRepository(db);
  const questionsRepo = new QuestionsRepository(db);

  for (const q of parsed.questions) {
    if (!gamesRepo.findByKey(q.gameKey)) {
      gamesRepo.upsertGame(q.gameKey, q.gameKey, '', true);
    }
  }

  const { inserted, skipped } = questionsRepo.insertManyIfNotExists(
    parsed.questions.map((q) => ({
      gameKey: q.gameKey,
      level: q.level,
      questionText: q.questionText,
      enabled: true,
    }))
  );

  return {
    totalParsed: parsed.questions.length,
    inserted,
    skipped,
    errors: parsed.errors,
  };
}
