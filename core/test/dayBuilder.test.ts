import { describe, expect, it } from "vitest";
import {
  DayBuilderConfig,
  Event,
  Person,
  Place,
  z,
} from "@local-house/schema";
import { buildDayView } from "../src/dayBuilder.js";

// House timezone for every test: US Eastern. In October this is EDT (UTC-4);
// in January it is EST (UTC-5). Local time H => UTC H+4 (EDT) / H+5 (EST).
const config = DayBuilderConfig.parse({ timeZone: "America/New_York" });

// Fixtures are written with plain-string ids. Branded ids differ between the
// schema's INPUT type (plain string, what you hand to parse) and its OUTPUT type
// (branded, what parse returns). So the helper accepts the input shape and
// returns the parsed, branded Event.
type EventInput = z.input<typeof Event>;

function makeEvent(
  partial: Partial<EventInput> & Pick<EventInput, "id" | "start">,
): Event {
  return Event.parse({
    source: "manual",
    status: "confirmed",
    audience: "mom",
    title: "An event",
    updatedAt: partial.start,
    ...partial,
  });
}

const guestRoom: Place = Place.parse({
  id: "place-guest",
  name: "the guest room",
  locationDescription: "upstairs, second door on the left",
});

const dad: Person = Person.parse({
  id: "person-dad",
  displayName: "Dad",
  relationToMom: "your husband",
  role: "dad",
});

const sarah: Person = Person.parse({
  id: "person-sarah",
  displayName: "Sarah",
  relationToMom: "your daughter",
  role: "family",
});

const people = [dad, sarah];
const places = [guestRoom];

describe("buildDayView — day header (Eastern time)", () => {
  it("labels the day from the local Eastern date", () => {
    // 2026-10-06T13:00Z = 9:00 AM EDT, Tuesday.
    const now = new Date("2026-10-06T13:00:00.000Z");
    const view = buildDayView([], places, people, now, config);

    expect(view.date).toBe("2026-10-06");
    expect(view.dayName).toBe("Tuesday");
    expect(view.dateLabel).toBe("October 6, 2026");
    expect(view.partOfDay).toBe("morning");
    expect(view.version).toBe(1);
    expect(view.generatedAt).toBe("2026-10-06T13:00:00.000Z");
  });

  it("carries the version supplied in config", () => {
    const now = new Date("2026-10-06T13:00:00.000Z");
    const v = buildDayView([], places, people, now, { ...config, version: 42 });
    expect(v.version).toBe(42);
  });

  it("respects DST: the same UTC instant renders an hour apart in winter", () => {
    const show = { start: true };
    const octEvent = makeEvent({
      id: "oct",
      start: "2026-10-06T14:00:00.000Z", // 10:00 AM EDT
      showToMom: show,
    });
    const janEvent = makeEvent({
      id: "jan",
      start: "2026-01-06T14:00:00.000Z", // 9:00 AM EST
      showToMom: show,
    });

    const octView = buildDayView(
      [octEvent],
      places,
      people,
      new Date("2026-10-06T12:00:00.000Z"),
      config,
    );
    const janView = buildDayView(
      [janEvent],
      places,
      people,
      new Date("2026-01-06T12:00:00.000Z"),
      config,
    );

    // Index with the event's own (branded) id, not a string literal.
    expect(octView.details[octEvent.id]?.when).toBe("10:00 AM");
    expect(janView.details[janEvent.id]?.when).toBe("9:00 AM");
  });
});

describe("buildDayView — empty / all-done", () => {
  it("handles no events", () => {
    const now = new Date("2026-10-06T13:00:00.000Z");
    const view = buildDayView([], places, people, now, config);
    expect(view.sections).toEqual([]);
    expect(view.now).toBeUndefined();
    expect(view.next).toBeUndefined();
    expect(view.details).toEqual({});
  });

  it("handles all events done (no now, no next)", () => {
    const now = new Date("2026-10-06T20:00:00.000Z"); // 4:00 PM EDT
    const events = [
      makeEvent({ id: "a", start: "2026-10-06T13:00:00.000Z", end: "2026-10-06T14:00:00.000Z" }),
      makeEvent({ id: "b", start: "2026-10-06T15:00:00.000Z", end: "2026-10-06T16:00:00.000Z" }),
    ];
    const view = buildDayView(events, places, people, now, config);
    expect(view.now).toBeUndefined();
    expect(view.next).toBeUndefined();
    const states = view.sections.flatMap((s) => s.items.map((i) => i.state));
    expect(states).toEqual(["done", "done"]);
  });
});

describe("buildDayView — audience & status filtering", () => {
  const now = new Date("2026-10-06T12:00:00.000Z");

  it("excludes dad_only and pending, includes mom and household", () => {
    const events = [
      makeEvent({ id: "mom", start: "2026-10-06T14:00:00.000Z", audience: "mom" }),
      makeEvent({ id: "house", start: "2026-10-06T15:00:00.000Z", audience: "household" }),
      makeEvent({ id: "dad", start: "2026-10-06T16:00:00.000Z", audience: "dad_only" }),
      makeEvent({ id: "pending", start: "2026-10-06T17:00:00.000Z", status: "pending_confirmation" }),
    ];
    const view = buildDayView(events, places, people, now, config);
    const ids = Object.keys(view.details).sort();
    expect(ids).toEqual(["house", "mom"]);
  });

  it("hides a cancelled event when cancelDisplay is hide", () => {
    const events = [
      makeEvent({ id: "x", start: "2026-10-06T14:00:00.000Z", status: "cancelled", cancelDisplay: "hide" }),
    ];
    const view = buildDayView(events, places, people, now, config);
    expect(view.details).toEqual({});
    expect(view.sections).toEqual([]);
  });

  it("shows a cancelled event as moved when cancelDisplay is show_as_moved", () => {
    const events = [
      makeEvent({
        id: "x",
        title: "Doctor visit with Dr. Patel",
        start: "2026-10-06T14:00:00.000Z",
        status: "cancelled",
        cancelDisplay: "show_as_moved",
        showToMom: { start: true },
      }),
    ];
    const view = buildDayView(events, places, people, now, config);
    const item = view.sections[0]?.items[0];
    expect(item?.state).toBe("moved");
    expect(item?.sentence).toBe("Doctor visit with Dr. Patel is moving to another day.");
    // moved events never count as now/next
    expect(view.now).toBeUndefined();
    expect(view.next).toBeUndefined();
  });

  it("only includes events whose local date matches today", () => {
    const events = [
      makeEvent({ id: "today", start: "2026-10-06T14:00:00.000Z" }),
      makeEvent({ id: "tomorrow", start: "2026-10-07T14:00:00.000Z" }),
    ];
    const view = buildDayView(events, places, people, now, config);
    expect(Object.keys(view.details)).toEqual(["today"]);
  });
});

describe("buildDayView — now / next", () => {
  it("picks the in-progress event as now and the next upcoming as next", () => {
    const now = new Date("2026-10-06T14:30:00.000Z"); // 10:30 AM EDT
    const events = [
      makeEvent({ id: "past", start: "2026-10-06T12:00:00.000Z", end: "2026-10-06T13:00:00.000Z" }),
      makeEvent({ id: "current", start: "2026-10-06T14:00:00.000Z", end: "2026-10-06T15:00:00.000Z" }),
      makeEvent({ id: "later", start: "2026-10-06T16:00:00.000Z", end: "2026-10-06T17:00:00.000Z" }),
    ];
    const view = buildDayView(events, places, people, now, config);
    expect(view.now?.id).toBe("current");
    expect(view.now?.state).toBe("now");
    expect(view.next?.id).toBe("later");
    expect(view.next?.state).toBe("upcoming");
  });

  it("an event without an end never becomes now (flips straight to done)", () => {
    const events = [makeEvent({ id: "point", start: "2026-10-06T14:00:00.000Z" })];
    const atStart = buildDayView(events, places, people, new Date("2026-10-06T14:00:00.000Z"), config);
    expect(atStart.now).toBeUndefined();
    expect(atStart.sections[0]?.items[0]?.state).toBe("done");

    const before = buildDayView(events, places, people, new Date("2026-10-06T13:59:00.000Z"), config);
    expect(before.next?.id).toBe("point");
  });
});

describe("buildDayView — part-of-day grouping", () => {
  it("groups events into sections by their local part of day, in order", () => {
    const now = new Date("2026-10-06T16:00:00.000Z"); // noon EDT
    const events = [
      makeEvent({ id: "evening", start: "2026-10-06T22:00:00.000Z" }), // 6:00 PM EDT
      makeEvent({ id: "morning", start: "2026-10-06T15:30:00.000Z" }), // 11:30 AM EDT
      makeEvent({ id: "night", start: "2026-10-07T01:30:00.000Z" }), //   9:30 PM EDT (local Oct 6)
      makeEvent({ id: "afternoon", start: "2026-10-06T16:30:00.000Z" }), // 12:30 PM EDT
    ];
    const view = buildDayView(events, places, people, now, config);
    expect(view.sections.map((s) => s.partOfDay)).toEqual([
      "morning",
      "afternoon",
      "evening",
      "night",
    ]);
    expect(view.sections.map((s) => s.items[0]?.id)).toEqual([
      "morning",
      "afternoon",
      "evening",
      "night",
    ]);
  });

  it("places an 11:59 event in morning and a 12:00 event in afternoon", () => {
    const now = new Date("2026-10-06T12:00:00.000Z");
    const events = [
      makeEvent({ id: "edge-morning", start: "2026-10-06T15:59:00.000Z" }), // 11:59 AM EDT
      makeEvent({ id: "edge-afternoon", start: "2026-10-06T16:00:00.000Z" }), // 12:00 PM EDT
    ];
    const view = buildDayView(events, places, people, now, config);
    expect(view.sections[0]).toMatchObject({ partOfDay: "morning" });
    expect(view.sections[0]?.items[0]?.id).toBe("edge-morning");
    expect(view.sections[1]).toMatchObject({ partOfDay: "afternoon" });
    expect(view.sections[1]?.items[0]?.id).toBe("edge-afternoon");
  });
});

describe("buildDayView — per-field visibility & empty-means-hidden", () => {
  const now = new Date("2026-10-06T12:00:00.000Z");

  it("omits every detail field that is not flagged, keeping only id + title", () => {
    const event = makeEvent({
      id: "e",
      title: "Doctor visit with Dr. Patel",
      start: "2026-10-06T14:00:00.000Z",
      end: "2026-10-06T15:00:00.000Z",
      placeId: "place-guest",
      driverId: "person-dad",
      attendeeIds: ["person-sarah"],
      reason: "A regular checkup",
      reassurance: "Dad will be with you the whole time",
      bring: ["your glasses", "your purse"],
      showToMom: {}, // nothing flagged
    });
    const view = buildDayView([event], places, people, now, config);
    expect(view.details[event.id]).toEqual({ id: "e", title: "Doctor visit with Dr. Patel" });
    // summary falls back to title only
    expect(view.sections[0]?.items[0]?.sentence).toBe("Doctor visit with Dr. Patel.");
  });

  it("renders only the flagged fields", () => {
    const event = makeEvent({
      id: "e",
      title: "Doctor visit with Dr. Patel",
      start: "2026-10-06T14:00:00.000Z",
      end: "2026-10-06T15:00:00.000Z",
      placeId: "place-guest",
      driverId: "person-dad",
      attendeeIds: ["person-sarah"],
      getReadyAt: "2026-10-06T13:15:00.000Z", // 9:15 AM EDT
      reason: "A regular checkup",
      reassurance: "Dad will be with you the whole time",
      bring: ["your glasses", "your purse"],
      showToMom: {
        start: true,
        end: true,
        placeId: true,
        driverId: true,
        attendeeIds: true,
        getReadyAt: true,
        reason: true,
        reassurance: true,
        bring: true,
      },
    });
    const view = buildDayView([event], places, people, now, config);
    expect(view.details[event.id]).toEqual({
      id: "e",
      title: "Doctor visit with Dr. Patel",
      when: "10:00 AM – 11:00 AM",
      place: "the guest room",
      placeDescription: "upstairs, second door on the left",
      people: ["Sarah"],
      driver: "Dad",
      getReady: "Start getting ready around 9:15 AM.",
      reason: "A regular checkup",
      reassurance: "Dad will be with you the whole time",
      bring: ["your glasses", "your purse"],
    });
    expect(view.sections[0]?.items[0]?.sentence).toBe(
      "Doctor visit with Dr. Patel at 10:00 AM, the guest room.",
    );
  });

  it("shows the time range only when the end flag is also set", () => {
    const event = makeEvent({
      id: "e",
      start: "2026-10-06T14:00:00.000Z",
      end: "2026-10-06T15:00:00.000Z",
      showToMom: { start: true }, // end not flagged
    });
    const view = buildDayView([event], places, people, now, config);
    expect(view.details[event.id]?.when).toBe("10:00 AM");
  });

  it("builds a place-only summary when time is hidden", () => {
    const event = makeEvent({
      id: "e",
      title: "Quiet time",
      start: "2026-10-06T14:00:00.000Z",
      placeId: "place-guest",
      showToMom: { placeId: true },
    });
    const view = buildDayView([event], places, people, now, config);
    expect(view.sections[0]?.items[0]?.sentence).toBe("Quiet time at the guest room.");
  });
});
