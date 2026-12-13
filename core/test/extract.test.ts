import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { DateTime } from "luxon";
import { openDb, type OpenedDb } from "../src/db/client.js";
import { runMigrations } from "../src/db/migrate.js";
import { makeRepository, type Repository } from "../src/db/repository.js";
import { makeVersionStore } from "../src/service/versionStore.js";
import { makeDayService, type DayService } from "../src/service/dayService.js";
import { resolveWhen } from "../src/extract/dates.js";
import { proposeEvent } from "../src/extract/propose.js";
import { EventProposal, type EventExtractor } from "../src/extract/types.js";

const TZ = "America/New_York";
// 2026-10-08T12:00:00Z = 8:00 AM EDT, Thursday.
const NOW = new Date("2026-10-08T12:00:00.000Z");

const local = (iso: string) =>
  DateTime.fromISO(iso, { zone: TZ }).toFormat("yyyy-MM-dd HH:mm");

describe("resolveWhen (deterministic date parsing)", () => {
  it("resolves 'tomorrow at 3pm' in the house timezone", () => {
    const when = resolveWhen("call the doctor tomorrow at 3pm", NOW, TZ);
    expect(when.start).toBeDefined();
    expect(local(when.start!)).toBe("2026-10-09 15:00");
  });

  it("resolves the next upcoming weekday with forwardDate", () => {
    const when = resolveWhen("lunch on Tuesday at noon", NOW, TZ);
    expect(when.start).toBeDefined();
    expect(local(when.start!)).toBe("2026-10-13 12:00"); // next Tuesday after Thu Oct 8
  });

  it("returns nothing when there is no time", () => {
    expect(resolveWhen("we should catch up sometime", NOW, TZ).start).toBeUndefined();
  });
});

class FakeExtractor implements EventExtractor {
  constructor(private readonly proposal: EventProposal) {}
  async extract(): Promise<EventProposal> {
    return this.proposal;
  }
}

describe("proposeEvent", () => {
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
      clock: () => NOW,
      transaction: (fn) => opened.db.transaction(fn),
      config: { timeZone: TZ },
    });
  });

  afterEach(() => opened.close());

  it("creates a pending event from text (model proposes fields, chrono sets the time)", async () => {
    const extractor = new FakeExtractor(
      EventProposal.parse({
        title: "Lunch with Sarah",
        place: "the diner",
        people: ["Sarah"],
      }),
    );
    const result = await proposeEvent(
      { extractor, service, timeZone: TZ, clock: () => NOW, genId: () => "p1" },
      "lunch with Sarah on Tuesday at noon at the diner",
    );

    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(result.event).toMatchObject({
      id: "p1",
      status: "pending_confirmation",
      title: "Lunch with Sarah",
    });
    expect(local(result.event.start)).toBe("2026-10-13 12:00");
    expect(service.getVersion()).toBe(1);

    // Pending: not shown to Mom.
    expect(service.getDayView().sections).toEqual([]);
    expect(repo.events.list()).toHaveLength(1);
  });

  it("uses the model's start/leave phrases and persists leaveAt", async () => {
    const extractor = new FakeExtractor(
      EventProposal.parse({
        title: "Trivia",
        place: "Main Crust Pizza",
        people: ["Nick", "Dad"],
        startText: "Tuesday 6:00 PM",
        leaveText: "Tuesday 5:45 PM",
      }),
    );
    const result = await proposeEvent(
      { extractor, service, timeZone: TZ, clock: () => NOW, genId: () => "t1" },
      "Trivia on Tuesday at Main Crust Pizza; be ready to leave around 5:45",
    );
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(local(result.event.start)).toBe("2026-10-13 18:00");
    expect(result.event.leaveAt).toBeDefined();
    expect(local(result.event.leaveAt!)).toBe("2026-10-13 17:45");
  });

  it("falls back to the leave time as the start when no start time is given", async () => {
    const extractor = new FakeExtractor(
      EventProposal.parse({
        title: "Trivia",
        startText: null, // model didn't give a start time
        leaveText: "Tuesday 5:45 PM",
      }),
    );
    const result = await proposeEvent(
      { extractor, service, timeZone: TZ, clock: () => NOW, genId: () => "t2" },
      "Trivia on Tuesday; be ready to leave around 5:45 PM",
    );
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    // date-only "Tuesday" start → replaced by the 5:45 PM leave time
    expect(local(result.event.start)).toBe("2026-10-13 17:45");
    expect(local(result.event.leaveAt!)).toBe("2026-10-13 17:45");
  });

  it("computes an end date from a multi-day duration", async () => {
    const extractor = new FakeExtractor(
      EventProposal.parse({
        title: "Trip to Florida",
        startText: "Friday 9:00 AM",
        durationDays: 7,
      }),
    );
    const result = await proposeEvent(
      { extractor, service, timeZone: TZ, clock: () => NOW, genId: () => "d1" },
      "Trip to Florida on Friday for a week",
    );
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(local(result.event.start)).toBe("2026-10-09 09:00");
    expect(result.event.end).toBeDefined();
    expect(local(result.event.end!)).toBe("2026-10-16 09:00");
  });

  it("captures a description + reassurance and makes them visible to Mom", async () => {
    const extractor = new FakeExtractor(
      EventProposal.parse({
        title: "Flight to California",
        startText: "Friday 2:00 PM",
        reason: "You and Dad are flying to California to look for a new home.",
        reassurance: "It is a direct flight, so no changing planes.",
      }),
    );
    const result = await proposeEvent(
      { extractor, service, timeZone: TZ, clock: () => NOW, genId: () => "r1" },
      "Friday 2pm flight to California to find a house; direct flight",
    );
    expect(result.ok).toBe(true);
    if (!result.ok) return;
    expect(result.event.reason).toContain("new home");
    expect(result.event.reassurance).toContain("direct flight");
    expect(result.event.showToMom).toMatchObject({ reason: true, reassurance: true });
  });

  it("creates nothing when no time can be found", async () => {
    const extractor = new FakeExtractor(
      EventProposal.parse({ title: "Lunch with Sarah" }),
    );
    const result = await proposeEvent(
      { extractor, service, timeZone: TZ, clock: () => NOW },
      "lunch with Sarah at the diner",
    );

    expect(result.ok).toBe(false);
    if (result.ok) return;
    expect(result.reason).toBe("no_time");
    expect(service.getVersion()).toBe(0);
    expect(repo.events.list()).toEqual([]);
  });
});
