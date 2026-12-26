// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import assert from "node:assert/strict";
import test from "node:test";

import "fake-indexeddb/auto";
for (const name of ["native-browser/constants.js", "native-browser/schemas.js", "native-browser/schema-validator.js",
  "native-browser/codec.js", "lib/uuid.js", "lib/db.js", "lib/blocks.js", "lib/segment.js", "lib/hosts.js", "lib/gate.js",
  "lib/native_outbox.js", "lib/env.js", "lib/safari_port.js"]) {
  await import(new URL("../extension/" + name, import.meta.url));
}
await import(new URL("../extension/lib/truncation_notices.js", import.meta.url));
await import(new URL("../extension/lib/site_rules.js", import.meta.url));
await import(new URL("../extension/lib/native_port.js", import.meta.url));

const SafariPort = globalThis.SolstoneSafariPort;
const PortController = globalThis.SolstoneNativePort;
const SAFARI_ID = globalThis.SolstoneNativeBrowserConstants.HOSTS_AND_IDS.production.safari_id;

function fakeRuntime(scheme = "safari-web-extension://4B2C/") {
  const native = { posted: [], disconnected: false, message: [], disconnect: [] };
  return {
    native,
    getURL: () => scheme,
    connectNative: () => ({
      postMessage: (m) => native.posted.push(m),
      disconnect: () => { native.disconnected = true; for (const l of native.disconnect) l(); },
      onMessage: { addListener: (l) => native.message.push(l) },
      onDisconnect: { addListener: (l) => native.disconnect.push(l) },
    }),
  };
}

test("safari port: frames reach only their own connection, in order", () => {
  const runtime = fakeRuntime();
  const port = SafariPort.connect(runtime, "app.solstone.browser", () => "conn-a");
  const got = [];
  port.onMessage.addListener((frame) => got.push(frame));
  const deliver = (m) => runtime.native.message.forEach((l) => l(m));
  deliver({ name: "f", userInfo: { c: "conn-b", f: '{"type":"state"}' } });
  deliver({ name: "f", userInfo: { c: "conn-a", f: '{"type":"hello_ack"}' } });
  deliver({ c: "conn-a", f: ['{"type":"state"}', '{"type":"boundary"}'] });
  deliver({ c: "conn-a" });
  assert.deepEqual(got, ['{"type":"hello_ack"}', '{"type":"state"}', '{"type":"boundary"}']);
});

test("safari port: outgoing frames carry the connection id and exact text", () => {
  const runtime = fakeRuntime();
  const port = SafariPort.connect(runtime, "app.solstone.browser", () => "conn-a");
  port.postMessage({ type: "hello", brand: "safari" });
  assert.deepEqual(runtime.native.posted, [{ c: "conn-a", f: '{"type":"hello","brand":"safari"}' }]);
});

test("safari port: a closed relay ends the port once; local disconnect stays silent", () => {
  const runtime = fakeRuntime();
  const port = SafariPort.connect(runtime, "h", () => "conn-a");
  let ended = 0;
  const got = [];
  port.onDisconnect.addListener(() => ended++);
  port.onMessage.addListener((frame) => got.push(frame));
  runtime.native.message.forEach((l) => l({ c: "conn-a", f: ['{"type":"hello_ack"}'], closed: true }));
  runtime.native.message.forEach((l) => l({ name: "f", userInfo: { c: "conn-a", f: '{"type":"state"}' } }));
  runtime.native.disconnect.forEach((l) => l());
  assert.deepEqual(got, ['{"type":"hello_ack"}']);
  assert.equal(ended, 1);
  assert.throws(() => port.postMessage({ type: "batch" }));

  const local = fakeRuntime();
  const second = SafariPort.connect(local, "h", () => "conn-b");
  let secondEnded = 0;
  second.onDisconnect.addListener(() => secondEnded++);
  second.disconnect();
  assert.equal(secondEnded, 0);
  assert.deepEqual(local.native.posted, [{ c: "conn-b", close: true }]);
  assert.equal(local.native.disconnected, true);
});

test("safari port: native disconnect ends an open port once", () => {
  const runtime = fakeRuntime();
  const port = SafariPort.connect(runtime, "h");
  let ended = 0;
  port.onDisconnect.addListener(() => ended++);
  runtime.native.disconnect[0]();
  runtime.native.disconnect[0]();
  assert.equal(ended, 1);
  assert.throws(() => port.postMessage({}), /disconnected/);
});

test("safari port: Safari is recognised by its extension scheme, not its user agent", () => {
  assert.equal(SafariPort.isSafari(fakeRuntime()), true);
  assert.equal(SafariPort.isSafari(fakeRuntime("chrome-extension://abc/")), false);
});

test("safari port: the controller says hello as safari through the shim", () => {
  const runtime = fakeRuntime();
  globalThis.chrome = { runtime };
  try {
    const controller = new PortController({ runtimeId: SAFARI_ID, inst: "inst-safari", schedule: () => 0 });
    assert.equal(controller.brand, "safari");
    assert.equal(controller.hostName, "app.solstone.browser");
    controller.connect();
    const hello = JSON.parse(runtime.native.posted[0].f);
    assert.equal(hello.type, "hello");
    assert.equal(hello.brand, "safari");
    assert.equal(hello.inst, "inst-safari");
  } finally {
    delete globalThis.chrome;
  }
});

test("safari port: resolveHostName supports safari_ios_id", () => {
  const table = globalThis.SolstoneNativeBrowserConstants.HOSTS_AND_IDS;
  const prodHost = table.production.host;
  const prodIosId = table.production.safari_ios_id;
  assert.equal(PortController.resolveHostName(prodIosId), prodHost);
  assert.equal(PortController.resolveHostName(table.dev.safari_ios_id), null);
  assert.equal(PortController.resolveHostName(""), null);
});


test("Safari waits across replies and closes once through listener faults", async () => {
  const runtime = fakeRuntime();
  const port = SafariPort.connect(runtime, "h");
  const seen = [];
  let release;
  const blocked = new Promise(resolve => { release = resolve; });
  port.onMessage.addListener(() => { throw Error("listener"); });
  port.onMessage.addListener(() => Promise.reject(Error("async listener")));
  port.onMessage.addListener(async frame => {
    if (frame === "first") await blocked;
    seen.push(frame);
  });
  port.onDisconnect.addListener(() => { throw Error("disconnect"); });
  port.onDisconnect.addListener(() => seen.push("end"));
  const deliver = runtime.native.message[0];
  deliver({ c: port.id, f: ["first", "second"] });
  const done = deliver({ c: port.id, f: ["third", "fourth"], closed: true });
  runtime.native.disconnect[0]();
  assert.deepEqual(seen, []);
  release();
  await done;
  assert.deepEqual(seen, ["first", "second", "third", "fourth", "end"]);
  assert.throws(() => port.postMessage({}));
});

test("local Safari disconnect cancels remaining frames and stays silent", async () => {
  const runtime = fakeRuntime();
  const port = SafariPort.connect(runtime, "h");
  const seen = [];
  port.onMessage.addListener(async frame => seen.push(frame));
  port.onDisconnect.addListener(() => seen.push("end"));
  const done = runtime.native.message[0]({ c: port.id, f: ["first", "second"], closed: true });
  port.disconnect();
  await done;
  assert.deepEqual(seen, ["first"]);
});

test("Safari guards queued state changes immediately without interrupting the receipt", async () => {
  const DB = globalThis.SolstoneDB, Outbox = globalThis.SolstoneNativeOutbox;
  const remove = Outbox.removeBatch;
  const inst = "00000000-0000-0000-0000-000000000001";
  for (const next of ["close", "disconnect", "switch", "pause", "expired", "renew"]) {
    for (const store of ["outbox", "producer", "meta"]) await DB.clear(store);
    for (const ctx of ["one", "two"]) await Outbox.enqueueSkim({
      inst, ctx, destinationGeneration: "a", senderUrl: "https://example.test/",
      site: "example.test", blocks: [{ id: "b", text: ctx }], nowMs: 1,
    });
    const runtime = fakeRuntime();
    const port = SafariPort.connect(runtime, "h");
    let now = 1;
    const controller = new PortController({ runtimeId: SAFARI_ID, inst, connectNative: () => port,
      now: () => now, schedule: () => 0 });
    controller.connect();
    const deliver = (frame, closed = false) => runtime.native.message[0]({
      c: port.id, f: frame ? [JSON.stringify(frame)] : [], closed,
    });
    const state = { type: "state", capture: "permitted", delivery: "idle", freshness_ms: 10000,
      destination_generation: "a", period_id: "p" };
    await deliver({ ...state, type: "hello_ack" });
    const batches = () => runtime.native.posted.map(m => JSON.parse(m.f)).filter(m => m.type === "batch");
    const first = batches()[0];
    const epoch = controller.opEpoch, grant = controller.captureEpoch;
    let release, writes = 0;
    const block = new Promise(resolve => { release = resolve; });
    Outbox.removeBatch = async id => { writes++; await block; await remove(id); };
    try {
      const receipt = deliver({ type: "accepted", result: "accepted", batch_id: first.batch_id,
        destination_generation: "a", inst, period_id: "p" });
      assert.equal(writes, 1);
      now = 1000;
      let done;
      if (next === "disconnect") runtime.native.disconnect[0]();
      else if (next === "close") done = deliver(null, true);
      else if (next === "switch") done = deliver({ ...state, destination_generation: "b" });
      else if (next === "pause") done = deliver({ ...state, capture: "paused", freshness_ms: 0 });
      else done = deliver(state);
      assert.equal(controller.opEpoch, epoch);
      if (next === "renew" || next === "expired") {
        assert.equal(controller.captureEpoch, grant);
        assert.ok(controller.lease);
      } else {
        assert.equal(controller.lease, null);
        await controller.reapplyLastCapture();
        assert.equal(controller.lease, null);
      }
      now = next === "expired" ? 12000 : 1500;
      release();
      await receipt;
      await done;
      assert.equal(writes, 1);
      assert.equal(await DB.get("outbox", first.batch_id), undefined);
      if (next === "close" || next === "disconnect") {
        assert.equal(controller.opEpoch, epoch + 1);
        assert.equal(batches().length, 1);
      } else if (next === "switch") {
        assert.deepEqual(batches().map(batch => batch.destination_generation), ["a", "b"]);
      } else if (next === "renew") {
        assert.equal(controller.captureEpoch, grant);
        assert.equal(controller.lease.receivedAt, 1000);
      } else {
        assert.equal(controller.lease, null);
        if (next === "pause") assert.equal(controller.hostCapture, "paused");
        if (next === "expired") {
          await controller.reapplyLastCapture();
          assert.equal(controller.lease, null);
        }
      }
    } finally {
      release();
      Outbox.removeBatch = remove;
      port.disconnect();
    }
  }
});

test("a bundled receipt and state hide the transition only until the settling deadline", async () => {
  for (const store of ["outbox", "producer", "meta"]) await globalThis.SolstoneDB.clear(store);
  const runtime = fakeRuntime();
  const port = SafariPort.connect(runtime, "h");
  let now = 0, release;
  const timers = [], updates = [];
  const controller = new PortController({ runtimeId: SAFARI_ID, inst: "i", connectNative: () => port,
    standingAuthority: true, now: () => now, onStatusChange: s => updates.push(s),
    schedule(fn, ms) { timers.push({ fn, at: now + ms }); } });
  controller.connect();
  const state = { type: "hello_ack", capture: "permitted", delivery: "idle", freshness_ms: 10000,
    destination_generation: "a", period_id: "p" };
  const deliver = (...frames) => runtime.native.message[0]({ c: port.id, f: frames.map(frame => JSON.stringify(frame)) });
  await deliver(state);
  updates.length = 0;
  const blocked = new Promise(resolve => { release = resolve; });
  port.onMessage.addListener(() => blocked);
  const done = deliver({ type: "accepted", result: "duplicate", batch_id: "a".repeat(32),
    destination_generation: "a", inst: "i", period_id: "p" },
    { ...state, type: "state", delivery: "kept_locally" });
  assert.equal(controller.lease, null);
  assert.ok(updates.length > 0 && updates.every(s => s.hostSettling));
  now = globalThis.SolstoneNativeBrowserConstants.STATE_RENEWAL_MS_INTERVAL;
  for (const timer of timers) if (timer.at === now) timer.fn();
  assert.equal(updates.at(-1).hostSettling, false);
  release();
  await done;
  assert.equal(updates.at(-1).hostDelivery, "kept_locally");
  assert.equal(controller.lease.standing, true);
  port.disconnect();
});
