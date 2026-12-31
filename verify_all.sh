#!/usr/bin/env bash
# Reproduce the key finite checks of the paper. Run from anywhere:
#   bash verify_all.sh
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p results build
fail=0

echo "== Finding 2 and Finding 5: all-1 driver and finite-support centre words =="
python3 scripts/all1_and_centre_words.py | tee results/all1_and_centre_words.txt
echo

echo "== Finding 5: nine example forbidden words =="
python3 scripts/forbidden_examples.py | tee results/forbidden_examples.txt
echo

echo "== Finding 5: lower-bound construction, W = 0..6 =="
python3 scripts/lower_bound_construction.py | tee results/lower_bound_construction.txt
echo

echo "== Finding 5: exact missing centre words, W = 2..5 =="
python3 scripts/missing_words_W2_5.py | tee results/missing_words_W2_5.txt
echo

echo "== Finding 3: brute-force M(L), L = 1..9 =="
cc -O2 -o build/ML_bruteforce scripts/ML_bruteforce.c
./build/ML_bruteforce 9 | tee results/ML_bruteforce.txt
python3 - <<'PY'
expected = {
    1: (2, 2, 2),
    2: (3, 3, 3),
    3: (4, 4, 4),
    4: (5, 5, 5),
    5: (6, 6, 7),
    6: (7, 7, 9),
    7: (8, 8, 12),
    8: (9, 9, 15),
    9: (12, 12, 19),
}
rows = {}
for line in open("results/ML_bruteforce.txt"):
    parts = line.split()
    if parts and parts[0].isdigit():
        rows[int(parts[0])] = tuple(int(x) for x in parts[1:4])
ok = rows == expected
print("M(L) matches the paper for L = 1..9:", ok)
raise SystemExit(0 if ok else 1)
PY
echo

echo "== Findings 1 and 4: Z3 delayed obstructions and k = 4 to k = 5 gadgets =="
PY=python3
if ! python3 -c "import z3" >/dev/null 2>&1; then
  if [ -x .venv/bin/python ] && .venv/bin/python -c "import z3" >/dev/null 2>&1; then
    PY=.venv/bin/python
  elif command -v uv >/dev/null 2>&1; then
    echo "z3-solver is not installed for python3; installing it into .venv with uv"
    uv venv .venv >/dev/null
    uv pip install --python .venv/bin/python z3-solver >/dev/null
    PY=.venv/bin/python
  else
    echo "ERROR: the Python package z3-solver is required."
    echo "Install it with: python3 -m pip install z3-solver"
    exit 1
  fi
fi
"$PY" scripts/delayed_and_gadgets.py | tee results/delayed_and_gadgets.txt
echo

echo "== Optional: Lean proofs of exact missing centre words, W = 2..5 =="
if command -v lean >/dev/null 2>&1; then
  (
    cd lean
    mkdir -p .olean
    lean -DwarningAsError=true UpperW234.lean -o .olean/UpperW234.olean
    LEAN_PATH="$PWD/.olean" lean -DwarningAsError=true UpperW5.lean
  )
else
  echo "Skipped: lean is not on PATH. The Lean proofs are optional."
fi
echo

echo "== Optional: Lean proofs of left-diagonal settling, Section 4.7 (LeftSettling) =="
if command -v lean >/dev/null 2>&1; then
  # Fetches Rule30PrizeKit at pinned commit 092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814 if needed.
  # The kit is not redistributed; no kit code is included in this repository.
  # Needs git and network access on the first run. LeftSettling.lean and PeriodicWhiteWitness.lean are MIT.
  # Both files prove their results in the namespace LeftSettling; the second builds independently of the first.
  bash lean/build_v1_2.sh
else
  echo "Skipped: lean is not on PATH. The Lean proofs are optional."
fi
echo

echo "All checks passed."
