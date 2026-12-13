import { createHash } from "node:crypto";

/**
 * Synthesize-once cache for TTS audio.
 *
 * Audio is keyed by the exact script text, so identical scripts reuse one WAV.
 * `prewarm` renders the day's audio ahead of time (triggered on every content
 * change) so a tap on Play returns instantly instead of waiting on the model.
 * `get` serves a cached WAV, or synthesizes on a miss (with in-flight dedup so
 * a concurrent prewarm + tap don't synthesize the same script twice).
 */
export interface AudioCache {
  /** Cached WAV bytes for a script, synthesizing on a miss. */
  get(script: string): Promise<Uint8Array>;
  /**
   * Ensure every given script is cached (fire-and-forget), and drop any cached
   * entries not in this set so stale days/events don't accumulate.
   */
  prewarm(scripts: string[]): void;
}

export interface AudioCacheDeps {
  workerUrl: string;
  /** Per-request synthesis timeout. */
  timeoutMs?: number;
  /** Max cached WAVs (a safety cap; prewarm already prunes to the current set). */
  maxEntries?: number;
}

export function makeAudioCache(deps: AudioCacheDeps): AudioCache {
  const timeoutMs = deps.timeoutMs ?? 120_000;
  const maxEntries = deps.maxEntries ?? 64;
  const cache = new Map<string, Uint8Array>();
  const inFlight = new Map<string, Promise<Uint8Array>>();

  const keyOf = (script: string) =>
    createHash("sha256").update(script).digest("hex");

  async function synthesize(script: string): Promise<Uint8Array> {
    const controller = new AbortController();
    const timer = setTimeout(() => controller.abort(), timeoutMs);
    try {
      const res = await fetch(`${deps.workerUrl}/tts`, {
        method: "POST",
        headers: { "content-type": "application/json" },
        body: JSON.stringify({ text: script }),
        signal: controller.signal,
      });
      if (!res.ok) {
        throw new Error(`tts worker ${res.status}: ${await res.text()}`);
      }
      return new Uint8Array(await res.arrayBuffer());
    } finally {
      clearTimeout(timer);
    }
  }

  function load(script: string): Promise<Uint8Array> {
    const key = keyOf(script);
    const cached = cache.get(key);
    if (cached) return Promise.resolve(cached);

    const pending = inFlight.get(key);
    if (pending) return pending;

    const promise = synthesize(script)
      .then((buf) => {
        cache.set(key, buf);
        // Simple size cap: drop oldest insertions beyond the limit.
        while (cache.size > maxEntries) {
          const oldest = cache.keys().next().value;
          if (oldest === undefined) break;
          cache.delete(oldest);
        }
        return buf;
      })
      .finally(() => {
        inFlight.delete(key);
      });
    inFlight.set(key, promise);
    return promise;
  }

  return {
    get: (script) => load(script),

    prewarm(scripts) {
      const keep = new Set(scripts.map(keyOf));
      // Drop audio for scripts no longer current (yesterday's day, removed events).
      for (const key of [...cache.keys()]) {
        if (!keep.has(key)) cache.delete(key);
      }
      // Render anything not already cached, ONE AT A TIME. The worker holds a
      // single model and serializes generation, so firing these concurrently
      // just stacks long requests (and can trip per-request timeouts). Errors
      // are swallowed — Play will synthesize on demand and surface them then.
      void (async () => {
        for (const script of scripts) {
          try {
            await load(script);
          } catch {
            // ignore; on-demand Play will retry/report
          }
        }
      })();
    },
  };
}
