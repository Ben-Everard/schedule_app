import { z } from "./zod.js";
import {
  AssetRef,
  EventId,
  EventState,
  IsoDate,
  IsoDateTime,
  PartOfDay,
} from "./common.js";

/** A one-line summary of an event, rendered from a template. */
export const EventSummary = z
  .object({
    id: EventId,
    sentence: z.string(), // e.g. "Doctor visit with Dr. Patel at 10:00 AM."
    state: EventState,
  })
  .openapi("EventSummary");

/**
 * Pre-rendered, Mom-visible detail for one event. Every field here has already
 * passed audience + per-field visibility filtering on the server. Empty fields
 * are omitted entirely ("empty means hidden").
 */
export const EventDetail = z
  .object({
    id: EventId,
    title: z.string(),
    when: z.string().optional(), // "10:00 AM" or "10:00 AM – 11:00 AM"
    place: z.string().optional(), // place name
    placeDescription: z.string().optional(),
    people: z.array(z.string()).optional(), // display names
    driver: z.string().optional(),
    getReady: z.string().optional(), // "Start getting ready at 9:15 AM"
    leave: z.string().optional(),
    expectedReturn: z.string().optional(),
    bring: z.array(z.string()).optional(),
    reason: z.string().optional(),
    reassurance: z.string().optional(),
    photo: AssetRef.optional(),
  })
  .openapi("EventDetail");

export const DaySection = z
  .object({
    partOfDay: PartOfDay,
    items: z.array(EventSummary),
  })
  .openapi("DaySection");

/** What Mom's clients render. Built server-side; one per day with a version. */
export const DayView = z
  .object({
    date: IsoDate,
    version: z.number().int().nonnegative(),
    generatedAt: IsoDateTime,

    dayName: z.string(), // "Tuesday"
    dateLabel: z.string(), // "October 6, 2026"
    partOfDay: PartOfDay,

    now: EventSummary.optional(),
    next: EventSummary.optional(),

    sections: z.array(DaySection),
    details: z.record(EventId, EventDetail),
  })
  .openapi("DayView");

export type EventSummary = z.infer<typeof EventSummary>;
export type EventDetail = z.infer<typeof EventDetail>;
export type DaySection = z.infer<typeof DaySection>;
export type DayView = z.infer<typeof DayView>;
