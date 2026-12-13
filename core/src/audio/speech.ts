/**
 * Turn display text into natural spoken English for the TTS script.
 *
 * What Mom SEES stays "9:00 AM" / "October 21, 2026"; what she HEARS should be
 * "nine o'clock in the morning" / "October twenty-first". Neural TTS reads
 * "9:00 AM" and numeric dates unreliably (colons, "AM", "10/12"), so we spell
 * times and dates out. Pure string helpers — no clock, no locale surprises.
 */

const ONES = [
  "zero", "one", "two", "three", "four", "five", "six", "seven", "eight",
  "nine", "ten", "eleven", "twelve", "thirteen", "fourteen", "fifteen",
  "sixteen", "seventeen", "eighteen", "nineteen",
];
const TENS = ["", "", "twenty", "thirty", "forty", "fifty"];

/** 0..59 in words: 45 → "forty-five". */
function numWord(n: number): string {
  if (n < 20) return ONES[n] ?? String(n);
  const t = Math.floor(n / 10);
  const o = n % 10;
  const tens = TENS[t] ?? String(t * 10);
  return o ? `${tens}-${ONES[o]}` : tens;
}

const ORDINALS: Record<number, string> = {
  1: "first", 2: "second", 3: "third", 4: "fourth", 5: "fifth", 6: "sixth",
  7: "seventh", 8: "eighth", 9: "ninth", 10: "tenth", 11: "eleventh",
  12: "twelfth", 13: "thirteenth", 14: "fourteenth", 15: "fifteenth",
  16: "sixteenth", 17: "seventeenth", 18: "eighteenth", 19: "nineteenth",
  20: "twentieth", 30: "thirtieth",
};

/** 1..31 as an ordinal in words: 21 → "twenty-first". */
function ordinalWord(n: number): string {
  if (ORDINALS[n]) return ORDINALS[n] as string;
  const t = Math.floor(n / 10);
  const o = n % 10;
  const tens = TENS[t] ?? "";
  const ord = ORDINALS[o] ?? numWord(o);
  return `${tens}-${ord}`;
}

const MONTHS = [
  "January", "February", "March", "April", "May", "June", "July", "August",
  "September", "October", "November", "December",
];

/** Which part of day a 12-hour time falls in, for "in the morning" etc. */
function dayPart(meridiem: string, hour12: number): string {
  if (meridiem.toUpperCase() === "AM") return "in the morning";
  const h24 = hour12 === 12 ? 12 : hour12 + 12;
  if (h24 < 17) return "in the afternoon";
  if (h24 < 21) return "in the evening";
  return "at night";
}

/** "9:00 AM" → "nine o'clock in the morning"; "12:30 PM" → "twelve thirty in the afternoon". */
function spokenClock(hour12: number, minute: number, meridiem: string): string {
  const h = ONES[hour12] ?? String(hour12);
  const part = dayPart(meridiem, hour12);
  if (minute === 0) return `${h} o'clock ${part}`;
  if (minute < 10) return `${h} oh ${numWord(minute)} ${part}`;
  return `${h} ${numWord(minute)} ${part}`;
}

/** Spell out every "H:MM AM/PM" in the text, and read "–" ranges as "to". */
export function speakTimes(text: string): string {
  return (
    text
      // Range separators FIRST, before spelling introduces hyphenated words
      // like "forty-five" (whose hyphen must NOT become "to"). En/em dashes are
      // always ranges; a plain hyphen only when surrounded by spaces.
      .replace(/\s*[–—]\s*/g, " to ")
      .replace(/\s+-\s+/g, " to ")
      .replace(/(\d{1,2}):(\d{2})\s*(AM|PM)/gi, (_m, h, mm, mer) =>
        spokenClock(Number(h), Number(mm), String(mer)),
      )
  );
}

/** An ISO date ("2026-10-21") → "October twenty-first" (no year — said daily). */
export function spokenDate(isoDate: string): string {
  const m = /^(\d{4})-(\d{2})-(\d{2})/.exec(isoDate);
  if (!m) return isoDate;
  const month = MONTHS[Number(m[2]) - 1] ?? "";
  const day = ordinalWord(Number(m[3]));
  return `${month} ${day}`.trim();
}
