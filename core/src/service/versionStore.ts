import { eq, sql } from "drizzle-orm";
import type { DB } from "../db/client.js";
import { hubState } from "../db/schema.js";

const ROW_ID = 1;

export interface VersionStore {
  /** The current monotonic version (0 before the first bump). */
  current(): number;
  /** Increment the version and return the new value. */
  bump(): number;
}

/**
 * Persists the hub's single monotonic version counter in the `hub_state`
 * singleton row. Bumped on every content mutation; stamped onto each DayView.
 */
export function makeVersionStore(db: DB): VersionStore {
  // Ensure the singleton row exists.
  db.insert(hubState).values({ id: ROW_ID, version: 0 }).onConflictDoNothing().run();

  return {
    current(): number {
      const row = db.select().from(hubState).where(eq(hubState.id, ROW_ID)).get();
      return row?.version ?? 0;
    },
    bump(): number {
      const rows = db
        .update(hubState)
        .set({ version: sql`${hubState.version} + 1` })
        .where(eq(hubState.id, ROW_ID))
        .returning({ version: hubState.version })
        .all();
      return rows[0]?.version ?? 0;
    },
  };
}
