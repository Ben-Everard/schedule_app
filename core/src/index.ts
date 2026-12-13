export { buildDayView, renderEventDetail } from "./dayBuilder.js";
export { buildDailySpeech } from "./audio/dailyScript.js";
export * as templates from "./templates/index.js";
export * as time from "./time.js";

export * as dbSchema from "./db/schema.js";
export { openDb, type DB, type OpenedDb } from "./db/client.js";
export { runMigrations, MIGRATIONS_FOLDER } from "./db/migrate.js";
export { makeRepository, type Repository } from "./db/repository.js";

export { makeVersionStore, type VersionStore } from "./service/versionStore.js";
export {
  makeDayService,
  type DayService,
  type DayServiceDeps,
  type MutationResult,
} from "./service/dayService.js";

export { makeCommands, type Commands, type CommandsDeps } from "./api/commands.js";
export { createApp, type AppDeps } from "./api/server.js";

export {
  planCalendarSync,
  applyCalendarSync,
  applySyncActions,
  type CalendarSource,
  type ExternalEvent,
  type SyncAction,
} from "./calendar/sync.js";
export { googleCalendarSource, type GoogleSourceOptions } from "./calendar/googleSource.js";
export {
  startCalendarPolling,
  type CalendarPoller,
  type CalendarPollerDeps,
} from "./calendar/poller.js";

export { EventProposal, type EventExtractor } from "./extract/types.js";
export { resolveWhen, type ResolvedWhen } from "./extract/dates.js";
export { ollamaExtractor, type OllamaOptions } from "./extract/ollamaExtractor.js";
export {
  proposeEvent,
  type ProposeDeps,
  type ProposeResult,
} from "./extract/propose.js";
