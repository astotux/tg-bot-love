import dotenv from 'dotenv';
import fs from 'fs';
import path from 'path';
import { createDatabase } from '../src/database/db';
import { importQuestionsFromCsvContent } from '../src/utils/csvImporter';

dotenv.config();

const fileArg = process.argv[2];
if (!fileArg) {
  console.error('Usage: npm run import:csv -- <path-to-csv>');
  process.exit(1);
}

const csvPath = path.resolve(fileArg);
if (!fs.existsSync(csvPath)) {
  console.error(`CSV file not found: ${csvPath}`);
  process.exit(1);
}

const dbPath = path.resolve(process.env.DB_PATH?.trim() || './data/bot.sqlite');
const db = createDatabase(dbPath);

try {
  const content = fs.readFileSync(csvPath, 'utf8');
  const result = importQuestionsFromCsvContent(db, content);
  console.log(
    `CSV import complete: rows=${result.totalRows}, inserted=${result.inserted}, skipped=${result.skipped}, errors=${result.errors.length}`
  );
  if (result.errors.length > 0) {
    console.warn('Warnings:\n' + result.errors.join('\n'));
  }
} finally {
  db.close();
}
