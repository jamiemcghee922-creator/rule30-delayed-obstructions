#!/usr/bin/env bash
# Build the conditional lemma FrontBoundWhiteRunSum and print its axioms.
# First run: bash scripts/prepare_kit.sh /path/to/Rule30PrizeKit
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ulimit -v 6000000
# Lean reserves virtual address space for worker threads; one thread keeps the build under this limit.
export PATH="$HOME/.elan/bin:$PATH"
cd "$ROOT"
echo "ulimit -v: $(ulimit -v)"
lean --version
sha256sum -c KIT_SHA256SUMS
sha256sum lean/FrontBoundWhiteRunSum.lean lean/AxiomCheckWhiteRunSum.lean

echo "== forbidden constructs =="
if grep -n -E '\b(sorry|sorryAx|admit|native_decide|bv_decide|axiom|implemented_by|extern|unsafe)\b' \
    lean/FrontBoundWhiteRunSum.lean lean/AxiomCheckWhiteRunSum.lean kit/Ruliology/CellularAutomata/*.lean; then
  echo "forbidden construct found" >&2
  exit 1
else
  echo "none found"
fi

mkdir -p kit/oleans/Ruliology/CellularAutomata
for m in Rule30Jen Rule30Prize Rule30Diagonals Rule30FrontLaw Rule30LeftReset; do
  echo "== build kit $m =="
  (cd kit && LEAN_PATH=oleans lean -j 1 -DwarningAsError=true \
     -o "oleans/Ruliology/CellularAutomata/$m.olean" "Ruliology/CellularAutomata/$m.lean")
done
echo "== build FrontBoundWhiteRunSum =="
cd lean
LEAN_PATH="$ROOT/kit/oleans:." lean -j 1 -DwarningAsError=true \
  -o FrontBoundWhiteRunSum.olean FrontBoundWhiteRunSum.lean
echo "== axioms =="
LEAN_PATH="$ROOT/kit/oleans:." lean -j 1 -DwarningAsError=true AxiomCheckWhiteRunSum.lean
echo "== exit 0 =="
