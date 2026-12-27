// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import assert from "node:assert/strict";
import test from "node:test";
import vm from "node:vm";
import fs from "node:fs";
import { fileURLToPath } from "node:url";
import { join } from "node:path";
import { IDBFactory, IDBKeyRange } from "fake-indexeddb";
import { armClick, createMockChrome, pageGestureRequest } from "./mock_chrome.mjs";

const ROOT = fileURLToPath(new URL("..", import.meta.url));
const EXT_DIR = join(ROOT, "extension");

function readExtFile(relPath) {
  return fs.readFileSync(join(EXT_DIR, relPath), "utf8");
}

const MANIFEST = JSON.parse(fs.readFileSync(join(EXT_DIR, "manifest.json"), "utf8"));
const SCRIPT_LIST = MANIFEST.background.scripts;
const CONTENT_SCRIPT_FILES = [
  "native-browser/constants.js", "lib/blocks.js", "lib/hosts.js", "adapters.js",
  "skim.js", "lib/gate.js", "lib/page_facts.js", "content.js",
];

function createSandbox(mockChrome, isWorker = true, clock, { idb = new IDBFactory() } = {}) {
  const sandbox = {
    globalThis: null,
    console,
    crypto,
    performance: { now: () => clock ? clock.monotonic : Date.now() },
    Date: clock ? class extends Date { static now() { return clock.wall; } } : Date,
    chrome: mockChrome.chrome,
    setTimeout,
    clearTimeout,
    setInterval,
    clearInterval,
    indexedDB: idb,
    IDBKeyRange,
    TextEncoder,
    TextDecoder,
    structuredClone,
    URL,
  };
  sandbox.globalThis = sandbox;

  if (isWorker) {
    sandbox.importScripts = (...paths) => {
      for (const p of paths) {
        const code = readExtFile(p);
        vm.runInNewContext(code, sandbox, { filename: p });
      }
    };
  }

  return sandbox;
}

test("lifecycle (worker): evaluation registers listeners and inits without install/startup events", async () => {
  const mock = createMockChrome();
  const sandbox = createSandbox(mock, true);

  const bgCode = readExtFile("background.js");
  vm.runInNewContext(bgCode, sandbox, { filename: "background.js" });

  assert.ok(mock.listeners.onConnect.length > 0);
  assert.ok(mock.listeners.onMessage.length > 0);
  assert.ok(mock.listeners.onAlarm.length > 0);
  assert.ok(mock.listeners.onRemovedPerm.length > 0);

  const BG = sandbox.SolstoneBackground;
  assert.ok(BG);
  const port = await BG.ensureInit();
  assert.ok(port);
  assert.ok(port.inst);
  assert.match(port.inst, /^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/);
});

for (const event of ["onStartup", "onInstalled"]) {
  test(`lifecycle: ${event} retries a failed background initialization`, async () => {
    const mock = createMockChrome();
    const sandbox = createSandbox(mock);
    let attempts = 0;
    mock.chrome.alarms.create = async () => {
      if (++attempts === 1) throw new Error("alarm unavailable");
    };
    vm.runInNewContext(readExtFile("background.js"), sandbox);
    const bg = sandbox.SolstoneBackground;
    await assert.rejects(bg.ensureInit(), /alarm unavailable/);
    mock.listeners[event][0]({ reason: "install" });
    assert.equal(attempts, 2);
    assert.ok((await bg.ensureInit()).livePort);
  });
}

test("lifecycle (ordered scripts): manifest scripts load in order and initialize", async () => {
  const mock = createMockChrome();
  const sandbox = createSandbox(mock, false);

  for (const scriptPath of SCRIPT_LIST) {
    const code = readExtFile(scriptPath);
    vm.runInNewContext(code, sandbox, { filename: scriptPath });
  }

  const BG = sandbox.SolstoneBackground;
  assert.ok(BG);
  const port = await BG.ensureInit();
  assert.ok(port);
  assert.ok(port.inst);
});

for (const device of [
  { name: "iPhone", navigator: { userAgent: "Mozilla/5.0 (iPhone)", platform: "iPhone", maxTouchPoints: 5 }, agreed: 0 },
  { name: "a Mac", navigator: { userAgent: "Mozilla/5.0 (Macintosh)", platform: "MacIntel", maxTouchPoints: 0 }, agreed: 0 },
]) {
  test(`a fresh install on ${device.name} ${device.agreed ? "needs no separate agreement" : "still needs the agreement"}`, async () => {
    const mock = createMockChrome();
    const sandbox = createSandbox(mock, true);
    sandbox.navigator = device.navigator;
    vm.runInNewContext(readExtFile("background.js"), sandbox);
    const port = await sandbox.SolstoneBackground.ensureInit();
    let opened = 0;
    mock.chrome.runtime.openOptionsPage = () => { opened++; };
    const [installed] = mock.listeners.onInstalled;
    installed({ reason: "update" });
    assert.equal(opened, 0);
    installed({ reason: "install" });
    assert.equal(opened, device.name === "iPhone" ? 0 : 1);
    assert.equal(port.consentVersion, device.agreed);
  });
}

for (const device of [
  { name: "iPhone", navigator: { userAgent: "Mozilla/5.0 (iPhone)", platform: "iPhone", maxTouchPoints: 5 }, paints: false },
  { name: "a Mac", navigator: { userAgent: "Mozilla/5.0 (Macintosh)", platform: "MacIntel", maxTouchPoints: 0 }, paints: true },
]) {
  test(`the toolbar on ${device.name} ${device.paints ? "shows state" : "keeps its logo whatever the state"}`, async () => {
    const mock = createMockChrome();
    const sandbox = createSandbox(mock, true);
    sandbox.navigator = device.navigator;
    vm.runInNewContext(readExtFile("background.js"), sandbox);
    const bg = sandbox.SolstoneBackground;
    await bg.ensureInit();
    let calls = 0;
    mock.chrome.action.setIcon = async () => { calls++; };
    mock.chrome.action.setBadgeText = async () => { calls++; };
    mock.chrome.action.setTitle = async () => { calls++; };
    mock.chrome.action.enable = async () => { calls++; };
    mock.chrome.runtime.getURL = (path) => `safari-web-extension://${mock.chrome.runtime.id}/${path}`;
    mock.chrome.tabs.query = async () => [{ id: 101 }];
    const status = { ...states(bg).permitted, connectionGeneration: 1, handshake: "ready" };
    await bg.updateBadge(status);
    await bg.updateBadge(status);
    assert.equal(calls > 0, device.paints);
  });
}

for (const browser of [
  { name: "Safari", scheme: "safari-web-extension", redraws: [101, 202] },
  { name: "Chrome", scheme: "chrome-extension", redraws: [] },
]) {
  test(`a paint in ${browser.name} ${browser.redraws.length ? "redraws the button on each window's active tab" : "touches no tab's button"}`, async () => {
    const { mock, bg } = await startWorker();
    mock.chrome.runtime.getURL = (path) => `${browser.scheme}://${mock.chrome.runtime.id}/${path}`;
    const enabled = [];
    mock.chrome.action.enable = async (tabId) => { enabled.push(tabId); };
    mock.chrome.tabs.query = async (query) => query?.active ? [{ id: 101 }, { id: 202 }] : [];
    const { permitted, closed } = states(bg);
    await bg.updateBadge({ ...permitted, connectionGeneration: 1, handshake: "ready" });
    enabled.length = 0;
    await bg.updateBadge(closed);
    assert.deepEqual(enabled, browser.redraws);
  });
}

for (const isWorker of [true, false]) {
  test(`tab age survives ${isWorker ? "worker" : "ordered-script"} recreation with a reset performance clock`, async () => {
    const session = {};
    const firstWall = 1_800_000_000_000;
    async function boot(clock, tabs) {
      const mock = createMockChrome();
      mock.tabsList.splice(0, mock.tabsList.length, ...tabs);
      mock.chrome.tabs.query = (_query, callback) => {
        if (isWorker && callback) { callback(mock.tabsList); return; }
        return Promise.resolve(mock.tabsList);
      };
      mock.chrome.storage.session = {
        get: async key => structuredClone({ [key]: session[key] }),
        set: async value => Object.assign(session, structuredClone(value)),
      };
      const sandbox = createSandbox(mock, isWorker, clock);
      sandbox.indexedDB = new IDBFactory();
      sandbox.setTimeout = () => 1;
      sandbox.setInterval = () => 1;
      if (isWorker) vm.runInNewContext(readExtFile("background.js"), sandbox);
      else for (const path of SCRIPT_LIST) vm.runInNewContext(readExtFile(path), sandbox);
      const starts = [];
      const start = sandbox.SolstoneTabAge.start;
      sandbox.SolstoneTabAge.start = (...args) => {
        const pending = start(...args);
        starts.push(pending);
        return pending;
      };
      const port = await sandbox.SolstoneBackground.ensureInit();
      await Promise.all(starts);
      return { mock, sandbox, port };
    }
    const clock = { wall: firstWall, monotonic: 600_000 };
    const first = await boot(clock, [{ id: 101 }]);
    clock.wall += 120_000;
    clock.monotonic += 120_000;
    let created;
    const noteCreated = first.sandbox.SolstoneTabAge.noteCreated;
    first.sandbox.SolstoneTabAge.noteCreated = (...args) => (created = noteCreated(...args));
    first.mock.listeners.onCreatedTab[0]({ id: 102 });
    await created;

    const second = await boot({ wall: firstWall + 300_000, monotonic: 25 }, [{ id: 101 }, { id: 102 }]);
    const { sandbox, port } = second;
    const origin = "https://example.com";
    Object.assign(port, {
      consentVersion: 1,
      hostCapture: "permitted",
      capturePermitted: true,
      connectionToken: "token",
      destinationGeneration: "generation",
      lease: { token: "token", generation: "generation", receivedAt: 25, freshnessMs: 10000 },
      livePatterns: ["*://*.example.com/*"],
      fence: null,
    });
    const deps = { runtimeId: second.mock.chrome.runtime.id, port, confirmRealm: async () => true };
    for (const [id, age] of [[101, 300_000], [102, 180_000]]) {
      const sender = { id: deps.runtimeId, tab: { id }, frameId: 0, url: `${origin}/page`, origin };
      const identity = { realmToken: `realm-${id}`, documentKey: "0123456789abcdef0123456789abcdef" };
      const hello = await sandbox.SolstoneRouter.route({ kind: "hello", ...identity }, sender, deps);
      assert.equal(hello.ok, true, JSON.stringify(hello));
      const skim = await sandbox.SolstoneRouter.route({ kind: "skim", ...identity,
        captureEpoch: port.captureEpoch, connectionGeneration: port.connectionGeneration,
        destinationGeneration: port.destinationGeneration, leaseToken: port.lease.token,
        blocks: [{ id: "1", type: "text", depth: 0, text: `Synthetic tab ${id}` }],
      }, sender, deps);
      assert.equal(skim.ok, true, JSON.stringify(skim));
      const rows = await sandbox.SolstoneNativeOutbox.getAll();
      const record = rows.find(row => row.records[0].tab.id === id).records[0];
      assert.equal(record.tab.age_ms, age);
    }
  });
}

test("lifecycle: status onConnect rejects content sender and serves trusted extension page", async () => {
  const mock = createMockChrome();
  const sandbox = createSandbox(mock, true);
  const bgCode = readExtFile("background.js");
  vm.runInNewContext(bgCode, sandbox);
  const BG = sandbox.SolstoneBackground;
  await BG.ensureInit();

  let contentDisconnected = false;
  const contentPort = {
    name: "status",
    sender: { id: "fgfnkcefedeheoeamppkiiloncfekakf", tab: { id: 1 }, url: "https://example.com" },
    disconnect: () => { contentDisconnected = true; },
    postMessage: () => {},
    onDisconnect: { addListener: () => {} },
  };

  for (const fn of mock.listeners.onConnect) {
    fn(contentPort);
  }
  assert.equal(contentDisconnected, true);

  let trustedReceived = null;
  const trustedPort = {
    name: "status",
    sender: { id: "fgfnkcefedeheoeamppkiiloncfekakf", url: "chrome-extension://fgfnkcefedeheoeamppkiiloncfekakf/popup.html" },
    disconnect: () => {},
    postMessage: (msg) => { trustedReceived = msg; },
    onDisconnect: { addListener: () => {} },
  };

  for (const fn of mock.listeners.onConnect) {
    fn(trustedPort);
  }
  await new Promise((r) => setTimeout(r, 10));
  assert.ok(trustedReceived);
  assert.equal(trustedReceived.type, "status");
  assert.ok(trustedReceived.status);
});

test("lifecycle: stale tab query cannot replace a newer unknown projection", async () => {
  const {mock, bg} = await startWorker();
  const pending = [];
  mock.chrome.tabs.query = (_query, callback) => { pending.push(callback); };
  mock.listeners.onUpdatedTab[0]();
  mock.listeners.onUpdatedTab[0]();
  const [older, newer] = pending;
  mock.chrome.runtime.lastError = {message:"fixture query failure"};
  newer(undefined);
  delete mock.chrome.runtime.lastError;
  const unknown = bg.port.getStatus().openTabs;
  assert.equal(unknown.known, false);
  assert.equal(unknown.anyGrantedTabOpen, null);
  older([{id:7, url:"https://example.com/"}]);
  const afterStale = bg.port.getStatus().openTabs;
  assert.equal(afterStale.generation, unknown.generation);
  assert.equal(afterStale.known, false);
});

test("lifecycle: init does not connect if inst DB.put fails", async () => {
  const mock = createMockChrome();
  let connectNativeCalled = false;
  mock.chrome.runtime.connectNative = () => {
    connectNativeCalled = true;
    return {
      postMessage: () => {},
      disconnect: () => {},
      onMessage: { addListener: () => {} },
      onDisconnect: { addListener: () => {} },
    };
  };

  const sandbox = createSandbox(mock, true);
  const bgCode = readExtFile("background.js");
  vm.runInNewContext(bgCode, sandbox);
  const BG = sandbox.SolstoneBackground;
  await BG.ensureInit();

  const DB = sandbox.SolstoneDB;
  await DB.clear("meta");
  DB.put = async (store, val, key) => {
    if (store === "meta" && key === "inst") {
      throw new Error("disk full");
    }
    return true;
  };

  connectNativeCalled = false;
  await assert.rejects(async () => {
    await BG.doInit();
  }, /disk full/);

  assert.equal(connectNativeCalled, false);
});


async function startWorker(cfg, { noGrants = false, idb } = {}) {
  const mock = createMockChrome();
  if (cfg) mock.storageData.cfg = cfg;
  if (noGrants) mock.grantedPermissions.clear();
  const sandbox = createSandbox(mock, true, undefined, { idb });
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  await new Promise(resolve => setImmediate(resolve));
  return {mock, sandbox, bg};
}
function deferred() {
  let resolve, reject;
  const promise = new Promise((r, j) => { resolve = r; reject = j; });
  return {promise, resolve, reject};
}
function states(bg) {
  const permitted = {...bg.port.getStatus(), everConnected:true, connected:true, hostCapture:"permitted",
    capturePermitted:true, consentVersion:1, grantedOrigins:["https://example.com"],
    chosenOrigins:["https://example.com"],
    gate:{open:true}, lease:{token:"t",generation:"g",receivedAt:100,freshnessMs:15000}};
  return {permitted, closed:{...permitted, everConnected:true, connected:false, hostCapture:null,
    capturePermitted:false, lease:null, gate:{open:false}}};
}

test("lifecycle: a failed save does not poison the next config operation", async () => {
  const {mock,bg} = await startWorker();
  let writes = 0;
  mock.chrome.storage.local.set = async value => {
    if (++writes === 1) throw Error("fixture storage failure");
    Object.assign(mock.storageData,value);
  };
  await assert.rejects(bg.setCfg({paused:true}), /fixture storage failure/);
  await bg.setCfg({pauseWithApp:false});
  assert.equal(writes,2);
  assert.equal((await bg.getCfg()).pauseWithApp,false);
});

test("lifecycle: a delayed tab query cannot publish superseded authority", async () => {
  const {mock,bg} = await startWorker();
  const callbacks=[];
  mock.chrome.tabs.query=(_query,cb)=>{callbacks.push(cb);};
  mock.sentTabMessages.length=0;
  const {permitted,closed}=states(bg);
  await bg.updateBadge(permitted); await bg.updateBadge(closed);
  assert.equal(mock.sentTabMessages.at(-1).msg.capturePermitted,false);
  const delivered = mock.sentTabMessages.length;
  callbacks[1](mock.tabsList); callbacks[0](mock.tabsList);
  assert.equal(mock.sentTabMessages.length,delivered);
  assert.equal(mock.sentTabMessages.at(-1).msg.capturePermitted,false);
});

test("lifecycle: authority closes while action painting is stalled, final icon is current", async () => {
  const {mock,bg}=await startWorker(), stalled=deferred(), entered=deferred();
  let calls=0, icon;
  mock.chrome.action.setIcon=async value=>{
    if (++calls===1) {entered.resolve(); await stalled.promise;}
    icon=value.path[16];
  };
  const {permitted,closed}=states(bg);
  const old=bg.updateBadge(permitted);
  // The paint waits on a timer that doesn't keep Node running, and Node 22 exits first.
  const awake=setTimeout(()=>{},5000);
  await entered.promise;
  clearTimeout(awake);
  const current=bg.updateBadge(closed);
  assert.equal(mock.sentTabMessages.at(-1).msg.capturePermitted,false);
  stalled.resolve(); await Promise.all([old,current]);
  assert.equal(icon,"icons/icon-offline-16.png");
});


test("lifecycle: restart loads loss notice and prunes orphan producer text", async () => {
  const idb = new IDBFactory();
  const first = await startWorker(undefined, { idb });
  const db = first.sandbox.SolstoneDB;
  await db.put("meta",{seq:7,reason:"oversize",count:3},"lossNotice");
  await db.put("producer",{contextKey:"orphan",blocks:[{text:"fixture"}]});
  const second = await startWorker(undefined, { idb });
  assert.equal(second.bg.port.getStatus().lossNotice.seq,7);
  assert.equal(second.bg.port.getStatus().lossNotice.count,3);
  assert.equal((await second.sandbox.SolstoneDB.getAll("producer")).length,0);
});

test("lifecycle: doInit retains held outbox batches without recording expiry loss", async () => {
  const { bg, sandbox } = await startWorker();
  const DB = sandbox.SolstoneDB;
  await DB.clear("outbox");
  await DB.clear("producer");
  await DB.del("meta", "lossNotice");
  const batchId = "0123456789abcdef0123456789abcdef";
  await DB.put("outbox", {
    batchId, seq: 1, inst: "00000000-0000-0000-0000-000000000001", ctx: "held-after-init",
    destinationGeneration: "generation-old", queuedAtMs: 1000, records: [], snapshotRecords: [],
    bytes: 1, sendSnapshot: false,
  });
  await bg.doInit();
  assert.ok(await DB.get("outbox", batchId));
  assert.equal(await DB.get("meta", "lossNotice"), undefined);
});

function openGate(port) {
  port.hostCapture = "permitted";
  port.capturePermitted = true;
  port.consentVersion = 1;
  port.paused = false;
  port.pressure = { active: false };
  port.lease = { token: "t", generation: "g", receivedAt: port.now(), freshnessMs: 10000 };
}

test("lifecycle: an open tab that cannot answer after injection asks for a reload", async () => {
  for (const [label, tab, reply, expected] of [
    ["answers", {id: 101, url: "https://example.com/page", status: "complete"}, {ok: true}, "ready"],
    ["stranded", {id: 101, url: "https://example.com/page", status: "complete"}, undefined, "reload"],
    ["refused", {id: 101, url: "https://example.com/page", status: "complete"}, new Error("no receiver"), "reload"],
    ["still loading", {id: 101, url: "https://example.com/page", status: "loading"}, undefined, "ready"],
    ["private", {id: 101, url: "https://example.com/page", status: "complete", incognito: true}, undefined, "ready"],
  ]) {
    const {mock, sandbox, bg} = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
    const port = bg.port;
    openGate(port);
    mock.grantedPermissions.add("*://example.com/*");
    mock.chrome.tabs.query = async () => [tab];
    const pings = [];
    mock.chrome.tabs.sendMessage = async (tabId, msg, options) => {
      pings.push({tabId, msg, options});
      if (msg?.kind !== "ping") return undefined;
      if (reply instanceof Error) throw reply;
      return reply;
    };
    await bg.beginRead();
    await new Promise((resolve) => setImmediate(resolve));
    const rowOrigin = "https://example.com";
    if (expected === "ready") assert.equal(port.registration[rowOrigin], undefined, label);
    else assert.equal(port.registration[rowOrigin], "reload", label);
    const asked = pings.filter((p) => p.msg?.kind === "ping");
    assert.equal(asked.length, tab.status === "complete" && !tab.incognito ? 1 : 0, label);
    if (asked.length) assert.equal(asked[0].options?.frameId, 0, label);
    if (expected === "reload") {
      const row = sandbox.SolstoneStatus.siteRow(rowOrigin, port.getStatus());
      assert.equal(row.kind, "reload-tab", label);
    }
  }
});

test("a subdomain tab's reload row is the covering grant's row origin", async () => {
  const {mock, sandbox, bg} = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  const port = bg.port;
  openGate(port);
  const tab = { id: 7, url: "https://login.bank.com/home", status: "complete" };
  mock.chrome.tabs.query = async () => [tab];
  mock.chrome.tabs.sendMessage = async (_tabId, msg) => (msg?.kind === "ping" ? undefined : undefined);
  mock.grantedPermissions.add("*://*.bank.com/*");
  await bg.beginRead();
  await new Promise((resolve) => setImmediate(resolve));
  assert.equal(port.registration["https://bank.com"], "reload");
  assert.equal(port.registration["https://login.bank.com"], undefined);
  assert.equal(sandbox.SolstoneStatus.siteRow("https://bank.com", port.getStatus()).kind, "reload-tab");
});

test("a registration that throws keeps a failed row on the grant's row origin", async () => {
  const {mock, sandbox, bg} = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  const port = bg.port;
  openGate(port);
  mock.chrome.scripting.registerContentScripts = async () => { throw new Error("Invalid match pattern"); };
  mock.grantedPermissions.add("*://*.bank.com/*");
  await bg.beginRead();
  assert.equal(port.registration["https://bank.com"], "failed");
  assert.equal(port.registration["https://login.bank.com"], undefined);
  const row = sandbox.SolstoneStatus.siteRow("https://bank.com", port.getStatus());
  assert.equal(row.kind, "error");
  assert.notEqual(row.label, "failed");
});

test("a script records its result on every row origin it serves", async () => {
  const {mock, bg} = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  openGate(bg.port);
  mock.tabsList = [{ id: 7, url: "https://bank.com/home", status: "complete" }];
  mock.chrome.tabs.query = async () => mock.tabsList;
  mock.chrome.tabs.sendMessage = async (_tabId, msg) => (msg?.kind === "ping" ? undefined : undefined);
  mock.grantedPermissions.add("https://bank.com/*");
  mock.grantedPermissions.add("http://bank.com/*");
  await bg.beginRead();
  assert.equal(bg.port.registration["https://bank.com"], "reload");
  assert.equal(bg.port.registration["http://bank.com"], "reload");
  const scripts = await mock.chrome.scripting.getRegisteredContentScripts();
  assert.equal(scripts.length, 1);
  assert.equal(scripts[0].id, "cs-bank.com");
});

test("a plain owner registers each non-broad grant with its scheme and host", async () => {
  const cases = [
    ["*://localhost/*", "cs-localhost", ["*://localhost/*"]],
    ["*://192.168.1.5/*", "cs-192.168.1.5", ["*://192.168.1.5/*"]],
    ["*://router.local/*", "cs-router.local", ["*://router.local/*"]],
    ["*://bank.com/*", "cs-bank.com", ["*://bank.com/*"]],
    ["https://bank.com/*", "cs-bank.com", ["https://bank.com/*"]],
    ["https://*.bank.com/*", "cs-bank.com", ["https://*.bank.com/*"]],
  ];
  for (const [pattern, id, matches] of cases) {
    const {mock, bg} = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
    mock.grantedPermissions.add(pattern);
    await bg.beginRead();
    const scripts = await mock.chrome.scripting.getRegisteredContentScripts();
    assert.equal(scripts.length, 1, pattern);
    assert.equal(scripts[0].id, id, pattern);
    assert.deepEqual(scripts[0].matches, matches, pattern);
    assert.equal(scripts[0].excludeMatches, undefined, pattern);
  }
});

test("a port-bearing grant registers the portless host and keeps the gate's port", async () => {
  const {mock, sandbox, bg} = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  mock.grantedPermissions.add("*://localhost:5015/*");
  await bg.beginRead();
  const scripts = await mock.chrome.scripting.getRegisteredContentScripts();
  const script = scripts.find((item) => item.id === "cs-localhost");
  assert.ok(script);
  assert.deepEqual(script.matches, ["*://localhost/*"]);
  const Hosts = sandbox.SolstoneHosts;
  assert.equal(Hosts.originGranted(bg.port, "http://localhost:8080"), false);
  assert.equal(Hosts.originGranted(bg.port, "http://localhost:5015"), true);
  assert.equal(Object.hasOwn(mock.storageData.cfg, "grantWatch"), false);
  assert.deepEqual(Array.from(mock.storageData.grantWatch.patterns), ["*://localhost:5015/*"]);
});

test("patterns for one host share a script and widening updates matches", async () => {
  const {mock, bg} = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  mock.chrome.tabs.sendMessage = async () => ({ ok: true });
  mock.grantedPermissions.add("https://bank.com/*");
  await bg.beginRead();
  mock.grantedPermissions.add("*://bank.com/*");
  mock.grantedPermissions.add("*://*.bank.com/*");
  await bg.beginRead();
  let scripts = await mock.chrome.scripting.getRegisteredContentScripts();
  assert.equal(scripts.length, 1);
  assert.equal(scripts[0].id, "cs-bank.com");
  assert.deepEqual(scripts[0].matches, ["*://*.bank.com/*", "*://bank.com/*", "https://bank.com/*"].sort());
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*.bank.com/*");
  await bg.beginRead();
  scripts = await mock.chrome.scripting.getRegisteredContentScripts();
  assert.equal(scripts.length, 1);
  assert.equal(scripts[0].id, "cs-bank.com");
  assert.deepEqual(scripts[0].matches, ["*://*.bank.com/*"]);
});

test("every site registers cs-all-sites, and one scheme plus a site registers only that site", async () => {
  const all = await startWorker({ siteGrant: "live", fence: null, excludedHosts: ["bank.com", "myhost.local", "localhost", "192.168.1.1", "[::1]"] }, { noGrants: true });
  all.mock.grantedPermissions.add("*://*/*");
  await all.bg.beginRead();
  const allScripts = await all.mock.chrome.scripting.getRegisteredContentScripts();
  assert.equal(allScripts.length, 1);
  assert.equal(allScripts[0].id, "cs-all-sites");
  assert.deepEqual(allScripts[0].matches, ["*://*/*"]);
  assert.deepEqual(allScripts[0].excludeMatches, [
    "*://*.bank.com/*", "*://*.localhost/*", "*://*.myhost.local/*", "*://192.168.1.1/*", "*://[::1]/*",
  ]);

  const one = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  one.mock.grantedPermissions.add("http://*/*");
  one.mock.grantedPermissions.add("*://*.bank.com/*");
  await one.bg.beginRead();
  const scripts = await one.mock.chrome.scripting.getRegisteredContentScripts();
  assert.equal(scripts.some((item) => item.id === "cs-all-sites"), false);
  const bank = scripts.find((item) => item.id === "cs-bank.com");
  assert.ok(bank);
  assert.deepEqual(bank.matches, ["*://*.bank.com/*"]);
  assert.equal(one.sandbox.SolstoneHosts.originGranted(one.bg.port, "https://bank.com"), true);
  assert.equal(one.bg.port.broadGrant, true);
  const tabs = await one.mock.chrome.tabs.query({});
  assert.equal(Object.hasOwn(tabs[0], "url"), false);
});

test("a fence registers the entry host in the turn it is added", async () => {
  const fence = {
    entries: [], exact: [], exactKnown: true, siteWide: [], declined: [],
    answered: false, sawMore: false, cleanAt: null,
  };
  const mock = createMockChrome();
  mock.storageData.cfg = { siteGrant: "live", fence };
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*/*");
  mock.grantedPermissions.add("*://*.other.com/*");
  const sandbox = createSandbox(mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  await new Promise((resolve) => setImmediate(resolve));
  assert.equal(mock.registeredScripts.has("cs-other.com"), false);
  assert.equal(mock.registeredScripts.has("cs-bank.com"), false);
  assert.equal(mock.registeredScripts.has("cs-all-sites"), false);

  bg.port.consentVersion = 1;
  const optionsSender = { id: mock.chrome.runtime.id, url: `chrome-extension://${mock.chrome.runtime.id}/options.html` };
  const added = await new Promise((resolve) => mock.listeners.onMessage[0](
    { cmd: "addGrantedOrigin", origin: "https://bank.com" },
    optionsSender,
    resolve,
  ));
  assert.equal(added.ok, true, JSON.stringify(added));
  assert.ok(bg.port.fence.entries.includes("https://bank.com"));
  const scripts = await mock.chrome.scripting.getRegisteredContentScripts();
  assert.equal(scripts.some((item) => item.id === "cs-other.com"), false);
  assert.equal(scripts.some((item) => item.id === "cs-all-sites"), false);
  const bank = scripts.find((item) => item.id === "cs-bank.com");
  assert.ok(bank);
  assert.deepEqual(bank.matches, ["*://*.bank.com/*"]);
});

test("an unchanged wake does not register, unregister, inject, or fan out, and hello still admits the site", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = { siteGrant: "live", fence: null };
  mock.storageData.grantWatch = { patterns: ["*://bank.com/*"], injectedVersion: MANIFEST.version };
  mock.tabsList.splice(0, mock.tabsList.length, { id: 101, url: "https://bank.com/page" });
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://bank.com/*");
  mock.registeredScripts.set("cs-bank.com", {
    id: "cs-bank.com",
    matches: ["*://bank.com/*"],
    js: CONTENT_SCRIPT_FILES,
    runAt: "document_idle",
    allFrames: true,
    persistAcrossSessions: true,
  });
  let registerCalls = 0;
  let unregisterCalls = 0;
  let executeCalls = 0;
  const origReg = mock.chrome.scripting.registerContentScripts;
  const origUnreg = mock.chrome.scripting.unregisterContentScripts;
  const origExec = mock.chrome.scripting.executeScript;
  mock.chrome.scripting.registerContentScripts = async (...args) => { registerCalls++; return origReg(...args); };
  mock.chrome.scripting.unregisterContentScripts = async (...args) => { unregisterCalls++; return origUnreg(...args); };
  mock.chrome.scripting.executeScript = async (...args) => { executeCalls++; return origExec(...args); };
  mock.chrome.tabs.sendMessage = (tabId, msg, ...args) => {
    mock.sentTabMessages.push({ tabId, msg });
    if (msg?.kind === "confirmRealm") {
      const cb = typeof args[0] === "function" ? args[0] : (typeof args[1] === "function" ? args[1] : null);
      if (cb) cb({ realmToken: "r" });
      return Promise.resolve({ realmToken: "r" });
    }
    const cb = typeof args[0] === "function" ? args[0] : (typeof args[1] === "function" ? args[1] : null);
    if (cb) cb();
    return Promise.resolve();
  };
  const sandbox = createSandbox(mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  await new Promise((resolve) => setImmediate(resolve));
  const fanout = () => mock.sentTabMessages.filter((item) => item.msg?.kind === "resnapshot").length;
  assert.equal(registerCalls, 0);
  assert.equal(unregisterCalls, 0);
  assert.equal(executeCalls, 0);
  assert.equal(fanout(), 0);
  const sender = { id: mock.chrome.runtime.id, tab: { id: 101 }, frameId: 0, url: "https://bank.com/page", origin: "https://bank.com" };
  const hello = await new Promise((resolve) => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    sender,
    resolve,
  ));
  assert.equal(hello.ok, true);
  assert.equal(registerCalls, 0);
  assert.equal(unregisterCalls, 0);
  assert.equal(executeCalls, 0);
  assert.equal(fanout(), 0);
  assert.equal(sandbox.SolstoneHosts.originGranted(bg.port, "https://bank.com"), true);
});

test("a stored grant list plus a failed read stays closed at hello", async () => {
  const mock = createMockChrome({ getAllThrows: true });
  mock.storageData.cfg = { siteGrant: "live", fence: null };
  mock.storageData.grantWatch = { patterns: ["*://bank.com/*"], injectedVersion: "0.0.1" };
  mock.grantedPermissions.clear();
  let executeCalls = 0;
  mock.chrome.scripting.executeScript = async () => { executeCalls++; };
  const sandbox = createSandbox(mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  await new Promise((resolve) => setImmediate(resolve));
  assert.deepEqual(Array.from(bg.port.livePatterns), []);
  assert.equal(bg.port.broadGrant, false);
  assert.equal(executeCalls, 0);
  assert.equal(mock.storageData.grantWatch.injectedVersion, "0.0.1");
  assert.equal(sandbox.SolstoneHosts.originGranted(bg.port, "https://bank.com"), false);
  const sender = { id: mock.chrome.runtime.id, tab: { id: 101 }, frameId: 0, url: "https://bank.com/page", origin: "https://bank.com" };
  const hello = await new Promise((resolve) => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    sender,
    resolve,
  ));
  assert.equal(hello.ok, false);
  assert.equal(hello.error, "origin_not_granted");
  assert.deepEqual(Array.from(bg.port.livePatterns), []);
  assert.equal(executeCalls, 0);
});

test("a failed registration is retried on the next wake and still skips the grant fan-out", async () => {
  const {mock, bg} = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  mock.grantedPermissions.add("*://bank.com/*");
  await bg.beginRead();
  mock.registeredScripts.clear();
  mock.sentTabMessages.length = 0;
  let registers = 0;
  mock.chrome.scripting.registerContentScripts = async () => {
    registers++;
    throw new Error("Invalid match pattern");
  };
  await bg.beginRead();
  await bg.beginRead();
  assert.equal(registers, 2);
  assert.equal(mock.sentTabMessages.filter((item) => item.msg?.kind === "resnapshot").length, 0);
  assert.equal(mock.registeredScripts.has("cs-bank.com"), false);
});

test("a stalled register still publishes the new lease", async () => {
  const {mock, bg} = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  let release;
  const hung = new Promise((resolve) => { release = resolve; });
  let started = false;
  mock.chrome.scripting.registerContentScripts = async () => {
    started = true;
    await hung;
  };
  mock.grantedPermissions.add("*://bank.com/*");
  mock.sentTabMessages.length = 0;
  const pending = bg.beginRead();
  for (let i = 0; i < 30 && !started; i++) await new Promise((resolve) => setImmediate(resolve));
  assert.equal(started, true);
  const lease = mock.sentTabMessages.find((item) => item.msg?.kind === "leaseUpdate");
  assert.ok(lease);
  assert.ok(lease.msg.livePatterns.includes("*://bank.com/*"));
  release();
  await pending;
});

test("an update re-injects once into granted tabs, and the same version injects nothing", async () => {
  function fencedMock(injectedVersion) {
    const mock = createMockChrome();
    mock.storageData.cfg = {
      siteGrant: "live",
      excludedHosts: ["left.example"],
      fence: {
        entries: ["https://bank.com"],
        exact: ["https://bank.com"],
        exactKnown: true,
        siteWide: [],
        declined: [],
        answered: false,
        sawMore: false,
        cleanAt: null,
      },
    };
    mock.storageData.grantWatch = { patterns: ["*://*/*"], injectedVersion };
    mock.grantedPermissions.clear();
    mock.grantedPermissions.add("*://*/*");
    mock.registeredScripts.set("cs-bank.com", {
      id: "cs-bank.com",
      matches: ["*://*.bank.com/*"],
      js: CONTENT_SCRIPT_FILES,
      runAt: "document_idle",
      allFrames: true,
      persistAcrossSessions: true,
    });
    mock.tabsList.splice(0, mock.tabsList.length,
      { id: 1, url: "https://bank.com/home" },
      { id: 2, url: "https://other.com/home" },
      { id: 3, url: "https://left.example/home" },
      { id: 4, url: "https://bank.com/private", incognito: true },
      { id: 5 },
    );
    const injected = [];
    let registerCalls = 0;
    mock.chrome.scripting.registerContentScripts = async () => { registerCalls++; };
    mock.chrome.scripting.executeScript = async (details) => { injected.push(details?.target?.tabId); };
    return { mock, injected, registerCalls: () => registerCalls };
  }

  const first = fencedMock(null);
  const sandbox = createSandbox(first.mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  await sandbox.SolstoneBackground.ensureInit();
  await new Promise((resolve) => setImmediate(resolve));
  assert.deepEqual(first.injected, [1]);
  assert.equal(first.registerCalls(), 0);
  assert.equal(first.mock.storageData.grantWatch.injectedVersion, MANIFEST.version);

  const again = fencedMock(MANIFEST.version);
  const sandboxAgain = createSandbox(again.mock);
  vm.runInNewContext(readExtFile("background.js"), sandboxAgain);
  await sandboxAgain.SolstoneBackground.ensureInit();
  await new Promise((resolve) => setImmediate(resolve));
  assert.deepEqual(again.injected, []);
  assert.equal(again.registerCalls(), 0);
});

test("lifecycle: permission prompt onAdded followed by add completes with matching epochs", async () => {
  const {mock, sandbox, bg} = await startWorker();
  mock.grantedPermissions.delete("*://*/*");
  const port = bg.port;
  port.hostCapture = "permitted";
  port.capturePermitted = true;
  port.consentVersion = 1;
  port.lease = {token:"t", generation:"g", receivedAt:port.now(), freshnessMs:10000};
  const id = mock.chrome.runtime.id;
  const sender = {id, url:`chrome-extension://${id}/popup.html`};
  const origin = "https://first.example";
  const pattern = "*://*.first.example/*";
  const deps = {runtimeId:id, port, setCfg:bg.setCfg, beginRead:bg.beginRead};
  vm.runInNewContext(readExtFile("lib/popup_view.js"), sandbox);
  const commands = [];
  const added = await sandbox.SolstonePopupView.grantSite(origin, {
    status:port.getStatus(),
    cmd: (message) => {
      const pending = sandbox.SolstoneRouter.route(message, sender, deps);
      commands.push(pending);
      return pending;
    },
    requestPermission: async (request) => {
      assert.deepEqual(Array.from(request.origins), [pattern]);
      mock.grantedPermissions.add(pattern);
      await mock.listeners.onAddedPerm[0]({origins:[pattern]});
      return true;
    },
  });
  await Promise.all(commands);
  assert.equal(added.ok, true, JSON.stringify(added));
  assert.equal(sandbox.SolstoneHosts.originGranted(port, origin), true);
});


function contentHarness(Gate) {
  let t = 0,
    reads = 0,
    listener,
    readReply;
  const requests = [],
    intervals = new Map(),
    sent = [],
    documentListeners = [],
    windowListeners = [];
  let id = 0;
  const ctx = {
    crypto,
    console,
    URL,
    performance: { now: () => t },
    location: { origin: "https://example.com", host: "example.com" },
    document: {
      readyState: "complete",
      visibilityState: "visible",
      title: "Example",
      addEventListener(type, fn) {
        documentListeners.push({ type, fn });
      },
      getElementById() {
        return null;
      },
    },
    window: {
      addEventListener(type, fn) {
        windowListeners.push({ type, fn });
      },
    },
    chrome: {
      runtime: {
        id: "ext",
        sendMessage(m, cb) {
          if (m.kind === "hello") requests.push(cb);
          else {
            sent.push(m);
            if (m.kind === "read") readReply = cb;
          }
        },
        onMessage: {
          addListener(fn) {
            listener = fn;
          },
        },
      },
    },
    setTimeout() {
      return ++id;
    },
    clearTimeout() {},
    setInterval(fn) {
      intervals.set(++id, fn);
      return id;
    },
    clearInterval(id) {
      intervals.delete(id);
    },
    MutationObserver: class {
      observe() {}
      disconnect() {}
    },
    SolstoneCaptureGate: Gate,
    SolstoneAdapters: {
      adapterForHost() {
        return { name: "generic" };
      },
      pickRoot() {
        reads++;
        return { tagName: "DIV", children: [{}] };
      },
    },
    SolstoneSkim: {
      skim() {
        return [{ id: "1", type: "text", depth: 0, text: "Hello" }];
      },
    },
  };
  vm.runInNewContext(fs.readFileSync(ROOT + "/extension/lib/hosts.js", "utf8"), ctx);
  vm.runInNewContext(
    fs.readFileSync(ROOT + "/extension/content.js", "utf8"),
    ctx,
  );
  return {
    requests,
    sent,
    setTime(x) {
      t = x;
    },
    msg(m) {
      listener(m, { id: "ext" }, () => {});
    },
    tick() {
      for (const fn of [...intervals.values()]) fn();
    },
    failRead(error) {
      readReply?.({ ok: false, error });
    },
    finishRead(res) {
      readReply?.(res || { ok: true });
    },
    executeRead() {
      const read = sent.filter((m) => m.kind === "read").at(-1);
      return ctx.__solstoneAuthorizedRead(read.realmToken, read.documentKey, read);
    },
    showVisible() {
      ctx.document.visibilityState = "visible";
      for (const entry of documentListeners) {
        if (entry.type === "visibilitychange") entry.fn();
      }
    },
    pageshow(event) {
      for (const entry of windowListeners) {
        if (entry.type === "pageshow") entry.fn(event || {});
      }
    },
    intervalsArmed() {
      return intervals.size;
    },
    get reads() {
      return reads;
    },
  };
}

test("tab facts prune only previously known closed document fingerprints",async()=>{
 const {bg,mock}=await startWorker();const origin="https://gc.example";
 const observe = documentId => bg.port.enqueueObservedSkim({
   inst:bg.port.inst, ctx:"ctx-88", destinationGeneration:"gen-1", senderUrl:origin+"/",
   site:"gc.example", title:"Example", adapter:"generic", blocks:[{id:"b",text:documentId}], nowMs:1000,
 },origin,{slot:"88:0",documentId,omitted:true,clips:["text"]});
 await observe("old");
 const before=bg.port.truncationByOrigin[origin].count;
 const callbacks=[];mock.chrome.tabs.query=(_q,callback)=>callbacks.push(callback);
 mock.listeners.onUpdatedTab[0]();
 await observe("new");
 callbacks[0]([]);await bg.port.truncationChain;
 assert.equal(bg.port.truncationByOrigin[origin].documents["88:0"].documentId,"new");
 const next=callbacks.length;mock.listeners.onUpdatedTab[0]();callbacks[next]([]);await bg.port.truncationChain;
 assert.equal(Object.keys(bg.port.truncationByOrigin[origin].documents).length,0);
 assert.equal(bg.port.truncationByOrigin[origin].count,before+1);
});

async function startSafari(mock, idb, clock) {
  mock.chrome.runtime.getURL = (path) => `safari-web-extension://6f4d5042-ab48-42e5-a191-38327b4ea30b/${path}`;
  const sandbox = createSandbox(mock, true, clock);
  sandbox.indexedDB = idb;
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  await sandbox.SolstoneBackground.ensureInit();
  return sandbox;
}

function holdMetaInst(DB) {
  const original = DB.get.bind(DB);
  const state = { armed: false, pending: [], waiters: [], reads: 0 };

  function deliver() {
    while (state.waiters.length > 0) {
      const item = state.pending.find((entry) => !entry.issued);
      if (!item) return;
      item.issued = true;
      state.waiters.shift()(item.handle);
    }
  }

  DB.get = (store, key) => {
    if (store === "meta" && key === "inst") {
      state.reads += 1;
      if (state.armed) {
        return new Promise((resolve, reject) => {
          const item = { issued: false, handle: null };
          item.handle = {
            release() {
              Promise.resolve(original(store, key)).then(resolve, reject);
            },
          };
          state.pending.push(item);
          deliver();
        });
      }
    }
    return original(store, key);
  };

  return {
    hold() { state.armed = true; },
    unhold() { state.armed = false; },
    get reads() { return state.reads; },
    held() {
      const item = state.pending.find((entry) => !entry.issued);
      if (item) {
        item.issued = true;
        return Promise.resolve(item.handle);
      }
      return new Promise((resolve) => {
        state.waiters.push(resolve);
      });
    },
  };
}

test("safari: clearing the extension's storage also forgets what its database kept", async () => {
  const idb = new IDBFactory();
  const mock = createMockChrome();
  const first = await startSafari(mock, idb);
  const inst = first.SolstoneBackground.port.inst;
  assert.equal(mock.storageData.inst, inst);
  await first.SolstoneDB.put("meta", 1, "consentVersion");
  await first.SolstoneDB.put("outbox", { batchId: "b1", origin: "https://example.com" });

  // The app is reinstalled: storage.local and the database both survive.
  const again = await startSafari(mock, idb);
  assert.equal(again.SolstoneBackground.port.inst, inst);
  assert.equal(await again.SolstoneDB.get("meta", "consentVersion"), 1);

  // Safari's Clear Storage empties storage.local only.
  for (const key of Object.keys(mock.storageData)) delete mock.storageData[key];
  const cleared = await startSafari(mock, idb);
  assert.notEqual(cleared.SolstoneBackground.port.inst, inst);
  assert.equal(mock.storageData.inst, cleared.SolstoneBackground.port.inst);
  assert.equal(await cleared.SolstoneDB.get("meta", "consentVersion"), 2);
  assert.deepEqual(await cleared.SolstoneDB.getAll("outbox"), []);
});

test("safari: a running background forgets everything at the next alarm after a clear", async () => {
  const mock = createMockChrome();
  let reloads = 0;
  mock.chrome.runtime.reload = () => { reloads++; };
  const sandbox = await startSafari(mock, new IDBFactory());
  await sandbox.SolstoneDB.put("outbox", { batchId: "b1", origin: "https://example.com" });
  const tick = () => new Promise((resolve) => {
    mock.listeners.onAlarm[0]({ name: "native-port" });
    setTimeout(resolve, 50);
  });
  await tick();
  assert.equal(reloads, 0);
  assert.equal((await sandbox.SolstoneDB.getAll("outbox")).length, 1);

  for (const key of Object.keys(mock.storageData)) delete mock.storageData[key];
  await tick();
  assert.equal(reloads, 1);
  assert.deepEqual(await sandbox.SolstoneDB.getAll("outbox"), []);
  assert.equal(await sandbox.SolstoneDB.get("meta", "inst"), undefined);
});

test("chrome: the database is not tied to a storage.local mirror", async () => {
  const idb = new IDBFactory();
  const mock = createMockChrome();
  const sandbox = createSandbox(mock, true);
  sandbox.indexedDB = idb;
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const port = await sandbox.SolstoneBackground.ensureInit();
  assert.equal(mock.storageData.inst, undefined);
  const again = createSandbox(mock, true);
  again.indexedDB = idb;
  vm.runInNewContext(readExtFile("background.js"), again);
  assert.equal((await again.SolstoneBackground.ensureInit()).inst, port.inst);
});

test("lifecycle: a settling status reaches content scripts but not the owner's surfaces", async () => {
  const {mock,bg}=await startWorker();
  const posted=[]; let icons=0;
  mock.chrome.action.setIcon=async()=>{icons++;};
  for (const fn of mock.listeners.onConnect) fn({name:"status",
    sender:{id:"fgfnkcefedeheoeamppkiiloncfekakf",url:"chrome-extension://fgfnkcefedeheoeamppkiiloncfekakf/options.html"},
    disconnect(){}, postMessage:m=>posted.push(m), onDisconnect:{addListener(){}}});
  await new Promise(r => setImmediate(r));
  const {permitted,closed}=states(bg);
  await bg.updateBadge(permitted);
  const before={posted:posted.length, icons, tabs:mock.sentTabMessages.length};
  await bg.updateBadge({...closed, connected:true, handshake:"ready", hostSettling:true});
  assert.equal(posted.length,before.posted);
  assert.equal(icons,before.icons);
  assert.equal(mock.sentTabMessages.at(-1).msg.capturePermitted,false);
  await bg.updateBadge(permitted);
  assert.equal(posted.length,before.posted+1);
});

test("lifecycle: a settling status never interrupts a paint, so icon and title agree", async () => {
  const {mock,bg,sandbox}=await startWorker(), stalled=deferred(), entered=deferred();
  let calls=0, icon=null, title=null;
  mock.chrome.action.setIcon=async value=>{
    if (++calls===1) {entered.resolve(); await stalled.promise;}
    icon=value.path[16];
  };
  mock.chrome.action.setTitle=async value=>{title=value.title;};
  const {closed}=states(bg);
  const painting=bg.updateBadge(closed);
  await entered.promise;
  await bg.updateBadge({...closed, connected:true, handshake:"ready", hostSettling:true});
  stalled.resolve(); await painting;
  assert.equal(icon,"icons/icon-offline-16.png");
  assert.equal(title,sandbox.SolstoneStatus.iconState(closed).title);
});

test("lifecycle: the browser regaining focus tries the app now, a few seconds apart", async () => {
  const mock=createMockChrome(), focus=[];
  mock.chrome.windows={WINDOW_ID_NONE:-1, onFocusChanged:{addListener:fn=>focus.push(fn)}};
  let tries=0;
  const connectNative=mock.chrome.runtime.connectNative;
  mock.chrome.runtime.connectNative=(...args)=>{tries++; return connectNative(...args);};
  const sandbox=createSandbox(mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg=sandbox.SolstoneBackground, p=await bg.ensureInit();
  const settle=()=>new Promise(r=>setImmediate(r));
  const drop=()=>p.handlePortDisconnect(p.opEpoch,p.connectionGeneration,p.connectionToken);
  drop();
  const before=tries;
  focus[0](-1); await settle();
  assert.equal(tries,before,"focus leaving the browser tries nothing");
  focus[0](1); await settle();
  assert.equal(tries,before+1);
  focus[0](1); await settle();
  assert.equal(tries,before+1,"a connected port isn't retried");
  drop(); focus[0](1); await settle();
  assert.equal(tries,before+1,"tries wait a few seconds apart");
});

test("lifecycle: a surface opened mid-transition shows the settled state, not \"can't reach\"", async () => {
  const {mock,bg,sandbox}=await startWorker(); const p=bg.port;
  const epoch=p.opEpoch,gen=p.connectionGeneration,token=p.connectionToken;
  p.handshake="ready"; p.everConnected=true;
  const state={type:"state",capture:"permitted",delivery:"idle",freshness_ms:15000,destination_generation:"gen-renew"};
  await p.applyCaptureMessage(state,epoch,gen,token);
  const held=deferred(),outbox=sandbox.SolstoneNativeOutbox,original=outbox.promoteHeldForGeneration;
  outbox.promoteHeldForGeneration=()=>held.promise;
  const renewal=p.applyCaptureMessage({...state,destination_generation:"gen-renew-2"},epoch,gen,token);
  const id=mock.chrome.runtime.id, sender={id,url:`chrome-extension://${id}/popup.html`};
  const posted=[];
  for (const fn of mock.listeners.onConnect) fn({name:"status",sender,disconnect(){},postMessage:m=>posted.push(m),onDisconnect:{addListener(){}}});
  let answered=null;
  mock.listeners.onMessage[0]({cmd:"getState"},sender,r=>{answered=r;});
  await new Promise(r=>setImmediate(r));
  try {
    assert.equal(p.getStatus().hostSettling,true);
    assert.equal(p.capturePermitted,false,"reading stays withdrawn while the renewal settles");
    assert.equal(posted.length,0);
    assert.equal(answered,null);
  } finally { outbox.promoteHeldForGeneration=original; held.resolve({count:0}); await renewal; }
  await new Promise(r=>setImmediate(r));
  assert.equal(posted.length,1);
  for (const status of [posted[0].status,answered]) {
    assert.equal(status.hostSettling,false);
    assert.equal(status.hostCapture,"permitted");
    assert.notEqual(sandbox.SolstoneStatus.derive(status).kind,"cant-reach-app");
  }
});

async function deliverState(port, extra) {
  port.handshake = "ready";
  await port.handlePortMessage(
    Object.assign({ type: "state", capture: "permitted", delivery: "idle", freshness_ms: 15000, destination_generation: "gen-alpha", period_id: "period-1" }, extra),
    port.opEpoch, port.connectionGeneration, port.connectionToken);
}

test("iPhone, no cfg, no consent, getAll []: fence null after doInit, consent not written", async () => {
  const mock = createMockChrome();
  mock.grantedPermissions.clear();
  const sandbox = createSandbox(mock, true);
  sandbox.navigator = { userAgent: "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15" };
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  const port = bg.port;
  assert.equal(port.fence, null);
  assert.equal(port.consentVersion, 0);
  assert.equal(port.agreementRules, "chrome");
  const savedConsent = await sandbox.SolstoneDB.get("meta", "consentVersion");
  assert.equal(savedConsent, undefined);
});

test("stored siteMode all, allSitesConsent 1, consent current, getAll without *://*/*: fence is an empty object, hello https://bank.com not granted", async () => {
  const mock = createMockChrome();
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*.other.com/*");
  mock.storageData.cfg = { siteMode: "all", allSitesConsent: 1 };
  const idb = new IDBFactory();
  const sandbox = createSandbox(mock, true);
  sandbox.indexedDB = idb;

  const first = await startWorker();
  const consent = first.sandbox.SolstoneCaptureGate.CONSENT_VERSION;
  const dbReq = idb.open("solstone", 1);
  await new Promise((resolve) => {
    dbReq.onupgradeneeded = (e) => {
      const db = e.target.result;
      if (!db.objectStoreNames.contains("meta")) db.createObjectStore("meta");
    };
    dbReq.onsuccess = (e) => {
      const db = e.target.result;
      const tx = db.transaction("meta", "readwrite");
      tx.objectStore("meta").put(consent, "consentVersion");
      tx.oncomplete = () => resolve();
    };
  });

  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  const port = bg.port;
  assert.ok(port.fence && typeof port.fence === "object");
  assert.deepEqual(Array.from(port.fence.entries), []);

  const sender = { id: mock.chrome.runtime.id, tab: { id: 101 }, frameId: 0, url: "https://bank.com/page", origin: "https://bank.com" };
  const res = await new Promise(resolve => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    sender,
    resolve
  ));
  assert.equal(res.ok, false);
});

test("stored chosenOrigins ['https://bank.com'], exactOnlyOrigins absent, getAll throws during doInit, then a later getAll of ['*://*/*']: hello https://login.bank.com not granted", async () => {
  const mock = createMockChrome({ getAllThrows: true });
  mock.storageData.cfg = { chosenOrigins: ["https://bank.com"] };
  const sandbox = createSandbox(mock, true);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  const port = bg.port;
  assert.ok(port.fence);
  assert.equal(port.fence.exactKnown, false);

  mock.options.getAllThrows = false;
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*/*");

  await bg.beginRead();

  const senderLogin = { id: mock.chrome.runtime.id, tab: { id: 101 }, frameId: 0, url: "https://login.bank.com/page", origin: "https://login.bank.com" };
  const resLogin = await new Promise(resolve => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r1", documentKey: "0123456789abcdef0123456789abcdef" },
    senderLogin,
    resolve
  ));
  assert.equal(resLogin.ok, false);
});

test("storage.local.set throws on the decision write: port.fence is a non-null object. Second doInit with set working decides from the still-raw cfg", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = { chosenOrigins: ["https://bank.com"] };
  const idb = new IDBFactory();
  const sandbox1 = createSandbox(mock, true);
  sandbox1.indexedDB = idb;

  const origSet = mock.chrome.storage.local.set;
  let throwOnSet = true;
  mock.chrome.storage.local.set = async (obj) => {
    if (throwOnSet && obj.cfg) throw new Error("decision set failed");
    return origSet(obj);
  };

  vm.runInNewContext(readExtFile("background.js"), sandbox1);
  const bg1 = sandbox1.SolstoneBackground;
  await bg1.ensureInit();
  const port1 = bg1.port;
  assert.ok(port1.fence && typeof port1.fence === "object");
  assert.deepEqual(mock.storageData.cfg, { chosenOrigins: ["https://bank.com"] });
  assert.ok(port1.livePatterns.includes("*://*/*"));
  assert.equal(sandbox1.SolstoneHosts.originGranted(port1, "https://other.example"), false);
  const optionsSender1 = { id: mock.chrome.runtime.id, url: `chrome-extension://${mock.chrome.runtime.id}/options.html` };
  const pauseRes = await new Promise((resolve) => mock.listeners.onMessage[0](
    { cmd: "setPaused", paused: true }, optionsSender1, resolve));
  assert.equal(pauseRes.ok, false);
  assert.equal(pauseRes.saved, false);
  assert.equal(mock.storageData.cfg.paused, undefined);

  throwOnSet = false;
  const sandbox2 = createSandbox(mock, true);
  sandbox2.indexedDB = idb;
  vm.runInNewContext(readExtFile("background.js"), sandbox2);
  const bg2 = sandbox2.SolstoneBackground;
  await bg2.ensureInit();
  const port2 = bg2.port;
  assert.ok(port2.fence && typeof port2.fence === "object");
  assert.equal(mock.storageData.cfg.siteGrant, "live");
  assert.deepEqual(Array.from(mock.storageData.cfg.fence.entries), ["https://bank.com"]);
});

test("Safari, no cfg, getAll non-empty: startup fresh, fence null, not paused, hello reads. If the cfg set throws, DB.clear is not called", async () => {
  const idb = new IDBFactory();
  const mock = createMockChrome();
  mock.chrome.runtime.getURL = (path) => `safari-web-extension://6f4d5042-ab48-42e5-a191-38327b4ea30b/${path}`;
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*.example.com/*");

  const sandbox = createSandbox(mock, true);
  sandbox.indexedDB = idb;
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  const port = bg.port;
  assert.equal(port.paused, false);
  assert.equal(port.clearedNotice, false);
  assert.equal(port.fence, null);
  assert.equal(mock.storageData.cfg.startup, "fresh");
  assert.equal(await sandbox.SolstoneDB.get("meta", "consentVersion"), 2);
  confirmRealm(mock);
  const resHello = await pinHello(mock, "https://example.com");
  assert.equal(resHello.ok, true);

  // If the cfg set throws, DB.clear is not called
  const mock2 = createMockChrome();
  mock2.chrome.runtime.getURL = (path) => `safari-web-extension://6f4d5042-ab48-42e5-a191-38327b4ea30b/${path}`;
  const idb2 = new IDBFactory();
  const sFirst = await startSafari(mock2, idb2);
  await sFirst.SolstoneDB.put("outbox", { batchId: "b1", origin: "https://example.com" });
  for (const k of Object.keys(mock2.storageData)) delete mock2.storageData[k];
  mock2.chrome.storage.local.set = async () => { throw new Error("storage set error"); };
  const sCleared = await startSafari(mock2, idb2);
  const keptOutbox = await sCleared.SolstoneDB.getAll("outbox");
  assert.equal(keptOutbox.length, 1);

  // Death between the pause write and clear leaves paused and still clears on the next boot
  const mock3 = createMockChrome();
  mock3.chrome.runtime.getURL = (path) => `safari-web-extension://6f4d5042-ab48-42e5-a191-38327b4ea30b/${path}`;
  const idb3 = new IDBFactory();
  const sFirst3 = await startSafari(mock3, idb3);
  await sFirst3.SolstoneDB.put("outbox", { batchId: "b3", origin: "https://example.com" });
  // Simulate pause write happened in storageData, but DB was not cleared yet
  mock3.storageData.cfg = { paused: true, clearedNotice: true, siteGrant: "live", startup: "cleared", fence: null };
  delete mock3.storageData.inst;
  const sCleared3 = await startSafari(mock3, idb3);
  assert.equal(sCleared3.SolstoneBackground.port.paused, true);
  assert.deepEqual(await sCleared3.SolstoneDB.getAll("outbox"), []);
});

test("pin: a failed Safari startup clear pauses and keeps the notice without clearing the outbox", async () => {
  const mock = createMockChrome();
  mock.chrome.runtime.getURL = (path) => `safari-web-extension://6f4d5042-ab48-42e5-a191-38327b4ea30b/${path}`;
  const idb = new IDBFactory();
  const first = await startSafari(mock, idb);
  await first.SolstoneDB.put("outbox", { batchId: "kept", origin: "https://example.com" });
  for (const key of Object.keys(mock.storageData)) delete mock.storageData[key];
  mock.chrome.storage.local.set = async () => { throw new Error("storage set error"); };
  const booted = await startSafari(mock, idb);
  const port = booted.SolstoneBackground.port;
  assert.equal(port.paused, true);
  assert.equal(port.clearedNotice, true);
  assert.equal((await booted.SolstoneDB.getAll("outbox")).length, 1);
});

test("keep-my-sites sets fence.answered and leaves the fence. One clean snapshot does not null it. Two snapshots with port.wallNow 60000 apart do, and a restarted worker loads that end from storage. wallNow going backward does not. getAll throwing does not clear cleanAt. sawMore then an empty snapshot does not end the fence", async () => {
  const { mock, sandbox, bg } = await startWorker({
    siteGrant: "live",
    fence: {
      entries: ["https://bank.com"],
      exact: [],
      exactKnown: true,
      siteWide: [],
      declined: [],
      answered: false,
      sawMore: false,
      cleanAt: null,
    },
  });
  const port = bg.port;
  let wall = 1_000_000;
  port.wallNow = () => wall;

  const optionsSender = { id: mock.chrome.runtime.id, url: `chrome-extension://${mock.chrome.runtime.id}/options.html` };
  await new Promise(resolve => mock.listeners.onMessage[0]({ cmd: "keepMySites" }, optionsSender, resolve));
  assert.equal(port.fence.answered, true);
  assert.ok(port.fence !== null);

  port.fence.answered = false;
  port.fence.sawMore = true;
  const status = port.getStatus();
  assert.equal(status.fence.sawMore, true);
  assert.equal(status.fence.answered, false);

  mock.grantedPermissions.clear();
  await bg.beginRead();
  assert.ok(port.fence !== null);

  port.fence.sawMore = false;
  port.fence.cleanAt = null;
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*.bank.com/*");

  await bg.beginRead();
  assert.ok(port.fence !== null);
  assert.equal(port.fence.cleanAt, wall);

  mock.options.getAllThrows = true;
  await bg.beginRead();
  mock.options.getAllThrows = false;
  assert.equal(port.fence.cleanAt, wall);

  wall -= 10000;
  await bg.beginRead();
  assert.ok(port.fence !== null);

  wall += 70000;
  await bg.beginRead();
  assert.equal(port.fence, null);
  assert.equal(mock.storageData.cfg.fence, null);
});

test("shareEverySite with requestResolvesWithoutGrant and getAll never containing *://*/* returns share_held. shareThemToo while *://*/* is live returns question_every_site", async () => {
  const { mock, sandbox, bg } = await startWorker({
    siteGrant: "live",
    fence: {
      entries: ["https://bank.com"],
      exact: [],
      exactKnown: true,
      siteWide: [],
      declined: [],
      answered: false,
      sawMore: false,
      cleanAt: null,
    },
  });
  mock.options.requestResolvesWithoutGrant = true;
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*.bank.com/*");
  const port = bg.port;

  const optionsSender = { id: mock.chrome.runtime.id, url: `chrome-extension://${mock.chrome.runtime.id}/options.html` };
  const shareRes = await new Promise(resolve => mock.listeners.onMessage[0]({ cmd: "shareEverySite" }, optionsSender, resolve));
  assert.equal(shareRes.ok, false);
  assert.equal(shareRes.result, "share_held");
  assert.ok(port.fence !== null);

  mock.grantedPermissions.add("*://*/*");
  await bg.beginRead();
  assert.ok(port.livePatterns.includes("*://*/*"));

  const themTooRes = await new Promise(resolve => mock.listeners.onMessage[0]({ cmd: "shareThemToo" }, optionsSender, resolve));
  assert.equal(themTooRes.ok, false);
  assert.equal(themTooRes.result, "question_every_site");
  assert.ok(port.fence !== null);
});

test("onAdded while getAll stays [] does not change livePatterns. onRemoved closes before getAll, and a snapshot that still lists the pattern stays closed", async () => {
  const { mock, sandbox, bg } = await startWorker(null, { noGrants: true });
  const port = bg.port;
  assert.deepEqual(Array.from(port.livePatterns), []);

  for (const fn of mock.listeners.onAddedPerm) {
    fn({ origins: ["*://*.bank.com/*"] });
  }
  assert.deepEqual(Array.from(port.livePatterns), []);

  mock.grantedPermissions.add("*://*.bank.com/*");
  await bg.beginRead();
  assert.deepEqual(Array.from(port.livePatterns), ["*://*.bank.com/*"]);

  let blockerResolve;
  const blocker = new Promise(r => blockerResolve = r);
  const origGetAll = mock.chrome.permissions.getAll;
  mock.chrome.permissions.getAll = async () => {
    await blocker;
    return origGetAll();
  };

  const removePromise = Promise.all(mock.listeners.onRemovedPerm.map(fn => fn({ origins: ["*://*.bank.com/*"] })));
  assert.equal(port.livePatterns.includes("*://*.bank.com/*"), false);

  blockerResolve();
  await removePromise;
  assert.equal(port.livePatterns.includes("*://*.bank.com/*"), false);
  mock.chrome.permissions.getAll = origGetAll;

  // Older beginRead resolving last does not win
  let slowResolve;
  const slowBlocker = new Promise(r => slowResolve = r);
  let callNum = 0;
  mock.chrome.permissions.getAll = async () => {
    callNum++;
    if (callNum === 1) {
      await slowBlocker;
      return { origins: ["*://*.older.com/*"] };
    }
    return { origins: ["*://*.newer.com/*"] };
  };

  const oldReadPromise = bg.beginRead();
  const newReadPromise = bg.beginRead();
  await newReadPromise;
  assert.deepEqual(Array.from(port.livePatterns), ["*://*.newer.com/*"]);

  slowResolve();
  await oldReadPromise;
  assert.deepEqual(Array.from(port.livePatterns), ["*://*.newer.com/*"]);
  mock.chrome.permissions.getAll = origGetAll;
});

test("getAll throwing after a known snapshot leaves livePatterns, fence, and registrations unchanged, and startup still connects. permissionsUnavailable on getStatus when no snapshot has ever succeeded", async () => {
  const mock1 = createMockChrome({ getAllThrows: true });
  const sandbox1 = createSandbox(mock1, true);
  vm.runInNewContext(readExtFile("background.js"), sandbox1);
  const bg1 = sandbox1.SolstoneBackground;
  await bg1.ensureInit();
  const port1 = bg1.port;
  assert.equal(port1.getStatus().permissionsUnavailable, true);
  assert.deepEqual(Array.from(port1.livePatterns), []);

  const mock2 = createMockChrome();
  mock2.grantedPermissions.clear();
  mock2.grantedPermissions.add("*://*.bank.com/*");
  const sandbox2 = createSandbox(mock2, true);
  vm.runInNewContext(readExtFile("background.js"), sandbox2);
  const bg2 = sandbox2.SolstoneBackground;
  await bg2.ensureInit();
  const port2 = bg2.port;
  assert.deepEqual(Array.from(port2.livePatterns), ["*://*.bank.com/*"]);
  assert.equal(port2.getStatus().permissionsUnavailable, undefined);

  mock2.options.getAllThrows = true;
  await bg2.beginRead();
  assert.deepEqual(Array.from(port2.livePatterns), ["*://*.bank.com/*"]);
  assert.equal(port2.getStatus().permissionsUnavailable, undefined);
});

test("A second beginRead with the same origins does not call registerContentScripts or executeScript", async () => {
  const { mock, sandbox, bg } = await startWorker();
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*.bank.com/*");
  await bg.beginRead();

  let registerCalls = 0;
  let executeCalls = 0;
  const origReg = mock.chrome.scripting.registerContentScripts;
  const origExec = mock.chrome.scripting.executeScript;
  mock.chrome.scripting.registerContentScripts = async (...args) => { registerCalls++; return origReg(...args); };
  mock.chrome.scripting.executeScript = async (...args) => { executeCalls++; return origExec(...args); };

  await bg.beginRead();
  assert.equal(registerCalls, 0);
  assert.equal(executeCalls, 0);

  for (const fn of mock.listeners.onAlarm) {
    await fn({ name: "native-port" });
  }
  assert.equal(registerCalls, 0);
  assert.equal(executeCalls, 0);
});

test("Spy: permissions.remove count does not increase across doInit, the alarm, or acknowledgeDisclosure", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = { chosenOrigins: ["https://example.com"] };
  let removeCalls = 0;
  const origRemove = mock.chrome.permissions.remove;
  mock.chrome.permissions.remove = async (args) => {
    removeCalls++;
    return origRemove(args);
  };

  const sandbox = createSandbox(mock, true);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  assert.equal(removeCalls, 0);

  for (const fn of mock.listeners.onAlarm) {
    await fn({ name: "native-port" });
  }
  assert.equal(removeCalls, 0);

  const optionsSender = { id: mock.chrome.runtime.id, url: `chrome-extension://${mock.chrome.runtime.id}/options.html` };
  await new Promise(resolve => mock.listeners.onMessage[0]({ cmd: "acknowledgeDisclosure", version: 1 }, optionsSender, resolve));
  assert.equal(removeCalls, 0);

  await new Promise(resolve => mock.listeners.onMessage[0]({ cmd: "setLeftOut", host: "bank.com", out: true }, optionsSender, resolve));
  assert.equal(removeCalls, 0);

  // The only grant was the broad pattern. Seed the site so remove-this-site
  // still calls permissions.remove, and still does not remove *://*/*.
  mock.grantedPermissions.add("https://example.com/*");
  const removed = [];
  const countingRemove = mock.chrome.permissions.remove;
  mock.chrome.permissions.remove = async (args) => {
    removed.push(args);
    return countingRemove(args);
  };
  await new Promise(resolve => mock.listeners.onMessage[0]({ cmd: "removeGrantedOrigin", origin: "https://example.com" }, optionsSender, resolve));
  assert.equal(removed.some((args) => (args.origins || []).includes("*://*/*")), false);
  assert.ok(removeCalls > 0);
  const afterRemoveOrigin = removeCalls;

  // stopSharingEverySite on non-Safari calls remove
  await new Promise(resolve => mock.listeners.onMessage[0]({ cmd: "stopSharingEverySite" }, optionsSender, resolve));
  assert.ok(removeCalls > afterRemoveOrigin);
});

test("captureEpoch on hello, leaseUpdate, and getStatus moves when livePatterns changes and when fence changes", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = { siteGrant: "live", fence: null, startup: "existing" };
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*.bank.com/*");
  mock.chrome.tabs.sendMessage = (tabId, msg, ...args) => {
    mock.sentTabMessages.push({ tabId, msg });
    if (msg?.kind === "confirmRealm") {
      const cb = typeof args[0] === "function" ? args[0] : (typeof args[1] === "function" ? args[1] : null);
      if (cb) cb({ realmToken: "r" });
      return Promise.resolve({ realmToken: "r" });
    }
    const cb = typeof args[0] === "function" ? args[0] : (typeof args[1] === "function" ? args[1] : null);
    if (cb) cb();
    return Promise.resolve();
  };

  const sandbox = createSandbox(mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  await new Promise(resolve => setImmediate(resolve));
  const port = bg.port;

  const senderBank = { id: mock.chrome.runtime.id, tab: { id: 101 }, frameId: 0, url: "https://bank.com/page", origin: "https://bank.com" };
  const resHello1 = await new Promise(resolve => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    senderBank,
    resolve
  ));
  assert.equal(resHello1.ok, true);
  assert.ok(resHello1.livePatterns.includes("*://*.bank.com/*"));
  assert.equal(resHello1.fence, null);
  assert.equal(typeof resHello1.captureEpoch, "number");
  const epoch1 = resHello1.captureEpoch;
  const status1 = port.getStatus();
  assert.equal(status1.captureEpoch, epoch1);
  assert.deepEqual(Array.from(status1.livePatterns), Array.from(resHello1.livePatterns));
  assert.equal(status1.fence, null);

  mock.sentTabMessages.length = 0;
  mock.grantedPermissions.add("*://*.other.com/*");
  await bg.beginRead();

  const status2 = port.getStatus();
  assert.ok(status2.captureEpoch > epoch1);
  const epoch2 = status2.captureEpoch;

  const leaseUpdate1 = mock.sentTabMessages.find(m => m.msg?.kind === "leaseUpdate")?.msg;
  assert.ok(leaseUpdate1);
  assert.equal(leaseUpdate1.captureEpoch, epoch2);
  assert.ok(leaseUpdate1.livePatterns.includes("*://*.bank.com/*"));
  assert.ok(leaseUpdate1.livePatterns.includes("*://*.other.com/*"));
  assert.equal(leaseUpdate1.fence, null);

  const resHello2 = await new Promise(resolve => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    senderBank,
    resolve
  ));
  assert.equal(resHello2.ok, true);
  assert.equal(resHello2.captureEpoch, epoch2);
  assert.ok(resHello2.livePatterns.includes("*://*.bank.com/*"));
  assert.ok(resHello2.livePatterns.includes("*://*.other.com/*"));

  port.fence = {
    entries: ["https://bank.com"],
    exact: ["https://bank.com"],
    exactKnown: true,
    siteWide: [],
    declined: [],
    answered: false,
    sawMore: false,
    cleanAt: null,
  };
  mock.sentTabMessages.length = 0;
  port.notify();

  const resHello3 = await new Promise(resolve => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    senderBank,
    resolve
  ));
  assert.equal(resHello3.ok, true);
  const epoch3 = resHello3.captureEpoch;
  assert.ok(epoch3 > epoch2);

  const status3 = port.getStatus();
  assert.equal(status3.captureEpoch, epoch3);
  assert.deepEqual(Array.from(status3.fence.entries), ["https://bank.com"]);
  assert.deepEqual(Array.from(resHello3.fence.entries), ["https://bank.com"]);

  const leaseUpdate2 = mock.sentTabMessages.slice().reverse().find(m => m.msg?.kind === "leaseUpdate")?.msg;
  assert.ok(leaseUpdate2);
  assert.equal(leaseUpdate2.captureEpoch, epoch3);
  assert.deepEqual(Array.from(leaseUpdate2.fence.entries), ["https://bank.com"]);
});

test("fenced owner with *://*/* live never registers cs-all-sites, and login.bank.com stays closed until shareEverySite ends the fence", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = {
    siteGrant: "live",
    fence: {
      entries: ["https://bank.com"],
      exact: ["https://bank.com"],
      exactKnown: true,
      siteWide: [],
      declined: [],
      answered: false,
      sawMore: false,
      cleanAt: null,
    },
  };
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*/*");
  mock.chrome.tabs.sendMessage = (tabId, msg, ...args) => {
    mock.sentTabMessages.push({ tabId, msg });
    if (msg?.kind === "confirmRealm") {
      const cb = typeof args[0] === "function" ? args[0] : (typeof args[1] === "function" ? args[1] : null);
      if (cb) cb({ realmToken: "r" });
      return Promise.resolve({ realmToken: "r" });
    }
    const cb = typeof args[0] === "function" ? args[0] : (typeof args[1] === "function" ? args[1] : null);
    if (cb) cb();
    return Promise.resolve();
  };

  const sandbox = createSandbox(mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  await new Promise(resolve => setImmediate(resolve));
  const port = bg.port;

  assert.equal(mock.registeredScripts.has("cs-all-sites"), false);
  assert.equal(mock.registeredScripts.has("cs-bank.com"), true);

  const senderLogin = { id: mock.chrome.runtime.id, tab: { id: 101 }, frameId: 0, url: "https://login.bank.com/page", origin: "https://login.bank.com" };
  const resHello1 = await new Promise(resolve => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    senderLogin,
    resolve
  ));
  assert.equal(resHello1.ok, false);
  assert.equal(resHello1.error, "origin_not_granted");

  const optionsSender = { id: mock.chrome.runtime.id, url: `chrome-extension://${mock.chrome.runtime.id}/options.html` };
  const shareRes = await new Promise(resolve => mock.listeners.onMessage[0](
    { cmd: "shareEverySite" },
    optionsSender,
    resolve
  ));
  assert.equal(shareRes.ok, true);
  assert.equal(shareRes.result, "shared");
  assert.equal(port.fence, null);
  assert.equal(mock.storageData.cfg.fence, null);

  const resHello2 = await new Promise(resolve => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    senderLogin,
    resolve
  ));
  assert.equal(resHello2.ok, true);
  assert.equal(resHello2.broadGrant, true);
  assert.ok(resHello2.livePatterns.includes("*://*/*"));

  const status = port.getStatus();
  assert.equal(status.broadGrant, true);
  assert.equal(status.captureEpoch, resHello2.captureEpoch);
  assert.deepEqual(Array.from(status.livePatterns), Array.from(resHello2.livePatterns));

  const leaseUpdate = mock.sentTabMessages.slice().reverse().find(m => m.msg?.kind === "leaseUpdate")?.msg;
  assert.ok(leaseUpdate);
  assert.equal(leaseUpdate.broadGrant, true);
  assert.equal(leaseUpdate.captureEpoch, resHello2.captureEpoch);
});

test("request true with no covering grant adds nothing; an already-covering pattern is on and does not call permissions.request", async () => {
  // First worker
  const mock1 = createMockChrome({ requestResolvesWithoutGrant: true });
  mock1.storageData.cfg = { siteGrant: "live", fence: null, startup: "existing" };
  mock1.grantedPermissions.clear();
  const sandbox1 = createSandbox(mock1);
  vm.runInNewContext(readExtFile("background.js"), sandbox1);
  const bg1 = sandbox1.SolstoneBackground;
  await bg1.ensureInit();
  await new Promise(resolve => setImmediate(resolve));

  const optionsSender1 = { id: mock1.chrome.runtime.id, url: `chrome-extension://${mock1.chrome.runtime.id}/options.html` };
  const ackRes1 = await new Promise(resolve => mock1.listeners.onMessage[0](
    { cmd: "acknowledgeDisclosure", version: 1 },
    optionsSender1,
    resolve
  ));
  assert.equal(ackRes1.ok, true);

  let requestCalls1 = 0;
  const origRequest1 = mock1.chrome.permissions.request;
  mock1.chrome.permissions.request = async (...args) => {
    requestCalls1++;
    return origRequest1(...args);
  };

  const addRes1 = await new Promise(resolve => mock1.listeners.onMessage[0](
    { cmd: "addGrantedOrigin", origin: "https://bank.com" },
    optionsSender1,
    resolve
  ));
  assert.equal(addRes1.ok, false);
  assert.equal(addRes1.result, "not_added");
  assert.equal(requestCalls1, 0);
  assert.deepEqual(Array.from(bg1.port.livePatterns), []);
  assert.equal((bg1.port.excludedHosts || []).includes("bank.com"), false);
  assert.equal(bg1.port.addIntent, null);

  // Second worker
  const mock2 = createMockChrome();
  mock2.storageData.cfg = { siteGrant: "live", fence: null, startup: "existing" };
  mock2.grantedPermissions.clear();
  mock2.grantedPermissions.add("*://*.bank.com/*");
  const sandbox2 = createSandbox(mock2);
  vm.runInNewContext(readExtFile("background.js"), sandbox2);
  const bg2 = sandbox2.SolstoneBackground;
  await bg2.ensureInit();
  await new Promise(resolve => setImmediate(resolve));

  const optionsSender2 = { id: mock2.chrome.runtime.id, url: `chrome-extension://${mock2.chrome.runtime.id}/options.html` };
  const ackRes2 = await new Promise(resolve => mock2.listeners.onMessage[0](
    { cmd: "acknowledgeDisclosure", version: 1 },
    optionsSender2,
    resolve
  ));
  assert.equal(ackRes2.ok, true);

  let requestCalls2 = 0;
  const origRequest2 = mock2.chrome.permissions.request;
  mock2.chrome.permissions.request = async (...args) => {
    requestCalls2++;
    return origRequest2(...args);
  };

  const addRes2 = await new Promise(resolve => mock2.listeners.onMessage[0](
    { cmd: "addGrantedOrigin", origin: "https://login.bank.com" },
    optionsSender2,
    resolve
  ));
  assert.equal(addRes2.ok, true);
  assert.equal(requestCalls2, 0);
  assert.deepEqual(Array.from(bg2.port.livePatterns), ["*://*.bank.com/*"]);
  assert.equal(sandbox2.SolstoneHosts.originGranted(bg2.port, "https://login.bank.com"), true);
});

test("a stored add intent joins login.bank.com on a site grant, and share every site then reads mail.bank.com", async () => {
  const fence = {
    entries: ["https://example.com"],
    exact: ["https://example.com"],
    exactKnown: true,
    siteWide: [],
    declined: ["bank.com"],
    answered: false,
    sawMore: false,
    cleanAt: null,
  };
  const mock = createMockChrome();
  mock.storageData.cfg = { siteGrant: "live", fence, startup: "existing" };
  mock.grantedPermissions.clear();
  mock.chrome.tabs.sendMessage = (tabId, msg, ...args) => {
    mock.sentTabMessages.push({ tabId, msg });
    if (msg?.kind === "confirmRealm") {
      const cb = typeof args[0] === "function" ? args[0] : (typeof args[1] === "function" ? args[1] : null);
      if (cb) cb({ realmToken: "r" });
      return Promise.resolve({ realmToken: "r" });
    }
    const cb = typeof args[0] === "function" ? args[0] : (typeof args[1] === "function" ? args[1] : null);
    if (cb) cb();
    return Promise.resolve();
  };
  const sandbox = createSandbox(mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  const H = sandbox.SolstoneHosts;
  await bg.ensureInit();
  await new Promise((resolve) => setImmediate(resolve));
  const port = bg.port;
  const optionsSender = { id: mock.chrome.runtime.id, url: `chrome-extension://${mock.chrome.runtime.id}/options.html` };
  const key = "0123456789abcdef0123456789abcdef";
  const send = (msg, sender = optionsSender) => new Promise((resolve) => mock.listeners.onMessage[0](msg, sender, resolve));
  const hello = (origin) => send(
    { kind: "hello", realmToken: "r", documentKey: key },
    { id: mock.chrome.runtime.id, tab: { id: 101 }, frameId: 0, url: `${origin}/page`, origin },
  );
  let requestCalls = 0;
  const origRequest = mock.chrome.permissions.request;
  mock.chrome.permissions.request = async (...args) => {
    requestCalls += 1;
    return origRequest(...args);
  };
  assert.equal((await send({ cmd: "acknowledgeDisclosure", version: 1 })).ok, true);

  await bg.setCfg({ addIntent: { origin: "https://login.bank.com/path", at: 1 } });
  assert.equal(mock.storageData.cfg.addIntent, null);
  await bg.setCfg({ addIntent: { origin: "ftp://files.example", at: 1 } });
  assert.equal(mock.storageData.cfg.addIntent, null);
  await bg.setCfg({ addIntent: { origin: "https://login.bank.com", at: Number.NaN } });
  assert.equal(mock.storageData.cfg.addIntent, null);
  await bg.setCfg({ addIntent: { at: 5 } });
  assert.equal(mock.storageData.cfg.addIntent, null);
  await bg.setCfg({ addIntent: { origin: "https://login.bank.com", at: 42 } });
  assert.equal(mock.storageData.cfg.addIntent.origin, "https://login.bank.com");
  assert.equal(mock.storageData.cfg.addIntent.at, 42);
  // doInit's read forgets an intent older than ten minutes. This clock keeps at 42.
  bg.port.wallNow = () => 42;
  await bg.doInit();
  assert.equal(bg.port.addIntent.origin, "https://login.bank.com");
  assert.equal(bg.port.addIntent.at, 42);

  const fresh = {
    entries: ["https://example.com"],
    exact: ["https://example.com"],
    exactKnown: true,
    siteWide: [],
    declined: ["bank.com"],
    answered: false,
    sawMore: false,
    cleanAt: null,
  };
  port.fence = null;
  port.addIntent = null;
  const plain = await send({ cmd: "intendAddOrigin", origin: "https://login.bank.com", at: 999 });
  assert.equal(plain.ok, true);
  assert.equal(plain.stored, false);
  assert.equal(port.addIntent, null);

  port.fence = { ...fresh, entries: [...fresh.entries], exact: [...fresh.exact], declined: [...fresh.declined] };
  const content = await send(
    { cmd: "intendAddOrigin", origin: "https://login.bank.com", at: 999 },
    { id: mock.chrome.runtime.id, tab: { id: 101 }, frameId: 0, url: "https://login.bank.com/page", origin: "https://login.bank.com" },
  );
  assert.notEqual(content.stored, true);
  assert.equal(port.addIntent, null);

  const clock = 5_000_000;
  port.wallNow = () => clock;
  const stored = await send({ cmd: "intendAddOrigin", origin: "https://login.bank.com", at: 999 });
  assert.equal(stored.ok, true);
  assert.equal(stored.stored, true);
  assert.equal(port.addIntent.origin, "https://login.bank.com");
  assert.equal(port.addIntent.at, clock);

  port.addIntent = { origin: "https://login.bank.com", at: clock - 600001 };
  await bg.setCfg({ addIntent: port.addIntent });
  mock.grantedPermissions.add("*://*.bank.com/*");
  await bg.beginRead();
  assert.equal(port.fence.entries.includes("https://login.bank.com"), false);
  assert.equal(port.addIntent, null);
  assert.equal(mock.storageData.cfg.addIntent, null);
  assert.ok(port.fence.declined.includes("bank.com"));

  const fenceBeforeNull = structuredClone(port.fence);
  port.fence = null;
  port.addIntent = { origin: "https://login.bank.com", at: clock - 600001 };
  await bg.setCfg({ fence: null, addIntent: port.addIntent });
  await bg.beginRead();
  assert.equal(mock.storageData.cfg.addIntent, null);
  assert.equal(port.addIntent, null);
  assert.equal(port.fence, null);

  port.addIntent = { origin: "https://login.bank.com", at: clock + 1 };
  await bg.setCfg({ addIntent: port.addIntent });
  await bg.beginRead();
  assert.equal(port.addIntent && port.addIntent.at, clock + 1);
  assert.equal(mock.storageData.cfg.addIntent && mock.storageData.cfg.addIntent.at, clock + 1);
  assert.equal(port.fence, null);

  port.fence = fenceBeforeNull;
  await bg.setCfg({ fence: fenceBeforeNull });

  port.addIntent = { origin: "https://login.bank.com", at: clock + 1 };
  await bg.setCfg({ addIntent: port.addIntent });
  await bg.beginRead();
  assert.equal(port.fence.entries.includes("https://login.bank.com"), false);
  assert.equal(port.addIntent && port.addIntent.origin, "https://login.bank.com");
  assert.equal(port.addIntent && port.addIntent.at, clock + 1);
  assert.equal(mock.storageData.cfg.addIntent && mock.storageData.cfg.addIntent.origin, "https://login.bank.com");
  assert.equal(mock.storageData.cfg.addIntent && mock.storageData.cfg.addIntent.at, clock + 1);

  mock.grantedPermissions.delete("*://*.bank.com/*");
  mock.grantedPermissions.add("*://*/*");
  port.addIntent = { origin: "https://login.bank.com", at: clock };
  await bg.beginRead();
  assert.equal(port.fence.entries.includes("https://login.bank.com"), false);
  assert.equal(port.addIntent.origin, "https://login.bank.com");
  assert.equal(port.addIntent.at, clock);

  const declinedBefore = Array.from(port.fence.declined);
  await send({ cmd: "clearAddIntent", origin: "https://other.test" });
  assert.equal(port.addIntent.origin, "https://login.bank.com");
  assert.equal(port.addIntent.at, clock);
  await send({ cmd: "clearAddIntent", origin: "https://login.bank.com" });
  assert.equal(port.addIntent, null);
  assert.deepEqual(Array.from(port.fence.declined), declinedBefore);

  mock.grantedPermissions.clear();
  await bg.beginRead();
  port.addIntent = { origin: "https://login.bank.com", at: clock };
  const missed = await send({ cmd: "addGrantedOrigin", origin: "https://login.bank.com" });
  assert.equal(missed.ok, false);
  assert.equal(missed.result, "not_added");
  assert.equal(port.addIntent, null);
  assert.equal(H.originGranted(port, "https://login.bank.com"), false);
  assert.ok(port.fence.declined.includes("bank.com"));

  port.fence = {
    entries: ["https://example.com"],
    exact: ["https://example.com"],
    exactKnown: true,
    siteWide: [],
    declined: ["bank.com"],
    answered: false,
    sawMore: false,
    cleanAt: null,
  };
  port.addIntent = { origin: "https://login.bank.com", at: clock };
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*.login.bank.com/*");
  await bg.beginRead();
  assert.ok(port.fence.entries.includes("https://login.bank.com"));
  assert.equal(port.fence.declined.includes("bank.com"), false);
  assert.equal((await hello("https://mail.bank.com")).error, "origin_not_granted");

  port.fence = {
    entries: ["https://example.com"],
    exact: ["https://example.com"],
    exactKnown: true,
    siteWide: [],
    declined: ["bank.com"],
    answered: false,
    sawMore: false,
    cleanAt: null,
  };
  port.addIntent = { origin: "https://login.bank.com", at: clock };
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*.bank.com/*");
  await bg.beginRead();
  assert.ok(port.fence.entries.includes("https://login.bank.com"));
  assert.ok(port.fence.entries.includes("https://example.com"));
  assert.ok(port.fence.exact.includes("https://example.com"));
  assert.equal(port.fence.exact.includes("https://login.bank.com"), false);
  assert.equal(port.addIntent, null);
  assert.equal(port.fence.declined.includes("bank.com"), false);
  assert.equal(port.fence.sawMore, true);
  assert.equal((await hello("https://login.bank.com")).ok, true);
  assert.equal((await hello("https://bank.com")).error, "origin_not_granted");

  const beforeJoin = requestCalls;
  const again = await send({ cmd: "addGrantedOrigin", origin: "https://login.bank.com" });
  assert.equal(again.ok, true);
  assert.equal(requestCalls, beforeJoin);

  mock.grantedPermissions.add("*://*/*");
  const share = await send({ cmd: "shareEverySite" });
  assert.equal(share.ok, true);
  assert.equal(share.result, "shared");
  assert.equal(port.fence, null);
  assert.equal((await hello("https://mail.bank.com")).ok, true);
  assert.equal(requestCalls, 0);
});

test("fenced add joins the fence with no prompt and survives setCfg({paused:true})", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = {
    siteGrant: "live",
    fence: {
      entries: ["https://example.com"],
      exact: [],
      exactKnown: true,
      siteWide: [],
      declined: [],
      answered: false,
      sawMore: false,
      cleanAt: null,
    },
  };
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*.bank.com/*");
  mock.chrome.tabs.sendMessage = (tabId, msg, ...args) => {
    mock.sentTabMessages.push({ tabId, msg });
    if (msg?.kind === "confirmRealm") {
      const cb = typeof args[0] === "function" ? args[0] : (typeof args[1] === "function" ? args[1] : null);
      if (cb) cb({ realmToken: "r" });
      return Promise.resolve({ realmToken: "r" });
    }
    const cb = typeof args[0] === "function" ? args[0] : (typeof args[1] === "function" ? args[1] : null);
    if (cb) cb();
    return Promise.resolve();
  };

  // This is an existing agreement. A first agreement ends the fence.
  const { bg } = await bootStored(mock, { consent: 1 });
  const port = bg.port;
  assert.equal(port.fence.entries.includes("https://bank.com"), false);
  const optionsSender = { id: mock.chrome.runtime.id, url: `chrome-extension://${mock.chrome.runtime.id}/options.html` };
  let requestCalls = 0;
  const origRequest = mock.chrome.permissions.request;
  mock.chrome.permissions.request = async (...args) => {
    requestCalls++;
    return origRequest(...args);
  };

  const addRes = await new Promise(resolve => mock.listeners.onMessage[0](
    { cmd: "addGrantedOrigin", origin: "https://bank.com" },
    optionsSender,
    resolve
  ));
  assert.equal(addRes.ok, true);
  assert.equal(requestCalls, 0);
  assert.ok(port.fence.entries.includes("https://bank.com"));

  await bg.setCfg({ paused: true });
  assert.equal(mock.storageData.cfg.paused, true);
  assert.ok(mock.storageData.cfg.fence.entries.includes("https://bank.com"));
  assert.equal(Object.hasOwn(mock.storageData.cfg, "chosenOrigins"), false);
  assert.equal(Object.hasOwn(mock.storageData.cfg, "siteMode"), false);

  const senderBank = { id: mock.chrome.runtime.id, tab: { id: 101 }, frameId: 0, url: "https://bank.com/page", origin: "https://bank.com" };
  const resHello = await new Promise(resolve => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    senderBank,
    resolve
  ));
  assert.equal(resHello.ok, true);
});

test("excludedHosts, appLeftOut, and fence survive getCfg's drop of old fields and a later setCfg", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = {
    siteGrant: "live",
    excludedHosts: ["bank.com"],
    appLeftOut: ["mail.google.com"],
    appLeftOutRaw: ["Mail.google.com"],
    fence: {
      entries: ["https://bank.com"],
      exact: [],
      exactKnown: true,
      siteWide: [],
      declined: [],
      answered: false,
      sawMore: false,
      cleanAt: null,
    },
    chosenOrigins: ["https://old.example"],
    siteMode: "selected",
  };
  mock.grantedPermissions.clear();

  const sandbox = createSandbox(mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  await new Promise(resolve => setImmediate(resolve));

  assert.equal(Object.hasOwn(mock.storageData.cfg, "chosenOrigins"), false);
  assert.equal(Object.hasOwn(mock.storageData.cfg, "siteMode"), false);
  assert.deepEqual(Array.from(mock.storageData.cfg.excludedHosts), ["bank.com"]);
  assert.deepEqual(Array.from(mock.storageData.cfg.appLeftOut), ["mail.google.com"]);
  assert.deepEqual(Array.from(mock.storageData.cfg.fence.entries), ["https://bank.com"]);

  await bg.setCfg({ paused: true });
  assert.equal(mock.storageData.cfg.paused, true);
  assert.equal(mock.storageData.cfg.siteGrant, "live");
  assert.deepEqual(Array.from(mock.storageData.cfg.excludedHosts), ["bank.com"]);
  assert.deepEqual(Array.from(mock.storageData.cfg.appLeftOut), ["mail.google.com"]);
  assert.deepEqual(Array.from(mock.storageData.cfg.fence.entries), ["https://bank.com"]);
  assert.equal(Object.hasOwn(mock.storageData.cfg, "chosenOrigins"), false);
  assert.equal(Object.hasOwn(mock.storageData.cfg, "siteMode"), false);
});

function extensionSender(mock) {
  const id = mock.chrome.runtime.id;
  let url = `chrome-extension://${id}/options.html`;
  if (typeof mock.chrome.runtime.getURL === "function") {
    try { url = mock.chrome.runtime.getURL("options.html"); } catch (_e) {}
  }
  return { id, url };
}

test("lifecycle: failed leave-out save keeps the gate false", async () => {
  const { mock, sandbox, bg } = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  mock.grantedPermissions.add("*://*/*");
  await bg.beginRead();
  const port = bg.port;
  const H = sandbox.SolstoneHosts;
  assert.equal(H.originGranted(port, "https://bank.example"), true);
  port.excludedHosts = undefined;
  const queued = port.ruleQueue.length;
  const res = await sandbox.SolstoneRouter.route(
    { cmd: "setLeftOut", host: "bank.example", out: true },
    extensionSender(mock),
    { runtimeId: mock.chrome.runtime.id, port, setCfg: async () => { throw new Error("disk full"); } },
  );
  assert.equal(res.ok, false);
  assert.equal(res.error, "storage_error");
  assert.equal(H.originGranted(port, "https://bank.example"), false);
  assert.ok(port.excludedHosts.includes("bank.example"));
  assert.equal(port.ruleQueue.length, queued);
});

test("lifecycle: failed include save stays left out", async () => {
  const { mock, sandbox, bg } = await startWorker({
    siteGrant: "live", fence: null, excludedHosts: ["example.com"],
  }, { noGrants: true });
  mock.grantedPermissions.add("*://*/*");
  await bg.beginRead();
  const port = bg.port;
  const H = sandbox.SolstoneHosts;
  const gen = port.excludedGen;
  const queued = port.ruleQueue.length;
  assert.equal(H.originGranted(port, "https://example.com"), false);
  const res = await sandbox.SolstoneRouter.route(
    { cmd: "setLeftOut", host: "example.com", out: false },
    extensionSender(mock),
    { runtimeId: mock.chrome.runtime.id, port, setCfg: async () => { throw new Error("disk full"); } },
  );
  assert.equal(res.ok, false);
  assert.equal(res.error, "storage_error");
  assert.ok(port.excludedHosts.includes("example.com"));
  assert.equal(port.excludedGen, gen);
  assert.equal(port.ruleQueue.length, queued);
  assert.equal(H.originGranted(port, "https://example.com"), false);
});

test("lifecycle: after a restart, an app reset keeps every site the app had left out", async () => {
  const { mock, sandbox, bg } = await startWorker({
    siteGrant: "live",
    fence: null,
    appLeftOut: ["bank.com"],
    appLeftOutRaw: ["*.bank.com"],
    appLeftOutEpoch: "E1",
    appLeftOutRev: 5,
  }, { noGrants: true });
  const port = bg.port;
  await deliverState(port, { left_out: [], left_out_epoch: "E2", left_out_rev: 1 });
  await port.leftOutTail;
  assert.ok(port.excludedHosts.includes("bank.com"));
  mock.grantedPermissions.add("*://*/*");
  await bg.beginRead();
  assert.equal(sandbox.SolstoneHosts.originGranted(port, "https://bank.com"), false);
  const saved = Array.from(mock.storageData.cfg.excludedHosts || []);
  assert.ok(saved.includes("bank.com"));

  const second = await startWorker({
    siteGrant: "live",
    fence: null,
    excludedHosts: saved,
    appLeftOut: [],
    appLeftOutRaw: [],
    appLeftOutEpoch: "E2",
    appLeftOutRev: 1,
  }, { noGrants: true });
  second.mock.grantedPermissions.add("*://*/*");
  await second.bg.beginRead();
  assert.equal(second.sandbox.SolstoneHosts.originGranted(second.bg.port, "https://bank.com"), false);
});

test("lifecycle: after a restart, an app-side removal at a higher rev is applied and not re-sent", async () => {
  const { mock, bg } = await startWorker({
    siteGrant: "live",
    fence: null,
    excludedHosts: ["bank.com"],
    appLeftOut: ["bank.com"],
    appLeftOutRaw: ["bank.com"],
    appLeftOutEpoch: "E1",
    appLeftOutRev: 5,
  }, { noGrants: true });
  const port = bg.port;
  const sent = [];
  port.livePort = { postMessage: (message) => sent.push(message) };
  await deliverState(port, { left_out: [], left_out_epoch: "E1", left_out_rev: 6 });
  await port.leftOutTail;
  assert.equal(port.excludedHosts.includes("bank.com"), false);
  assert.equal(sent.some((message) => message.type === "site_rule" && message.host === "bank.com" && message.out === true), false);
  assert.equal(Array.from(mock.storageData.cfg.excludedHosts || []).includes("bank.com"), false);
});

test("lifecycle: an owner rule waits behind one already in flight, and a stuck one times out", async () => {
  const { bg } = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  const port = bg.port;
  const sent = [];
  port.livePort = { postMessage: (message) => sent.push(message) };
  port.handshake = "ready";
  port.leftOutCapable = true;
  port.outstandingRule = { id: 1, host: "a.com", out: true, sentAt: port.now() };
  port.queueSiteRule("y.com", true);
  assert.equal(sent.length, 0);
  port.outstandingRule.sentAt = port.now() - 11000;
  port.pumpRuleQueue();
  assert.equal(sent.length, 1);
  assert.equal(sent[0].host, "y.com");
  assert.equal(port.migrationBlocked, true);
});

test("lifecycle: an in-flight older frame keeps the leave-out, and a restart still leaves it out", async () => {
  const { mock, sandbox, bg } = await startWorker({
    siteGrant: "live",
    fence: null,
    excludedHosts: [],
    appLeftOut: ["bank.com"],
    appLeftOutRaw: ["*.bank.com"],
    appLeftOutEpoch: "E1",
    appLeftOutRev: 5,
  }, { noGrants: true });
  mock.grantedPermissions.add("*://*/*");
  await bg.beginRead();
  const port = bg.port;
  const H = sandbox.SolstoneHosts;
  assert.equal(H.originGranted(port, "https://news.example"), true);
  const left = await sandbox.SolstoneRouter.route(
    { cmd: "setLeftOut", host: "news.example", out: true },
    extensionSender(mock),
    { runtimeId: mock.chrome.runtime.id, port, setCfg: bg.setCfg },
  );
  assert.equal(left.ok, true);
  assert.ok(port.excludedHosts.includes("news.example"));
  assert.equal(H.originGranted(port, "https://news.example"), false);
  assert.ok(port.ruleQueue.some((item) => item.host === "news.example" && item.out === true));

  const stall = stallExclusionSave(port);
  try {
    const pending = port.commitLeftOut({
      appLeftOut: port.appLeftOut,
      appLeftOutRaw: port.appLeftOutRaw,
      appLeftOutEpoch: port.appLeftOutEpoch,
      appLeftOutRev: port.appLeftOutRev,
      excludedHosts: [],
    });
    await stall.hit;
    assert.ok(port.excludedHosts.includes("news.example"));
    await deliverState(port, { left_out: [], left_out_epoch: "E2", left_out_rev: 1 });
    assert.ok(port.excludedHosts.includes("news.example"));
    assert.ok(port.excludedHosts.includes("bank.com"));
    stall.release();
    await pending;
    const saved = Array.from(mock.storageData.cfg.excludedHosts || []);
    await port.leftOutTail;

    const restarted = await startWorker({
      siteGrant: "live",
      fence: null,
      excludedHosts: saved,
      appLeftOut: [],
      appLeftOutRaw: [],
      appLeftOutEpoch: "E2",
      appLeftOutRev: 1,
    }, { noGrants: true });
    restarted.mock.grantedPermissions.add("*://*/*");
    await restarted.bg.beginRead();
    assert.equal(restarted.sandbox.SolstoneHosts.originGranted(restarted.bg.port, "https://news.example"), false);
    assert.equal(restarted.sandbox.SolstoneHosts.originGranted(restarted.bg.port, "https://bank.com"), false);
  } finally {
    stall.release();
    stall.restore();
  }
});

test("lifecycle: every site excludes a left-out host, and an app list change closes an open tab", async () => {
  const { mock, sandbox, bg } = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  mock.grantedPermissions.add("*://*/*");
  mock.tabsList.splice(0, mock.tabsList.length, { id: 7, url: "https://news.example/story", status: "complete" });
  await bg.beginRead();
  const before = await mock.chrome.scripting.getRegisteredContentScripts();
  const initial = before.find((script) => script.id === "cs-all-sites");
  assert.ok(initial);
  assert.equal(initial.excludeMatches, undefined);

  const executed = [];
  const origExec = mock.chrome.scripting.executeScript;
  mock.chrome.scripting.executeScript = async (options) => {
    executed.push(options);
    return origExec(options);
  };
  await deliverState(bg.port, { left_out: ["news.example"], left_out_epoch: "E1", left_out_rev: 1 });
  await bg.port.leftOutTail;
  let updated;
  for (let i = 0; i < 10; i++) {
    const scripts = await mock.chrome.scripting.getRegisteredContentScripts();
    updated = scripts.find((script) => script.id === "cs-all-sites");
    if (updated?.excludeMatches?.includes("*://*.news.example/*")) break;
    await new Promise((resolve) => setImmediate(resolve));
  }
  assert.ok(updated);
  assert.ok(updated.excludeMatches.includes("*://*.news.example/*"));
  assert.equal(executed.some((call) => call?.target?.tabId === 7), false);
  assert.equal(sandbox.SolstoneHosts.originGranted(bg.port, "https://news.example"), false);

  const hello = await new Promise((resolve) => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    { id: mock.chrome.runtime.id, tab: { id: 7 }, frameId: 0, url: "https://news.example/story", origin: "https://news.example" },
    resolve,
  ));
  assert.equal(hello.ok, false);
  assert.equal(hello.error, "origin_not_granted");
});

test("lifecycle: auto-end after a restart leaves out a declined host from that read", async () => {
  const first = await startWorker({
    siteGrant: "live",
    fence: {
      entries: ["https://bank.com"],
      exact: [],
      exactKnown: true,
      siteWide: [],
      declined: ["mail.bank.com"],
      answered: false,
      sawMore: false,
      cleanAt: 1_000_000,
    },
    excludedHosts: [],
  }, { noGrants: true });
  assert.ok(first.bg.port.fence);
  assert.equal(first.bg.port.fence.cleanAt, 1_000_000);
  assert.equal(first.bg.port.livePatterns.length, 0);

  first.mock.grantedPermissions.add("*://*.bank.com/*");
  first.bg.port.wallNow = () => 1_000_000 + 60000;
  await first.bg.beginRead();
  assert.equal(first.bg.port.fence, null);
  assert.ok(first.bg.port.excludedHosts.includes("mail.bank.com"));
  assert.equal(first.sandbox.SolstoneHosts.originGranted(first.bg.port, "https://mail.bank.com"), false);
  const saved = Array.from(first.mock.storageData.cfg.excludedHosts || []);
  assert.ok(saved.includes("mail.bank.com"));
  assert.equal(first.mock.storageData.cfg.fence, null);

  const second = await startWorker({
    siteGrant: "live",
    fence: null,
    excludedHosts: saved,
  }, { noGrants: true });
  second.mock.grantedPermissions.add("*://*.bank.com/*");
  await second.bg.beginRead();
  assert.equal(second.sandbox.SolstoneHosts.originGranted(second.bg.port, "https://mail.bank.com"), false);
});

function confirmRealm(mock) {
  mock.chrome.tabs.sendMessage = (tabId, msg, opts, cb) => {
    const callback = typeof opts === "function" ? opts : cb;
    mock.sentTabMessages.push({ tabId, msg });
    if (msg?.kind === "confirmRealm") {
      callback?.({ realmToken: "r" });
      return Promise.resolve({ realmToken: "r" });
    }
    callback?.();
    return Promise.resolve();
  };
}

test("lifecycle: onRemoved publishes a closed lease before its permission snapshot settles", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = { siteGrant: "live", fence: null, startup: "existing" };
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://example.com/*");
  const sandbox = createSandbox(mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  const port = bg.port;
  port.hostCapture = "permitted";
  port.capturePermitted = true;
  port.consentVersion = 1;
  port.paused = false;
  port.lease = { token: "t", generation: "g", receivedAt: port.now(), freshnessMs: 10000 };
  assert.equal(port.getStatus().gate.open, true);

  const snapshot = deferred();
  const entered = deferred();
  let notifications = 0;
  const notify = port.notify.bind(port);
  port.notify = () => { notifications++; return notify(); };
  mock.chrome.tabs.query = () => {};
  mock.chrome.permissions.getAll = () => {
    entered.resolve();
    return snapshot.promise;
  };
  mock.grantedPermissions.delete("*://example.com/*");
  const removing = mock.listeners.onRemovedPerm[0]({ origins: ["*://example.com/*"] });
  assert.ok(notifications >= 1);
  assert.equal(port.getStatus().gate.open, false);
  assert.equal(port.livePatterns.includes("*://example.com/*"), false);
  await entered.promise;
  snapshot.reject(new Error("permission snapshot unavailable"));
  await removing;
  assert.equal(sandbox.SolstoneHosts.originGranted(port, "https://example.com"), false);
  assert.equal(port.getStatus().gate.open, false);
});

test("content withdrawal reaches existing leases before tab enumeration settles", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = { siteGrant: "live", fence: null, startup: "existing" };
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://example.com/*");
  const sandbox = createSandbox(mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  const port = bg.port;
  port.hostCapture = "permitted";
  port.capturePermitted = true;
  port.consentVersion = 1;
  port.paused = false;
  port.lease = { token: "t", generation: "g", receivedAt: port.now(), freshnessMs: 10000 };

  const content = contentHarness(sandbox.SolstoneCaptureGate);
  content.requests[0]({
    ok: true,
    lease: { token: "t", generation: "g", freshnessMs: 10000 },
    paused: false,
    consentVersion: 1,
    livePatterns: ["*://example.com/*"],
    fence: null,
    broadGrant: false,
    hostCapture: "permitted",
    capturePermitted: true,
    connectionGeneration: port.connectionGeneration,
    destinationGeneration: "g",
    captureEpoch: port.captureEpoch,
  });
  content.tick();
  assert.ok(content.reads > 0);
  const readsBefore = content.reads;
  content.sent.length = 0;

  mock.chrome.tabs.sendMessage = (tabId, msg, opts, cb) => {
    const callback = typeof opts === "function" ? opts : cb;
    mock.sentTabMessages.push({ tabId, msg });
    if (msg?.kind === "confirmRealm") {
      callback?.({ realmToken: "r" });
      return Promise.resolve({ realmToken: "r" });
    }
    content.msg(msg);
    callback?.();
    return Promise.resolve();
  };
  const hello = await new Promise((resolve) => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    { id: mock.chrome.runtime.id, tab: { id: 101 }, frameId: 0, url: "https://example.com/page", origin: "https://example.com" },
    resolve,
  ));
  assert.equal(hello.ok, true);

  const callbacks = [];
  mock.chrome.tabs.query = (_query, cb) => { callbacks.push(cb); };
  const snapshot = deferred();
  const entered = deferred();
  mock.chrome.permissions.getAll = () => {
    entered.resolve();
    return snapshot.promise;
  };
  mock.sentTabMessages.length = 0;
  mock.grantedPermissions.delete("*://example.com/*");
  const removing = mock.listeners.onRemovedPerm[0]({ origins: ["*://example.com/*"] });
  assert.equal(port.getStatus().gate.open, false);
  assert.ok(mock.sentTabMessages.length > 0);
  content.tick();
  assert.equal(content.reads, readsBefore);
  assert.equal(content.sent.some((m) => m.kind === "skim"), false);
  for (const callback of callbacks) callback?.(mock.tabsList);
  content.tick();
  assert.equal(content.reads, readsBefore);
  await entered.promise;
  snapshot.reject(new Error("probe cleanup"));
  await removing;
});

test("onRemoved during doInit, before port exists, stays in the tombstone set and the removed pattern is closed", async () => {
  const mock = createMockChrome();
  const stalled = deferred();
  const entered = deferred();
  let calls = 0;
  mock.chrome.permissions.getAll = async () => {
    calls += 1;
    if (calls === 1) {
      entered.resolve();
      await stalled.promise;
    }
    return { origins: ["*://example.com/*"] };
  };
  mock.storageData.cfg = { paused: false, chosenOrigins: ["https://example.com"] };
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://example.com/*");
  const sandbox = createSandbox(mock);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const initPromise = sandbox.SolstoneBackground.ensureInit();
  await entered.promise;
  assert.equal(sandbox.SolstoneBackground.port, null);
  mock.grantedPermissions.delete("*://example.com/*");
  for (const listener of mock.listeners.onRemovedPerm) listener({ origins: ["*://example.com/*"] });
  stalled.resolve();
  const port = await initPromise;
  assert.equal(port.tombstones.has("*://example.com/*"), true);
  assert.equal(port.livePatterns.includes("*://example.com/*"), false);
  assert.equal(sandbox.SolstoneHosts.originGranted(port, "https://example.com"), false);
});

test("an error on a site nobody shares is cleared at start, including an empty grant set", async () => {
  const alarmHeld = deferred();
  const mock = createMockChrome();
  mock.chrome.alarms.create = () => alarmHeld.promise;
  mock.storageData.cfg = { siteGrant: "live", fence: null };
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://kept.example/*");
  const sandbox = createSandbox(mock, true);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  await sandbox.SolstoneDB.put("meta", {
    registration: { "https://gone.example": "failed" },
    enqueue: { "https://gone.example": "enqueue_failed", "https://kept.example": "enqueue_failed" },
  }, "siteErrors");
  alarmHeld.resolve();
  const port = await sandbox.SolstoneBackground.ensureInit();
  assert.deepEqual(Object.keys(port.registration), []);
  assert.deepEqual(Object.keys(port.enqueue), ["https://kept.example"]);
  port.faults.set("https://gone.example", "denied");
  port.faults.set("https://kept.example", "denied");
  await sandbox.SolstoneBackground.beginRead();
  assert.equal(port.faults.has("https://gone.example"), false);
  assert.equal(port.faults.get("https://kept.example"), "denied");

  const alarmHeldEmpty = deferred();
  const mockEmpty = createMockChrome();
  mockEmpty.chrome.alarms.create = () => alarmHeldEmpty.promise;
  mockEmpty.storageData.cfg = { siteGrant: "live", fence: null };
  mockEmpty.grantedPermissions.clear();
  const sandboxEmpty = createSandbox(mockEmpty, true);
  vm.runInNewContext(readExtFile("background.js"), sandboxEmpty);
  await sandboxEmpty.SolstoneDB.put("meta", {
    registration: { "https://gone.example": "failed" },
    enqueue: { "https://gone.example": "enqueue_failed", "https://kept.example": "enqueue_failed" },
  }, "siteErrors");
  alarmHeldEmpty.resolve();
  const portEmpty = await sandboxEmpty.SolstoneBackground.ensureInit();
  assert.deepEqual(Object.keys(portEmpty.registration), []);
  assert.deepEqual(Object.keys(portEmpty.enqueue), []);
});

test("pause with the solstone app defaults on when the key is absent", async () => {
  const empty = await startWorker();
  assert.equal((await empty.bg.getCfg()).pauseWithApp, true);
  assert.equal(empty.bg.port.pauseWithApp, true);

  const current = await startWorker({ paused: false, siteGrant: "live", fence: null });
  assert.equal((await current.bg.getCfg()).pauseWithApp, true);
  assert.equal(current.bg.port.pauseWithApp, true);

  const off = await startWorker({
    paused: false, siteGrant: "live", fence: null, pauseWithApp: false,
  });
  assert.equal((await off.bg.getCfg()).pauseWithApp, false);
  assert.equal(off.bg.port.pauseWithApp, false);
});

test("turning pause with the app off updates an open tab without reloading it", async () => {
  const { mock, sandbox, bg } = await startWorker({
    siteGrant: "live", fence: null, paused: false,
  });
  let reloads = 0;
  mock.chrome.tabs.reload = () => { reloads += 1; };
  const port = bg.port;
  assert.equal(port.pauseWithApp, true);
  mock.sentTabMessages.length = 0;
  await deliverState(port, { capture: "paused", away: false });
  const pausedUpdate = mock.sentTabMessages.filter((entry) => entry.msg?.kind === "leaseUpdate").at(-1);
  assert.ok(pausedUpdate);
  assert.equal(pausedUpdate.msg.hostCapture, "paused");

  mock.sentTabMessages.length = 0;
  const id = mock.chrome.runtime.id;
  const result = await sandbox.SolstoneRouter.route(
    { cmd: "setConfig", pauseWithApp: false },
    { id, url: `chrome-extension://${id}/options.html` },
    { runtimeId: id, port, setCfg: bg.setCfg },
  );
  assert.equal(result.ok, true);
  const openUpdate = mock.sentTabMessages.filter((entry) => entry.msg?.kind === "leaseUpdate").at(-1);
  assert.ok(openUpdate);
  assert.equal(openUpdate.msg.hostCapture, "permitted");
  assert.equal(openUpdate.msg.capturePermitted, true);
  assert.equal(reloads, 0);
});

test("an older applySnapshot awaiting setCfg does not overwrite a newer read", async () => {
  const { mock, bg } = await startWorker({
    siteGrant: "live",
    fence: {
      entries: ["https://bank.com"],
      exact: [],
      exactKnown: true,
      siteWide: [],
      declined: [],
      answered: false,
      sawMore: false,
      cleanAt: null,
    },
  });
  const port = bg.port;
  port.fence = {
    entries: ["https://bank.com"],
    exact: [],
    exactKnown: true,
    siteWide: [],
    declined: [],
    answered: false,
    sawMore: false,
    cleanAt: null,
  };
  port.livePatterns = ["*://*.bank.com/*"];
  port.broadGrant = false;
  port.readSerial = 1;

  const gate = deferred();
  const entered = deferred();
  const origSet = mock.chrome.storage.local.set.bind(mock.chrome.storage.local);
  let stall = true;
  mock.chrome.storage.local.set = async (obj) => {
    if (stall && obj.cfg) {
      stall = false;
      entered.resolve();
      await gate.promise;
    }
    return origSet(obj);
  };

  const older = bg.applySnapshot(["*://*.other.com/*"], false, { serial: 1 });
  await entered.promise;
  port.readSerial = 2;
  const newer = bg.applySnapshot(["*://*.newer.com/*"], false, { serial: 2 });
  gate.resolve();
  await older;
  await newer;
  assert.deepEqual(Array.from(port.livePatterns), ["*://*.newer.com/*"]);
});

test("hello awaited across a dropped older read sees the newer grants", async () => {
  const { mock, bg } = await startWorker({ siteGrant: "live", fence: null, startup: "existing" }, { noGrants: true });
  mock.grantedPermissions.add("*://*.old.example/*");
  await bg.beginRead();
  confirmRealm(mock);

  const gate = deferred();
  const entered = deferred();
  let calls = 0;
  mock.chrome.permissions.getAll = async () => {
    calls += 1;
    if (calls === 1) {
      entered.resolve();
      await gate.promise;
      return { origins: ["*://*.old.example/*"] };
    }
    return { origins: ["*://*.new.example/*"] };
  };

  const helloPromise = new Promise((resolve) => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    { id: mock.chrome.runtime.id, tab: { id: 7 }, frameId: 0, url: "https://new.example/page", origin: "https://new.example" },
    resolve,
  ));
  await entered.promise;
  const newer = bg.beginRead();
  await newer;
  assert.ok(bg.port.livePatterns.includes("*://*.new.example/*"));
  gate.resolve();
  const res = await helloPromise;
  assert.equal(res.ok, true);
  assert.ok(res.livePatterns.includes("*://*.new.example/*"));
  assert.equal(res.livePatterns.includes("*://*.old.example/*"), false);
});

test("safari alarm: a failed clear stays paused and does not clear the database; a successful clear stays paused while it clears", async () => {
  const mock = createMockChrome();
  let reloads = 0;
  mock.chrome.runtime.reload = () => { reloads += 1; };
  const sandbox = await startSafari(mock, new IDBFactory());
  const port = sandbox.SolstoneBackground.port;
  port.paused = false;
  await mock.listeners.onAlarm[0]({ name: "native-port" });
  assert.equal(port.paused, false);
  assert.equal(reloads, 0);

  await sandbox.SolstoneDB.put("outbox", { batchId: "b1", origin: "https://example.com" });
  port.paused = false;
  for (const key of Object.keys(mock.storageData)) delete mock.storageData[key];
  mock.chrome.storage.local.set = async () => { throw new Error("storage set error"); };
  await mock.listeners.onAlarm[0]({ name: "native-port" });
  assert.equal(port.paused, true);
  assert.equal((await sandbox.SolstoneDB.getAll("outbox")).length, 1);
  assert.equal(reloads, 0);

  const mockOk = createMockChrome();
  let reloadsOk = 0;
  mockOk.chrome.runtime.reload = () => { reloadsOk += 1; };
  const sandboxOk = await startSafari(mockOk, new IDBFactory());
  await sandboxOk.SolstoneDB.put("outbox", { batchId: "b2", origin: "https://example.com" });
  const portOk = sandboxOk.SolstoneBackground.port;
  portOk.paused = false;
  let pausedDuringClear = null;
  const origClear = sandboxOk.SolstoneDB.clear;
  sandboxOk.SolstoneDB.clear = async (store) => {
    pausedDuringClear = portOk.paused;
    return origClear.call(sandboxOk.SolstoneDB, store);
  };
  for (const key of Object.keys(mockOk.storageData)) delete mockOk.storageData[key];
  await mockOk.listeners.onAlarm[0]({ name: "native-port" });
  assert.equal(pausedDuringClear, true);
  assert.equal(portOk.paused, true);
  assert.equal(reloadsOk, 1);
  assert.deepEqual(await sandboxOk.SolstoneDB.getAll("outbox"), []);
});

test("exactOnlyOrigins null with *://*/* refuses https://login.bank.com", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = { chosenOrigins: ["https://bank.com"], exactOnlyOrigins: null };
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://*/*");
  const sandbox = createSandbox(mock, true);
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  const port = bg.port;
  assert.equal(port.fence.exactKnown, true);
  assert.ok(Array.from(port.fence.exact).includes("https://bank.com"));
  confirmRealm(mock);
  const res = await new Promise((resolve) => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    { id: mock.chrome.runtime.id, tab: { id: 101 }, frameId: 0, url: "https://login.bank.com/page", origin: "https://login.bank.com" },
    resolve,
  ));
  assert.equal(res.ok, false);
  assert.equal(sandbox.SolstoneHosts.originGranted(port, "https://login.bank.com"), false);
  assert.equal(sandbox.SolstoneHosts.originGranted(port, "https://bank.com"), true);
});

function broadPageGrant(epoch) {
  return {
    ok: true,
    broadGrant: true,
    livePatterns: ["*://*/*"],
    fence: null,
    lease: { token: "t", generation: "g", freshnessMs: 10000 },
    paused: false,
    consentVersion: 1,
    hostCapture: "permitted",
    capturePermitted: true,
    captureEpoch: epoch,
    connectionGeneration: 1,
    destinationGeneration: "g",
  };
}

test("content: two read_not_executed replies then a success leave the refusal count at 0", async () => {
  const { sandbox } = await startWorker({ siteGrant: "live", fence: null });
  const h = contentHarness(sandbox.SolstoneCaptureGate);
  h.requests[0](broadPageGrant(1));
  const reads = () => h.sent.filter((m) => m.kind === "read").length;
  h.tick();
  assert.equal(reads(), 1);
  h.failRead("read_not_executed");
  h.tick();
  assert.equal(reads(), 2);
  h.failRead("read_not_executed");
  h.tick();
  assert.equal(reads(), 3);
  assert.equal(h.executeRead(), true);
  h.finishRead({ ok: true });
  h.showVisible();
  assert.equal(reads(), 4);
  h.failRead("read_not_executed");
  h.showVisible();
  assert.equal(reads(), 5);
});

test("content: the refusal cap holds across a lease renewal", async () => {
  const { sandbox } = await startWorker({ siteGrant: "live", fence: null });
  const h = contentHarness(sandbox.SolstoneCaptureGate);
  h.requests[0](broadPageGrant(1));
  const reads = () => h.sent.filter((m) => m.kind === "read").length;
  h.tick();
  h.failRead("browser_access_denied");
  h.tick();
  h.failRead("browser_access_denied");
  h.tick();
  h.failRead("read_not_executed");
  assert.equal(reads(), 3);
  h.requests[0](broadPageGrant(2));
  h.tick();
  h.showVisible();
  assert.equal(reads(), 3);
  h.pageshow({ persisted: true });
  assert.equal(h.requests.length, 2);
  h.requests[1](broadPageGrant(2));
  h.showVisible();
  assert.equal(reads(), 4);
});

test("content: a lease renewal keeps the refusal cap", async () => {
  const { sandbox } = await startWorker({ siteGrant: "live", fence: null });
  const h = contentHarness(sandbox.SolstoneCaptureGate);
  h.requests[0](broadPageGrant(1));
  const reads = () => h.sent.filter((m) => m.kind === "read").length;
  h.tick();
  h.failRead("browser_access_denied");
  h.tick();
  h.failRead("browser_access_denied");
  h.tick();
  h.failRead("read_not_executed");
  assert.equal(reads(), 3);
  assert.equal(h.intervalsArmed(), 0);
  const renewed = Object.assign(broadPageGrant(1), {
    lease: { token: "renewed", generation: "g", freshnessMs: 10000 },
  });
  h.msg(Object.assign({ kind: "leaseUpdate" }, renewed));
  assert.equal(h.requests.length, 2);
  h.requests[1](renewed);
  h.tick();
  assert.equal(reads(), 3);
  assert.equal(h.intervalsArmed(), 0);
});

function setGrants(mock, patterns) {
  mock.grantedPermissions.clear();
  for (const pattern of patterns) mock.grantedPermissions.add(pattern);
}

// background.js calls init() as it evaluates, and doInit reads consent after
// its first await. Hold that await so a consent put is visible to this worker.
async function bootPin(mock, { consent = false, prepare } = {}) {
  const sandbox = createSandbox(mock, true);
  sandbox.indexedDB = new IDBFactory();
  if (prepare) prepare(sandbox);
  const held = deferred();
  if (consent) mock.chrome.alarms.create = () => held.promise;
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  if (consent) {
    await sandbox.SolstoneDB.put("meta", sandbox.SolstoneCaptureGate.CONSENT_VERSION, "consentVersion");
    held.resolve();
  }
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  return { mock, sandbox, bg };
}

function pinHello(mock, origin) {
  return new Promise((resolve) => mock.listeners.onMessage[0](
    { kind: "hello", realmToken: "r", documentKey: "0123456789abcdef0123456789abcdef" },
    { id: mock.chrome.runtime.id, tab: { id: 7 }, frameId: 0, url: origin + "/page", origin },
    resolve,
  ));
}

function pinExt(mock) {
  return extensionSender(mock);
}

function pinSend(mock, msg) {
  return new Promise((resolve) => mock.listeners.onMessage[0](msg, pinExt(mock), resolve));
}

function assertEmptyFence(fence) {
  assert.ok(fence && typeof fence === "object");
  assert.deepEqual(Array.from(fence.entries), []);
  assert.equal(fence.exactKnown, true);
}

// Stall the app writer before it joins the shared cfg queue, so a real
// owner change can finish while this older write is still pending.
function stallExclusionSave(port) {
  const persist = port.persistCfg;
  const gate = deferred();
  const entered = deferred();
  port.persistCfg = async patch => {
    entered.resolve();
    await gate.promise;
    return persist(patch);
  };
  return { hit: entered.promise, release: gate.resolve, restore() { port.persistCfg = persist; } };
}

async function bootRestart(saved) {
  const mock = createMockChrome();
  setGrants(mock, ["*://*/*"]);
  mock.storageData.cfg = { siteGrant: "live", fence: null, excludedHosts: Array.from(saved || []) };
  return bootPin(mock);
}

const FENCE_START_RUNTIMES = ["chrome", "firefox", "safari"];

function pinRuntime(mock, runtime) {
  if (runtime === "safari") {
    mock.chrome.runtime.getURL = (path) => `safari-web-extension://6f4d5042-ab48-42e5-a191-38327b4ea30b/${path}`;
  }
  if (runtime !== "firefox") return undefined;
  return (sandbox) => {
    sandbox.browser = {
      runtime: { getBrowserInfo: async () => ({ name: "Firefox" }) },
    };
  };
}

function bootPinOn(mock, runtime, options) {
  return bootPin(mock, { ...options, prepare: pinRuntime(mock, runtime) });
}

test("pin: all-sites owner with current consent and every-site grant keeps no fence", async () => {
  for (const runtime of FENCE_START_RUNTIMES) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*/*"]);
    mock.storageData.cfg = { siteMode: "all", allSitesConsent: 1, chosenOrigins: ["https://bank.com"] };
    const { bg } = await bootPinOn(mock, runtime, { consent: true });
    assert.equal(bg.port.fence, null);
    assert.equal(Object.hasOwn(mock.storageData.cfg, "chosenOrigins"), false);
    confirmRealm(mock);
    const hello = await pinHello(mock, "https://bank.com");
    assert.equal(hello.ok, true);
  }
});

test("pin: all-sites row without current consent is an empty fence", async () => {
  for (const runtime of FENCE_START_RUNTIMES) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*/*"]);
    mock.storageData.cfg = { siteMode: "all", allSitesConsent: 1, chosenOrigins: ["https://bank.com"] };
    const { bg } = await bootPinOn(mock, runtime);
    assertEmptyFence(bg.port.fence);
    const hello = await pinHello(mock, "https://bank.com");
    assert.equal(hello.error, "origin_not_granted");
  }
});

test("pin: all-sites row without the every-site grant is an empty fence", async () => {
  for (const runtime of FENCE_START_RUNTIMES) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*.bank.com/*"]);
    mock.storageData.cfg = { siteMode: "all", allSitesConsent: 1, chosenOrigins: ["https://bank.com"] };
    const { bg } = await bootPinOn(mock, runtime, { consent: true });
    assertEmptyFence(bg.port.fence);
    const hello = await pinHello(mock, "https://bank.com");
    assert.equal(hello.error, "origin_not_granted");
  }
});

test("pin: offeredOrigins become no fence entries", async () => {
  for (const runtime of FENCE_START_RUNTIMES) {
    const mock = createMockChrome();
    setGrants(mock, []);
    mock.storageData.cfg = { offeredOrigins: ["https://bank.com"] };
    const { bg } = await bootPinOn(mock, runtime);
    assert.deepEqual(Array.from(bg.port.fence.entries), []);
  }
});

test("pin: legacy grantedOrigins become the fence entries", async () => {
  for (const runtime of FENCE_START_RUNTIMES) {
    const mock = createMockChrome();
    setGrants(mock, []);
    mock.storageData.cfg = { grantedOrigins: ["https://bank.com", "https://shop.com"] };
    const { bg } = await bootPinOn(mock, runtime);
    assert.deepEqual(Array.from(bg.port.fence.entries), ["https://bank.com", "https://shop.com"]);
  }
});

test("pin: formatCfg keeps answered, sawMore, and startup across a restart", async () => {
  for (const runtime of FENCE_START_RUNTIMES) {
    const mock = createMockChrome();
    setGrants(mock, []);
    mock.storageData.cfg = {
      siteGrant: "live",
      startup: "kept-for-restart",
      fence: {
        entries: ["https://bank.com"],
        exact: [],
        exactKnown: true,
        siteWide: [],
        declined: [],
        answered: true,
        sawMore: true,
        cleanAt: 123,
      },
    };
    const { bg } = await bootPinOn(mock, runtime);
    assert.equal(mock.storageData.cfg.startup, "kept-for-restart");
    assert.equal(mock.storageData.cfg.fence.answered, true);
    assert.equal(mock.storageData.cfg.fence.sawMore, true);
    assert.equal(mock.storageData.cfg.fence.cleanAt, 123);
    assert.equal(bg.port.fence.answered, true);
    assert.equal(bg.port.fence.sawMore, true);
    assert.equal(bg.port.fence.cleanAt, 123);
  }
});

test("pin: offeredOrigins stay out of a fence that already has chosen sites", async () => {
  const mock = createMockChrome();
  setGrants(mock, ["*://*.other.com/*"]);
  mock.storageData.cfg = {
    siteMode: "selected",
    chosenOrigins: ["https://bank.com"],
    offeredOrigins: ["https://other.com"],
  };
  const { bg } = await bootPin(mock);
  confirmRealm(mock);
  const hello = await pinHello(mock, "https://other.com");
  assert.equal(hello.error, "origin_not_granted");
  assert.deepEqual(Array.from(bg.port.fence.entries), ["https://bank.com"]);
  assert.ok(bg.port.fence.entries.length > 0);
});

test("pin: shareThemToo rejects the shown widening once that grant is gone", async () => {
  const booted = await bootFence(["http://bank.com"], ["*://*.bank.com/*"]);
  const question = booted.sandbox.SolstoneHosts.beyondExample(
    booted.bg.port.fence,
    Array.from(booted.bg.port.livePatterns),
    [],
  );
  assert.equal(question.kind, "wider");
  const shown = Array.from(question.shown);
  // The old shown list is as long as the grant that replaced it, so a length check would accept it.
  assert.equal(shown.length, 1);
  setGrants(booted.mock, ["*://*.other.com/*"]);
  const result = await pinSend(booted.mock, { cmd: "shareThemToo", shown });
  assert.equal(result.ok, false);
  assert.equal(result.result, "question_changed");
  assert.notEqual(booted.bg.port.fence, null);
});

test("pin: revoking inside a hello's own read closes the next hello", async () => {
  const mock = createMockChrome();
  setGrants(mock, ["*://*.bank.com/*"]);
  mock.storageData.cfg = { siteGrant: "live", fence: null };
  await bootPin(mock);
  confirmRealm(mock);
  const origGetAll = mock.chrome.permissions.getAll;
  let reads = 0;
  // Revoke inside this hello's permission read. No removal listener fires.
  mock.chrome.permissions.getAll = () => {
    reads += 1;
    const call = reads;
    return origGetAll().then((result) => {
      if (call === 1) mock.grantedPermissions.delete("*://*.bank.com/*");
      return result;
    });
  };
  const first = await pinHello(mock, "https://bank.com");
  assert.equal(first.ok, true);
  const second = await pinHello(mock, "https://bank.com");
  assert.equal(second.error, "origin_not_granted");
});

function liveAccountFence(extra = {}) {
  return {
    siteGrant: "live",
    fence: {
      entries: ["https://bank.com"],
      exact: [],
      exactKnown: true,
      siteWide: [],
      declined: [],
      answered: false,
      sawMore: false,
      cleanAt: null,
      ...extra,
    },
  };
}

test("pin: sawMore latches across a clean read", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  mock.storageData.cfg = liveAccountFence({ sawMore: true, cleanAt: 1000000 });
  const { bg } = await bootPin(mock);
  bg.port.wallNow = () => 1000000 + 120000;
  setGrants(mock, ["*://*.bank.com/*"]);
  await bg.beginRead();
  assert.notEqual(bg.port.fence, null);
  assert.equal(bg.port.fence.sawMore, true);
});

test("pin: a tombstone-filtered read is not clean", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  mock.storageData.cfg = liveAccountFence({ cleanAt: 1000000 });
  const { bg } = await bootPin(mock);
  bg.port.wallNow = () => 1000000 + 60000;
  setGrants(mock, ["*://*.bank.com/*", "*://*.other.com/*"]);
  bg.port.tombstones.add("*://*.other.com/*");
  await bg.beginRead();
  assert.notEqual(bg.port.fence, null);
  assert.equal(bg.port.fence.sawMore, false);
  assert.equal(bg.port.fence.cleanAt, 1000000);
});

test("pin: an http fence entry does not account for a pattern", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  mock.storageData.cfg = liveAccountFence();
  mock.storageData.cfg.fence.entries = ["http://bank.com"];
  const { bg } = await bootPin(mock);
  setGrants(mock, ["*://*.bank.com/*"]);
  await bg.beginRead();
  assert.equal(bg.port.fence.sawMore, true);
  assert.notEqual(bg.port.fence, null);
});

test("pin: a port-bearing fence entry does not account for a pattern", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  mock.storageData.cfg = liveAccountFence();
  mock.storageData.cfg.fence.entries = ["https://bank.com:18431"];
  const { bg } = await bootPin(mock);
  setGrants(mock, ["*://*.bank.com/*"]);
  await bg.beginRead();
  assert.equal(bg.port.fence.sawMore, true);
  assert.notEqual(bg.port.fence, null);
});

test("pin: an exact fence entry does not account for a pattern", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  mock.storageData.cfg = liveAccountFence();
  mock.storageData.cfg.fence.entries = ["https://bank.com"];
  mock.storageData.cfg.fence.exact = ["https://bank.com"];
  const { bg } = await bootPin(mock);
  setGrants(mock, ["*://*.bank.com/*"]);
  await bg.beginRead();
  assert.equal(bg.port.fence.sawMore, true);
  assert.notEqual(bg.port.fence, null);
});

test("pin: excludedGen keeps a leave-out and an include", async () => {
  const leave = createMockChrome();
  setGrants(leave, ["*://*/*"]);
  leave.storageData.cfg = { siteGrant: "live", fence: null, excludedHosts: [] };
  const first = await bootPin(leave);
  const leaveStall = stallExclusionSave(first.bg.port);
  try {
    const pending = first.bg.port.commitLeftOut({ excludedHosts: [] });
    await leaveStall.hit;
    const left = await pinSend(leave, { cmd: "setLeftOut", host: "bank.com", out: true });
    assert.equal(left.ok, true);
    leaveStall.release();
    await pending;
    await first.bg.port.leftOutTail;
  } finally {
    leaveStall.release();
    leaveStall.restore();
  }
  const leftSaved = Array.from(leave.storageData.cfg.excludedHosts || []);
  const leftRestart = await bootRestart(leftSaved);
  assert.equal(leftRestart.sandbox.SolstoneHosts.originGranted(leftRestart.bg.port, "https://bank.com"), false);
  assert.equal((await pinHello(leftRestart.mock, "https://bank.com")).error, "origin_not_granted");

  const include = createMockChrome();
  setGrants(include, ["*://*/*"]);
  include.storageData.cfg = { siteGrant: "live", fence: null, excludedHosts: ["bank.com", "shop.com"] };
  const second = await bootPin(include);
  const includeStall = stallExclusionSave(second.bg.port);
  try {
    const pending = second.bg.port.commitLeftOut({ excludedHosts: ["shop.com"] });
    await includeStall.hit;
    const back = await pinSend(include, { cmd: "setLeftOut", host: "shop.com", out: false });
    assert.equal(back.ok, true);
    includeStall.release();
    await pending;
    await second.bg.port.leftOutTail;
  } finally {
    includeStall.release();
    includeStall.restore();
  }
  const includeSaved = Array.from(include.storageData.cfg.excludedHosts || []);
  const includeRestart = await bootRestart(includeSaved);
  assert.equal(includeRestart.sandbox.SolstoneHosts.originGranted(includeRestart.bg.port, "https://bank.com"), false);
  assert.equal((await pinHello(includeRestart.mock, "https://bank.com")).error, "origin_not_granted");
  confirmRealm(includeRestart.mock);
  assert.equal((await pinHello(includeRestart.mock, "https://shop.com")).ok, true);
});

test("pin: excludedGen keeps the removal fallback", async () => {
  const mock = createMockChrome();
  setGrants(mock, ["*://*/*"]);
  mock.storageData.cfg = { siteGrant: "live", fence: null, excludedHosts: [] };
  const { sandbox, bg } = await bootPin(mock);
  const stall = stallExclusionSave(bg.port);
  try {
    const pending = bg.port.commitLeftOut({ excludedHosts: [] });
    await stall.hit;
    const removed = await pinSend(mock, { cmd: "removeGrantedOrigin", origin: "https://bank.com" });
    assert.equal(removed.ok, true);
    stall.release();
    await pending;
    await bg.port.leftOutTail;
  } finally {
    stall.release();
    stall.restore();
  }
  const saved = Array.from(mock.storageData.cfg.excludedHosts || []);
  const restarted = await bootRestart(saved);
  assert.equal(restarted.sandbox.SolstoneHosts.originGranted(restarted.bg.port, "https://bank.com"), false);
  assert.equal((await pinHello(restarted.mock, "https://bank.com")).error, "origin_not_granted");
});

test("pin: excludedGen keeps an automatic fence end", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  mock.storageData.cfg = {
    siteGrant: "live",
    fence: {
      entries: ["https://bank.com"],
      exact: [],
      exactKnown: true,
      siteWide: [],
      declined: ["bank.com"],
      answered: false,
      sawMore: false,
      cleanAt: 1000000,
    },
    excludedHosts: [],
  };
  const { sandbox, bg } = await bootPin(mock);
  bg.port.wallNow = () => 1000000 + 60000;
  setGrants(mock, ["*://*.bank.com/*"]);
  const stall = stallExclusionSave(bg.port);
  try {
    const pending = bg.port.commitLeftOut({ excludedHosts: [] });
    await stall.hit;
    await bg.beginRead();
    assert.equal(bg.port.fence, null);
    assert.ok(bg.port.excludedHosts.includes("bank.com"));
    stall.release();
    await pending;
    await bg.port.leftOutTail;
  } finally {
    stall.release();
    stall.restore();
  }
  const saved = Array.from(mock.storageData.cfg.excludedHosts || []);
  const restarted = await bootRestart(saved);
  assert.equal(restarted.sandbox.SolstoneHosts.originGranted(restarted.bg.port, "https://bank.com"), false);
  assert.equal((await pinHello(restarted.mock, "https://bank.com")).error, "origin_not_granted");
});

test("pin: excludedGen keeps a share fence end", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  mock.storageData.cfg = {
    siteGrant: "live",
    fence: {
      entries: ["https://bank.com"],
      exact: [],
      exactKnown: true,
      siteWide: [],
      declined: ["bank.com"],
      answered: false,
      sawMore: false,
      cleanAt: null,
    },
    excludedHosts: [],
  };
  const { sandbox, bg } = await bootPin(mock);
  setGrants(mock, ["*://*.bank.com/*"]);
  const stall = stallExclusionSave(bg.port);
  try {
    const pending = bg.port.commitLeftOut({ excludedHosts: [] });
    await stall.hit;
    const shared = await pinSend(mock, { cmd: "shareThemToo", shown: [] });
    assert.equal(shared.ok, true);
    assert.equal(shared.result, "shared");
    stall.release();
    await pending;
    await bg.port.leftOutTail;
  } finally {
    stall.release();
    stall.restore();
  }
  const saved = Array.from(mock.storageData.cfg.excludedHosts || []);
  const restarted = await bootRestart(saved);
  assert.equal(restarted.sandbox.SolstoneHosts.originGranted(restarted.bg.port, "https://bank.com"), false);
  assert.equal((await pinHello(restarted.mock, "https://bank.com")).error, "origin_not_granted");
});

test("pin: an older read after the fence-write await does not restore a revoked grant", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  mock.storageData.cfg = {
    siteGrant: "live",
    fence: {
      entries: ["https://shop.com"],
      exact: [],
      exactKnown: true,
      siteWide: [],
      declined: [],
      answered: false,
      sawMore: false,
      cleanAt: null,
    },
  };
  const { sandbox, bg } = await bootPin(mock);
  const port = bg.port;
  let calls = 0;
  mock.chrome.permissions.getAll = async () => {
    calls += 1;
    if (calls === 1) return { origins: ["*://*.shop.com/*", "*://*.bank.com/*"] };
    return { origins: ["*://*.shop.com/*"] };
  };
  const stalls = [];
  const origSet = mock.chrome.storage.local.set.bind(mock.chrome.storage.local);
  mock.chrome.storage.local.set = async (obj) => {
    if (obj.cfg && obj.cfg.fence && typeof obj.cfg.fence === "object") {
      const gate = deferred();
      const entered = deferred();
      stalls.push({ gate, entered });
      entered.resolve();
      await gate.promise;
    }
    return origSet(obj);
  };
  const older = bg.beginRead();
  while (stalls.length < 1) {
    await new Promise((resolve) => setImmediate(resolve));
  }
  await stalls[0].entered.promise;
  const olderSerial = port.readSerial;
  const newer = bg.beginRead();
  while (port.readSerial <= olderSerial) {
    await new Promise((resolve) => setImmediate(resolve));
  }
  stalls[0].gate.resolve();
  while (stalls.length < 2) {
    await new Promise((resolve) => setImmediate(resolve));
  }
  await stalls[1].entered.promise;
  assert.equal(Array.from(port.livePatterns).includes("*://*.bank.com/*"), false);
  assert.equal(sandbox.SolstoneHosts.originGranted(port, "https://bank.com"), false);
  stalls[1].gate.resolve();
  await older;
  await newer;
  assert.deepEqual(Array.from(port.livePatterns), ["*://*.shop.com/*"]);
  assert.equal(sandbox.SolstoneHosts.originGranted(port, "https://bank.com"), false);
  assert.equal((await pinHello(mock, "https://bank.com")).error, "origin_not_granted");
  confirmRealm(mock);
  assert.equal((await pinHello(mock, "https://shop.com")).ok, true);
});

function pinFrame(mock, origin, msg) {
  return new Promise((resolve) => mock.listeners.onMessage[0](
    msg,
    { id: mock.chrome.runtime.id, tab: { id: 7 }, frameId: 0, url: origin + "/page", origin },
    resolve,
  ));
}

async function burstHellos(order) {
  const mock = createMockChrome();
  setGrants(mock, ["*://*/*"]);
  mock.storageData.cfg = { siteGrant: "live", fence: null };
  const { bg } = await bootPin(mock);
  const port = bg.port;
  port.hostCapture = "permitted";
  port.capturePermitted = true;
  port.consentVersion = 1;
  port.paused = false;
  port.lease = { token: "t", generation: "g", receivedAt: port.now(), freshnessMs: 10000 };
  mock.chrome.scripting.executeScript = async () => [{ frameId: 0, result: true }];
  confirmRealm(mock);
  mock.hold("permissions.getAll");
  const origin = "https://bank.com";
  const pending = [];
  for (let i = 0; i < 7; i += 1) pending.push(pinHello(mock, origin));
  const handles = [];
  for (let i = 0; i < 7; i += 1) handles.push(await mock.held("permissions.getAll"));
  for (const index of order) handles[index].release();
  const results = await Promise.all(pending);
  assert.equal(results[6].ok, true, JSON.stringify(results.map((result) => result.error || "ok")));
  for (let i = 0; i < 6; i += 1) {
    assert.equal(results[i].error, "challenge_mismatch", JSON.stringify(results[i]));
  }
  const read = await pinFrame(mock, origin, {
    kind: "read",
    realmToken: "r",
    documentKey: "0123456789abcdef0123456789abcdef",
    action: "skim",
    requestId: 1,
    captureEpoch: port.captureEpoch,
    leaseToken: port.lease.token,
  });
  assert.equal(read.ok, true, JSON.stringify(read));
}

test("pin: the last of seven hellos is the one that can read", async () => {
  await burstHellos([6, 5, 4, 3, 2, 1, 0]);
  await burstHellos([2, 5, 0, 6, 3, 1, 4]);
});

test("pin: a stale hello read loses to a newer revocation", async () => {
  const mock = createMockChrome();
  setGrants(mock, ["*://*.bank.com/*"]);
  mock.storageData.cfg = { siteGrant: "live", fence: null };
  const { bg } = await bootPin(mock);
  confirmRealm(mock);
  mock.hold("permissions.getAll");
  let settled = false;
  const hello = pinHello(mock, "https://bank.com").then((result) => {
    settled = true;
    return result;
  });
  const olderRead = await mock.held("permissions.getAll");
  const newer = bg.beginRead();
  const newerRead = await mock.held("permissions.getAll");
  assert.equal(mock.grantedPermissions.has("*://*.bank.com/*"), true);
  olderRead.release();
  await new Promise((resolve) => setImmediate(resolve));
  await new Promise((resolve) => setImmediate(resolve));
  assert.equal(settled, false);
  mock.grantedPermissions.delete("*://*.bank.com/*");
  newerRead.release();
  assert.equal((await hello).error, "origin_not_granted");
  await newer;
});

const SAFARI_PAGE = "https://example.com";
const SAFARI_DOC = "0123456789abcdef0123456789abcdef";

function safariClock() {
  return { wall: 5_000_000, monotonic: 1_000 };
}

function prepareSafari(mock) {
  setGrants(mock, ["*://*.example.com/*"]);
  mock.storageData.cfg = { siteGrant: "live", fence: null, paused: false };
}

function safariSender(mock) {
  return {
    id: mock.chrome.runtime.id,
    tab: { id: 7 },
    frameId: 0,
    url: SAFARI_PAGE + "/page",
    origin: SAFARI_PAGE,
  };
}

function sendSafari(mock, msg) {
  return new Promise((resolve) => mock.listeners.onMessage[0](msg, safariSender(mock), resolve));
}

function sendSafariExt(mock, msg) {
  return new Promise((resolve) => mock.listeners.onMessage[0](
    msg,
    { id: mock.chrome.runtime.id, url: mock.chrome.runtime.getURL("options.html") },
    resolve,
  ));
}

function answerAndCount(mock) {
  const leaseUpdates = [];
  mock.chrome.tabs.sendMessage = (tabId, msg, opts, cb) => {
    const callback = typeof opts === "function" ? opts : cb;
    mock.sentTabMessages.push({ tabId, msg });
    if (msg?.kind === "leaseUpdate") leaseUpdates.push(msg);
    if (msg?.kind === "confirmRealm") {
      callback?.({ realmToken: "r" });
      return Promise.resolve({ realmToken: "r" });
    }
    callback?.();
    return Promise.resolve();
  };
  return leaseUpdates;
}

function armLease(port) {
  port.consentVersion = 1;
  port.hostCapture = "permitted";
  port.capturePermitted = true;
  port.paused = false;
  port.lease = { token: "t", generation: "g", receivedAt: port.now(), freshnessMs: 10000 };
}

function safariSkim(port, epoch, leaseToken) {
  return {
    kind: "skim",
    realmToken: "r",
    documentKey: SAFARI_DOC,
    captureEpoch: epoch,
    connectionGeneration: port.connectionGeneration,
    destinationGeneration: port.destinationGeneration,
    leaseToken,
    blocks: [{ id: "1", type: "text", depth: 0, text: "Synthetic tab 7" }],
  };
}

function safariHello() {
  return { kind: "hello", realmToken: "r", documentKey: SAFARI_DOC };
}

function flushTick() {
  return new Promise((resolve) => setImmediate(resolve));
}

async function bootSafariLease(clock = safariClock()) {
  const mock = createMockChrome();
  prepareSafari(mock);
  mock.chrome.runtime.reload = () => {};
  const sandbox = await startSafari(mock, new IDBFactory(), clock);
  const port = sandbox.SolstoneBackground.port;
  armLease(port);
  // Tabs hear the armed grant before counting starts.
  port.notify();
  await flushTick();
  const leaseUpdates = answerAndCount(mock);
  const hello = await sendSafari(mock, safariHello());
  assert.equal(hello.ok, true, JSON.stringify(hello));
  return { mock, sandbox, port, clock, leaseUpdates };
}

test("pin: a clean Safari check leaves an open lease able to skim", async () => {
  const { mock, sandbox, port, leaseUpdates } = await bootSafariLease();
  const epoch = port.captureEpoch;
  const leaseToken = port.lease.token;
  const inst = holdMetaInst(sandbox.SolstoneDB);
  inst.hold();
  const beforeUpdates = leaseUpdates.length;
  const pending = mock.listeners.onAlarm[0]({ name: "native-port" });
  const handle = await inst.held();
  const during = sendSafari(mock, safariHello());
  await flushTick();
  assert.equal(leaseUpdates.length, beforeUpdates);
  assert.equal(port.captureEpoch, epoch);
  handle.release();
  assert.equal((await during).ok, true);
  await pending;
  const beforeRows = (await sandbox.SolstoneNativeOutbox.getAll()).length;
  const skim = await sendSafari(mock, safariSkim(port, epoch, leaseToken));
  assert.equal(skim.ok, true, JSON.stringify(skim));
  assert.equal((await sandbox.SolstoneNativeOutbox.getAll()).length, beforeRows + 1);
});

test("pin: pausing during a Safari check stays paused", async () => {
  const { mock, sandbox, port } = await bootSafariLease();
  const inst = holdMetaInst(sandbox.SolstoneDB);
  inst.hold();
  const pending = mock.listeners.onAlarm[0]({ name: "native-port" });
  const handle = await inst.held();
  const paused = await sendSafariExt(mock, { cmd: "setPaused", paused: true });
  assert.equal(paused.ok, true, JSON.stringify(paused));
  handle.release();
  await pending;
  assert.equal(port.paused, true);
  assert.equal(mock.storageData.cfg.paused, true);
  const hello = await sendSafari(mock, safariHello());
  assert.equal(hello.paused, true);
  const beforeRows = (await sandbox.SolstoneNativeOutbox.getAll()).length;
  const skim = await sendSafari(mock, safariSkim(port, port.captureEpoch, port.lease.token));
  assert.equal(skim.ok, false);
  assert.equal((await sandbox.SolstoneNativeOutbox.getAll()).length, beforeRows);
});

test("pin: resuming during a Safari check stays resumed", async () => {
  const { mock, sandbox, port } = await bootSafariLease();
  const paused = await sendSafariExt(mock, { cmd: "setPaused", paused: true });
  assert.equal(paused.ok, true, JSON.stringify(paused));
  assert.equal(port.paused, true);
  const inst = holdMetaInst(sandbox.SolstoneDB);
  inst.hold();
  const pending = mock.listeners.onAlarm[0]({ name: "native-port" });
  const handle = await inst.held();
  const resumed = await sendSafariExt(mock, { cmd: "setPaused", paused: false });
  assert.equal(resumed.ok, true, JSON.stringify(resumed));
  handle.release();
  await pending;
  assert.equal(port.paused, false);
  assert.equal(mock.storageData.cfg.paused, false);
  const beforeRows = (await sandbox.SolstoneNativeOutbox.getAll()).length;
  const skim = await sendSafari(mock, safariSkim(port, port.captureEpoch, port.lease.token));
  assert.equal(skim.ok, true, JSON.stringify(skim));
  assert.equal((await sandbox.SolstoneNativeOutbox.getAll()).length, beforeRows + 1);
});

test("pin: a Safari mismatch pauses before it saves the cleared config", async () => {
  const { mock, sandbox, port, leaseUpdates } = await bootSafariLease();
  delete mock.storageData.inst;
  const gate = deferred();
  let seen = null;
  const origSet = mock.chrome.storage.local.set.bind(mock.chrome.storage.local);
  mock.chrome.storage.local.set = async (obj) => {
    if (obj.cfg && obj.cfg.startup === "cleared") {
      seen = {
        paused: port.paused,
        notice: port.clearedNotice,
        leasePaused: leaseUpdates.some((msg) => msg.paused === true),
      };
      await gate.promise;
    }
    return origSet(obj);
  };
  const pending = mock.listeners.onAlarm[0]({ name: "native-port" });
  for (let i = 0; i < 20 && !seen; i += 1) await flushTick();
  assert.equal(seen && seen.paused, true);
  assert.equal(seen && seen.notice, true);
  assert.equal(seen && seen.leasePaused, true);
  gate.resolve();
  await pending;
  const hello = await sendSafari(mock, safariHello());
  assert.equal(hello.paused, true);
});

test("pin: a thrown Safari detection changes nothing", async () => {
  const { mock, sandbox, port } = await bootSafariLease();
  const paused = port.paused;
  const notice = port.clearedNotice;
  const epoch = port.captureEpoch;
  const original = sandbox.SolstoneDB.get.bind(sandbox.SolstoneDB);
  sandbox.SolstoneDB.get = async (store, key) => {
    if (store === "meta" && key === "inst") throw new Error("inst read failed");
    return original(store, key);
  };
  await mock.listeners.onAlarm[0]({ name: "native-port" });
  assert.equal(port.paused, paused);
  assert.equal(port.clearedNotice, notice);
  assert.equal(port.captureEpoch, epoch);
});

test("pin: a hung Safari detection is abandoned at ten seconds", async () => {
  const clock = safariClock();
  const { mock, sandbox, port } = await bootSafariLease(clock);
  const paused = port.paused;
  const notice = port.clearedNotice;
  const epoch = port.captureEpoch;
  const inst = holdMetaInst(sandbox.SolstoneDB);
  inst.hold();
  mock.listeners.onAlarm[0]({ name: "native-port" });
  await inst.held();
  await flushTick();
  assert.equal(port.paused, paused);
  assert.equal(port.clearedNotice, notice);
  assert.equal(port.captureEpoch, epoch);
  assert.equal(inst.reads, 1);
  clock.wall += 10000;
  const next = mock.listeners.onAlarm[0]({ name: "native-port" });
  await flushTick();
  assert.equal(inst.reads, 2);
  const fresh = await inst.held();
  fresh.release();
  await next;
  const beforeRows = (await sandbox.SolstoneNativeOutbox.getAll()).length;
  const skim = await sendSafari(mock, safariSkim(port, port.captureEpoch, port.lease.token));
  assert.equal(skim.ok, true, JSON.stringify(skim));
  assert.equal((await sandbox.SolstoneNativeOutbox.getAll()).length, beforeRows + 1);
});

test("pin: a Safari alarm before the port exists does not look for cleared storage", async () => {
  const mock = createMockChrome();
  prepareSafari(mock);
  mock.chrome.runtime.getURL = (path) => `safari-web-extension://6f4d5042-ab48-42e5-a191-38327b4ea30b/${path}`;
  const gate = deferred();
  mock.chrome.alarms.create = () => gate.promise;
  const sandbox = createSandbox(mock, true, safariClock());
  sandbox.indexedDB = new IDBFactory();
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const inst = holdMetaInst(sandbox.SolstoneDB);
  const before = inst.reads;
  mock.listeners.onAlarm[0]({ name: "native-port" });
  await flushTick();
  await flushTick();
  assert.equal(inst.reads, before);
  await sandbox.SolstoneDB.put("meta", "kept-inst", "inst");
  mock.storageData.inst = "other-inst";
  gate.resolve();
  const port = await sandbox.SolstoneBackground.ensureInit();
  assert.equal(port.paused, true);
  assert.equal(mock.storageData.cfg.clearedNotice, true);
});

test("pin: two Safari alarms share one check", async () => {
  const { mock, sandbox } = await bootSafariLease();
  const inst = holdMetaInst(sandbox.SolstoneDB);
  inst.hold();
  mock.listeners.onAlarm[0]({ name: "native-port" });
  await inst.held();
  mock.listeners.onAlarm[0]({ name: "native-port" });
  await flushTick();
  assert.equal(inst.reads, 1);
});

test("pin: a Safari clear in progress is not abandoned after ten seconds", async () => {
  const clock = safariClock();
  const { mock, sandbox, port } = await bootSafariLease(clock);
  delete mock.storageData.inst;
  const inst = holdMetaInst(sandbox.SolstoneDB);
  inst.hold();
  const gate = deferred();
  let entered = false;
  const origSet = mock.chrome.storage.local.set.bind(mock.chrome.storage.local);
  mock.chrome.storage.local.set = async (obj) => {
    if (obj.cfg && obj.cfg.startup === "cleared") {
      entered = true;
      await gate.promise;
    }
    return origSet(obj);
  };
  const pending = mock.listeners.onAlarm[0]({ name: "native-port" });
  const handle = await inst.held();
  handle.release();
  for (let i = 0; i < 20 && !entered; i += 1) await flushTick();
  assert.equal(entered, true);
  assert.equal(port.paused, true);
  const reads = inst.reads;
  clock.wall += 10001;
  mock.listeners.onAlarm[0]({ name: "native-port" });
  await flushTick();
  assert.equal(inst.reads, reads);
  assert.equal(port.paused, true);
  gate.resolve();
  await pending;
});

test("pin: a Safari mismatch at 9.9 seconds still clears", async () => {
  const clock = safariClock();
  const { mock, sandbox, port } = await bootSafariLease(clock);
  delete mock.storageData.inst;
  const inst = holdMetaInst(sandbox.SolstoneDB);
  inst.hold();
  let seen = null;
  const origSet = mock.chrome.storage.local.set.bind(mock.chrome.storage.local);
  mock.chrome.storage.local.set = async (obj) => {
    if (obj.cfg && obj.cfg.startup === "cleared") {
      seen = { paused: port.paused, notice: port.clearedNotice };
    }
    return origSet(obj);
  };
  const started = clock.wall;
  const pending = mock.listeners.onAlarm[0]({ name: "native-port" });
  const handle = await inst.held();
  clock.wall = started + 9900;
  handle.release();
  await pending;
  assert.equal(seen && seen.paused, true);
  assert.equal(seen && seen.notice, true);
});

test("pin: a Safari clear that resolves after the bound leaves the mismatch for the next alarm", async () => {
  const clock = safariClock();
  const { mock, sandbox, port } = await bootSafariLease(clock);
  await sandbox.SolstoneDB.put("outbox", { batchId: "late", origin: SAFARI_PAGE });
  const cfgBefore = JSON.stringify(mock.storageData.cfg);
  const instBefore = await sandbox.SolstoneDB.get("meta", "inst");
  const inst = holdMetaInst(sandbox.SolstoneDB);
  inst.hold();
  const pending = mock.listeners.onAlarm[0]({ name: "native-port" });
  const handle = await inst.held();
  delete mock.storageData.inst;
  clock.wall += 10000;
  handle.release();
  await pending;
  await flushTick();
  assert.equal(port.paused, false);
  assert.equal(port.clearedNotice, false);
  assert.equal(JSON.stringify(mock.storageData.cfg), cfgBefore);
  inst.unhold();
  assert.equal(await sandbox.SolstoneDB.get("meta", "inst"), instBefore);
  assert.equal((await sandbox.SolstoneDB.getAll("outbox")).length, 1);
  await mock.listeners.onAlarm[0]({ name: "native-port" });
  assert.equal(port.paused, true);
  assert.equal(port.clearedNotice, true);
  assert.equal(mock.storageData.cfg.startup, "cleared");
  assert.equal((await sandbox.SolstoneDB.getAll("outbox")).length, 0);
});

function fenceCfg(entries, fencePatch = {}, cfgPatch = {}) {
  return {
    siteGrant: "live",
    excludedHosts: [],
    appLeftOut: [],
    ...cfgPatch,
    fence: {
      entries,
      exact: [],
      exactKnown: true,
      siteWide: [],
      declined: [],
      answered: false,
      sawMore: false,
      cleanAt: null,
      ...fencePatch,
    },
  };
}

async function bootFence(entries, grants, fencePatch, cfgPatch) {
  const mock = createMockChrome();
  setGrants(mock, grants);
  mock.storageData.cfg = fenceCfg(entries, fencePatch, cfgPatch);
  return bootPin(mock);
}

function uiDocument() {
  const cache = new Map();
  function node(id = "") {
    const el = {
      id,
      children: [],
      className: "",
      hidden: false,
      textContent: "",
      dataset: {},
      listeners: {},
      parentNode: null,
      classList: { add() {}, remove() {} },
      set onclick(fn) {
        el._onclick = typeof fn === "function" ? armClick(fn) : fn;
      },
      get onclick() {
        return el._onclick;
      },
      append(...kids) {
        for (const kid of kids) {
          el.children.push(kid);
          if (kid) kid.parentNode = el;
        }
      },
      appendChild(child) { el.append(child); return child; },
      replaceChildren(...kids) { el.children = []; el.append(...kids); },
      addEventListener(type, fn) { el.listeners[type] = fn; },
      removeEventListener() {},
      setAttribute() {},
      removeAttribute() {},
      focus() {},
      scrollIntoView() {},
      remove() {},
      insertBefore(child, before) {
        const at = before ? el.children.indexOf(before) : -1;
        if (at >= 0) el.children.splice(at, 0, child);
        else el.children.unshift(child);
        if (child) child.parentNode = el;
      },
    };
    return el;
  }
  const document = {
    documentElement: node("html"),
    getElementById(id) {
      if (!cache.has(id)) cache.set(id, node(id));
      return cache.get(id);
    },
    createElement() { return node(); },
    addEventListener() {},
    querySelector() {
      const found = node("queried");
      found.lastChild = node("last");
      return found;
    },
  };
  return { document, cache };
}

function findShare(cache, shareId) {
  const walk = (el) => {
    if (!el) return null;
    if (el.listeners?.click && el.dataset?.shareId === shareId) return el;
    for (const child of el.children || []) {
      const found = walk(child);
      if (found) return found;
    }
    return null;
  };
  for (const root of cache.values()) {
    const found = walk(root);
    if (found) return found;
  }
  return null;
}

function findClick(cache, label) {
  const walk = (el) => {
    if (!el) return null;
    if (el.listeners?.click && el.textContent === label) return el;
    for (const child of el.children || []) {
      const found = walk(child);
      if (found) return found;
    }
    return null;
  };
  for (const root of cache.values()) {
    const found = walk(root);
    if (found) return found;
  }
  return null;
}

async function drainUi() {
  for (let i = 0; i < 8; i += 1) await new Promise((resolve) => setImmediate(resolve));
}

function findIds(cache, id) {
  const hits = [];
  const walk = (el) => {
    if (!el) return;
    if (el.id === id) hits.push(el);
    for (const child of el.children || []) walk(child);
  };
  for (const root of cache.values()) walk(root);
  return hits;
}

function armElement(el) {
  if (!el || el._gestureArmed) return el;
  el._gestureArmed = true;
  const raw = el.addEventListener.bind(el);
  el.addEventListener = (type, fn) => raw(type, type === "click" || type === "submit" ? armClick(fn) : fn);
  return el;
}

function openShareUi(booted, files, forward, pageUrl = "https://example.com/", nav = {}, gesture = null, reply = null) {
  const sent = [];
  const replies = [];
  const requests = [];
  const { document, cache } = uiDocument();
  document.querySelectorAll = () => [];
  const accessPanel = document.getElementById("accessPanel");
  const accessAllow = document.getElementById("accessAllow");
  accessPanel.append(accessAllow);
  if (gesture) {
    const origCreate = document.createElement.bind(document);
    const origGet = document.getElementById.bind(document);
    document.createElement = (...args) => armElement(origCreate(...args));
    document.getElementById = (id) => armElement(origGet(id));
    armElement(accessAllow);
    armElement(accessPanel);
  }
  const sandbox = {
    console,
    document,
    window: { addEventListener() {} },
    navigator: nav,
    setTimeout() { return 0; },
    clearTimeout() {},
    Date,
    URL,
  };
  sandbox.globalThis = sandbox;
  vm.runInNewContext("globalThis.ArrayCtor = Array;", sandbox);
  // Status crosses from the background realm. Array.isArray there is false
  // for those arrays, so copy them with this page's Array before the callback.
  function revive(value) {
    if (value == null || typeof value !== "object") return value;
    if (typeof value.length === "number" && typeof value.slice === "function") {
      const copy = new sandbox.ArrayCtor();
      for (let i = 0; i < value.length; i += 1) copy.push(revive(value[i]));
      return copy;
    }
    const copy = {};
    for (const key of Object.keys(value)) copy[key] = revive(value[key]);
    return copy;
  }
  sandbox.chrome = {
    runtime: {
      id: booted.mock.chrome.runtime.id,
      getManifest: () => ({ version: "0.5.9" }),
      sendMessage(message, callback) {
        const copy = JSON.parse(JSON.stringify(message));
        sent.push(copy);
        if (typeof reply === "function") {
          const answered = reply(message);
          if (answered !== undefined) {
            const revived = revive(answered);
            replies.push({ cmd: copy.cmd, response: revived });
            callback?.(revived);
            return;
          }
        }
        if (!forward(message)) {
          callback?.({ ok: true });
          return;
        }
        booted.mock.listeners.onMessage[0](message, extensionSender(booted.mock), (response) => {
          const revived = revive(response);
          replies.push({ cmd: copy.cmd, response: revived });
          callback?.(revived);
        });
      },
      connect() {
        return { onMessage: { addListener() {} }, onDisconnect: { addListener() {} }, disconnect() {} };
      },
      openOptionsPage() {},
      reload() {},
      lastError: null,
    },
    tabs: { create() {} },
    permissions: {
      request: gesture
        ? pageGestureRequest((details) => {
          requests.push(details);
          if (gesture.onRequest) return gesture.onRequest(details);
          return true;
        })
        : async () => true,
      getAll: () => booted.mock.chrome.permissions.getAll(),
    },
  };
  // The array has to be born in this page's realm. Destructuring a list from
  // the test realm yields nothing, so the popup would keep an unknown page.
  vm.runInNewContext(
    `(pageUrl) => { chrome.tabs.query = async () => [{ id: 7, url: pageUrl, active: true }]; }`,
    sandbox,
  )(pageUrl);
  for (const file of files) vm.runInNewContext(readExtFile(file), sandbox, { filename: file });
  return { sandbox, sent, replies, requests, document, cache };
}

const POPUP_UI = [
  "i18n/catalog.js", "i18n/contracts.js", "i18n/index.js", "lib/env.js", "lib/copy.js", "lib/about.js", "lib/hosts.js", "lib/status.js", "lib/failures.js",
  "lib/disclosure.js", "lib/popup_view.js", "lib/actions.js", "popup.js",
];
const OPTIONS_UI = [
  "i18n/catalog.js", "i18n/contracts.js", "i18n/index.js", "lib/env.js", "lib/copy.js", "lib/hosts.js", "lib/status.js", "lib/failures.js",
  "lib/disclosure.js", "lib/popup_view.js", "lib/actions.js", "options.js",
];

async function bootWidenedBank() {
  const booted = await bootFence(
    ["http://bank.com"],
    ["*://*.bank.com/*", "*://*.left.example/*", "*://*.gone.example/*"],
    {},
    { appLeftOut: ["left.example"] },
  );
  booted.bg.port.tombstones.add("*://*.gone.example/*");
  await booted.bg.beginRead();
  return booted;
}

test("upgrade: popup and settings share the sites the question showed", async () => {
  const expected = ["*://*.bank.com/*"];
  for (const files of [POPUP_UI, OPTIONS_UI]) {
    const booted = await bootWidenedBank();
    const { bg, mock } = booted;
    assert.equal(mock.grantedPermissions.has("*://*.gone.example/*"), true);
    assert.equal(Array.from(bg.port.livePatterns).includes("*://*.gone.example/*"), false);
    assert.equal(Array.from(bg.port.livePatterns).includes("*://*.left.example/*"), true);
    bg.port.connectionGeneration = 1;
    bg.port.handshake = "closed";
    bg.port.consentVersion = 1;
    const ui = openShareUi(booted, files, (message) => message.cmd === "getState");
    await drainUi();
    const button = findShare(ui.cache, "share-them-too");
    assert.ok(button);
    button.listeners.click();
    await drainUi();
    const captured = ui.sent.find((message) => message.cmd === "shareThemToo");
    assert.deepEqual(captured.shown, expected);
    const shared = await pinSend(mock, captured);
    assert.equal(shared.result, "shared");
    assert.equal(shared.ok, true);
    assert.equal(bg.port.fence, null);
    confirmRealm(mock);
    const hello = await pinHello(mock, "https://mail.bank.com");
    assert.equal(hello.ok, true);
  }
});

test("upgrade: neither answer is preselected, and a held owner is never told every site is on", async () => {
  const texts = (cache) => {
    const out = [];
    const walk = (el) => {
      if (!el) return;
      if (typeof el.textContent === "string" && el.textContent) out.push(el.textContent);
      for (const child of el.children || []) walk(child);
    };
    for (const root of cache.values()) walk(root);
    return out.join("\n");
  };
  for (const files of [POPUP_UI, OPTIONS_UI]) {
    const booted = await bootFence(["https://bank.com"], ["*://*.bank.com/*", "*://*/*"]);
    const { bg } = booted;
    assert.ok(bg.port.fence);
    bg.port.connectionGeneration = 1;
    bg.port.handshake = "closed";
    bg.port.consentVersion = 1;
    const ui = openShareUi(booted, files, (message) => message.cmd === "getState");
    await drainUi();
    const share = findShare(ui.cache, "share-every-site");
    const keep = findShare(ui.cache, "keep-my-sites");
    assert.ok(share && keep);
    assert.equal(String(share.className || "").includes("primary"), false);
    assert.equal(share.className || "", keep.className || "");
    const everyOn = ui.sandbox.SolstoneCopy.everySiteOnLine(bg.port.brand);
    assert.equal(texts(ui.cache).includes(everyOn), false);
  }
});

test("upgrade: a broad grant at the click is question_every_site", async () => {
  const booted = await bootFence(["http://bank.com"], ["*://*.bank.com/*"]);
  const shown = ["*://*.bank.com/*"];
  setGrants(booted.mock, ["https://*/*"]);
  const result = await pinSend(booted.mock, { cmd: "shareThemToo", shown });
  assert.equal(result.ok, false);
  assert.equal(result.result, "question_every_site");
  assert.notEqual(booted.bg.port.fence, null);
  assert.deepEqual(Array.from(booted.bg.port.fence.entries), ["http://bank.com"]);
});

test("upgrade: a grown set is question_changed", async () => {
  const booted = await bootFence(["http://bank.com"], ["*://*.bank.com/*"]);
  const shown = ["*://*.bank.com/*"];
  setGrants(booted.mock, ["*://*.bank.com/*", "*://*.other.com/*"]);
  const result = await pinSend(booted.mock, { cmd: "shareThemToo", shown });
  assert.equal(result.result, "question_changed");
  assert.equal(result.ok, false);
  assert.notEqual(booted.bg.port.fence, null);
  const hello = await pinHello(booted.mock, "https://other.com");
  assert.equal(hello.error, "origin_not_granted");
});

test("upgrade: the question kind follows every unaccounted host", async () => {
  const portEntries = ["http://bank.com:18431", "http://shop.com:8080"];
  const bothPorts = await bootFence(portEntries, ["*://*.bank.com/*", "*://*.shop.com/*"]);
  const portQuestion = bothPorts.sandbox.SolstoneHosts.beyondExample(
    bothPorts.bg.port.fence,
    Array.from(bothPorts.bg.port.livePatterns),
    [],
  );
  assert.equal(portQuestion.kind, "more");
  assert.equal(portQuestion.host, "bank.com");

  const exactEntries = ["https://bank.com", "https://shop.com"];
  const exactOwn = await bootFence(
    exactEntries,
    ["*://bank.com/*", "*://shop.com/*"],
    { exact: exactEntries },
  );
  const exactQuestion = exactOwn.sandbox.SolstoneHosts.beyondExample(
    exactOwn.bg.port.fence,
    Array.from(exactOwn.bg.port.livePatterns),
    [],
  );
  assert.equal(exactQuestion.kind, "more");
  const exactShared = await pinSend(exactOwn.mock, { cmd: "shareThemToo", shown: Array.from(exactQuestion.shown) });
  assert.equal(exactShared.result, "shared");
  assert.equal(exactOwn.bg.port.fence, null);

  const widenedPort = "http://bank.com:18431";
  const siteWideEntry = "https://shop.com";
  const accounted = await bootFence(
    [widenedPort, siteWideEntry],
    ["*://*.bank.com/*", "*://*.shop.com/*"],
  );
  const widerQuestion = accounted.sandbox.SolstoneHosts.beyondExample(
    accounted.bg.port.fence,
    Array.from(accounted.bg.port.livePatterns),
    [],
  );
  assert.equal(widerQuestion.kind, "wider");
  assert.equal(widerQuestion.host, "bank.com");

  const widenedHost = "https://bank.com";
  const outside = await bootFence(
    [widenedHost],
    ["*://*.bank.com/*", "*://*.other.com/*"],
    { exact: [widenedHost] },
  );
  const otherQuestion = outside.sandbox.SolstoneHosts.beyondExample(
    outside.bg.port.fence,
    Array.from(outside.bg.port.livePatterns),
    [],
  );
  assert.equal(otherQuestion.kind, "other");
  assert.equal(otherQuestion.host, "other.com");
});

test("upgrade: question_changed repaints the popup without a failure sentence", async () => {
  const booted = await bootFence(["http://bank.com"], ["*://*.bank.com/*"]);
  booted.bg.port.connectionGeneration = 1;
  booted.bg.port.handshake = "closed";
  booted.bg.port.consentVersion = 1;
  const ui = openShareUi(booted, POPUP_UI, () => true);
  await drainUi();
  setGrants(booted.mock, ["*://*.bank.com/*", "*://*.other.com/*"]);
  findShare(ui.cache, "share-them-too").listeners.click();
  await drainUi();
  const first = ui.replies.find((entry) => entry.cmd === "shareThemToo");
  assert.equal(first.response.result, "question_changed");
  assert.equal(ui.document.getElementById("actionMessage").textContent, "");
  const before = ui.sent.length;
  findShare(ui.cache, "share-them-too").listeners.click();
  await drainUi();
  const resent = ui.sent.slice(before).find((message) => message.cmd === "shareThemToo");
  assert.deepEqual(resent.shown, ["*://*.bank.com/*", "*://*.other.com/*"]);
});

test("upgrade: settings shows permissions_unavailable from the copy", async () => {
  const booted = await bootFence(["http://bank.com"], ["*://*.bank.com/*"]);
  booted.bg.port.connectionGeneration = 1;
  booted.bg.port.handshake = "closed";
  booted.bg.port.consentVersion = 1;
  const ui = openShareUi(booted, OPTIONS_UI, () => true);
  await drainUi();
  booted.mock.options.getAllThrows = true;
  const button = findShare(ui.cache, "share-them-too");
  assert.ok(button);
  await button.listeners.click();
  await drainUi();
  const sentence = ui.document.getElementById("actionMessage").textContent;
  assert.equal(sentence, ui.sandbox.SolstoneCopy.actionFailure("permissions_unavailable", booted.bg.port.brand));
  assert.equal(sentence.includes("removed"), false);
});

test("upgrade: shareThemToo without shown is question_changed", async () => {
  const booted = await bootFence(["http://bank.com"], ["*://*.bank.com/*"]);
  const result = await pinSend(booted.mock, { cmd: "shareThemToo" });
  assert.equal(result.ok, false);
  assert.equal(result.result, "question_changed");
  assert.notEqual(booted.bg.port.fence, null);
});

test("upgrade: a thrown grant read does not end the fence", async () => {
  const booted = await bootFence(
    ["https://bank.com"],
    ["*://*/*"],
    { sawMore: true },
  );
  assert.equal(Array.from(booted.bg.port.livePatterns).includes("*://*/*"), true);
  booted.mock.grantedPermissions.delete("*://*/*");
  booted.mock.options.getAllThrows = true;
  const every = await pinSend(booted.mock, { cmd: "shareEverySite" });
  assert.equal(booted.bg.port.fence === null, false);
  assert.equal(every.error, "permissions_unavailable");
  const them = await pinSend(booted.mock, { cmd: "shareThemToo", shown: ["*://*/*"] });
  assert.equal(booted.bg.port.fence === null, false);
  assert.equal(them.error, "permissions_unavailable");
});

async function bootPlainBank() {
  const mock = createMockChrome();
  setGrants(mock, ["https://bank.com/*"]);
  mock.storageData.cfg = { siteGrant: "live", fence: null, excludedHosts: [] };
  const booted = await bootPin(mock);
  booted.bg.port.connectionGeneration = 1;
  booted.bg.port.handshake = "closed";
  booted.bg.port.consentVersion = 1;
  return booted;
}

function countRemoves(mock) {
  let removes = 0;
  const orig = mock.chrome.permissions.remove.bind(mock.chrome.permissions);
  mock.chrome.permissions.remove = async (request) => {
    removes += 1;
    return orig(request);
  };
  return () => removes;
}

test("resume: a failed settings resume keeps the cleared notice", async () => {
  const booted = await bootPlainBank();
  booted.bg.port.paused = true;
  booted.bg.port.clearedNotice = true;
  booted.mock.chrome.storage.local.set = async () => { throw new Error("storage set error"); };
  const ui = openShareUi(booted, OPTIONS_UI, () => true);
  await drainUi();
  const button = findClick(ui.cache, "resume");
  assert.ok(button);
  await button.listeners.click();
  await drainUi();
  const sentence = ui.document.getElementById("actionMessage").textContent;
  assert.equal(sentence, ui.sandbox.SolstoneCopy.actionFailure("storage_error"));
  assert.equal(booted.bg.port.clearedNotice, true);
  assert.equal(booted.bg.port.paused, true);
});

test("removal: a thrown grant list does not remove, and the pages say they could not check", async () => {
  const booted = await bootPlainBank();
  const removes = countRemoves(booted.mock);
  booted.mock.options.getAllThrows = true;
  const result = await pinSend(booted.mock, { cmd: "removeGrantedOrigin", origin: "https://bank.com" });
  assert.equal(result.error, "permissions_unavailable");
  assert.equal(result.ok, false);
  assert.equal(removes(), 0);
  assert.equal(booted.bg.port.fence, null);
  assert.equal(booted.mock.grantedPermissions.has("https://bank.com/*"), true);

  for (const surface of [
    { files: POPUP_UI, pageUrl: "https://bank.com/account", click: (ui) => ui.document.getElementById("pageSiteAction") },
    { files: OPTIONS_UI, pageUrl: "https://example.com/", click: (ui) => findClick(ui.cache, "remove") },
  ]) {
    const page = await bootPlainBank();
    page.mock.options.getAllThrows = true;
    const ui = openShareUi(page, surface.files, () => true, surface.pageUrl);
    await drainUi();
    const button = surface.click(ui);
    assert.ok(button);
    assert.equal(button.textContent, surface.files === POPUP_UI ? "remove this site" : "remove");
    await (button.onclick ? button.onclick() : button.listeners.click());
    await drainUi();
    const sentence = ui.document.getElementById("actionMessage").textContent;
    assert.equal(sentence, ui.sandbox.SolstoneCopy.actionFailure("permissions_unavailable", page.bg.port.brand));
    assert.equal(sentence.includes("removed"), false);
  }
});

test("removal: a thrown reread drops this removal's tombstones and keeps an earlier one", async () => {
  const booted = await bootPlainBank();
  booted.bg.port.tombstones.add("https://kept.example/*");
  const listener = booted.mock.listeners.onRemovedPerm[0];
  booted.mock.listeners.onRemovedPerm[0] = (details) => {
    const pending = listener(details);
    booted.mock.options.getAllThrows = true;
    return pending;
  };
  let seenDuring = false;
  const orig = booted.mock.chrome.permissions.remove.bind(booted.mock.chrome.permissions);
  booted.mock.chrome.permissions.remove = async (request) => {
    const result = await orig(request);
    seenDuring = booted.bg.port.tombstones.has("https://bank.com/*");
    return result;
  };
  const result = await pinSend(booted.mock, { cmd: "removeGrantedOrigin", origin: "https://bank.com" });
  assert.equal(result.error, "permissions_unavailable");
  assert.equal(result.ok, false);
  assert.equal(seenDuring, true);
  assert.equal(booted.bg.port.tombstones.has("https://bank.com/*"), false);
  assert.equal(booted.bg.port.tombstones.has("https://kept.example/*"), true);
  assert.equal(booted.bg.port.excludedHosts.includes("bank.com"), false);
});

test("removal: a fenced remove whose grant list throws declines the host and does not remove", async () => {
  const booted = await bootFence(
    ["https://bank.com", "https://shop.com"],
    ["*://*.bank.com/*", "*://*.shop.com/*"],
  );
  const removes = countRemoves(booted.mock);
  booted.mock.options.getAllThrows = true;
  const removed = await pinSend(booted.mock, { cmd: "removeGrantedOrigin", origin: "https://bank.com" });
  assert.equal(removed.ok, true);
  assert.equal(removed.origin, "https://bank.com");
  assert.equal(removes(), 0);
  assert.equal(booted.bg.port.fence.entries.includes("https://bank.com"), false);
  assert.equal(booted.bg.port.fence.entries.includes("https://shop.com"), true);
  assert.equal(booted.bg.port.fence.declined.includes("bank.com"), true);
  assert.equal(booted.mock.storageData.cfg.fence.declined.includes("bank.com"), true);
  assert.equal(booted.bg.port.excludedHosts.includes("bank.com"), false);

  booted.mock.options.getAllThrows = false;
  const beyond = booted.sandbox.SolstoneHosts.beyondExample(
    booted.bg.port.fence,
    Array.from(booted.bg.port.livePatterns),
    [...(booted.bg.port.excludedHosts || []), ...(booted.bg.port.appLeftOut || [])],
  );
  const shared = await pinSend(booted.mock, { cmd: "shareThemToo", shown: Array.from(beyond.shown) });
  assert.equal(shared.result, "shared");
  assert.equal(booted.bg.port.fence, null);
  assert.equal(booted.bg.port.excludedHosts.includes("bank.com"), true);
  assert.equal(booted.bg.port.excludedHosts.includes("shop.com"), false);

  const every = await bootFence(["https://bank.com"], ["*://*/*"], { sawMore: true });
  const everyRemoves = countRemoves(every.mock);
  every.mock.options.getAllThrows = true;
  const dropped = await pinSend(every.mock, { cmd: "removeGrantedOrigin", origin: "https://bank.com" });
  assert.equal(dropped.ok, true);
  assert.equal(everyRemoves(), 0);
  assert.equal(every.bg.port.fence.declined.includes("bank.com"), true);
  every.mock.options.getAllThrows = false;
  const sharedEvery = await pinSend(every.mock, { cmd: "shareEverySite" });
  assert.equal(sharedEvery.result, "shared");
  assert.equal(every.bg.port.fence, null);
  assert.equal(every.bg.port.excludedHosts.includes("bank.com"), true);
});

test("a popup status connection and the alarm each read a revocation", async () => {
  async function revokeWhileHeld(startRead) {
    const booted = await bootPlainBank();
    const granted = booted.sandbox.SolstoneHosts.originGranted(booted.bg.port, "https://bank.com");
    assert.equal(granted, true);
    booted.mock.hold("permissions.getAll");
    startRead(booted);
    const held = await Promise.race([
      booted.mock.held("permissions.getAll"),
      new Promise((_, reject) => setTimeout(() => reject(new Error("read did not start")), 500)),
    ]);
    booted.mock.grantedPermissions.delete("https://bank.com/*");
    held.release();
    booted.mock.unhold("permissions.getAll");
    await drainUi();
    assert.equal((await pinHello(booted.mock, "https://bank.com")).error, "origin_not_granted");
  }

  await revokeWhileHeld((booted) => {
    const id = booted.mock.chrome.runtime.id;
    booted.mock.listeners.onConnect[0]({
      name: "status",
      sender: { id, url: `chrome-extension://${id}/popup.html` },
      disconnect() {},
      postMessage() {},
      onDisconnect: { addListener() {} },
    });
  });

  await revokeWhileHeld((booted) => {
    booted.mock.listeners.onAlarm[0]({ name: "native-port" });
  });
});

test("content-script matches compare as a set", async () => {
  const { mock, bg } = await startWorker({ siteGrant: "live", fence: null }, { noGrants: true });
  mock.grantedPermissions.add("https://bank.com/*");
  await bg.beginRead();
  mock.grantedPermissions.add("*://bank.com/*");
  await bg.beginRead();
  const scripts = await mock.chrome.scripting.getRegisteredContentScripts();
  assert.equal(scripts.length, 1);
  assert.deepEqual(scripts[0].matches, ["*://bank.com/*", "https://bank.com/*"]);
  let registers = 0;
  const orig = mock.chrome.scripting.registerContentScripts;
  mock.chrome.scripting.registerContentScripts = async (...args) => {
    registers += 1;
    return orig(...args);
  };
  await bg.beginRead();
  assert.equal(registers, 0);
});

test("a skim withdrawn while the tab lookup is held leaves no outbox row", async () => {
  const origin = "https://bank.com";
  const documentKey = "0123456789abcdef0123456789abcdef";

  async function withdrawWhileHeld(withdraw) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*/*"]);
    mock.storageData.cfg = { siteGrant: "live", fence: null };
    const booted = await bootPin(mock);
    const port = booted.bg.port;
    port.hostCapture = "permitted";
    port.capturePermitted = true;
    port.consentVersion = 1;
    port.paused = false;
    port.lease = { token: "t", generation: "g", receivedAt: port.now(), freshnessMs: 10000 };
    confirmRealm(mock);
    mock.chrome.scripting.executeScript = async () => [{ frameId: 0, result: true }];
    assert.equal((await pinHello(mock, origin)).ok, true);
    const read = await pinFrame(mock, origin, {
      kind: "read",
      realmToken: "r",
      documentKey,
      action: "skim",
      requestId: 1,
      captureEpoch: port.captureEpoch,
      leaseToken: port.lease.token,
    });
    assert.equal(read.ok, true, JSON.stringify(read));
    const binding = booted.sandbox.SolstoneRouter.frameBindings.get(`7:0:${documentKey}`);
    assert.equal(typeof binding.readNonce, "string");
    mock.hold("tabs.get");
    const skim = pinFrame(mock, origin, {
      kind: "skim",
      realmToken: "r",
      documentKey,
      readNonce: binding.readNonce,
      captureEpoch: port.captureEpoch,
      connectionGeneration: port.connectionGeneration,
      destinationGeneration: port.destinationGeneration,
      leaseToken: port.lease.token,
      blocks: [{ id: "1", type: "text", depth: 0, text: "held" }],
    });
    const held = await Promise.race([
      mock.held("tabs.get"),
      new Promise((_, reject) => setTimeout(() => reject(new Error("tab lookup did not start")), 500)),
    ]);
    await withdraw(booted);
    held.release();
    await skim;
    assert.equal((await booted.sandbox.SolstoneDB.getAll("outbox")).length, 0);
  }

  await withdrawWhileHeld(async (booted) => {
    booted.mock.grantedPermissions.delete("*://*/*");
    await booted.mock.listeners.onRemovedPerm[0]({ origins: ["*://*/*"] });
  });
  await withdrawWhileHeld(async (booted) => {
    const left = await pinSend(booted.mock, { cmd: "setLeftOut", host: "bank.com", out: true });
    assert.equal(left.ok, true, JSON.stringify(left));
  });
});

const EDGE_NAV = { userAgent: "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36 Edg/120.0.0.0" };
const FIREFOX_NAV = { userAgent: "Mozilla/5.0 (X11; Linux x86_64; rv:128.0) Gecko/20100101 Firefox/128.0" };
const MAC_SAFARI_NAV = { userAgent: "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Safari/605.1.15" };
const IPHONE_NAV = { userAgent: "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1", platform: "iPhone", maxTouchPoints: 5 };
const IPAD_NAV = { userAgent: "Mozilla/5.0 (iPad; CPU OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1", platform: "iPad", maxTouchPoints: 5 };

function newsFence(patch = {}) {
  return {
    entries: ["https://news.com"],
    exact: [],
    exactKnown: true,
    siteWide: [],
    declined: [],
    answered: false,
    sawMore: false,
    cleanAt: null,
    ...patch,
  };
}

async function bootStored(mock, { consent, prepare, idb, nav } = {}) {
  const sandbox = createSandbox(mock, true, undefined, { idb });
  if (nav) sandbox.navigator = nav;
  if (prepare) prepare(sandbox);
  const held = deferred();
  const orig = mock.chrome.alarms.create.bind(mock.chrome.alarms);
  let creates = 0;
  const hold = consent !== undefined;
  mock.chrome.alarms.create = (...args) => {
    creates += 1;
    if (hold && creates === 1) return held.promise;
    return orig(...args);
  };
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  if (hold) {
    await sandbox.SolstoneDB.put("meta", consent, "consentVersion");
    held.resolve();
  }
  const bg = sandbox.SolstoneBackground;
  await bg.ensureInit();
  return { mock, sandbox, bg, alarmCreates: () => creates };
}

function answerable(port) {
  port.livePort = port.livePort || { postMessage() {}, disconnect() {} };
  port.handshake = "complete";
  port.everConnected = true;
  port.connectionGeneration = Math.max(1, port.connectionGeneration || 0);
  port.hostCapture = "permitted";
  port.capturePermitted = true;
  port.appAnswered = true;
  port.paused = false;
  port.lease = { token: "t", generation: "g", receivedAt: port.now(), freshnessMs: 60000, standing: true };
}

function captureRuleTimer(sandbox) {
  const realSet = setTimeout;
  const realClear = clearTimeout;
  let pending = null;
  sandbox.setTimeout = (fn, ms, ...rest) => {
    if (ms === 2000) {
      pending = fn;
      return 9001;
    }
    return realSet(fn, ms, ...rest);
  };
  sandbox.clearTimeout = (id) => {
    if (id === 9001) {
      pending = null;
      return;
    }
    return realClear(id);
  };
  return {
    pending: () => pending,
    fire() {
      const fn = pending;
      pending = null;
      if (typeof fn === "function") fn();
    },
  };
}

function holdConsentPut(DB) {
  const originalPut = DB.put.bind(DB);
  let hits = 0;
  let releaseGate = () => {};
  let enteredResolve = () => {};
  const gate = new Promise((resolve) => { releaseGate = resolve; });
  const entered = new Promise((resolve) => { enteredResolve = resolve; });
  DB.put = async function put(...args) {
    if (args[0] === "meta" && args[2] === "consentVersion") {
      hits += 1;
      enteredResolve();
      await gate;
    }
    return originalPut(...args);
  };
  return {
    entered,
    release() { releaseGate(); },
    hits: () => hits,
    restore() { DB.put = originalPut; },
  };
}

async function settleUi() {
  for (let i = 0; i < 30; i += 1) await new Promise((resolve) => setImmediate(resolve));
}

async function openOptions(booted, { nav = {}, gesture = null, pageUrl = "https://example.com/", files = OPTIONS_UI } = {}) {
  const ui = openShareUi(booted, files, () => true, pageUrl, nav, gesture);
  await settleUi();
  return ui;
}

function hasId(cache, id) {
  return findIds(cache, id).length > 0;
}

async function readHello(mock, origin) {
  confirmRealm(mock);
  return pinHello(mock, origin);
}

test("agreement: hello after doInit follows the runtime rules", async () => {
  async function quiet(label, prepare, nav) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*/*"]);
    const booted = await bootStored(mock, { prepare, nav });
    const port = booted.bg.port;
    assert.equal(port.agreementRules, "chrome", label);
    assert.equal(port.consentVersion, 0, label);
    assert.equal(port.getStatus().agreementRules, "chrome", label);
    assert.equal(port.getStatus().consentAccepted, false, label);
    const hello = await readHello(mock, "https://example.com");
    assert.equal(hello.error, "origin_not_granted", label);
    const stored = await booted.sandbox.SolstoneDB.get("meta", "consentVersion");
    assert.ok(stored == null || stored === 0, label);
  }

  const chrome = createMockChrome();
  setGrants(chrome, ["*://*/*"]);
  const chromeBoot = await bootStored(chrome);
  assert.equal(chromeBoot.bg.port.agreementRules, "chrome");
  assert.equal(chromeBoot.bg.port.consentVersion, 0);
  assert.equal(chromeBoot.mock.storageData.cfg.startup, "existing");
  assert.ok(chromeBoot.bg.port.fence && typeof chromeBoot.bg.port.fence === "object");
  assert.equal((await readHello(chrome, "https://example.com")).error, "origin_not_granted");

  const edge = createMockChrome();
  setGrants(edge, ["*://*/*"]);
  const edgeBoot = await bootStored(edge, { nav: EDGE_NAV });
  assert.equal(edgeBoot.bg.port.agreementRules, "chrome");
  assert.equal(edgeBoot.bg.port.brand, "edge");
  assert.equal(edgeBoot.bg.port.consentVersion, 0);
  assert.equal((await readHello(edge, "https://example.com")).error, "origin_not_granted");

  const firefox = createMockChrome();
  setGrants(firefox, []);
  const firefoxBoot = await bootStored(firefox, { prepare: pinRuntime(firefox, "firefox") });
  assert.equal(firefoxBoot.bg.port.agreementRules, "firefox");
  assert.equal(firefoxBoot.bg.port.fence, null);
  assert.equal(firefoxBoot.mock.storageData.cfg.startup, "fresh");
  assert.equal(await firefoxBoot.sandbox.SolstoneDB.get("meta", "consentVersion"), 2);
  assert.equal((await readHello(firefox, "https://example.com")).error, "origin_not_granted");
  firefox.grantedPermissions.add("*://*.example.com/*");
  assert.equal((await readHello(firefox, "https://example.com")).ok, true);

  const safari = createMockChrome();
  setGrants(safari, ["*://*.example.com/*"]);
  const safariBoot = await bootStored(safari, { prepare: pinRuntime(safari, "safari") });
  assert.equal(safariBoot.bg.port.agreementRules, "safari");
  assert.equal(safariBoot.bg.port.fence, null);
  assert.equal(safariBoot.mock.storageData.cfg.startup, "fresh");
  assert.equal(safariBoot.bg.port.paused, false);
  assert.equal(safariBoot.bg.port.clearedNotice, false);
  assert.equal(await safariBoot.sandbox.SolstoneDB.get("meta", "consentVersion"), 2);
  assert.equal((await readHello(safari, "https://example.com")).ok, true);

  await quiet("unrecognised runtime", (sandbox) => {
    sandbox.browser = { runtime: {} };
  });
  await quiet("firefox ua without getBrowserInfo", null, FIREFOX_NAV);
  await quiet("lowercase firefox", (sandbox) => {
    sandbox.browser = { runtime: { getBrowserInfo: async () => ({ name: "firefox" }) } };
  });
  await quiet("mac safari ua", null, MAC_SAFARI_NAV);
  await quiet("iphone ua", null, IPHONE_NAV);
  await quiet("ipad ua", null, IPAD_NAV);
  await quiet("getBrowserInfo throws", (sandbox) => {
    sandbox.browser = { runtime: { getBrowserInfo: async () => { throw new Error("info failed"); } } };
  });

  const hung = createMockChrome();
  setGrants(hung, ["*://*/*"]);
  const hungSandbox = createSandbox(hung, true);
  hungSandbox.indexedDB = new IDBFactory();
  const clock = captureRuleTimer(hungSandbox);
  let finishInfo = () => {};
  hungSandbox.browser = {
    runtime: {
      getBrowserInfo: () => new Promise((resolve) => { finishInfo = resolve; }),
    },
  };
  vm.runInNewContext(readExtFile("background.js"), hungSandbox);
  for (let i = 0; i < 40 && typeof clock.pending() !== "function"; i += 1) {
    await new Promise((resolve) => setImmediate(resolve));
  }
  assert.equal(typeof clock.pending(), "function");
  const started = Date.now();
  clock.fire();
  const hungBg = hungSandbox.SolstoneBackground;
  await hungBg.ensureInit();
  assert.ok(Date.now() - started < 1000);
  assert.equal(hungBg.port.agreementRules, "chrome");
  assert.equal(hungBg.port.getStatus().versionOneFence, false);
  finishInfo({ name: "Firefox" });
  await new Promise((resolve) => setImmediate(resolve));
  assert.equal(hungBg.port.agreementRules, "chrome");
  assert.equal((await readHello(hung, "https://example.com")).error, "origin_not_granted");
});

test("agreement: the act registers and reads the open tab outside the fence", async () => {
  const mock = createMockChrome();
  setGrants(mock, ["*://*/*"]);
  mock.tabsList.length = 0;
  mock.tabsList.push({ id: 42, url: "https://outside.example/page" });
  const booted = await bootStored(mock, { consent: 0 });
  assert.equal(booted.alarmCreates(), 1);
  assert.ok(booted.bg.port.fence);
  const injected = [];
  const orig = mock.chrome.scripting.executeScript;
  mock.chrome.scripting.executeScript = async (details) => {
    injected.push(details?.target?.tabId);
    return orig(details);
  };
  const act = await pinSend(mock, { cmd: "acknowledgeDisclosure" });
  assert.equal(act.ok, true, JSON.stringify(act));
  assert.equal(booted.bg.port.fence, null);
  assert.equal(booted.alarmCreates(), 1);
  const scripts = await mock.chrome.scripting.getRegisteredContentScripts();
  assert.ok(scripts.some((script) => script.id === "cs-all-sites"));
  assert.ok(injected.includes(42));
  assert.equal((await readHello(mock, "https://outside.example")).ok, true);
});

test("agreement: fenced consent-0 acts keep, end, or hold the fence", async () => {
  for (const runtime of ["firefox", "safari"]) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*/*"]);
    mock.storageData.cfg = { chosenOrigins: ["https://news.com"] };
    const booted = await bootStored(mock, { prepare: pinRuntime(mock, runtime) });
    assert.equal(booted.mock.storageData.cfg.startup, "existing");
    assert.ok(booted.bg.port.fence);
    assert.equal(await booted.sandbox.SolstoneDB.get("meta", "consentVersion"), 2);
    assert.equal((await readHello(mock, "https://other.com")).error, "origin_not_granted");
    assert.equal((await readHello(mock, "https://news.com")).ok, true);
  }

  const plain = createMockChrome();
  setGrants(plain, ["*://*/*"]);
  const plainBoot = await bootStored(plain, { consent: 0 });
  const plainAct = await pinSend(plain, { cmd: "acknowledgeDisclosure" });
  assert.equal(plainAct.ok, true, JSON.stringify(plainAct));
  assert.equal(plainBoot.bg.port.fence, null);
  assert.equal(plainBoot.bg.port.consentVersion, 2);

  const idb = new IDBFactory();
  const kept = createMockChrome();
  setGrants(kept, ["*://*.bank.com/*", "*://*.news.com/*"]);
  kept.storageData.cfg = { chosenOrigins: ["https://news.com"], declinedHosts: ["bank.com"] };
  const keptBoot = await bootStored(kept, { consent: 0, idb });
  assert.ok(Array.from(keptBoot.bg.port.fence.declined).includes("bank.com"));
  const actingGen = keptBoot.bg.port.excludedGen;
  const keptAct = await pinSend(kept, { cmd: "acknowledgeDisclosure" });
  assert.equal(keptAct.ok, true, JSON.stringify(keptAct));
  assert.equal(keptBoot.bg.port.fence, null);
  assert.equal(keptBoot.bg.port.excludedGen, actingGen + 1);
  assert.ok(Array.from(keptBoot.bg.port.excludedHosts).includes("bank.com"));
  const restarted = await bootStored(kept, { idb });
  assert.ok(Array.from(restarted.bg.port.excludedHosts).includes("bank.com"));
  assert.equal((await readHello(kept, "https://bank.com")).error, "origin_not_granted");

  const thrown = createMockChrome();
  setGrants(thrown, ["*://*.other.com/*", "*://*.news.com/*"]);
  thrown.storageData.cfg = { chosenOrigins: ["https://news.com"], declinedHosts: ["bank.com"] };
  const thrownBoot = await bootStored(thrown, { consent: 0 });
  assert.equal(thrownBoot.bg.port.fence.answered, false);
  thrown.options.getAllThrows = true;
  answerable(thrownBoot.bg.port);
  const thrownUi = await openOptions(thrownBoot, { gesture: { onRequest: () => true } });
  const thrownEvery = findIds(thrownUi.cache, "firstRunEverySite")[0];
  assert.equal(thrownEvery.dataset.act, "agree");
  const thrownClick = thrownEvery.listeners.click();
  assert.deepEqual(Array.from(thrownUi.requests[0].origins), ["*://*/*"]);
  await thrownClick;
  await settleUi();
  const thrownReply = thrownUi.replies.find((entry) => entry.cmd === "acknowledgeDisclosure");
  assert.equal(thrownReply.response.result, "agreed_fence_kept");
  assert.equal(thrownBoot.bg.port.fence.answered, false);
  assert.ok(thrownBoot.bg.port.fence);
  assert.equal((await readHello(thrown, "https://bank.com")).error, "origin_not_granted");
  assert.equal(hasId(thrownUi.cache, "everySiteNowOn"), false);
  const failure = thrownUi.sandbox.SolstoneCopy.actionFailure("permissions_unavailable", "chrome");
  assert.equal(thrownUi.document.getElementById("actionMessage").textContent, failure);
  thrown.options.getAllThrows = false;
  await thrownBoot.bg.beginRead();
  await thrownUi.sandbox.SolstoneOptions.refresh();
  await settleUi();
  assert.ok(findShare(thrownUi.cache, "share-them-too"));

  const twin = createMockChrome();
  setGrants(twin, []);
  twin.storageData.cfg = { chosenOrigins: ["https://bank.com"], declinedHosts: ["bank.com"] };
  const twinBoot = await bootStored(twin, { consent: 0 });
  answerable(twinBoot.bg.port);
  let releaseTwin = () => {};
  const twinGate = new Promise((resolve) => { releaseTwin = resolve; });
  const twinUi = await openOptions(twinBoot, {
    gesture: {
      onRequest: () => twinGate.then(() => {
        twin.grantedPermissions.add("*://*/*");
        return true;
      }),
    },
  });
  const twinEvery = findIds(twinUi.cache, "firstRunEverySite")[0];
  const twinOne = findIds(twinUi.cache, "firstRunOneSite")[0];
  assert.equal(twinEvery.dataset.act, "agree");
  assert.ok(twinOne);
  const twinClick = twinEvery.listeners.click();
  assert.deepEqual(Array.from(twinUi.requests[0].origins), ["*://*/*"]);
  assert.equal(twinUi.sent.some((message) => message.cmd === "acknowledgeDisclosure"), false);
  assert.ok(twinBoot.bg.port.fence);
  twinOne.listeners.click();
  await new Promise((resolve) => setImmediate(resolve));
  assert.ok(twinBoot.bg.port.fence);
  assert.equal(twinUi.sent.filter((message) => message.cmd === "acknowledgeDisclosure").length, 0);
  releaseTwin();
  await twinClick;
  await settleUi();
  assert.equal(twinBoot.bg.port.fence, null);
  assert.ok(Array.from(twinBoot.bg.port.excludedHosts).includes("bank.com"));
  const twinIdb = twinBoot.sandbox.indexedDB;
  const twinAgain = await bootStored(twin, { idb: twinIdb });
  assert.equal((await readHello(twin, "https://bank.com")).error, "origin_not_granted");
  assert.ok(Array.from(twinAgain.bg.port.excludedHosts).includes("bank.com"));

  const overlap = createMockChrome();
  setGrants(overlap, ["*://*/*"]);
  overlap.storageData.cfg = { chosenOrigins: ["https://news.com"] };
  const overlapBoot = await bootStored(overlap, { consent: 0 });
  const hold = holdConsentPut(overlapBoot.sandbox.SolstoneDB);
  const first = pinSend(overlap, { cmd: "acknowledgeDisclosure" });
  await hold.entered;
  const second = await pinSend(overlap, { cmd: "acknowledgeDisclosure" });
  assert.equal(second.ok, false);
  assert.equal(second.result, "agree_in_flight");
  assert.ok(overlapBoot.bg.port.fence);
  hold.release();
  const done = await first;
  assert.equal(done.ok, true, JSON.stringify(done));
  assert.equal(hold.hits(), 1);
  assert.equal(overlapBoot.bg.port.fence, null);
  hold.restore();
});

async function questionState(booted, nav = {}) {
  answerable(booted.bg.port);
  const ui = await openOptions(booted, { nav });
  return { ui, shown: hasId(ui.cache, "firstRunQuestion") };
}

test("agreement: first run shows once, and chrome still asks when the flag is set", async () => {
  const firefox = createMockChrome();
  setGrants(firefox, []);
  const firefoxBoot = await bootStored(firefox, { prepare: pinRuntime(firefox, "firefox") });
  assert.equal(firefoxBoot.mock.storageData.cfg.startup, "fresh");
  assert.equal((await questionState(firefoxBoot)).shown, true);

  const safari = createMockChrome();
  setGrants(safari, []);
  const safariBoot = await bootStored(safari, { prepare: pinRuntime(safari, "safari") });
  assert.equal(safariBoot.mock.storageData.cfg.startup, "fresh");
  assert.equal((await questionState(safariBoot)).shown, true);

  const upgrade = createMockChrome();
  setGrants(upgrade, ["*://*.news.com/*"]);
  upgrade.storageData.cfg = { chosenOrigins: ["https://news.com"] };
  const upgradeBoot = await bootStored(upgrade, { prepare: pinRuntime(upgrade, "firefox") });
  assert.equal(upgradeBoot.mock.storageData.cfg.startup, "existing");
  assert.equal(upgradeBoot.bg.port.firstRunAnswered, true);
  assert.equal((await questionState(upgradeBoot)).shown, false);

  const clearedIdb = new IDBFactory();
  const clearedMock = createMockChrome();
  await bootStored(clearedMock, { idb: clearedIdb, prepare: pinRuntime(clearedMock, "safari") });
  for (const key of Object.keys(clearedMock.storageData)) delete clearedMock.storageData[key];
  const clearedBoot = await bootStored(clearedMock, { idb: clearedIdb, prepare: pinRuntime(clearedMock, "safari") });
  assert.equal(clearedBoot.mock.storageData.cfg.startup, "cleared");
  assert.equal(clearedBoot.bg.port.firstRunAnswered, true);
  assert.equal(clearedBoot.bg.port.paused, true);
  assert.equal(clearedBoot.bg.port.clearedNotice, true);
  assert.equal((await questionState(clearedBoot)).shown, false);

  const alarmMock = createMockChrome();
  let reloads = 0;
  alarmMock.chrome.runtime.reload = () => { reloads += 1; };
  const alarmIdb = new IDBFactory();
  const alarmFirst = await startSafari(alarmMock, alarmIdb);
  for (const key of Object.keys(alarmMock.storageData)) delete alarmMock.storageData[key];
  alarmMock.listeners.onAlarm[0]({ name: "native-port" });
  await new Promise((resolve) => setTimeout(resolve, 50));
  assert.equal(reloads, 1);
  assert.equal(await alarmFirst.SolstoneDB.get("meta", "inst"), undefined);
  const alarmBoot = await bootStored(alarmMock, { idb: alarmIdb, prepare: pinRuntime(alarmMock, "safari") });
  assert.equal(alarmBoot.mock.storageData.cfg.startup, "cleared");
  assert.equal(alarmBoot.bg.port.firstRunAnswered, true);
  assert.equal((await questionState(alarmBoot)).shown, false);

  const flagIdb = new IDBFactory();
  const flagMock = createMockChrome();
  setGrants(flagMock, ["*://*.news.com/*"]);
  flagMock.storageData.cfg = { chosenOrigins: ["https://news.com"] };
  const flagBoot = await bootStored(flagMock, { idb: flagIdb, prepare: pinRuntime(flagMock, "firefox") });
  assert.equal(flagBoot.bg.port.firstRunAnswered, true);
  await flagBoot.bg.setCfg({ pauseWithApp: false });
  const flagAgain = await bootStored(flagMock, { idb: flagIdb, prepare: pinRuntime(flagMock, "firefox") });
  assert.equal(flagAgain.bg.port.firstRunAnswered, true);
  assert.equal(flagAgain.bg.port.pauseWithApp, false);
  assert.equal((await questionState(flagAgain)).shown, false);

  const chrome = createMockChrome();
  setGrants(chrome, ["*://*.news.com/*"]);
  chrome.storageData.cfg = { siteGrant: "live", startup: "existing", firstRunAnswered: true, fence: newsFence() };
  const chromeBoot = await bootStored(chrome);
  assert.equal(chromeBoot.bg.port.consentVersion, 0);
  assert.equal(chromeBoot.bg.port.firstRunAnswered, true);
  assert.equal((await questionState(chromeBoot)).shown, true);
});

test("agreement: every site live omits the one-site button", async () => {
  const chrome = createMockChrome();
  setGrants(chrome, ["*://*/*"]);
  const chromeBoot = await bootStored(chrome, { consent: 0 });
  answerable(chromeBoot.bg.port);
  const chromeUi = await openOptions(chromeBoot);
  assert.equal(hasId(chromeUi.cache, "firstRunEverySite"), true);
  assert.equal(hasId(chromeUi.cache, "firstRunOneSite"), false);

  for (const runtime of ["firefox", "safari"]) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*/*"]);
    mock.storageData.cfg = { siteGrant: "live", startup: "fresh", fence: null };
    const booted = await bootStored(mock, { prepare: pinRuntime(mock, runtime) });
    assert.equal(booted.bg.port.firstRunAnswered, false);
    answerable(booted.bg.port);
    const ui = await openOptions(booted);
    assert.equal(hasId(ui.cache, "firstRunOneSite"), false);
    assert.equal(hasId(ui.cache, "firstRunQuestion"), false);
    assert.equal(ui.sent.filter((message) => message.cmd === "answerFirstRun").length, 1);
    // The every-site status shows once, in the access panel, not again under the list.
    assert.equal(hasId(ui.cache, "settingsEverySiteOn"), false);
    assert.ok(ui.document.getElementById("accessBody").textContent.includes(ui.sandbox.SolstoneCopy.everySiteOnLine(booted.bg.port.brand)));
    assert.equal(ui.document.getElementById("settingsView").hidden, false);
  }
});

test("agreement: first-run every site asks before the handler awaits", async () => {
  async function press(runtime, onRequest) {
    const mock = createMockChrome();
    setGrants(mock, []);
    const nav = runtime === "edge" ? EDGE_NAV : undefined;
    const prepare = runtime === "firefox" ? pinRuntime(mock, "firefox") : undefined;
    const booted = await bootStored(mock, { nav, prepare });
    answerable(booted.bg.port);
    const ui = await openOptions(booted, { gesture: { onRequest } });
    const button = findIds(ui.cache, "firstRunEverySite")[0];
    assert.ok(button);
    assert.equal(button.hidden, false);
    assert.equal(ui.document.getElementById("welcomeView").dataset.rules, runtime === "firefox" ? "firefox" : "chrome");
    if (runtime === "firefox") assert.equal(button.dataset.act, undefined);
    else assert.equal(button.dataset.act, "agree");
    const acksBefore = ui.sent.filter((message) => message.cmd === "acknowledgeDisclosure").length;
    const answersBefore = ui.sent.filter((message) => message.cmd === "answerFirstRun").length;
    const pending = button.listeners.click();
    assert.deepEqual(Array.from(ui.requests[0].origins), ["*://*/*"]);
    await pending;
    await settleUi();
    return { mock, booted, ui, acksBefore, answersBefore };
  }

  for (const runtime of ["chrome", "edge", "firefox"]) {
    const declined = await press(runtime, () => false);
    assert.equal(declined.mock.grantedPermissions.has("*://*/*"), false);
    assert.equal(hasId(declined.ui.cache, "firstRunDeclined"), true);
    assert.equal(hasId(declined.ui.cache, "everySiteNowOn"), false);
    if (runtime === "firefox") {
      assert.equal(await declined.booted.sandbox.SolstoneDB.get("meta", "consentVersion"), 2);
      assert.equal(declined.ui.sent.filter((message) => message.cmd === "acknowledgeDisclosure").length, declined.acksBefore);
      assert.equal(declined.ui.sent.filter((message) => message.cmd === "answerFirstRun").length, declined.answersBefore);
      assert.equal(hasId(declined.ui.cache, "firstRunQuestion"), true);
    } else {
      assert.equal(await declined.booted.sandbox.SolstoneDB.get("meta", "consentVersion"), 2);
      assert.ok(declined.ui.sent.filter((message) => message.cmd === "acknowledgeDisclosure").length > declined.acksBefore);
    }

    const thrown = await press(runtime, () => { throw new Error("sync request"); });
    assert.equal(thrown.mock.grantedPermissions.has("*://*/*"), false);
    assert.equal(await thrown.booted.sandbox.SolstoneDB.get("meta", "consentVersion"), 2);
    assert.equal(hasId(thrown.ui.cache, "firstRunDeclined"), true);
    assert.equal(hasId(thrown.ui.cache, "everySiteNowOn"), false);

    const rejected = await press(runtime, () => Promise.reject(new Error("rejected request")));
    assert.equal(rejected.mock.grantedPermissions.has("*://*/*"), false);
    assert.equal(await rejected.booted.sandbox.SolstoneDB.get("meta", "consentVersion"), 2);
    assert.equal(hasId(rejected.ui.cache, "firstRunDeclined"), true);
    assert.equal(hasId(rejected.ui.cache, "everySiteNowOn"), false);
  }
});

test("agreement: fresh safari with a live grant reads, and chrome keeps an empty fence", async () => {
  for (const patterns of [["*://*/*"], ["*://*.example.com/*"]]) {
    const mock = createMockChrome();
    setGrants(mock, patterns);
    const booted = await bootStored(mock, { prepare: pinRuntime(mock, "safari") });
    assert.equal(booted.mock.storageData.cfg.startup, "fresh");
    assert.equal(booted.bg.port.fence, null);
    assert.equal(booted.bg.port.paused, false);
    assert.equal(booted.bg.port.clearedNotice, false);
    assert.equal((await readHello(mock, "https://example.com")).ok, true);
  }

  const clearMock = createMockChrome();
  setGrants(clearMock, ["*://*/*"]);
  const clearIdb = new IDBFactory();
  await bootStored(clearMock, { idb: clearIdb, prepare: pinRuntime(clearMock, "safari") });
  for (const key of Object.keys(clearMock.storageData)) delete clearMock.storageData[key];
  const cleared = await bootStored(clearMock, { idb: clearIdb, prepare: pinRuntime(clearMock, "safari") });
  assert.equal(cleared.bg.port.paused, true);
  assert.equal(cleared.bg.port.clearedNotice, true);
  assert.equal(cleared.mock.storageData.cfg.startup, "cleared");

  const chrome = createMockChrome();
  setGrants(chrome, ["*://*.news.com/*"]);
  const chromeBoot = await bootStored(chrome);
  assert.equal(chromeBoot.mock.storageData.cfg.startup, "existing");
  assert.deepEqual(Array.from(chromeBoot.bg.port.fence.entries), []);
  assert.equal(chromeBoot.bg.port.consentVersion, 0);
});

function paintable(overrides = {}) {
  return Object.assign({
    ok: true,
    inst: "00112233-4455-6677-8899-aabbccddeeff",
    captureEpoch: 1,
    connected: true,
    handshake: "complete",
    connectionGeneration: 1,
    everConnected: true,
    appAnswered: true,
    brand: "chrome",
    platform: "mac",
    hostCapture: "permitted",
    hostDelivery: "delivered",
    custody: { full: false, stale: false },
    lease: { token: "t", generation: "g", freshnessMs: 60000, receivedAt: 0, standing: true },
    capturePermitted: true,
    addSiteEligible: true,
    paused: false,
    pressure: { active: false },
    consentVersion: 0,
    consentAccepted: false,
    agreementRules: "chrome",
    versionOneFence: false,
    firstRunAnswered: false,
    livePatterns: [],
    fence: null,
    excludedHosts: [],
    appLeftOut: [],
    updateCheck: "no-update",
    gate: { open: false, reason: "missing-consent" },
    openTabs: { known: false, openOrigins: null, anyGrantedTabOpen: null },
  }, overrides);
}

async function scriptedOptions(reply, nav = {}) {
  const mock = createMockChrome();
  const ui = openShareUi({ mock }, OPTIONS_UI, () => false, "https://example.com/", nav, null, reply);
  await settleUi();
  return ui;
}

function acceptedCfg(fence) {
  return {
    siteGrant: "live",
    startup: "existing",
    firstRunAnswered: true,
    fence,
  };
}

async function pairClean(booted) {
  const port = booted.bg.port;
  port.fence.cleanAt = null;
  port.fence.sawMore = false;
  port.wallNow = () => 8_000_000;
  await booted.bg.beginRead();
  assert.ok(port.fence);
  port.wallNow = () => 8_060_000;
  await booted.bg.beginRead();
  return port.fence;
}

test("agreement: a first-run note shows in the welcome, and the disclosure reads what it takes in", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  const booted = await bootStored(mock, { prepare: pinRuntime(mock, "firefox") });
  assert.equal(booted.bg.port.agreementRules, "firefox");
  answerable(booted.bg.port);
  const ui = await openOptions(booted, { gesture: { onRequest: () => false } });
  const welcome = ui.document.getElementById("welcomeView");
  assert.equal(welcome.hidden, false);
  assert.equal(ui.document.getElementById("disclosureSummary").textContent, "what it takes in");
  const every = findIds(ui.cache, "firstRunEverySite")[0];
  const click = every.listeners.click();
  assert.deepEqual(Array.from(ui.requests[0].origins), ["*://*/*"]);
  await click;
  await settleUi();
  assert.equal(welcome.hidden, false);
  const declined = findIds(ui.cache, "firstRunDeclined")[0];
  assert.ok(declined);
  assert.equal(declined.parentNode && declined.parentNode.id, "welcomeMessage");
  assert.equal(Array.from(mock.grantedPermissions).includes("*://*/*"), false);
});

test("agreement: the first-run answers are equal, and an already-allowed Chrome welcome says so before the click", async () => {
  const twoState = paintable({ agreementRules: "chrome", consentVersion: 0, consentAccepted: false, livePatterns: [] });
  const twoUi = await scriptedOptions(() => twoState);
  const every = findIds(twoUi.cache, "firstRunEverySite")[0];
  const one = findIds(twoUi.cache, "firstRunOneSite")[0];
  assert.ok(every && one);
  assert.equal(every.className || "", one.className || "");
  assert.equal(hasId(twoUi.cache, "firstRunAlreadyAllowed"), false);

  const liveState = paintable({ agreementRules: "chrome", consentVersion: 0, consentAccepted: false, livePatterns: ["*://*/*"] });
  const liveUi = await scriptedOptions(() => liveState);
  assert.equal(hasId(liveUi.cache, "firstRunOneSite"), false);
  assert.equal(hasId(liveUi.cache, "firstRunAlreadyAllowed"), true);
  const agree = findIds(liveUi.cache, "firstRunEverySite")[0];
  assert.equal(agree.dataset.act, "agree");
  agree.listeners.click();
  await settleUi();
  assert.equal(liveUi.sent.filter((message) => message.cmd === "acknowledgeDisclosure").length, 1);
  assert.equal(liveUi.sent.filter((message) => message.cmd === "answerFirstRun").length, 0);

  for (const rules of ["firefox", "safari"]) {
    const other = paintable({ agreementRules: rules, brand: rules, consentVersion: 2, consentAccepted: true, firstRunAnswered: false, livePatterns: [] });
    const otherUi = await scriptedOptions(() => other);
    assert.equal(hasId(otherUi.cache, "firstRunAlreadyAllowed"), false);
  }
});

test("agreement: every site appearing while the question is open", async () => {
  const chromeState = paintable({
    agreementRules: "chrome",
    consentVersion: 0,
    consentAccepted: false,
    livePatterns: [],
  });
  const chromeUi = await scriptedOptions(() => chromeState);
  const chromeOne = findIds(chromeUi.cache, "firstRunOneSite")[0];
  assert.ok(chromeOne);
  chromeState.livePatterns = ["*://*/*"];
  await chromeUi.sandbox.SolstoneOptions.refresh();
  await settleUi();
  assert.equal(hasId(chromeUi.cache, "firstRunOneSite"), false);
  const acks = chromeUi.sent.filter((message) => message.cmd === "acknowledgeDisclosure").length;
  chromeOne.listeners.click();
  assert.equal(hasId(chromeUi.cache, "firstRunAlreadyAllowed"), true);
  assert.equal(chromeUi.sent.filter((message) => message.cmd === "acknowledgeDisclosure").length, acks);

  for (const rules of ["firefox", "safari"]) {
    const current = paintable({
      agreementRules: rules,
      brand: rules,
      consentVersion: 2,
      consentAccepted: true,
      firstRunAnswered: false,
      livePatterns: [],
    });
    const ui = await scriptedOptions((message) => {
      if (message.cmd === "answerFirstRun") {
        current.firstRunAnswered = true;
        return { ok: true };
      }
      return current;
    });
    const one = findIds(ui.cache, "firstRunOneSite")[0];
    assert.ok(one);
    current.livePatterns = ["*://*/*"];
    const pending = one.listeners.click();
    await pending;
    await settleUi();
    assert.equal(ui.sent.filter((message) => message.cmd === "answerFirstRun").length, 1);
    assert.equal(hasId(ui.cache, "settingsEverySiteOn"), false);
    assert.ok(ui.document.getElementById("accessBody").textContent.includes(ui.sandbox.SolstoneCopy.everySiteOnLine(current.brand)));
    assert.equal(ui.document.getElementById("settingsView").hidden, false);
    assert.equal(hasId(ui.cache, "firstRunQuestion"), false);
  }
});

test("agreement: stored consent gates the read", async () => {
  async function feed(consent) {
    const mock = createMockChrome();
    setGrants(mock, ["*://example.com/*"]);
    mock.storageData.cfg = acceptedCfg(null);
    const booted = await bootStored(mock, consent === undefined ? {} : { consent });
    answerable(booted.bg.port);
    const status = booted.bg.port.getStatus();
    const hello = await readHello(mock, "https://example.com");
    const content = contentHarness(booted.sandbox.SolstoneCaptureGate);
    if (hello && hello.ok === true) {
      content.requests[0](hello);
      content.tick();
    }
    const state = await pinSend(mock, { cmd: "getState" });
    return { booted, status, hello, reads: content.reads, state };
  }

  for (const consent of [1, 2]) {
    const read = await feed(consent);
    assert.equal(read.hello.ok, true, String(consent));
    assert.equal(read.status.gate.open, true, String(consent));
    assert.equal(read.status.consentAccepted, true, String(consent));
    assert.equal(read.reads > 0, true, String(consent));
    assert.equal(read.state.ok, true, String(consent));
    assert.equal(read.state.consentAccepted, true, String(consent));
    assert.equal(Object.hasOwn(read.status, "ok"), false);
  }
  for (const consent of [0, 3, undefined]) {
    const read = await feed(consent);
    assert.equal(read.hello.ok, true, String(consent));
    assert.equal(read.status.gate.open, false, String(consent));
    assert.equal(read.status.gate.reason, "missing-consent", String(consent));
    assert.equal(read.status.consentAccepted, false, String(consent));
    assert.equal(read.reads, 0, String(consent));
    assert.equal(read.state.consentAccepted, false, String(consent));
  }
});

test("agreement: the welcome act stores 2", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  const booted = await bootStored(mock, { consent: 0 });
  answerable(booted.bg.port);
  const ui = await openOptions(booted);
  const one = findIds(ui.cache, "firstRunOneSite")[0];
  assert.equal(one.dataset.act, "agree");
  await one.listeners.click();
  await settleUi();
  const ack = ui.replies.find((entry) => entry.cmd === "acknowledgeDisclosure");
  assert.equal(ack.response.ok, true);
  assert.equal(await booted.sandbox.SolstoneDB.get("meta", "consentVersion"), 2);
  assert.equal(booted.bg.port.consentVersion, 2);
});

test("agreement: stored 1 adds a site and an owner at 2 is past consent-needed", async () => {
  async function offer(consent) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*.example.com/*"]);
    mock.storageData.cfg = acceptedCfg(null);
    const booted = await bootStored(mock, { consent });
    answerable(booted.bg.port);
    booted.bg.port.openTabs = {
      known: true,
      openOrigins: ["https://example.com"],
      anyGrantedTabOpen: true,
    };
    const status = booted.bg.port.getStatus();
    const derived = booted.sandbox.SolstoneStatus.derive(status, { anyGrantedTabOpen: true });
    assert.notEqual(derived.kind, "consent-needed");
    assert.equal(booted.sandbox.SolstoneStatus.siteRow("https://example.com", status).kind, "on-now");
    const popup = await openOptions(booted, {
      files: POPUP_UI,
      pageUrl: "https://news.example/page",
      gesture: {
        onRequest: (details) => {
          mock.grantedPermissions.add(details.origins[0]);
          return true;
        },
      },
    });
    assert.equal(popup.document.getElementById("siteCount").hidden, false);
    const action = popup.document.getElementById("pageSiteAction");
    assert.equal(action.hidden, false);
    assert.equal(action.disabled, false);
    assert.equal(action.textContent, "add this site");
    await action.onclick();
    await settleUi();
    const added = popup.replies.find((entry) => entry.cmd === "addGrantedOrigin");
    assert.equal(added.response.ok, true, JSON.stringify(added.response));
    assert.notEqual(added.response.error, "missing_consent");
    const hello = await readHello(mock, "https://news.example");
    assert.equal(hello.ok, true, JSON.stringify(hello));
    assert.notEqual(hello.error, "missing_consent");
  }
  await offer(1);
  await offer(2);
});

test("agreement: an all-sites owner at consent 1 keeps no fence", async () => {
  const mock = createMockChrome();
  setGrants(mock, ["*://*/*"]);
  mock.storageData.cfg = { siteMode: "all", allSitesConsent: 1, chosenOrigins: ["https://bank.com"] };
  const booted = await bootStored(mock, { consent: 1 });
  assert.equal(booted.bg.port.fence, null);
  assert.equal(booted.bg.port.consentVersion, 1);
  assert.equal((await readHello(mock, "https://bank.com")).ok, true);
});

test("agreement: accepted owners see settings, not the welcome", async () => {
  for (const consent of [1, 2]) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*.example.com/*"]);
    mock.storageData.cfg = acceptedCfg(null);
    const booted = await bootStored(mock, { consent });
    answerable(booted.bg.port);
    const options = await openOptions(booted);
    assert.equal(options.document.getElementById("welcomeView").hidden, true, String(consent));
    assert.equal(options.document.getElementById("settingsView").hidden, false, String(consent));
    assert.equal(hasId(options.cache, "firstRunQuestion"), false, String(consent));
    const popup = await openOptions(booted, { files: POPUP_UI });
    assert.equal(hasId(popup.cache, "firstRunQuestion"), false, String(consent));
  }
});

test("agreement: status flags follow the stored consent and the runtime", async () => {
  const cases = [
    ["chrome", 1, "chrome", true, undefined, undefined],
    ["edge", 1, "chrome", true, EDGE_NAV, undefined],
    ["firefox", 1, "firefox", false, undefined, "firefox"],
    ["safari", 1, "safari", false, undefined, "safari"],
    ["firefox-ua", 1, "chrome", true, FIREFOX_NAV, undefined],
    ["chrome", 2, "chrome", false, undefined, undefined],
    ["chrome", 0, "chrome", false, undefined, undefined],
    ["chrome", 3, "chrome", false, undefined, undefined],
  ];
  for (const [label, consent, rules, fenceFlag, nav, runtime] of cases) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*.news.com/*"]);
    const booted = await bootStored(mock, {
      consent,
      nav,
      prepare: runtime ? pinRuntime(mock, runtime) : undefined,
    });
    const status = booted.bg.port.getStatus();
    const state = await pinSend(mock, { cmd: "getState" });
    assert.equal(status.agreementRules, rules, label);
    assert.equal(state.agreementRules, rules, label);
    assert.equal(status.versionOneFence, fenceFlag, label);
    assert.equal(state.versionOneFence, fenceFlag, label);
    assert.equal(status.consentAccepted, consent === 1 || consent === 2, label);
    assert.equal(state.ok, true, label);
    assert.equal(state.consentAccepted, status.consentAccepted, label);
    assert.equal(Object.hasOwn(status, "ok"), false, label);
    if (consent === 1) {
      assert.equal(await booted.sandbox.SolstoneDB.get("meta", "consentVersion"), 1, label);
      assert.equal(booted.bg.port.consentVersion, 1, label);
    }
    if (label === "firefox-ua") assert.equal(booted.bg.port.brand, "firefox");
    if (label === "edge") assert.equal(booted.bg.port.brand, "edge");
  }

  const absent = createMockChrome();
  setGrants(absent, ["*://*.news.com/*"]);
  const absentBoot = await bootStored(absent);
  assert.equal(absentBoot.bg.port.getStatus().consentAccepted, false);
  assert.equal(absentBoot.bg.port.getStatus().versionOneFence, false);
  assert.equal((await pinSend(absent, { cmd: "getState" })).consentAccepted, false);

  const cleared = createMockChrome();
  setGrants(cleared, ["*://*.news.com/*"]);
  const clearedBoot = await bootStored(cleared, { consent: 1 });
  delete clearedBoot.bg.port.agreementRules;
  assert.equal(clearedBoot.bg.port.getStatus().agreementRules, "chrome");
  assert.equal(clearedBoot.bg.port.getStatus().versionOneFence, false);
});

test("agreement: an empty status does not send the agreement", async () => {
  for (const raw of [{}, { ok: false }]) {
    const ui = await scriptedOptions(() => raw);
    const welcome = ui.document.getElementById("welcomeView");
    assert.equal(welcome.hidden, false);
    assert.equal(welcome.dataset.rules, "chrome");
    assert.equal(ui.document.getElementById("settingsView").hidden, true);
    assert.equal(hasId(ui.cache, "firstRunQuestion"), true);
    const every = findIds(ui.cache, "firstRunEverySite")[0];
    const one = findIds(ui.cache, "firstRunOneSite")[0];
    assert.equal(every.dataset.act, "agree");
    assert.equal(one.dataset.act, "agree");
    every.listeners.click();
    one.listeners.click();
    assert.equal(ui.sent.some((message) => message.cmd === "acknowledgeDisclosure"), false);
    assert.equal(ui.sent.some((message) => message.cmd === "answerFirstRun"), false);
  }
});

test("agreement: options welcome and question follow consentAccepted", async () => {
  const settings = await scriptedOptions(() => paintable({
    consentVersion: 2,
    consentAccepted: true,
    agreementRules: "chrome",
    firstRunAnswered: true,
  }));
  assert.equal(settings.document.getElementById("welcomeView").hidden, true);
  assert.equal(settings.document.getElementById("settingsView").hidden, false);
  assert.equal(hasId(settings.cache, "firstRunQuestion"), false);

  const question = await scriptedOptions(() => paintable({
    consentVersion: 2,
    consentAccepted: false,
    agreementRules: "chrome",
    firstRunAnswered: true,
  }));
  assert.equal(question.document.getElementById("welcomeView").hidden, false);
  assert.equal(question.document.getElementById("settingsView").hidden, true);
  assert.equal(hasId(question.cache, "firstRunQuestion"), true);
});

test("agreement: firefox user agent on chrome keeps chrome rules in the question", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  const booted = await bootStored(mock, { nav: FIREFOX_NAV, consent: 0 });
  assert.equal(booted.bg.port.brand, "firefox");
  assert.equal(booted.bg.port.agreementRules, "chrome");
  answerable(booted.bg.port);
  const ui = await openOptions(booted);
  const welcome = ui.document.getElementById("welcomeView");
  assert.equal(welcome.dataset.rules, "chrome");
  assert.equal(findIds(ui.cache, "firstRunEverySite")[0].dataset.act, "agree");
  assert.equal(findIds(ui.cache, "firstRunOneSite")[0].dataset.act, "agree");
});

test("agreement: a phone shows settings", async () => {
  for (const nav of [IPHONE_NAV, IPAD_NAV]) {
    const mock = createMockChrome();
    setGrants(mock, []);
    const booted = await bootStored(mock, { prepare: pinRuntime(mock, "safari") });
    assert.equal(booted.mock.storageData.cfg.startup, "fresh");
    answerable(booted.bg.port);
    const ui = await openOptions(booted, { nav });
    assert.equal(ui.document.getElementById("welcomeView").hidden, true);
    assert.equal(ui.document.getElementById("settingsView").hidden, false);
    assert.equal(hasId(ui.cache, "firstRunQuestion"), false);
  }
});

test("agreement: acknowledging at stored 1 leaves the number and the fence", async () => {
  const mock = createMockChrome();
  setGrants(mock, ["*://*.news.com/*"]);
  mock.storageData.cfg = acceptedCfg(newsFence());
  const booted = await bootStored(mock, { consent: 1 });
  const before = booted.bg.port.fence;
  const act = await pinSend(mock, { cmd: "acknowledgeDisclosure", version: 9 });
  assert.equal(act.ok, true);
  assert.equal(act.consentVersion, 1);
  assert.equal(await booted.sandbox.SolstoneDB.get("meta", "consentVersion"), 1);
  assert.equal(booted.bg.port.consentVersion, 1);
  assert.equal(booted.bg.port.fence, before);
});

test("agreement: a version-1 chrome fence stays through two clean reads", async () => {
  async function held(nav) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*.news.com/*"]);
    mock.storageData.cfg = acceptedCfg(newsFence());
    const booted = await bootStored(mock, { consent: 1, nav });
    assert.equal(booted.bg.port.agreementRules, "chrome");
    assert.equal(booted.bg.port.getStatus().versionOneFence, true);
    assert.ok(await pairClean(booted));
    assert.equal((await readHello(mock, "https://other.com")).error, "origin_not_granted");
    assert.equal((await readHello(mock, "https://news.com")).ok, true);
    mock.grantedPermissions.add("*://*/*");
    await booted.bg.beginRead();
    assert.equal(booted.bg.port.fence.sawMore, true);
    answerable(booted.bg.port);
    const ui = await openOptions(booted);
    assert.ok(findShare(ui.cache, "share-every-site"));
    return booted;
  }
  await held();
  const odd = await held(FIREFOX_NAV);
  assert.equal(odd.bg.port.brand, "firefox");
  assert.equal(odd.bg.port.agreementRules, "chrome");

  const acted = createMockChrome();
  setGrants(acted, ["*://*.news.com/*"]);
  acted.storageData.cfg = { chosenOrigins: ["https://news.com"] };
  const actedBoot = await bootStored(acted, { consent: 0 });
  acted.options.getAllThrows = true;
  const kept = await pinSend(acted, { cmd: "acknowledgeDisclosure" });
  assert.equal(kept.result, "agreed_fence_kept");
  assert.equal(actedBoot.bg.port.consentVersion, 2);
  assert.ok(actedBoot.bg.port.fence);
  acted.options.getAllThrows = false;
  assert.equal(await pairClean(actedBoot), null);

  for (const runtime of ["firefox", "safari"]) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*.news.com/*"]);
    mock.storageData.cfg = { chosenOrigins: ["https://news.com"] };
    const booted = await bootStored(mock, { prepare: pinRuntime(mock, runtime) });
    assert.equal(booted.bg.port.consentVersion, 2);
    assert.ok(booted.bg.port.fence);
    assert.equal(await pairClean(booted), null);
  }

  // 0.5.9 owners on Firefox and Safari already stored consent 1. They keep both ways of ending.
  for (const runtime of ["firefox", "safari"]) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*.news.com/*"]);
    mock.storageData.cfg = acceptedCfg(newsFence());
    const booted = await bootStored(mock, { consent: 1, prepare: pinRuntime(mock, runtime) });
    assert.equal(booted.bg.port.consentVersion, 1);
    assert.notEqual(booted.bg.port.agreementRules, "chrome");
    assert.equal(booted.bg.port.getStatus().versionOneFence, false);
    assert.ok(booted.bg.port.fence);
    assert.equal(await pairClean(booted), null);
  }

  const fresh = createMockChrome();
  setGrants(fresh, ["*://*/*"]);
  const freshBoot = await bootStored(fresh, { consent: 0 });
  const act = await pinSend(fresh, { cmd: "acknowledgeDisclosure" });
  assert.equal(act.ok, true);
  assert.equal(freshBoot.bg.port.fence, null);
  assert.equal(freshBoot.bg.port.consentVersion, 2);
  assert.equal((await readHello(fresh, "https://news.com")).ok, true);
});

test("agreement: version 1 chrome shows the share note beside both offers", async () => {
  async function fencedOwner({ consent = 1, runtime, nav, fence = newsFence({ answered: true }), grants = ["*://*.news.com/*"] } = {}) {
    const mock = createMockChrome();
    setGrants(mock, grants);
    mock.storageData.cfg = acceptedCfg(fence);
    const booted = await bootStored(mock, {
      consent,
      nav,
      prepare: runtime ? pinRuntime(mock, runtime) : undefined,
    });
    answerable(booted.bg.port);
    return booted;
  }

  async function notesFor(booted, gesture) {
    const ui = await openOptions(booted, { gesture });
    return { ui, notes: findIds(ui.cache, "versionOneShareNote") };
  }

  const shown = await fencedOwner();
  const shownUi = await notesFor(shown);
  assert.equal(shownUi.notes.length, 2);
  assert.equal(shownUi.notes.every((note) => note.hidden !== true), true);
  const quiet = findIds(shownUi.ui.cache, "share-every-site")[0];
  const access = shownUi.ui.document.getElementById("accessAllow");
  assert.equal(quiet.textContent, "share every site");
  assert.equal(access.textContent, "share every site");

  async function clickShare(which) {
    const booted = await fencedOwner();
    const ui = await openOptions(booted, {
      gesture: {
        onRequest() {
          booted.mock.grantedPermissions.add("*://*/*");
          return true;
        },
      },
    });
    const button = which === "quiet"
      ? findIds(ui.cache, "share-every-site")[0]
      : ui.document.getElementById("accessAllow");
    const pending = button.listeners.click();
    assert.deepEqual(Array.from(ui.requests[0].origins), ["*://*/*"]);
    await pending;
    await settleUi();
    assert.equal(booted.bg.port.fence, null);
    assert.equal(booted.bg.port.consentVersion, 1);
    assert.equal(await booted.sandbox.SolstoneDB.get("meta", "consentVersion"), 1);
  }
  await clickShare("quiet");
  await clickShare("access");

  const absent = [
    await fencedOwner({ runtime: "firefox" }),
    await fencedOwner({ runtime: "safari" }),
    await fencedOwner({ consent: 2 }),
    await fencedOwner({ fence: null, grants: ["http://*/*"] }),
  ];
  for (const booted of absent) {
    const ui = await notesFor(booted);
    assert.equal(ui.notes.length, 0);
  }
  const unfenced = absent[3];
  const unfencedUi = await openOptions(unfenced);
  assert.equal(unfencedUi.document.getElementById("accessAllow").textContent, "share every site");

  const odd = await fencedOwner({ nav: FIREFOX_NAV });
  assert.equal(odd.bg.port.brand, "firefox");
  assert.equal(odd.bg.port.agreementRules, "chrome");
  const oddUi = await notesFor(odd);
  assert.equal(oddUi.notes.length, 2);
  assert.equal(odd.bg.port.getStatus().versionOneFence, true);
});


test("lifecycle: re-reading an unchanged grant saves nothing, and a changed one is saved", async () => {
  const { mock, bg } = await startWorker();
  const saved = [];
  const original = mock.chrome.storage.local.set;
  mock.chrome.storage.local.set = async (value) => {
    if (Object.hasOwn(value, "grantWatch")) saved.push(value.grantWatch.patterns);
    return original(value);
  };
  for (let i = 0; i < 10; i++) await bg.beginRead();
  assert.equal(saved.length, 0);
  mock.grantedPermissions.add("*://other.example/*");
  await bg.beginRead();
  assert.equal(saved.length, 1);
  assert.ok(saved[0].includes("*://other.example/*"));
  const stored = await mock.chrome.storage.local.get("grantWatch");
  assert.ok(stored.grantWatch.patterns.includes("*://other.example/*"));
});

test("lifecycle: the toolbar is painted again only when what it shows changes", async () => {
  const { mock, bg } = await startWorker();
  const icons = [];
  let calls = 0;
  mock.chrome.action.setIcon = async (value) => { calls++; icons.push(value.path[16]); };
  for (const name of ["setBadgeText", "setBadgeBackgroundColor", "setTitle"]) mock.chrome.action[name] = async () => { calls++; };
  const { closed } = states(bg);
  await bg.updateBadge(closed);
  const firstPaint = calls;
  assert.ok(firstPaint > 0);
  for (let i = 0; i < 20; i++) await bg.updateBadge({ ...closed });
  assert.equal(calls, firstPaint, "an unchanged state is not painted again");
  await bg.updateBadge({ ...closed, everConnected: false });
  assert.ok(calls > firstPaint, "a change is painted");
  assert.notEqual(icons.at(-1), icons[0]);
  await bg.updateBadge(closed);
  assert.equal(icons.at(-1), icons[0], "changing back is painted too");
});

test("lifecycle: a toolbar paint that failed is tried again on the next status", async () => {
  const { mock, bg } = await startWorker();
  const { closed } = states(bg);
  let fail = true, icons = 0;
  mock.chrome.action.setIcon = async () => { icons++; if (fail) throw new Error("fixture paint failure"); };
  await bg.updateBadge(closed);
  fail = false;
  await bg.updateBadge({ ...closed });
  assert.equal(icons, 2);
});

test("lifecycle: tabs hear a grant once, not again for delivery facts or a moved lease clock", async () => {
  const { mock, bg } = await startWorker();
  let queries = 0;
  const query = mock.chrome.tabs.query;
  mock.chrome.tabs.query = (...args) => { queries++; return query(...args); };
  const { permitted, closed } = states(bg);
  await bg.updateBadge(permitted);
  await new Promise((r) => setImmediate(r));
  const updates = () => mock.sentTabMessages.filter((m) => m.msg.kind === "leaseUpdate").length;
  const first = updates(), firstQueries = queries;
  assert.ok(first > 0);
  for (let i = 0; i < 10; i++) {
    await bg.updateBadge({ ...permitted, hostDelivery: i % 2 ? "delivered" : "kept_locally",
      lease: { ...permitted.lease, receivedAt: permitted.lease.receivedAt + i * 5000 } });
  }
  await new Promise((r) => setImmediate(r));
  assert.equal(updates(), first, "nothing a page acts on changed");
  assert.equal(queries, firstQueries);
  await bg.updateBadge(closed);
  await new Promise((r) => setImmediate(r));
  assert.ok(updates() > first, "a withdrawal still reaches the tabs");
  assert.equal(mock.sentTabMessages.at(-1).msg.capturePermitted, false);
});

test("lifecycle: a repeated grant doesn't cut short the delivery of the one before it", async () => {
  const { mock, bg } = await startWorker();
  const callbacks = [];
  mock.chrome.tabs.query = (_q, callback) => { callbacks.push(callback); };
  const { closed } = states(bg);
  await bg.updateBadge(closed);
  await bg.updateBadge({ ...closed });
  const before = mock.sentTabMessages.length;
  // A tab only the first update's search finds.
  for (const callback of callbacks) callback([...(mock.tabsList || []), { id: 4242, url: "https://example.com/" }]);
  const late = mock.sentTabMessages.slice(before).filter((m) => m.tabId === 4242);
  assert.equal(late.length, 1, "a tab found by the first update still hears it");
  assert.equal(late[0].msg.capturePermitted, false);
});

test("lifecycle: a site access dropped with no removal event stops admission at the next renewal", async () => {
  const { mock, bg, sandbox } = await startWorker({ siteGrant: "live", fence: null });
  const p = bg.port;
  mock.grantedPermissions.clear();
  mock.grantedPermissions.add("*://example.com/*");
  mock.grantedPermissions.add("*://other.example/*");
  await bg.beginRead();
  p.consentVersion = 1;
  const epoch = p.opEpoch, gen = p.connectionGeneration, token = p.connectionToken;
  p.handshake = "ready"; p.everConnected = true;
  const state = { type: "state", capture: "permitted", delivery: "idle", freshness_ms: 15000, destination_generation: "gen-r", period_id: "p-r" };
  await p.handlePortMessage(state, epoch, gen, token);
  assert.equal(p.lease?.generation, "gen-r");
  const H = sandbox.SolstoneHosts;
  assert.equal(H.originGranted(p, "https://example.com"), true);
  // The browser drops the site and says nothing.
  mock.grantedPermissions.delete("*://example.com/*");
  const revision = p.stateRevision;
  await p.handlePortMessage(state, epoch, gen, token);
  assert.equal(p.stateRevision, revision, "an unchanged renewal");
  for (let i = 0; i < 5; i++) await new Promise((r) => setImmediate(r));
  assert.equal(H.originGranted(p, "https://example.com"), false);
  assert.equal(H.originGranted(p, "https://other.example"), true);
  const sender = { id: mock.chrome.runtime.id, tab: { id: 31 }, frameId: 0, url: "https://example.com/page", origin: "https://example.com" };
  const skim = await sandbox.SolstoneRouter.route({ kind: "skim", realmToken: "r", documentKey: "a".repeat(32) }, sender,
    { port: p, runtimeId: mock.chrome.runtime.id });
  assert.equal(skim.error, "origin_not_granted");
});

test("lifecycle: an unchanged renewal checks the grant without a full refresh", async () => {
  const { mock, bg } = await startWorker();
  const p = bg.port;
  const epoch = p.opEpoch, gen = p.connectionGeneration, token = p.connectionToken;
  p.handshake = "ready"; p.everConnected = true;
  const state = { type: "state", capture: "permitted", delivery: "idle", freshness_ms: 15000, destination_generation: "gen-r", period_id: "p-r" };
  await p.handlePortMessage(state, epoch, gen, token);
  assert.equal(p.lease?.generation, "gen-r");
  let saves = 0, checks = 0;
  const getAll = mock.chrome.permissions.getAll;
  mock.chrome.permissions.getAll = () => { checks++; return getAll(); };
  const set = mock.chrome.storage.local.set;
  mock.chrome.storage.local.set = async (v) => { saves++; return set(v); };
  const serial = p.readSerial;
  for (let i = 0; i < 5; i++) {
    await p.handlePortMessage(state, epoch, gen, token);
    await new Promise((r) => setImmediate(r));
  }
  assert.equal(checks, 5);
  assert.equal(p.lease?.generation, "gen-r");
  assert.equal(p.readSerial, serial, "no full permission read");
  assert.equal(saves, 0);
});

// Safari can turn a site off while a page from it is open. The page's script
// keeps running, and the background may hear no event. Safari's own answers at
// that moment: the grant list no longer names a site turned off by itself, a
// site turned off under a wider allowed one leaves that list as it was, and the
// tab's address is blank for either. While the tab loads, the address and the
// blank belong to the page it is going to.
const SAFARI_DEVICES = [
  { name: "iPhone", navigator: { userAgent: "Mozilla/5.0 (iPhone)", platform: "iPhone", maxTouchPoints: 5 }, standing: true },
  { name: "Mac", navigator: { userAgent: "Mozilla/5.0 (Macintosh)", platform: "MacIntel", maxTouchPoints: 0 }, standing: false },
];
const OPEN_PAGE = "https://example.com";

async function openPageIn(device, { grants = ["*://*.example.com/*", "*://other.example/*"], safari = true } = {}) {
  const mock = createMockChrome();
  setGrants(mock, grants);
  mock.storageData.cfg = { siteGrant: "live", fence: null, paused: false };
  if (safari) mock.chrome.runtime.getURL = (path) => `safari-web-extension://6f4d5042-ab48-42e5-a191-38327b4ea30b/${path}`;
  mock.chrome.runtime.sendNativeMessage = () => new Promise(() => {});
  const calls = { getAll: 0, registered: 0, injected: 0, drains: 0 };
  const sandbox = createSandbox(mock, true);
  sandbox.indexedDB = new IDBFactory();
  sandbox.navigator = device.navigator;
  vm.runInNewContext(readExtFile("background.js"), sandbox);
  const port = await sandbox.SolstoneBackground.ensureInit();
  port.consentVersion = 1;
  port.handshake = "ready";
  port.everConnected = true;
  await port.applyCaptureMessage(
    { type: "state", capture: "permitted", delivery: "idle", freshness_ms: 15000, destination_generation: "gen-s", period_id: "period-1" },
    port.opEpoch, port.connectionGeneration, port.connectionToken);
  assert.equal(port.lease?.standing === true, safari && device.standing);
  assert.ok(port.lease, "the page may be read");
  port.drain = async () => { calls.drains++; };
  const leaseUpdates = answerAndCount(mock);

  const page = {
    device, mock, sandbox, port, calls, leaseUpdates,
    send(msg, { origin = OPEN_PAGE, frameId = 0, tabUrl = OPEN_PAGE + "/page", status = "complete" } = {}) {
      const tab = { id: 7, url: tabUrl, status };
      const sender = { id: mock.chrome.runtime.id, tab, frameId, url: origin + "/page", origin };
      return new Promise((resolve) => mock.listeners.onMessage[0]({ realmToken: "r", documentKey: SAFARI_DOC, ...msg }, sender, resolve));
    },
    skim(from) {
      return page.send({
        kind: "skim",
        captureEpoch: port.captureEpoch,
        connectionGeneration: port.connectionGeneration,
        destinationGeneration: port.destinationGeneration,
        leaseToken: port.lease?.token,
        blocks: [{ id: "1", type: "text", depth: 0, text: "Synthetic page text" }],
      }, from);
    },
    async stored() { return (await sandbox.SolstoneNativeOutbox.getAll()).length; },
    async assertNothingTaken(reply, kept = 0) {
      assert.equal(reply.ok, false, JSON.stringify(reply));
      assert.equal(await page.stored(), kept);
      assert.equal(calls.drains, kept);
    },
    // Counting starts once the page is open and reading.
    count() {
      const { permissions, scripting } = mock.chrome;
      const { getAll } = permissions;
      const { getRegisteredContentScripts, executeScript } = scripting;
      permissions.getAll = () => { calls.getAll++; return getAll(); };
      scripting.getRegisteredContentScripts = (...args) => { calls.registered++; return getRegisteredContentScripts(...args); };
      scripting.executeScript = (...args) => { calls.injected++; return executeScript(...args); };
    },
  };
  const hello = await page.send({ kind: "hello" });
  assert.equal(hello.ok, true, JSON.stringify(hello));
  return page;
}

test("tab age survives a final read and is then forgotten", async () => {
  const page = await openPageIn(SAFARI_DEVICES[0]);
  const { mock, sandbox, port } = page;
  const session = {};
  mock.chrome.storage.session = {
    get: async key => ({ [key]: session[key] }),
    set: async data => Object.assign(session, data),
  };
  port.wallNow = () => 10000;
  await sandbox.SolstoneTabAge.noteCreated({ id: 7 }, 2000);
  let release;
  const waiting = new Promise(entered => {
    mock.chrome.tabs.get = () => new Promise(resolve => { release = resolve; entered(); });
  });
  const last = page.skim();
  await waiting;
  mock.listeners.onRemovedTab[0](7);
  await new Promise(resolve => setImmediate(resolve));
  release(null);
  assert.equal((await last).ok, true);
  const [row] = await sandbox.SolstoneNativeOutbox.getAll();
  assert.equal(row.records[0].tab.age_ms, 8000);
  assert.equal(session.tabFirstSeenEpochMs["7"], undefined);
});

for (const departure of ["closing a tab", "navigating"]) {
  test(`${departure} during a final read keeps a dismissed notice dismissed`, async () => {
    const page = await openPageIn(SAFARI_DEVICES[0]);
    const { port, mock } = page;
    const skim = (documentKey = SAFARI_DOC) => page.send({ documentKey,
      kind: "skim", omitted: true, clips: ["text"],
      captureEpoch: port.captureEpoch, connectionGeneration: port.connectionGeneration,
      destinationGeneration: port.destinationGeneration, leaseToken: port.lease.token,
      blocks: [{ id: "1", type: "text", depth: 0, text: "Synthetic page text" }],
    });
    assert.equal((await skim()).ok, true);
    const notice = () => port.truncationByOrigin[OPEN_PAGE];
    assert.equal((await port.dismissTruncation(OPEN_PAGE, notice().newestId)).dismissed, true);
    let release, entered;
    const waiting = new Promise(resolve => { entered = resolve; });
    mock.chrome.tabs.get = () => new Promise(resolve => { release = resolve; entered(); });
    const last = skim();
    await waiting;
    assert.equal((await page.send({ kind: "bye" })).ok, true);
    const nextDoc = "b".repeat(32);
    let next;
    if (departure === "closing a tab") {
      mock.listeners.onRemovedTab[0](7);
      await port.truncationChain;
    } else {
      assert.equal((await page.send({ kind: "hello", documentKey: nextDoc })).ok, true);
      const fetched = new Promise(resolve => {
        mock.chrome.tabs.get = async () => { resolve(); return null; };
      });
      next = skim(nextDoc);
      await fetched;
      await new Promise(resolve => setImmediate(resolve)); // Let the new page finish its metadata lookup.
    }
    release(null);
    const reply = await last;
    assert.equal(reply.ok, true, JSON.stringify(reply));
    await port.truncationChain;
    if (next) {
      assert.equal((await next).ok, true);
      assert.equal(notice().count, 1);
      assert.equal(notice().documents["7:0"].documentId, nextDoc);
    } else {
      assert.equal(notice().count, 0);
      assert.equal(notice().documents["7:0"], undefined);
    }
  });
}

for (const device of SAFARI_DEVICES) {
  // Safari blanks the address too; with it left visible, the list alone decides.
  for (const tabUrl of ["", OPEN_PAGE + "/page"]) {
    test(`Safari on ${device.name}: a site turned off with no event stops its open page before anything is stored (address ${tabUrl ? "visible" : "blank"})`, async () => {
      const page = await openPageIn(device);
      page.mock.grantedPermissions.delete("*://*.example.com/*");
      await page.assertNothingTaken(await page.skim({ tabUrl }));
      const told = page.leaseUpdates.at(-1);
      assert.ok(told, "the open page is told");
      assert.equal(page.sandbox.SolstoneHosts.originGranted(told, OPEN_PAGE), false);
      assert.equal(page.sandbox.SolstoneHosts.originGranted(told, "https://other.example"), true);
    });
  }

  test(`Safari on ${device.name}: a site turned off under a wider allowed one is refused, its own frames too`, async () => {
    const page = await openPageIn(device);
    assert.equal((await page.send({ kind: "hello" }, { frameId: 3 })).ok, true);
    await page.assertNothingTaken(await page.skim({ tabUrl: "" }));
    await page.assertNothingTaken(await page.skim({ frameId: 3, tabUrl: "" }));
    // It stays refused as the owner leaves it for an allowed page.
    await page.assertNothingTaken(await page.skim({ tabUrl: "https://www.example.com/next", status: "loading" }));
    // Allowed again, Safari lists the site by itself and the page is read.
    page.mock.grantedPermissions.add("*://*.sub.example.com/*");
    await page.assertNothingTaken(await page.skim());
    assert.equal((await page.send({ kind: "hello" })).ok, true);
    assert.equal((await page.send({ kind: "hello" }, { frameId: 3 })).ok, true);
    assert.equal((await page.skim({ frameId: 3 })).ok, true, "its frame may be the first to ask");
    assert.equal((await page.skim()).ok, true);
    assert.equal(await page.stored(), 2);
  });

  test(`Safari on ${device.name}: a frame stops with its own site's page even while that page stays quiet`, async () => {
    const page = await openPageIn(device);
    assert.equal((await page.send({ kind: "hello" }, { frameId: 3 })).ok, true);
    assert.equal((await page.skim({ frameId: 3 })).ok, true);
    await page.assertNothingTaken(await page.skim({ frameId: 3, tabUrl: "" }), 1);
  });

  test(`Safari on ${device.name}: a frame stops with its own site's page as the owner leaves it`, async () => {
    const page = await openPageIn(device);
    assert.equal((await page.send({ kind: "hello" }, { frameId: 3 })).ok, true);
    assert.equal((await page.skim({ frameId: 3 })).ok, true);
    await page.assertNothingTaken(await page.skim({ tabUrl: "" }), 1);
    await page.assertNothingTaken(await page.skim({ frameId: 3, tabUrl: "https://www.example.com/next", status: "loading" }), 1);
  });

  test(`Safari on ${device.name}: an allowed page's read is kept while the tab loads a site that isn't allowed`, async () => {
    const page = await openPageIn(device);
    assert.equal((await page.skim({ tabUrl: "", status: "loading" })).ok, true);
    assert.equal(await page.stored(), 1);
  });

  test(`Safari on ${device.name}: an allowed site inside a page Safari doesn't allow is still read`, async () => {
    const page = await openPageIn(device);
    const inside = { origin: "https://other.example", frameId: 4, tabUrl: "" };
    assert.equal((await page.send({ kind: "hello" }, inside)).ok, true);
    assert.equal((await page.skim({ ...inside, tabUrl: OPEN_PAGE + "/page" })).ok, true);
    await page.assertNothingTaken(await page.skim({ tabUrl: "" }), 1);
    assert.equal((await page.skim(inside)).ok, true, "a page that was read, then was turned off");
    page.sandbox.SolstoneRouter.destroyBinding(7);
    assert.equal((await page.send({ kind: "hello" }, inside)).ok, true);
    assert.equal((await page.skim(inside)).ok, true, "a page that never said hello");
    assert.equal(await page.stored(), 2);
  });

  test(`Safari on ${device.name}: an allowed page that left with no goodbye doesn't stop its site's frame in the next page`, async () => {
    const page = await openPageIn(device);
    assert.equal((await page.skim()).ok, true);
    // Simulate a dropped goodbye on the second departure.
    assert.equal((await page.send({ kind: "bye" })).ok, true);
    assert.equal((await page.send({ kind: "hello" })).ok, true);
    assert.equal((await page.skim()).ok, true);
    const before = await page.stored();
    const inside = { frameId: 4, tabUrl: "" };
    assert.equal((await page.send({ kind: "hello" }, inside)).ok, true);
    assert.equal((await page.skim(inside)).ok, true);
    assert.equal((await page.skim(inside)).ok, true);
    assert.ok(await page.stored() > before);
  });

  for (const failure of ["getAllThrows", "getAllNonArray"]) {
    test(`Safari on ${device.name}: a grant list that can't be read stores nothing (${failure})`, async () => {
      const page = await openPageIn(device);
      page.mock.options[failure] = true;
      await page.assertNothingTaken(await page.skim());
      page.mock.options[failure] = false;
      assert.equal((await page.skim()).ok, true);
      assert.equal(await page.stored(), 1);
    });
  }

  test(`Safari on ${device.name}: a changed grant list stores nothing even when it can't be read again`, async () => {
    const page = await openPageIn(device);
    const { permissions } = page.mock.chrome;
    let asked = 0;
    permissions.getAll = async () => {
      if (asked++ > 0) throw new Error("synthetic");
      return { origins: ["*://other.example/*"] };
    };
    await page.assertNothingTaken(await page.skim());
    assert.equal(asked, 2);
  });

  test(`Safari on ${device.name}: a grant list asked for before the site was turned off doesn't let its page through`, async () => {
    const page = await openPageIn(device);
    const { permissions } = page.mock.chrome;
    const current = permissions.getAll;
    let answerEarlier;
    permissions.getAll = () => new Promise((resolve) => {
      answerEarlier = () => resolve({ origins: ["*://*.example.com/*", "*://other.example/*"] });
    });
    page.port.onRenewal();
    permissions.getAll = current;
    page.mock.grantedPermissions.delete("*://*.example.com/*");
    const skim = page.skim();
    await flushTick();
    answerEarlier();
    await page.assertNothingTaken(await skim);
    await flushTick();
    assert.equal(page.sandbox.SolstoneHosts.originGranted(page.port, OPEN_PAGE), false);
  });

  test(`Safari on ${device.name}: another site turned off asks this page again, then reads it`, async () => {
    const page = await openPageIn(device);
    page.mock.grantedPermissions.delete("*://other.example/*");
    const epoch = page.port.captureEpoch;
    await page.assertNothingTaken(await page.skim());
    assert.notEqual(page.port.captureEpoch, epoch);
    assert.equal(page.leaseUpdates.at(-1).captureEpoch, page.port.captureEpoch);
    assert.equal((await page.send({ kind: "hello" })).ok, true);
    assert.equal((await page.skim()).ok, true);
    assert.equal(await page.stored(), 1);
  });

  test(`Safari on ${device.name}: an unchanged grant in another order costs one look and nothing else`, async () => {
    const page = await openPageIn(device);
    setGrants(page.mock, [...page.mock.grantedPermissions].reverse());
    page.count();
    const serial = page.port.readSerial;
    assert.equal((await page.skim()).ok, true);
    assert.equal(await page.stored(), 1);
    assert.equal(page.port.readSerial, serial, "no full permission read");
    assert.deepEqual([page.calls.getAll, page.calls.registered, page.calls.injected], [1, 0, 0]);
  });
}

test("Safari on Mac: a page's read is refused when nothing can ask for the grant list", async () => {
  const page = await openPageIn(SAFARI_DEVICES[1]);
  const sender = { id: page.mock.chrome.runtime.id, tab: { id: 7, url: OPEN_PAGE, status: "complete" }, frameId: 0, url: OPEN_PAGE + "/page", origin: OPEN_PAGE };
  const { port } = page;
  await page.assertNothingTaken(await page.sandbox.SolstoneRouter.route({
    kind: "skim", realmToken: "r", documentKey: SAFARI_DOC, captureEpoch: port.captureEpoch,
    connectionGeneration: port.connectionGeneration, destinationGeneration: port.destinationGeneration,
    leaseToken: port.lease.token, blocks: [{ id: "1", type: "text", depth: 0, text: "Synthetic page text" }],
  }, sender, { port, runtimeId: page.mock.chrome.runtime.id }));
});

test("outside Safari a page's read doesn't ask for the grant list", async () => {
  const page = await openPageIn(SAFARI_DEVICES[1], { safari: false });
  page.count();
  assert.equal((await page.skim({ tabUrl: "" })).ok, true);
  assert.equal(await page.stored(), 1);
  assert.equal(page.calls.getAll, 0);
});

test("a persisted script with stale files or order is replaced once, and stale duplicates fail", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = { siteGrant: "live", fence: null };
  setGrants(mock, ["*://*/*"]);
  const id = "cs-all-sites";
  const stale = { id, matches: ["*://*/*"], js: [...CONTENT_SCRIPT_FILES, "indicator.js"] };
  mock.registeredScripts.set(id, stale);
  const api = mock.chrome.scripting;
  let adds = 0, removes = 0;
  const add = api.registerContentScripts, remove = api.unregisterContentScripts;
  api.registerContentScripts = args => { adds++; return add(args); };
  api.unregisterContentScripts = args => { removes++; return remove(args); };
  const { bg } = await bootPin(mock);
  await bg.beginRead();
  assert.deepEqual(Array.from(mock.registeredScripts.get(id).js), CONTENT_SCRIPT_FILES);
  assert.deepEqual([adds, removes], [1, 1]);
  mock.registeredScripts.set(id, { ...stale, js: [...CONTENT_SCRIPT_FILES].reverse() });
  await bg.beginRead();
  await bg.beginRead();
  assert.deepEqual([adds, removes], [2, 2]);
  api.unregisterContentScripts = async () => { throw Error("busy"); };
  mock.registeredScripts.set(id, stale);
  await bg.beginRead();
  assert.equal(bg.port.allSitesRegistration, "failed");
});

test("the registered scripts read a permitted page without a codec and stop on expiry", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = { siteGrant: "live", fence: null };
  const livePatterns = ["*://example.com/*"];
  setGrants(mock, livePatterns);
  await bootPin(mock);
  const files = mock.registeredScripts.get("cs-example.com").js;
  let now = 0, reads = 0, tick, resume;
  const sent = [];
  const root = { nodeType: 1, tagName: "P", children: [], getAttribute: () => null,
    childNodes: [{ nodeType: 3, nodeValue: "Synthetic page" }] };
  const page = vm.createContext({
    crypto, URL, TextEncoder, performance: { now: () => now },
    location: new URL("https://example.com/page"),
    document: { readyState: "complete", title: "Example", addEventListener() {},
      querySelector() { reads++; return root; }, body: root },
    window: { addEventListener(name, fn) { if (name === "resume") resume = fn; } },
    MutationObserver: class { observe() {} disconnect() {} },
    setTimeout() {}, clearTimeout() {}, setInterval(fn) { tick = fn; }, clearInterval() {},
    chrome: { runtime: { id: "ext", onMessage: { addListener() {} }, sendMessage(msg, cb) {
      if (msg.kind === "hello") cb({ ok: true, livePatterns, consentVersion: 2, hostCapture: "permitted",
        capturePermitted: true, lease: { token: "t", generation: "g", freshnessMs: 10000 } });
      else sent.push(msg);
    } } },
  });
  for (const file of files) vm.runInContext(readExtFile(file), page, { filename: file });
  assert.equal(page.SolstoneNativeBrowser, undefined);
  tick();
  assert.equal(sent.find(msg => msg.kind === "skim").blocks[0].text, "Synthetic page");
  const before = reads;
  now = 10000;
  resume();
  assert.equal(reads, before);
  assert.equal(sent.filter(msg => msg.kind === "skim").length, 1);
});

test("tab query failure leaves version reinjection due for the next wake", async () => {
  const mock = createMockChrome();
  const patterns = ["*://example.com/*"];
  setGrants(mock, patterns);
  mock.storageData.cfg = { siteGrant: "live", fence: null };
  mock.storageData.grantWatch = { patterns, injectedVersion: "0.0.1" };
  mock.registeredScripts.set("cs-example.com", { id: "cs-example.com", matches: patterns, js: CONTENT_SCRIPT_FILES });
  mock.tabsList.splice(0, mock.tabsList.length, { id: 9, url: "https://example.com" });
  const query = mock.chrome.tabs.query;
  mock.chrome.tabs.query = (opts, cb) => cb ? query(opts, cb) : Promise.reject(Error("busy"));
  const injected = [];
  mock.chrome.scripting.executeScript = async args => injected.push(args.target.tabId);
  const { bg } = await bootPin(mock);
  assert.equal(mock.storageData.grantWatch.injectedVersion, "0.0.1");
  mock.chrome.tabs.query = query;
  await bg.beginRead();
  await bg.beginRead();
  assert.deepEqual(injected, [9]);
  assert.equal(mock.storageData.grantWatch.injectedVersion, MANIFEST.version);
});

test("a stalled leave-out closes existing tabs even when saving fails", async () => {
  for (const fallback of [false, true]) {
    const mock = createMockChrome();
    setGrants(mock, ["*://*/*"]);
    mock.tabsList.push({ id: 7, url: "https://bank.com" });
    mock.storageData.cfg = { siteGrant: "live", fence: null };
    const { bg, sandbox } = await bootPin(mock);
    const save = deferred(), entered = deferred();
    const deps = { runtimeId: mock.chrome.runtime.id, port: bg.port, syncSiteRegistrations: bg.syncSiteRegistrations,
      setCfg() { entered.resolve(); return save.promise; } };
    const pending = sandbox.SolstoneRouter.route(fallback
      ? { cmd: "removeGrantedOrigin", origin: "https://bank.com" }
      : { cmd: "setLeftOut", host: "bank.com", out: true }, pinExt(mock), deps);
    await entered.promise;
    const update = mock.sentTabMessages.findLast(({ msg }) => msg.kind === "leaseUpdate").msg;
    assert.equal(sandbox.SolstoneHosts.originGranted(update, "https://bank.com"), false);
    assert.equal(sandbox.SolstoneHosts.originGranted(update, "https://other.test"), true);
    assert.equal((await pinFrame(mock, "https://bank.com", { kind: "skim" })).error, "origin_not_granted");
    save.reject(Error("full"));
    assert.equal((await pending).error, "storage_error");
    assert.ok(mock.registeredScripts.get("cs-all-sites").excludeMatches.includes("*://*.bank.com/*"));
    assert.equal(sandbox.SolstoneHosts.originGranted(bg.port, "https://bank.com"), false);
  }
});

function stallCfg(mock) {
  const entered = deferred(), gate = deferred();
  const write = mock.chrome.storage.local.set;
  mock.chrome.storage.local.set = async patch => {
    if (patch.cfg) { entered.resolve(); await gate.promise; }
    return write(patch);
  };
  return { entered, gate };
}

test("a later leave-out supersedes a pending include of the same site", async () => {
  const mock = createMockChrome();
  mock.storageData.cfg = { siteGrant: "live", fence: null, excludedHosts: ["bank.com"] };
  const { bg, sandbox } = await bootPin(mock);
  const { entered, gate } = stallCfg(mock);
  const change = out => sandbox.SolstoneRouter.route({ cmd: "setLeftOut", host: "bank.com", out },
    pinExt(mock), { runtimeId: mock.chrome.runtime.id, port: bg.port, setCfg: bg.setCfg });
  const include = change(false);
  await entered.promise;
  const exclude = change(true);
  gate.resolve();
  assert.equal((await include).error, "superseded");
  assert.equal((await exclude).ok, true);
  assert.ok(bg.port.excludedHosts.includes("bank.com"));
  assert.ok(mock.storageData.cfg.excludedHosts.includes("bank.com"));
  assert.deepEqual(Array.from(bg.port.ruleQueue, rule => rule.out), [true]);
});

function bankFence(overrides = {}) {
  return { entries: ["https://bank.com"], exact: [], exactKnown: true, siteWide: [],
    declined: [], answered: false, sawMore: false, cleanAt: null, ...overrides };
}

test("a removal closes a fenced tab before storage and supersedes the earlier browser read", async () => {
  const mock = createMockChrome();
  const origins = ["*://*.bank.com/*"];
  setGrants(mock, origins);
  mock.tabsList.push({ id: 7, url: "https://bank.com" });
  mock.storageData.cfg = { siteGrant: "live", fence: bankFence() };
  const { bg, sandbox } = await bootPin(mock, { consent: true });
  assert.ok(sandbox.SolstoneHosts.originGranted(bg.port, "https://bank.com"));
  bg.port.fence.exactKnown = false;
  const older = deferred();
  const getAll = mock.chrome.permissions.getAll;
  mock.chrome.permissions.getAll = () => older.promise;
  const read = bg.beginRead();
  mock.chrome.permissions.getAll = getAll;
  const { entered, gate } = stallCfg(mock);
  setGrants(mock, ["*://*.other.test/*"]);
  const removal = mock.listeners.onRemovedPerm[0]({ origins });
  await entered.promise;
  older.resolve({ origins });
  assert.equal(await read, undefined);
  const last = mock.sentTabMessages.findLast(({ msg }) => msg.kind === "leaseUpdate").msg;
  assert.deepEqual(Array.from(last.livePatterns), []);
  assert.equal(bg.port.broadGrant, false);
  assert.equal((await pinFrame(mock, "https://bank.com", { kind: "skim" })).error, "origin_not_granted");
  gate.resolve();
  await removal;
  assert.deepEqual(Array.from(bg.port.livePatterns), ["*://*.other.test/*"]);
  assert.equal(bg.port.getStatus().gate.reason, "origin");
});

test("a mixed grant change withdraws before the fence save and adds only after it", async () => {
  const mock = createMockChrome();
  setGrants(mock, ["*://*/*"]);
  mock.storageData.cfg = { siteGrant: "live", fence: bankFence() };
  const { bg } = await bootPin(mock);
  const { entered, gate } = stallCfg(mock);
  const origins = ["*://bank.com/*"];
  setGrants(mock, origins);
  const read = bg.beginRead();
  await entered.promise;
  assert.deepEqual(Array.from(bg.port.livePatterns), []);
  assert.equal(bg.port.broadGrant, false);
  gate.resolve();
  await read;
  assert.deepEqual(Array.from(bg.port.livePatterns), origins);
});

async function fenceRestart(supersede) {
  const mock = createMockChrome();
  setGrants(mock, []);
  mock.storageData.cfg = { siteGrant: "live", fence: bankFence({ declined: ["bank.com"], cleanAt: 1000000 }) };
  const { bg, sandbox } = await bootPin(mock);
  bg.port.wallNow = () => 1060000;
  const { entered, gate } = stallCfg(mock);
  setGrants(mock, ["*://*.bank.com/*"]);
  const read = bg.beginRead();
  await entered.promise;
  const leaving = sandbox.SolstoneRouter.route({ cmd: "setLeftOut", host: "news.example", out: true },
    pinExt(mock), { runtimeId: mock.chrome.runtime.id, port: bg.port, setCfg: bg.setCfg });
  assert.ok(bg.port.excludedHosts.includes("news.example"));
  if (supersede) {
    mock.chrome.permissions.getAll = async () => { throw Error("unavailable"); };
    await bg.beginRead();
  }
  gate.resolve();
  await read;
  assert.equal((await leaving).ok, true);
  assert.equal(mock.storageData.cfg.fence, null);
  const restart = createMockChrome();
  restart.storageData.cfg = structuredClone(mock.storageData.cfg);
  setGrants(restart, ["*://*/*"]);
  const restarted = await bootPin(restart);
  assert.equal(restarted.sandbox.SolstoneHosts.originGranted(restarted.bg.port, "https://other.test"), true);
  for (const host of ["bank.com", "news.example"]) {
    assert.equal(restarted.sandbox.SolstoneHosts.originGranted(restarted.bg.port, "https://" + host), false);
    assert.equal((await pinHello(restarted.mock, "https://" + host)).error, "origin_not_granted");
  }
  assert.deepEqual(Array.from(bg.port.excludedHosts), ["bank.com", "news.example"]);
}

test("an automatic fence save keeps newer leave-outs across a restart", () => fenceRestart(false));
test("a failed newer read cannot lose a declined site across a restart", () => fenceRestart(true));

test("a failed automatic fence save keeps the fence until a successful retry", async () => {
  const mock = createMockChrome();
  setGrants(mock, []);
  mock.storageData.cfg = { siteGrant: "live", fence: bankFence({ declined: ["bank.com"], cleanAt: 1000000 }) };
  const { bg, sandbox } = await bootPin(mock);
  bg.port.wallNow = () => 1060000;
  setGrants(mock, ["*://*.bank.com/*"]);
  const write = mock.chrome.storage.local.set;
  mock.chrome.storage.local.set = async patch => {
    if (patch.cfg?.fence === null) throw Error("full");
    return write(patch);
  };
  await bg.beginRead();
  assert.ok(bg.port.fence);
  assert.ok(mock.storageData.cfg.fence);
  assert.equal(sandbox.SolstoneHosts.originGranted(bg.port, "https://bank.com"), false);
  mock.chrome.storage.local.set = write;
  await bg.beginRead();
  assert.equal(bg.port.fence, null);
  assert.equal(mock.storageData.cfg.fence, null);
  assert.deepEqual(Array.from(mock.storageData.cfg.excludedHosts), ["bank.com"]);
});

test("a read superseded while finding open tabs cannot return a revoked grant", async () => {
  const mock = createMockChrome();
  const origins = ["*://example.com/*"];
  setGrants(mock, origins);
  mock.storageData.cfg = { siteGrant: "live", fence: null };
  const query = mock.chrome.tabs.query;
  mock.chrome.tabs.query = (opts, cb) => cb ? query(opts, cb) : Promise.reject(Error("busy"));
  const { bg } = await bootPin(mock);
  const entered = deferred(), gate = deferred();
  mock.chrome.tabs.query = (opts, cb) => {
    if (cb) return query(opts, cb);
    entered.resolve();
    return gate.promise;
  };
  const older = bg.beginRead();
  await entered.promise;
  mock.chrome.tabs.query = query;
  setGrants(mock, []);
  await mock.listeners.onRemovedPerm[0]({ origins });
  gate.resolve([]);
  assert.deepEqual(Array.from(await older), []);
  assert.deepEqual(Array.from(bg.port.livePatterns), []);
});

test("the same grants in another order leave the open tabs alone", async () => {
  const mock = createMockChrome();
  const origins = ["*://example.com/*", "*://bank.com/*"];
  setGrants(mock, origins);
  mock.storageData.cfg = { siteGrant: "live", fence: null };
  const { bg } = await bootPin(mock);
  const query = mock.chrome.tabs.query;
  let calls = 0;
  mock.chrome.tabs.query = (...args) => { calls++; return query(...args); };
  setGrants(mock, origins.reverse());
  await bg.beginRead();
  assert.equal(calls, 0);
});
