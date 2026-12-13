import { z } from "./zod.js";

/**
 * Shared primitives and enums used across the data model.
 *
 * Times are stored as UTC ISO-8601 strings. The house timezone is a config
 * value (IANA name) applied only at render time.
 */

export const IsoDateTime = z
  .string()
  .datetime({ offset: true })
  .openapi("IsoDateTime", {
    description: "An instant in time, stored UTC, ISO-8601 with offset.",
    example: "2026-10-06T14:00:00.000Z",
  });

export const IsoDate = z
  .string()
  .regex(/^\d{4}-\d{2}-\d{2}$/)
  .openapi("IsoDate", {
    description: "A calendar date (local to the house timezone), YYYY-MM-DD.",
    example: "2026-10-06",
  });

// Identifiers. Branded so ids of different entities are never interchangeable
// in TypeScript. The brand is compile-time only: on the wire (and in the
// generated OpenAPI/Dart client) each is still a plain string.
export const PersonId = z.string().min(1).brand<"PersonId">().openapi("PersonId");
export const PlaceId = z.string().min(1).brand<"PlaceId">().openapi("PlaceId");
export const EventId = z.string().min(1).brand<"EventId">().openapi("EventId");
export const NudgeId = z.string().min(1).brand<"NudgeId">().openapi("NudgeId");

// References are stored as ids.
export const PersonRef = PersonId.openapi("PersonRef", {
  description: "Reference to a Person by id.",
});
export const PlaceRef = PlaceId.openapi("PlaceRef", {
  description: "Reference to a Place by id.",
});

export const AssetRef = z
  .object({
    id: z.string().min(1),
    url: z.string().optional(),
    alt: z.string().optional(),
  })
  .openapi("AssetRef", {
    description: "Reference to a stored asset (e.g. a photo).",
  });

export const Role = z
  .enum(["mom", "dad", "family", "admin"])
  .openapi("Role");

export const EventSource = z
  .enum(["manual", "google_calendar"])
  .openapi("EventSource");

export const EventStatus = z
  .enum(["pending_confirmation", "confirmed", "cancelled", "moved"])
  .openapi("EventStatus");

export const CancelDisplay = z
  .enum(["hide", "show_as_moved"])
  .openapi("CancelDisplay", {
    description: "How a cancelled/moved event is shown to Mom, chosen by Dad.",
  });

export const Audience = z
  .enum(["mom", "household", "dad_only"])
  .openapi("Audience");

export const NudgeStatus = z
  .enum(["scheduled", "sent", "done", "snoozed", "dismissed"])
  .openapi("NudgeStatus");

export const PartOfDay = z
  .enum(["morning", "afternoon", "evening", "night"])
  .openapi("PartOfDay");

/** The per-field visibility keys Dad can toggle for Mom. */
export const FieldName = z
  .enum([
    "title",
    "start",
    "end",
    "getReadyAt",
    "leaveAt",
    "expectedReturnAt",
    "driverId",
    "attendeeIds",
    "placeId",
    "reason",
    "bring",
    "reassurance",
    "photo",
  ])
  .openapi("FieldName");

/** The rendered state of an event within a DayView. */
export const EventState = z
  .enum(["done", "now", "upcoming", "moved"])
  .openapi("EventState");

export type IsoDateTime = z.infer<typeof IsoDateTime>;
export type IsoDate = z.infer<typeof IsoDate>;

// Branded id types — carry the compile-time brand into the rest of the codebase.
export type PersonId = z.infer<typeof PersonId>;
export type PlaceId = z.infer<typeof PlaceId>;
export type EventId = z.infer<typeof EventId>;
export type NudgeId = z.infer<typeof NudgeId>;

export type AssetRef = z.infer<typeof AssetRef>;
export type Role = z.infer<typeof Role>;
export type EventSource = z.infer<typeof EventSource>;
export type EventStatus = z.infer<typeof EventStatus>;
export type CancelDisplay = z.infer<typeof CancelDisplay>;
export type Audience = z.infer<typeof Audience>;
export type NudgeStatus = z.infer<typeof NudgeStatus>;
export type PartOfDay = z.infer<typeof PartOfDay>;
export type FieldName = z.infer<typeof FieldName>;
export type EventState = z.infer<typeof EventState>;
