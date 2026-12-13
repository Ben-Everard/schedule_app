import { z } from "./zod.js";
import { AssetRef, PersonId, Role } from "./common.js";

export const Person = z
  .object({
    id: PersonId,
    displayName: z.string().min(1), // "Dad", "Sarah"
    relationToMom: z.string().optional(), // "your husband", "your daughter"
    photo: AssetRef.optional(),
    role: Role,
  })
  .openapi("Person");

export type Person = z.infer<typeof Person>;
