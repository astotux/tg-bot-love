import Database from 'better-sqlite3';
import fs from 'fs';
import path from 'path';
import { logger } from '../../utils/logger.js';

interface MigrationFile {
  name: string;
  sql: string;
}

function loadMigrationFiles(): MigrationFile[] {
  const candidates = [
    path.resolve(__dirname),
    path.resolve(process.cwd(), 'src', 'database', 'migrations'),
  ];

  const migrationsDir = candidates.find(
    (dir) => fs.existsSync(dir) && fs.readdirSync(dir).some((f) => f.endsWith('.sql'))
  );

  if (!migrationsDir) {
    throw new Error('Could not locate SQL migrations directory');
  }

  const files = fs
    .readdirSync(migrationsDir)
    .filter((f) => f.endsWith('.sql'))
    .sort();

  return files.map((name) => ({
    name,
    sql: fs.readFileSync(path.join(migrationsDir, name), 'utf8'),
  }));
}

export function runMigrations(db: Database.Database): void {
  db.exec(`
    CREATE TABLE IF NOT EXISTS schema_migrations (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL UNIQUE,
      applied_at TEXT NOT NULL DEFAULT (datetime('now'))
    );
  `);

  const appliedRows = db
    .prepare('SELECT name FROM schema_migrations')
    .all() as Array<{ name: string }>;
  const applied = new Set(appliedRows.map((r) => r.name));

  const migrations = loadMigrationFiles();
  const insertMigration = db.prepare('INSERT INTO schema_migrations (name) VALUES (?)');

  for (const migration of migrations) {
    if (applied.has(migration.name)) {
      continue;
    }

    const applyTx = db.transaction(() => {
      db.exec(migration.sql);
      insertMigration.run(migration.name);
    });

    applyTx();
    logger.info('Applied database migration', { migration: migration.name });
  }
}
