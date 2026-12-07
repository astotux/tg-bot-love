import dotenv from 'dotenv';
import fs from 'fs';
import path from 'path';
import { createDatabase } from '../src/database/db';
import {
  generateSeedSql,
  importQuestionsFromTxtContent,
  parseQuestionsTxt,
} from '../src/utils/txtImporter';

dotenv.config();

const args = process.argv.slice(2);
const noSeed = args.includes('--no-seed');
const fileArg = args.find((a) => !a.startsWith('--')) ?? 'questions.txt';

const txtPath = path.resolve(fileArg);
if (!fs.existsSync(txtPath)) {
  console.error(`Questions file not found: ${txtPath}`);
  process.exit(1);
}

const content = fs.readFileSync(txtPath, 'utf8');
const parsed = parseQuestionsTxt(content);

if (parsed.errors.length > 0) {
  console.warn('Format warnings:\n' + parsed.errors.join('\n'));
}

if (!noSeed) {
  const seedPath = path.resolve(process.cwd(), 'seed.sql');
  const seedSql = generateSeedSql(parsed.questions);
  fs.writeFileSync(seedPath, seedSql, 'utf8');
  console.log(`Updated seed.sql (${parsed.questions.length} questions).`);
}

const dbPath = path.resolve(process.env.DB_PATH?.trim() || './data/bot.sqlite');
const db = createDatabase(dbPath);

try {
  const result = importQuestionsFromTxtContent(db, content);
  console.log(
    `SQLite sync complete: parsed=${result.totalParsed}, inserted=${result.inserted}, skipped=${result.skipped}`
  );
} finally {
  db.close();
}
