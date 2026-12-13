/**
 * Sentence templates for Mom's view. Plain, warm, short. No exclamation marks,
 * no urgency, no guilt. These functions only arrange values that were already
 * confirmed and filtered upstream — they never invent content, and an empty
 * input simply drops out of the sentence ("empty means hidden").
 */

export interface SummaryParts {
  title: string;
  /** Pre-formatted local time, e.g. "10:00 AM". Omitted if not Mom-visible. */
  time?: string;
  /** Place name, e.g. "the guest room". Omitted if not Mom-visible. */
  place?: string;
}

/** The one line shown in a DayView section / now / next. */
export function summarySentence({ title, time, place }: SummaryParts): string {
  let s = title.trim();
  if (time && place) {
    s += ` at ${time}, ${place}`;
  } else if (time) {
    s += ` at ${time}`;
  } else if (place) {
    s += ` at ${place}`;
  }
  return `${s}.`;
}

/**
 * Required wording for a cancelled/moved item shown to Mom (CLAUDE.md): never
 * implies a reason.
 */
export function movingSentence(title: string): string {
  return `${title.trim()} is moving to another day.`;
}

// ---- Detail lines ---------------------------------------------------------

export function getReadyLine(time: string): string {
  return `Start getting ready around ${time}.`;
}

export function leaveLine(time: string): string {
  return `Time to leave around ${time}.`;
}

export function returnLine(time: string): string {
  return `Back home around ${time}.`;
}
