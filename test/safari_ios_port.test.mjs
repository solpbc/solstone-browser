// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc
import assert from "node:assert/strict";
import test from "node:test";
import vm from "node:vm";
import { readFileSync } from "node:fs";
import { webcrypto } from "node:crypto";

function rig(sendNativeMessage) {
  let timers = 0;
  const context = vm.createContext({ navigator: { userAgent: "iPhone", platform: "iPhone" }, crypto: webcrypto,
    setInterval() { timers++; return 1; }, setTimeout() { timers++; return 1; } });
  for (const file of ["env.js", "safari_port.js", "safari_ios_port.js"]) {
    vm.runInContext(readFileSync(new URL(`../extension/lib/${file}`, import.meta.url), "utf8"), context);
  }
  const port = context.SolstoneSafariPort.connect({ sendNativeMessage }, "app.solstone.browser");
  return { port, tick: () => port.refresh(), timers: () => timers };
}

test("iOS serializes replies, coalesces refreshes and ignores replies after disconnect", async () => {
  const posted = [], received = [];
  let resolve;
  const r = rig((host, request) => {
    posted.push({ host, request });
    return new Promise(done => { resolve = done; });
  });
  r.port.onMessage.addListener(frame => received.push(frame));
  r.port.postMessage({ type: "hello" });
  await Promise.resolve();
  r.tick(); r.tick();
  assert.equal(posted.length, 1);
  assert.equal(posted[0].host, "app.solstone.browser");
  resolve({ v: 1, c: r.port.id, f: ["first", "second"] });
  await new Promise(done => setImmediate(done));
  assert.deepEqual(received, ["first", "second"]);
  r.tick();
  await Promise.resolve();
  r.port.disconnect();
  resolve({ v: 1, c: r.port.id, f: ["late"] });
  await new Promise(done => setImmediate(done));
  assert.deepEqual(received, ["first", "second"]);
});

test("iOS exchanges only when asked: no hello, batch or refresh means no message and no timer", async () => {
  const posted = [];
  const r = rig(async (_host, request) => { posted.push(request); return { v: 1, c: request.c, f: [] }; });
  await new Promise(done => setImmediate(done));
  assert.equal(posted.length, 0);
  assert.equal(r.timers(), 0);
  r.port.postMessage({ type: "hello" });
  await new Promise(done => setImmediate(done));
  assert.equal(posted.length, 1);
  assert.equal(r.timers(), 0);
  r.port.refresh();
  await new Promise(done => setImmediate(done));
  assert.equal(posted.length, 2);
  assert.equal(posted[1].f, undefined);
  r.port.disconnect();
  r.port.refresh();
  await new Promise(done => setImmediate(done));
  assert.equal(posted.length, 2);
});

test("iOS closes once when the native exchange fails or replies to another connection", async () => {
  const r = rig(async () => ({ v: 1, c: "other", f: ["wrong"] }));
  let closed = 0;
  r.port.onDisconnect.addListener(() => closed++);
  r.port.postMessage({ type: "hello" });
  await new Promise(done => setImmediate(done));
  assert.equal(closed, 1);
  assert.throws(() => r.port.postMessage({ type: "batch" }));
});

for (const [failure, exchange] of [
  ["rejection", async () => { throw Error("unavailable"); }],
  ["synchronous throw", () => { throw Error("unavailable"); }],
  ["unsupported version", async (_host, { c }) => ({ v: 2, c, f: ["invalid"] })],
  ["null reply", async () => null],
]) {
  test("iOS closes once without delivering frames on " + failure, async () => {
    const seen = [];
    const { port } = rig(exchange);
    port.onMessage.addListener(frame => seen.push(frame));
    port.onDisconnect.addListener(() => seen.push("end"));
    port.postMessage({ type: "hello" });
    port.postMessage({ type: "batch" });
    await new Promise(resolve => setImmediate(resolve));
    assert.deepEqual(seen, ["end"]);
    assert.throws(() => port.postMessage({}), /disconnected/);
  });
}

test("a desktop Safari keeps the dispatch port", () => {
  const context = vm.createContext({ navigator: { userAgent: "Macintosh", platform: "MacIntel", maxTouchPoints: 0 }, crypto: webcrypto });
  for (const file of ["env.js", "safari_port.js", "safari_ios_port.js"]) {
    vm.runInContext(readFileSync(new URL(`../extension/lib/${file}`, import.meta.url), "utf8"), context);
  }
  assert.equal(context.SolstoneSafariPort.ios, undefined);
});

function copyFor(navigator) {
  const context = vm.createContext({ navigator });
  for (const resource of ["catalog", "contracts", "index"]) vm.runInContext(readFileSync(new URL(`../extension/i18n/${resource}.js`, import.meta.url), "utf8"), context);
  vm.runInContext(readFileSync(new URL("../extension/lib/env.js", import.meta.url), "utf8"), context);
  vm.runInContext(readFileSync(new URL("../extension/lib/copy.js", import.meta.url), "utf8"), context);
  return context.SolstoneCopy;
}

test("on iPhone the words name the phone and say reading continues while the app is closed", () => {
  const phone = copyFor({ userAgent: "Mozilla/5.0 (iPhone; CPU iPhone OS 27_0 like Mac OS X)", platform: "iPhone" });
  assert.equal(phone.PLACE, "this iphone");
  assert.match(phone.DISCLOSURE_BODY, /solstone app on this iphone\./);
  assert.doesNotMatch(phone.DISCLOSURE_BODY, /this computer|unless you turn that off/);
  assert.match(phone.DISCLOSURE_BODY, /takes in nothing from private browsing/);
  assert.doesNotMatch(phone.DISCLOSURE_BODY, /pausing (Safari in )?the solstone app/);
  assert.match(phone.DISCLOSURE_BODY, /pause any time in the solstone extension\. pausing doesn't hold back/);
  const pad = copyFor({ userAgent: "Mozilla/5.0 (Macintosh)", platform: "MacIntel", maxTouchPoints: 5 });
  assert.equal(pad.PLACE, "this ipad");
  assert.notEqual(phone.accessCopy("safari").declined, pad.accessCopy("safari").declined);
  // Settings calls the row All Websites until a site has its own row, then Other Websites.
  for (const words of [phone, pad]) {
    assert.match(words.safariStopLine(), /All Websites \(or Other Websites\) to Ask/);
    assert.ok(words.accessCopy("safari").steps.some((step) => /All Websites \(or Other Websites\) to Allow/.test(step)));
  }
});

test("a computer keeps its words unchanged", () => {
  const mac = copyFor({ userAgent: "Mozilla/5.0 (Macintosh)", platform: "MacIntel", maxTouchPoints: 0 });
  assert.equal(mac.PLACE, "this computer");
  assert.match(mac.DISCLOSURE_BODY, /solstone app on this computer\. from there/);
  assert.match(mac.DISCLOSURE_BODY, /unless you turn that off in settings/);
});

test("iOS finishes async frames before closing and isolates failing listeners", async () => {
  const seen = [];
  const r = rig(async (_host, { c }) => ({ v: 1, c, f: ["first", "second"], closed: true }));
  let release;
  const blocked = new Promise(resolve => { release = resolve; });
  r.port.onMessage.addListener(() => { throw Error("listener"); });
  r.port.onMessage.addListener(() => Promise.reject(Error("rejected")));
  r.port.onMessage.addListener(async frame => {
    seen.push(frame);
    await blocked;
    seen.push(frame + " done");
  });
  r.port.onDisconnect.addListener(() => { throw Error("disconnect"); });
  r.port.onDisconnect.addListener(() => seen.push("end"));
  r.tick();
  await new Promise(resolve => setImmediate(resolve));
  assert.deepEqual(seen, ["first"]);
  release();
  await new Promise(resolve => setImmediate(resolve));
  assert.deepEqual(seen, ["first", "first done", "second", "second done", "end"]);
  assert.throws(() => r.port.postMessage({}));
});

test("synchronous iOS listeners and closure run in the same turn", async () => {
  const seen = [];
  const r = rig(async (_host, { c }) => ({ v: 1, c, f: ["a", "b"], closed: true }));
  r.port.onMessage.addListener(frame => {
    seen.push(frame);
    if (frame === "a") queueMicrotask(() => seen.push("after"));
  });
  r.port.onDisconnect.addListener(() => seen.push("end"));
  r.tick();
  await new Promise(resolve => setImmediate(resolve));
  assert.deepEqual(seen, ["a", "b", "end", "after"]);
});
