#!/usr/bin/env bash
# Copy the five required modules from a checkout of Rule30PrizeKit at the pinned commit.
# usage: bash scripts/prepare_kit.sh /path/to/Rule30PrizeKit
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if [ "$#" -ne 1 ]; then echo "usage: bash scripts/prepare_kit.sh /path/to/Rule30PrizeKit" >&2; exit 1; fi
SRC="$1"
mkdir -p "$ROOT/kit/Ruliology/CellularAutomata"
for m in Rule30Jen Rule30Prize Rule30Diagonals Rule30FrontLaw Rule30LeftReset; do
  cp "$SRC/lean/Ruliology/CellularAutomata/$m.lean" "$ROOT/kit/Ruliology/CellularAutomata/$m.lean"
done
cd "$ROOT"
sha256sum -c KIT_SHA256SUMS
