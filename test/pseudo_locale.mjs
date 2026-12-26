// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc
//
// Dev/test-only pseudo-locale render and raw-value sweep for popup.html and
// options.html. Transforms en-US Fluent template text nodes into bracketed,
// vowel-expanded strings BEFORE placeholder interpolation, leaving production
// catalog bytes and snapshots untouched.

import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { chromium } from "playwright";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const { version } = JSON.parse(fs.readFileSync(path.join(root, "package.json"), "utf8"));
const popupUrl = pathToFileURL(path.join(root, "extension", "popup.html")).href;
const optionsUrl = pathToFileURL(path.join(root, "extension", "options.html")).href;
const catalogPath = path.join(root, "extension", "i18n", "catalog.js");
const catalogSource = fs.readFileSync(catalogPath, "utf8");

function parseArgs(argv) {
  let outputDir = path.join(os.tmpdir(), "solstone-browser-pseudo-locale");
  let screenshots = true;
  let strict = false;
  for (let i = 0; i < argv.length; i += 1) {
    if ((argv[i] === "--output" || argv[i] === "-o") && i + 1 < argv.length) {
      outputDir = path.resolve(argv[i + 1]);
      i += 1;
    } else if (argv[i] === "--no-screenshots") {
      screenshots = false;
    } else if (argv[i] === "--strict") {
      strict = true;
    } else if (argv[i] === "--help" || argv[i] === "-h") {
      console.log("usage: node test/pseudo_locale.mjs [--output DIR] [--no-screenshots] [--strict]");
      process.exit(0);
    } else {
      throw new Error(`Unknown argument: ${argv[i]}`);
    }
  }
  return { outputDir, screenshots, strict };
}

// Wrap static Fluent template TextElements in bracketed, vowel-expanded form
// before Fluent interpolates placeholders, protected slots, or NUMBER().
// Fixed brand marks stay spelled verbatim inside brackets.
const HOOK_SOURCE = catalogSource.replace(
  "const resource = new FluentResource(ftlSource);",
  `const resource = new FluentResource(ftlSource);
    if (locale === "en-US") {
      const FIXED_MARKS = /\\b(sol pbc|solstone\\.me|solstone|vit)\\b/g;
      const VOWELS = { a: "áá", e: "éé", i: "íí", o: "óó", u: "úú", A: "ÁÁ", E: "ÉÉ", I: "ÍÍ", O: "ÓÓ", U: "ÚÚ" };
      const expandProse = (text) => {
        let out = "";
        let last = 0;
        for (const m of text.matchAll(FIXED_MARKS)) {
          out += text.slice(last, m.index).replace(/[aeiouAEIOU]/g, (ch) => VOWELS[ch]);
          out += m[0];
          last = m.index + m[0].length;
        }
        out += text.slice(last).replace(/[aeiouAEIOU]/g, (ch) => VOWELS[ch]);
        return out;
      };
      const wrapTemplateText = (str) => {
        return str.split("\\n").map((line) => {
          const m = /^(\\s*-\\s+|\\s*)([\\s\\S]*?)(\\s*)$/.exec(line);
          if (!m || !m[2]) return line;
          return m[1] + "⟦" + expandProse(m[2]) + "⟧" + m[3];
        }).join("\\n");
      };
      const walkPattern = (value) => {
        if (typeof value === "string") return wrapTemplateText(value);
        if (!Array.isArray(value)) return value;
        for (let i = 0; i < value.length; i += 1) {
          const el = value[i];
          if (typeof el === "string") {
            value[i] = wrapTemplateText(el);
          } else if (el && typeof el === "object" && el.type === "select" && Array.isArray(el.variants)) {
            for (const variant of el.variants) {
              variant.value = walkPattern(variant.value);
            }
          }
        }
        return value;
      };
      for (const entry of resource.body) {
        entry.value = walkPattern(entry.value);
        if (entry.attributes && typeof entry.attributes === "object") {
          for (const [k, attr] of Object.entries(entry.attributes)) {
            entry.attributes[k] = walkPattern(attr);
          }
        }
      }
    }`
);

if (HOOK_SOURCE === catalogSource) {
  throw new Error("Could not instrument extension/i18n/catalog.js: FluentResource hook site missing");
}

function baseState(overrides = {}) {
  const state = {
    ok: true,
    inst: "00112233-4455-6677-8899-aabbccddeeff",
    captureEpoch: 1,
    connectionGeneration: 1,
    connectionToken: "token-1",
    everConnected: true,
    appAnswered: true,
    connected: true,
    handshake: "ready",
    brand: "chrome",
    platform: "mac",
    agreementRules: "chrome",
    hostCapture: "permitted",
    hostDelivery: "delivered",
    hostFailure: null,
    custody: { full: false, stale: false },
    lease: { token: "lease-1", generation: "dest-1", freshnessMs: 60000, receivedAt: Date.now(), standing: true },
    behind: null,
    pressure: { active: false },
    openTabs: { known: true, openOrigins: ["https://mail.example"], anyGrantedTabOpen: true },
    truncationByOrigin: {},
    registration: {},
    enqueue: {},
    siteErrors: { registration: {}, enqueue: {} },
    lossNotice: null,
    paused: false,
    pauseWithApp: true,
    appReportedPaused: false,
    clearedNotice: false,
    consentVersion: 2,
    consentAccepted: true,
    firstRunAnswered: true,
    versionOneFence: false,
    livePatterns: ["*://*.mail.example/*"],
    fence: null,
    broadGrant: false,
    faults: {},
    excludedHosts: [],
    appLeftOut: [],
    appLeftOutRaw: [],
    leftOutCapable: true,
    desktop: null,
    allSitesRegistration: "ready",
    sitePolicyPending: false,
    permissionsUnavailable: false,
    updateCheck: "no-update",
    capturePermitted: true,
    addSiteEligible: true,
    about: {
      protocol_version: 1,
      os: "macos",
      os_version: "26.5",
      arch: "arm64",
      journal_line: "journal 2.0.100 · macos 26.5 · arm64",
      journal_current: true,
      journal_seen_at_epoch_secs: Math.floor(Date.now() / 1000) - 60,
    },
  };
  return Object.assign(state, overrides);
}

const DESKTOP_UA = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36";
const MOBILE_UA = "Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1";

const POPUP_SCENARIOS = [
  {
    name: "popup-on-delivered",
    expectSelectorPresent: '#verdict[role="status"]',
    state: baseState(),
    tab: { id: 1, url: "https://mail.example/inbox" },
    openDetails: [".about-details"],
    expectPageOkClass: true,
  },
  {
    name: "popup-on-kept-locally-app-paused",
    state: baseState({
      hostDelivery: "kept_locally",
      appReportedPaused: true,
      about: {
        protocol_version: 1,
        os: "macos",
        os_version: "26.5",
        arch: "arm64",
        journal_line: "journal 2.0.100 · linux 6.8 · x86_64",
        journal_current: false,
        journal_seen_at_epoch_secs: Math.floor(Date.now() / 1000) - 172800,
      },
    }),
    tab: { id: 1, url: "https://mail.example/inbox" },
    openDetails: [".about-details"],
    expectPageOkClass: true,
  },
  {
    name: "popup-on-delivered-with-failure",
    state: baseState({ hostDelivery: "delivered", hostFailure: "relay_unavailable" }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-on-idle",
    state: baseState({
      hostDelivery: "idle",
      openTabs: { known: true, openOrigins: [], anyGrantedTabOpen: false },
    }),
    tab: { id: 2, url: "https://news.example/story" },
  },
  {
    name: "popup-delivery-unknown",
    state: baseState({ hostDelivery: "unknown" }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-about-journal-unknown",
    state: baseState({
      about: {
        protocol_version: 1,
        os: "linux",
        os_version: "24.04",
        arch: "x86_64",
        journal_line: "journal unknown",
        journal_current: false,
        journal_seen_at_epoch_secs: null,
      },
    }),
    tab: { id: 1, url: "https://mail.example/inbox" },
    openDetails: [".about-details"],
  },
  {
    name: "popup-unavailable",
    state: { ok: false, error: "worker state unavailable" },
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-empty-state-response",
    state: null,
    tab: { id: 1, url: "https://mail.example/inbox" },
    expectTextContains: { selector: "#verdictHeadline", pattern: "úúnááv" },
  },
  {
    name: "popup-remove-error",
    state: baseState(),
    tab: { id: 1, url: "https://mail.example/inbox" },
    cmdResponses: { removeGrantedOrigin: { ok: false, error: "storage_error" } },
    clickSelector: "#pageSiteAction",
    expectTextIn: "#actionMessage",
  },
  {
    name: "popup-connecting-handshake",
    state: baseState({ handshake: "pending", hostCapture: null, hostDelivery: null, capturePermitted: false, lease: null }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-cant-reach-fresh",
    state: baseState({ connected: false, handshake: "closed", everConnected: false, appAnswered: false, hostCapture: null, hostDelivery: null, capturePermitted: false, lease: null }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-cant-reach-installed",
    state: baseState({ connected: false, handshake: "closed", everConnected: false, appAnswered: true, hostCapture: null, hostDelivery: null, capturePermitted: false, lease: null }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-cant-reach-linux",
    state: baseState({ platform: "linux", connected: false, handshake: "closed", everConnected: true, hostCapture: null, hostDelivery: null, capturePermitted: false, lease: null }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-update-extension-pending",
    state: baseState({ behind: "extension", updateCheck: "pending" }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-update-extension-ready",
    state: baseState({ behind: "extension", updateCheck: "update-available" }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-update-extension-firefox",
    state: baseState({ brand: "firefox", behind: "extension", updateCheck: "manual" }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-update-app",
    state: baseState({ behind: "app" }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-not-paired",
    state: baseState({ hostCapture: "not_paired", capturePermitted: false, addSiteEligible: false, lease: null }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-consent-needed",
    state: baseState({ consentVersion: 0, consentAccepted: false, capturePermitted: false, addSiteEligible: false }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-app-paused",
    state: baseState({ hostCapture: "paused", capturePermitted: false, addSiteEligible: false }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-intake-off",
    state: baseState({ hostCapture: "intake_off", hostFailure: null, capturePermitted: false, addSiteEligible: false }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-paused-here",
    state: baseState({ paused: true, capturePermitted: false, addSiteEligible: false }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-no-sites",
    state: baseState({ livePatterns: [], openTabs: { known: true, openOrigins: [], anyGrantedTabOpen: false } }),
    tab: { id: 2, url: "https://news.example/story" },
  },
  {
    name: "popup-site-policy-pending",
    state: baseState({ sitePolicyPending: true }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-all-sites-reg-failed",
    state: baseState({ broadGrant: true, livePatterns: ["*://*/*"], allSitesRegistration: "failed" }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-app-store-full",
    state: baseState({ custody: { full: true, stale: false }, capturePermitted: false }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-lost-and-held",
    state: baseState({ hostCapture: "intake_off", hostFailure: "unaccepted_lost", custody: { full: true, stale: false }, capturePermitted: false }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-intake-held",
    state: baseState({ hostCapture: "intake_off", hostFailure: "local_io", capturePermitted: false }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-pressure-here",
    state: baseState({ pressure: { active: true }, capturePermitted: false }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-dropped-stale-errors-delivery",
    state: baseState({
      lossNotice: { seq: 1, count: 2 },
      custody: { full: false, stale: true },
      hostDelivery: "failed",
      livePatterns: ["*://*.mail.example/*", "*://*.app.example/*", "*://*.docs.example/*"],
      registration: { "https://app.example": "failed", "https://docs.example": "reload" },
      enqueue: { "https://mail.example": "enqueue_failed" },
      siteErrors: {
        registration: { "https://app.example": "failed", "https://docs.example": "reload" },
        enqueue: { "https://mail.example": "enqueue_failed" },
      },
      truncationByOrigin: { "https://mail.example": { count: 1, newestId: "trunc-1" } },
    }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-delivery-failed",
    state: baseState({ hostDelivery: "failed" }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-every-site-leave-out",
    state: baseState({
      broadGrant: true,
      livePatterns: ["*://*/*"],
      excludedHosts: ["left.example"],
      appLeftOut: ["app.example"],
      desktop: { screen: true, activity: true, sites: "on" },
    }),
    tab: { id: 2, url: "https://www.bank.example/home" },
  },
  {
    name: "popup-left-out-desktop-needs-access",
    state: baseState({
      broadGrant: true,
      livePatterns: ["*://*/*"],
      excludedHosts: ["bank.example"],
      appLeftOut: ["bank.example"],
      desktop: { screen: true, activity: true, sites: "needs_access" },
      leftOutCapable: true,
    }),
    tab: { id: 2, url: "https://bank.example/home" },
  },
  {
    name: "popup-private-tab",
    state: baseState(),
    tab: { id: 3, url: "https://mail.example/inbox", incognito: true },
  },
  {
    name: "popup-restricted-tab",
    state: baseState(),
    tab: { id: 4, url: "chrome://settings" },
    expectTextContains: { selector: "#currentPageState", pattern: "Chróóméé" },
  },
  {
    name: "popup-upgrade-question",
    state: baseState({
      fence: { entries: ["https://mail.example"], exact: [], exactKnown: true, siteWide: [], declined: [], answered: false, sawMore: true },
      broadGrant: true,
      livePatterns: ["*://*/*"],
    }),
    tab: { id: 5, url: "https://other.example/page" },
  },
  {
    name: "popup-cleared-notice",
    state: baseState({ paused: true, clearedNotice: true, capturePermitted: false, addSiteEligible: false }),
    tab: { id: 1, url: "https://mail.example/inbox" },
  },
  {
    name: "popup-safari-denied",
    state: baseState({
      brand: "safari",
      broadGrant: true,
      livePatterns: ["*://*/*"],
      faults: { "https://bank.example": "denied" },
    }),
    tab: { id: 2, url: "https://bank.example/home" },
    expectTextContains: { selector: "#currentPageState", pattern: "Sááfááríí" },
  },
  {
    name: "popup-safari-mobile-add",
    mobile: true,
    state: baseState({ brand: "safari", agreementRules: "safari", livePatterns: [] }),
    tab: { id: 2, url: "https://news.example/story" },
    openDetails: ["#pageLearn"],
  },
  {
    name: "popup-safari-mobile-paused",
    mobile: true,
    state: baseState({ brand: "safari", agreementRules: "safari", hostCapture: "paused", capturePermitted: false }),
    tab: { id: 2, url: "https://news.example/story" },
  },
  {
    name: "popup-safari-mobile-intake-held-full",
    mobile: true,
    state: baseState({
      brand: "safari",
      agreementRules: "safari",
      hostCapture: "intake_off",
      hostFailure: "local_io",
      custody: { full: true, stale: false },
      capturePermitted: false,
    }),
    tab: { id: 2, url: "https://news.example/story" },
  },
  {
    name: "popup-safari-mobile-waited-week",
    mobile: true,
    state: baseState({
      brand: "safari",
      agreementRules: "safari",
      custody: { full: false, stale: true },
      hostDelivery: "failed",
    }),
    tab: { id: 2, url: "https://news.example/story" },
  },
];

const OPTIONS_SCENARIOS = [
  {
    name: "options-welcome-looking",
    state: null,
  },
  {
    name: "options-welcome-cant-reach-fresh",
    state: baseState({ connected: false, handshake: "closed", everConnected: false, appAnswered: false, consentVersion: 0, consentAccepted: false, firstRunAnswered: false, hostCapture: null, capturePermitted: false, lease: null }),
  },
  {
    name: "options-welcome-cant-reach-installed",
    state: baseState({ connected: false, handshake: "closed", everConnected: false, appAnswered: true, consentVersion: 0, consentAccepted: false, firstRunAnswered: false, hostCapture: null, capturePermitted: false, lease: null }),
  },
  {
    name: "options-welcome-chrome-ready",
    state: baseState({ consentVersion: 0, consentAccepted: false, firstRunAnswered: false, livePatterns: [] }),
  },
  {
    name: "options-welcome-firefox-ready",
    state: baseState({ brand: "firefox", agreementRules: "firefox", consentAccepted: true, firstRunAnswered: false, livePatterns: [] }),
    openDetails: ["#disclosureDetails"],
  },
  {
    name: "options-welcome-cleared-notice",
    state: baseState({ consentVersion: 0, consentAccepted: false, firstRunAnswered: false, paused: true, clearedNotice: true }),
  },
  {
    name: "options-welcome-save-error",
    state: baseState({ consentVersion: 0, consentAccepted: false, firstRunAnswered: false, livePatterns: [] }),
    cmdResponses: { acknowledgeDisclosure: { ok: false, error: "storage_error" } },
    clickSelector: "#firstRunOneSite",
    expectTextIn: "#welcomeMessage",
  },
  {
    name: "options-settings-on-selected",
    expectSelectorPresent: '#actionMessage[aria-live="polite"]',
    state: baseState({
      version,
      appReportedPaused: true,
      livePatterns: ["*://*.mail.example/*", "*://*.app.example/*"],
      registration: { "https://app.example": "failed" },
      siteErrors: { registration: { "https://app.example": "failed" }, enqueue: {} },
      truncationByOrigin: { "https://mail.example": { count: 1, newestId: "trunc-1" } },
    }),
    openDetails: ["#disclosureDetails"],
  },
  {
    name: "options-settings-on-app-paused",
    state: baseState({
      appReportedPaused: true,
      hostDelivery: "kept_locally",
      livePatterns: ["*://*.mail.example/*"],
    }),
  },
  {
    name: "options-settings-every-site",
    state: baseState({
      broadGrant: true,
      livePatterns: ["*://*/*"],
      excludedHosts: ["left.example"],
      appLeftOut: ["app.example"],
      leftOutCapable: false,
    }),
    openDetails: ["#disclosureDetails", "#leftOutDetails"],
  },
  {
    name: "options-settings-every-site-needs-access",
    state: baseState({
      brand: "safari",
      agreementRules: "safari",
      broadGrant: true,
      livePatterns: ["*://*/*"],
      desktop: { screen: true, activity: true, sites: "needs_access" },
      leftOutCapable: true,
    }),
  },
  {
    name: "options-settings-safari-steps",
    state: baseState({
      brand: "safari",
      agreementRules: "safari",
      broadGrant: false,
      livePatterns: ["*://*.mail.example/*"],
    }),
  },
  {
    name: "options-settings-paused-full-dropped",
    state: baseState({
      paused: true,
      custody: { full: true, stale: true },
      lossNotice: { seq: 1, count: 2 },
      capturePermitted: false,
      addSiteEligible: false,
    }),
  },
  {
    name: "options-settings-upgrade-question",
    state: baseState({
      fence: { entries: ["https://mail.example"], exact: [], exactKnown: true, siteWide: [], declined: [], answered: false, sawMore: true },
      broadGrant: true,
      livePatterns: ["*://*/*"],
    }),
  },
  {
    name: "options-settings-upgrade-quiet",
    state: baseState({
      versionOneFence: true,
      fence: { entries: ["https://mail.example"], exact: [], exactKnown: true, siteWide: [], declined: [], answered: true, sawMore: true },
      broadGrant: true,
      livePatterns: ["*://*/*"],
    }),
  },
  {
    name: "options-settings-not-paired",
    state: baseState({ hostCapture: "not_paired", capturePermitted: false, addSiteEligible: false, lease: null }),
  },
  {
    name: "options-settings-mobile-safari",
    mobile: true,
    state: baseState({
      brand: "safari",
      agreementRules: "safari",
      broadGrant: false,
      livePatterns: ["*://*.mail.example/*"],
      truncationByOrigin: { "https://mail.example": { count: 1, newestId: "trunc-1" } },
    }),
    openDetails: ["#disclosureDetails"],
  },
  {
    name: "options-settings-invalid-host-error",
    state: baseState({ livePatterns: [] }),
    submitHost: "not a valid host",
  },
  {
    name: "options-settings-all-sites-reg-failed",
    state: baseState({
      broadGrant: true,
      livePatterns: ["*://*/*"],
      allSitesRegistration: "failed",
    }),
    expectSelectorPresent: "#statusActions button",
    expectTextNotContains: { selector: "#accessBody", pattern: "éévééry" },
  },
  {
    name: "options-welcome-unavailable",
    state: { ok: false, error: "worker state unavailable" },
    expectVisible: "#welcomeView",
    expectHidden: "#settingsView",
    expectTextContains: { selector: "#step1Heading", pattern: "úúnááv" },
    expectTextIn: "#step1Body",
  },
  {
    name: "options-settings-stop-leaving-out-error",
    state: baseState({
      broadGrant: true,
      livePatterns: ["*://*/*"],
      excludedHosts: ["left.example"],
      leftOutCapable: true,
    }),
    openDetails: ["#leftOutDetails"],
    cmdResponses: { setLeftOut: { ok: false } },
    clickSelector: "#leftOutList button.include",
    expectSelectorPresent: "#actionMessage.bad",
    expectTextIn: "#actionMessage",
  },
];

// Expected synthetic fixture values that legitimately stay unbracketed
// after stripping pseudo-locale spans from visible text and attributes.
const ALLOWED_UNBRACKETED_PATTERNS = [
  /^[a-z0-9.-]+\.example$/i,
  /^\d+\.\d+\.\d+$/,
  /^\d+$/,
  /^solstone\.app$/,
  /^solstone-linux doctor$/,
  /^\d+\.\d+\.\d+\s*·\s*(macos|linux|windows)\s+\d+(?:\.\d+)*\s*·\s*(arm64|x86_64|aarch64)(?:\s+journal\s+\d+(?:\.\d+)+\s*·\s*(macos|linux|windows)\s+\d+(?:\.\d+)*\s*·\s*(arm64|x86_64|aarch64))?(?:\s+\d+)?$/i,
];

function isAllowedUnbracketed(text) {
  return ALLOWED_UNBRACKETED_PATTERNS.some((re) => re.test(text));
}

// Strip bracketed pseudo-locale spans and classify remaining visible text runs.
function findUnbracketedRuns(items) {
  const runs = [];
  for (const item of items) {
    const stripped = item.text.replace(/⟦[^⟦⟧]*⟧/g, "").replace(/\s+/g, " ").trim();
    if (!stripped) continue;
    // Drop pure punctuation separators between bracketed spans.
    if (/^[\s·•:;,.\-—–/()✓›?!+]+$/.test(stripped)) continue;
    runs.push({ ...item, unbracketed: stripped, allowed: isAllowedUnbracketed(stripped) });
  }
  return runs;
}

const COLLECT_VISIBLE_JS = () => {
  const isVisible = (el) => {
    let cur = el;
    while (cur && cur.nodeType === 1) {
      if (cur.hidden) return false;
      const style = window.getComputedStyle(cur);
      if (style.display === "none" || style.visibility === "hidden") return false;
      if (cur.parentElement && cur.parentElement.tagName === "DETAILS" && !cur.parentElement.open && cur.tagName !== "SUMMARY") {
        return false;
      }
      cur = cur.parentElement;
    }
    return true;
  };
  const items = [];
  if (document.title && document.title.trim()) {
    items.push({ kind: "document-title", id: "title", text: document.title.trim() });
  }
  const walker = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
  let node;
  while ((node = walker.nextNode())) {
    const parent = node.parentElement;
    if (!parent || parent.tagName === "SCRIPT" || parent.tagName === "STYLE") continue;
    if (!isVisible(parent)) continue;
    const text = node.nodeValue || "";
    if (!text.trim()) continue;
    items.push({ kind: "text", id: parent.id || parent.className || parent.tagName.toLowerCase(), text: text.trim() });
  }
  for (const el of document.querySelectorAll("[placeholder], [aria-label], [title], [alt]")) {
    if (!isVisible(el)) continue;
    for (const attr of ["placeholder", "aria-label", "title", "alt"]) {
      const val = el.getAttribute(attr);
      if (val && val.trim()) items.push({ kind: attr, id: el.id || el.className || el.tagName.toLowerCase(), text: val.trim() });
    }
  }
  const pageStateEl = document.getElementById("currentPageState");
  const overflowX = document.documentElement.scrollWidth > document.documentElement.clientWidth + 1;
  const height = Math.ceil(document.body.getBoundingClientRect().height);
  const rawBulletParagraphs = [...document.querySelectorAll("p")]
    .filter((p) => isVisible(p) && /(?:^|\s)-\s+\S/.test(p.textContent || ""))
    .map((p) => ({ id: p.id || p.className || "p", snippet: p.textContent.slice(0, 120) }));
  return {
    items,
    overflowX,
    height,
    scrollWidth: document.documentElement.scrollWidth,
    clientWidth: document.documentElement.clientWidth,
    pageStateClass: pageStateEl ? pageStateEl.className : null,
    pageStateText: pageStateEl ? pageStateEl.textContent : null,
    verText: document.getElementById("ver")?.textContent ?? null,
    rawBulletParagraphs,
  };
};

async function runScenario(browser, url, scenario, kind, outputDir, screenshots) {
  const mobile = scenario.mobile === true;
  const viewport = kind === "popup"
    ? (mobile ? { width: 390, height: 844 } : { width: 300, height: 600 })
    : (mobile ? { width: 390, height: 844 } : { width: 760, height: 900 });
  const context = await browser.newContext({
    viewport,
    deviceScaleFactor: 1,
    userAgent: mobile ? MOBILE_UA : DESKTOP_UA,
    locale: "en-US",
  });
  const page = await context.newPage();
  await page.route("**/extension/i18n/catalog.js", async (route) => {
    await route.fulfill({ contentType: "application/javascript; charset=utf-8", body: HOOK_SOURCE });
  });
  await page.addInitScript(({ state, tab, cmdResponses, version }) => {
    window.SOLSTONE_LOCALE = "en-US";
    window.chrome = {
      runtime: {
        id: "fgfnkcefedeheoeamppkiiloncfekakf",
        getManifest: () => ({ version }),
        getURL: (p) => `chrome-extension://fgfnkcefedeheoeamppkiiloncfekakf/${p || ""}`,
        connect: () => ({ onMessage: { addListener() {} }, onDisconnect: { addListener() {} }, disconnect() {} }),
        sendMessage(message, callback) {
          const response = message.cmd === "getState"
            ? state
            : (cmdResponses && Object.prototype.hasOwnProperty.call(cmdResponses, message.cmd) ? cmdResponses[message.cmd] : { ok: true });
          setTimeout(() => callback(response), 0);
        },
        openOptionsPage() {},
        reload() {},
      },
      tabs: {
        query: async () => (tab ? [tab] : []),
        create() {},
        reload() {},
      },
      permissions: {
        request: async () => false,
        getAll: async () => ({ origins: [] }),
        contains: async () => true,
      },
    };
  }, { version, state: scenario.state, tab: scenario.tab || null, cmdResponses: scenario.cmdResponses || null });

  await page.goto(url);
  await page.waitForTimeout(120);
  for (const sel of scenario.openDetails || []) {
    await page.evaluate((selector) => {
      const el = document.querySelector(selector);
      if (el && el.tagName === "DETAILS") el.open = true;
    }, sel);
  }
  if (scenario.clickSelector) {
    await page.click(scenario.clickSelector);
    await page.waitForTimeout(80);
  }
  if (scenario.submitHost) {
    await page.fill("#newHost", scenario.submitHost);
    await page.click("#addBtn");
    await page.waitForTimeout(60);
  }
  await page.waitForTimeout(40);
  const collected = await page.evaluate(COLLECT_VISIBLE_JS);
  const unbracketed = findUnbracketedRuns(collected.items);
  const checks = [];
  if (scenario.expectTextIn) {
    const text = await page.evaluate((sel) => (document.querySelector(sel)?.textContent || "").trim(), scenario.expectTextIn);
    if (!text) checks.push(`empty-expected-text:${scenario.expectTextIn}`);
  }
  if (scenario.expectTextContains) {
    const text = await page.evaluate((sel) => (document.querySelector(sel)?.textContent || "").trim(), scenario.expectTextContains.selector);
    if (!text.includes(scenario.expectTextContains.pattern)) {
      checks.push(`missing-pattern:${scenario.expectTextContains.selector}:${scenario.expectTextContains.pattern}`);
    }
  }
  if (scenario.expectTextNotContains) {
    const text = await page.evaluate((sel) => (document.querySelector(sel)?.textContent || "").trim(), scenario.expectTextNotContains.selector);
    if (text.includes(scenario.expectTextNotContains.pattern)) {
      checks.push(`unexpected-pattern:${scenario.expectTextNotContains.selector}:${scenario.expectTextNotContains.pattern}`);
    }
  }
  if (scenario.expectSelectorPresent) {
    const present = await page.evaluate((sel) => document.querySelector(sel) !== null, scenario.expectSelectorPresent);
    if (!present) checks.push(`missing-selector:${scenario.expectSelectorPresent}`);
  }
  if (scenario.expectHidden) {
    const hidden = await page.evaluate((sel) => document.querySelector(sel)?.hidden === true, scenario.expectHidden);
    if (!hidden) checks.push(`expected-hidden:${scenario.expectHidden}`);
  }
  if (scenario.expectVisible) {
    const visible = await page.evaluate((sel) => {
      const el = document.querySelector(sel);
      return !!el && el.hidden !== true;
    }, scenario.expectVisible);
    if (!visible) checks.push(`expected-visible:${scenario.expectVisible}`);
  }
  if (scenario.expectPageOkClass && !String(collected.pageStateClass || "").split(/\s+/).includes("ok")) {
    checks.push(`missing-ok-class:${collected.pageStateClass}`);
  }
  if (collected.rawBulletParagraphs.length > 0) {
    checks.push(`raw-bullet-paragraph:${collected.rawBulletParagraphs.map((p) => p.id).join(",")}`);
  }
  const unexpectedUnbracketed = unbracketed.filter((u) => !u.allowed);
  if (unexpectedUnbracketed.length > 0) {
    checks.push(`unexpected-unbracketed:${unexpectedUnbracketed.map((u) => `${u.kind}#${u.id}=${u.unbracketed}`).join(";")}`);
  }
  if (screenshots) {
    await page.screenshot({ path: path.join(outputDir, `${scenario.name}.png`), fullPage: true });
  }
  await context.close();
  return {
    name: scenario.name,
    kind,
    mobile,
    height: collected.height,
    overflowX: collected.overflowX,
    scrollWidth: collected.scrollWidth,
    clientWidth: collected.clientWidth,
    unbracketed,
    checks,
    verText: collected.verText,
  };
}

const { outputDir, screenshots, strict } = parseArgs(process.argv.slice(2));
fs.mkdirSync(outputDir, { recursive: true });

function resolveChromiumExecutable() {
  if (process.env.PLAYWRIGHT_CHROMIUM_EXECUTABLE && fs.existsSync(process.env.PLAYWRIGHT_CHROMIUM_EXECUTABLE)) {
    return process.env.PLAYWRIGHT_CHROMIUM_EXECUTABLE;
  }
  const expected = chromium.executablePath();
  if (fs.existsSync(expected)) return expected;
  const cacheRoot = process.env.PLAYWRIGHT_BROWSERS_PATH || path.join(os.homedir(), ".cache", "ms-playwright");
  if (fs.existsSync(cacheRoot)) {
    const dirs = fs.readdirSync(cacheRoot)
      .filter((name) => /^chromium-\d+$/.test(name))
      .sort((a, b) => Number(b.slice(9)) - Number(a.slice(9)));
    for (const dir of dirs) {
      for (const rel of ["chrome-linux64/chrome", "chrome-linux/chrome"]) {
        const candidate = path.join(cacheRoot, dir, rel);
        if (fs.existsSync(candidate)) return candidate;
      }
    }
  }
  throw new Error("playwright chromium is absent; run make e2e-deps or set PLAYWRIGHT_CHROMIUM_EXECUTABLE");
}

const executablePath = resolveChromiumExecutable();
const browser = await chromium.launch({ executablePath });
const results = [];
try {
  for (const scenario of POPUP_SCENARIOS) {
    results.push(await runScenario(browser, popupUrl, scenario, "popup", outputDir, screenshots));
  }
  for (const scenario of OPTIONS_SCENARIOS) {
    results.push(await runScenario(browser, optionsUrl, scenario, "options", outputDir, screenshots));
  }
} finally {
  await browser.close();
}

const reportPath = path.join(outputDir, "report.json");
fs.writeFileSync(reportPath, JSON.stringify({ generatedAt: new Date().toISOString(), scenarios: results }, null, 2) + "\n");

const withUnbracketed = results.filter((r) => r.unbracketed.length > 0);
const withChecks = results.filter((r) => r.checks.length > 0);
const withOverflow = results.filter((r) => r.overflowX);
const tallPopups = results.filter((r) => r.kind === "popup" && !r.mobile && r.height > 600);

console.log(`pseudo-locale rendered ${results.length} scenarios -> ${outputDir}`);
console.log(`report: ${reportPath}`);
console.log(`overflowX: ${withOverflow.length}, tallPopups(>600px): ${tallPopups.length}, checkIssues: ${withChecks.length}, scenariosWithUnbracketed: ${withUnbracketed.length}`);
for (const r of withUnbracketed) {
  console.log(`  UNBRACKETED ${r.name}:`, r.unbracketed.map((u) => `[${u.kind}#${u.id}] ${JSON.stringify(u.unbracketed)}`).join(" | "));
}
for (const r of withChecks) {
  console.log(`  CHECK ${r.name}: ${r.checks.join(", ")}`);
}
for (const r of withOverflow) {
  console.log(`  OVERFLOW ${r.name}: ${r.scrollWidth}/${r.clientWidth}`);
}
for (const r of tallPopups) {
  console.log(`  TALL_POPUP ${r.name}: height=${r.height}`);
}

if (strict && (withChecks.length > 0 || withOverflow.length > 0)) {
  process.exitCode = 1;
}
