import { randomUUID } from "node:crypto";
import { Event, type EventId } from "@local-house/schema";
import type { Repository } from "../db/repository.js";
import type { DayService } from "../service/dayService.js";

/**
 * A calendar event normalized from whatever source (Google, ICS, a fake in
 * tests). Times are UTC ISO strings. Cancelled/removed events are expressed by
 * their absence from a fetch (see planCalendarSync).
 */
export interface ExternalEvent {
  externalId: string;
  title: string;
  start: string; // UTC ISO
  end?: string; // UTC ISO
  updatedAt?: string;
}

export interface CalendarSource {
  fetchEvents(opts: { timeMin: Date; timeMax: Date }): Promise<ExternalEvent[]>;
}

export type SyncAction =
  | { kind: "create"; event: Event }
  | { kind: "update"; event: Event }
  | { kind: "cancel"; event: Event } // confirmed event whose source vanished
  | { kind: "delete"; id: EventId };

export interface PlanCtx {
  genId?: () => string;
  nowIso?: () => string;
}

const normEnd = (v: string | undefined) => v ?? "";

/**
 * Pure. Diff the freshly-fetched external events against what the hub already
 * imported, and return the actions needed. No I/O, no clock reads.
 *
 * Rules:
 * - A new external event → create as `pending_confirmation` (Dad approves before
 *   Mom sees it). Audience defaults to `household`; Dad sets the real audience and
 *   per-field visibility on approval.
 * - A changed external event → update start/end; also update the title only while
 *   the event is still pending (never clobber Dad's wording after approval).
 * - An external event that disappeared → delete it if still pending, otherwise
 *   cancel it (hidden from Mom; Dad can change how it shows).
 * - Only events with source "google_calendar" and an externalId are considered.
 */
export function planCalendarSync(
  external: ExternalEvent[],
  existing: Event[],
  ctx: PlanCtx = {},
): SyncAction[] {
  const genId = ctx.genId ?? (() => randomUUID());
  const nowIso = ctx.nowIso ?? (() => new Date().toISOString());

  const linked = new Map<string, Event>();
  for (const e of existing) {
    if (e.source === "google_calendar" && e.externalId) {
      linked.set(e.externalId, e);
    }
  }
  const fetchedIds = new Set(external.map((e) => e.externalId));
  const actions: SyncAction[] = [];

  for (const ext of external) {
    const current = linked.get(ext.externalId);

    if (!current) {
      actions.push({
        kind: "create",
        event: Event.parse({
          id: genId(),
          source: "google_calendar",
          externalId: ext.externalId,
          status: "pending_confirmation",
          audience: "household",
          title: ext.title,
          start: ext.start,
          end: ext.end,
          updatedAt: nowIso(),
        }),
      });
      continue;
    }

    const timeChanged =
      ext.start !== current.start || normEnd(ext.end) !== normEnd(current.end);
    const isPending = current.status === "pending_confirmation";
    const titleChanged = isPending && ext.title !== current.title;

    if (timeChanged || titleChanged) {
      actions.push({
        kind: "update",
        event: Event.parse({
          ...current,
          title: isPending ? ext.title : current.title,
          start: ext.start,
          end: ext.end,
          updatedAt: nowIso(),
        }),
      });
    }
  }

  for (const [externalId, current] of linked) {
    if (fetchedIds.has(externalId)) continue;
    if (current.status === "pending_confirmation") {
      actions.push({ kind: "delete", id: current.id });
    } else {
      actions.push({
        kind: "cancel",
        event: Event.parse({
          ...current,
          status: "cancelled",
          cancelDisplay: "hide",
          updatedAt: nowIso(),
        }),
      });
    }
  }

  return actions;
}

/** Apply planned actions to the repository (used inside a single applyChange). */
export function applySyncActions(repo: Repository, actions: SyncAction[]): void {
  for (const action of actions) {
    if (action.kind === "delete") {
      repo.events.remove(action.id);
    } else {
      repo.events.upsert(action.event);
    }
  }
}

export interface CalendarSyncDeps {
  service: DayService;
  repo: Repository;
  source: CalendarSource;
  clock?: () => Date;
  windowPastDays?: number;
  windowFutureDays?: number;
}

/**
 * Fetch from the source, diff against the repo, and apply any changes in one
 * transaction (one version bump + notify per poll that changed something).
 * Returns the number of actions applied.
 */
export async function applyCalendarSync(deps: CalendarSyncDeps): Promise<number> {
  const clock = deps.clock ?? (() => new Date());
  const now = clock();
  const timeMin = new Date(now.getTime() - (deps.windowPastDays ?? 1) * 86400_000);
  const timeMax = new Date(
    now.getTime() + (deps.windowFutureDays ?? 30) * 86400_000,
  );

  const external = await deps.source.fetchEvents({ timeMin, timeMax });
  const existing = deps.repo.events.list();
  const actions = planCalendarSync(external, existing, {
    nowIso: () => now.toISOString(),
  });

  if (actions.length === 0) return 0;
  deps.service.applyChange((repo) => applySyncActions(repo, actions));
  return actions.length;
}
