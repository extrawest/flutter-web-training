#!/usr/bin/env bash
# Upload Flutter Web source maps to Sentry for a given release version.
#
# Prerequisites:
#   - flutter build web --release --source-maps (and --dart-define=SENTRY_RELEASE=<version> for prod)
#   - sentry-cli installed (brew install getsentry/tools/sentry-cli)
#
# Required env (Codemagic groups "firebase" and/or "sentry", or export locally):
#   SENTRY_AUTH_TOKEN  — do NOT put in config JSON (it is bundled into the web app)
#   SENTRY_ORG, SENTRY_PROJECT (optional, default web-training)
#
# Usage:
#   ./scripts/sentry_release.sh v1.0.11
#   CM_TAG=v1.0.11 ./scripts/sentry_release.sh   # version from CM_TAG if arg omitted
#
# Optional:
#   BUILD_DIR=build/web
#   SENTRY_URL_PREFIX=https://web-training-prod.web.app/

set -euo pipefail

VERSION="${1:-${CM_TAG:-}}"
BUILD_DIR="${BUILD_DIR:-build/web}"
SENTRY_ORG="${SENTRY_ORG:-web-training}"
SENTRY_PROJECT="${SENTRY_PROJECT:-web-training}"

# Auth token is CI-only (never in config JSON — that file ships to users).
if [[ -n "${SENTRY_AUTH_TOKEN:-}" ]]; then
  :
elif [[ -n "${SENTRY_TOKEN:-}" ]]; then
  SENTRY_AUTH_TOKEN="$SENTRY_TOKEN"
else
  echo "ERROR: Set SENTRY_AUTH_TOKEN in Codemagic (Secure), group 'sentry' or 'firebase'."
  exit 1
fi
# ~/ matches any host (localhost, prod domain) for main.dart.js
SENTRY_URL_PREFIX="${SENTRY_URL_PREFIX:-~/}"

if [[ -z "$VERSION" ]]; then
  echo "ERROR: Pass release version as argument or set CM_TAG."
  echo "Example: ./scripts/sentry_release.sh v1.0.11"
  exit 1
fi

if [[ ! -f "$BUILD_DIR/main.dart.js" ]]; then
  echo "ERROR: $BUILD_DIR/main.dart.js not found. Run: flutter build web --release --source-maps"
  exit 1
fi

if [[ ! -f "$BUILD_DIR/main.dart.js.map" ]]; then
  echo "ERROR: $BUILD_DIR/main.dart.js.map not found. Rebuild with: flutter build web --release --source-maps"
  exit 1
fi

# sentry-cli 3.x: --org / --project / --auth-token go after the subcommand, not before.
AUTH_FLAGS=(--org "$SENTRY_ORG" --project "$SENTRY_PROJECT" --auth-token "$SENTRY_AUTH_TOKEN")

echo "Sentry release: $VERSION"
echo "Build dir:    $BUILD_DIR"
echo "URL prefix:   $SENTRY_URL_PREFIX"

sentry-cli releases new "$VERSION" "${AUTH_FLAGS[@]}" || true

echo "Injecting debug IDs into main.dart.js (required for Flutter Web)..."
sentry-cli sourcemaps inject "$BUILD_DIR/main.dart.js" "${AUTH_FLAGS[@]}"

echo "Uploading main.dart.js + source map..."
sentry-cli sourcemaps upload \
  "$BUILD_DIR/main.dart.js" \
  "$BUILD_DIR/main.dart.js.map" \
  --release "$VERSION" \
  "${AUTH_FLAGS[@]}" \
  --url-prefix "$SENTRY_URL_PREFIX" \
  --validate \
  --wait

sentry-cli releases finalize "$VERSION" "${AUTH_FLAGS[@]}"

echo "Done. Check Sentry → Releases → $VERSION"
