import type { DayView, EventId, EventSummary, PartOfDay } from "@local-house/schema";
import { speakTimes, spokenDate } from "./speech.js";

/**
 * Build the spoken script for the daily audio update from a DayView.
 *
 * Pure. It only arranges the DayView's already-templated, confirmed sentences —
 * it never invents content — so what Mom hears matches what she sees (principle:
 * nothing Mom receives is unconfirmed AI output). Warm, plain, short.
 */
export function buildDailySpeech(view: DayView): string {
  const parts: string[] = [];

  parts.push(greeting(view.partOfDay));
  // Spoken date reads the month and an ordinal day ("October twenty-first"),
  // not "October 21, 2026" / "10/21", which TTS mangles.
  parts.push(`Today is ${view.dayName}, ${spokenDate(view.date)}.`);

  if (view.sections.length === 0) {
    parts.push("There is nothing on the calendar today.");
    return speakTimes(join(parts));
  }

  for (const section of view.sections) {
    const sentences = section.items.map((i) => i.sentence).join(" ");
    parts.push(`${sectionLabel(section.partOfDay)}: ${sentences}`);
  }

  return speakTimes(join(parts));
}

/**
 * Build the spoken script for a SINGLE event (Mom taps one item to hear it).
 *
 * Pure. Like {@link buildDailySpeech}, it only arranges the DayView's already
 * confirmed, audience-filtered content — the one-line `sentence` plus the same
 * pre-rendered detail lines Mom sees on the detail screen. It never invents
 * content. Returns `undefined` if the event isn't in today's Mom-visible view.
 */
export function buildEventSpeech(
  view: DayView,
  eventId: string,
): string | undefined {
  const summary = findSummary(view, eventId);
  const detail = view.details[eventId as EventId];
  if (!summary && !detail) return undefined;

  const parts: string[] = [];
  // The summary is a complete, warm sentence (title + time); prefer it.
  if (summary) parts.push(summary.sentence);
  else if (detail) {
    parts.push(detail.when ? `${detail.title} at ${detail.when}.` : `${detail.title}.`);
  }

  if (detail) {
    // Only the sentence-like fields read naturally aloud; fragments like a bare
    // place name or clock time are already carried by the summary sentence.
    if (detail.getReady) parts.push(ensureSentence(detail.getReady));
    if (detail.leave) parts.push(ensureSentence(detail.leave));
    if (detail.bring && detail.bring.length > 0) {
      parts.push(`Remember to bring ${formatList(detail.bring)}.`);
    }
    if (detail.reason) parts.push(ensureSentence(detail.reason));
    if (detail.reassurance) parts.push(ensureSentence(detail.reassurance));
    if (detail.expectedReturn) parts.push(ensureSentence(detail.expectedReturn));
  }

  return speakTimes(join(parts));
}

function findSummary(view: DayView, eventId: string): EventSummary | undefined {
  for (const section of view.sections) {
    const hit = section.items.find((i) => i.id === eventId);
    if (hit) return hit;
  }
  return undefined;
}

/** Join a list warmly: ["a","b","c"] → "a, b and c". */
function formatList(items: string[]): string {
  if (items.length <= 1) return items.join("");
  const head = items.slice(0, -1).join(", ");
  const last = items[items.length - 1] ?? "";
  return `${head} and ${last}`;
}

/** Make sure a line ends with sentence punctuation so TTS pauses correctly. */
function ensureSentence(text: string): string {
  const t = text.trim();
  return /[.!?]$/.test(t) ? t : `${t}.`;
}

function greeting(part: PartOfDay): string {
  switch (part) {
    case "morning":
      return "Good morning.";
    case "afternoon":
      return "Good afternoon.";
    case "evening":
      return "Good evening.";
    case "night":
      return "Hello.";
  }
}

function sectionLabel(part: PartOfDay): string {
  switch (part) {
    case "morning":
      return "This morning";
    case "afternoon":
      return "This afternoon";
    case "evening":
      return "This evening";
    case "night":
      return "Tonight";
  }
}

/** Keep single spaces and tidy sentence spacing. */
function join(parts: string[]): string {
  return parts.join(" ").replace(/\s+/g, " ").trim();
}
