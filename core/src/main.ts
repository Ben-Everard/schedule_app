import { serve } from "@hono/node-server";
import { openDb } from "./db/client.js";
import { runMigrations } from "./db/migrate.js";
import { makeRepository } from "./db/repository.js";
import { makeVersionStore } from "./service/versionStore.js";
import { makeDayService } from "./service/dayService.js";
import { createApp } from "./api/server.js";
import { googleCalendarSource } from "./calendar/googleSource.js";
import { startCalendarPolling } from "./calendar/poller.js";
import { ollamaExtractor } from "./extract/ollamaExtractor.js";
import { makeAudioCache } from "./audio/audioCache.js";
import { buildDailySpeech, buildEventSpeech } from "./audio/dailyScript.js";

/**
 * Hub entry point. Config comes from the environment (no secrets in the repo).
 *
 * HOST defaults to 0.0.0.0 so the app is reachable over Tailscale and the LAN;
 * the port must NOT be forwarded publicly (principle: Tailscale only).
 */
const dbPath = process.env.DB_PATH ?? "data/local-house.db";
const timeZone = process.env.HOUSE_TZ ?? "America/New_York";
const host = process.env.HOST ?? "0.0.0.0";
const port = Number(process.env.PORT ?? 8080);

const opened = openDb(dbPath);
runMigrations(opened.db);

const repo = makeRepository(opened.db);
const version = makeVersionStore(opened.db);

// Local TTS worker (daily audio in a cloned voice). Enable by setting WORKER_URL.
// Audio is cached + pre-warmed so Play is instant.
const workerUrl = process.env.WORKER_URL;
const audio = workerUrl ? makeAudioCache({ workerUrl }) : undefined;
console.log(
  audio ? `[audio] TTS worker at ${workerUrl}` : "[audio] no TTS worker configured",
);

// Re-render the day's audio (whole-day + each Mom-visible event) whenever
// content changes, so the WAVs are ready before anyone taps Play.
function prewarmAudio() {
  if (!audio) return;
  const view = service.getDayView();
  const scripts = [buildDailySpeech(view)];
  for (const id of Object.keys(view.details)) {
    const s = buildEventSpeech(view, id);
    if (s) scripts.push(s);
  }
  audio.prewarm(scripts);
}

const service = makeDayService({
  repo,
  version,
  config: { timeZone },
  transaction: (fn) => opened.db.transaction(fn),
  // After every committed mutation: (FCM refresh ping later) + refresh audio.
  notify: () => prewarmAudio(),
});

// Local-AI assisted entry (Ollama). Points at a local model; nothing leaves the
// house. Disable by setting OLLAMA_MODEL="" .
const ollamaModel = process.env.OLLAMA_MODEL ?? "gemma2:9b";
const assistant = ollamaModel
  ? {
      extractor: ollamaExtractor({
        baseUrl: process.env.OLLAMA_URL,
        model: ollamaModel,
      }),
      timeZone,
    }
  : undefined;
console.log(
  assistant
    ? `[assistant] enabled (Ollama model: ${ollamaModel})`
    : "[assistant] disabled",
);

const app = createApp({ repo, service, assistant, audio });

// Google Calendar read-only import (optional; enabled when configured).
const calendarId = process.env.CALENDAR_ID;
const saKeyFile =
  process.env.GOOGLE_SA_KEYFILE ?? process.env.GOOGLE_APPLICATION_CREDENTIALS;
if (calendarId && saKeyFile) {
  const pollMs = Number(process.env.CALENDAR_POLL_MS ?? 5 * 60_000);
  startCalendarPolling({
    service,
    repo,
    source: googleCalendarSource({ calendarId, keyFile: saKeyFile, timeZone }),
    intervalMs: pollMs,
    onSync: (n) => {
      if (n > 0) console.log(`[calendar] imported/updated ${n} event(s)`);
    },
  });
  console.log(`[calendar] polling ${calendarId} every ${pollMs}ms`);
} else {
  console.log(
    "[calendar] not configured (set CALENDAR_ID and GOOGLE_SA_KEYFILE to enable)",
  );
}

serve({ fetch: app.fetch, hostname: host, port }, (info) => {
  console.log(`Local House hub listening on http://${host}:${info.port}`);
  // Pre-render today's audio at startup so the first Play is instant.
  prewarmAudio();
});
