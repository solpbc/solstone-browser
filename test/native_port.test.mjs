// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import assert from "node:assert/strict";
import test from "node:test";

import "fake-indexeddb/auto";
await import(new URL("../extension/native-browser/constants.js", import.meta.url));
await import(new URL("../extension/native-browser/schemas.js", import.meta.url));
await import(new URL("../extension/native-browser/schema-validator.js", import.meta.url));
await import(new URL("../extension/native-browser/codec.js", import.meta.url));
await import(new URL("../extension/lib/uuid.js", import.meta.url));
await import(new URL("../extension/lib/db.js", import.meta.url));
await import(new URL("../extension/lib/blocks.js", import.meta.url));
await import(new URL("../extension/lib/hosts.js", import.meta.url));
await import(new URL("../extension/lib/segment.js", import.meta.url));
await import(new URL("../extension/lib/gate.js", import.meta.url));
await import(new URL("../extension/lib/left_out.js", import.meta.url));
await import(new URL("../extension/lib/native_outbox.js", import.meta.url));
await import(new URL("../extension/lib/env.js", import.meta.url));
await import(new URL("../extension/lib/truncation_notices.js", import.meta.url));
await import(new URL("../extension/lib/site_rules.js", import.meta.url));
await import(new URL("../extension/lib/native_port.js", import.meta.url));
await import(new URL("../extension/lib/router.js", import.meta.url));

const Constants = globalThis.SolstoneNativeBrowserConstants;
const Codec = globalThis.SolstoneNativeBrowser;
const Gate = globalThis.SolstoneCaptureGate;
const Outbox = globalThis.SolstoneNativeOutbox;
const DB = globalThis.SolstoneDB;
const PortController = globalThis.SolstoneNativePort;
const Router = globalThis.SolstoneRouter;

async function resetDB() {
  await DB.clear("outbox");
  await DB.clear("producer");
  await DB.clear("meta");
}

class MockPort {
  constructor() {
    this.sent = [];
    this.disconnectHandlers = [];
    this.messageHandlers = [];
    this.disconnected = false;
  }

  postMessage(msg) {
    if (this.disconnected) throw new Error("Port disconnected");
    this.sent.push(msg);
  }

  disconnect() {
    if (this.disconnected) return;
    this.disconnected = true;
    for (const h of this.disconnectHandlers) h();
  }

  onMessage = {
    addListener: (h) => this.messageHandlers.push(h),
  };

  onDisconnect = {
    addListener: (h) => this.disconnectHandlers.push(h),
  };

  async receive(msg) {
    for (const h of this.messageHandlers) {
      const res = h(msg);
      if (res && typeof res.then === "function") await res;
    }
  }
}

test("port: each exit retires host facts, rule timers and drains before reconnect", async () => {
  const original = Outbox.markAllSnapshotRequired;
  for (const exit of ["bye", "unsupported", "invalid", "disconnect", "timeout", "replace"]) {
    const events = [], ports = [];
    const controller = new PortController({
      inst: "inst", runtimeId: Constants.HOSTS_AND_IDS.dev.chrome_id, now: () => 1,
      connectNative() { const port = new MockPort(); ports.push(port); return port; },
      schedule: () => 0, clearSchedule: id => events.push(["cancel", id]),
      onStatusChange: status => events.push(status.handshake),
    });
    controller.connect();
    const epoch = controller.opEpoch;
    const about = { journal_current: true };
    Object.assign(controller, {
      about, aboutDeadline: 1000, desktop: { screen: true }, leftOutCapable: true,
      drainOwner: {}, inflightBatch: {}, heldState: {}, promotedGeneration: "old",
      ruleId: 7, outstandingRule: { id: 7 }, migrationQueue: ["example.test"],
      ruleQueue: [{}], refusedHosts: new Set(["example.test"]), migrationBlocked: true,
      migrationTimer: 0, lastRuleSentAt: 1, hostStateDeadline: 5000,
    });
    events.length = 0;
    Outbox.markAllSnapshotRequired = async () => { events.push("snapshot"); };
    try {
      if (exit === "timeout") await controller.poll(2 + Constants.HANDSHAKE_MS_BUDGET);
      if (exit === "replace") controller.connect();
      if (exit === "disconnect") ports[0].disconnect();
      if (exit === "bye") await ports[0].receive({ type: "bye", reason: "update" });
      if (exit === "unsupported") await ports[0].receive({ type: "unsupported", protocol: 2, behind: "app" });
      if (exit === "invalid") await ports[0].receive("{");
    } finally {
      Outbox.markAllSnapshotRequired = original;
    }
    const reconnect = exit === "timeout" || exit === "replace";
    assert.equal(controller.opEpoch, epoch + (exit === "timeout" ? 2 : 1), exit);
    assert.equal(ports[0].disconnected, true, exit);
    assert.equal(controller.livePort, reconnect ? ports[1] : null, exit);
    assert.equal(controller.about, reconnect ? null : about, exit);
    if (!reconnect) assert.equal(controller.getStatus().about.journal_current, false);
    assert.deepEqual(events[0], ["cancel", 0], exit);
    assert.equal(events[1], exit === "replace" ? "pending" : "closed", exit);
    if (exit === "unsupported" || exit === "replace") assert.ok(!events.includes("snapshot"));
    else assert.equal(events[2], "snapshot", exit);
    if (reconnect) assert.equal(events.at(-1), "pending");
    for (const key of ["desktop", "inflightBatch", "heldState", "promotedGeneration", "outstandingRule",
      "lastRuleSentAt", "migrationTimer", "hostStateDeadline"]) assert.equal(controller[key], null, exit + " " + key);
    for (const key of ["drainOwner", "leftOutCapable", "migrationBlocked"]) assert.equal(controller[key], false, key);
    assert.equal(controller.ruleId, 0);
    assert.deepEqual(controller.ruleQueue, []);
    assert.deepEqual(controller.migrationQueue, []);
    assert.equal(controller.refusedHosts.size, 0);
  }
});

test("handshake: sends hello on connect and accepts valid hello_ack", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const statusUpdates = [];

  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: (host) => {
      assert.equal(host, "app.solstone.browser.dev");
      return mockPort;
    },
    onStatusChange: (s) => statusUpdates.push(s),
  });

  controller.connect();

  assert.equal(mockPort.sent.length, 1);
  const helloMsg = mockPort.sent[0];
  assert.equal(helloMsg.type, "hello");
  assert.equal(helloMsg.protocol, Constants.WIRE_PROTOCOL);
  assert.equal(helloMsg.version, "0.2.0");

  assert.equal(controller.lease, null);

  await mockPort.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "delivered",
    freshness_ms: 10000,
    destination_generation: "gen-alpha",
    period_id: "period-1",
  });

  assert.ok(controller.lease);
  assert.equal(controller.lease.generation, "gen-alpha");
  assert.equal(controller.lease.token, controller.connectionToken);
  assert.equal(controller.hostCapture, "permitted");
  assert.equal(controller.hostDelivery, "delivered");
  assert.equal(controller.everConnected, true);
});

for (const standingAuthority of [true, false]) {
  test(`port: ${standingAuthority ? "standing authority outlasts the freshness window until the next answer" : "a lease lapses at its deadline"}`, async () => {
    await resetDB();
    const mockPort = new MockPort();
    let clock = 1000;
    const controller = new PortController({
      connectNative: () => mockPort,
      runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
      manifestVersion: "0.2.0",
      brand: "safari",
      inst: "inst-standing-test-12345",
      now: () => clock,
      standingAuthority,
    });
    controller.connect();
    await mockPort.receive({ type: "hello_ack", capture: "permitted", delivery: "idle", freshness_ms: 5000,
      destination_generation: "gen-alpha", period_id: "period-1" });
    assert.ok(controller.lease);
    clock += 60000;
    await controller.poll();
    const status = controller.getStatus();
    assert.equal(status.lease?.standing === true, standingAuthority);
    assert.equal(status.hostCapture === "permitted", standingAuthority);
    assert.equal(mockPort.sent.length, 1, "nothing polls the handler while the port is live");
    if (standingAuthority) {
      await mockPort.receive({ type: "state", capture: "not_paired", delivery: "idle", freshness_ms: 0,
        destination_generation: null, period_id: null });
      assert.equal(controller.lease, null, "the next answer can take authority back");
      assert.equal(controller.getStatus().hostCapture, "not_paired");
    }
  });
}

test("port: freshness closes at the deadline", () => {
  const receivedAt = 10000;
  const freshnessMs = 5000;
  assert.equal(Codec.freshnessAuthorizesSkim(receivedAt, freshnessMs, receivedAt + freshnessMs - 1), true);
  assert.equal(Codec.freshnessAuthorizesSkim(receivedAt, freshnessMs, receivedAt + freshnessMs), false);
});

test("port: malformed reply omits payload marker", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
  });

  controller.connect();
  const secretMarker = "SECRET_PLANTED_MARKER_xyz123";

  await mockPort.receive({
    type: "hello_ack",
    capture: "not_a_valid_capture_state",
    delivery: "delivered",
    freshness_ms: 10000,
    destination_generation: "gen-alpha",
    period_id: "period-1",
    injectedMarker: secretMarker,
  });

  const statusJson = JSON.stringify(controller.getStatus());
  assert.equal(statusJson.includes(secretMarker), false);
  assert.equal(controller.lease, null);
  assert.equal(controller.livePort, null);
  assert.equal(mockPort.disconnected, true);
});

test("port: behind app does not request an extension update", async () => {
  await resetDB();
  const mockPort = new MockPort();
  let checkCalled = false;

  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
    requestUpdateCheck: async () => {
      checkCalled = true;
      return { status: "update_available" };
    },
  });

  controller.connect();
  await mockPort.receive({
    type: "unsupported",
    protocol: 2,
    behind: "app",
  });

  await new Promise((r) => queueMicrotask(r));
  assert.equal(checkCalled, false);
  assert.equal(controller.updateCheck, "pending");
  assert.equal(controller.behind, "app");
  assert.equal(controller.getStatus().behind, "app", "released unsupported port keeps its version skew state");
});

test("port: update check settles to no-update", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
    requestUpdateCheck: async () => ({ status: "no_update" }),
  });
  controller.connect();
  await mockPort.receive({ type: "unsupported", protocol: 1, behind: "extension" });
  await new Promise((r) => queueMicrotask(r));
  assert.equal(controller.updateCheck, "no-update");
});

test("port: update check settles to throttled", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
    requestUpdateCheck: async () => ({ status: "throttled" }),
  });
  controller.connect();
  await mockPort.receive({ type: "unsupported", protocol: 1, behind: "extension" });
  await new Promise((r) => queueMicrotask(r));
  assert.equal(controller.updateCheck, "throttled");
});

test("port: update check settles to failure", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
    requestUpdateCheck: async () => { throw new Error("network"); },
  });
  controller.connect();
  await mockPort.receive({ type: "unsupported", protocol: 1, behind: "extension" });
  await new Promise((r) => queueMicrotask(r));
  assert.equal(controller.updateCheck, "failure");
});

test("port: update check settles to no-update when update_available is reported", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
    requestUpdateCheck: async () => ({ status: "update_available" }),
  });
  controller.connect();
  await mockPort.receive({ type: "unsupported", protocol: 1, behind: "extension" });
  await new Promise((r) => queueMicrotask(r));
  assert.equal(controller.updateCheck, "no-update");
});

test("port: poll reconnects after disconnect", async () => {
  await resetDB();
  let connectCount = 0;

  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => {
      connectCount++;
      return new MockPort();
    },
  });

  controller.connect();
  assert.equal(connectCount, 1);

  controller.livePort.disconnect();
  assert.equal(controller.livePort, null);

  await controller.poll(2000);
  assert.equal(connectCount, 2);
  assert.ok(controller.livePort);
});

test("port: retired port cannot reopen capture", async () => {
  await resetDB();
  const port1 = new MockPort();
  const port2 = new MockPort();
  let count = 0;

  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => {
      count++;
      return count === 1 ? port1 : port2;
    },
  });

  controller.connect();
  assert.equal(controller.connectionGeneration, 1);

  controller.connect();
  assert.equal(controller.connectionGeneration, 2);

  // Late message on port1
  await port1.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "delivered",
    freshness_ms: 10000,
    destination_generation: "gen-old",
    period_id: "p-old",
  });

  port1.disconnect();

  assert.equal(controller.lease, null);
  assert.equal(controller.hostCapture, null);
  assert.equal(controller.hostDelivery, null);
  assert.equal(controller.everConnected, false);
});

test("port: capture and delivery stay distinct and accept is not delivered", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
  });

  controller.connect();
  await mockPort.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "idle",
    freshness_ms: 10000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });

  assert.equal(controller.hostCapture, "permitted");
  assert.equal(controller.hostDelivery, "idle");

  // Inflight batch accepted receipt should not alter hostDelivery to "delivered"
  controller.inflightBatch = { batchId: "b".repeat(32), destinationGeneration: "gen-1" };
  await mockPort.receive({
    type: "accepted",
    result: "accepted",
    batch_id: "b".repeat(32),
    destination_generation: "gen-1",
    inst: controller.inst,
    period_id: "p-1",
  });

  assert.equal(controller.hostDelivery, "idle");
});

test("port: restart with everConnected leaves capture closed", async () => {
  await resetDB();
  await DB.put("meta", true, "everConnected");

  const port1 = new MockPort();
  const controller1 = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => port1,
  });
  controller1.everConnected = true;

  const status1 = controller1.getStatus();
  assert.equal(status1.gate.open, false);
  assert.equal(status1.everConnected, true);

  controller1.connect();
  await port1.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "delivered",
    freshness_ms: 10000,
    destination_generation: "gen-same",
    period_id: "p-1",
  });

  const token1 = controller1.lease.token;

  // New connection with the same destination_generation gets a new token
  const port2 = new MockPort();
  const controller2 = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => port2,
  });
  controller2.connect();
  await port2.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "delivered",
    freshness_ms: 10000,
    destination_generation: "gen-same",
    period_id: "p-1",
  });

  const token2 = controller2.lease.token;
  assert.notEqual(token1, token2);
});

test("port: paused drain delivers the promoted snapshot", async () => {
  await resetDB();

  // Frame 1: 3 skims (A, B, C)
  const bA = await Outbox.enqueueSkim({
    inst: "00000000-0000-0000-0000-000000000001",
    ctx: "ctx-frame-1",
    destinationGeneration: "gen-1",
    senderUrl: "https://mail.google.com/mail/u/0",
    site: "mail.google.com",
    title: "Inbox",
    adapter: "gmail",
    blocks: [{ id: "1", type: "text", depth: 0, text: "A" }],
    nowMs: 1000,
  });

  const bB = await Outbox.enqueueSkim({
    inst: "00000000-0000-0000-0000-000000000001",
    ctx: "ctx-frame-1",
    destinationGeneration: "gen-1",
    senderUrl: "https://mail.google.com/mail/u/0",
    site: "mail.google.com",
    title: "Inbox",
    adapter: "gmail",
    blocks: [{ id: "1", type: "text", depth: 0, text: "A" }, { id: "2", type: "text", depth: 0, text: "B" }],
    nowMs: 2000,
  });

  const bC = await Outbox.enqueueSkim({
    inst: "00000000-0000-0000-0000-000000000001",
    ctx: "ctx-frame-1",
    destinationGeneration: "gen-1",
    senderUrl: "https://mail.google.com/mail/u/0",
    site: "mail.google.com",
    title: "Inbox",
    adapter: "gmail",
    blocks: [{ id: "1", type: "text", depth: 0, text: "A" }, { id: "2", type: "text", depth: 0, text: "B" }, { id: "3", type: "text", depth: 0, text: "C" }],
    nowMs: 3000,
  });

  // Frame 2: 1 skim
  const bOther = await Outbox.enqueueSkim({
    inst: "00000000-0000-0000-0000-000000000001",
    ctx: "ctx-frame-2",
    destinationGeneration: "gen-1",
    senderUrl: "https://docs.google.com/doc",
    site: "docs.google.com",
    title: "Doc",
    adapter: "generic",
    blocks: [{ id: "doc-1", type: "text", depth: 0, text: "Doc content" }],
    nowMs: 4000,
  });

  const mockPort1 = new MockPort();
  const c1 = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort1,
  });

  c1.connect();
  await mockPort1.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "delivered",
    freshness_ms: 10000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });

  // Head batch is A
  assert.equal(mockPort1.sent.length, 2); // hello + batch A
  const sentA = mockPort1.sent[1];
  assert.equal(sentA.batch_id, bA.batchId);

  // Accept A
  await mockPort1.receive({
    type: "accepted",
    result: "accepted",
    batch_id: bA.batchId,
    destination_generation: "gen-1",
    inst: c1.inst,
    period_id: "p-1",
  });

  // Next sent is B
  assert.equal(mockPort1.sent.length, 3);
  const sentB = mockPort1.sent[2];
  assert.equal(sentB.batch_id, bB.batchId);

  // Permanently reject B
  await mockPort1.receive({
    type: "accepted",
    result: "rejected",
    reason: "oversize",
    class: "permanent",
    batch_id: bB.batchId,
    destination_generation: "gen-1",
    inst: c1.inst,
  });

  // New controller, same DB, paused = true
  const mockPort2 = new MockPort();
  const c2 = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort2,
    wallNow: () => 9000,
  });
  c2.paused = true;
  c2.consentVersion = 1;
  c2.livePatterns = ["*://mail.google.com/*"];
  c2.fence = null;

  c2.connect();
  await mockPort2.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "delivered",
    freshness_ms: 10000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });

  // Next post is C's saved snapshot, with its saved identity and a send-time queue stamp.
  assert.equal(mockPort2.sent.length, 2); // hello + batch C
  const sentC = mockPort2.sent[1];
  assert.equal(sentC.batch_id, bC.batchId);
  assert.equal(sentC.queued_at_ms, 9000);
  assert.equal(sentC.records.length, 1);
  assert.equal(sentC.records[0].t, "segment_start");
  assert.equal(sentC.records[0].blocks.length, 3);

  // Check frame 2 row is unchanged
  const allOutbox = await Outbox.getAll();
  const otherRow = allOutbox.find((x) => x.batchId === bOther.batchId);
  assert.ok(otherRow);
  assert.equal(otherRow.records[0].t, "segment_start");
  assert.equal(otherRow.records[0].blocks[0].text, "Doc content");

  // runIfPermitted on paused status stays 0
  let skimHookCalled = 0;
  Gate.runIfPermitted(c2.getStatus().gate, {
    skim: () => { skimHookCalled++; },
  });
  assert.equal(skimHookCalled, 0);

  // Lost-ack resend on new controller with same inflight batch
  const mockPort3 = new MockPort();
  const c3 = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort3,
    wallNow: () => 9000,
  });
  c3.connect();
  await mockPort3.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "idle",
    freshness_ms: 10000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });
  assert.equal(mockPort3.sent[1].batch_id, bC.batchId);
  assert.equal(mockPort3.sent[1].queued_at_ms, 9000);

  // Duplicate removal without setting delivered
  await mockPort3.receive({
    type: "accepted",
    result: "duplicate",
    batch_id: bC.batchId,
    destination_generation: "gen-1",
    inst: c3.inst,
    period_id: "p-1",
  });
  assert.notEqual(c3.hostDelivery, "delivered");
  const remainingAfterDup = await Outbox.getAll();
  assert.equal(remainingAfterDup.some((x) => x.batchId === bC.batchId), false);
});

test("port: lost ack resends identical batch and enforces one inflight", async () => {
  await resetDB();
  const b1 = await Outbox.enqueueSkim({
    inst: "00000000-0000-0000-0000-000000000001",
    ctx: "ctx-1",
    destinationGeneration: "gen-1",
    senderUrl: "https://mail.google.com/mail/u/0",
    site: "mail.google.com",
    title: "Inbox",
    adapter: "gmail",
    blocks: [{ id: "1", type: "text", depth: 0, text: "Hello" }],
    nowMs: 1000,
  });

  let portCount = 0;
  let mockPort1 = null;
  let mockPort2 = null;

  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => {
      portCount++;
      if (portCount === 1) {
        mockPort1 = new MockPort();
        return mockPort1;
      }
      mockPort2 = new MockPort();
      return mockPort2;
    },
    wallNow: () => 4000,
  });

  controller.connect();
  await mockPort1.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "delivered",
    freshness_ms: 10000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });

  // After a batch has been posted
  assert.equal(mockPort1.sent.length, 2); // hello + batch
  const firstBatch = mockPort1.sent[1];
  assert.equal(firstBatch.batch_id, b1.batchId);

  // One inflight: a second drain while the first is outstanding does not post another batch
  await controller.drain();
  assert.equal(mockPort1.sent.length, 2);

  // Disconnect that port object without an accepted message
  mockPort1.disconnect();

  // Connect again and await the new hello_ack
  controller.connect();
  await mockPort2.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "delivered",
    freshness_ms: 10000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });

  assert.equal(mockPort2.sent.length, 2); // hello + resent batch
  const secondBatch = mockPort2.sent[1];

  // The replay keeps batch identity and records while restamping the send wall time.
  assert.equal(secondBatch.batch_id, firstBatch.batch_id);
  assert.deepEqual(secondBatch.records, firstBatch.records);
  assert.equal(secondBatch.destination_generation, firstBatch.destination_generation);
  assert.equal(firstBatch.queued_at_ms, 4000);
  assert.equal(secondBatch.queued_at_ms, 4000);
});

test("port: aged held batches survive null pairing and a fresh controller posts them under the confirmed generation", async () => {
  await resetDB();
  const inst = "00000000-0000-0000-0000-000000000001";
  const queued = [];
  for (const [ctx, text, nowMs] of [["held-one", "first body", 1000], ["held-two", "second body", 2000]]) {
    queued.push(await Outbox.enqueueSkim({
      inst, ctx, destinationGeneration: "generation-a", senderUrl: "https://example.test/page",
      site: "example.test", title: ctx, adapter: "generic",
      blocks: [{ id: "1", type: "text", depth: 0, text }], nowMs,
    }));
  }
  // The old page is gone. Only the held rows remain.
  await DB.clear("producer");
  const wallNow = 30 * 86400000;
  const mockPort = new MockPort();
  const controller = new PortController({
    inst, runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", connectNative: () => mockPort,
    wallNow: () => wallNow,
  });
  controller.paused = true;
  controller.connect();
  await mockPort.receive({
    type: "hello_ack", capture: "not_paired", delivery: "idle", freshness_ms: 0,
    destination_generation: null, period_id: null,
  });
  await controller.poll();
  assert.equal(controller.lossNotice, null);
  assert.equal(mockPort.sent.filter(message => message.type === "batch").length, 0);
  assert.equal((await Outbox.getAll()).length, 2);

  await mockPort.receive({
    type: "state", capture: "paused", delivery: "idle", freshness_ms: 0,
    destination_generation: "generation-b", period_id: "period-b",
  });
  const first = mockPort.sent.find(message => message.type === "batch");
  assert.equal(first.batch_id, queued[0].batchId);
  assert.equal(first.destination_generation, "generation-b");
  assert.equal(first.queued_at_ms, wallNow);
  const firstStored = await DB.get("outbox", queued[0].batchId);
  assert.deepEqual(first.records, firstStored.records);
  assert.equal(first.records[0].ts, firstStored.records[0].ts);
  assert.equal(await DB.get("meta", "lossNotice"), undefined);

  await mockPort.receive({
    type: "accepted", result: "accepted", batch_id: queued[0].batchId,
    destination_generation: "generation-b", inst, period_id: "period-b",
  });
  const batches = mockPort.sent.filter(message => message.type === "batch");
  assert.equal(batches.length, 2);
  assert.equal(batches[1].batch_id, queued[1].batchId);
  assert.equal(batches[1].destination_generation, "generation-b");
  assert.equal(batches[1].queued_at_ms, wallNow);
  assert.deepEqual(batches[1].records, (await DB.get("outbox", queued[1].batchId)).records);
  assert.equal(await DB.get("meta", "lossNotice"), undefined);
});

test("port: generation transition promotes only each context head snapshot and preserves seq order", async () => {
  await resetDB();
  const inst = "00000000-0000-0000-0000-000000000001";
  const enqueue = (ctx, blocks, nowMs) => Outbox.enqueueSkim({
    inst, ctx, destinationGeneration: "generation-a", senderUrl: "https://example.test/page",
    site: "example.test", title: ctx, adapter: "generic", blocks, nowMs,
  });
  const c1Base = await enqueue("context-one", [{ id: "1", text: "one" }], 1);
  const c2Base = await enqueue("context-two", [{ id: "1", text: "two" }], 2);
  let snapshotRequests = 0;
  const mockPort = new MockPort();
  const controller = new PortController({
    inst, runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", connectNative: () => mockPort,
    requestSnapshots: () => { snapshotRequests++; }, wallNow: () => 7000,
  });
  controller.connect();
  await mockPort.receive({
    type: "hello_ack", capture: "permitted", delivery: "idle", freshness_ms: 10000,
    destination_generation: "generation-a", period_id: "period-a",
  });
  assert.equal(mockPort.sent.filter(message => message.type === "batch")[0].batch_id, c1Base.batchId);
  await mockPort.receive({
    type: "accepted", result: "accepted", batch_id: c1Base.batchId,
    destination_generation: "generation-a", inst, period_id: "period-a",
  });
  assert.equal(mockPort.sent.filter(message => message.type === "batch")[1].batch_id, c2Base.batchId);
  await mockPort.receive({
    type: "accepted", result: "accepted", batch_id: c2Base.batchId,
    destination_generation: "generation-a", inst, period_id: "period-a",
  });
  assert.equal((await Outbox.getAll()).length, 0);
  const c1Head = await enqueue("context-one", [{ id: "1", text: "one" }, { id: "2", text: "one delta" }], 3);
  const c1Later = await enqueue("context-one", [{ id: "1", text: "one" }, { id: "2", text: "one delta" }, { id: "3", text: "later delta" }], 4);
  const c2Head = await enqueue("context-two", [{ id: "1", text: "two" }, { id: "2", text: "two delta" }], 5);
  await mockPort.receive({
    type: "state", capture: "paused", delivery: "idle", freshness_ms: 0,
    destination_generation: "generation-b", period_id: "period-b",
  });

  let sent = mockPort.sent.filter(message => message.type === "batch");
  assert.equal(sent.length, 3);
  assert.equal(sent[2].batch_id, c1Head.batchId);
  assert.equal(sent[2].records.length, 1);
  assert.equal(sent[2].records[0].t, "segment_start");
  assert.deepEqual(sent[2].records, (await DB.get("outbox", c1Head.batchId)).snapshotRecords.map(
    record => ({ ...record, snapshot_reason: "delivery_recovery" })));
  assert.equal((await DB.get("outbox", c1Head.batchId)).sendSnapshot, true);
  assert.equal((await DB.get("outbox", c1Later.batchId)).sendSnapshot, false);
  assert.equal((await DB.get("outbox", c2Head.batchId)).sendSnapshot, true);
  assert.equal((await Outbox.getAll()).length, 3);

  // Removing the promoted head and repeating the same generation is a no-op for its later delta.
  await Outbox.removeBatch(c1Head.batchId);
  await Outbox.promoteHeldForGeneration("generation-b");
  assert.equal((await DB.get("outbox", c1Later.batchId)).sendSnapshot, false);
  await mockPort.receive({
    type: "accepted", result: "accepted", batch_id: c1Head.batchId,
    destination_generation: "generation-b", inst, period_id: "period-b",
  });
  sent = mockPort.sent.filter(message => message.type === "batch");
  assert.equal(sent[3].batch_id, c1Later.batchId);
  assert.equal(sent[3].records[0].t, "delta");
  await mockPort.receive({
    type: "accepted", result: "accepted", batch_id: c1Later.batchId,
    destination_generation: "generation-b", inst, period_id: "period-b",
  });
  sent = mockPort.sent.filter(message => message.type === "batch");
  assert.equal(sent[4].batch_id, c2Head.batchId);
  assert.equal(sent[4].records.length, 1);
  assert.equal(sent[4].records[0].t, "segment_start");
  assert.deepEqual(sent[4].records, (await DB.get("outbox", c2Head.batchId)).snapshotRecords.map(
    record => ({ ...record, snapshot_reason: "delivery_recovery" })));
  await mockPort.receive({
    type: "accepted", result: "accepted", batch_id: c2Head.batchId,
    destination_generation: "generation-b", inst, period_id: "period-b",
  });
  assert.equal(snapshotRequests, 0);
  assert.equal(await DB.get("meta", "lossNotice"), undefined);
});

test("port: failed promotion keeps deltas held until a later current state succeeds", async () => {
  await resetDB();
  const inst = "00000000-0000-0000-0000-000000000001", ctx = "ctx-failed-promotion";
  const base = await Outbox.enqueueSkim({
    inst, ctx, destinationGeneration: "generation-a", senderUrl: "https://example.test/page",
    site: "example.test", title: "Page", adapter: "generic", blocks: [{ id: "1", text: "base" }], nowMs: 1,
  });
  await Outbox.removeBatch(base.batchId);
  const delta = await Outbox.enqueueSkim({
    inst, ctx, destinationGeneration: "generation-a", senderUrl: "https://example.test/page",
    site: "example.test", title: "Page", adapter: "generic", blocks: [{ id: "1", text: "base" }, { id: "2", text: "delta" }], nowMs: 2,
  });
  const mockPort = new MockPort();
  const controller = new PortController({
    inst, runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", connectNative: () => mockPort,
    wallNow: () => 8000,
  });
  const promote = Outbox.promoteHeldForGeneration;
  Outbox.promoteHeldForGeneration = (generation, authorize) => promote(generation, () => false);
  try {
    controller.connect();
    await mockPort.receive({
      type: "hello_ack", capture: "permitted", delivery: "idle", freshness_ms: 10000,
      destination_generation: "generation-b", period_id: "period-b",
    });
  } finally {
    Outbox.promoteHeldForGeneration = promote;
  }
  assert.equal(controller.destinationGeneration, null);
  assert.equal((await DB.get("outbox", delta.batchId)).sendSnapshot, false);
  assert.equal(mockPort.sent.filter(message => message.type === "batch").length, 0);

  await mockPort.receive({
    type: "state", capture: "permitted", delivery: "idle", freshness_ms: 10000,
    destination_generation: "generation-b", period_id: "period-b",
  });
  const posted = mockPort.sent.find(message => message.type === "batch");
  assert.equal(posted.batch_id, delta.batchId);
  assert.equal(posted.destination_generation, "generation-b");
  assert.equal(posted.records[0].t, "segment_start");
  assert.equal((await DB.get("outbox", delta.batchId)).sendSnapshot, true);
});

test("port: stale generation waits for state; legacy expiry retries with pacing", async () => {
  const inst = "00000000-0000-0000-0000-000000000001";
  await resetDB();
  const stale = await Outbox.enqueueSkim({
    inst, ctx: "ctx-stale-receipt", destinationGeneration: "generation-a", senderUrl: "https://example.test/page",
    site: "example.test", title: "Stale", adapter: "generic", blocks: [{ id: "1", text: "same body" }], nowMs: 123,
  });
  const lossNotice = { seq: 4, reason: "oversize", count: 2 };
  await DB.put("meta", lossNotice, "lossNotice");
  let wallNow = 5000;
  const stalePort = new MockPort();
  const staleController = new PortController({
    inst, runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", connectNative: () => stalePort,
    wallNow: () => wallNow,
  });
  staleController.connect();
  await stalePort.receive({
    type: "hello_ack", capture: "permitted", delivery: "idle", freshness_ms: 10000,
    destination_generation: "generation-a", period_id: "period-a",
  });
  const originalPost = stalePort.sent.find(message => message.type === "batch");
  const mismatched = {
    type: "accepted", result: "rejected", reason: "stale_generation", class: "permanent",
    batch_id: "f".repeat(32), destination_generation: "generation-a", inst,
  };
  await stalePort.receive(mismatched);
  assert.equal(staleController.retryAfterState, false);
  assert.ok(await DB.get("outbox", stale.batchId));

  await stalePort.receive({ ...mismatched, batch_id: stale.batchId });
  assert.equal(staleController.retryAfterState, true);
  await staleController.poll(1000);
  assert.equal(stalePort.sent.filter(message => message.type === "batch").length, 1);
  assert.deepEqual(await DB.get("meta", "lossNotice"), lossNotice);

  wallNow = 7000;
  await stalePort.receive({
    type: "state", capture: "paused", delivery: "idle", freshness_ms: 0,
    destination_generation: "generation-b", period_id: "period-b",
  });
  const staleRetry = stalePort.sent.filter(message => message.type === "batch")[1];
  assert.equal(staleController.retryAfterState, false);
  assert.equal(staleRetry.batch_id, originalPost.batch_id);
  assert.equal(staleRetry.destination_generation, "generation-b");
  assert.equal(staleRetry.queued_at_ms, 7000);
  assert.deepEqual(staleRetry.records, originalPost.records);
  assert.equal(staleRetry.records[0].ts, originalPost.records[0].ts);
  assert.deepEqual(await DB.get("meta", "lossNotice"), lossNotice);

  await resetDB();
  const expired = await Outbox.enqueueSkim({
    inst, ctx: "ctx-expired-receipt", destinationGeneration: "generation-a", senderUrl: "https://example.test/page",
    site: "example.test", title: "Expired", adapter: "generic", blocks: [{ id: "1", text: "same body" }], nowMs: 456,
  });
  await DB.put("meta", lossNotice, "lossNotice");
  wallNow = 8000;
  let retryMono = 0;
  const expiredPort = new MockPort();
  const expiredController = new PortController({
    inst, runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", connectNative: () => expiredPort,
    wallNow: () => wallNow,
    now: () => retryMono, schedule: () => 0,
  });
  expiredController.connect();
  await expiredPort.receive({
    type: "hello_ack", capture: "permitted", delivery: "idle", freshness_ms: 10000,
    destination_generation: "generation-a", period_id: "period-a",
  });
  const firstExpiredPost = expiredPort.sent.find(message => message.type === "batch");
  wallNow = 9000;
  await expiredPort.receive({
    type: "accepted", result: "rejected", reason: "expired_unaccepted", class: "permanent",
    batch_id: expired.batchId, destination_generation: "generation-a", inst,
  });
  assert.equal(expiredPort.sent.filter(message => message.type === "batch").length, 1);
  await expiredController.drain();
  assert.equal(expiredPort.sent.filter(message => message.type === "batch").length, 1);
  retryMono += expiredController.retryDelayMs;
  await expiredController.drain();
  const expiredPosts = expiredPort.sent.filter(message => message.type === "batch");
  assert.equal(expiredPosts.length, 2);
  assert.equal(expiredPosts[1].batch_id, firstExpiredPost.batch_id);
  assert.equal(expiredPosts[1].destination_generation, "generation-a");
  assert.equal(expiredPosts[1].queued_at_ms, 9000);
  assert.deepEqual(expiredPosts[1].records, firstExpiredPost.records);
  assert.equal(expiredPosts[1].records[0].ts, firstExpiredPost.records[0].ts);
  assert.ok(await DB.get("outbox", expired.batchId));
  assert.deepEqual(await DB.get("meta", "lossNotice"), lossNotice);
});

test("port: snapshot_required replaces deltas with saved snapshot", async () => {
  await resetDB();
  const b1 = await Outbox.enqueueSkim({
    inst: "00000000-0000-0000-0000-000000000001",
    ctx: "ctx-1",
    destinationGeneration: "gen-1",
    senderUrl: "https://mail.google.com/mail/u/0",
    site: "mail.google.com",
    title: "Inbox",
    adapter: "gmail",
    blocks: [{ id: "1", type: "text", depth: 0, text: "Initial" }],
    nowMs: 1000,
  });

  const b2 = await Outbox.enqueueSkim({
    inst: "00000000-0000-0000-0000-000000000001",
    ctx: "ctx-1",
    destinationGeneration: "gen-1",
    senderUrl: "https://mail.google.com/mail/u/0",
    site: "mail.google.com",
    title: "Inbox",
    adapter: "gmail",
    blocks: [{ id: "1", type: "text", depth: 0, text: "Initial" }, { id: "2", type: "text", depth: 0, text: "Delta" }],
    nowMs: 2000,
  });

  let mono = 0;
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
    now: () => mono,
    wallNow: () => 5000,
    schedule: () => 0,
  });

  controller.consentVersion = 1;
  controller.livePatterns = ["*://mail.google.com/*"];
  controller.connect();
  await mockPort.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "idle",
    freshness_ms: 10000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });

  // First batch is b1
  assert.equal(mockPort.sent.length, 2);
  await mockPort.receive({
    type: "accepted",
    result: "accepted",
    batch_id: b1.batchId,
    destination_generation: "gen-1",
    inst: controller.inst,
    period_id: "p-1",
  });

  // Second batch is b2 (deltas)
  assert.equal(mockPort.sent.length, 3);
  const sentB2 = mockPort.sent[2];
  assert.equal(sentB2.batch_id, b2.batchId);
  assert.equal(sentB2.records[0].t, "delta");

  assert.equal(controller.getStatus().gate.open, true);
  await mockPort.receive({
    type: "accepted",
    result: "rejected",
    reason: "snapshot_required",
    class: "retryable",
    batch_id: b2.batchId,
    destination_generation: "gen-1",
    inst: controller.inst,
  });

  assert.equal(mockPort.sent.length, 3);
  assert.equal(controller.getStatus().gate.open, true);
  mono += controller.retryDelayMs;
  await controller.drain();

  // The retry keeps the batch id and saved snapshot, with a send-time wall stamp.
  assert.equal(mockPort.sent.length, 4);
  const retriedB2 = mockPort.sent[3];
  assert.equal(retriedB2.batch_id, b2.batchId);
  assert.equal(retriedB2.queued_at_ms, 5000);
  assert.equal(retriedB2.records.length, 1);
  assert.equal(retriedB2.records[0].t, "segment_start");
  assert.equal(retriedB2.records[0].blocks.length, 2);

  // hostDelivery is not delivered
  assert.notEqual(controller.hostDelivery, "delivered");

  assert.equal(controller.getStatus().gate.open, true);
});

test("port: boundary during retry keeps sendable records as deltas and sets producer snapshotRequired", async () => {
  await resetDB();
  const b1 = await Outbox.enqueueSkim({
    inst: "00000000-0000-0000-0000-000000000001",
    ctx: "ctx-1",
    destinationGeneration: "gen-1",
    senderUrl: "https://mail.google.com/mail/u/0",
    site: "mail.google.com",
    title: "Inbox",
    adapter: "gmail",
    blocks: [{ id: "1", type: "text", depth: 0, text: "Initial" }],
    nowMs: 1000,
  });

  const b2 = await Outbox.enqueueSkim({
    inst: "00000000-0000-0000-0000-000000000001",
    ctx: "ctx-1",
    destinationGeneration: "gen-1",
    senderUrl: "https://mail.google.com/mail/u/0",
    site: "mail.google.com",
    title: "Inbox",
    adapter: "gmail",
    blocks: [{ id: "1", type: "text", depth: 0, text: "Initial" }, { id: "2", type: "text", depth: 0, text: "Delta" }],
    nowMs: 2000,
  });

  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
  });

  controller.connect();
  await mockPort.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "idle",
    freshness_ms: 10000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });

  // Accept b1 so b2 (delta batch) is posted
  await mockPort.receive({
    type: "accepted",
    result: "accepted",
    batch_id: b1.batchId,
    destination_generation: "gen-1",
    inst: controller.inst,
    period_id: "p-1",
  });

  assert.equal(mockPort.sent.length, 3);
  const sentB2 = mockPort.sent[2];
  assert.equal(sentB2.batch_id, b2.batchId);
  assert.equal(sentB2.records[0].t, "delta");

  // Send boundary for that generation
  await mockPort.receive({
    type: "boundary",
    destination_generation: "gen-1",
    period_id: "p-2",
  });

  // Read the outbox row
  const row = await DB.get("outbox", b2.batchId);
  assert.ok(row);
  assert.equal(row.records[0].t, "delta");
  assert.ok(row.snapshotRecords);
  assert.equal(row.snapshotRecords[0].t, "segment_start");

  // The producer cursor's snapshotRequired is true
  const cursorKey = `${controller.inst}\nctx-1`;
  const cursor = await DB.get("producer", cursorKey);
  assert.ok(cursor);
  assert.equal(cursor.snapshotRequired, true);
});

test("router: caller mutation after route does not affect stored records", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const port = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
  });
  port.livePatterns = ["*://mail.google.com/*"];
  port.fence = null;

  port.connect();
  await mockPort.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "delivered",
    freshness_ms: 10000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });

  const previous = globalThis.chrome;
  try {
    globalThis.chrome = { permissions: { contains: async () => true, getAll: async () => ({ origins: ["*://*/*"] }) } };
    const extSender = {
      id: "fgfnkcefedeheoeamppkiiloncfekakf",
      url: "chrome-extension://fgfnkcefedeheoeamppkiiloncfekakf/popup.html",
    };

    await Router.route({ cmd: "acknowledgeDisclosure", version: 1 }, extSender, { runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", port, confirmRealm: async () => true });
    await Router.route({ cmd: "addGrantedOrigin", origin: "https://mail.google.com" }, extSender, { runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", port, confirmRealm: async () => true });

    const contentSender = {
      id: "fgfnkcefedeheoeamppkiiloncfekakf",
      tab: { id: 101 },
      frameId: 0,
      url: "https://mail.google.com/mail/u/0",
      origin: "https://mail.google.com",
    };

    const helloRes = await Router.route({ kind: "hello", realmToken: "realm-mut", documentKey: "1234567890abcdef1234567890abcdef" }, contentSender, { runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", port, confirmRealm: async () => true });
    assert.equal(helloRes.ok, true);

    const blockObj = { id: "b1", type: "heading", depth: 0, text: "Original Text" };
    const skimRes = await Router.route(
      {
        kind: "skim", captureEpoch: port.captureEpoch, connectionGeneration: port.connectionGeneration, destinationGeneration: port.destinationGeneration, leaseToken: port.lease?.token,
        realmToken: "realm-mut",
        documentKey: "1234567890abcdef1234567890abcdef",
        meta: { title: "Inbox", adapter: "gmail" },
        blocks: [blockObj],
      },
      contentSender,
      { runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", port, confirmRealm: async () => true }
    );
    assert.equal(skimRes.ok, true);

    // After route resolves, mutate the block object's text
    blockObj.text = "Mutated Text";

    const allOutbox = await Outbox.getAll();
    assert.equal(allOutbox.length, 1);
    assert.equal(allOutbox[0].records[0].blocks[0].text, "Original Text");
    assert.equal(allOutbox[0].snapshotRecords[0].blocks[0].text, "Original Text");
  } finally {
    if (previous === undefined) delete globalThis.chrome;
    else globalThis.chrome = previous;
  }
});

test("handshake: unavailable hello_ack does not persist everConnected", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
  });

  controller.connect();
  await mockPort.receive({
    type: "hello_ack",
    capture: "unavailable",
    delivery: "unknown",
    freshness_ms: 0,
    destination_generation: null,
    period_id: null,
  });

  assert.equal(controller.handshake, "ready");
  assert.equal(controller.everConnected, false);
  const inDb = await DB.get("meta", "everConnected");
  assert.equal(!!inDb, false);
});

test("port: ready not_paired connection does not handshake-expire on poll", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
  });

  controller.connect();
  await mockPort.receive({
    type: "hello_ack",
    capture: "not_paired",
    delivery: "idle",
    freshness_ms: 0,
    destination_generation: null,
    period_id: null,
  });

  assert.equal(controller.handshake, "ready");
  assert.equal(controller.livePort, mockPort);

  // Advance time past HANDSHAKE_MS_BUDGET (5000ms)
  await controller.poll(10000);
  assert.equal(controller.livePort, mockPort);
  assert.equal(mockPort.disconnected, false);
});

test("port: state updates lease without mayRenewOnConnection interval rejection", async () => {
  await resetDB();
  let nowMono = 1000;
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
    now: () => nowMono,
  });

  controller.connect();
  await mockPort.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "idle",
    freshness_ms: 15000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });
  assert.ok(controller.lease);

  // Advance time by 6000ms (exceeding STATE_RENEWAL_MS_INTERVAL 5000ms)
  nowMono = 7000;
  await mockPort.receive({
    type: "state",
    capture: "permitted",
    delivery: "idle",
    freshness_ms: 15000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });

  // State MUST be accepted and lease renewed
  assert.ok(controller.lease);
  assert.equal(controller.lease.receivedAt, 7000);
});

test("port: paused or intake_off connection drains without capture lease", async () => {
  await resetDB();
  const b1 = await Outbox.enqueueSkim({
    inst: "00000000-0000-0000-0000-000000000001",
    ctx: "ctx-1",
    destinationGeneration: "gen-1",
    senderUrl: "https://mail.google.com/mail/u/0",
    site: "mail.google.com",
    title: "Inbox",
    adapter: "gmail",
    blocks: [{ id: "1", type: "text", depth: 0, text: "Buffered" }],
    nowMs: 1000,
  });

  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
  });

  controller.connect();
  await mockPort.receive({
    type: "hello_ack",
    capture: "paused",
    delivery: "delivered",
    freshness_ms: 0,
    destination_generation: "gen-1",
    period_id: "p-1",
  });

  // Lease is null because capture is paused
  assert.equal(controller.lease, null);
  // But drain MUST have posted batch b1!
  assert.equal(mockPort.sent.length, 2); // hello + batch b1
  assert.equal(mockPort.sent[1].batch_id, b1.batchId);
});

test("port: hello_ack stalled inside everConnected put does not install lease on new connection", async () => {
  await resetDB();
  const mockPort1 = new MockPort();
  const mockPort2 = new MockPort();
  let connectCount = 0;

  let enter, release;
  const entered = new Promise(resolve => { enter = resolve; });
  const blocked = new Promise(resolve => { release = resolve; });
  const originalPut = DB.put;
  DB.put = async (storeName, val, key) => {
    if (storeName === "meta" && key === "everConnected") {
      enter(val);
      await blocked;
    }
    return originalPut.call(DB, storeName, val, key);
  };

  try {
    const controller = new PortController({
      inst: "00000000-0000-0000-0000-000000000001",
      runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
      connectNative: () => {
        connectCount++;
        return connectCount === 1 ? mockPort1 : mockPort2;
      },
    });

    controller.destinationGeneration = "gen-1";
    controller.connect();
    controller.destinationGeneration = "gen-1";
    assert.equal(controller.livePort, mockPort1);

    // Receive hello_ack on port 1 (will stall inside DB.put)
    const receivePromise = mockPort1.receive({
      type: "hello_ack",
      capture: "permitted",
      delivery: "delivered",
      freshness_ms: 10000,
      destination_generation: "gen-1",
      period_id: "p-1",
    });

    // Finishing before the write is a failed fixture, not a successful fence.
    assert.equal(await Promise.race([entered, receivePromise]), true);
    // While stalled, disconnect and reconnect to port 2
    controller.connect();
    assert.equal(controller.livePort, mockPort2);
    assert.equal(controller.lease, null);

    // Now resolve the stalled put from connection 1
    release();
    await receivePromise;

    // Stalled continuation must have been fenced off by epoch/gen/token check
    // It must NOT set everConnected = true or install lease or post on port 2
    assert.equal(controller.everConnected, false);
    assert.equal(controller.lease, null);
    assert.equal(mockPort2.sent.length, 1); // only initial hello
  } finally {
    release();
    DB.put = originalPut;
  }
});

test("port: constructor with no inst makes zero connectNative calls", () => {
  let connectCount = 0;
  const controller = new PortController({
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => {
      connectCount++;
      return new MockPort();
    },
  });
  controller.connect();
  assert.equal(connectCount, 0);
  assert.equal(controller.livePort, null);
});

test("port: hello_ack put rejection leaves everConnected false and port up", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const originalPut = DB.put;
  DB.put = async (storeName, val, key) => {
    if (storeName === "meta" && key === "everConnected") {
      throw new Error("IDB disk full / quota exceeded");
    }
    return originalPut.call(DB, storeName, val, key);
  };

  try {
    const controller = new PortController({
      inst: "00000000-0000-0000-0000-000000000001",
      runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
      connectNative: () => mockPort,
    });

    controller.connect();
    assert.equal(controller.livePort, mockPort);

    await mockPort.receive({
      type: "hello_ack",
      capture: "permitted",
      delivery: "delivered",
      freshness_ms: 10000,
      destination_generation: "gen-1",
      period_id: "p-1",
    });

    assert.equal(controller.everConnected, false);
    const stored = await DB.get("meta", "everConnected");
    assert.notEqual(stored, true);
    assert.equal(controller.livePort, mockPort);
    assert.equal(mockPort.disconnected, false);
  } finally {
    DB.put = originalPut;
  }
});

function enqueueClipped(port, origin, documentId) {
  return port.enqueueObservedSkim({
    inst: port.inst, ctx: "ctx-" + documentId, destinationGeneration: "gen-1",
    senderUrl: origin + "/", site: new URL(origin).hostname, title: "Example",
    adapter: "generic", blocks: [{ id: "b1", text: documentId }], nowMs: 1000,
  }, origin, { slot: documentId, documentId, omitted: true, clips: ["text"] });
}

test("port: accepted receipt does not clear registration or truncation state", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
  });

  await controller.setRegistration("https://example.com", "reload");
  await controller.setRegistration("https://other.com", "reload");
  await enqueueClipped(controller, "https://example.com", "occurrence-1");

  const batchId = "a".repeat(32);

  controller.connect();
  await mockPort.receive({
    type: "hello_ack",
    capture: "permitted",
    delivery: "delivered",
    freshness_ms: 10000,
    destination_generation: "gen-1",
    period_id: "p-1",
  });

  controller.inflightBatch = {
    batchId,
    seq: 1,
    destinationGeneration: "gen-1",
    wireBatch: { id: batchId, seq: 1 },
    postedAt: controller.now(),
  };

  await mockPort.receive({
    type: "accepted",
    result: "accepted",
    batch_id: batchId,
    destination_generation: "gen-1",
    inst: controller.inst,
    period_id: "p-1",
  });

  assert.equal(controller.registration["https://example.com"], "reload");
  assert.equal(controller.registration["https://other.com"], "reload");
  assert.equal(controller.truncationByOrigin["https://example.com"].count, 1);
});

test("port: dismissTruncation dismisses through the named occurrence for one origin", async () => {
  await resetDB();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
  });

  await enqueueClipped(controller, "https://example.com", "1");
  await enqueueClipped(controller, "https://example.com", "2");
  await enqueueClipped(controller, "https://other.com", "x");

  assert.equal(controller.truncationByOrigin["https://example.com"].count, 2);
  const res1 = await controller.dismissTruncation("https://example.com", "trunc-1");
  assert.deepEqual(res1, { ok: true, dismissed: true });
  assert.equal(controller.truncationByOrigin["https://example.com"].count, 1);
  assert.equal(controller.truncationByOrigin["https://other.com"].count, 1);

  const res2 = await controller.dismissTruncation("https://example.com", "trunc-2");
  assert.deepEqual(res2, { ok: true, dismissed: true });
  assert.equal(controller.truncationByOrigin["https://example.com"].count, 0);
});

test("port: dismissed earlier occurrences stay suppressed without affecting another origin", async () => {
  await resetDB();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
  });
  let notifications = 0;
  controller.onStatusChange = () => { notifications++; };

  const origin = "https://example.com";
  const otherOrigin = "https://other.com";
  await enqueueClipped(controller, origin, "doc-a");
  await enqueueClipped(controller, origin, "doc-b");
  await enqueueClipped(controller, otherOrigin, "other-doc");
  const otherBeforeDismiss = structuredClone(controller.truncationByOrigin[otherOrigin]);

  assert.deepEqual(await controller.dismissTruncation(origin, "trunc-2"), {ok:true, dismissed:true});
  assert.equal(controller.truncationByOrigin[origin].count, 0);
  assert.equal(controller.truncationByOrigin[origin].dismissedThrough, 2);
  assert.deepEqual(controller.truncationByOrigin[otherOrigin], otherBeforeDismiss);

  const beforeRepeats = notifications;
  await enqueueClipped(controller, origin, "doc-a");
  await enqueueClipped(controller, origin, "doc-b");
  assert.equal(controller.truncationByOrigin[origin].count, 0);
  assert.equal(notifications, beforeRepeats);

  await enqueueClipped(controller, origin, "doc-c");
  assert.equal(controller.truncationByOrigin[origin].count, 1);
  assert.equal(controller.truncationByOrigin[origin].newestId, "trunc-3");
  assert.deepEqual(controller.truncationByOrigin[otherOrigin], otherBeforeDismiss);
});

test("port: truncation counts exceed sixteen, deduplicate, and roll back failed writes", async () => {
  await resetDB();
  let notifications = 0;
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    onStatusChange: () => { notifications++; },
  });
  const origin = "https://example.com";
  await enqueueClipped(controller, origin, "1");
  assert.equal(controller.truncationByOrigin[origin].count, 1);
  await enqueueClipped(controller, origin, "1");
  assert.equal(controller.truncationByOrigin[origin].count, 1);
  assert.equal(notifications, 1);
  for (let id = 2; id <= 17; id++) await enqueueClipped(controller, origin, String(id));
  assert.equal(controller.truncationByOrigin[origin].count, 17);
  assert.equal(controller.truncationByOrigin[origin].documents["1"].documentId, "1");
  assert.equal(controller.truncationByOrigin[origin].newestId, "trunc-17");

  const previousPut = IDBObjectStore.prototype.put;
  IDBObjectStore.prototype.put = function (value, key) {
    if (this.name === "meta" && key === "truncationByOrigin") throw new Error("fixture storage failure");
    return previousPut.call(this, value, key);
  };
  const beforeFailure = notifications;
  try {
    await assert.rejects(enqueueClipped(controller, origin, "18"));
    assert.equal(controller.truncationByOrigin[origin].count, 17);
    const dismiss = await controller.dismissTruncation(origin, "trunc-2");
    assert.deepEqual(dismiss, {ok:false, error:"storage_error"});
    assert.equal(controller.truncationByOrigin[origin].documents["1"].documentId, "1");
    assert.equal(notifications, beforeFailure);
  } finally {
    IDBObjectStore.prototype.put = previousPut;
  }
});

test("port: truncation records do not evict origins at the former 48-row cap", async () => {
  await resetDB();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
  });
  await Promise.all([
    enqueueClipped(controller, "https://site0.example", "document-0"),
    enqueueClipped(controller, "https://site1.example", "document-1"),
  ]);
  for (let i = 2; i < 49; i++) {
    await enqueueClipped(controller, "https://site" + i + ".example", "document-" + i);
  }
  assert.equal(Object.keys(controller.truncationByOrigin).length, 49);
  assert.equal(controller.truncationByOrigin["https://site0.example"].count, 1);
  assert.equal(controller.truncationByOrigin["https://site48.example"].count, 1);
});

test("port: getStatus().addSiteEligible evaluates eligibility independently of grantedOrigins count", async () => {
  await resetDB();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
  });

  controller.consentVersion = 1;
  controller.paused = false;
  controller.pressure = { active: false };
  controller.hostCapture = "permitted";
  controller.capturePermitted = true;
  controller.lease = { token: "tok-1", generation: "gen-1", freshnessMs: 10000, receivedAt: controller.now() };

  // 1. True with zero livePatterns when conditions are met
  let status = controller.getStatus();
  assert.equal(status.livePatterns.length, 0);
  assert.equal(status.addSiteEligible, true);
  assert.equal(status.gate.open, false);
  assert.equal(Object.hasOwn(status, "reservation"), false);
  assert.equal(Object.hasOwn(status, "pendingIntent"), false);
  assert.equal(status.openTabs.anyGrantedTabOpen, null);

  // 2. False when consent missing
  controller.consentVersion = 0;
  status = controller.getStatus();
  assert.equal(status.addSiteEligible, false);
  controller.consentVersion = 1;

  // 3. False when paused
  controller.paused = true;
  status = controller.getStatus();
  assert.equal(status.addSiteEligible, false);
  controller.paused = false;

  // 4. False when pressure active
  controller.pressure = { active: true };
  status = controller.getStatus();
  assert.equal(status.addSiteEligible, false);
  controller.pressure = { active: false };

  // 5. False when lease is expired
  controller.lease = { token: "tok-1", generation: "gen-1", freshnessMs: 1000, receivedAt: controller.now() - 2000 };
  status = controller.getStatus();
  assert.equal(status.addSiteEligible, false);
});


await import(new URL("../extension/lib/status.js", import.meta.url));

function reachFixture() {
  const ports = [];
  const clock = { now: 100 };
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    now: () => clock.now,
    schedule: () => 0,
    connectNative: () => {
      const port = new MockPort();
      ports.push(port);
      return port;
    },
  });
  controller.connect();
  return { controller, ports, clock };
}
function reachState(type, capture) {
  const paired = !["unavailable", "not_paired"].includes(capture);
  return {
    type, capture, delivery: "kept_locally",
    freshness_ms: capture === "permitted" ? 15000 : 0,
    destination_generation: paired ? "reach-generation" : null,
    period_id: paired ? "reach-period" : null,
  };
}

test("first app reach can arrive in a later state on the same port", async () => {
  for (const capture of ["permitted", "not_paired", "paused"]) {
    await resetDB();
    const { controller, ports } = reachFixture();
    await ports[0].receive(reachState("hello_ack", "unavailable"));
    assert.equal(controller.everConnected, false);
    assert.equal(await DB.get("meta", "everConnected"), undefined);
    await ports[0].receive(reachState("state", capture));
    assert.equal(controller.everConnected, true, capture);
    assert.equal(await DB.get("meta", "everConnected"), true, capture);
    ports[0].disconnect();
    const view = globalThis.SolstoneStatus.derive(controller.getStatus());
    assert.equal(view.kind, "cant-reach-app");
    assert.equal(view.mark, "offline", capture);
  }
});

test("invalid, unhandshaken, late and old-port input cannot establish app reach", async () => {
  for (const scenario of ["invalid", "pending-state", "late-hello", "old-port"]) {
    await resetDB();
    const { controller, ports, clock } = reachFixture();
    if (scenario === "invalid") {
      await ports[0].receive(reachState("hello_ack", "unavailable"));
      await ports[0].receive({ ...reachState("state", "permitted"), freshness_ms: -1 });
    } else if (scenario === "pending-state") {
      await ports[0].receive(reachState("state", "permitted"));
    } else if (scenario === "late-hello") {
      clock.now += 6000;
      await ports[0].receive(reachState("hello_ack", "permitted"));
    } else {
      await ports[0].receive(reachState("hello_ack", "unavailable"));
      controller.connect();
      await ports[1].receive(reachState("hello_ack", "unavailable"));
      await ports[0].receive(reachState("state", "permitted"));
    }
    assert.equal(controller.everConnected, false, scenario);
    assert.equal(await DB.get("meta", "everConnected"), undefined, scenario);
    assert.equal(controller.getStatus().capturePermitted, false, scenario);
  }
});

test("failed reach persistence stays closed and a later live state retries", async () => {
  await resetDB();
  const { controller, ports } = reachFixture();
  await ports[0].receive(reachState("hello_ack", "unavailable"));
  const put = DB.put;
  let attempts = 0;
  DB.put = async (...args) => {
    if (args[0] === "meta" && args[2] === "everConnected") {
      attempts++;
      throw new Error("fixture persistence failure");
    }
    return put(...args);
  };
  try {
    await ports[0].receive(reachState("state", "permitted"));
    assert.equal(attempts, 1);
    assert.equal(controller.everConnected, false);
    assert.equal(await DB.get("meta", "everConnected"), undefined);
    assert.equal(controller.getStatus().capturePermitted, false);
  } finally {
    DB.put = put;
  }
  await ports[0].receive(reachState("state", "permitted"));
  assert.equal(controller.everConnected, true);
  assert.equal(await DB.get("meta", "everConnected"), true);
  assert.equal(controller.getStatus().capturePermitted, true);
});

function renewalController(statusUpdates) {
  const mockPort = new MockPort();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => mockPort,
    onStatusChange: (s) => statusUpdates.push(s),
  });
  controller.connect();
  const state = (type) => ({
    type, capture: "permitted", delivery: "idle", freshness_ms: 15000,
    destination_generation: "gen-alpha", period_id: "period-1",
  });
  return { controller, mockPort, state };
}

test("port: a changed state marks its withdrawal as settling, then settles", async () => {
  await resetDB();
  const statusUpdates = [];
  const { controller, mockPort, state } = renewalController(statusUpdates);
  await mockPort.receive(state("hello_ack"));
  assert.equal(controller.getStatus().hostSettling, false);
  const before = statusUpdates.length;
  await mockPort.receive({ ...state("state"), delivery: "delivered" });
  const renewal = statusUpdates.slice(before);
  // Every status published with authority withdrawn is marked settling, and
  // the renewal ends on a settled, permitted status.
  for (const s of renewal) {
    if (s.hostCapture == null) assert.equal(s.hostSettling, true);
  }
  assert.ok(renewal.some((s) => s.hostSettling === true));
  assert.equal(renewal.at(-1).hostSettling, false);
  assert.equal(renewal.at(-1).hostCapture, "permitted");
});

test("port: a failed state transition publishes the withdrawn state as settled", async () => {
  await resetDB();
  const statusUpdates = [];
  const { controller, mockPort, state } = renewalController(statusUpdates);
  await mockPort.receive(state("hello_ack"));
  const original = Outbox.promoteHeldForGeneration;
  Outbox.promoteHeldForGeneration = async () => { throw new Error("fixture storage failure"); };
  try {
    await mockPort.receive({ ...state("state"), destination_generation: "gen-beta" });
  } finally {
    Outbox.promoteHeldForGeneration = original;
  }
  const last = statusUpdates.at(-1);
  assert.equal(last.hostSettling, false);
  assert.equal(last.hostCapture, null);
  assert.equal(controller.getStatus().hostSettling, false);
});

test("port/outbox: same blocks with different pageContext returns disposition empty without new row", async () => {
  await resetDB();
  const inst = "00000000-0000-0000-0000-000000000001";
  const ctx = "ctx-meta-empty";
  const blocks = [{ id: "1", text: "same text" }];

  const res1 = await Outbox.enqueueSkim({
    inst, ctx, destinationGeneration: "gen-1", senderUrl: "https://example.test/", site: "example.test",
    title: "T", adapter: "generic", blocks,
    pageContext: { lang: "en", tab: { id: 1, front: true } },
  });
  assert.equal(res1.enqueued, true);

  // Second skim with identical blocks but different pageContext
  const res2 = await Outbox.enqueueSkim({
    inst, ctx, destinationGeneration: "gen-1", senderUrl: "https://example.test/", site: "example.test",
    title: "T", adapter: "generic", blocks,
    pageContext: { lang: "fr", tab: { id: 1, front: false } },
  });
  assert.equal(res2.enqueued, false);
  assert.equal(res2.disposition, "empty");

  const rows = await Outbox.getAll();
  assert.equal(rows.length, 1);
});

test("port: digest material in enqueueObservedSkim ignores pageContext", async () => {
  await resetDB();
  const mockPort = new MockPort();
  const inst = "00000000-0000-0000-0000-000000000001";
  const controller = new PortController({ inst, runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", connectNative: () => mockPort });
  const blocks = [{ id: "b1", text: "text for digest" }];
  const origin = "https://example.test";
  const base = {
    inst, ctx: "ctx-digest", destinationGeneration: "gen-1", senderUrl: "https://example.test/", site: "example.test",
    title: "Digest Test", adapter: "generic", blocks, nowMs: 1000,
  };
  await controller.enqueueObservedSkim(
    { ...base, pageContext: { lang: "en", tab: { id: 1, front: true } } },
    origin, { clips: ["text"], slot: "1:0", documentId: "doc-en", omitted: true },
  );
  await controller.enqueueObservedSkim(
    { ...base, pageContext: { lang: "fr", tab: { id: 1, front: false }, solstone_paused: true } },
    origin, { clips: ["text"], slot: "1:1", documentId: "doc-fr", omitted: true },
  );
  const meta = controller.truncationByOrigin[origin];
  const expectedDigest = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(JSON.stringify([blocks, true, ["text"]])));
  const expectedId = Array.from(new Uint8Array(expectedDigest), (b) => b.toString(16).padStart(2, "0")).join("");
  const withContext = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(JSON.stringify([blocks, { lang: "en" }, true, ["text"]])));
  const withContextId = Array.from(new Uint8Array(withContext), (b) => b.toString(16).padStart(2, "0")).join("");
  assert.notEqual(expectedId, withContextId);
  assert.equal(meta.documents["1:0"].id, expectedId);
  assert.equal(meta.documents["1:1"].id, expectedId);
});

test("port: generation boundary sends original snapshot context saved on skim and legacy row still sends", async () => {
  await resetDB();
  const inst = "00000000-0000-0000-0000-000000000001";
  const mockPort = new MockPort();
  let tabsLookups = 0;
  const hadChrome = !!globalThis.chrome;
  const previousTabs = globalThis.chrome?.tabs;
  if (!globalThis.chrome) globalThis.chrome = {};
  const liveContext = { id: 1, active: false, audible: true };
  globalThis.chrome.tabs = { get: async () => { tabsLookups++; return liveContext; } };

  try {
    const controller = new PortController({ inst, runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", connectNative: () => mockPort });
    controller.connect();
    await mockPort.receive({
      type: "hello_ack", capture: "permitted", delivery: "idle", freshness_ms: 10000,
      destination_generation: "gen-a", period_id: "p-a",
    });

    await Outbox.enqueueSkim({
      inst, ctx: "ctx-recovery", destinationGeneration: "gen-a", senderUrl: "https://example.test/", site: "example.test",
      title: "T", adapter: "generic", blocks: [{ id: "1", text: "first" }],
      pageContext: { lang: "en", tab: { id: 7, front: true } },
    });
    mockPort.sent = [];

    await Outbox.enqueueSkim({
      inst, ctx: "ctx-recovery", destinationGeneration: "gen-a", senderUrl: "https://example.test/", site: "example.test",
      title: "T", adapter: "generic",
      blocks: [{ id: "1", text: "first" }, { id: "2", text: "second" }],
      pageContext: { lang: "de", tab: { id: 7, front: false } },
    });

    await mockPort.receive({
      type: "state", capture: "permitted", delivery: "idle", freshness_ms: 10000,
      destination_generation: "gen-b", period_id: "p-b",
    });

    const batches = mockPort.sent.filter(m => m.type === "batch");
    assert.ok(batches.length > 0);
    const recoveryBatch = batches.find(b => b.destination_generation === "gen-b");
    assert.ok(recoveryBatch);
    const start = recoveryBatch.records.find((record) => record.t === "segment_start");
    assert.ok(start);
    assert.equal(start.lang, "en");
    assert.equal(start.tab.front, true);
    assert.equal(start.tab.id, 7);
    assert.equal(start.tab.active, undefined);
    assert.equal(start.tab.audible, undefined);
    assert.equal(JSON.stringify(recoveryBatch.records).includes(JSON.stringify(liveContext)), false);
    assert.equal(tabsLookups, 0);

    const legacy = globalThis.SolstoneSegment.snapshotLine("legacy.test", {
      url: "https://legacy.test/", title: "", adapter: "generic",
    }, [{ id: "1", text: "legacy" }], 2000, 0);
    legacy.ctx = "ctx-legacy";
    legacy.inst = inst;
    assert.equal(legacy.tab, undefined);
    assert.equal(legacy.lang, undefined);
    assert.equal(legacy.solstone_paused, undefined);
    const legacyWire = Outbox.buildWireBatch({
      batchId: "11112222333344445555666677778888", inst, ctx: "ctx-legacy",
      destinationGeneration: "gen-b", queuedAtMs: 2000,
      records: [legacy],
    }, { destinationGeneration: "gen-b", queuedAtMs: 2000 });
    assert.doesNotThrow(() => Outbox.validateWireBatch(legacyWire));
  } finally {
    if (!hadChrome) delete globalThis.chrome;
    else if (previousTabs === undefined) delete globalThis.chrome.tabs;
    else globalThis.chrome.tabs = previousTabs;
  }
});

test("port: pause-with-app setting on vs off behavior, period_id requirement, and falsification twins", async () => {
  await resetDB();
  const inst = "00000000-0000-0000-0000-000000000001";
  const mockPort = new MockPort();
  const controller = new PortController({ inst, runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", connectNative: () => mockPort });
  controller.consentVersion = 1;
  controller.livePatterns = ["*://example.test/*"];
  controller.fence = null;
  controller.connect();

  await mockPort.receive({
    type: "hello_ack", capture: "permitted", delivery: "idle", freshness_ms: 10000,
    destination_generation: "gen-1", period_id: "p-1",
  });

  // 1. Setting on (default) + app paused: gate closed, status is app-paused, icon-paused-
  assert.equal(controller.pauseWithApp, true);
  await mockPort.receive({
    type: "state", capture: "paused", away: false, delivery: "idle", freshness_ms: 10000,
    destination_generation: "gen-1", period_id: "p-1",
  });
  assert.equal(controller.hostCapture, "paused");
  assert.equal(controller.capturePermitted, false);
  const statusOn = controller.getStatus();
  const deriveOn = globalThis.SolstoneStatus.derive(statusOn);
  assert.equal(deriveOn.kind, "app-paused");
  assert.equal(deriveOn.headline, "the solstone app is paused");
  assert.equal(globalThis.SolstoneStatus.iconState(statusOn).prefix, "icon-paused-");
  assert.equal(statusOn.addSiteEligible, false);
  assert.equal(statusOn.gate.open, false);
  assert.equal(statusOn.gate.reason, "host-paused");
  assert.equal((await Outbox.getAll()).length, 0);

  // 2. Setting off + paused with period_id: reading stays open and the note stays off the headline
  controller.pauseWithApp = false;
  await controller.reapplyLastCapture();
  assert.equal(controller.hostCapture, "permitted");
  assert.equal(controller.capturePermitted, true);
  assert.equal(controller.appReportedPaused(), true);
  const statusOff = controller.getStatus();
  assert.equal(statusOff.addSiteEligible, true);
  assert.equal(statusOff.gate.open, true);
  const deriveOff = globalThis.SolstoneStatus.derive(statusOff, { anyGrantedTabOpen: true });
  assert.equal(deriveOff.kind, "on");
  assert.equal(deriveOff.headline, "on");
  assert.equal(deriveOff.mark, "healthy");
  assert.equal(typeof deriveOff.appPausedNote, "string");
  assert.ok(deriveOff.appPausedNote.length > 0);
  assert.notEqual(deriveOff.appPausedNote, deriveOff.headline);
  assert.notEqual(deriveOff.appPausedNote, deriveOff.sub);
  assert.notEqual(deriveOff.appPausedNote, deriveOff.reason);
  const iconOff = globalThis.SolstoneStatus.iconState(statusOff, { anyGrantedTabOpen: true });
  assert.equal(iconOff.prefix, "icon");
  assert.equal(iconOff.title.includes(deriveOff.appPausedNote), false);
  assert.equal(globalThis.SolstoneStatus.siteRow("https://example.test", statusOff, {
    tabsKnown: true, openTabOrigins: ["https://example.test"],
  }).label, "on now");
  assert.equal(globalThis.SolstoneStatus.welcomeHold(statusOff).heading.includes("it's paused right now"), false);

  // 3. Paused state without period_id stays closed even with setting off
  await mockPort.receive({
    type: "state", capture: "paused", away: false, delivery: "idle", freshness_ms: 10000,
    destination_generation: "gen-1",
  });
  assert.equal(controller.capturePermitted, false);
  assert.equal(controller.getStatus().gate.open, false);

  // 4. Falsification twins with setting off: each closes the gate and keeps its cause headline
  await mockPort.receive({
    type: "state", capture: "paused", away: false, delivery: "idle", freshness_ms: 10000,
    destination_generation: "gen-1", period_id: "p-1", custody: { full: true, stale: false },
  });
  assert.equal(controller.capturePermitted, false);
  assert.equal(controller.getStatus().gate.open, false);
  const dCustody = globalThis.SolstoneStatus.derive(controller.getStatus());
  assert.equal(dCustody.kind, "app-store-full");
  assert.equal(dCustody.headline, "no room for more right now");
  assert.equal(dCustody.appPausedNote, "");

  await mockPort.receive({
    type: "state", capture: "paused", away: false, delivery: "idle", freshness_ms: 0,
    destination_generation: "gen-1", period_id: "p-1",
  });
  assert.equal(controller.capturePermitted, false);
  assert.equal(controller.getStatus().gate.open, false);
  const dFresh = globalThis.SolstoneStatus.derive(controller.getStatus());
  assert.equal(dFresh.kind, "connecting");
  assert.equal(dFresh.headline, "connecting to the solstone app");
  assert.equal(dFresh.appPausedNote, "");

  await mockPort.receive({
    type: "state", capture: "paused", away: false, delivery: "idle", freshness_ms: 10000,
    destination_generation: "gen-1", period_id: "p-1",
  });
  controller.pressure = { active: true };
  assert.equal(controller.getStatus().gate.open, false);
  const dPressure = globalThis.SolstoneStatus.derive(controller.getStatus());
  assert.equal(dPressure.kind, "pressure-here");
  assert.equal(dPressure.headline, "no room for more right now");
  assert.equal(dPressure.appPausedNote, "");
  controller.pressure = { active: false };

  await mockPort.receive({
    type: "state", capture: "intake_off", delivery: "idle", freshness_ms: 10000,
    destination_generation: "gen-1",
  });
  assert.equal(controller.getStatus().gate.open, false);
  const dIntake = globalThis.SolstoneStatus.derive(controller.getStatus());
  assert.equal(dIntake.kind, "intake-off");
  assert.equal(dIntake.headline, "browser pages are off in the solstone app");
  assert.equal(dIntake.appPausedNote, "");
  assert.notEqual(dIntake.kind, "on");

  await mockPort.receive({
    type: "state", capture: "not_paired", delivery: "idle", freshness_ms: 10000,
  });
  assert.equal(controller.getStatus().gate.open, false);
  const dNotPaired = globalThis.SolstoneStatus.derive(controller.getStatus());
  assert.equal(dNotPaired.kind, "not-paired");
  assert.equal(dNotPaired.headline, "the solstone app isn't paired yet");
  assert.equal(dNotPaired.appPausedNote, "");
  assert.notEqual(dNotPaired.kind, "on");

  await mockPort.receive({
    type: "state", capture: "paused", away: false, delivery: "idle", freshness_ms: 10000,
    destination_generation: "gen-1", period_id: "p-1",
  });
  controller.paused = true;
  assert.equal(controller.getStatus().gate.open, false);
  assert.equal(controller.getStatus().gate.reason, "extension-paused");
  const dPaused = globalThis.SolstoneStatus.derive(controller.getStatus());
  assert.equal(dPaused.kind, "paused-here");
  assert.equal(dPaused.headline, "paused in this browser");
  assert.equal(dPaused.appPausedNote, "");
  assert.notEqual(dPaused.headline, "on");
  assert.notEqual(dPaused.headline, "the solstone app is paused");
});

test("port: with the setting off, a locked or asleep computer still closes reading, and so does an app that can't say why it paused", async () => {
  await resetDB();
  const inst = "00000000-0000-0000-0000-000000000001";
  const mockPort = new MockPort();
  const controller = new PortController({ inst, runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", connectNative: () => mockPort });
  controller.consentVersion = 1;
  controller.livePatterns = ["*://example.test/*"];
  controller.fence = null;
  controller.pauseWithApp = false;
  controller.connect();

  const paused = (extra) => ({
    type: "state", capture: "paused", delivery: "idle", freshness_ms: 10000,
    destination_generation: "gen-1", period_id: "p-1", ...extra,
  });
  const closedAsAppPaused = () => {
    assert.equal(controller.hostCapture, "paused");
    assert.equal(controller.capturePermitted, false);
    assert.equal(controller.lease, null);
    assert.equal(controller.appReportedPaused(), false);
    const status = controller.getStatus();
    assert.equal(status.gate.open, false);
    assert.equal(status.gate.reason, "host-paused");
    assert.equal(globalThis.SolstoneStatus.derive(status).kind, "app-paused");
  };

  // The owner's own pause: the setting keeps reading open.
  await mockPort.receive({ ...paused({ away: false }), type: "hello_ack" });
  assert.equal(controller.capturePermitted, true);
  assert.equal(controller.appReportedPaused(), true);

  // Nobody at the computer: closed, whatever the setting says.
  await mockPort.receive(paused({ away: true }));
  closedAsAppPaused();

  // An app that reports a pause without saying whether anyone is there
  // (every app before the away fact) is treated as away.
  await mockPort.receive(paused({}));
  closedAsAppPaused();
  await mockPort.receive(paused({ away: "false" }));
  closedAsAppPaused();

  // Back at the computer and still paused by the owner: open again.
  await mockPort.receive(paused({ away: false }));
  assert.equal(controller.capturePermitted, true);
  assert.equal(controller.getStatus().gate.open, true);

  // With the setting on, the owner's pause closes reading as before.
  controller.pauseWithApp = true;
  await controller.reapplyLastCapture();
  closedAsAppPaused();
});

test("port: toggling pauseWithApp on during an open outbox write under app paused bumps epoch and aborts write", async () => {
  await resetDB();
  const inst = "00000000-0000-0000-0000-000000000001";
  const mockPort = new MockPort();
  const controller = new PortController({ inst, runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf", connectNative: () => mockPort });
  controller.consentVersion = 1;
  controller.pauseWithApp = false;
  controller.connect();

  await mockPort.receive({
    type: "hello_ack", capture: "permitted", delivery: "idle", freshness_ms: 10000,
    destination_generation: "gen-1", period_id: "p-1",
  });
  await mockPort.receive({
    type: "state", capture: "paused", away: false, delivery: "idle", freshness_ms: 10000,
    destination_generation: "gen-1", period_id: "p-1",
  });
  assert.equal(controller.capturePermitted, true);
  const admittedEpoch = controller.captureEpoch;

  let started = false;
  let togglePromise = null;
  const writePromise = Outbox.enqueueSkim({
    inst, ctx: "ctx-toggle", destinationGeneration: "gen-1", senderUrl: "https://example.test/", site: "example.test",
    title: "T", adapter: "generic", blocks: [{ id: "1", text: "will be aborted" }],
    authorize: () => {
      if (!started) {
        started = true;
        controller.pauseWithApp = true;
        togglePromise = controller.reapplyLastCapture();
      }
      controller.syncCaptureAuthority();
      return controller.captureEpoch === admittedEpoch;
    },
  });

  try {
    await assert.rejects(writePromise, (err) => err && (err.code === "authorization_failed" || /authorization_failed/.test(String(err.message || err))));
    assert.notEqual(controller.captureEpoch, admittedEpoch);
    assert.equal((await Outbox.getAll()).length, 0);
  } finally {
    if (togglePromise) await togglePromise.catch(() => {});
  }
});

test("port: a dropped connection is never reported as settling", async () => {
  await resetDB();
  const statusUpdates = [];
  const { controller, mockPort, state } = renewalController(statusUpdates);
  await mockPort.receive(state("hello_ack"));
  let release;
  const original = Outbox.promoteHeldForGeneration;
  Outbox.promoteHeldForGeneration = () => new Promise((resolve) => { release = resolve; });
  try {
    const pending = mockPort.receive({ ...state("state"), destination_generation: "gen-beta" });
    assert.equal(controller.getStatus().hostSettling, true);
    mockPort.disconnect();
    assert.equal(controller.getStatus().hostSettling, false);
    release({ count: 0 });
    await pending;
  } finally {
    Outbox.promoteHeldForGeneration = original;
  }
  assert.equal(controller.getStatus().hostSettling, false);
});

test("port: state frame normalizes left_out list and makes originGranted false for example.com and bank.com", async () => {
  await resetDB();
  const { controller, mockPort, state } = renewalController([]);
  await mockPort.receive(state("hello_ack"));
  controller.consentVersion = 1;
  controller.livePatterns = ["*://example.com/*", "*://bank.com/*"];
  controller.fence = null;
  await mockPort.receive({
    ...state("state"),
    left_out: ["www.example.com", "Bank.com", "bank.com.", "*.bank.com"],
    left_out_epoch: "E1",
    left_out_rev: 1,
  });
  assert.equal(globalThis.SolstoneHosts.originGranted(controller, "https://example.com"), false);
  assert.equal(globalThis.SolstoneHosts.originGranted(controller, "https://bank.com"), false);
});

test("port: epoch reset migrates raw entries into localExcluded, keeping originGranted false", async () => {
  await resetDB();
  const { controller, mockPort, state } = renewalController([]);
  await mockPort.receive(state("hello_ack"));
  controller.consentVersion = 1;
  controller.livePatterns = ["*://example.com/*", "*://bank.com/*"];
  controller.fence = null;
  await mockPort.receive({
    ...state("state"),
    left_out: ["*.bank.com", "www.example.com"],
    left_out_epoch: "E1",
    left_out_rev: 1,
  });
  await mockPort.receive({
    ...state("state"),
    left_out: [],
    left_out_epoch: "E2",
    left_out_rev: 1,
  });
  assert.equal(globalThis.SolstoneHosts.originGranted(controller, "https://bank.com"), false);
  assert.equal(globalThis.SolstoneHosts.originGranted(controller, "https://example.com"), false);
  assert.ok(controller.excludedHosts.includes("bank.com"));
  assert.ok(controller.excludedHosts.includes("example.com"));
});

test("port: include sends both raw forms one at a time", async () => {
  await resetDB();
  const { controller, mockPort, state } = renewalController([]);
  await mockPort.receive({
    ...state("hello_ack"),
    left_out: ["www.example.com"],
    left_out_epoch: "E1",
    left_out_rev: 1,
  });
  assert.equal(controller.leftOutCapable, true);
  mockPort.sent.length = 0;
  if (controller.includeHost) controller.includeHost("example.com");
  else if (controller.sendSiteRule) controller.sendSiteRule("example.com", false);
  assert.equal(mockPort.sent.length, 1);
  const rule1 = mockPort.sent[0];
  assert.equal(rule1.type, "site_rule");
  assert.equal(rule1.out, false);
  await mockPort.receive({
    ...state("state"),
    site_rule_ack: rule1.id,
    left_out: ["www.example.com"],
  });
  assert.equal(mockPort.sent.length, 2);
  const rule2 = mockPort.sent[1];
  assert.equal(rule2.type, "site_rule");
  assert.equal(rule2.out, false);
  const sentHosts = [rule1.host, rule2.host].sort();
  assert.deepEqual(sentHosts, ["example.com", "www.example.com"]);
});

test("port: regression guard - frame [] at rev 6 does not delete local example.com", async () => {
  await resetDB();
  const { controller, mockPort, state } = renewalController([]);
  await mockPort.receive(state("hello_ack"));
  controller.consentVersion = 1;
  controller.livePatterns = ["*://example.com/*"];
  controller.fence = null;
  controller.excludedHosts = ["example.com"];
  await mockPort.receive({
    ...state("state"),
    left_out: ["www.example.com"],
    left_out_epoch: "E1",
    left_out_rev: 5,
  });
  await mockPort.receive({
    ...state("state"),
    left_out: [],
    left_out_epoch: "E1",
    left_out_rev: 6,
  });
  assert.equal(globalThis.SolstoneHosts.originGranted(controller, "https://example.com"), false);
  assert.ok(controller.excludedHosts.includes("example.com"));
});

test("port: include(x.com) awaiting save when new-epoch frame drops bank.com serializes cleanly", async () => {
  await resetDB();
  const { controller, mockPort, state } = renewalController([]);
  await mockPort.receive(state("hello_ack"));
  controller.consentVersion = 1;
  controller.livePatterns = ["*://bank.com/*", "*://x.com/*"];
  controller.fence = null;
  controller.excludedHosts = ["x.com"];
  let cfg = null;
  controller.persistCfg = async (p) => {
    cfg = { ...cfg, ...p };
  };

  await mockPort.receive({
    ...state("state"),
    left_out: ["bank.com"],
    left_out_epoch: "E1",
    left_out_rev: 1,
  });
  await controller.leftOutTail;

  const id = controller.runtimeId;
  const result = await Router.route({ cmd: "setLeftOut", host: "x.com", out: false },
    { id, url: `chrome-extension://${id}/popup.html` }, {
      runtimeId: id, port: controller,
      setCfg: async patch => {
        if (controller.appLeftOutEpoch === "E1") {
          assert.equal(controller.excludedHosts.includes("x.com"), true);
          await mockPort.receive({ ...state("state"), left_out: [], left_out_epoch: "E2", left_out_rev: 1 });
        }
        await controller.persistCfg(patch);
      },
    });
  assert.equal(result.ok, true);
  await controller.leftOutTail;
  assert.equal(controller.appLeftOutEpoch, "E2");
  assert.deepEqual(controller.excludedHosts, ["bank.com"]);
  assert.deepEqual(cfg.excludedHosts, ["bank.com"]);
  assert.equal(globalThis.SolstoneHosts.originGranted(controller, "https://bank.com"), false);
});

test("port: AC8 migration sends one at a time at 1s pacing and does not retry refused hosts", async () => {
  await resetDB();
  const { controller, mockPort, state } = renewalController([]);
  let nowTime = 10000;
  controller.now = () => nowTime;
  controller.handshakeStartedAt = nowTime;
  controller.leftOutCapable = true;
  controller.excludedHosts = ["one.example", "two.example"];
  mockPort.sent.length = 0;
  await mockPort.receive({
    ...state("hello_ack"),
    left_out: [],
    left_out_epoch: "E1",
    left_out_rev: 1,
  });

  assert.equal(mockPort.sent.length, 1);
  const firstRule = mockPort.sent[0];
  assert.equal(firstRule.type, "site_rule");
  assert.equal(firstRule.out, true);

  nowTime += 500;
  controller.pumpMigration();
  assert.equal(mockPort.sent.length, 1);

  await mockPort.receive({
    ...state("state"),
    site_rule_ack: firstRule.id,
    left_out: [],
  });

  assert.equal(mockPort.sent.length, 1);
  nowTime += 499;
  controller.pumpMigration();
  assert.equal(mockPort.sent.length, 1);
  nowTime++;
  controller.pumpMigration();
  assert.equal(mockPort.sent.length, 2);
  const secondRule = mockPort.sent[1];
  assert.notEqual(secondRule.host, firstRule.host);

  // The app accepts the second site. Only the refused one is still missing.
  const next = { ...state("state"), left_out: [secondRule.host], left_out_epoch: "E1", left_out_rev: 2 };
  await mockPort.receive({ ...next, site_rule_ack: secondRule.id });
  nowTime += 1000;
  await mockPort.receive(next);
  controller.pumpMigration();
  assert.ok(controller.excludedHosts.includes(firstRule.host));
  assert.equal(controller.handshake, "ready");
  assert.equal(mockPort.sent.length, 2);
});

test("port: AC8 nothing is sent on a connection whose frames lack left_out", async () => {
  await resetDB();
  const { controller, mockPort, state } = renewalController([]);
  controller.leftOutCapable = true;
  controller.excludedHosts = ["site1.example"];
  await mockPort.receive({
    ...state("hello_ack"),
    left_out: [],
  });
  assert.equal(controller.leftOutCapable, true);

  const mockPort2 = new MockPort();
  controller.connectNative = () => mockPort2;
  controller.connect();
  await mockPort2.receive(state("hello_ack"));
  assert.equal(controller.leftOutCapable, false);
  mockPort2.sent.length = 0;
  controller.pumpMigration();
  assert.equal(mockPort2.sent.length, 0);
});

test("getStatus clearedNotice follows the controller flag", async () => {
  await resetDB();
  const controller = new PortController({
    inst: "00000000-0000-0000-0000-000000000001",
    runtimeId: "fgfnkcefedeheoeamppkiiloncfekakf",
    connectNative: () => new MockPort(),
  });
  assert.equal(controller.getStatus().clearedNotice, false);
  controller.clearedNotice = true;
  assert.equal(controller.getStatus().clearedNotice, true);
  controller.clearedNotice = false;
  assert.equal(controller.getStatus().clearedNotice, false);
});

