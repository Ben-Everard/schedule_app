import { applyCalendarSync, type CalendarSource } from "./sync.js";
import type { Repository } from "../db/repository.js";
import type { DayService } from "../service/dayService.js";

export interface CalendarPollerDeps {
  service: DayService;
  repo: Repository;
  source: CalendarSource;
  intervalMs: number;
  clock?: () => Date;
  onSync?: (actionCount: number) => void;
  onError?: (error: unknown) => void;
}

export interface CalendarPoller {
  stop: () => void;
  /** Run one sync now (also used for an immediate first pass). */
  syncOnce: () => Promise<void>;
}

/**
 * Poll the calendar source on an interval. The first sync runs immediately.
 * Errors are reported (default: logged) and never crash the loop — the house
 * keeps working if Google is unreachable.
 */
export function startCalendarPolling(deps: CalendarPollerDeps): CalendarPoller {
  const onError = deps.onError ?? ((e) => console.error("[calendar] sync failed:", e));

  const syncOnce = async () => {
    try {
      const count = await applyCalendarSync({
        service: deps.service,
        repo: deps.repo,
        source: deps.source,
        clock: deps.clock,
      });
      deps.onSync?.(count);
    } catch (error) {
      onError(error);
    }
  };

  void syncOnce();
  const handle = setInterval(() => void syncOnce(), deps.intervalMs);
  handle.unref?.();

  return { stop: () => clearInterval(handle), syncOnce };
}
