import { eq } from "drizzle-orm";
import type {
  Event,
  EventId,
  Nudge,
  NudgeId,
  Person,
  PersonId,
  Place,
  PlaceId,
} from "@local-house/schema";
import type { DB } from "./client.js";
import { events, nudges, people, places } from "./schema.js";
import {
  eventToRow,
  nudgeToRow,
  personToRow,
  placeToRow,
  rowToEvent,
  rowToNudge,
  rowToPerson,
  rowToPlace,
} from "./mappers.js";

/**
 * Thin data-access layer. Each method validates through zod at the boundary
 * (via the mappers), so callers always get domain objects, never raw rows.
 * `upsert` is insert-or-replace keyed on the primary id.
 */
export function makeRepository(db: DB) {
  return {
    people: {
      list(): Person[] {
        return db.select().from(people).all().map(rowToPerson);
      },
      get(id: PersonId): Person | undefined {
        const r = db.select().from(people).where(eq(people.id, id)).get();
        return r ? rowToPerson(r) : undefined;
      },
      upsert(p: Person): Person {
        const row = personToRow(p);
        db.insert(people).values(row).onConflictDoUpdate({ target: people.id, set: row }).run();
        return p;
      },
      remove(id: PersonId): void {
        db.delete(people).where(eq(people.id, id)).run();
      },
    },

    places: {
      list(): Place[] {
        return db.select().from(places).all().map(rowToPlace);
      },
      get(id: PlaceId): Place | undefined {
        const r = db.select().from(places).where(eq(places.id, id)).get();
        return r ? rowToPlace(r) : undefined;
      },
      upsert(p: Place): Place {
        const row = placeToRow(p);
        db.insert(places).values(row).onConflictDoUpdate({ target: places.id, set: row }).run();
        return p;
      },
      remove(id: PlaceId): void {
        db.delete(places).where(eq(places.id, id)).run();
      },
    },

    events: {
      list(): Event[] {
        return db.select().from(events).all().map(rowToEvent);
      },
      get(id: EventId): Event | undefined {
        const r = db.select().from(events).where(eq(events.id, id)).get();
        return r ? rowToEvent(r) : undefined;
      },
      upsert(e: Event): Event {
        const row = eventToRow(e);
        db.insert(events).values(row).onConflictDoUpdate({ target: events.id, set: row }).run();
        return e;
      },
      remove(id: EventId): void {
        db.delete(events).where(eq(events.id, id)).run();
      },
    },

    nudges: {
      list(): Nudge[] {
        return db.select().from(nudges).all().map(rowToNudge);
      },
      get(id: NudgeId): Nudge | undefined {
        const r = db.select().from(nudges).where(eq(nudges.id, id)).get();
        return r ? rowToNudge(r) : undefined;
      },
      upsert(n: Nudge): Nudge {
        const row = nudgeToRow(n);
        db.insert(nudges).values(row).onConflictDoUpdate({ target: nudges.id, set: row }).run();
        return n;
      },
      remove(id: NudgeId): void {
        db.delete(nudges).where(eq(nudges.id, id)).run();
      },
    },
  };
}

export type Repository = ReturnType<typeof makeRepository>;
