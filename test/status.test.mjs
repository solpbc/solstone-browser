// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";

await import(new URL("../extension/lib/env.js", import.meta.url));
await import(new URL("../extension/lib/copy.js", import.meta.url));
await import(new URL("../extension/lib/hosts.js", import.meta.url));
await import(new URL("../extension/lib/gate.js", import.meta.url));
await import(new URL("../extension/lib/status.js", import.meta.url));

const S = globalThis.SolstoneStatus;

function mockStatus(overrides = {}) {
  const status = Object.assign({
    inst: "00112233-4455-6677-8899-aabbccddeeff",
    captureEpoch: 1,
    everConnected: true,
    connected: true,
    handshake: "complete",
    brand: "chrome",
    platform: "mac",
    hostCapture: "permitted",
    hostDelivery: "delivered",
    hostFailure: null,
    custody: { full: false, stale: false },
    destinationGeneration: 1,
    lease: { token: "t", freshnessMs: 60000, receivedAt: 0 },
    connectionGeneration: 1,
    connectionToken: "token-1",
    behind: null,
    pressure: { active: false },
    openTabs: { known: false, openOrigins: null, anyGrantedTabOpen: null },
    registration: {},
    enqueue: {},
    siteRejection: null,
    lossNotice: null,
    drift: null,
    paused: false,
    consentVersion: 1,
    livePatterns: ["*://*.example.com/*"],
    fence: null,
    excludedHosts: [],
    appLeftOut: [],
    showPageIndicator: false,
    updateCheck: "no-update",
    capturePermitted: true,
    addSiteEligible: true,
    gate: { open: true },
    consentAccepted: true,
  }, overrides);
  if (!Object.hasOwn(overrides, "consentAccepted")) {
    status.consentAccepted = status.consentVersion === 1 || status.consentVersion === 2;
  }
  return status;
}

test("derive emits the exact status derivation shape", () => {
  const status = mockStatus();
  const derived = S.derive(status, { anyGrantedTabOpen: true });
  assert.ok(typeof derived === "object" && derived !== null);
  assert.equal(derived.kind, "on");
  assert.equal(derived.mark, "healthy");
  assert.equal(derived.badge, "");
  assert.equal(derived.headline, "on");
  assert.equal(derived.sub, "reaching your journal");
  assert.equal(derived.reason, "");
  assert.equal(derived.action, null);
  assert.deepEqual(derived.also, []);
  assert.equal(derived.connecting, null);
});

test("derive ladder covers all layer kinds and marks", () => {
  // Layer 0
  assert.equal(S.derive(null).kind, "unavailable");
  assert.equal(S.derive(null).mark, "error");
  assert.equal(S.derive(undefined).kind, "unavailable");

  // Layer 1
  assert.equal(S.derive(mockStatus({ behind: "extension" })).kind, "update-extension");
  assert.equal(S.derive(mockStatus({ behind: "extension" })).mark, "attention");
  assert.equal(S.derive(mockStatus({ behind: "extension", updateCheck: "update-available" })).action?.id, "update-now");

  assert.equal(S.derive(mockStatus({ behind: "app" })).kind, "update-app");
  assert.equal(S.derive(mockStatus({ behind: "app" })).mark, "attention");
  assert.equal(S.derive(mockStatus({ behind: "app" })).badge, "!");

  // Layer 2
  assert.equal(S.derive(mockStatus({ connected: false })).kind, "cant-reach-app");
  assert.equal(S.derive(mockStatus({ connected: false, everConnected: false })).mark, "paused");
  assert.equal(S.derive(mockStatus({ connected: false, everConnected: true })).mark, "offline");

  assert.equal(S.derive(mockStatus({ handshake: "pending" })).kind, "connecting");
  assert.equal(S.derive(mockStatus({ handshake: "pending" })).mark, "connecting");
  assert.equal(S.derive(mockStatus({ handshake: "pending" })).connecting, "handshake");

  // Layer 2 handshake connecting does NOT fire when custody.full === true
  assert.notEqual(S.derive(mockStatus({ capturePermitted: false, custody: { full: true } })).kind, "connecting");

  // Layer 3
  assert.equal(S.derive(mockStatus({ hostCapture: "not_paired" })).kind, "not-paired");
  assert.equal(S.derive(mockStatus({ hostCapture: "not_paired" })).mark, "paused");

  assert.equal(S.derive(mockStatus({ consentVersion: 0 })).kind, "consent-needed");
  assert.equal(S.derive(mockStatus({ consentVersion: 0 })).mark, "paused");

  assert.equal(S.derive(mockStatus({ hostCapture: "paused" })).kind, "app-paused");
  assert.equal(S.derive(mockStatus({ hostCapture: "paused" })).mark, "paused");

  assert.equal(S.derive(mockStatus({ hostCapture: "intake_off", hostFailure: null })).kind, "intake-off");
  assert.equal(S.derive(mockStatus({ hostCapture: "intake_off", hostFailure: null })).mark, "paused");

  assert.equal(S.derive(mockStatus({ paused: true })).kind, "paused-here");
  assert.equal(S.derive(mockStatus({ paused: true })).mark, "paused");

  assert.equal(S.derive(mockStatus({ livePatterns: [] })).kind, "no-sites");
  assert.equal(S.derive(mockStatus({ livePatterns: [] })).mark, "paused");

  // Layer 4
  assert.equal(S.derive(mockStatus({ custody: { full: true } })).kind, "app-store-full");
  assert.equal(S.derive(mockStatus({ custody: { full: true } })).mark, "offline");

  const lostAndHeld = S.derive(mockStatus({ hostCapture: "intake_off", hostFailure: "unaccepted_lost" }));
  assert.equal(lostAndHeld.kind, "lost-and-held");
  assert.equal(lostAndHeld.mark, "attention");
  assert.equal(lostAndHeld.badge, "!");
  assert.equal(lostAndHeld.action, null);
  assert.notEqual(S.derive(mockStatus({ hostCapture: "permitted", hostFailure: null })).kind, "lost-and-held");

  assert.equal(S.derive(mockStatus({ hostCapture: "intake_off", hostFailure: "resource_exhausted" })).kind, "intake-held");
  assert.equal(S.derive(mockStatus({ hostCapture: "intake_off", hostFailure: "resource_exhausted" })).mark, "offline");

  assert.equal(S.derive(mockStatus({ pressure: { active: true } })).kind, "pressure-here");
  assert.equal(S.derive(mockStatus({ pressure: { active: true } })).mark, "offline");

  // Layer 5
  assert.equal(S.derive(mockStatus({ lossNotice: { seq: 1, count: 2 } })).kind, "dropped");
  assert.equal(S.derive(mockStatus({ lossNotice: { seq: 1, count: 2 } })).mark, "attention");
  assert.equal(S.derive(mockStatus({ lossNotice: { seq: 1, count: 2 } })).badge, "!");

  assert.equal(S.derive(mockStatus({ custody: { stale: true, full: false } })).kind, "waiting-over-a-week");
  assert.equal(S.derive(mockStatus({ custody: { stale: true, full: false } })).mark, "attention");
  assert.equal(S.derive(mockStatus({ custody: { stale: true, full: false } })).badge, "!");


  assert.equal(S.derive(mockStatus({ registration: { "https://example.com": "failed" } })).kind, "site-error");
  assert.equal(S.derive(mockStatus({ registration: { "https://example.com": "failed" } })).mark, "attention");
  assert.equal(S.derive(mockStatus({ registration: { "https://example.com": "failed" } })).badge, "!");

  // Layer 6
  assert.equal(S.derive(mockStatus({ hostDelivery: "failed" })).kind, "delivery-failed");
  assert.equal(S.derive(mockStatus({ hostDelivery: "failed" })).mark, "offline");

  // Layer 7
  assert.equal(S.derive(mockStatus({ hostDelivery: "unknown" })).kind, "connecting");
  assert.equal(S.derive(mockStatus({ hostDelivery: "unknown" })).mark, "connecting");
  assert.equal(S.derive(mockStatus({ hostDelivery: "unknown" })).connecting, "delivery");

  assert.equal(S.derive(mockStatus(), { anyGrantedTabOpen: false }).kind, "idle");
  assert.equal(S.derive(mockStatus(), { anyGrantedTabOpen: false }).mark, "healthy");

  const unknownTabs = S.derive(mockStatus());
  assert.equal(unknownTabs.kind, "on");
  assert.notEqual(unknownTabs.kind, "idle");
  assert.equal(unknownTabs.reason, "");
  assert.equal(S.welcomeHold(mockStatus({
    capturePermitted: false,
    lease: {token:"t", freshnessMs:0, receivedAt:0},
  })).met, false);
  assert.equal(S.welcomeHold(mockStatus({connected:false})).met, false);
  assert.equal(S.welcomeHold(mockStatus({hostCapture:"unavailable"})).met, false);

  assert.equal(S.derive(mockStatus(), { anyGrantedTabOpen: true }).kind, "on");
  assert.equal(S.derive(mockStatus(), { anyGrantedTabOpen: true }).mark, "healthy");
  assert.equal(S.derive(mockStatus({ hostDelivery: "kept_locally" }), { anyGrantedTabOpen: true }).sub, "kept on this computer, waiting to go into your journal");
  assert.equal(S.derive(mockStatus({ hostDelivery: "idle" }), { anyGrantedTabOpen: true }).sub, "nothing waiting to go into your journal");
  assert.equal(S.derive(mockStatus({ hostDelivery: "delivered", hostFailure: "something" }), { anyGrantedTabOpen: true }).sub, "the last pages reached your journal");
});

test("iconState produces valid prefix and badge across six marks", () => {
  const marks = ["healthy", "paused", "attention", "offline", "error", "connecting"];
  const prefixMap = {
    healthy: "icon",
    paused: "icon-paused-",
    attention: "icon-attention-",
    offline: "icon-offline-",
    error: "icon-error-",
    connecting: "icon-connecting-",
  };

  for (const mark of marks) {
    let status;
    if (mark === "healthy") status = mockStatus();
    else if (mark === "paused") status = mockStatus({ paused: true });
    else if (mark === "attention") status = mockStatus({ behind: "extension" });
    else if (mark === "offline") status = mockStatus({ hostDelivery: "failed" });
    else if (mark === "error") status = null;
    else if (mark === "connecting") status = mockStatus({ handshake: "pending" });

    const icon = S.iconState(status, { anyGrantedTabOpen: true });
    assert.equal(icon.prefix, prefixMap[mark]);
    for (const size of [16, 48, 128]) {
      assert.equal(
        fs.existsSync(new URL(`../extension/icons/${icon.prefix}${size}.png`, import.meta.url)),
        true,
        `${icon.prefix}${size}.png must exist`,
      );
    }
  }
});

test("derive enforces precedence order across all 8 layers", () => {
  // Layer 1 > Layer 2
  const skewOverCantReach = S.derive(mockStatus({ behind: "extension", connected: false }));
  assert.equal(skewOverCantReach.kind, "update-extension");
  assert.ok(skewOverCantReach.also.some((a) => a.kind === "cant-reach-app"));

  // Layer 2 > Layer 3
  const cantReachOverPaused = S.derive(mockStatus({ connected: false, paused: true }));
  assert.equal(cantReachOverPaused.kind, "cant-reach-app");
  assert.ok(cantReachOverPaused.also.some((a) => a.kind === "paused-here"));

  // Layer 3 > Layer 4
  const pausedOverStoreFull = S.derive(mockStatus({ paused: true, custody: { full: true } }));
  assert.equal(pausedOverStoreFull.kind, "paused-here");
  assert.ok(pausedOverStoreFull.also.some((a) => a.kind === "app-store-full"));

  // Layer 4 > Layer 5
  const storeFullOverDropped = S.derive(mockStatus({ custody: { full: true }, lossNotice: { seq: 1, count: 1 } }));
  assert.equal(storeFullOverDropped.kind, "app-store-full");
  assert.ok(storeFullOverDropped.also.some((a) => a.kind === "dropped"));

  // Layer 5 > Layer 6
  const droppedOverDeliveryFailed = S.derive(mockStatus({ lossNotice: { seq: 1, count: 1 }, hostDelivery: "failed" }));
  assert.equal(droppedOverDeliveryFailed.kind, "dropped");
  assert.ok(droppedOverDeliveryFailed.also.some((a) => a.kind === "delivery-failed"));

  // Layer 6 > Layer 7
  const deliveryFailedOverOn = S.derive(mockStatus({ hostDelivery: "failed" }), { anyGrantedTabOpen: true });
  assert.equal(deliveryFailedOverOn.kind, "delivery-failed");
  // 'on' is never in also
  assert.equal(deliveryFailedOverOn.also.some((a) => a.kind === "on"), false);
});

test("siteRow uses exact origin, authority precedence, and unknown tabs", () => {
  const origin = "https://example.com";
  const open = { known: true, openOrigins: [origin], anyGrantedTabOpen: true };

  const browserDenied = S.siteRow(origin, mockStatus({ faults: { [origin]: "denied" } }));
  assert.equal(browserDenied.kind, "denied-by-browser");
  assert.equal(browserDenied.action, null);

  assert.equal(S.siteRow(origin, mockStatus({ paused: true })).kind, "paused");

  assert.equal(S.siteRow(origin, mockStatus({
    registration: { [origin]: "reload" }, openTabs: open,
  })).kind, "reload-tab");

  assert.equal(S.siteRow(origin, mockStatus({
    openTabs: { known: true, openOrigins: [], anyGrantedTabOpen: false },
  })).kind, "added-idle");

  assert.equal(S.siteRow(origin, mockStatus({ hostCapture: "intake_off", openTabs: open })).kind, "not-taken-in");

  assert.equal(S.siteRow(origin, mockStatus({ openTabs: open })).kind, "on-now");

  assert.equal(S.siteRow(origin, mockStatus()).kind, "added");
  assert.equal(S.siteRow("https://other.example", mockStatus({ openTabs: open })).kind, "not-taken-in");
  assert.equal(S.siteRow(origin, mockStatus({
    registration: { [origin]: "failed" },
  })).kind, "error");
});

test("projectOpenTabs distinguishes unknown, empty, and exact granted origins", () => {
  assert.deepEqual(S.projectOpenTabs(null), { known: false, openOrigins: null, anyGrantedTabOpen: null });
  assert.deepEqual(S.projectOpenTabs("not tabs"), { known: false, openOrigins: null, anyGrantedTabOpen: null });
  assert.deepEqual(S.projectOpenTabs([]), { known: true, openOrigins: [], anyGrantedTabOpen: false });
  assert.deepEqual(S.projectOpenTabs([
    { url: "https://example.com/a" }, { url: "https://example.com/b" },
    { url: "http://example.com/" }, { url: "ftp://example.com/file" },
  ], { livePatterns: ["*://*.example.com/*"] }), {
    known: true,
    openOrigins: ["http://example.com", "https://example.com"],
    anyGrantedTabOpen: true,
  });
  assert.deepEqual(S.projectOpenTabs([{url:"https://unrelated.example/"}], {
    livePatterns: ["*://*.example.com/*"],
  }), {
    known:true,
    openOrigins:["https://unrelated.example"],
    anyGrantedTabOpen:false,
  });
});

test("welcomeHold selects only the specified blockers from derive items", () => {
  assert.equal(S.welcomeHold(mockStatus({ consentVersion: 0, livePatterns: [] })).met, true);
  assert.equal(S.welcomeHold(mockStatus({ hostCapture: "not_paired" })).heading, "the solstone app isn't paired yet");
  assert.equal(S.welcomeHold(mockStatus({ hostCapture: "intake_off" })).heading, "browser pages are off in the solstone app");
  assert.equal(S.welcomeHold(mockStatus({ custody: { full: false, stale: true } })).met, true);
  assert.equal(S.welcomeHold(mockStatus({ custody: { full: true, stale: false } })).met, false);
  assert.equal(S.welcomeHold(mockStatus({ hostCapture: "unavailable" })).met, false);
  assert.equal(S.derive(new Proxy({}, { get() { throw new Error("fixture"); } })).kind, "unavailable");
});

test("a private tab on an added site never counts as open", () => {
  const livePatterns = ["*://*.example.com/*"];
  const projected = S.projectOpenTabs([{ url: "https://example.com/a", incognito: true }], { livePatterns });
  assert.deepEqual(projected, { known: true, openOrigins: [], anyGrantedTabOpen: false });
  const normal = S.projectOpenTabs([{ url: "https://example.com/a", incognito: false }], { livePatterns });
  assert.equal(normal.anyGrantedTabOpen, true);
});

test("Safari's manual update points to the solstone app, not Firefox", () => {
  const item = S.derive({ brand: "safari", behind: "extension", updateCheck: "manual" }).items[0];
  assert.equal(item.kind, "update-extension");
  assert.match(item.reason, /update the solstone app/);
  assert.doesNotMatch(item.reason, /Firefox/);
});

test("all-sites site rows never offer a per-site grant", () => {
  const all = (over = {}) => mockStatus(Object.assign({
    broadGrant: true,
    livePatterns: ["*://*/*"],
    fence: null,
    excludedHosts: ["left.example"],
    faults: { "https://denied.example": "denied" },
    openTabs: { known: true, openOrigins: ["https://news.example"], anyGrantedTabOpen: true },
  }, over));
  assert.equal(S.siteRow("https://news.example", all()).kind, "on-now");
  assert.equal(S.siteRow("https://quiet.example", all()).kind, "included");
  assert.equal(S.siteRow("https://left.example", all()).kind, "excluded");
  assert.equal(S.siteRow("https://denied.example", all()).kind, "denied-by-browser");
  assert.equal(S.siteRow("https://news.example", all({ paused: true })).kind, "paused");
  assert.equal(S.siteRow("https://news.example", all({ capturePermitted: false })).kind, "not-taken-in");
  assert.equal(S.siteRow("https://news.example", all({ sitePolicyPending: true })).kind, "not-taken-in");
  assert.equal(S.siteRow("https://news.example", all({ allSitesRegistration: "failed" })).kind, "not-taken-in");
  for (const over of [{}, { capturePermitted: false }, { paused: true }]) {
    for (const origin of ["https://news.example", "https://denied.example", "https://left.example"]) {
      assert.equal(S.siteRow(origin, all(over)).action, null);
    }
  }
});

test("broad registration failure offers retry", () => {
  const failed = S.derive(mockStatus({ broadGrant: true, fence: null, livePatterns: ["*://*/*"], allSitesRegistration: "failed" }));
  assert.equal(failed.kind, "all-sites-registration");
  assert.equal(failed.action.id, "retry-all-sites");
});

test("an installed app that isn't open is opened, never downloaded again", () => {
  const C = globalThis.SolstoneCopy;
  const fresh = mockStatus({ everConnected: false, connected: false, hostCapture: null });
  const unknown = S.derive(fresh);
  assert.equal(unknown.kind, "cant-reach-app");
  assert.equal(unknown.action.id, "get-app");
  for (const patch of [{ appAnswered: true }, { brand: "safari" }]) {
    const derived = S.derive({ ...fresh, ...patch });
    assert.equal(derived.kind, "cant-reach-app");
    assert.equal(derived.mark, "paused");
    assert.equal(derived.reason, "the solstone app on this computer isn't answering. open it to go on.");
    assert.equal(derived.action, null);
    assert.equal(S.welcomeHold({ ...fresh, ...patch }).body, C.STEP1_OPEN_APP_BODY);
    assert.equal(S.welcomeHold({ ...fresh, ...patch }).action, null);
  }
});

test("on Linux a lost app names its next step", () => {
  const derived = S.derive(mockStatus({ platform: "linux", connected: false, hostCapture: null }));
  assert.equal(derived.kind, "cant-reach-app");
  assert.equal(derived.reason, globalThis.SolstoneCopy.linuxCantReachAppReason());
});

test("a site's error row never shows an internal code", () => {
  const row = S.siteRow("https://a.example", mockStatus({ consentVersion: 1, livePatterns: ["*://*.a.example/*"],
    registration: { "https://a.example": "failed" } }));
  assert.equal(row.kind, "error");
  assert.equal(row.label, "couldn't start on this site. remove it and add it again.");
});

test("an enqueue error under every site is a row", () => {
  const status = mockStatus({
    broadGrant: true,
    fence: null,
    livePatterns: ["*://*/*"],
    enqueue: { "https://bank.com": "enqueue_failed" },
    excludedHosts: ["left.example"],
    faults: { "https://denied.example": "denied" },
  });
  const row = S.siteRow("https://bank.com", status);
  assert.equal(row.kind, "error");
  assert.notEqual(row.label, "enqueue_failed");
  assert.ok(S.derive(status).items.some((item) => item.kind === "site-error"));
  assert.equal(S.siteRow("https://left.example", status).kind, "excluded");
  assert.equal(S.siteRow("https://denied.example", status).kind, "denied-by-browser");
  const turningOn = S.derive(mockStatus({
    broadGrant: true, fence: null, livePatterns: ["*://*/*"], allSitesRegistration: "failed",
  }));
  assert.equal(turningOn.kind, "all-sites-registration");
  assert.equal(turningOn.reason, globalThis.SolstoneCopy.accessCopy("chrome").failedBody);
});

test("an app pause while reading stays open does not use the paused presentation", () => {
  const open = mockStatus({ appReportedPaused: true, hostCapture: "permitted", capturePermitted: true,
    hostDelivery: "delivered", openTabs: { known: true, openOrigins: ["https://example.com"], anyGrantedTabOpen: true } });
  const derived = S.derive(open, { anyGrantedTabOpen: true });
  assert.equal(derived.kind, "on");
  assert.equal(derived.headline, "on");
  assert.equal(derived.mark, "healthy");
  assert.equal(typeof derived.appPausedNote, "string");
  assert.ok(derived.appPausedNote.length > 0);
  assert.notEqual(derived.appPausedNote, derived.headline);
  const icon = S.iconState(open, { anyGrantedTabOpen: true });
  assert.equal(icon.prefix, "icon");
  assert.equal(icon.title.includes(derived.appPausedNote), false);
  assert.equal(S.siteRow("https://example.com", open).label, "on now");
  assert.equal(S.welcomeHold(open).heading.includes("it's paused right now"), false);

  const delivering = mockStatus({ appReportedPaused: true, hostDelivery: null });
  const delivery = S.derive(delivering, { anyGrantedTabOpen: true });
  assert.equal(delivery.kind, "connecting");
  assert.equal(delivery.connecting, "delivery");
  assert.equal(delivery.headline, "on");
  assert.ok(delivery.appPausedNote.length > 0);
  assert.equal(S.iconState(delivering, { anyGrantedTabOpen: true }).prefix, "icon-connecting-");
  assert.equal(S.iconState(delivering, { anyGrantedTabOpen: true }).title.includes(delivery.appPausedNote), false);

  const pausedHere = mockStatus({ hostCapture: "paused", appReportedPaused: false, capturePermitted: false });
  assert.equal(S.derive(pausedHere).kind, "app-paused");
  assert.equal(S.derive(pausedHere).headline, "the solstone app is paused");
  assert.equal(S.iconState(pausedHere).prefix, "icon-paused-");
  assert.equal(S.siteRow("https://example.com", pausedHere).label, "paused");
  assert.equal(S.welcomeHold(pausedHere).heading.includes("it's paused right now"), true);
});

test("a reported app pause still yields each closed cause", () => {
  const cases = [
    [mockStatus({ appReportedPaused: true, hostCapture: "permitted", capturePermitted: false, custody: { full: true, stale: false } }),
      "app-store-full", "no room for more right now"],
    [mockStatus({ appReportedPaused: true, hostCapture: "permitted", capturePermitted: false, custody: { full: false, stale: false }, lease: null }),
      "connecting", "connecting to the solstone app"],
    [mockStatus({ appReportedPaused: true, hostCapture: "permitted", capturePermitted: true, pressure: { active: true } }),
      "pressure-here", "no room for more right now"],
    [mockStatus({ hostCapture: "intake_off", hostFailure: null, capturePermitted: false }),
      "intake-off", "browser pages are off in the solstone app"],
    [mockStatus({ hostCapture: "not_paired", capturePermitted: false }),
      "not-paired", "the solstone app isn't paired yet"],
    [mockStatus({ paused: true, appReportedPaused: true, hostCapture: "permitted", capturePermitted: true }),
      "paused-here", "paused in this browser"],
  ];
  for (const [status, kind, headline] of cases) {
    const derived = S.derive(status, { anyGrantedTabOpen: true });
    assert.equal(derived.kind, kind);
    assert.equal(derived.headline, headline);
    assert.equal(derived.appPausedNote, "");
    assert.notEqual(derived.kind, "on");
    assert.notEqual(derived.headline, "the solstone app is paused");
    assert.notEqual(derived.headline, "status unavailable");
  }
});

test("siteRow: site-wide entry with open tab is on-now, not not-taken-in", () => {
  const status = mockStatus({
    fence: {
      entries: ["https://measure.test"],
      siteWide: ["https://measure.test"],
      exact: [],
      exactKnown: true,
    },
    livePatterns: ["*://*.measure.test/*"],
    openTabs: { known: true, openOrigins: ["http://measure.test:8766"] },
    capturePermitted: true,
    lease: { token: "t", freshnessMs: 10000, receivedAt: 100 },
    consentVersion: 1,
    hostCapture: "permitted",
  });
  const row = S.siteRow("https://measure.test", status);
  assert.equal(row.kind, "on-now");
  assert.equal(row.label, "on now");
});

test("agreement page: derive kind on follows consentAccepted", () => {
  const status = mockStatus({
    consentVersion: 2,
    consentAccepted: true,
    hostDelivery: "delivered",
    openTabs: { known: true, openOrigins: ["https://example.com"], anyGrantedTabOpen: true },
  });
  assert.equal(S.derive(status, { anyGrantedTabOpen: true }).kind, "on");
});

test("agreement page: consent-needed follows consentAccepted", () => {
  const status = mockStatus({ consentVersion: 2, consentAccepted: false });
  assert.equal(S.derive(status).kind, "consent-needed");
});

test("agreement page: siteRow opens the gate from consentAccepted", () => {
  const status = mockStatus({
    consentVersion: 2,
    consentAccepted: true,
    fence: null,
    livePatterns: ["*://*.example.com/*"],
    openTabs: { known: true, openOrigins: ["https://example.com"], anyGrantedTabOpen: true },
  });
  assert.equal(S.siteRow("https://example.com", status).kind, "on-now");
});


test("saved sites need a covering browser grant for healthy status", () => {
  const fence = { entries: ["https://mail.example.com"] };
  for (const livePatterns of [[], ["*://other.test/*"], ["http://mail.example.com/*"]]) {
    const result = S.derive(mockStatus({ fence, livePatterns }));
    assert.equal(result.kind, "fenced-not-granted");
    assert.equal(result.mark, "paused");
  }
  assert.equal(S.derive(mockStatus({ fence, excludedHosts: ["example.com"] })).mark, "healthy");
  const adopted = { ...fence, siteWide: fence.entries };
  assert.equal(S.derive(mockStatus({ fence: adopted, livePatterns: ["*://*/*"] })).kind, "fenced-not-granted");
});

test("full app storage takes precedence over an intake switch or delivery failure", () => {
  for (const hostFailure of ["relay_unavailable", "journal_rejected", null]) {
    const status = mockStatus({ hostCapture: "intake_off", capturePermitted: false, hostFailure,
      custody: { full: true, stale: false } });
    const full = S.derive(status);
    assert.equal(full.kind, "app-store-full");
    assert.ok(!full.also.some(item => item.kind === "intake-off"));
    assert.equal(S.derive({ ...status, custody: { full: false } }).kind, "intake-off");
    assert.equal(S.derive({ ...status, hostFailure: "local_io" }).kind, "intake-held");
  }
});

test("app pause selects device-specific guidance", () => {
  const copy = globalThis.SolstoneCopy;
  const { t } = globalThis.SolstoneI18n;
  try {
    for (const surface of ["mobile", "desktop"]) {
      globalThis.SolstoneCopy = { ...copy, MOBILE: surface === "mobile" };
      const result = S.derive(mockStatus({ brand: "safari", hostCapture: "paused", capturePermitted: false }));
      assert.equal(result.kind, "app-paused");
      assert.equal(result.headline, t("browser.status.apppausedheadline", { surface }));
      assert.equal(result.reason, t("browser.status.apppausedreason", { surface }));
    }
  } finally { globalThis.SolstoneCopy = copy; }
});
