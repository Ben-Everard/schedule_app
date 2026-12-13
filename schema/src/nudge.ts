import { z } from "./zod.js";
import { EventId, IsoDateTime, NudgeId, NudgeStatus, PersonRef } from "./common.js";

export const Nudge = z
  .object({
    id: NudgeId,
    targetPersonId: PersonRef, // usually Dad, not Mom
    at: IsoDateTime,
    text: z.string().min(1), // "Good time to show Mom the guest room"
    relatedEventId: EventId.optional(),
    status: NudgeStatus,
  })
  .openapi("Nudge");

export type Nudge = z.infer<typeof Nudge>;
