import dotenv from 'dotenv';
import fs from 'fs';
import path from 'path';
import { createDatabase } from '../src/database/db';

dotenv.config();

const dbPath = path.resolve(process.env.DB_PATH?.trim() || './data/bot.sqlite');
const seedPath = path.resolve(process.cwd(), 'seed.sql');

if (!fs.existsSync(seedPath)) {
  console.error(`seed.sql not found at ${seedPath}`);
  process.exit(1);
}

const db = createDatabase(dbPath);
try {
  const sql = fs.readFileSync(seedPath, 'utf8');
  db.exec(sql);
  const count = db.prepare('SELECT COUNT(*) as total FROM questions').get() as { total: number };
  console.log(`Seed applied successfully. Total questions in DB: ${count.total}`);
} finally {
  db.close();
}
