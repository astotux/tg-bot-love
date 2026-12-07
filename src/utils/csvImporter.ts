import Database from 'better-sqlite3';
import { GamesRepository } from '../database/repositories/gamesRepository.js';
import { QuestionsRepository } from '../database/repositories/questionsRepository.js';
import { QuestionLevel } from '../types/index.js';
import { isQuestionLevel } from './helpers.js';

export interface CsvImportResult {
  totalRows: number;
  inserted: number;
  skipped: number;
  errors: string[];
}

function parseCsvLine(line: string, delimiter: string): string[] {
  const fields: string[] = [];
  let current = '';
  let inQuotes = false;

  for (let i = 0; i < line.length; i++) {
    const ch = line[i];

    if (ch === '"') {
      if (inQuotes && line[i + 1] === '"') {
        current += '"';
        i++;
      } else {
        inQuotes = !inQuotes;
      }
      continue;
    }

    if (ch === delimiter && !inQuotes) {
      fields.push(current.trim());
      current = '';
      continue;
    }

    current += ch;
  }

  fields.push(current.trim());
  return fields;
}

export function importQuestionsFromCsvContent(
  db: Database.Database,
  csvContent: string
): CsvImportResult {
  const lines = csvContent
    .replace(/^\uFEFF/, '')
    .split(/\r?\n/)
    .map((l) => l.trim())
    .filter((l) => l.length > 0 && !l.startsWith('#'));

  if (lines.length === 0) {
    return { totalRows: 0, inserted: 0, skipped: 0, errors: [] };
  }

  const delimiter = lines[0].includes(';') && !lines[0].includes(',') ? ';' : ',';
  const gamesRepo = new GamesRepository(db);
  const questionsRepo = new QuestionsRepository(db);

  const items: Array<{
    gameKey: string;
    level: QuestionLevel;
    questionText: string;
    enabled: boolean;
  }> = [];
  const errors: string[] = [];
  let totalRows = 0;

  for (let idx = 0; idx < lines.length; idx++) {
    const cols = parseCsvLine(lines[idx], delimiter);
    if (
      idx === 0 &&
      cols[0]?.toLowerCase() === 'game_key' &&
      cols[1]?.toLowerCase() === 'level'
    ) {
      continue;
    }

    totalRows += 1;
    const [rawGameKey, rawLevel, rawQuestion, rawEnabled] = cols;
    const gameKey = rawGameKey?.trim();
    const level = rawLevel?.trim().toUpperCase();
    const questionText = rawQuestion?.trim();
    const enabledStr = rawEnabled?.trim();

    if (!gameKey || !questionText || !isQuestionLevel(level)) {
      errors.push(`Row ${idx + 1}: invalid format (expected game_key,level,question_text[,enabled])`);
      continue;
    }

    if (!gamesRepo.findByKey(gameKey)) {
      gamesRepo.upsertGame(gameKey, gameKey, '', true);
    }

    const enabled = enabledStr === undefined || enabledStr === '' ? true : enabledStr !== '0' && enabledStr.toLowerCase() !== 'false';
    items.push({ gameKey, level, questionText, enabled });
  }

  const { inserted, skipped } = questionsRepo.insertManyIfNotExists(items);

  return {
    totalRows,
    inserted,
    skipped,
    errors,
  };
}
