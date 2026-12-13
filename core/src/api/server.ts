import { Hono } from "hono";
import type { Context } from "hono";
import { z } from "@local-house/schema";
import type {
  EventId,
  NudgeId,
  PersonId,
  PlaceId,
} from "@local-house/schema";
import type { Repository } from "../db/repository.js";
import type { DayService } from "../service/dayService.js";
import { renderEventDetail } from "../dayBuilder.js";
import { buildDailySpeech, buildEventSpeech } from "../audio/dailyScript.js";
import type { AudioCache } from "../audio/audioCache.js";
import { proposeEvent } from "../extract/propose.js";
import type { EventExtractor } from "../extract/types.js";
import {
  CancelInput,
  EventCreate,
  EventUpdate,
  MoveInput,
  NudgeCreate,
  NudgeUpdate,
  PersonCreate,
  PersonUpdate,
  PlaceCreate,
  PlaceUpdate,
  makeCommands,
  type Commands,
} from "./commands.js";

export interface AppDeps {
  repo: Repository;
  service: DayService;
  commands?: Commands;
  /** Optional local-AI assisted entry. When absent, /events/propose is 503. */
  assistant?: {
    extractor: EventExtractor;
    timeZone: string;
    clock?: () => Date;
  };
  /** Optional TTS audio cache (backed by the local worker). Absent → /audio/* 503. */
  audio?: AudioCache;
}

const notFound = (c: Context) => c.json({ error: "not_found" }, 404);
const invalid = (c: Context, message: string) =>
  c.json({ error: "invalid_input", message }, 400);

/** Read a JSON body and validate it, or respond 400. */
async function parseBody<T extends z.ZodTypeAny>(
  c: Context,
  schema: T,
): Promise<{ ok: true; data: z.infer<T> } | { ok: false; res: Response }> {
  const raw = await c.req.json().catch(() => undefined);
  const result = schema.safeParse(raw);
  if (!result.success) return { ok: false, res: invalid(c, result.error.message) };
  return { ok: true, data: result.data };
}

interface CrudOps<TCreate extends z.ZodTypeAny, TUpdate extends z.ZodTypeAny> {
  path: string;
  idParam: string;
  createSchema: TCreate;
  updateSchema: TUpdate;
  list: () => unknown[];
  get: (id: string) => unknown | undefined;
  create: (input: z.infer<TCreate>) => unknown;
  update: (id: string, patch: z.infer<TUpdate>) => unknown | undefined;
  remove: (id: string) => boolean;
}

function registerCrud<TC extends z.ZodTypeAny, TU extends z.ZodTypeAny>(
  app: Hono,
  ops: CrudOps<TC, TU>,
): void {
  const itemPath = `${ops.path}/:${ops.idParam}`;

  app.get(ops.path, (c) => c.json(ops.list()));

  app.get(itemPath, (c) => {
    const item = ops.get(c.req.param(ops.idParam) ?? "");
    return item ? c.json(item) : notFound(c);
  });

  app.post(ops.path, async (c) => {
    const body = await parseBody(c, ops.createSchema);
    if (!body.ok) return body.res;
    return c.json(ops.create(body.data), 201);
  });

  app.patch(itemPath, async (c) => {
    const body = await parseBody(c, ops.updateSchema);
    if (!body.ok) return body.res;
    const item = ops.update(c.req.param(ops.idParam) ?? "", body.data);
    return item ? c.json(item) : notFound(c);
  });

  app.delete(itemPath, (c) =>
    ops.remove(c.req.param(ops.idParam) ?? "") ? c.body(null, 204) : notFound(c),
  );
}

export function createApp(deps: AppDeps): Hono {
  const { repo, service } = deps;
  const commands = deps.commands ?? makeCommands({ service, repo });
  const app = new Hono();

  // Every response carries the hub's current version, so clients can detect
  // staleness cheaply (the FCM ping carries the same number).
  app.use("*", async (c, next) => {
    await next();
    c.header("X-Hub-Version", String(service.getVersion()));
  });

  app.get("/health", (c) => c.json({ ok: true }));

  // ---- DayView (what Mom's clients render) --------------------------------
  app.get("/dayview", (c) => c.json(service.getDayView()));

  // ---- Daily audio update (read in a family member's cloned voice) --------
  // The script is built from the DayView's confirmed sentences; the TTS worker
  // only voices it. Text endpoint is handy for debugging what will be spoken.
  app.get("/audio/today/script", (c) =>
    c.text(buildDailySpeech(service.getDayView())),
  );

  // Serve a script's WAV from the audio cache (synthesized ahead of time on
  // every change; a miss synthesizes on demand). 503 if no worker configured.
  async function synthesize(c: Context, script: string) {
    const audio = deps.audio;
    if (!audio) return c.json({ error: "tts_unavailable" }, 503);
    try {
      const buf = await audio.get(script);
      return new Response(buf, {
        status: 200,
        headers: { "content-type": "audio/wav" },
      });
    } catch (e) {
      return c.json({ error: "tts_unreachable", message: String(e) }, 502);
    }
  }

  app.get("/audio/today", (c) => synthesize(c, buildDailySpeech(service.getDayView())));

  // Audio for a single event (Mom taps one item to hear just that one).
  app.get("/audio/event/:eventId/script", (c) => {
    const script = buildEventSpeech(service.getDayView(), c.req.param("eventId"));
    if (script === undefined) return c.json({ error: "not_found" }, 404);
    return c.text(script);
  });

  app.get("/audio/event/:eventId", (c) => {
    const script = buildEventSpeech(service.getDayView(), c.req.param("eventId"));
    if (script === undefined) return c.json({ error: "not_found" }, 404);
    return synthesize(c, script);
  });

  // ---- Resource CRUD ------------------------------------------------------
  registerCrud(app, {
    path: "/people",
    idParam: "personId",
    createSchema: PersonCreate,
    updateSchema: PersonUpdate,
    list: () => repo.people.list(),
    get: (id) => repo.people.get(id as PersonId),
    create: (input) => commands.people.create(input),
    update: (id, patch) => commands.people.update(id as PersonId, patch),
    remove: (id) => commands.people.remove(id as PersonId),
  });

  registerCrud(app, {
    path: "/places",
    idParam: "placeId",
    createSchema: PlaceCreate,
    updateSchema: PlaceUpdate,
    list: () => repo.places.list(),
    get: (id) => repo.places.get(id as PlaceId),
    create: (input) => commands.places.create(input),
    update: (id, patch) => commands.places.update(id as PlaceId, patch),
    remove: (id) => commands.places.remove(id as PlaceId),
  });

  registerCrud(app, {
    path: "/events",
    idParam: "eventId",
    createSchema: EventCreate,
    updateSchema: EventUpdate,
    list: () => repo.events.list(),
    get: (id) => repo.events.get(id as EventId),
    create: (input) => commands.events.create(input),
    update: (id, patch) => commands.events.update(id as EventId, patch),
    remove: (id) => commands.events.remove(id as EventId),
  });

  registerCrud(app, {
    path: "/nudges",
    idParam: "nudgeId",
    createSchema: NudgeCreate,
    updateSchema: NudgeUpdate,
    list: () => repo.nudges.list(),
    get: (id) => repo.nudges.get(id as NudgeId),
    create: (input) => commands.nudges.create(input),
    update: (id, patch) => commands.nudges.update(id as NudgeId, patch),
    remove: (id) => commands.nudges.remove(id as NudgeId),
  });

  // ---- Dad's event actions ------------------------------------------------
  app.post("/events/:eventId/confirm", async (c) => {
    const body = await parseBody(
      c,
      z.object({ confirmedBy: z.string().optional() }).optional(),
    );
    if (!body.ok) return body.res;
    const by = body.data?.confirmedBy as PersonId | undefined;
    const event = commands.events.confirm(c.req.param("eventId") as EventId, by);
    return event ? c.json(event) : notFound(c);
  });

  app.post("/events/:eventId/cancel", async (c) => {
    const body = await parseBody(c, CancelInput);
    if (!body.ok) return body.res;
    const event = commands.events.cancel(
      c.req.param("eventId") as EventId,
      body.data.cancelDisplay,
    );
    return event ? c.json(event) : notFound(c);
  });

  app.post("/events/:eventId/move", async (c) => {
    const body = await parseBody(c, MoveInput);
    if (!body.ok) return body.res;
    const event = commands.events.move(
      c.req.param("eventId") as EventId,
      body.data.start,
      body.data.end,
    );
    return event ? c.json(event) : notFound(c);
  });

  // ---- Preview how Mom would see an event's detail (any date) -------------
  app.get("/events/:eventId/mom-preview", (c) => {
    const event = repo.events.get(c.req.param("eventId") as EventId);
    if (!event) return notFound(c);
    if (event.audience === "dad_only") {
      return c.json({ visible: false });
    }
    const detail = renderEventDetail(
      event,
      repo.places.list(),
      repo.people.list(),
      service.config,
    );
    return c.json({ visible: true, detail });
  });

  // ---- Assisted entry: text -> AI proposal -> pending event ---------------
  app.post("/events/propose", async (c) => {
    const assistant = deps.assistant;
    if (!assistant) {
      return c.json({ error: "assistant_unavailable" }, 503);
    }
    const body = await parseBody(c, z.object({ text: z.string().min(1) }));
    if (!body.ok) return body.res;
    try {
      const result = await proposeEvent(
        {
          extractor: assistant.extractor,
          service,
          timeZone: assistant.timeZone,
          clock: assistant.clock,
        },
        body.data.text,
      );
      if (!result.ok) {
        return c.json({ error: "no_time", proposal: result.proposal }, 422);
      }
      return c.json({ event: result.event, proposal: result.proposal }, 201);
    } catch (e) {
      return c.json({ error: "extraction_failed", message: String(e) }, 502);
    }
  });

  // ---- Nudge actions ------------------------------------------------------
  app.post("/nudges/:nudgeId/done", (c) => {
    const nudge = commands.nudges.setStatus(c.req.param("nudgeId") as NudgeId, "done");
    return nudge ? c.json(nudge) : notFound(c);
  });

  app.post("/nudges/:nudgeId/later", (c) => {
    const nudge = commands.nudges.setStatus(
      c.req.param("nudgeId") as NudgeId,
      "snoozed",
    );
    return nudge ? c.json(nudge) : notFound(c);
  });

  // ---- Client version ack -------------------------------------------------
  app.post("/clients/ack", async (c) => {
    const body = await parseBody(
      c,
      z.object({ date: z.string(), version: z.number().int().nonnegative() }),
    );
    if (!body.ok) return body.res;
    commands.clientAck(body.data.date, body.data.version);
    return c.body(null, 204);
  });

  return app;
}
