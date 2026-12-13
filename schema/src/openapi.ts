import {
  OpenAPIRegistry,
  OpenApiGeneratorV31,
} from "@asteasolutions/zod-to-openapi";
import { z } from "./zod.js";

import {
  Audience,
  CancelDisplay,
  EventId,
  IsoDate,
} from "./common.js";
import { Person } from "./person.js";
import { Place } from "./place.js";
import { Event, ShowToMom } from "./event.js";
import { Nudge } from "./nudge.js";
import {
  DaySection,
  DayView,
  EventDetail,
  EventSummary,
} from "./dayview.js";

const registry = new OpenAPIRegistry();

// ---- Components -----------------------------------------------------------
// Register every named wire schema so it becomes a reusable #/components/schemas
// ref. DayBuilderConfig/DayBoundaries are intentionally excluded: they are
// server-internal to the day builder, not part of the API contract.
const components: Record<string, z.ZodTypeAny> = {
  Person,
  Place,
  Event,
  ShowToMom,
  Nudge,
  EventSummary,
  EventDetail,
  DaySection,
  DayView,
};
for (const [name, schema] of Object.entries(components)) {
  registry.register(name, schema);
}

const Error = registry.register(
  "Error",
  z
    .object({
      error: z.string(),
      message: z.string().optional(),
    })
    .openapi("Error"),
);

// ---- Reusable request bodies for mutations --------------------------------
// Create/update payloads omit server-managed fields.
const EventInput = registry.register(
  "EventInput",
  Event.omit({ id: true, updatedAt: true }).partial({
    source: true,
    status: true,
    attendeeIds: true,
    showToMom: true,
  }).openapi("EventInput"),
);

const CancelInput = registry.register(
  "CancelInput",
  z
    .object({ cancelDisplay: CancelDisplay })
    .openapi("CancelInput"),
);

const MoveInput = registry.register(
  "MoveInput",
  z
    .object({
      start: Event.shape.start,
      end: Event.shape.end,
    })
    .openapi("MoveInput"),
);

// ---- Path helpers ---------------------------------------------------------
const jsonContent = (schema: z.ZodTypeAny) => ({
  content: { "application/json": { schema } },
});

const idParam = (name: string) =>
  z.object({ [name]: z.string().min(1) });

function crud(opts: {
  tag: string;
  path: string; // collection path, e.g. "/people"
  idName: string;
  item: z.ZodTypeAny;
  input: z.ZodTypeAny;
}) {
  const { tag, path, idName, item, input } = opts;
  const itemPath = `${path}/{${idName}}`;

  registry.registerPath({
    method: "get",
    path,
    tags: [tag],
    summary: `List ${tag}`,
    responses: {
      200: { description: "OK", ...jsonContent(z.array(item)) },
    },
  });

  registry.registerPath({
    method: "post",
    path,
    tags: [tag],
    summary: `Create a ${tag} item`,
    request: { body: jsonContent(input) },
    responses: {
      201: { description: "Created", ...jsonContent(item) },
      400: { description: "Invalid input", ...jsonContent(Error) },
    },
  });

  registry.registerPath({
    method: "get",
    path: itemPath,
    tags: [tag],
    summary: `Get one ${tag} item`,
    request: { params: idParam(idName) },
    responses: {
      200: { description: "OK", ...jsonContent(item) },
      404: { description: "Not found", ...jsonContent(Error) },
    },
  });

  registry.registerPath({
    method: "patch",
    path: itemPath,
    tags: [tag],
    summary: `Update a ${tag} item`,
    request: { params: idParam(idName), body: jsonContent(input) },
    responses: {
      200: { description: "Updated", ...jsonContent(item) },
      404: { description: "Not found", ...jsonContent(Error) },
    },
  });

  registry.registerPath({
    method: "delete",
    path: itemPath,
    tags: [tag],
    summary: `Delete a ${tag} item`,
    request: { params: idParam(idName) },
    responses: {
      204: { description: "Deleted" },
      404: { description: "Not found", ...jsonContent(Error) },
    },
  });
}

// ---- Resource CRUD --------------------------------------------------------
crud({ tag: "people", path: "/people", idName: "personId", item: Person, input: Person.omit({ id: true }) });
crud({ tag: "places", path: "/places", idName: "placeId", item: Place, input: Place.omit({ id: true }) });
crud({ tag: "events", path: "/events", idName: "eventId", item: Event, input: EventInput });
crud({ tag: "nudges", path: "/nudges", idName: "nudgeId", item: Nudge, input: Nudge.omit({ id: true }) });

// ---- Dad's event actions --------------------------------------------------
registry.registerPath({
  method: "post",
  path: "/events/{eventId}/confirm",
  tags: ["events"],
  summary: "Confirm a pending event so Mom can see it",
  request: { params: idParam("eventId") },
  responses: { 200: { description: "Confirmed", ...jsonContent(Event) } },
});

registry.registerPath({
  method: "post",
  path: "/events/{eventId}/cancel",
  tags: ["events"],
  summary: "Cancel an event (hide, or show as moving to another day)",
  request: { params: idParam("eventId"), body: jsonContent(CancelInput) },
  responses: { 200: { description: "Cancelled", ...jsonContent(Event) } },
});

registry.registerPath({
  method: "post",
  path: "/events/{eventId}/move",
  tags: ["events"],
  summary: "Move an event to a new time",
  request: { params: idParam("eventId"), body: jsonContent(MoveInput) },
  responses: { 200: { description: "Moved", ...jsonContent(Event) } },
});

// ---- Nudge actions --------------------------------------------------------
registry.registerPath({
  method: "post",
  path: "/nudges/{nudgeId}/done",
  tags: ["nudges"],
  summary: "Mark a nudge done",
  request: { params: idParam("nudgeId") },
  responses: { 200: { description: "OK", ...jsonContent(Nudge) } },
});

registry.registerPath({
  method: "post",
  path: "/nudges/{nudgeId}/later",
  tags: ["nudges"],
  summary: "Snooze a nudge",
  request: { params: idParam("nudgeId") },
  responses: { 200: { description: "OK", ...jsonContent(Nudge) } },
});

// ---- DayView (what Mom's clients render) ----------------------------------
registry.registerPath({
  method: "get",
  path: "/dayview",
  tags: ["dayview"],
  summary: "Get the current DayView for Mom (audience-filtered, versioned)",
  request: {
    query: z.object({
      date: IsoDate.optional().openapi({ description: "Defaults to today in the house timezone." }),
    }),
  },
  responses: {
    200: { description: "OK", ...jsonContent(DayView) },
  },
});

registry.registerPath({
  method: "post",
  path: "/clients/ack",
  tags: ["clients"],
  summary: "A client reports the DayView version it has rendered",
  request: {
    body: jsonContent(
      z.object({ date: IsoDate, version: z.number().int().nonnegative() }),
    ),
  },
  responses: { 204: { description: "Recorded" } },
});

export function buildOpenApiDocument() {
  const generator = new OpenApiGeneratorV31(registry.definitions);
  return generator.generateDocument({
    openapi: "3.1.0",
    info: {
      title: "Local House AI — Hub API",
      version: "0.1.0",
      description:
        "Local-first hub API. Source of truth is SQLite on the hub; reached over Tailscale only.",
    },
    servers: [{ url: "http://hub.local:8080", description: "Hub (via Tailscale)" }],
  });
}

// Reference these so unused-import linting stays honest about intent.
export const _referenced = { Audience, EventId };
