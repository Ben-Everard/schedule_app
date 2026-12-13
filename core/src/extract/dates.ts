import * as chrono from "chrono-node";
import { DateTime } from "luxon";

export interface ResolvedWhen {
  start?: string; // UTC ISO
  end?: string; // UTC ISO
  /** True when the parsed start included an explicit clock time (not a date-only guess). */
  startHasTime?: boolean;
}

/**
 * Resolve a date/time from free text deterministically — the one field Mom most
 * needs correct, so we never trust a small model with it. chrono interprets the
 * text relative to `now` in the house timezone and returns an absolute instant.
 * `forwardDate` means a bare weekday/time means the next upcoming one.
 */
export function resolveWhen(
  text: string,
  now: Date,
  timeZone: string,
): ResolvedWhen {
  const offsetMinutes = DateTime.fromJSDate(now, { zone: timeZone }).offset;
  const results = chrono.parse(
    text,
    { instant: now, timezone: offsetMinutes },
    { forwardDate: true },
  );
  const first = results[0];
  if (!first) return {};
  return {
    start: first.start?.date().toISOString(),
    end: first.end?.date().toISOString(),
    startHasTime: first.start?.isCertain("hour") ?? false,
  };
}
