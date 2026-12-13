import { DayBuilderConfig, z, type DayView } from "@local-house/schema";
import { buildDayView } from "../dayBuilder.js";
import type { Repository } from "../db/repository.js";
import type { VersionStore } from "./versionStore.js";

export interface DayServiceDeps {
  repo: Repository;
  version: VersionStore;
  /** Day builder config (timezone, boundaries, locale). Defaults applied via zod. */
  config?: z.input<typeof DayBuilderConfig>;
  /** Clock seam — overridden in tests. Defaults to the real clock. */
  clock?: () => Date;
  /**
   * Called after a mutation commits, with the new version. The FCM refresh ping
   * ({ type: "refresh", version }) hangs off this later; defaults to a no-op.
   */
  notify?: (version: number) => void;
  /**
   * Transaction wrapper so a mutation + its version bump commit atomically.
   * In production pass `(fn) => db.transaction(fn)`; defaults to running inline.
   */
  transaction?: <T>(fn: () => T) => T;
}

export interface MutationResult<T> {
  result: T;
  version: number;
}

export interface DayService {
  getVersion(): number;
  /** The resolved day-builder config (timezone, locale, boundaries). */
  readonly config: DayBuilderConfig;
  /** Build Mom's DayView fresh, stamped with the current version. */
  getDayView(now?: Date): DayView;
  /**
   * Run a mutation against the repository, then bump the version and notify.
   * The bump is skipped if the mutation throws (so no spurious version change).
   */
  applyChange<T>(mutate: (repo: Repository) => T): MutationResult<T>;
}

export function makeDayService(deps: DayServiceDeps): DayService {
  const config = DayBuilderConfig.parse(deps.config ?? {});
  const clock = deps.clock ?? (() => new Date());
  const notify = deps.notify ?? (() => {});
  const runTx = deps.transaction ?? ((fn) => fn());

  function getDayView(now: Date = clock()): DayView {
    const cfg = { ...config, version: deps.version.current() };
    return buildDayView(
      deps.repo.events.list(),
      deps.repo.places.list(),
      deps.repo.people.list(),
      now,
      cfg,
    );
  }

  function applyChange<T>(mutate: (repo: Repository) => T): MutationResult<T> {
    const out = runTx(() => {
      const result = mutate(deps.repo);
      const version = deps.version.bump();
      return { result, version };
    });
    // Fire the refresh ping only after the write has committed.
    notify(out.version);
    return out;
  }

  return {
    getVersion: () => deps.version.current(),
    config,
    getDayView,
    applyChange,
  };
}
