import { DateTime } from "luxon";
import type {
  DayBuilderConfig,
  DaySection,
  DayView,
  Event,
  EventDetail,
  EventState,
  EventSummary,
  FieldName,
  PartOfDay,
  Person,
  Place,
} from "@local-house/schema";

import {
  computePartOfDay,
  formatDateLabel,
  formatDayName,
  formatTime,
  formatTimeRange,
  localDateKey,
  zoned,
} from "./time.js";
import {
  getReadyLine,
  leaveLine,
  movingSentence,
  returnLine,
  summarySentence,
} from "./templates/index.js";

const SECTION_ORDER: PartOfDay[] = ["morning", "afternoon", "evening", "night"];

/**
 * Build the DayView Mom's clients render.
 *
 * Pure: no I/O and no clock reads. `now` is the only notion of "current time",
 * passed in by the caller, so the same inputs always produce the same output.
 *
 * The result is already Mom's view: it contains only `mom`/`household` audience
 * events and only per-field Mom-visible fields. Filter here on the server, never
 * in the client.
 *
 * Notes:
 * - Events without an `end` are treated as zero-duration: they are `upcoming`
 *   before `start` and `done` at/after `start`, and never enter the `now` state.
 *   Give an event an `end` to get a `now` highlight.
 * - `title` is always shown for a displayed (confirmed) event; every other field
 *   requires its `showToMom` flag AND a non-empty value.
 */
export function buildDayView(
  events: Event[],
  places: Place[],
  people: Person[],
  now: Date,
  config: DayBuilderConfig,
): DayView {
  const { timeZone, locale, boundaries, version } = config;

  const placeById = new Map(places.map((p) => [p.id, p]));
  const personById = new Map(people.map((p) => [p.id, p]));

  const nowZoned = zoned(now, timeZone);
  const today = localDateKey(nowZoned);

  // --- filter to what Mom may see, today ---------------------------------
  const displayed = events.filter((e) => {
    if (e.audience === "dad_only") return false;

    const showAsMoved =
      (e.status === "cancelled" || e.status === "moved") &&
      e.cancelDisplay === "show_as_moved";
    const isShowable = e.status === "confirmed" || showAsMoved;
    if (!isShowable) return false;

    return localDateKey(zoned(new Date(e.start), timeZone)) === today;
  });

  // --- build summaries + details -----------------------------------------
  interface Built {
    summary: EventSummary;
    detail: EventDetail;
    startMs: number;
    partOfDay: PartOfDay;
    state: EventState;
  }

  const built: Built[] = displayed.map((e) => {
    const startDt = zoned(new Date(e.start), timeZone);
    const endDt = e.end ? zoned(new Date(e.end), timeZone) : undefined;
    const partOfDay = computePartOfDay(startDt, boundaries);

    const isMoved =
      (e.status === "cancelled" || e.status === "moved") &&
      e.cancelDisplay === "show_as_moved";
    const state = isMoved ? "moved" : computeState(now, e);

    const show = (field: FieldName): boolean => e.showToMom?.[field] === true;
    const place = e.placeId ? placeById.get(e.placeId) : undefined;
    const timeVisible = show("start");
    const placeVisible = show("placeId") && !!place;

    const sentence = isMoved
      ? movingSentence(e.title)
      : summarySentence({
          title: e.title,
          time: timeVisible ? formatTime(startDt, locale) : undefined,
          place: placeVisible ? place!.name : undefined,
        });

    const detail = buildDetail(e, {
      startDt,
      endDt,
      locale,
      place,
      personById,
    });

    return {
      summary: { id: e.id, sentence, state },
      detail,
      startMs: startDt.toMillis(),
      partOfDay,
      state,
    };
  });

  built.sort((a, b) => a.startMs - b.startMs);

  // --- sections (grouped by the event's part of day) ---------------------
  const sections: DaySection[] = [];
  for (const part of SECTION_ORDER) {
    const items = built.filter((b) => b.partOfDay === part).map((b) => b.summary);
    if (items.length > 0) sections.push({ partOfDay: part, items });
  }

  // --- now / next --------------------------------------------------------
  const nowItem = built.find((b) => b.state === "now")?.summary;
  const nextItem = built.find((b) => b.state === "upcoming")?.summary;

  // --- details record ----------------------------------------------------
  const details: Record<string, EventDetail> = {};
  for (const b of built) details[b.detail.id] = b.detail;

  return {
    date: today,
    version,
    generatedAt: new Date(now).toISOString(),
    dayName: formatDayName(nowZoned, locale),
    dateLabel: formatDateLabel(nowZoned, locale),
    partOfDay: computePartOfDay(nowZoned, boundaries),
    now: nowItem,
    next: nextItem,
    sections,
    details,
  };
}

function computeState(now: Date, e: Event): EventState {
  const startMs = new Date(e.start).getTime();
  // Missing end => zero-duration point event.
  const endMs = e.end ? new Date(e.end).getTime() : startMs;
  const t = now.getTime();
  if (t < startMs) return "upcoming";
  if (t < endMs) return "now";
  return "done";
}

/**
 * Render the Mom-facing detail for a single event (same filtering as the day
 * view: per-field `showToMom`, empty-means-hidden), independent of today's date.
 * Used for "preview as Mom". Audience filtering is the caller's responsibility.
 */
export function renderEventDetail(
  event: Event,
  places: Place[],
  people: Person[],
  config: { timeZone: string; locale?: string },
): EventDetail {
  const placeById = new Map(places.map((p) => [p.id, p]));
  const personById = new Map(people.map((p) => [p.id, p]));
  const startDt = zoned(new Date(event.start), config.timeZone);
  const endDt = event.end ? zoned(new Date(event.end), config.timeZone) : undefined;
  const place = event.placeId ? placeById.get(event.placeId) : undefined;
  return buildDetail(event, {
    startDt,
    endDt,
    locale: config.locale ?? "en-US",
    place,
    personById,
  });
}

function buildDetail(
  e: Event,
  ctx: {
    startDt: DateTime;
    endDt: DateTime | undefined;
    locale: string;
    place: Place | undefined;
    personById: Map<string, Person>;
  },
): EventDetail {
  const { startDt, endDt, locale, place, personById } = ctx;
  const show = (field: FieldName): boolean => e.showToMom?.[field] === true;

  const detail: EventDetail = { id: e.id, title: e.title };

  if (show("start")) {
    // end only widens the range when its own flag is set.
    detail.when = formatTimeRange(
      startDt,
      show("end") ? endDt : undefined,
      locale,
    );
  }

  if (show("placeId") && place) {
    detail.place = place.name;
    if (place.locationDescription) detail.placeDescription = place.locationDescription;
  }

  if (show("attendeeIds") && e.attendeeIds && e.attendeeIds.length > 0) {
    const names = e.attendeeIds
      .map((id) => personById.get(id)?.displayName)
      .filter((n): n is string => !!n);
    if (names.length > 0) detail.people = names;
  }

  if (show("driverId") && e.driverId) {
    const driver = personById.get(e.driverId);
    if (driver) detail.driver = driver.displayName;
  }

  if (show("getReadyAt") && e.getReadyAt) {
    detail.getReady = getReadyLine(formatTime(zoneOf(e.getReadyAt, startDt), locale));
  }
  if (show("leaveAt") && e.leaveAt) {
    detail.leave = leaveLine(formatTime(zoneOf(e.leaveAt, startDt), locale));
  }
  if (show("expectedReturnAt") && e.expectedReturnAt) {
    detail.expectedReturn = returnLine(
      formatTime(zoneOf(e.expectedReturnAt, startDt), locale),
    );
  }

  if (show("bring") && e.bring && e.bring.length > 0) {
    detail.bring = [...e.bring];
  }
  if (show("reason") && e.reason) detail.reason = e.reason;
  if (show("reassurance") && e.reassurance) detail.reassurance = e.reassurance;
  if (show("photo") && e.photo) detail.photo = e.photo;

  return detail;
}

/** Interpret an ISO instant in the same zone the start was rendered in. */
function zoneOf(iso: string, reference: DateTime): DateTime {
  return DateTime.fromJSDate(new Date(iso), { zone: reference.zoneName ?? "utc" });
}
