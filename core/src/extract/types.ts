import { z } from "@local-house/schema";

/**
 * What the AI proposes from messy input — the "fuzzy" fields only. The actual
 * date/time is resolved deterministically (see dates.ts), never trusted to the
 * model. Everything here is a proposal: a person confirms before Mom sees it.
 */
export const EventProposal = z
  .object({
    title: z.string().min(1),
    place: z.string().nullish(),
    people: z.array(z.string()).default([]),
    reason: z.string().nullish(),
    reassurance: z.string().nullish(),
    // Time PHRASES (not resolved dates). The model identifies which phrase is
    // which and normalizes AM/PM from context; chrono does the date math. Each
    // should include the day word so it resolves on its own, e.g. "Tuesday 6:00 PM".
    startText: z.string().nullish(),
    endText: z.string().nullish(),
    leaveText: z.string().nullish(),
    // Number of days the plan spans (e.g. "for a week" -> 7). We compute the end
    // date from start + durationDays. Counting words to a number is fine for the
    // model; the date arithmetic stays deterministic.
    durationDays: z.number().int().positive().nullish(),
  })
  .openapi("EventProposal");

export type EventProposal = z.infer<typeof EventProposal>;

/** Swappable extraction backend (Ollama impl, fake in tests). */
export interface EventExtractor {
  extract(input: { text: string }): Promise<EventProposal>;
}
