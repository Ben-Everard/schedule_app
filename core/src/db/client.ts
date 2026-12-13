import { mkdirSync } from "node:fs";
import { dirname } from "node:path";
import Database from "better-sqlite3";
import { drizzle, type BetterSQLite3Database } from "drizzle-orm/better-sqlite3";
import * as schema from "./schema.js";

export type DB = BetterSQLite3Database<typeof schema>;

export interface OpenedDb {
  db: DB;
  sqlite: Database.Database;
  close: () => void;
}

/**
 * Open the hub's SQLite database. Use ":memory:" for tests.
 *
 * WAL mode gives better concurrency and crash safety; foreign keys are enforced
 * (SQLite leaves them off by default).
 */
export function openDb(path: string): OpenedDb {
  if (path !== ":memory:") {
    mkdirSync(dirname(path), { recursive: true });
  }
  const sqlite = new Database(path);
  sqlite.pragma("journal_mode = WAL");
  sqlite.pragma("foreign_keys = ON");
  const db = drizzle(sqlite, { schema });
  return { db, sqlite, close: () => sqlite.close() };
}
