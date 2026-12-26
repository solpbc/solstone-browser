// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import assert from "node:assert/strict";
import test from "node:test";
import vm from "node:vm";
import fs from "node:fs";

import "fake-indexeddb/auto";
await import(new URL("../extension/native-browser/constants.js", import.meta.url));
await import(new URL("../extension/native-browser/schemas.js", import.meta.url));
await import(new URL("../extension/native-browser/schema-validator.js", import.meta.url));
await import(new URL("../extension/native-browser/codec.js", import.meta.url));
await import(new URL("../extension/lib/uuid.js", import.meta.url));
await import(new URL("../extension/lib/blocks.js", import.meta.url));
await import(new URL("../extension/lib/segment.js", import.meta.url));
await import(new URL("../extension/lib/db.js", import.meta.url));
await import(new URL("../extension/lib/gate.js", import.meta.url));
await import(new URL("../extension/lib/native_outbox.js", import.meta.url));

const DB = globalThis.SolstoneDB;
const Outbox = globalThis.SolstoneNativeOutbox;
await import(new URL("../extension/lib/hosts.js", import.meta.url));
const Gate = globalThis.SolstoneCaptureGate;

async function resetDB() {
  await DB.clear("outbox");
  await DB.clear("producer");
  await DB.clear("meta");
}

test("evaluateLease: a standing lease has no clock, and any other lease still does", () => {
  const stale = { token: "tok", generation: "gen", receivedAt: 1000, freshnessMs: 5000 };
  assert.equal(Gate.evaluateLease(stale, 100000).ok, false);
  assert.equal(Gate.evaluateLease({ ...stale, standing: true }, 100000).ok, true);
  assert.equal(Gate.evaluateLease({ ...stale, standing: "true" }, 100000).ok, false);
  assert.equal(Gate.evaluateLease({ generation: "gen", standing: true }, 100000).ok, false);
});

test("computeDecision: closed when extension is paused", () => {
  const res = Gate.computeDecision({
    paused: true,
    consentVersion: Gate.CONSENT_VERSION,
    originGranted: true,
    lease: { token: "tok", generation: "gen", receivedAt: Date.now(), freshnessMs: 5000 },
  });
  assert.deepEqual(res, { open: false, reason: "extension-paused" });
});

test("computeDecision: closed when consent version does not match", () => {
  const res = Gate.computeDecision({
    paused: false,
    consentVersion: 0,
    originGranted: true,
    lease: { token: "tok", generation: "gen", receivedAt: Date.now(), freshnessMs: 5000 },
  });
  assert.deepEqual(res, { open: false, reason: "missing-consent" });
});

test("computeDecision: closed when origin is not granted", () => {
  const res = Gate.computeDecision({
    paused: false,
    consentVersion: Gate.CONSENT_VERSION,
    originGranted: false,
    lease: { token: "tok", generation: "gen", receivedAt: Date.now(), freshnessMs: 5000 },
  });
  assert.deepEqual(res, { open: false, reason: "origin" });
});

test("computeDecision: closed when pressure is active", () => {
  const res = Gate.computeDecision({
    paused: false,
    consentVersion: Gate.CONSENT_VERSION,
    originGranted: true,
    pressure: { active: true },
    hostCapture: "permitted",
    capturePermitted: true,
    lease: { token: "tok", generation: "gen", receivedAt: Date.now(), freshnessMs: 5000 },
  });
  assert.deepEqual(res, { open: false, reason: "pressure" });
});

test("computeDecision: closed when capturePermitted is false (e.g. custody full)", () => {
  const res = Gate.computeDecision({
    paused: false,
    consentVersion: Gate.CONSENT_VERSION,
    originGranted: true,
    hostCapture: "permitted",
    capturePermitted: false,
    lease: { token: "tok", generation: "gen", receivedAt: Date.now(), freshnessMs: 5000 },
  });
  assert.deepEqual(res, { open: false, reason: "custody-full" });
});

test("computeDecision: closed when hostCapture is intake_off", () => {
  const res = Gate.computeDecision({
    paused: false,
    consentVersion: Gate.CONSENT_VERSION,
    originGranted: true,
    hostCapture: "intake_off",
    capturePermitted: false,
    lease: { token: "tok", generation: "gen", receivedAt: Date.now(), freshnessMs: 5000 },
  });
  assert.deepEqual(res, { open: false, reason: "intake-off" });
});

test("computeDecision: closed when hostCapture is not_paired", () => {
  const res = Gate.computeDecision({
    paused: false,
    consentVersion: Gate.CONSENT_VERSION,
    originGranted: true,
    hostCapture: "not_paired",
    capturePermitted: false,
    lease: { token: "tok", generation: "gen", receivedAt: Date.now(), freshnessMs: 5000 },
  });
  assert.deepEqual(res, { open: false, reason: "not-paired" });
});

test("computeDecision: closed when hostCapture is paused", () => {
  const res = Gate.computeDecision({
    paused: false,
    consentVersion: Gate.CONSENT_VERSION,
    originGranted: true,
    hostCapture: "paused",
    capturePermitted: false,
    lease: { token: "tok", generation: "gen", receivedAt: Date.now(), freshnessMs: 5000 },
  });
  assert.deepEqual(res, { open: false, reason: "host-paused" });
});

test("computeDecision: closed when hostCapture is unavailable", () => {
  const res = Gate.computeDecision({
    paused: false,
    consentVersion: Gate.CONSENT_VERSION,
    originGranted: true,
    hostCapture: "unavailable",
    capturePermitted: false,
    lease: { token: "tok", generation: "gen", receivedAt: Date.now(), freshnessMs: 5000 },
  });
  assert.deepEqual(res, { open: false, reason: "host-unavailable" });
});

test("computeDecision: closed when disconnected / no lease", () => {
  const res = Gate.computeDecision({
    paused: false,
    consentVersion: Gate.CONSENT_VERSION,
    originGranted: true,
    hostCapture: "permitted",
    capturePermitted: true,
    lease: null,
  });
  assert.deepEqual(res, { open: false, reason: "disconnected" });
});

test("computeDecision: closed when lease is stale", () => {
  const now = 10000;
  const res = Gate.computeDecision({
    paused: false,
    consentVersion: Gate.CONSENT_VERSION,
    originGranted: true,
    hostCapture: "permitted",
    capturePermitted: true,
    lease: { token: "tok", generation: "gen", receivedAt: 1000, freshnessMs: 5000 },
    now,
  });
  assert.deepEqual(res, { open: false, reason: "stale" });
});

test("computeDecision: open when all conditions are satisfied", () => {
  const now = 3000;
  const res = Gate.computeDecision({
    paused: false,
    consentVersion: Gate.CONSENT_VERSION,
    originGranted: true,
    hostCapture: "permitted",
    capturePermitted: true,
    lease: { token: "tok", generation: "gen", receivedAt: 1000, freshnessMs: 5000 },
    now,
  });
  assert.deepEqual(res, { open: true, reason: "open" });
});

test("runIfPermitted: executes 0 hooks when decision is closed", () => {
  let discoverCalled = false;
  let readMetaCalled = false;
  let skimCalled = false;

  const result = Gate.runIfPermitted({ open: false, reason: "extension-paused" }, {
    discover: () => { discoverCalled = true; return "root"; },
    readMeta: () => { readMetaCalled = true; return {}; },
    skim: () => { skimCalled = true; return []; },
  });

  assert.equal(result, null);
  assert.equal(discoverCalled, false);
  assert.equal(readMetaCalled, false);
  assert.equal(skimCalled, false);
});

test("runIfPermitted: executes hooks in sequence when decision is open", () => {
  const callOrder = [];

  const result = Gate.runIfPermitted({ open: true, reason: "open" }, {
    discover: () => { callOrder.push("discover"); return "fake-root"; },
    readMeta: () => { callOrder.push("readMeta"); return { title: "Test" }; },
    skim: (root) => { callOrder.push(`skim:${root}`); return [{ id: "1", text: "hi" }]; },
  });

  assert.deepEqual(callOrder, ["discover", "readMeta", "skim:fake-root"]);
  assert.deepEqual(result, {
    root: "fake-root",
    meta: { title: "Test" },
    blocks: [{ id: "1", text: "hi" }],
  });
});

function contentPage(incognito = false) {
  const reads = { discover: 0, skim: 0, dom: 0 };
  const messages = [], hellos = [], events = {};
  let time = 1000, receive, mutate, idle, checkRoot, debounce;
  const sandbox = {
    console, crypto, performance: { now: () => time },
    location: { origin: "https://mail.google.com", host: "mail.google.com" },
    document: new Proxy({ readyState: "complete", title: "Inbox", addEventListener() {} }, {
      get(target, key) { reads.dom++; return target[key]; },
    }),
    window: { addEventListener(type, fn) { events[type] = fn; } },
    chrome: {
      extension: { inIncognitoContext: incognito },
      runtime: {
        id: "fake-runtime-id",
        sendMessage(msg, cb) {
          messages.push(msg.kind);
          if (msg.kind === "hello") hellos.push(cb);
        },
        onMessage: { addListener(fn) { receive = fn; } },
      },
    },
    setInterval(fn) { checkRoot = fn; return 1; },
    clearInterval() { checkRoot = null; },
    setTimeout(fn) { debounce = fn; return 1; },
    clearTimeout() {},
    requestIdleCallback(fn) { idle = fn; return 1; },
    MutationObserver: class {
      constructor(fn) { mutate = fn; }
      observe() {}
      disconnect() {}
    },
    SolstoneAdapters: {
      adapterForHost: () => ({ name: "gmail" }),
      pickRoot() { reads.discover++; return { tagName: "DIV" }; },
    },
    SolstoneSkim: { skim() { reads.skim++; return [{ id: "1", text: "Inbox" }]; } },
    SolstoneCaptureGate: Gate,
    SolstoneHosts: globalThis.SolstoneHosts,
  };
  vm.runInNewContext(fs.readFileSync(new URL("../extension/content.js", import.meta.url), "utf8"), sandbox);
  const grant = {
    ok: true, lease: { token: "t", generation: "g", freshnessMs: 5000 },
    consentVersion: 1, livePatterns: ["*://mail.google.com/*"], hostCapture: "permitted",
    capturePermitted: true, captureEpoch: 1, connectionGeneration: 1, destinationGeneration: "g",
  };
  const worker = { id: sandbox.chrome.runtime.id };
  return {
    reads, messages, events,
    reply(at = time) {
      time = at;
      assert.equal(hellos.length, 1);
      hellos.shift()(grant);
      checkRoot?.();
    },
    withdraw() {
      receive({ kind: "leaseUpdate", lease: null, livePatterns: [], capturePermitted: false, captureEpoch: 2 }, worker);
    },
    tabGrant() { receive({ ...grant, kind: "leaseUpdate" }, { ...worker, tab: { id: 99 } }); },
    queueChange() {
      debounce = null;
      mutate([{ type: "childList" }]);
      debounce();
      assert.equal(typeof idle, "function");
      return idle;
    },
  };
}

test("gate: deferred callbacks stay closed", () => {
  for (const withdraw of [false, true]) {
    const page = contentPage();
    page.reply();
    assert.ok(page.reads.skim > 0);
    const callback = page.queueChange();
    page.reads.discover = page.reads.skim = 0;
    if (withdraw) page.withdraw();
    callback();
    assert.equal(page.reads.discover, withdraw ? 0 : 1);
    assert.equal(page.reads.skim, withdraw ? 0 : 1);
    if (withdraw) {
      page.events.resume();
      page.tabGrant();
      page.events.resume();
      assert.deepEqual(page.messages, ["hello", "skim"]);
      assert.equal(page.reads.discover, 0);
      assert.equal(page.reads.skim, 0);
    }
  }
});

test("gate: withdrawal closes a scheduled hello while getAll is pending", () => {
  // The worker publishes withdrawal synchronously, before the permission read settles.
  for (const withdraw of [false, true]) {
    const page = contentPage();
    if (withdraw) page.withdraw();
    page.reply();
    assert.equal(page.reads.discover > 0, !withdraw);
    assert.equal(page.reads.skim > 0, !withdraw);
  }
});

test("content: private windows send no messages and never touch the document", () => {
  const ordinary = contentPage();
  assert.deepEqual(ordinary.messages, ["hello"]);
  assert.ok(ordinary.reads.dom > 0);
  const privatePage = contentPage(true);
  assert.deepEqual(privatePage.messages, []);
  assert.deepEqual(privatePage.reads, { dom: 0, discover: 0, skim: 0 });
});

test("gate: reopen after pause snapshots", async () => {
  await resetDB();

  // Enqueue initial skim
  const b1 = await Outbox.enqueueSkim({
    inst: "inst-p",
    ctx: "ctx-p",
    destinationGeneration: "gen-1",
    senderUrl: "https://example.test/page",
    site: "example.test",
    title: "Title",
    adapter: "generic",
    blocks: [{ id: "1", type: "text", depth: 0, text: "Before Pause" }],
    nowMs: 1000,
  });
  assert.equal(b1.enqueued, true);

  // Pause
  await Outbox.markAllSnapshotRequired();

  // Next enqueued record after unpause must be segment_start
  const b2 = await Outbox.enqueueSkim({
    inst: "inst-p",
    ctx: "ctx-p",
    destinationGeneration: "gen-1",
    senderUrl: "https://example.test/page",
    site: "example.test",
    title: "Title",
    adapter: "generic",
    blocks: [{ id: "1", type: "text", depth: 0, text: "Before Pause" }, { id: "2", type: "text", depth: 0, text: "After Unpause" }],
    nowMs: 2000,
  });

  assert.equal(b2.enqueued, true);
  const all = await Outbox.getAll();
  assert.equal(all.length, 2);

  // First batch unchanged
  assert.equal(all[0].batchId, b1.batchId);
  assert.equal(all[0].records[0].t, "segment_start");
  assert.equal(all[0].records[0].blocks.length, 1);

  // Second batch is a snapshot (segment_start), not deltas!
  assert.equal(all[1].batchId, b2.batchId);
  assert.equal(all[1].records.length, 1);
  assert.equal(all[1].records[0].t, "segment_start");
  assert.equal(all[1].records[0].blocks.length, 2);
});

test("gate: solicited response after grantRequestMono + freshnessMs does not call discover/skim", () => {
  for (const arrival of [5999, 6000, 7000]) {
    const page = contentPage();
    page.reply(arrival);
    assert.equal(page.reads.discover > 0, arrival < 6000);
    assert.equal(page.reads.skim > 0, arrival < 6000);
  }
});

test("gate: resnapshot message makes 0 discover/skim calls when closed, 1 when open", async () => {
  let discoverCount = 0;
  let skimCount = 0;
  let messageListener = null;

  const fakeAdapters = {
    adapterForHost: () => ({ name: "gmail" }),
    pickRoot: () => {
      discoverCount++;
      return { tagName: "DIV", children: [{ nodeType: 3, nodeValue: "msg" }] };
    },
  };
  const fakeSkim = {
    skim: () => {
      skimCount++;
      return [{ id: "1", type: "message", depth: 0, text: "msg" }];
    },
  };

  const fakeChrome = {
    runtime: {
      id: "fake-runtime-id",
      sendMessage: () => {},
      onMessage: {
        addListener: (fn) => { messageListener = fn; },
      },
    },
  };

  const sandbox = {
    globalThis: null,
    console,
    crypto,
    performance: { now: () => 1000 },
    location: { origin: "https://mail.google.com", host: "mail.google.com" },
    document: { readyState: "loading", title: "Inbox", addEventListener: () => {}, visibilityState: "visible" },
    window: { addEventListener: () => {} },
    chrome: fakeChrome,
    setTimeout: (fn, ms) => { if (ms <= 1000) fn(); return 1; },
    clearTimeout: () => {},
    setInterval: (fn) => { fn(); return 1; },
    clearInterval: () => {},
    MutationObserver: class { observe() {} disconnect() {} },
    SolstoneAdapters: fakeAdapters,
    SolstoneSkim: fakeSkim,
    SolstoneCaptureGate: Gate,
    SolstoneHosts: globalThis.SolstoneHosts,
    SolstoneNativeBrowserConstants: globalThis.SolstoneNativeBrowserConstants,
    SolstoneNativeBrowser: globalThis.SolstoneNativeBrowser,
  };
  sandbox.globalThis = sandbox;

  const contentCode = fs.readFileSync(new URL("../extension/content.js", import.meta.url), "utf-8");
  vm.runInNewContext(contentCode, sandbox);

  assert.ok(messageListener);

  // Closed gate: resnapshot message
  messageListener({ kind: "resnapshot" }, { id: "fake-runtime-id" }, () => {});
  assert.equal(discoverCount, 0);
  assert.equal(skimCount, 0);

  // Open gate by delivering positive grant via leaseUpdate + hello response
  let helloCallback = null;
  fakeChrome.runtime.sendMessage = (msg, cb) => {
    if (msg.kind === "hello") helloCallback = cb;
  };
  messageListener(
    {
      kind: "leaseUpdate",
      lease: { token: "t1", generation: "gen-1", freshnessMs: 10000 },
      paused: false,
      consentVersion: 1,
      livePatterns: ["*://mail.google.com/*"],
      hostCapture: "permitted",
      capturePermitted: true,
    },
    { id: "fake-runtime-id" },
    () => {}
  );

  assert.ok(helloCallback);
  helloCallback({
    ok: true,
    lease: { token: "t1", generation: "gen-1", freshnessMs: 10000 },
    paused: false,
    consentVersion: 1,
    livePatterns: ["*://mail.google.com/*"],
    hostCapture: "permitted",
    capturePermitted: true,
  });

  // Reset counters after initial startObserving / doSkim
  discoverCount = 0;
  skimCount = 0;

  // Open gate: resnapshot message
  messageListener({ kind: "resnapshot" }, { id: "fake-runtime-id" }, () => {});
  assert.equal(discoverCount, 1);
  assert.equal(skimCount, 1);

  // The app's pause closes reading. A later resnapshot does not skim.
  messageListener(
    {
      kind: "leaseUpdate",
      lease: { token: "t1", generation: "gen-1", freshnessMs: 10000 },
      paused: false,
      consentVersion: 1,
      livePatterns: ["*://mail.google.com/*"],
      hostCapture: "paused",
      capturePermitted: false,
    },
    { id: "fake-runtime-id" },
    () => {}
  );
  discoverCount = 0;
  skimCount = 0;
  messageListener({ kind: "resnapshot" }, { id: "fake-runtime-id" }, () => {});
  assert.equal(discoverCount, 0);
  assert.equal(skimCount, 0);
});

test("the content script reads the page and puts nothing into it", async () => {
  const messageListeners = [];
  const windowListeners = {};
  const docListeners = {};
  const created = [];
  let skims = 0;
  const openState = { lease: { token: "t1", generation: "gen-1", freshnessMs: 10000 }, paused: false, consentVersion: 1,
    livePatterns: ["*://mail.google.com/*"], hostCapture: "permitted", capturePermitted: true };
  const sandbox = {
    globalThis: null, console, crypto,
    performance: { now: () => 1000 },
    location: { origin: "https://mail.google.com", host: "mail.google.com" },
    document: { readyState: "loading", title: "Inbox", visibilityState: "visible",
      addEventListener: (type, fn) => { docListeners[type] = fn; }, getElementById: () => null, createElement: (tag) => { created.push(tag); return {}; }, body: { appendChild: (node) => { created.push(node); } } },
    window: { addEventListener: (type, fn) => { windowListeners[type] = fn; } },
    chrome: { runtime: { id: "fake-runtime-id",
      sendMessage: (msg, cb) => { if (msg.kind === "hello" && typeof cb === "function") cb({ ok: true, ...openState }); },
      onMessage: { addListener: (fn) => messageListeners.push(fn) } } },
    requestIdleCallback: () => {},
    setTimeout: () => 1, clearTimeout: () => {}, setInterval: (fn) => { fn(); return 1; }, clearInterval: () => {},
    MutationObserver: class { observe() {} disconnect() {} },
    SolstoneAdapters: { adapterForHost: () => ({ name: "gmail" }), pickRoot: () => ({ tagName: "DIV", children: [] }) },
    SolstoneSkim: { skim: () => { skims++; return [{ id: "1", type: "message", depth: 0, text: "msg" }]; } },
    SolstoneCaptureGate: Gate,
    SolstoneHosts: globalThis.SolstoneHosts,
    SolstoneNativeBrowserConstants: globalThis.SolstoneNativeBrowserConstants,
    SolstoneNativeBrowser: globalThis.SolstoneNativeBrowser,
  };
  sandbox.globalThis = sandbox;
  vm.runInNewContext(fs.readFileSync(new URL("../extension/content.js", import.meta.url), "utf-8"), sandbox);
  (windowListeners.DOMContentLoaded || docListeners.DOMContentLoaded)();
  await new Promise((r) => queueMicrotask(r));
  const send = (msg) => { for (const listener of messageListeners) listener(msg, { id: "fake-runtime-id" }, () => {}); };
  send({ kind: "leaseUpdate", ...openState, paused: true });
  send({ kind: "setPaused", paused: false });
  send({ kind: "resnapshot" });
  // The page is read, and nothing is ever added to it.
  assert.ok(skims > 0);
  assert.deepEqual(created, []);
});

test("page leases require a generated bound and finite times without a codec", () => {
  const realm = {};
  vm.runInNewContext(fs.readFileSync(new URL("../extension/lib/gate.js", import.meta.url), "utf8"), realm);
  const lease = { token: "t", generation: "g", receivedAt: 0, freshnessMs: 5 };
  const check = (now, patch = {}) => realm.SolstoneCaptureGate.evaluateLease({ ...lease, ...patch }, now);
  assert.equal(check(1).reason, "stale");
  realm.SolstoneNativeBrowserConstants = {};
  assert.equal(check(1).reason, "stale");
  realm.SolstoneNativeBrowserConstants.FRESHNESS_MS_MAX = 5;
  assert.equal(check(4).ok, true);
  for (const now of [-1, 5, NaN, Infinity, "1"]) assert.equal(check(now).reason, "stale");
  for (const receivedAt of [Infinity, NaN, null, "0"]) assert.equal(check(1, { receivedAt }).reason, "stale");
  for (const freshnessMs of [0, -1, 1.5, 6, "5"]) assert.equal(check(1, { freshnessMs }).reason, "stale");
});
