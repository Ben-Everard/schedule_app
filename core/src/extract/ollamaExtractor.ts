import { EventProposal, type EventExtractor } from "./types.js";

export interface OllamaOptions {
  baseUrl?: string; // default http://127.0.0.1:11434
  model: string; // e.g. "gemma2:9b"
  timeoutMs?: number;
}

const SYSTEM = [
  "You extract calendar event details from a short message.",
  "Return the event's title (short, plain, no date or time in it),",
  "the place if clearly mentioned, the names of people mentioned,",
  "a 'reason': a warm, plain description written TO Mom in the second person",
  "('you'), two to four short sentences. Keep the concrete details the message",
  "gives — who is going, where, how she gets there, and how long — so she is not",
  "left with questions. Do NOT add anything not in the message, and do not repeat",
  "the exact clock time (that is shown separately). Keep it calm, never anxious.",
  "a 'reassurance': a single calming line ONLY if the message implies a worry",
  "(e.g. 'It is a direct flight, so no changing planes.'). Null if none is needed.",
  "",
  "For times, identify the phrases and NORMALIZE them (do not compute dates):",
  "- startText: when the event starts. Include the day and a clock time with AM or PM,",
  "  e.g. 'Tuesday 6:00 PM'. If no start time is stated but one is reasonable from",
  "  context (e.g. a leave time), give your best guess. Leave empty only if truly unclear.",
  "- leaveText: when to leave or be ready, if mentioned, same format e.g. 'Tuesday 5:45 PM'.",
  "- endText: when it ends, if mentioned, same format.",
  "Always include the day word in each time phrase so it stands alone.",
  "Use AM/PM that fits the context.",
  "- durationDays: if the plan spans multiple days (e.g. 'for a week', 'three days',",
  "  'the weekend'), the number of days as an integer (a week = 7, a weekend = 2).",
  "  Otherwise null.",
  "Do not invent facts; leave a field empty if not stated.",
].join(" ");

// JSON schema Ollama constrains the output to (structured outputs).
const FORMAT = {
  type: "object",
  properties: {
    title: { type: "string" },
    place: { type: ["string", "null"] },
    people: { type: "array", items: { type: "string" } },
    reason: { type: ["string", "null"] },
    reassurance: { type: ["string", "null"] },
    startText: { type: ["string", "null"] },
    endText: { type: ["string", "null"] },
    leaveText: { type: ["string", "null"] },
    durationDays: { type: ["integer", "null"] },
  },
  required: ["title"],
} as const;

/**
 * Local-only extractor backed by Ollama. The schema-constrained `format` keeps
 * even small models producing valid JSON. Nothing leaves the house.
 */
export function ollamaExtractor(opts: OllamaOptions): EventExtractor {
  const baseUrl = opts.baseUrl ?? "http://127.0.0.1:11434";

  return {
    async extract({ text }) {
      const controller = new AbortController();
      const timer = setTimeout(() => controller.abort(), opts.timeoutMs ?? 30_000);
      try {
        const res = await fetch(`${baseUrl}/api/chat`, {
          method: "POST",
          headers: { "content-type": "application/json" },
          body: JSON.stringify({
            model: opts.model,
            stream: false,
            format: FORMAT,
            options: { temperature: 0 },
            messages: [
              { role: "system", content: SYSTEM },
              { role: "user", content: text },
            ],
          }),
          signal: controller.signal,
        });
        if (!res.ok) {
          throw new Error(`Ollama responded ${res.status}: ${await res.text()}`);
        }
        const data = (await res.json()) as { message?: { content?: string } };
        const content = data.message?.content ?? "";
        return EventProposal.parse(JSON.parse(content));
      } finally {
        clearTimeout(timer);
      }
    },
  };
}
