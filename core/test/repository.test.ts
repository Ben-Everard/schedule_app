import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { Event, Nudge, Person, Place } from "@local-house/schema";
import { openDb, type OpenedDb } from "../src/db/client.js";
import { runMigrations } from "../src/db/migrate.js";
import { makeRepository, type Repository } from "../src/db/repository.js";

let opened: OpenedDb;
let repo: Repository;

beforeEach(() => {
  opened = openDb(":memory:");
  runMigrations(opened.db);
  repo = makeRepository(opened.db);
});

afterEach(() => {
  opened.close();
});

const dad = Person.parse({
  id: "p-dad",
  displayName: "Dad",
  relationToMom: "your husband",
  role: "dad",
});

const clinic = Place.parse({
  id: "pl-clinic",
  name: "the clinic",
  locationDescription: "downtown",
  photo: { id: "asset-clinic", url: "https://hub.local/assets/clinic.jpg" },
});

const visit = Event.parse({
  id: "e1",
  source: "manual",
  status: "confirmed",
  audience: "mom",
  title: "Doctor visit with Dr. Patel",
  start: "2026-10-06T14:00:00.000Z",
  end: "2026-10-06T15:00:00.000Z",
  driverId: "p-dad",
  placeId: "pl-clinic",
  attendeeIds: ["p-dad"],
  bring: ["your glasses", "your purse"],
  reassurance: "Dad will be with you",
  photo: { id: "asset-visit" },
  showToMom: { start: true, placeId: true },
  updatedAt: "2026-10-06T12:00:00.000Z",
});

describe("repository — round trips", () => {
  it("stores and reads back a person unchanged", () => {
    repo.people.upsert(dad);
    expect(repo.people.get(dad.id)).toEqual(dad);
    expect(repo.people.list()).toEqual([dad]);
  });

  it("preserves a place's JSON photo field", () => {
    repo.places.upsert(clinic);
    const back = repo.places.get(clinic.id);
    expect(back).toEqual(clinic);
    expect(back?.photo).toEqual({
      id: "asset-clinic",
      url: "https://hub.local/assets/clinic.jpg",
    });
  });

  it("round-trips an event with all its JSON fields and fk refs", () => {
    repo.people.upsert(dad);
    repo.places.upsert(clinic);
    repo.events.upsert(visit);

    const back = repo.events.get(visit.id);
    expect(back).toEqual(visit);
    // JSON columns survive as structured values, not strings
    expect(back?.attendeeIds).toEqual(["p-dad"]);
    expect(back?.bring).toEqual(["your glasses", "your purse"]);
    expect(back?.showToMom).toEqual({ start: true, placeId: true });
  });

  it("applies schema defaults for a minimal event", () => {
    const minimal = Event.parse({
      id: "e2",
      source: "manual",
      status: "confirmed",
      audience: "mom",
      title: "Quiet time",
      start: "2026-10-06T14:00:00.000Z",
      updatedAt: "2026-10-06T12:00:00.000Z",
    });
    repo.events.upsert(minimal);
    const back = repo.events.get(minimal.id);
    expect(back?.attendeeIds).toEqual([]);
    expect(back?.showToMom).toEqual({});
  });

  it("round-trips a nudge", () => {
    repo.people.upsert(dad);
    const nudge = Nudge.parse({
      id: "n1",
      targetPersonId: "p-dad",
      at: "2026-10-06T13:00:00.000Z",
      text: "Good time to show Mom the guest room",
      status: "scheduled",
    });
    repo.nudges.upsert(nudge);
    expect(repo.nudges.get(nudge.id)).toEqual(nudge);
  });
});

describe("repository — mutations", () => {
  it("upsert updates an existing row", () => {
    repo.people.upsert(dad);
    const renamed = { ...dad, displayName: "Daddy" };
    repo.people.upsert(renamed);
    expect(repo.people.get(dad.id)?.displayName).toBe("Daddy");
    expect(repo.people.list()).toHaveLength(1);
  });

  it("remove deletes a row", () => {
    repo.people.upsert(dad);
    repo.people.remove(dad.id);
    expect(repo.people.get(dad.id)).toBeUndefined();
    expect(repo.people.list()).toEqual([]);
  });
});

describe("repository — foreign keys", () => {
  it("rejects an event whose driver does not exist", () => {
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
    expect(() => repo.events.upsert(orphan)).toThrow();
  });
});
