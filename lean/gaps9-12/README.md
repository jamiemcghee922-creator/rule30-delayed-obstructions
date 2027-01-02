# Lean files for Section 4.9

These are the Lean 4.35.0 sources (no Mathlib) for `Gaps9To12.no_gaps_9_12_evWhite` and the four theorems `Gaps9To12.no_gap_9_evWhite`, `Gaps9To12.no_gap_10_evWhite`, `Gaps9To12.no_gap_11_evWhite` and `Gaps9To12.no_gap_12_evWhite`, in `lean/Gaps9To12Main.lean`.

## Checksums

`SHA256SUMS` lists the 11 files included here that are also listed in the verification record. The `.lean` sources and `scripts/build_all.py` match the verification record byte for byte. In `BUILD.md`, `scripts/verify_audit.py` and the logs, a local absolute build path was replaced by `<build-root>` or made relative, so their hashes differ from the record. Also, in `scripts/verify_audit.py` the comments, messages and names referring to an optional unshipped reference file were changed to generic wording. Run `sha256sum -c SHA256SUMS` in this directory to check the files as shipped.

## Rule30PrizeKit

The kit is not redistributed here. Fetch Rule30PrizeKit at commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814` to build:

```
git clone https://github.com/WolframInstitute/Rule30PrizeKit /tmp/Rule30PrizeKit
git -C /tmp/Rule30PrizeKit checkout --detach 092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814
```

The build expects these six files from `lean/Ruliology/CellularAutomata/` in that checkout, placed at the following paths relative to this directory:

| File | SHA-256 |
|---|---|
| `kit/Ruliology/CellularAutomata/Rule30Diagonals.lean` | `4bbdd2e9fbe0ba2cd47479c5054b01f37be9df7724b5cd8758917f1ecc500791` |
| `kit/Ruliology/CellularAutomata/Rule30FrontLaw.lean` | `30dbfd7ab17391e2953fe71404e217b75fe8448f450c785a60362ad0df74447b` |
| `kit/Ruliology/CellularAutomata/Rule30Jen.lean` | `0700944834df40a026191a7fe4c1ab22114c6509a319afc1d71877e30a22c6bc` |
| `kit/Ruliology/CellularAutomata/Rule30LeftReset.lean` | `e096f6f8bbdf426da625413a123b1f1a888e16e670aed288c9b7685023221012` |
| `kit/Ruliology/CellularAutomata/Rule30LeftUnbounded.lean` | `136fe7821df9d35d2ef30197d513b566f62c5fb6e4bee0cd787024913d835c72` |
| `kit/Ruliology/CellularAutomata/Rule30Prize.lean` | `9d6bc9deff317ec056d9d321c1fb0373fdaba808d91112da3c7870e7562f283c` |

## Build

From this directory, the following single command copies those six files and builds the proof:

```
mkdir -p kit/Ruliology/CellularAutomata && cp /tmp/Rule30PrizeKit/lean/Ruliology/CellularAutomata/{Rule30Jen,Rule30Prize,Rule30Diagonals,Rule30FrontLaw,Rule30LeftReset,Rule30LeftUnbounded}.lean kit/Ruliology/CellularAutomata/ && python3 scripts/build_all.py --clean
```

This command assumes bash. `scripts/build_all.py --clean` removes previously compiled files, compiles the six kit modules from `kit/Ruliology/CellularAutomata/`, and then compiles the Lean sources and runs the axiom checks. If the six kit files are already in place, `python3 scripts/build_all.py --clean` is sufficient.

The recorded clean build took about 8 seconds and reached about 546 MiB of memory. The logs, including the `#print axioms` output, are in `logs/`. Rebuilding overwrites these logs with logs specific to the local machine.
