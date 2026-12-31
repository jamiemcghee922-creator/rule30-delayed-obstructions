#!/usr/bin/env bash
# Fetch WolframInstitute/Rule30PrizeKit at the pinned commit into lean/vendor/.
# The kit is not redistributed with this repository.
set -euo pipefail

KIT_URL="https://github.com/WolframInstitute/Rule30PrizeKit"
KIT_COMMIT="092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814"
LEAN_DIR="$(cd "$(dirname "$0")" && pwd)"
DEST="$LEAN_DIR/vendor"

if ! command -v git >/dev/null 2>&1; then
  echo "ERROR: git is required to fetch Rule30PrizeKit." >&2
  exit 1
fi
if [ -e "$DEST" ] || [ -L "$DEST" ]; then
  echo "ERROR: $DEST already exists. Remove it to fetch a fresh copy." >&2
  exit 1
fi

GIT_TERMINAL_PROMPT=0 git clone "$KIT_URL" "$DEST"
git -C "$DEST" checkout --detach "$KIT_COMMIT"

ACTUAL="$(git -C "$DEST" rev-parse HEAD)"
if [ "$ACTUAL" != "$KIT_COMMIT" ]; then
  echo "ERROR: Rule30PrizeKit HEAD is $ACTUAL, expected $KIT_COMMIT." >&2
  exit 1
fi
echo "Rule30PrizeKit checked out at $ACTUAL"
