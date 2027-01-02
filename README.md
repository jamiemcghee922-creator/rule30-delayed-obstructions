# Five Structural Findings on Rule 30 Hidden-Boundary Obstructions and Centre-Column Constraints

**Author:** Jamie McGhee  
**Date:** 2 January 2027 (ACST, UTC+9:30)  
**Version:** v1.3.0

This repository contains the paper PDF, reproducible verification scripts, and datasets for this research note.

## Scope

The note reports five partial structural results about Rule 30:

1. Delayed hidden-boundary obstructions on the driven right half-plane.
2. All-1 driver saturation: the number of boundary traces is exactly `min(L+1, 10)`. (The fact that the boundary is 0 from t = 9 was already proved as `nine_black` in the Wolfram Institute's Rule30PrizeKit; credit added in v1.0.2.)
3. Exact maximum trace counts `M(L)` over finite ranges.
4. No repeatable 2-choice gadget of period at most 8 survives 5 blocks.
5. A finite-support centre-word threshold: every centre word of length `W+1` occurs, and for `W = 0..8` some word of length `W+2` does not. Added in v1.1.0 (Section 4.6): the exact sets of missing centre words of length `W+2` for `W = 2..5`, proved in Lean (`lean/UpperW234.lean` and `lean/UpperW5.lean`; see `lean/README.md`) and recomputed by `scripts/missing_words_W2_5.py`. The all-1 missing words follow from Condrey, [arXiv:2609.09431](https://arxiv.org/abs/2609.09431).

Added in v1.2.0 (Section 4.7): for single-seed Rule 30, no two eventually white left diagonals are 6 or 7 apart, and the leading coefficient of the logarithmic lower bound on the settled left front improves from 6 to 8. Proved in Lean (`lean/LeftSettling.lean` and `lean/PeriodicWhiteWitness.lean`). This is a constant-factor improvement, not a prize result.

Added in v1.3.0 (Section 4.8, VERIFIED (Lean) by `Gap8Cert.no_gap8_evWhite_period16`): for single-seed Rule 30 there is no $j$ such that $D_j$ and $D_{j+8}$ are both eventually white left diagonals and the eventual tail of $D_{j+1}$ has a period dividing 16. The programs are in `scripts/gap8/`; related Lean source files are in `lean/gap8/`. The measurement of settled white runs to depth 150,000 is in `scripts/gap8/data/`. This does not improve the settling bounds of Section 4.7 and is not a prize result.

Added in v1.3.0 (Section 4.9, VERIFIED (Lean) by `Gaps9To12.no_gaps_9_12_evWhite`): for single-seed Rule 30, for every $g$ in {9, 10, 11, 12} and every $j$, the left diagonals $D_j$ and $D_{j+g}$ are not both eventually white. There is no restriction on periods, and the diagonals between the pair are unconstrained. The Lean sources are in `lean/gaps9-12/`. Gap 8 at tail period 32 or more, and gaps 13 and larger, remain open. This is not a prize result.

These are **partial structural results**. They are **not** a solution of any of the three Wolfram Rule 30 Prize problems. The single-seed centre-column questions remain open.

The earlier 36-generation obstruction, used here only as background, is published at [https://github.com/jamiemcghee922-creator/rule30-36gen-obstruction](https://github.com/jamiemcghee922-creator/rule30-36gen-obstruction).

## Files

| Path | Contents |
|---|---|
| `PAPER.md` | The note |
| `PAPER.pdf` | The same note, rendered |
| `scripts/` | Reproduction scripts, using relative paths |
| `results/` | Output written by `verify_all.sh` |
| `lean/` | Lean 4 proofs of the exact missing centre words in Section 4.6, and of the left-diagonal settling results in Section 4.7 (added in v1.2.0), with build instructions |
| `scripts/gap8/` | Section 4.8 programs, the depth-150,000 white-run measurement, and their results (added in v1.3.0) |
| `lean/gap8/` | Lean source files concerning Section 4.8, with build instructions (added in v1.3.0) |
| `lean/gaps9-12/` | Lean source files for Section 4.9, with build instructions (added in v1.3.0) |
| `verify_all.sh` | One-command check of the key finite claims |
| `LICENSE` | MIT for the code; CC BY 4.0 for the note |
| `SHA256SUMS.txt` | Checksums of the packaged files |

## Quick start

Requirements: Python 3, a C compiler, and the Python package `z3-solver`.

```bash
bash verify_all.sh
```

If `z3-solver` is missing and `uv` is available, the script installs `z3-solver` into a local `.venv`. Otherwise install it first:

```bash
python3 -m pip install z3-solver
```

The command exits with status 0 only if every checked claim matches the paper. It checks:

- all-1 driver saturation for `L = 1..20`;
- finite-support centre words for `W = 0..9`, and the nine example forbidden words;
- the lower-bound construction for `W = 0..6` (254 words);
- the exact missing centre words of length `W+2` for `W = 2..5`;
- brute-force `M(L)` for `L = 1..9`;
- the four delayed obstructions by Z3: 62 SAT / 63 UNSAT, 97 SAT / 98 UNSAT, 111 SAT / 112 UNSAT, 116 SAT / 117 UNSAT;
- the three period-8 gadgets that survive 4 blocks and fail at 5 blocks.

The same command also runs the optional Lean proofs if `lean` is on PATH (Lean 4.35.0; about 2 minutes and about 8 GB of memory). If `lean` is not on PATH, this step is skipped. From v1.2.0 it also builds the Section 4.7 proofs (`lean/build_v1_2.sh`). That build fetches the Wolfram Institute's Rule30PrizeKit at the pinned commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814` into the git-ignored `lean/vendor/`, so the first run needs git and network access. The kit is not redistributed, and no kit code is included in this repository.

It does not re-run the larger searches reported in the note: the 261 later delayed obstructions, pinned `M(L)` for `L = 10..18`, or the full gadget sweep for periods 1 to 8.

## Licence

The source code (`scripts/`, `lean/` and `verify_all.sh`) is under the MIT License.
The note (`PAPER.md` and `PAPER.pdf`) is under the Creative Commons Attribution 4.0 International License (CC BY 4.0).
See `LICENSE`.
