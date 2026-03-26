#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LAUNCHER="${ROOT_DIR}/app/teams-web-launcher"
DESKTOP_FILE="${ROOT_DIR}/app/teams-web-launcher.desktop"

printf 'Running launcher self-test...\n'
"$LAUNCHER" --self-test

printf 'Resolved launcher runtime...\n'
"$LAUNCHER" --print-runtime

printf 'Resolved runtime with optional notifications enabled...\n'
"$LAUNCHER" --print-runtime --enable-notifications

printf 'Resolved runtime with tray disabled...\n'
"$LAUNCHER" --print-runtime --disable-tray

if command -v desktop-file-validate >/dev/null 2>&1; then
  printf 'Validating desktop file...\n'
  desktop-file-validate "$DESKTOP_FILE"
else
  printf 'desktop-file-validate not found; skipping desktop validation.\n'
fi

printf 'Validation completed.\n'

