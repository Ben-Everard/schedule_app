import { afterEach, beforeEach, describe, expect, it } from "vitest";
import { openDb, type OpenedDb } from "../src/db/client.js";
import { runMigrations } from "../src/db/migrate.js";
import { makeRepository } from "../src/db/repository.js";
import { makeVersionStore } from "../src/service/versionStore.js";
import { makeDayService } from "../src/service/dayService.js";
import { makeCommands } from "../src/api/commands.js";
import { createApp } from "../src/api/server.js";

const NOW = new Date("2026-10-06T13:00:00.000Z"); // 9:00 AM EDT, Tuesday

let opened: OpenedDb;
let app: ReturnType<typeof createApp>;

beforeEach(() => {
  opened = openDb(":memory:");
  runMigrations(opened.db);
  const repo = makeRepository(opened.db);
  const service = makeDayService({
    repo,
    version: makeVersionStore(opened.db),
    clock: () => NOW,
    transaction: (fn) => opened.db.transaction(fn),
    config: { timeZone: "America/New_York" },
  });
  let seq = 0;
  const commands = makeCommands({
    service,
    repo,
    clock: () => NOW,
    genId: () => `id-${++seq}`,
  });
  app = createApp({ repo, service, commands });
});

afterEach(() => opened.close());

interface Call {
  status: number;
  version: string | null;
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  body: any;
}

async function call(method: string, path: string, body?: unknown): Promise<Call> {
  const res = await app.request(path, {
    method,
    headers: body === undefined ? {} : { "content-type": "application/json" },
    body: body === undefined ? undefined : JSON.stringify(body),
  });
  const text = await res.text();
  return {
    status: res.status,
    version: res.headers.get("x-hub-version"),
    body: text ? JSON.parse(text) : undefined,
  };
}

describe("api — health & versioning", () => {
  it("reports health and the current version header", async () => {
    const res = await call("GET", "/health");
    expect(res.status).toBe(200);
    expect(res.body).toEqual({ ok: true });
    expect(res.version).toBe("0");
  });
});

describe("api — people CRUD", () => {
  it("creates, reads, updates, and deletes a person, bumping the version", async () => {
    const create = await call("POST", "/people", { displayName: "Dad", role: "dad" });
    expect(create.status).toBe(201);
    expect(create.body).toMatchObject({ id: "id-1", displayName: "Dad", role: "dad" });
    expect(create.version).toBe("1");

    expect((await call("GET", "/people")).body).toEqual([create.body]);
    expect((await call("GET", "/people/id-1")).body).toEqual(create.body);

    const patch = await call("PATCH", "/people/id-1", { displayName: "Daddy" });
    expect(patch.body.displayName).toBe("Daddy");
    expect(patch.version).toBe("2");

    expect((await call("DELETE", "/people/id-1")).status).toBe(204);
    expect((await call("GET", "/people/id-1")).status).toBe(404);
  });

  it("rejects invalid input with 400", async () => {
    const res = await call("POST", "/people", { role: "dad" }); // missing displayName
    expect(res.status).toBe(400);
    expect(res.body.error).toBe("invalid_input");
  });

  it("returns 404 for an unknown id", async () => {
    expect((await call("GET", "/people/nope")).status).toBe(404);
  });
});

describe("api — event lifecycle feeds the DayView", () => {
  async function seedEvent() {
    await call("POST", "/people", { displayName: "Dad", role: "dad" }); // id-1
    await call("POST", "/places", { name: "the clinic" }); // id-2
    return call("POST", "/events", {
      audience: "mom",
      title: "Doctor visit",
      start: "2026-10-06T14:00:00.000Z", // 10:00 AM EDT
      driverId: "id-1",
      placeId: "id-2",
      showToMom: { start: true },
    }); // event id-3
  }

  it("creates events as pending (hidden from Mom) until confirmed", async () => {
    const created = await seedEvent();
    expect(created.status).toBe(201);
    expect(created.body.status).toBe("pending_confirmation");

    const before = await call("GET", "/dayview");
    expect(before.body.sections).toEqual([]); // pending events are not shown

    await call("POST", "/events/id-3/confirm");

    const after = await call("GET", "/dayview");
    expect(
      after.body.sections.flatMap((s: { items: { id: string }[] }) =>
        s.items.map((i) => i.id),
      ),
    ).toEqual(["id-3"]);
    expect(after.body.next?.id).toBe("id-3");
  });

  it("cancels an event as 'moving to another day'", async () => {
    await seedEvent();
    await call("POST", "/events/id-3/confirm");
    await call("POST", "/events/id-3/cancel", { cancelDisplay: "show_as_moved" });

    const view = await call("GET", "/dayview");
    const item = view.body.sections[0].items[0];
    expect(item.state).toBe("moved");
    expect(item.sentence).toBe("Doctor visit is moving to another day.");
  });

  it("moves an event to a new time", async () => {
    await seedEvent();
    const res = await call("POST", "/events/id-3/move", {
      start: "2026-10-06T19:00:00.000Z", // 3:00 PM EDT
    });
    expect(res.body.start).toBe("2026-10-06T19:00:00.000Z");
  });
});

describe("api — nudge actions & client ack", () => {
  it("marks a nudge done and later", async () => {
    await call("POST", "/people", { displayName: "Dad", role: "dad" }); // id-1
    await call("POST", "/nudges", {
      targetPersonId: "id-1",
      at: "2026-10-06T13:00:00.000Z",
      text: "Good time to show Mom the guest room",
      status: "scheduled",
    }); // id-2

    expect((await call("POST", "/nudges/id-2/done")).body.status).toBe("done");
    expect((await call("POST", "/nudges/id-2/later")).body.status).toBe("snoozed");
  });

  it("accepts a client version ack", async () => {
    const res = await call("POST", "/clients/ack", { date: "2026-10-06", version: 0 });
    expect(res.status).toBe(204);
  });
});
