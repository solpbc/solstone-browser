// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import assert from "node:assert/strict";
import { cpSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import test from "node:test";
import { fileURLToPath } from "node:url";
import vm from "node:vm";

const repoRoot = fileURLToPath(new URL("..", import.meta.url));
const manifestPath = fileURLToPath(new URL("../extension/manifest.json", import.meta.url));
const manifest = JSON.parse(readFileSync(manifestPath, "utf8"));
const expectedPermissions = ["storage", "unlimitedStorage", "alarms", "scripting", "activeTab", "nativeMessaging"];
const expectedOptionalHostPermissions = ["*://*/*"];
const expectedCsp = "script-src 'self'; object-src 'self'; connect-src 'none'";
const expectedDataCollection = ["websiteContent", "browsingActivity", "personalCommunications"];

test("manifest permission and injection surfaces stay pinned", () => {
  assert.deepStrictEqual(manifest.permissions, expectedPermissions);
  assert.deepStrictEqual(manifest.optional_host_permissions, expectedOptionalHostPermissions);
  assert.equal(manifest.content_security_policy?.extension_pages, expectedCsp);
  assert.equal(manifest.minimum_chrome_version, "121");
  assert.equal(manifest.incognito, "not_allowed");
  assert.equal(manifest.browser_specific_settings?.gecko?.id, "browser.dev@solstone.app");
  assert.equal(manifest.browser_specific_settings?.gecko?.strict_min_version, "140.0");
  assert.deepStrictEqual(manifest.browser_specific_settings?.gecko?.data_collection_permissions?.required, expectedDataCollection);
  assert.equal(manifest.background?.service_worker, "background.js");
  assert.ok(Array.isArray(manifest.background?.scripts) && manifest.background.scripts.length > 0);
  assert.equal(manifest.background.scripts.at(-1), "background.js");

  assert.equal(Object.hasOwn(manifest, "host_permissions"), false);
  assert.equal(Object.hasOwn(manifest, "optional_permissions"), false);
  assert.equal(Object.hasOwn(manifest, "content_scripts"), false);
});

test("iPhone and iPad start on the normal logo, because they never repaint it; every other build starts on connecting", async () => {
  const { safariManifest, iosSafariManifest } = await import("../scripts/verify-package.mjs");
  const safari = safariManifest(manifest);
  assert.equal(safari.name, "solstone");
  assert.ok(safari.name.length > 0 && safari.name.length <= 40);
  assert.ok(!safari.name.startsWith("__MSG_"));
  assert.match(safari.action.default_icon["16"], /connecting/);
  const ios = iosSafariManifest(safari);
  assert.equal(ios.name, "solstone");
  assert.deepStrictEqual(ios.action.default_icon, { 16: "icons/icon16.png", 48: "icons/icon48.png", 128: "icons/icon128.png" });
  assert.equal(ios.action.default_popup, manifest.action.default_popup);
});

test("Safari verification enforces literal <=40-char name (ITMS-90849) and brand-name parity in every catalog language", async () => {
  const { safariManifest, verifySafariArtifact } = await import("../scripts/verify-package.mjs");
  const tmpRoot = mkdtempSync(join(tmpdir(), "solstone-safari-verify-"));
  try {
    const makeStage = (label) => {
      const stagePath = join(tmpRoot, label);
      cpSync(join(repoRoot, "extension"), stagePath, { recursive: true });
      writeFileSync(join(stagePath, "manifest.json"), `${JSON.stringify(safariManifest(manifest), null, 2)}\n`);
      return stagePath;
    };

    // Positive: valid Safari stage passes.
    const goodStage = makeStage("good");
    verifySafariArtifact({ root: repoRoot, stagePath: goodStage });

    const catalog = join(goodStage, "_locales/en_US/messages.json");
    const english = JSON.parse(readFileSync(catalog, "utf8"));
    const key = safariManifest(manifest).description.slice(6, -2);
    for (const length of [112, 113, 0]) {
      english[key].placeholders.safe.content = "x".repeat(length);
      writeFileSync(catalog, JSON.stringify(english));
      if (length === 112) verifySafariArtifact({ stagePath: goodStage });
      else assert.throws(() => verifySafariArtifact({ stagePath: goodStage }), length ? /112-character/ : /empty/);
    }
    delete english[key];
    writeFileSync(catalog, JSON.stringify(english));
    assert.throws(() => verifySafariArtifact({ stagePath: goodStage }), /missing message/);

    // Negative twin 1: 45-char __MSG_ token fails on the name guard BEFORE deepStrictEqual.
    const msg45Stage = makeStage("msg45");
    const msg45 = JSON.parse(readFileSync(join(msg45Stage, "manifest.json"), "utf8"));
    msg45.name = "__MSG_m62726f777365722e6272616e642e6e616d65__";
    assert.equal(msg45.name.length, 45);
    writeFileSync(join(msg45Stage, "manifest.json"), `${JSON.stringify(msg45, null, 2)}\n`);
    assert.throws(
      () => verifySafariArtifact({ root: repoRoot, stagePath: msg45Stage }),
      /__MSG_|ITMS-90849|40-character/,
    );

    // Negative twin 2a: <=40-char __MSG_ token fails independently of the 40-char limit.
    const shortMsgStage = makeStage("short-msg");
    const shortMsg = JSON.parse(readFileSync(join(shortMsgStage, "manifest.json"), "utf8"));
    shortMsg.name = "__MSG_short__";
    assert.ok(shortMsg.name.length <= 40);
    writeFileSync(join(shortMsgStage, "manifest.json"), `${JSON.stringify(shortMsg, null, 2)}\n`);
    assert.throws(
      () => verifySafariArtifact({ root: repoRoot, stagePath: shortMsgStage }),
      /must not be a __MSG_ token/,
    );

    // Negative twin 2b: >40-char non-__MSG_ literal fails on the 40-char ITMS-90849 guard.
    const longLiteralStage = makeStage("long-literal");
    const longLiteral = JSON.parse(readFileSync(join(longLiteralStage, "manifest.json"), "utf8"));
    longLiteral.name = "a".repeat(41);
    writeFileSync(join(longLiteralStage, "manifest.json"), `${JSON.stringify(longLiteral, null, 2)}\n`);
    assert.throws(
      () => verifySafariArtifact({ root: repoRoot, stagePath: longLiteralStage }),
      /40-character limit \(ITMS-90849\)/,
    );

    // Negative twin 2c: empty string fails on non-empty guard.
    const emptyNameStage = makeStage("empty-name");
    const emptyName = JSON.parse(readFileSync(join(emptyNameStage, "manifest.json"), "utf8"));
    emptyName.name = "";
    writeFileSync(join(emptyNameStage, "manifest.json"), `${JSON.stringify(emptyName, null, 2)}\n`);
    assert.throws(
      () => verifySafariArtifact({ root: repoRoot, stagePath: emptyNameStage }),
      /non-empty string/,
    );

    // Negative twin 3a: missing _locales fails closed.
    const missingLocalesStage = makeStage("missing-locales");
    rmSync(join(missingLocalesStage, "_locales"), { recursive: true, force: true });
    assert.throws(
      () => verifySafariArtifact({ root: repoRoot, stagePath: missingLocalesStage }),
      /_locales directory is missing/,
    );

    // Negative twin 3b: empty _locales fails closed.
    const emptyLocalesStage = makeStage("empty-locales");
    rmSync(join(emptyLocalesStage, "_locales"), { recursive: true, force: true });
    const { mkdirSync } = await import("node:fs");
    mkdirSync(join(emptyLocalesStage, "_locales"));
    assert.throws(
      () => verifySafariArtifact({ root: repoRoot, stagePath: emptyLocalesStage }),
      /_locales directory has no locale folders/,
    );

    // Negative twin 3c: mutated brand name in _locales/de/messages.json fails closed.
    const mutatedLocaleStage = makeStage("mutated-locale");
    const deMessagesPath = join(mutatedLocaleStage, "_locales", "de", "messages.json");
    const deMessages = JSON.parse(readFileSync(deMessagesPath, "utf8"));
    deMessages.m62726f777365722e6272616e642e6e616d65.placeholders.safe.content = "otherbrand";
    writeFileSync(deMessagesPath, `${JSON.stringify(deMessages, null, 2)}\n`);
    assert.throws(
      () => verifySafariArtifact({ root: repoRoot, stagePath: mutatedLocaleStage }),
      /diverges from literal Safari name/,
    );

    // Every catalog language (including Burmese `my`, omitted from _locales/) renders "solstone".
    const sandbox = { globalThis: {} };
    sandbox.globalThis = sandbox;
    vm.runInNewContext(readFileSync(join(repoRoot, "extension", "i18n", "catalog.js"), "utf8"), sandbox);
    const bundle = sandbox.globalThis.SolstoneI18nBundles.browser;
    const expectedLocales = JSON.parse(readFileSync(join(repoRoot, "i18n", "compiler.json"), "utf8")).locales;
    assert.ok(expectedLocales.length > 1);
    for (const locale of expectedLocales) {
      assert.equal(
        bundle.render(locale, "browser.brand.name"),
        "solstone",
        `catalog locale ${locale} browser.brand.name must remain literal "solstone"`,
      );
    }
  } finally {
    rmSync(tmpRoot, { recursive: true, force: true });
  }
});

test("Chrome checks the resolved English fields, including safe placeholders and literals", async () => {
  const { assertCwsManifest } = await import("../scripts/verify-package.mjs");
  const store = structuredClone(manifest);
  delete store.key;
  delete store.update_url;
  store.browser_specific_settings.gecko.id = "browser@solstone.app";
  for (const [field, limit] of [["name", 75], ["description", 132]]) {
    const english = JSON.parse(readFileSync(join(repoRoot, "extension/_locales/en_US/messages.json"), "utf8"));
    const key = store[field].slice(6, -2);
    const check = () => assertCwsManifest(store, "store", english);
    const safe = english[key].placeholders.safe;
    safe.content = "x".repeat(limit);
    check();
    safe.content += "x";
    assert.throws(check, new RegExp(field + " exceeds .*" + limit + "-character"));
    assert.throws(() => assertCwsManifest({ ...store, [field]: safe.content }, "store", english), /exceeds/);
    safe.content = "";
    assert.throws(check, /empty/);
    delete english[key];
    assert.throws(check, /missing message/);
  }
});
