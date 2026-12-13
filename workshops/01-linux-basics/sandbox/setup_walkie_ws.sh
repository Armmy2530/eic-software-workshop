#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$SCRIPT_DIR/walkie_ws"
DEST_DIR="$HOME/walkie_ws"

if [[ -e "$DEST_DIR" && "${1:-}" != "--force" ]]; then
  echo "[info] $DEST_DIR already exists. Skipping copy (pass --force to reset)."
  exit 0
fi

rm -rf "$DEST_DIR"
cp -a "$SRC_DIR" "$DEST_DIR"

# Intentionally remove +x on check_walkie.sh so attendees hit Permission denied in Segment 3.
chmod 0644 "$DEST_DIR/scripts/check_walkie.sh"
chmod 0755 "$DEST_DIR/scripts/stuck_sensor.sh"

echo "[ok] Created $DEST_DIR"
ls -la "$DEST_DIR"
