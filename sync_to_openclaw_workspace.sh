#!/usr/bin/env bash
set -euo pipefail

# Sync dev skill -> OpenClaw runtime skills folder
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RUNTIME_DIR="$HOME/.openclaw/workspace/skills/obsidian-clipper"

mkdir -p "$RUNTIME_DIR"

rsync -a --delete \
  --exclude '.git/' \
  --exclude '_meta.json' \
  --exclude 'sync_to_openclaw_workspace.sh' \
  "$SRC_DIR/" "$RUNTIME_DIR/"

echo "Synced to: $RUNTIME_DIR"