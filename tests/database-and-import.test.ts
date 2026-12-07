import Database from 'better-sqlite3';
import fs from 'fs';
import os from 'os';
import path from 'path';
import { afterEach, beforeEach, describe, expect, it } from 'vitest';
import { createDatabase } from '../src/database/db';
import { createRepositories } from '../src/database/repositories';
import { importQuestionsFromCsvContent } from '../src/utils/csvImporter';
import {
  generateSeedSql,
  importQuestionsFromTxtContent,
  parseQuestionsTxt,
} from '../src/utils/txtImporter';

describe('SQLite schema, seed.sql, and CSV importer', () => {
  let tmpDir: string;
  let db: Database.Database;

  beforeEach(() => {
    tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), 'couple-db-test-'));
    db = createDatabase(path.join(tmpDir, 'db.sqlite'));
  });

  afterEach(() => {
    db.close();
    fs.rmSync(tmpDir, { recursive: true, force: true });
  });

  it('enables WAL mode and foreign_keys', () => {
    const journalMode = db.pragma('journal_mode', { simple: true });
    const foreignKeys = db.pragma('foreign_keys', { simple: true });
    expect(String(journalMode).toLowerCase()).toBe('wal');
    expect(foreignKeys).toBe(1);
  });

  it('loads seed.sql idempotently', () => {
    const seedSql = fs.readFileSync(path.resolve(process.cwd(), 'seed.sql'), 'utf8');
    db.exec(seedSql);
    db.exec(seedSql); // second run should not duplicate

    const repos = createRepositories(db);
    const counts = repos.questions.countByLevel('intimate_night');
    expect(counts.EASY).toBeGreaterThanOrEqual(25);
    expect(counts.MEDIUM).toBeGreaterThanOrEqual(25);
    expect(counts.HOT).toBeGreaterThanOrEqual(25);
  });

  it('imports questions from CSV and skips duplicates', () => {
    const csv = [
      'game_key,level,question_text,enabled',
      'intimate_night,EASY,"Вопрос из CSV, с запятой",1',
      'intimate_night,HOT,"Горячий вопрос из CSV",1',
      'intimate_night,INVALID,"Плохая строка",1',
    ].join('\n');

    const first = importQuestionsFromCsvContent(db, csv);
    expect(first.inserted).toBe(2);
    expect(first.skipped).toBe(0);
    expect(first.errors.length).toBe(1);

    const second = importQuestionsFromCsvContent(db, csv);
    expect(second.inserted).toBe(0);
    expect(second.skipped).toBe(2);
  });

  it('prevents overwriting existing answer without explicit confirmation flag', () => {
    const repos = createRepositories(db);
    repos.users.upsertUser(1001, 'Partner 1');
    repos.users.upsertUser(2002, 'Partner 2');
    repos.games.upsertGame('intimate_night', 'Наша интимная ночь', 'desc', true);
    const qId = repos.questions.insertQuestion('intimate_night', 'EASY', 'Test Q', true);
    const { session } = repos.sessions.createOrGetOngoing('intimate_night', 1001, 2002, 'active');

    const firstSave = repos.answers.saveAnswer(session.id, qId, 1001, 'Первый ответ', false);
    expect(firstSave.saved).toBe(true);
    expect(firstSave.alreadyExists).toBe(false);

    const duplicateAttempt = repos.answers.saveAnswer(session.id, qId, 1001, 'Случайная перезапись', false);
    expect(duplicateAttempt.saved).toBe(false);
    expect(duplicateAttempt.alreadyExists).toBe(true);
    expect(duplicateAttempt.answer.answer_text).toBe('Первый ответ');

    const confirmedOverwrite = repos.answers.saveAnswer(session.id, qId, 1001, 'Подтверждённый ответ', true);
    expect(confirmedOverwrite.saved).toBe(true);
    expect(confirmedOverwrite.answer.answer_text).toBe('Подтверждённый ответ');
  });

  it('parses questions.txt, generates valid seed SQL, and imports idempotently', () => {
    const txt = [
      '# comment',
      '[EASY]',
      'Нежный вопрос с \'апострофом\'',
      '',
      '[MEDIUM]',
      'Чувственный вопрос',
      '',
      '[HOT]',
      'Смелый вопрос',
    ].join('\n');

    const parsed = parseQuestionsTxt(txt);
    expect(parsed.errors.length).toBe(0);
    expect(parsed.questions.length).toBe(3);

    const generatedSql = generateSeedSql(parsed.questions);
    db.exec(generatedSql);

    const repos = createRepositories(db);
    const counts = repos.questions.countByLevel('intimate_night');
    expect(counts.EASY).toBe(1);
    expect(counts.MEDIUM).toBe(1);
    expect(counts.HOT).toBe(1);

    // Re-importing the same txt must skip duplicates
    const res = importQuestionsFromTxtContent(db, txt);
    expect(res.inserted).toBe(0);
    expect(res.skipped).toBe(3);
  });
});
