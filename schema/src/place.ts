import { z } from "./zod.js";
import { AssetRef, IsoDateTime, PlaceId } from "./common.js";

export const Place = z
  .object({
    id: PlaceId,
    name: z.string().min(1), // the ONE agreed name, e.g. "the guest room"
    locationDescription: z.string().optional(), // "upstairs, second door on the left"
    photo: AssetRef.optional(), // updating it updates all events
    photoUpdatedAt: IsoDateTime.optional(),
  })
  .openapi("Place");

export type Place = z.infer<typeof Place>;
