import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { Event, Person, Place } from "@local-house/schema";
import { openDb, type OpenedDb } from "../src/db/client.js";
import { runMigrations } from "../src/db/migrate.js";
import { makeRepository, type Repository } from "../src/db/repository.js";
import { makeVersionStore } from "../src/service/versionStore.js";
import { makeDayService, type DayService } from "../src/service/dayService.js";

const NOW = new Date("2026-10-06T13:00:00.000Z"); // 9:00 AM EDT, Tuesday

const dad = Person.parse({ id: "p-dad", displayName: "Dad", role: "dad" });
const clinic = Place.parse({ id: "pl-clinic", name: "the clinic" });
const visit = Event.parse({
  id: "e1",
  source: "manual",
  status: "confirmed",
  audience: "mom",
  title: "Doctor visit",
  start: "2026-10-06T14:00:00.000Z", // 10:00 AM EDT, after NOW -> upcoming
  driverId: "p-dad",
  placeId: "pl-clinic",
  showToMom: { start: true },
  updatedAt: "2026-10-06T12:00:00.000Z",
});

let opened: OpenedDb;
let repo: Repository;
let notify: ReturnType<typeof vi.fn>;
let service: DayService;

beforeEach(() => {
  opened = openDb(":memory:");
  runMigrations(opened.db);
  repo = makeRepository(opened.db);
  notify = vi.fn();
  service = makeDayService({
    repo,
    version: makeVersionStore(opened.db),
    clock: () => NOW,
    notify,
    transaction: (fn) => opened.db.transaction(fn),
    config: { timeZone: "America/New_York" },
  });
});

afterEach(() => opened.close());

describe("dayService — version stamping", () => {
  it("starts at version 0 and stamps it onto an empty DayView", () => {
    expect(service.getVersion()).toBe(0);
    const view = service.getDayView();
    expect(view.version).toBe(0);
    expect(view.sections).toEqual([]);
  });

  it("builds Mom's DayView from stored data using the injected clock", () => {
    repo.people.upsert(dad);
    repo.places.upsert(clinic);
    repo.events.upsert(visit);

    const view = service.getDayView();
    expect(view.dayName).toBe("Tuesday");
    expect(view.date).toBe("2026-10-06");
    expect(view.sections.flatMap((s) => s.items.map((i) => i.id))).toContain(visit.id);
    expect(view.next?.id).toBe(visit.id); // upcoming relative to NOW
  });
});

describe("dayService — mutations bump the version", () => {
  it("bumps and notifies on a change, and the next DayView reflects it", () => {
    const { result, version } = service.applyChange((r) => r.people.upsert(dad));
    expect(result).toEqual(dad);
    expect(version).toBe(1);
    expect(service.getVersion()).toBe(1);
    expect(notify).toHaveBeenCalledTimes(1);
    expect(notify).toHaveBeenCalledWith(1);
    expect(service.getDayView().version).toBe(1);
  });

  it("increments monotonically across changes", () => {
    service.applyChange((r) => r.people.upsert(dad));
    const second = service.applyChange((r) =>
      r.people.upsert({ ...dad, displayName: "Daddy" }),
    );
    const third = service.applyChange((r) => r.people.remove(dad.id));
    expect([second.version, third.version]).toEqual([2, 3]);
    expect(notify.mock.calls.map((c) => c[0])).toEqual([1, 2, 3]);
  });
});

describe("dayService — mutation safety", () => {
  it("does not bump or notify when the mutation throws", () => {
    expect(() =>
      service.applyChange(() => {
        throw new Error("boom");
      }),
    ).toThrow("boom");
    expect(service.getVersion()).toBe(0);
    expect(notify).not.toHaveBeenCalled();
  });

  it("rolls back the version bump when the write fails (fk violation)", () => {
    const orphan = Event.parse({
      id: "e-orphan",
      source: "manual",
      status: "confirmed",
      audience: "mom",
      title: "Nowhere",
      start: "2026-10-06T14:00:00.000Z",
      driverId: "ghost",
      updatedAt: "2026-10-06T12:00:00.000Z",
    });
    expect(() => service.applyChange((r) => r.events.upsert(orphan))).toThrow();
    expect(service.getVersion()).toBe(0);
    expect(notify).not.toHaveBeenCalled();
  });
});
