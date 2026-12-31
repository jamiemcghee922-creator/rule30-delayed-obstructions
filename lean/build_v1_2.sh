#!/usr/bin/env bash
# Build the Section 4.7 Lean proofs (v1.2.0). Run from the lean/ directory.
set -euo pipefail
LEAN_DIR="$(cd "$(dirname "$0")" && pwd)"
KIT_COMMIT="092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814"
if [ ! -e "$LEAN_DIR/vendor" ]; then
  bash "$LEAN_DIR/fetch_kit.sh"
fi
TOP="$(git -C "$LEAN_DIR/vendor" rev-parse --show-toplevel)"
ACTUAL="$(git -C "$LEAN_DIR/vendor" rev-parse HEAD)"
if [ "$TOP" != "$LEAN_DIR/vendor" ] || [ "$ACTUAL" != "$KIT_COMMIT" ]; then
  echo "ERROR: $LEAN_DIR/vendor is not at Rule30PrizeKit commit $KIT_COMMIT (HEAD: $ACTUAL)." >&2
  exit 1
fi
if ! git -C "$LEAN_DIR/vendor" diff --quiet HEAD --; then
  echo "ERROR: tracked files in $LEAN_DIR/vendor have local modifications." >&2
  exit 1
fi
echo "Building against Rule30PrizeKit $ACTUAL"

cd "$LEAN_DIR/vendor/lean"
for m in Ruliology.CellularAutomata.Rule30Jen Ruliology.CellularAutomata.Rule30Prize Ruliology.CellularAutomata.Rule30Diagonals Ruliology.CellularAutomata.Rule30MaskedJen Ruliology.CellularAutomata.Rule30BlackRuns Ruliology.CellularAutomata.Rule30Realization Ruliology.CellularAutomata.Rule30DrivenLeft Ruliology.CellularAutomata.Rule30PeriodTwo Ruliology.CellularAutomata.Rule30ZeroBoundary Ruliology.CellularAutomata.Rule30ZeroBoundaryBarriers Ruliology.CellularAutomata.Rule30StripCertificates Ruliology.CellularAutomata.Rule30Ether Ruliology.CellularAutomata.Rule30PeriodTwoCoupled Ruliology.CellularAutomata.Rule30PeriodTwoSideways Ruliology.CellularAutomata.Rule30FiniteConfigs Ruliology.CellularAutomata.Rule30CenterRuns Ruliology.CellularAutomata.Rule30BlackRunErosion Ruliology.CellularAutomata.Rule30LeftReset Ruliology.CellularAutomata.Rule30LeftUnbounded Ruliology.CellularAutomata.Rule30SettledBarrier Ruliology.CellularAutomata.Rule30FrontLaw Ruliology.CellularAutomata.Rule30SettledBarrierEffective Ruliology.CellularAutomata.Rule30WhiteSpacing; do
  f="$(echo "$m" | tr . /)"
  mkdir -p ".olean/$(dirname "$f")"
  LEAN_PATH="$PWD/.olean" lean -DwarningAsError=true "$f.lean" -o ".olean/$f.olean"
done
cd "$LEAN_DIR"
LEAN_PATH="$LEAN_DIR/vendor/lean/.olean" lean -DwarningAsError=true LeftSettling.lean
echo "LeftSettling exit=0"
LEAN_PATH="$LEAN_DIR/vendor/lean/.olean" lean -DwarningAsError=true PeriodicWhiteWitness.lean
echo "PeriodicWhiteWitness exit=0"
