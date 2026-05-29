#!/usr/bin/env bash
set -euo pipefail

# Usage: sh ./scripts/write_credentials_for_ci.sh dev|prod
#
# Codemagic: add vars to group "firebase" (same name as in codemagic.yaml):
#   CONFIG_DEVELOPMENT_JSON  or  CONFIG_DEVELOPMENT_JSON_B64
#   CONFIG_PRODUCTION_JSON   or  CONFIG_PRODUCTION_JSON_B64
#
# B64 (optional, more reliable for special chars):
#   cat assets/config_development.json | base64 | pbcopy

FLAVOR="${1:?Usage: write_credentials_for_ci.sh <dev|prod>}"

mkdir -p assets

write_file() {
  local out="$1"
  local json_var="$2"
  local b64_var="$3"

  if [[ -n "${!b64_var:-}" ]]; then
    echo "${!b64_var}" | base64 --decode > "$out"
    echo "Wrote $out from $b64_var"
  elif [[ -n "${!json_var:-}" ]]; then
    printf '%s\n' "${!json_var}" > "$out"
    echo "Wrote $out from $json_var"
  elif [[ -f "$out" ]]; then
    echo "Using existing $out (committed or local)"
  else
    echo "ERROR: $json_var is empty and $out is missing."
    echo "Add $json_var to Codemagic group 'firebase' (Secure), or commit $out to git."
    exit 1
  fi

  python3 -m json.tool "$out" >/dev/null
  echo "Valid JSON: $out ($(wc -c < "$out" | tr -d ' ') bytes)"
}

verify_bundled() {
  local flavor="$1"
  local bundled
  if [[ "$flavor" == "prod" ]]; then
    bundled="build/web/assets/assets/config_production.json"
  else
    bundled="build/web/assets/assets/config_development.json"
  fi

  if [[ ! -f "$bundled" ]]; then
    echo "ERROR: Config not in web build: $bundled"
    echo "Build will show white screen — credentials asset missing."
    exit 1
  fi
  echo "Bundled OK: $bundled"
}

case "$FLAVOR" in
  dev)
    write_file "assets/config_development.json" CONFIG_DEVELOPMENT_JSON CONFIG_DEVELOPMENT_JSON_B64
    ;;
  prod)
    write_file "assets/config_production.json" CONFIG_PRODUCTION_JSON CONFIG_PRODUCTION_JSON_B64
    ;;
  *)
    echo "Unknown flavor: $FLAVOR"
    exit 1
    ;;
esac

# If second arg is "verify", check after flutter build
if [[ "${2:-}" == "verify" ]]; then
  verify_bundled "$FLAVOR"
fi
