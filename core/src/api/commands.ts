import { randomUUID } from "node:crypto";
import {
  CancelDisplay,
  Event,
  Nudge,
  Person,
  Place,
  z,
} from "@local-house/schema";
import type { EventId, NudgeId, PersonId, PlaceId } from "@local-house/schema";
import type { Repository } from "../db/repository.js";
import type { DayService } from "../service/dayService.js";

/**
 * Create/update input schemas, derived from the domain schemas so there is still
 * only one source of truth. Server-managed fields (id, updatedAt) are dropped;
 * create-time defaults (source, status) are made optional.
 */
export const PersonCreate = Person.omit({ id: true });
export const PersonUpdate = PersonCreate.partial();
export const PlaceCreate = Place.omit({ id: true });
export const PlaceUpdate = PlaceCreate.partial();
export const NudgeCreate = Nudge.omit({ id: true });
export const NudgeUpdate = NudgeCreate.partial();
export const EventCreate = Event.omit({ id: true, updatedAt: true }).partial({
  source: true,
  status: true,
});
export const EventUpdate = Event.omit({ id: true, updatedAt: true }).partial();
export const CancelInput = z.object({ cancelDisplay: CancelDisplay });
export const MoveInput = z.object({ start: Event.shape.start, end: Event.shape.end });

export interface CommandsDeps {
  service: DayService;
  repo: Repository;
  clock?: () => Date;
  genId?: () => string;
}

export function makeCommands(deps: CommandsDeps) {
  const { service, repo } = deps;
  const clock = deps.clock ?? (() => new Date());
  const genId = deps.genId ?? (() => randomUUID());
  const nowIso = () => clock().toISOString();

  return {
    people: {
      create(input: z.infer<typeof PersonCreate>): Person {
        const person = Person.parse({ ...input, id: genId() });
        return service.applyChange((r) => r.people.upsert(person)).result;
      },
      update(id: PersonId, patch: z.infer<typeof PersonUpdate>): Person | undefined {
        const existing = repo.people.get(id);
        if (!existing) return undefined;
        const merged = Person.parse({ ...existing, ...patch, id });
        return service.applyChange((r) => r.people.upsert(merged)).result;
      },
      remove(id: PersonId): boolean {
        if (!repo.people.get(id)) return false;
        service.applyChange((r) => r.people.remove(id));
        return true;
      },
    },

    places: {
      create(input: z.infer<typeof PlaceCreate>): Place {
        const place = Place.parse({ ...input, id: genId() });
        return service.applyChange((r) => r.places.upsert(place)).result;
      },
      update(id: PlaceId, patch: z.infer<typeof PlaceUpdate>): Place | undefined {
        const existing = repo.places.get(id);
        if (!existing) return undefined;
        const merged = Place.parse({ ...existing, ...patch, id });
        return service.applyChange((r) => r.places.upsert(merged)).result;
      },
      remove(id: PlaceId): boolean {
        if (!repo.places.get(id)) return false;
        service.applyChange((r) => r.places.remove(id));
        return true;
      },
    },

    events: {
      create(input: z.infer<typeof EventCreate>): Event {
        const event = Event.parse({
          ...input,
          id: genId(),
          source: input.source ?? "manual",
          status: input.status ?? "pending_confirmation",
          updatedAt: nowIso(),
        });
        return service.applyChange((r) => r.events.upsert(event)).result;
      },
      update(id: EventId, patch: z.infer<typeof EventUpdate>): Event | undefined {
        const existing = repo.events.get(id);
        if (!existing) return undefined;
        const merged = Event.parse({ ...existing, ...patch, id, updatedAt: nowIso() });
        return service.applyChange((r) => r.events.upsert(merged)).result;
      },
      remove(id: EventId): boolean {
        if (!repo.events.get(id)) return false;
        service.applyChange((r) => r.events.remove(id));
        return true;
      },
      confirm(id: EventId, confirmedBy?: PersonId): Event | undefined {
        const existing = repo.events.get(id);
        if (!existing) return undefined;
        const merged = Event.parse({
          ...existing,
          status: "confirmed",
          confirmedAt: nowIso(),
          confirmedBy: confirmedBy ?? existing.confirmedBy,
          updatedAt: nowIso(),
        });
        return service.applyChange((r) => r.events.upsert(merged)).result;
      },
      cancel(id: EventId, cancelDisplay: z.infer<typeof CancelDisplay>): Event | undefined {
        const existing = repo.events.get(id);
        if (!existing) return undefined;
        const merged = Event.parse({
          ...existing,
          status: "cancelled",
          cancelDisplay,
          updatedAt: nowIso(),
        });
        return service.applyChange((r) => r.events.upsert(merged)).result;
      },
      move(id: EventId, start: string, end?: string): Event | undefined {
        const existing = repo.events.get(id);
        if (!existing) return undefined;
        const merged = Event.parse({
          ...existing,
          start,
          end: end ?? existing.end,
          updatedAt: nowIso(),
        });
        return service.applyChange((r) => r.events.upsert(merged)).result;
      },
    },

    nudges: {
      create(input: z.infer<typeof NudgeCreate>): Nudge {
        const nudge = Nudge.parse({ ...input, id: genId() });
        return service.applyChange((r) => r.nudges.upsert(nudge)).result;
      },
      update(id: NudgeId, patch: z.infer<typeof NudgeUpdate>): Nudge | undefined {
        const existing = repo.nudges.get(id);
        if (!existing) return undefined;
        const merged = Nudge.parse({ ...existing, ...patch, id });
        return service.applyChange((r) => r.nudges.upsert(merged)).result;
      },
      remove(id: NudgeId): boolean {
        if (!repo.nudges.get(id)) return false;
        service.applyChange((r) => r.nudges.remove(id));
        return true;
      },
      setStatus(id: NudgeId, status: Nudge["status"]): Nudge | undefined {
        const existing = repo.nudges.get(id);
        if (!existing) return undefined;
        const merged = Nudge.parse({ ...existing, status });
        return service.applyChange((r) => r.nudges.upsert(merged)).result;
      },
    },

    /**
     * A client reports the DayView version it has rendered. For now this is
     * accepted and dropped; later the hub records it to flag stale clients.
     */
    clientAck(_date: string, _version: number): void {
      // no-op (reserved)
    },
  };
}

export type Commands = ReturnType<typeof makeCommands>;
