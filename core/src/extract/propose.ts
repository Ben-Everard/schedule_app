import { randomUUID } from "node:crypto";
import { DateTime } from "luxon";
import { Event, type Audience, type ShowToMom } from "@local-house/schema";
import type { DayService } from "../service/dayService.js";
import { resolveWhen } from "./dates.js";
import type { EventExtractor, EventProposal } from "./types.js";

export interface ProposeDeps {
  extractor: EventExtractor;
  service: DayService;
  timeZone: string;
  clock?: () => Date;
  genId?: () => string;
  /** Audience for proposed events until Dad sets the real one on approval. */
  audienceDefault?: Audience;
}

export type ProposeResult =
  | { ok: true; event: Event; proposal: EventProposal }
  | { ok: false; reason: "no_time"; proposal: EventProposal };

/**
 * Turn messy text into a PENDING event: the model proposes the fuzzy fields,
 * chrono resolves the time deterministically, and the result lands as
 * `pending_confirmation` for Dad to review. Nothing here reaches Mom directly.
 *
 * If no time can be found, nothing is created — the caller should ask for one.
 */
export async function proposeEvent(
  deps: ProposeDeps,
  text: string,
): Promise<ProposeResult> {
  const now = deps.clock?.() ?? new Date();
  const genId = deps.genId ?? (() => randomUUID());

  const proposal = await deps.extractor.extract({ text });
  const tz = deps.timeZone;

  // Resolve the start from the model's start phrase; fall back to scanning the
  // whole message if the model didn't isolate one.
  const startPhrase = proposal.startText?.trim();
  const whenStart = startPhrase
    ? resolveWhen(startPhrase, now, tz)
    : resolveWhen(text, now, tz);

  if (!whenStart.start) {
    return { ok: false, reason: "no_time", proposal };
  }

  // Leave time: resolve its own phrase (the model echoes the day + AM/PM).
  const leavePhrase = proposal.leaveText?.trim();
  const leaveAt = leavePhrase ? resolveWhen(leavePhrase, now, tz).start : undefined;

  // If the start had no explicit clock time (date-only guess) but we do have a
  // leave time, use the leave time as the provisional start — far better than a
  // noon default. Dad adjusts the exact time on approval.
  const start =
    !whenStart.startHasTime && leaveAt ? leaveAt : whenStart.start;

  // End: an explicit end phrase, else a parsed range end, else start + duration.
  let end = whenStart.end;
  const endPhrase = proposal.endText?.trim();
  if (!end && endPhrase) {
    end = resolveWhen(endPhrase, now, tz).start;
  }
  if (!end && proposal.durationDays && proposal.durationDays > 0) {
    end =
      DateTime.fromISO(start, { zone: tz })
        .plus({ days: proposal.durationDays })
        .toUTC()
        .toISO() ?? undefined;
  }

  // Proposed events default to showing their main fields to Mom, so confirming
  // yields a useful view. Dad can change visibility (and everything else) on edit.
  const showToMom: ShowToMom = { start: true };
  if (end) showToMom.end = true;
  if (leaveAt) showToMom.leaveAt = true;
  if (proposal.reason) showToMom.reason = true;
  if (proposal.reassurance) showToMom.reassurance = true;

  const event = Event.parse({
    id: genId(),
    source: "manual",
    status: "pending_confirmation",
    audience: deps.audienceDefault ?? "household",
    title: proposal.title,
    start,
    end,
    leaveAt,
    reason: proposal.reason ?? undefined,
    reassurance: proposal.reassurance ?? undefined,
    showToMom,
    updatedAt: now.toISOString(),
  });

  deps.service.applyChange((repo) => repo.events.upsert(event));
  return { ok: true, event, proposal };
}
