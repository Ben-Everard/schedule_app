import { auth, calendar } from "@googleapis/calendar";
import { DateTime } from "luxon";
import type { CalendarSource, ExternalEvent } from "./sync.js";

export interface GoogleSourceOptions {
  calendarId: string;
  /** Path to the service-account JSON key (shared calendar read access). */
  keyFile?: string;
  /** Or the parsed service-account credentials object. */
  credentials?: Record<string, unknown>;
  /** House timezone, used to place all-day events on the right local day. */
  timeZone: string;
}

const READONLY = "https://www.googleapis.com/auth/calendar.readonly";

/**
 * Read-only Google Calendar source via a service account. Share the calendar
 * with the service account's email; no OAuth/token refresh. Recurring events are
 * expanded to concrete instances (singleEvents).
 */
export function googleCalendarSource(opts: GoogleSourceOptions): CalendarSource {
  const googleAuth = new auth.GoogleAuth({
    scopes: [READONLY],
    keyFile: opts.keyFile,
    credentials: opts.credentials as never,
  });
  const api = calendar({ version: "v3", auth: googleAuth });

  return {
    async fetchEvents({ timeMin, timeMax }) {
      const items: ExternalEvent[] = [];
      let pageToken: string | undefined;

      do {
        const res = await api.events.list({
          calendarId: opts.calendarId,
          timeMin: timeMin.toISOString(),
          timeMax: timeMax.toISOString(),
          singleEvents: true,
          orderBy: "startTime",
          showDeleted: false,
          maxResults: 2500,
          pageToken,
        });

        for (const e of res.data.items ?? []) {
          if (!e.id || e.status === "cancelled") continue;

          const startIso = resolveStart(e.start, opts.timeZone);
          if (!startIso) continue;
          const endIso = e.end?.dateTime
            ? new Date(e.end.dateTime).toISOString()
            : undefined;

          items.push({
            externalId: e.id,
            title: e.summary?.trim() || "(untitled)",
            start: startIso,
            end: endIso,
            updatedAt: e.updated ?? undefined,
          });
        }

        pageToken = res.data.nextPageToken ?? undefined;
      } while (pageToken);

      return items;
    },
  };
}

/** Timed events use dateTime; all-day events (date only) land at local noon. */
function resolveStart(
  start: { dateTime?: string | null; date?: string | null } | undefined,
  timeZone: string,
): string | undefined {
  if (start?.dateTime) return new Date(start.dateTime).toISOString();
  if (start?.date) {
    const dt = DateTime.fromISO(start.date, { zone: timeZone }).set({ hour: 12 });
    return dt.toUTC().toISO() ?? undefined;
  }
  return undefined;
}
