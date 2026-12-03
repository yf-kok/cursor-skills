#!/usr/bin/env bash
set -euo pipefail

# Rsync pstack from $PSTACK_DIR into the vendored plugin tree at
# plugins/pstack. pstack is a normal copy in this repo, not a submodule.
# Review the result and commit it from the repository root.

if [[ -z "${PSTACK_DIR:-}" ]]; then
  echo "error: PSTACK_DIR is not set" >&2
  exit 1
fi

if [[ ! -d "$PSTACK_DIR" ]]; then
  echo "error: PSTACK_DIR is not a directory: $PSTACK_DIR" >&2
  exit 1
fi

if ! command -v rsync >/dev/null 2>&1; then
  echo "error: rsync is required" >&2
  exit 1
fi

REPO="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$REPO/plugins/pstack"

mkdir -p "$DEST"

rsync -a --delete \
  --exclude '.git/' \
  --exclude '.DS_Store' \
  --exclude '.cursor-plugin/marketplace.json' \
  "${PSTACK_DIR%/}/" \
  "${DEST}/"

# A nested marketplace manifest uses "source": "." and is not part of this
# repo's marketplace. Keep only the per-plugin manifest.
rm -f "$DEST/.cursor-plugin/marketplace.json"

if [[ -d "$PSTACK_DIR/.git" ]]; then
  git -C "${PSTACK_DIR%/}" log -1 --format='%h - %s' || true
fi

echo "synced into plugins/pstack"
echo "review and commit from the repository root"
