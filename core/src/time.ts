import { DateTime } from "luxon";
import type { DayBoundaries, PartOfDay } from "@local-house/schema";

/**
 * Pure time helpers. Every function takes its inputs explicitly — no `new Date()`
 * or `DateTime.now()` anywhere — so the day builder stays deterministic.
 */

/** A UTC instant interpreted in the house timezone. */
export function zoned(instant: Date, timeZone: string): DateTime {
  return DateTime.fromJSDate(instant, { zone: timeZone });
}

/** Minutes since local midnight, 0..1439. */
export function minutesOfDay(dt: DateTime): number {
  return dt.hour * 60 + dt.minute;
}

/** Local calendar date, YYYY-MM-DD. */
export function localDateKey(dt: DateTime): string {
  return dt.toFormat("yyyy-MM-dd");
}

export function computePartOfDay(
  dt: DateTime,
  boundaries: DayBoundaries,
): PartOfDay {
  const m = minutesOfDay(dt);
  if (m >= boundaries.nightStart) return "night";
  if (m >= boundaries.eveningStart) return "evening";
  if (m >= boundaries.afternoonStart) return "afternoon";
  return "morning";
}

/** "10:00 AM" */
export function formatTime(dt: DateTime, locale: string): string {
  return dt.setLocale(locale).toFormat("h:mm a");
}

/** "10:00 AM – 11:00 AM", or just the start if there is no end. */
export function formatTimeRange(
  start: DateTime,
  end: DateTime | undefined,
  locale: string,
): string {
  const startStr = formatTime(start, locale);
  if (!end) return startStr;
  return `${startStr} – ${formatTime(end, locale)}`;
}

/** "Tuesday" */
export function formatDayName(dt: DateTime, locale: string): string {
  return dt.setLocale(locale).toFormat("cccc");
}

/** "October 6, 2026" */
export function formatDateLabel(dt: DateTime, locale: string): string {
  return dt.setLocale(locale).toFormat("LLLL d, yyyy");
}
