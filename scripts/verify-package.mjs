// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc
//
// verify-package.mjs — reopen and validate the release artifacts produced by
// scripts/build.mjs. The Chrome Web Store dashboard remains the authoritative
// upload gate; this catches the package-shape regressions we can prove offline.

import assert from "node:assert/strict";
import { createHash } from "node:crypto";
import { execFileSync } from "node:child_process";
import { existsSync, readdirSync, readFileSync } from "node:fs";
import { join, relative, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = fileURLToPath(new URL("..", import.meta.url));
const NAME = "solstone-browser";
const EXPECTED_DEV_ID = "fgfnkcefedeheoeamppkiiloncfekakf";
const EXPECTED_PERMISSIONS = ["storage", "unlimitedStorage", "alarms", "scripting", "activeTab", "nativeMessaging"];
const EXPECTED_OPTIONAL_HOST_PERMISSIONS = ["*://*/*"];
const EXPECTED_CSP = "script-src 'self'; object-src 'self'; connect-src 'none'";
const EXPECTED_DATA_COLLECTION = ["websiteContent", "browsingActivity", "personalCommunications"];

const CONTRACT_FILES = [
  { source: "contracts/native-browser/constants.js", dest: "native-browser/constants.js" },
  { source: "contracts/native-browser/schemas.js", dest: "native-browser/schemas.js" },
  { source: "native-browser/schema-validator.js", dest: "native-browser/schema-validator.js" },
  { source: "native-browser/codec.js", dest: "native-browser/codec.js" },
];

const ZIP_INSPECT = String.raw`
import json,sys,zipfile
with zipfile.ZipFile(sys.argv[1], "r") as archive:
    infos = [entry for entry in archive.infolist() if not entry.is_dir()]
    manifests = [entry for entry in infos if entry.filename == "manifest.json"]
    files = {entry.filename: archive.read(entry.filename).decode("utf-8", errors="replace") for entry in infos if entry.filename.startswith("native-browser/") or entry.filename in ("manifest.json", "_locales/en_US/messages.json")}
    print(json.dumps({
        "names": [entry.filename for entry in infos],
        "manifest_count": len(manifests),
        "manifest_text": archive.read(manifests[0]).decode("utf-8") if len(manifests) == 1 else None,
        "files_text": files,
    }))
`;

function fail(message) {
  throw new Error(message);
}

function readJson(path, label) {
  try {
    return JSON.parse(readFileSync(path, "utf8"));
  } catch (error) {
    fail(`${label} is not valid JSON: ${error.message}`);
  }
}

function inspectZip(path, label) {
  if (!existsSync(path)) fail(`${label} does not exist: ${path}`);
  let result;
  try {
    result = execFileSync("python3", ["-c", ZIP_INSPECT, path], {
      encoding: "utf8",
      timeout: 30_000,
      maxBuffer: 4 * 1024 * 1024,
    });
  } catch (error) {
    fail(`${label} could not be opened as a ZIP: ${error.message}`);
  }
  const inspected = JSON.parse(result);
  assert.equal(inspected.manifest_count, 1, `${label} must contain exactly one manifest.json at the ZIP root`);
  let manifest;
  try {
    manifest = JSON.parse(inspected.manifest_text);
  } catch (error) {
    fail(`${label} root manifest.json is not valid JSON: ${error.message}`);
  }
  return { files: new Set(inspected.names), manifest, filesText: inspected.files_text };
}

export function extensionIdFromKey(key) {
  const digest = createHash("sha256").update(Buffer.from(key, "base64")).digest("hex").slice(0, 32);
  return [...digest].map((nibble) => String.fromCharCode(97 + Number.parseInt(nibble, 16))).join("");
}

export function resolveHostByRuntimeId(runtimeId, hostsAndIds) {
  if (!hostsAndIds || !runtimeId) return null;
  if (
    runtimeId === hostsAndIds.dev?.chrome_id ||
    runtimeId === hostsAndIds.dev?.edge_id ||
    runtimeId === hostsAndIds.dev?.firefox_id
  ) {
    return hostsAndIds.dev.host;
  }
  if (
    runtimeId === hostsAndIds.production?.chrome_id ||
    runtimeId === hostsAndIds.production?.edge_id ||
    runtimeId === hostsAndIds.production?.firefox_id
  ) {
    return hostsAndIds.production.host;
  }
  return null;
}

function manifestRuntimeReferences(manifest) {
  const references = [];
  const add = (label, value) => {
    if (typeof value === "string" && value) references.push({ label, path: value });
  };
  const addMap = (label, value) => {
    for (const [size, path] of Object.entries(value || {})) add(`${label}.${size}`, path);
  };

  add("background.service_worker", manifest.background?.service_worker);
  for (const [index, path] of (manifest.background?.scripts || []).entries()) {
    add(`background.scripts.${index}`, path);
  }
  add("action.default_popup", manifest.action?.default_popup);
  addMap("action.default_icon", manifest.action?.default_icon);
  add("options_page", manifest.options_page);
  add("options_ui.page", manifest.options_ui?.page);
  add("devtools_page", manifest.devtools_page);
  add("side_panel.default_path", manifest.side_panel?.default_path);
  addMap("icons", manifest.icons);
  addMap("chrome_url_overrides", manifest.chrome_url_overrides);
  for (const [index, script] of (manifest.content_scripts || []).entries()) {
    for (const [fileIndex, path] of (script.js || []).entries()) add(`content_scripts.${index}.js.${fileIndex}`, path);
    for (const [fileIndex, path] of (script.css || []).entries()) add(`content_scripts.${index}.css.${fileIndex}`, path);
  }
  for (const [index, page] of (manifest.sandbox?.pages || []).entries()) add(`sandbox.pages.${index}`, page);
  for (const [index, group] of (manifest.web_accessible_resources || []).entries()) {
    for (const [fileIndex, path] of (group.resources || []).entries()) {
      if (!/[*?]/.test(path)) add(`web_accessible_resources.${index}.${fileIndex}`, path);
    }
  }
  return references;
}

function assertApprovedSurface(manifest, label) {
  assert.deepStrictEqual(
    manifest.permissions,
    EXPECTED_PERMISSIONS,
    `${label} permissions differ from the approved surface`,
  );
  assert.deepStrictEqual(
    manifest.optional_host_permissions,
    EXPECTED_OPTIONAL_HOST_PERMISSIONS,
    `${label} optional_host_permissions differ from the approved surface`,
  );
  assert.equal(
    manifest.content_security_policy?.extension_pages,
    EXPECTED_CSP,
    `${label} CSP differs from ${EXPECTED_CSP}`,
  );
  assert.equal(
    manifest.minimum_chrome_version,
    "121",
    `${label} minimum_chrome_version must be 121`,
  );
  assert.equal(
    manifest.incognito,
    "not_allowed",
    `${label} incognito must be not_allowed`,
  );
  assert.equal(
    manifest.browser_specific_settings?.gecko?.strict_min_version,
    "140.0",
    `${label} gecko strict_min_version must be 140.0`,
  );
  assert.deepStrictEqual(
    manifest.browser_specific_settings?.gecko?.data_collection_permissions?.required,
    EXPECTED_DATA_COLLECTION,
    `${label} gecko data_collection_permissions.required differs`,
  );
  for (const field of ["host_permissions", "optional_permissions", "content_scripts"]) {
    assert.equal(Object.hasOwn(manifest, field), false, `${label} unexpectedly contains ${field}`);
  }
}

function assertRuntimeFiles(manifest, hasFile, label) {
  const references = manifestRuntimeReferences(manifest);
  assert.ok(references.length > 0, `${label} manifest did not expose any runtime-file references`);
  for (const reference of references) {
    assert.ok(
      hasFile(reference.path),
      `${label} references missing runtime file ${reference.path} at ${reference.label}`,
    );
  }
  return references.length;
}

function assertChromeVersion(version, label) {
  const components = String(version).split(".");
  assert.ok(
    components.length >= 1 &&
      components.length <= 4 &&
      components.every((part) => /^(0|[1-9]\d*)$/.test(part) && Number(part) <= 65_535),
    `${label} version is not a valid Chrome extension version: ${JSON.stringify(version)}`,
  );
}

function manifestText(value, messages, label) {
  assert.equal(typeof value, "string", label + " must be a string");
  const match = /^__MSG_(.+)__$/.exec(value);
  const text = match ? resolveWebExtensionMessage(messages?.[match[1]], label) : value;
  assert.ok(text.trim(), label + " must not be empty");
  return text;
}

export function assertCwsManifest(manifest, label, messages) {
  for (const field of ["manifest_version", "name", "version", "description", "icons"]) {
    assert.ok(Object.hasOwn(manifest, field), `${label} is missing required manifest field ${field}`);
  }
  assert.equal(manifest.manifest_version, 3, `${label} must be Manifest V3`);
  const name = manifestText(manifest.name, messages, label + " name");
  const description = manifestText(manifest.description, messages, label + " description");
  assert.ok(name.length <= 75, label + " name exceeds Chrome's 75-character limit");
  assert.ok(description.length <= 132, label + " description exceeds Chrome's 132-character limit");
  assert.ok(manifest.icons && Object.keys(manifest.icons).length > 0, `${label} icons must not be empty`);
  assertChromeVersion(manifest.version, label);
  assert.equal(Object.hasOwn(manifest, "key"), false, `${label} must not contain key`);
  assert.equal(Object.hasOwn(manifest, "update_url"), false, `${label} must not contain update_url`);
  assert.equal(
    manifest.browser_specific_settings?.gecko?.id,
    "browser@solstone.app",
    `${label} must have production gecko ID browser@solstone.app`,
  );
}

function assertContractFilesByteIdentical(root, filesText, label) {
  for (const { source, dest } of CONTRACT_FILES) {
    const sourceContent = readFileSync(join(root, source), "utf8");
    const zipContent = filesText[dest];
    assert.ok(zipContent !== undefined, `${label} is missing ${dest}`);
    assert.equal(zipContent, sourceContent, `${label} ${dest} is not byte-identical to ${source}`);
  }
}

const REQUIRED_ICON_PATHS = [
  "icons/icon16.png",
  "icons/icon48.png",
  "icons/icon128.png",
  ...["paused", "attention", "offline", "error", "connecting"].flatMap((name) => [
    `icons/icon-${name}-16.png`,
    `icons/icon-${name}-48.png`,
    `icons/icon-${name}-128.png`,
  ]),
];

function assertRequiredArchiveFiles(root, filesSet, label) {
  const htmlFiles = ["popup.html", "options.html"];
  for (const file of htmlFiles) {
    const content = readFileSync(join(root, "extension", file), "utf8");
    const scriptMatches = content.matchAll(/<script[^>]+src=["']([^"']+)["']/g);
    for (const match of scriptMatches) {
      assert.ok(
        filesSet.has(match[1]),
        `${label} is missing ${match[1]} referenced in ${file}`,
      );
    }
    const fontMatches = content.matchAll(/url\(["'](fonts\/[^"']+)["']\)/g);
    for (const match of fontMatches) {
      assert.ok(
        filesSet.has(match[1]),
        `${label} is missing ${match[1]} referenced in ${file}`,
      );
    }
  }

  for (const iconPath of REQUIRED_ICON_PATHS) {
    assert.ok(
      filesSet.has(iconPath),
      `${label} is missing required icon file ${iconPath}`,
    );
  }
}

// The Safari build rides inside the Mac and iOS apps' extension bundles. It
// differs from the source only where Safari's runtime or App Store Connect does:
// no Chrome identity or Gecko settings, an event-page background, the minimum
// Safari that loads a Developer ID extension outside the App Store, a literal
// brand name (App Store Connect does not resolve __MSG_ in Safari manifest.name
// and rejects raw names over 40 characters under ITMS-90849), and a shorter
// description (App Store Connect refuses descriptions over 112 characters).
const SAFARI_NAME = "solstone";
const SAFARI_BRAND_NAME_KEY = "m62726f777365722e6272616e642e6e616d65";
const SAFARI_DESCRIPTION = "__MSG_m62726f777365722e6d616e69666573742e7361666172696465736372697074696f6e__";

function resolveWebExtensionMessage(entry, label) {
  assert.ok(entry && typeof entry.message === "string", `${label} is missing message string`);
  if (entry.message === "$SAFE$") {
    const content = entry.placeholders?.safe?.content;
    assert.equal(typeof content, "string", `${label} uses $SAFE$ without placeholders.safe.content`);
    return content;
  }
  return entry.message;
}

export function safariManifest(sourceManifest) {
  const manifest = structuredClone(sourceManifest);
  manifest.name = SAFARI_NAME;
  manifest.description = SAFARI_DESCRIPTION;
  delete manifest.key;
  delete manifest.update_url;
  delete manifest.minimum_chrome_version;
  manifest.background = { scripts: [...sourceManifest.background.scripts], persistent: false };
  manifest.browser_specific_settings = { safari: { strict_min_version: "18.4" } };
  return manifest;
}

// The iPhone and iPad app's copy of the Safari build. Those never repaint the toolbar,
// so it starts as the normal logo; a Mac starts on connecting until the app answers.
export function iosSafariManifest(safari) {
  return { ...safari, action: { ...safari.action,
    default_icon: { 16: "icons/icon16.png", 48: "icons/icon48.png", 128: "icons/icon128.png" } } };
}

export function verifySafariArtifact({ root = ROOT, stagePath } = {}) {
  const sourceManifest = readJson(join(root, "extension", "manifest.json"), "source manifest");
  const manifest = readJson(join(stagePath, "manifest.json"), "Safari manifest");
  assert.equal(typeof manifest.name, "string", "Safari build: name must be a non-empty string");
  assert.ok(manifest.name.length > 0, "Safari build: name must be a non-empty string");
  assert.ok(
    !manifest.name.startsWith("__MSG_"),
    `Safari build: name must not be a __MSG_ token (App Store Connect ITMS-90849): ${JSON.stringify(manifest.name)}`,
  );
  assert.ok(
    manifest.name.length <= 40,
    `Safari build: name exceeds App Store Connect's 40-character limit (ITMS-90849): ${manifest.name.length}`,
  );
  const localesDir = join(stagePath, "_locales");
  assert.ok(existsSync(localesDir), "Safari build: _locales directory is missing");
  const localeDirs = readdirSync(localesDir, { withFileTypes: true })
    .filter((entry) => entry.isDirectory())
    .map((entry) => entry.name)
    .sort();
  assert.ok(localeDirs.length > 0, "Safari build: _locales directory has no locale folders");
  let english;
  for (const locale of localeDirs) {
    const messagesPath = join(localesDir, locale, "messages.json");
    const messages = readJson(messagesPath, `Safari _locales/${locale}/messages.json`);
    if (locale === "en_US") english = messages;
    const brandName = resolveWebExtensionMessage(
      messages[SAFARI_BRAND_NAME_KEY],
      `Safari _locales/${locale}/messages.json[${SAFARI_BRAND_NAME_KEY}]`,
    );
    assert.equal(
      brandName,
      SAFARI_NAME,
      `Safari build: _locales/${locale} brand name ${JSON.stringify(brandName)} diverges from literal Safari name ${JSON.stringify(SAFARI_NAME)}`,
    );
  }
  assert.deepStrictEqual(manifest, safariManifest(sourceManifest), "Safari manifest must be the Safari overlay of the source");
  const description = manifestText(manifest.description, english, "Safari build: description");
  assert.ok(description.length <= 112, "Safari build: description exceeds the App Store's 112-character limit");
  assertRuntimeFiles(manifest, (file) => existsSync(join(stagePath, file)), "Safari build");
  // Safari reads its generated background page's scripts as Latin-1, so code
  // (outside comments) must spell every non-ASCII character as an escape.
  for (const reference of manifestRuntimeReferences(manifest)) {
    if (!reference.path.endsWith(".js")) continue;
    const code = readFileSync(join(stagePath, reference.path), "utf8")
      .replace(/\/\*[\s\S]*?\*\//g, "")
      .replace(/^\s*\/\/.*$/gm, "");
    const raw = /[^\x00-\x7f]/.exec(code);
    assert.equal(raw, null, `Safari build: ${reference.path} has a raw non-ASCII character in code; use a \\u escape`);
  }
}

export function verifyReleaseArtifacts({
  root = ROOT,
  version,
  sourceManifestPath = join(root, "extension", "manifest.json"),
  stagePath,
  devZipPath,
  cwsZipPath,
} = {}) {
  const sourceManifest = readJson(sourceManifestPath, "source manifest");
  const releaseVersion = version || sourceManifest.version;
  if (!releaseVersion) fail("source manifest has no version");

  const resolvedStage = stagePath || join(root, "dist", `${NAME}-${releaseVersion}`);
  const resolvedDevZip = devZipPath || join(root, "dist", `${NAME}-${releaseVersion}-dev.zip`);
  const resolvedCwsZip = cwsZipPath || join(root, "dist", `${NAME}-${releaseVersion}-cws.zip`);
  const stageManifest = readJson(join(resolvedStage, "manifest.json"), "load-unpacked manifest");
  const devZip = inspectZip(resolvedDevZip, "development ZIP");
  const cwsZip = inspectZip(resolvedCwsZip, "Chrome Web Store ZIP");

  assert.deepStrictEqual(stageManifest, sourceManifest, "load-unpacked manifest must match the source manifest");
  assert.deepStrictEqual(devZip.manifest, sourceManifest, "development ZIP manifest must match the source manifest");

  const expectedCwsManifest = structuredClone(sourceManifest);
  delete expectedCwsManifest.key;
  delete expectedCwsManifest.update_url;
  if (expectedCwsManifest.browser_specific_settings?.gecko) {
    expectedCwsManifest.browser_specific_settings.gecko.id = "browser@solstone.app";
  }
  assert.deepStrictEqual(
    cwsZip.manifest,
    expectedCwsManifest,
    "Chrome Web Store manifest may differ from source only by omitting key/update_url and setting production gecko id",
  );

  for (const [label, manifest] of [
    ["source manifest", sourceManifest],
    ["load-unpacked manifest", stageManifest],
    ["development ZIP manifest", devZip.manifest],
    ["Chrome Web Store manifest", cwsZip.manifest],
  ]) {
    assert.equal(manifest.version, releaseVersion, `${label} version differs from ${releaseVersion}`);
    assertApprovedSurface(manifest, label);
  }

  for (const [label, manifest] of [
    ["source manifest", sourceManifest],
    ["load-unpacked manifest", stageManifest],
    ["development ZIP manifest", devZip.manifest],
  ]) {
    assert.equal(typeof manifest.key, "string", `${label} must retain the development key`);
    assert.equal(extensionIdFromKey(manifest.key), EXPECTED_DEV_ID, `${label} derives the wrong development extension id`);
    assert.equal(
      manifest.browser_specific_settings?.gecko?.id,
      "browser.dev@solstone.app",
      `${label} must retain dev gecko id`,
    );
  }

  const english = cwsZip.filesText["_locales/en_US/messages.json"];
  assert.ok(english, "Chrome Web Store ZIP is missing _locales/en_US/messages.json");
  assertCwsManifest(cwsZip.manifest, "Chrome Web Store manifest", JSON.parse(english));
  const stageReferences = assertRuntimeFiles(
    stageManifest,
    (path) => {
      const resolved = resolve(resolvedStage, path);
      return existsSync(resolved) && !relative(resolvedStage, resolved).startsWith("..");
    },
    "load-unpacked package",
  );
  const devReferences = assertRuntimeFiles(devZip.manifest, (path) => devZip.files.has(path), "development ZIP");
  const cwsReferences = assertRuntimeFiles(cwsZip.manifest, (path) => cwsZip.files.has(path), "Chrome Web Store ZIP");
  assert.equal(devReferences, stageReferences, "development ZIP runtime-reference count differs from load-unpacked");
  assert.equal(cwsReferences, stageReferences, "Chrome Web Store ZIP runtime-reference count differs from load-unpacked");

  assertContractFilesByteIdentical(root, devZip.filesText, "development ZIP");
  assertContractFilesByteIdentical(root, cwsZip.filesText, "Chrome Web Store ZIP");

  assertRequiredArchiveFiles(root, devZip.files, "development ZIP");
  assertRequiredArchiveFiles(root, cwsZip.files, "Chrome Web Store ZIP");

  // Verify host selection behavior
  const constants = JSON.parse(
    readFileSync(join(root, "contracts/native-browser/manifest.json"), "utf8")
  );
  const constantsModule = readFileSync(join(root, "contracts/native-browser/constants.js"), "utf8");
  const tableMatch = constantsModule.match(/"HOSTS_AND_IDS":\s*(\{[\s\S]*?\n  \}),/);
  assert.ok(tableMatch, "could not parse HOSTS_AND_IDS from constants.js");
  const hostsAndIds = JSON.parse(tableMatch[1]);
  assert.equal(resolveHostByRuntimeId("fgfnkcefedeheoeamppkiiloncfekakf", hostsAndIds), "app.solstone.browser.dev");
  assert.equal(resolveHostByRuntimeId("browser.dev@solstone.app", hostsAndIds), "app.solstone.browser.dev");
  assert.equal(resolveHostByRuntimeId("eibbeeoifjoabddfmgeggnageolkcnim", hostsAndIds), "app.solstone.browser");
  assert.equal(resolveHostByRuntimeId("browser@solstone.app", hostsAndIds), "app.solstone.browser");
  assert.equal(resolveHostByRuntimeId("unknown-id-value", hostsAndIds), null);
  assert.equal(resolveHostByRuntimeId("", hostsAndIds), null);

  return {
    version: releaseVersion,
    developmentId: EXPECTED_DEV_ID,
    runtimeReferences: cwsReferences,
    stagePath: resolvedStage,
    devZipPath: resolvedDevZip,
    cwsZipPath: resolvedCwsZip,
  };
}

const isMain = process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url);
if (isMain) {
  try {
    const result = verifyReleaseArtifacts();
    console.log(`package-check OK — solstone-browser ${result.version}`);
    console.log(`  source / load-unpacked / development ZIP id: ${result.developmentId}`);
    console.log(`  Chrome Web Store ZIP: root MV3 manifest, ${result.runtimeReferences} runtime-file references present`);
    console.log("  Chrome Web Store ZIP: key/update_url absent; permission and injection surface pinned");
  } catch (error) {
    console.error(`package-check: ${error.message}`);
    process.exit(1);
  }
}
