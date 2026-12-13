import {
  Event,
  Nudge,
  Person,
  Place,
} from "@local-house/schema";
import type { EventRow, NudgeRow, PersonRow, PlaceRow } from "./schema.js";
import { events, nudges, people, places } from "./schema.js";

/**
 * Convert between SQLite rows and validated zod domain objects.
 *
 * The DB uses `null` for absent columns; the zod types use optional/undefined.
 * On read we normalize null -> undefined and run the zod schema (validates and
 * applies the branded id types). On write we normalize undefined -> null.
 */

const u = <T>(v: T | null): T | undefined => (v == null ? undefined : v);

// ---- Person ---------------------------------------------------------------
export function rowToPerson(r: PersonRow): Person {
  return Person.parse({
    id: r.id,
    displayName: r.displayName,
    relationToMom: u(r.relationToMom),
    photo: u(r.photo),
    role: r.role,
  });
}

export function personToRow(p: Person): typeof people.$inferInsert {
  return {
    id: p.id,
    displayName: p.displayName,
    relationToMom: p.relationToMom ?? null,
    photo: p.photo ?? null,
    role: p.role,
  };
}

// ---- Place ----------------------------------------------------------------
export function rowToPlace(r: PlaceRow): Place {
  return Place.parse({
    id: r.id,
    name: r.name,
    locationDescription: u(r.locationDescription),
    photo: u(r.photo),
    photoUpdatedAt: u(r.photoUpdatedAt),
  });
}

export function placeToRow(p: Place): typeof places.$inferInsert {
  return {
    id: p.id,
    name: p.name,
    locationDescription: p.locationDescription ?? null,
    photo: p.photo ?? null,
    photoUpdatedAt: p.photoUpdatedAt ?? null,
  };
}

// ---- Event ----------------------------------------------------------------
export function rowToEvent(r: EventRow): Event {
  return Event.parse({
    id: r.id,
    source: r.source,
    externalId: u(r.externalId),
    status: r.status,
    cancelDisplay: u(r.cancelDisplay),
    audience: r.audience,
    title: r.title,
    start: r.start,
    end: u(r.end),
    getReadyAt: u(r.getReadyAt),
    leaveAt: u(r.leaveAt),
    expectedReturnAt: u(r.expectedReturnAt),
    driverId: u(r.driverId),
    attendeeIds: r.attendeeIds,
    placeId: u(r.placeId),
    reason: u(r.reason),
    bring: u(r.bring),
    reassurance: u(r.reassurance),
    photo: u(r.photo),
    showToMom: r.showToMom,
    confirmedBy: u(r.confirmedBy),
    confirmedAt: u(r.confirmedAt),
    updatedAt: r.updatedAt,
  });
}

export function eventToRow(e: Event): typeof events.$inferInsert {
  return {
    id: e.id,
    source: e.source,
    externalId: e.externalId ?? null,
    status: e.status,
    cancelDisplay: e.cancelDisplay ?? null,
    audience: e.audience,
    title: e.title,
    start: e.start,
    end: e.end ?? null,
    getReadyAt: e.getReadyAt ?? null,
    leaveAt: e.leaveAt ?? null,
    expectedReturnAt: e.expectedReturnAt ?? null,
    driverId: e.driverId ?? null,
    attendeeIds: e.attendeeIds,
    placeId: e.placeId ?? null,
    reason: e.reason ?? null,
    bring: e.bring ?? null,
    reassurance: e.reassurance ?? null,
    photo: e.photo ?? null,
    showToMom: e.showToMom,
    confirmedBy: e.confirmedBy ?? null,
    confirmedAt: e.confirmedAt ?? null,
    updatedAt: e.updatedAt,
  };
}

// ---- Nudge ----------------------------------------------------------------
export function rowToNudge(r: NudgeRow): Nudge {
  return Nudge.parse({
    id: r.id,
    targetPersonId: r.targetPersonId,
    at: r.at,
    text: r.text,
    relatedEventId: u(r.relatedEventId),
    status: r.status,
  });
}

export function nudgeToRow(n: Nudge): typeof nudges.$inferInsert {
  return {
    id: n.id,
    targetPersonId: n.targetPersonId,
    at: n.at,
    text: n.text,
    relatedEventId: n.relatedEventId ?? null,
    status: n.status,
  };
}
