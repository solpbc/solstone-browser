# solstone-browser Makefile
# Chrome (MV3) semantic browser observer for solstone.
#
# The shipped extension has zero runtime dependencies: it is plain MV3 and
# loads no npm or network code. `make test` remains dependency-free; `make ci`
# installs locked dev dependencies for real-IDB checks.
# The CDP skim smoke needs a real Chrome.

.PHONY: install test test-idb ci i18n-dev format brand-sync clean smoke popup-check pseudo-locale e2e-deps dist cws package-check set-version

# Install locked development tools. Nothing from node_modules ships in extension/.
install:
	npm ci

# Pure-logic unit tests: diff/delta, ARIA role->type, host slugging, adapters, native messaging.
test:
	npm test

test-idb:
	npm run test:idb

# Ordered pre-commit gate: locked install, pure units, real IDB,
# native-browser frame tests, and contract drift check.
# No formatter or linter is wired yet.
ci:
	npm ci
	npm test
	npm run test:idb
	cargo test -p native-browser-frame
	node scripts/check-native-browser.mjs

i18n-dev:
	node scripts/i18n.mjs --channel development

# No formatter configured yet.
format:
	@echo "no formatter configured yet — see the 'ci' note in the Makefile."

# Re-vendor brand assets from the canonical brand source. CI verifies the
# committed output (it does not run brand-sync) — run this locally when the
# brand spec updates, then commit the diff.
#
# Requires rsvg-convert (librsvg) for the toolbar icon ladder, which has no
# committed raster in the brand source and is rendered from the vendored state
# SVGs at each declared size.
#   apt: librsvg2-bin   brew: librsvg
# dest:source — dest mark-healthy.svg vendors brand mark.svg (healthy is the unmarked stem).
BRAND_SVGS = mark-healthy:mark mark-paused:mark-paused mark-attention:mark-attention mark-offline:mark-offline mark-error:mark-error
BRAND_ICON_SIZES = 16 48 128

brand-sync:
	@test -n "$(BRAND_DIR)" || { echo "brand: BRAND_DIR is required — point it at your brand asset directory (BRAND_DIR=/path/to/brand make brand-sync)"; exit 1; }
	@test -d "$(BRAND_DIR)" || { echo "brand: BRAND_DIR=$(BRAND_DIR) not found"; exit 1; }
	@command -v rsvg-convert >/dev/null 2>&1 || { echo "brand: rsvg-convert (librsvg) not found — apt install librsvg2-bin, or brew install librsvg"; exit 1; }
	@set -e; for pair in $(BRAND_SVGS); do cp "$(BRAND_DIR)/$${pair#*:}.svg" "extension/brand/$${pair%%:*}.svg"; done
	@# Toolbar icon ladder — rendered from the vendored state SVGs at every size
	@# the manifest and chrome.action.setIcon declare, each straight from the
	@# vector (never downsampled from one raster). Prefixes match lib/status.js.
	@set -e; for size in $(BRAND_ICON_SIZES); do \
	  rsvg-convert -w $$size -h $$size extension/brand/mark-healthy.svg    -o extension/icons/icon$$size.png; \
	  rsvg-convert -w $$size -h $$size extension/brand/mark-paused.svg     -o extension/icons/icon-paused-$$size.png; \
	  rsvg-convert -w $$size -h $$size extension/brand/mark-attention.svg  -o extension/icons/icon-attention-$$size.png; \
	  rsvg-convert -w $$size -h $$size extension/brand/mark-offline.svg    -o extension/icons/icon-offline-$$size.png; \
	  rsvg-convert -w $$size -h $$size extension/brand/mark-error.svg      -o extension/icons/icon-error-$$size.png; \
	  rsvg-convert -w $$size -h $$size extension/brand/mark-connecting.svg -o extension/icons/icon-connecting-$$size.png; \
	done
	@echo "brand: synced from $(BRAND_DIR)"

# Real-Chrome CDP skim smoke (needs a Chrome on this machine).
smoke:
	npm run smoke

# Popup content-height gate. The Playwright Chromium binary is not installed by
# make ci; run make e2e-deps once before using this target.
popup-check:
	npm run popup-check

# Pseudo-locale raw-value sweep across popup and settings (Playwright Chromium).
# Transforms en-US template text nodes into bracketed, vowel-expanded strings
# before placeholder interpolation without touching production catalog files.
pseudo-locale:
	npm run pseudo-locale

# One-time browser download for Playwright tests
e2e-deps:
	npm install
	npx playwright install chromium

# Build a clean, versioned, installable artifact into dist/ (gated on make ci).
# Produces the Load-unpacked directory plus unmistakable -dev.zip and -cws.zip
# release assets, then reopens and validates both archives. See RELEASE.md.
dist: ci
	node scripts/build.mjs

# Store-specific spelling for operators preparing a dashboard upload. This runs
# the same full gate as make dist; only the resulting -cws.zip is Store-ready.
cws: dist

# Reopen already-built release ZIPs and verify their package-level contracts.
package-check:
	node scripts/verify-package.mjs

# Stamp a new version across manifest.json, package.json, package-lock.json, and
# background.js so they never drift. Usage: make set-version V=0.0.8
set-version:
	node scripts/set-version.mjs $(V)

clean:
	rm -rf node_modules dist
	rm -f *.log
