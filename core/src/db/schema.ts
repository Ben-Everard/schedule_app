import { integer, sqliteTable, text } from "drizzle-orm/sqlite-core";
import type {
  AssetRef,
  Audience,
  CancelDisplay,
  EventId,
  EventSource,
  EventStatus,
  NudgeId,
  NudgeStatus,
  PersonId,
  PlaceId,
  Role,
  ShowToMom,
} from "@local-house/schema";

/**
 * Drizzle table definitions for the hub's SQLite store.
 *
 * These mirror the zod schemas, which remain the source of truth. The mapping
 * layer (`mappers.ts`) converts between rows and validated zod objects, so these
 * `$type<>()` casts describe shape only — zod does the runtime validation.
 *
 * Conventions:
 * - Times are ISO-8601 UTC strings (text), 1:1 with the zod `IsoDateTime` type.
 * - Structured fields are JSON columns (mode: "json").
 * - DB columns are snake_case; TS keys stay camelCase.
 */

export const people = sqliteTable("people", {
  id: text("id").$type<PersonId>().primaryKey(),
  displayName: text("display_name").notNull(),
  relationToMom: text("relation_to_mom"),
  photo: text("photo", { mode: "json" }).$type<AssetRef>(),
  role: text("role").$type<Role>().notNull(),
});

export const places = sqliteTable("places", {
  id: text("id").$type<PlaceId>().primaryKey(),
  name: text("name").notNull(),
  locationDescription: text("location_description"),
  photo: text("photo", { mode: "json" }).$type<AssetRef>(),
  photoUpdatedAt: text("photo_updated_at"),
});

export const events = sqliteTable("events", {
  id: text("id").$type<EventId>().primaryKey(),
  source: text("source").$type<EventSource>().notNull(),
  externalId: text("external_id"),
  status: text("status").$type<EventStatus>().notNull(),
  cancelDisplay: text("cancel_display").$type<CancelDisplay>(),
  audience: text("audience").$type<Audience>().notNull(),

  title: text("title").notNull(),
  start: text("start").notNull(),
  end: text("end"),
  getReadyAt: text("get_ready_at"),
  leaveAt: text("leave_at"),
  expectedReturnAt: text("expected_return_at"),

  driverId: text("driver_id").$type<PersonId>().references(() => people.id),
  attendeeIds: text("attendee_ids", { mode: "json" })
    .$type<PersonId[]>()
    .notNull()
    .default([]),
  placeId: text("place_id").$type<PlaceId>().references(() => places.id),

  reason: text("reason"),
  bring: text("bring", { mode: "json" }).$type<string[]>(),
  reassurance: text("reassurance"),
  photo: text("photo", { mode: "json" }).$type<AssetRef>(),

  showToMom: text("show_to_mom", { mode: "json" })
    .$type<ShowToMom>()
    .notNull()
    .default({}),

  confirmedBy: text("confirmed_by").$type<PersonId>().references(() => people.id),
  confirmedAt: text("confirmed_at"),
  updatedAt: text("updated_at").notNull(),
});

export const nudges = sqliteTable("nudges", {
  id: text("id").$type<NudgeId>().primaryKey(),
  targetPersonId: text("target_person_id")
    .$type<PersonId>()
    .notNull()
    .references(() => people.id),
  at: text("at").notNull(),
  text: text("text").notNull(),
  relatedEventId: text("related_event_id").$type<EventId>().references(() => events.id),
  status: text("status").$type<NudgeStatus>().notNull(),
});

/** Singleton row (id = 1) holding the monotonic DayView version counter. */
export const hubState = sqliteTable("hub_state", {
  id: integer("id").primaryKey(),
  version: integer("version").notNull().default(0),
});

export type PersonRow = typeof people.$inferSelect;
export type PlaceRow = typeof places.$inferSelect;
export type EventRow = typeof events.$inferSelect;
export type NudgeRow = typeof nudges.$inferSelect;
export type HubStateRow = typeof hubState.$inferSelect;
