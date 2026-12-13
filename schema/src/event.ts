import { z } from "./zod.js";
import {
  AssetRef,
  Audience,
  CancelDisplay,
  EventId,
  EventSource,
  EventStatus,
  FieldName,
  IsoDateTime,
  PersonRef,
  PlaceRef,
} from "./common.js";

/** Per-field visibility map. A missing or false entry hides the field from Mom. */
export const ShowToMom = z
  .record(FieldName, z.boolean())
  .openapi("ShowToMom", {
    description:
      "Per-field visibility for Mom. Absent or false means the field is hidden.",
  });

export const Event = z
  .object({
    id: EventId,
    source: EventSource,
    externalId: z.string().optional(),
    status: EventStatus,
    cancelDisplay: CancelDisplay.optional(),
    audience: Audience,

    title: z.string().min(1), // "Doctor visit with Dr. Patel"
    start: IsoDateTime,
    end: IsoDateTime.optional(),
    getReadyAt: IsoDateTime.optional(),
    leaveAt: IsoDateTime.optional(),
    expectedReturnAt: IsoDateTime.optional(),

    driverId: PersonRef.optional(),
    attendeeIds: z.array(PersonRef).default([]),
    placeId: PlaceRef.optional(),

    reason: z.string().optional(), // "A regular checkup"
    bring: z.array(z.string()).optional(), // ["your glasses", "your purse"]
    reassurance: z.string().optional(), // one line answering her likely worry
    photo: AssetRef.optional(),

    showToMom: ShowToMom.default({}),

    confirmedBy: PersonRef.optional(),
    confirmedAt: IsoDateTime.optional(),
    updatedAt: IsoDateTime,
  })
  .openapi("Event");

export type Event = z.infer<typeof Event>;
export type ShowToMom = z.infer<typeof ShowToMom>;
