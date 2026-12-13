import { z } from "./zod.js";

/**
 * Part-of-day boundaries, as minutes-of-day in the house timezone. An event at
 * or after `evening` (and before the next day) is "evening"; anything that does
 * not fall in morning/afternoon/evening is "night".
 *
 * Defaults match CLAUDE.md: morning < 12:00, afternoon < 17:00, evening < 21:00.
 */
export const DayBoundaries = z
  .object({
    morningStart: z.number().int().min(0).max(1439).default(0), // 00:00
    afternoonStart: z.number().int().min(0).max(1439).default(12 * 60), // 12:00
    eveningStart: z.number().int().min(0).max(1439).default(17 * 60), // 17:00
    nightStart: z.number().int().min(0).max(1439).default(21 * 60), // 21:00
  })
  .openapi("DayBoundaries");

/**
 * Everything the pure day builder needs besides the data itself. `version` is
 * supplied per build by the hub (it bumps on every mutation); the builder just
 * stamps it onto the resulting DayView.
 */
export const DayBuilderConfig = z
  .object({
    timeZone: z.string().default("America/New_York"), // IANA name
    locale: z.string().default("en-US"),
    boundaries: DayBoundaries.default({}),
    version: z.number().int().nonnegative().default(1),
  })
  .openapi("DayBuilderConfig");

export type DayBoundaries = z.infer<typeof DayBoundaries>;
export type DayBuilderConfig = z.infer<typeof DayBuilderConfig>;
