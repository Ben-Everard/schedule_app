# Local House AI

A local-first system that keeps Mom (who has Alzheimer's) oriented to her day. She sees a clear "Today" view on her Android phone (home screen widget + full app), and later hears the same information as a daily audio update in a rotating family member's voice, on her phone or the Nest Wifi speakers at home.

## People who use this

- **Mom** — the primary viewer. Read-only. Everything she sees must be calm, plain, accurate, and large.
- **Dad** — lives with her, on-site caregiver. Adds, cancels, and moves events; approves content; controls what Mom sees. His controls must be one tap, never fiddly.
- **Family** (Ben, siblings) — remote. Add events and (later) voice notes; content goes through approval.
- **Ben** — builds and maintains it remotely over Tailscale. Dad must never have to act as sysadmin.

## Non-negotiable principles

1. **Local first.** The hub (mini PC in the house) is the source of truth, in SQLite. The house keeps working if the internet drops. Network calls are limited to Google Calendar polling, FCM wake pings, and (later) MemWal sync.
2. **Nothing Mom sees is unconfirmed AI output.** What she sees is rendered from confirmed structured fields through deterministic templates. AI may *propose* field values from messy input (voice, text), but a person confirms before anything reaches her. Any future AI phrasing must pass a fact-checker that verifies every time, name, place, and number against confirmed fields, else fall back to the template.
3. **One source, one version.** The hub builds a single `DayView` object per day with a monotonically increasing `version`. The widget, app, Google Calendar write-back, and (later) audio all derive from it. Any change bumps the version. Clients never show content from an older version once they know a newer one exists.
4. **Audience filtering.** Every event has an `audience` (`mom`, `household`, `dad_only`) and per-field `showToMom` flags. `DayView` for Mom must only contain what she is allowed to see. Filter on the server, never in the client.
5. **Empty means hidden.** If a field is empty, it doesn't render. Never guess or fill gaps.
6. **Wake pings carry no content.** FCM messages contain only `{ "type": "refresh", "version": N }`. No schedule details leave the house through Google.
7. **Gentle wording.** Cancelled or moved items never imply a reason. No exclamation marks, no urgency, no guilt.

## Repo layout

```
/schema    zod schemas (source of truth) → OpenAPI spec → generated Dart client
/core      TypeScript (Node) hub service: API, SQLite, day builder, calendar sync, FCM
/app       Flutter Android app: Mom's view, Dad's controls, home_widget + native Kotlin widget
/worker    Python worker (milestone 2+): Whisper, TTS/voice cloning, Chromecast, AI extraction
/docs      Design notes
```

## Milestone 1 scope (build this first)

**In scope**
- `/schema`: all types below, OpenAPI generation, Dart client generation.
- `/core`: SQLite storage, CRUD API for events/places/people/nudges, the day builder, Google Calendar polling (read), versioning, FCM refresh pings, Dad's cancel/move actions.
- `/app`: Mom's Today screen, event detail screen, Android home screen widget (text only), place photo full-screen view, FCM handling, morning prefetch + offline cache. A simple Dad mode (separate login/profile) with event list, confirm, cancel/move, and nudge "done/later".

**Out of scope for now**
- All audio, TTS, voice cloning, casting
- Whisper and any LLM features
- MemWal sync
- Google Calendar write-back (read-only polling for now)
- Family voice notes and approval queue

## Data model (sketch; refine in /schema)

```ts
Person {
  id, displayName,            // "Dad", "Sarah"
  relationToMom,              // "your husband", "your daughter"
  photo?: AssetRef,
  role: "mom" | "dad" | "family" | "admin"
}

Place {
  id,
  name,                       // the ONE agreed name, e.g. "the guest room"
  locationDescription?,       // "upstairs, second door on the left"
  photo?: AssetRef,           // current photo; updating it updates all events
  photoUpdatedAt?
}

Event {
  id, source: "manual" | "google_calendar", externalId?,
  status: "pending_confirmation" | "confirmed" | "cancelled" | "moved",
  cancelDisplay?: "hide" | "show_as_moved",   // chosen by Dad when cancelling
  audience: "mom" | "household" | "dad_only",

  title,                      // plain language: "Doctor visit with Dr. Patel"
  start, end?,                // stored UTC; render in configured IANA timezone
  getReadyAt?, leaveAt?, expectedReturnAt?,
  driverId?: PersonRef,
  attendeeIds: PersonRef[],
  placeId?: PlaceRef,
  reason?,                    // e.g. "A regular checkup"
  bring?: string[],           // ["your glasses", "your purse"]
  reassurance?,               // one line answering her likely worry
  photo?: AssetRef,

  showToMom: Partial<Record<FieldName, boolean>>,  // per-field visibility
  confirmedBy?: PersonRef, confirmedAt?,
  updatedAt
}

Nudge {
  id, targetPersonId,         // usually Dad, not Mom
  at, text,                   // "Good time to show Mom the guest room"
  relatedEventId?,
  status: "scheduled" | "sent" | "done" | "snoozed" | "dismissed"
}

DayView {                     // what Mom's clients render; built server-side
  date, version, generatedAt,
  dayName, dateLabel,         // "Tuesday", "October 6, 2026"
  partOfDay: "morning" | "afternoon" | "evening" | "night",
  now?: EventSummary,
  next?: EventSummary,
  sections: { partOfDay, items: EventSummary[] }[],
  // EventSummary includes: id, sentence, state ("done" | "now" | "upcoming" | "moved")
  details: Record<EventId, EventDetail>  // only Mom-visible fields, pre-rendered lines
}
```

## Day builder rules

- Only `confirmed` events, plus `moved`/`cancelled` events whose `cancelDisplay` is `show_as_moved` (rendered as "X is moving to another day").
- Only Mom-visible audience and fields.
- Group by part of day using configurable boundaries (default: morning < 12:00, afternoon < 17:00, evening < 21:00).
- Past events get state `done`; exactly one `now` item if applicable; `next` is the next upcoming item.
- All sentences come from templates in `/core/src/templates`. Templates are plain, warm, short, and never invent content.
- Pure function: `buildDayView(events, places, people, now, config) → DayView`. No I/O, no clock reads inside. This makes it fully unit-testable with fixed clocks.
- Any mutation (API write, calendar sync change, cancel/move) triggers rebuild → version bump → FCM refresh ping.

## Calendar sync

- Poll Google Calendar every few minutes (configurable). No public webhooks.
- Imported events land as `pending_confirmation` so Dad/Ben can add plain-language title, fields, and visibility before Mom sees them.
- If an external event is deleted or changed, update the linked event and rebuild.

## Flutter app notes

- Packages: `home_widget` (data bridge to the native widget), `firebase_messaging`, `workmanager` (morning prefetch), generated API client.
- The home screen widget layout is native Kotlin (Glance). Large sizing (~4×4). Tapping opens the full Today screen.
- Android throttles widget refresh: on FCM ping → fetch `DayView` → update widget. Also schedule exact alarms at each event's start/end so `now`/`done` states flip on time even without a ping.
- Cache the latest `DayView` locally; render from cache when the hub is unreachable.
- Report the current `version` back to the hub after each refresh, so the hub can flag stale clients.
- Mom UI: day name is the largest element, then date, then part of day. High contrast, big touch targets, no scrolling in the widget, nothing that looks like an error or alert.

## Engineering conventions

- TypeScript strict mode; Node LTS; SQLite via a typed query layer (e.g. Drizzle).
- Store times in UTC; the house timezone is a config value (IANA name).
- Unit tests required for the day builder and templates, including edge cases: no events, all events done, cancelled-hidden vs show-as-moved, events spanning part-of-day boundaries, empty optional fields.
- No secrets in the repo. Config via env file on the hub.
- Remote access via Tailscale only; do not expose ports publicly.
