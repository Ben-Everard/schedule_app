import { describe, expect, it } from "vitest";
import { DayBuilderConfig, Event } from "@local-house/schema";
import { buildDayView } from "../src/dayBuilder.js";
import { buildDailySpeech } from "../src/audio/dailyScript.js";

const config = DayBuilderConfig.parse({ timeZone: "America/New_York" });
const now = new Date("2026-10-06T13:00:00.000Z"); // 9:00 AM EDT, Tuesday

function ev(id: string, start: string, title: string): Event {
  return Event.parse({
    id,
    source: "manual",
    status: "confirmed",
    audience: "mom",
    title,
    start,
    showToMom: { start: true },
    updatedAt: start,
  });
}

describe("buildDailySpeech", () => {
  it("greets, states the date in words, and notes an empty day", () => {
    const script = buildDailySpeech(buildDayView([], [], [], now, config));
    expect(script).toContain("Good morning.");
    // Spoken date uses the month + an ordinal day, no year or digits.
    expect(script).toContain("Today is Tuesday, October sixth.");
    expect(script).toContain("There is nothing on the calendar today.");
  });

  it("reads the sections with times spelled out for speech", () => {
    const events = [
      ev("a", "2026-10-06T15:30:00.000Z", "Breakfast with Dad"), // 11:30 AM
      ev("b", "2026-10-06T18:00:00.000Z", "A walk in the garden"), // 2:00 PM
    ];
    const script = buildDailySpeech(buildDayView(events, [], [], now, config));
    expect(script).toContain(
      "This morning: Breakfast with Dad at eleven thirty in the morning.",
    );
    expect(script).toContain(
      "This afternoon: A walk in the garden at two o'clock in the afternoon.",
    );
  });
});
