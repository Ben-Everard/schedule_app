import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { Event } from "@local-house/schema";
import { openDb, type OpenedDb } from "../src/db/client.js";
import { runMigrations } from "../src/db/migrate.js";
import { makeRepository, type Repository } from "../src/db/repository.js";
import { makeVersionStore } from "../src/service/versionStore.js";
import { makeDayService, type DayService } from "../src/service/dayService.js";
import {
  applyCalendarSync,
  planCalendarSync,
  type CalendarSource,
  type ExternalEvent,
} from "../src/calendar/sync.js";

const NOW_ISO = "2026-10-08T12:00:00.000Z";
const ctx = () => {
  let seq = 0;
  return { genId: () => `g-${++seq}`, nowIso: () => NOW_ISO };
};

function googleEvent(partial: Partial<Event> & { externalId: string; start: string }): Event {
  return Event.parse({
    id: partial.id ?? `local-${partial.externalId}`,
    source: "google_calendar",
    status: "pending_confirmation",
    audience: "household",
    title: "Imported",
    updatedAt: NOW_ISO,
    ...partial,
  });
}

const ext = (o: Partial<ExternalEvent> & { externalId: string; start: string }): ExternalEvent => ({
  title: "Lunch",
  ...o,
});

describe("planCalendarSync (pure)", () => {
  it("creates a pending event for a new external event", () => {
    const actions = planCalendarSync(
      [ext({ externalId: "x1", title: "Lunch", start: "2026-10-08T17:00:00.000Z" })],
      [],
      ctx(),
    );
    expect(actions).toHaveLength(1);
    expect(actions[0]).toMatchObject({
      kind: "create",
      event: {
        source: "google_calendar",
        externalId: "x1",
        status: "pending_confirmation",
        audience: "household",
        title: "Lunch",
      },
    });
  });

  it("does nothing when an external event is unchanged", () => {
    const existing = googleEvent({ externalId: "x1", title: "Lunch", start: "2026-10-08T17:00:00.000Z" });
    const actions = planCalendarSync(
      [ext({ externalId: "x1", title: "Lunch", start: "2026-10-08T17:00:00.000Z" })],
      [existing],
      ctx(),
    );
    expect(actions).toEqual([]);
  });

  it("updates the time when it changes", () => {
    const existing = googleEvent({ externalId: "x1", start: "2026-10-08T17:00:00.000Z" });
    const actions = planCalendarSync(
      [ext({ externalId: "x1", title: "Imported", start: "2026-10-08T18:30:00.000Z" })],
      [existing],
      ctx(),
    );
    expect(actions).toHaveLength(1);
    expect(actions[0]).toMatchObject({
      kind: "update",
      event: { start: "2026-10-08T18:30:00.000Z" },
    });
  });

  it("updates the title while pending but preserves Dad's title once confirmed", () => {
    const pending = googleEvent({ externalId: "x1", title: "Lunch", start: "2026-10-08T17:00:00.000Z" });
    const confirmed = googleEvent({
      externalId: "x2",
      title: "Lunch with the Hendersons", // Dad's wording
      start: "2026-10-08T17:00:00.000Z",
      status: "confirmed",
    });
    const actions = planCalendarSync(
      [
        ext({ externalId: "x1", title: "Lunch (updated)", start: "2026-10-08T17:00:00.000Z" }),
        ext({ externalId: "x2", title: "Lunch", start: "2026-10-08T17:00:00.000Z" }),
      ],
      [pending, confirmed],
      ctx(),
    );
    // only the pending one changes (title); the confirmed one is untouched
    expect(actions).toHaveLength(1);
    expect(actions[0]).toMatchObject({
      kind: "update",
      event: { externalId: "x1", title: "Lunch (updated)" },
    });
  });

  it("deletes a vanished pending event and cancels a vanished confirmed one", () => {
    const pending = googleEvent({ externalId: "gone-pending", start: "2026-10-08T17:00:00.000Z" });
    const confirmed = googleEvent({
      externalId: "gone-confirmed",
      start: "2026-10-08T17:00:00.000Z",
      status: "confirmed",
    });
    const actions = planCalendarSync([], [pending, confirmed], ctx());
    expect(actions).toContainEqual({ kind: "delete", id: pending.id });
    expect(actions).toContainEqual(
      expect.objectContaining({
        kind: "cancel",
        event: expect.objectContaining({
          status: "cancelled",
          cancelDisplay: "hide",
        }),
      }),
    );
  });

  it("ignores manual (non-google) events", () => {
    const manual = Event.parse({
      id: "m1",
      source: "manual",
      status: "confirmed",
      audience: "mom",
      title: "Breakfast",
      start: "2026-10-08T13:00:00.000Z",
      updatedAt: NOW_ISO,
    });
    const actions = planCalendarSync([], [manual], ctx());
    expect(actions).toEqual([]);
  });
});

class FakeSource implements CalendarSource {
  constructor(public events: ExternalEvent[]) {}
  async fetchEvents(): Promise<ExternalEvent[]> {
    return this.events;
  }
}

describe("applyCalendarSync (integration)", () => {
  let opened: OpenedDb;
  let repo: Repository;
  let service: DayService;

  beforeEach(() => {
    opened = openDb(":memory:");
    runMigrations(opened.db);
    repo = makeRepository(opened.db);
    service = makeDayService({
      repo,
      version: makeVersionStore(opened.db),
      clock: () => new Date("2026-10-08T12:00:00.000Z"),
      transaction: (fn) => opened.db.transaction(fn),
      config: { timeZone: "America/New_York" },
    });
  });

  afterEach(() => opened.close());

  it("imports as pending (hidden from Mom) and bumps the version once", async () => {
    const source = new FakeSource([
      ext({ externalId: "x1", title: "Doctor", start: "2026-10-08T17:00:00.000Z" }),
      ext({ externalId: "x2", title: "Walk", start: "2026-10-08T20:00:00.000Z" }),
    ]);

    const count = await applyCalendarSync({ service, repo, source, clock: () => new Date("2026-10-08T12:00:00.000Z") });
    expect(count).toBe(2);
    expect(service.getVersion()).toBe(1); // one bump for the whole batch

    const events = repo.events.list();
    expect(events).toHaveLength(2);
    expect(events.every((e) => e.status === "pending_confirmation")).toBe(true);

    // Pending events are not shown to Mom.
    const view = service.getDayView();
    expect(view.sections).toEqual([]);
  });

  it("does nothing (no version bump) on a second identical sync", async () => {
    const source = new FakeSource([
      ext({ externalId: "x1", title: "Doctor", start: "2026-10-08T17:00:00.000Z" }),
    ]);
    const clock = () => new Date("2026-10-08T12:00:00.000Z");
    await applyCalendarSync({ service, repo, source, clock });
    expect(service.getVersion()).toBe(1);

    const count = await applyCalendarSync({ service, repo, source, clock });
    expect(count).toBe(0);
    expect(service.getVersion()).toBe(1); // unchanged
  });
});
