# Local House AI — Roadmap & Tracker

Status tracker for the build. Kept in-repo and updated as work lands.

Legend: `[x]` done · `[~]` in progress · `[ ]` not started

---

## Milestone 1 — "Usable at home" (MVP)

Goal: Mom sees an accurate, calm Today view; Dad can manage it with one tap;
events flow in from the calendar he already uses.

### Done
- [x] `/schema` — all types as zod, OpenAPI 3.1 spec generated, branded ids.
- [x] `/schema` — generated Dart client (`app/hub_api`, dart-dio).
- [x] `/core` — SQLite storage (Drizzle + better-sqlite3, WAL), mappers, repository.
- [x] `/core` — pure `buildDayView` + templates (Eastern tz), full unit tests.
- [x] `/core` — day service: global version counter, DayView built-on-read, `applyChange`.
- [x] `/core` — HTTP API (Hono): CRUD, confirm/cancel/move, nudge done/later, `/dayview`, `/clients/ack`.
- [x] `/app` — Mom's Today screen (calm, large, audience-filtered from hub).
- [x] `/app` — Event detail screen (Mom-visible pre-rendered fields).
- [x] `/app` — Dad mode: all events, confirm / move / cancel.
- [x] `/app` — Auto-refresh via version polling (FCM stand-in).

### Core (hub) — remaining
- [x] **Google Calendar polling (read-only)** — import as `pending_confirmation`; service-account source, pure diff planner + poller, tested. *Needs live Google setup to run (service account + share calendar + env vars).*
- [ ] FCM refresh pings — make the `notify` seam actually push `{type:"refresh",version}` (needs Firebase project + service account).
- [ ] `/clients/ack` storage — record per-client version to flag stale clients (currently no-op).
- [ ] Config/env hardening — env file + `.env.example`, secrets convention, tz/boundaries flow through everywhere.

### App (Flutter) — remaining
- [~] **Android home-screen widget** — native Kotlin `AppWidgetProvider` + RemoteViews (chose this over Glance: simpler, less fragile in a Flutter app), ~4×4, text-only, taps into Today. App pushes DayView lines via `home_widget` (`lib/widget/home_widget_sync.dart`), refreshed whenever the app has a fresh DayView. Builds + runs. **Remaining:** background refresh (needs FCM ping / `workmanager`) — today it only updates while the app is open.
- [ ] FCM handling in-app (`firebase_messaging`) → on ping, fetch DayView, update widget.
- [ ] Offline cache — cache last DayView, render from cache when hub unreachable.
- [ ] Morning prefetch (`workmanager`).
- [ ] Report version back to `/clients/ack` after each refresh.
- [ ] Exact alarms at event start/end so now/done flip on time without a ping.
- [ ] Place photo full-screen view (currently inline only).
- [ ] Nudges in Dad mode (done/later endpoints exist; no UI).
- [x] **Caregiver controls gate (PIN) + per-device role** — controls (approve/cancel/edit) are behind a 4-digit PIN (salted hash in Keystore-backed secure storage via `flutter_secure_storage`; `lib/auth/`). Per-device "This is Mom's phone" flag hides the gear entirely on her phone; a quiet long-press on the day header is the escape-hatch entry (and the only door on Mom's phone). Change-PIN + device-role switching live in the controls' overflow menu. *This gates the app UI only — see hub-side API auth below.*
- [ ] **Hub-side API auth** — the PIN gates the app UI, not the hub; anything on the Tailscale network can call the API directly. Add real API auth (token/per-caregiver) as a later hardening step. Current boundary is Tailscale-only network access.
- [ ] Dad-mode times in house timezone (uses device tz now).

### Cross-cutting / ops
- [ ] **Test deployment (Linode hub + AI on Ben's Mac via Tailscale)** — runbook in `docs/TEST_DEPLOY.md`. Testing-only, fake data only; cheap Linode runs the hub, the Mac does TTS/Ollama over the tailnet. Collapses to in-house local when ready for Mom.
- [ ] Run hub as a managed service on the mini PC (launchd/systemd), Tailscale-only.
- [ ] More app tests (only one trivial widget test today).
- [ ] Optional: contract test (server routes ↔ generated spec).

---

## Milestone 2 — Assisted event entry (started early, by request)

Goal: Dad or remote family enter events in plain language (typed first, spoken
later); AI proposes structured fields; a person approves before anything reaches
Mom. Upholds principle #2: **nothing Mom sees is unconfirmed AI output.**

**Framing:** VOICE is the intended primary/front-door entry. TYPED text is a
fallback + dev/testing tool — not the first thing people are nudged toward. Keep
typed-entry investment minimal; pour the polish into voice.

- [~] **Text entry → AI field extraction** — WORKING prototype. Local Ollama (gemma2:9b, schema-constrained) proposes fuzzy fields; chrono-node resolves the time; `POST /events/propose` creates a pending event. Minimal in-app **test** capture built (Dad mode → "Add by sentence (test)", raw dio). **Hybrid time handling done:** model extracts start/leave/end *phrases* (normalizing AM/PM from context) + chrono resolves them; `leaveAt` persisted; no start time → falls back to the leave time (not noon); **`durationDays` → computed end date** (e.g. trip "for a week"); proposed events default `showToMom` to show their time. Follow-ups: persist place→Place / people→Person links (only title/start/end/leaveAt/reason persist now), keep raw input, title tuning. Voice is the real UX to build.
- [~] **Approval queue** — reuses `pending_confirmation` + Dad's Confirm, plus a full **Edit** screen (title, start, end, description, audience) and a **Preview** button (server-rendered "how Mom sees it", `GET /events/:id/mom-preview`, any date). Extraction now fills a fuller `reason` (description) + `reassurance`, shown to Mom by default. Follow-up: show raw input alongside; per-field Mom-visibility toggles; multi-day events visible across the span (today-only now).
- [ ] **Fact-checker** — any AI-proposed field validated against confirmed data; fall back to templates; never surface unverified text.
- [ ] Approval UI in Dad mode (review card: raw input vs proposed fields, edit, approve/reject).
- [~] **Voice entry** — Dad's "Add an event" screen now has a mic (device speech-to-text via `speech_to_text`): speak the plan → transcript fills the sentence → same `/events/propose` → pending path. Mic button + listening state + permissions (RECORD_AUDIO, recognizer `<queries>`) done. **Local-first caveat:** Android's device recognizer usually transcribes via Google's cloud. **Upgrade to fully-local:** record audio → Whisper in `/worker` → transcript (tracked below).
- [ ] **Fully-local STT** — Whisper in `/worker` so voice entry never leaves the house (replaces device STT's cloud hop). Record in-app → POST audio → worker transcribes → `/events/propose`.
- [ ] `/worker` (Python) service scaffold for the AI pieces.

**Benched (idea, not scheduled):**
- [ ] **Shared family line → plan intake** (Linq) — a phone number the hub owns; family (or Mom, out loud) texts/iMessages a plan → hub feeds it to `/events/propose` → pending for Dad to approve. Linq (linqapp.com) is a clean iMessage/RCS/SMS intake API for this. **Trade-off to decide first:** it's a cloud hop — message text passes through Linq's infra on the way to the house, which touches the local-first / "nothing leaves the house" rule. Benched 2026-10-27 pending that call + voice entry landing first.
  - *Explicitly NOT doing:* passively monitoring the texts/calls Mom receives to report to Dad. Records the other party without consent (all-party-consent/wiretap laws), and shifts the app from helping Mom to surveilling her. Linq can't do it anyway (it's a send/receive-through-our-own-number API, not access to her existing messages/calls).

**Motivating use case (Ben):** Mom is on a call with friends making plans. Instead
of typing while on the phone, she (or anyone) speaks the plan; the system
transcribes → AI extracts the event → it lands **pending** for Dad to review and
approve. The general capability — **speech → structured event → calendar (pending)** —
should be usable by everyone, not just Mom. This is the north star for the voice
path; the typed path is the first step toward it.

> Note: AI extraction, voice, and the approval queue are Milestone 2 in `CLAUDE.md`.
> We're pulling the text + approval path forward on purpose; voice/Whisper comes
> after the typed path works end-to-end.

---

## Milestone 3 — Daily audio in a family member's cloned voice (STARTED)

Local-first, no cloud (Ben's choice 2026-10-09). Mom hears the day read aloud in a
family member's voice; nothing leaves the house.

- [x] `/worker` (Python) TTS service — **Chatterbox** (Resemble AI) zero-shot cloning behind `POST /tts {text} → wav`; FastAPI. Switched from XTTS-v2 after a listening test (XTTS sounded computerized; Chatterbox clearly more natural). XTTS kept as fallback (`app_xtts.py`). *Runs on-device (Apple MPS); nothing leaves the machine.*
- [x] **Voice chosen & tuned (2026-10-20):** Ben recorded clips, A/B'd engines + settings with `test_chatterbox.py`; winner = `voices/clip11.wav`, exaggeration 0.45, cfg_weight 0.50. Verified end-to-end (POST text → WAV) and holds the voice over a full-length readout.
- [x] `core/src/audio/dailyScript.ts` — spoken script from the DayView's templated sentences (confirmed only); tested.
- [x] Hub `GET /audio/today` (+ `/audio/today/script`) → script → worker → WAV (503 until `WORKER_URL` set).
- [x] **App "Play today" + per-event audio** — shared `just_audio` player (one at a time); big "Play today" on Today screen → `GET /audio/today`; "Play this" on each event detail → `GET /audio/event/:id`. Audio fetched as bytes via dio (long synth tolerant). Hub: added `/audio/event/:id` (+`/script`) via new `buildEventSpeech` (same confirmed, Mom-visible fields; pure).
- [x] **Audio cache + pre-warm** — `core/src/audio/audioCache.ts` synthesizes once per script (sha256 key, in-flight dedup, prunes stale). Pre-warms the day's + each event's audio on startup and on every change (via `service.notify`), so Play is instant. Worker now outputs **16-bit PCM WAV** (was 32-bit float → silent on Android).
- [ ] Ben: keep the worker running on the hub (launchd) + wire `WORKER_URL` into the hub env.
- [ ] Rotating family voices (one reference clip per person); later: macOS Personal Voice / F5-TTS options.

## Later (Milestone 3+ / explicitly deferred)
- [ ] Chromecast / Nest speaker casting of the daily audio.
- [ ] MemWal sync.
- [ ] Google Calendar **write-back**.
- [ ] Family voice notes.

---

## Current focus
1. Google Calendar read-only import → `pending_confirmation`.
2. Assisted event entry: text → AI extraction → approval queue → confirmed.
