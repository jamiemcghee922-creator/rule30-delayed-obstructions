# Lean proofs for Section 4.6

These proofs use Lean 4.35.0 only. No Mathlib is needed. `UpperW234.lean` covers W = 2, 3 and 4. `UpperW5.lean` imports `UpperW234` and covers W = 5.

## Build

From the repository root, with Lean 4.35.0 on PATH:

```bash
cd lean
mkdir -p .olean
lean -DwarningAsError=true UpperW234.lean -o .olean/UpperW234.olean
LEAN_PATH="$PWD/.olean" lean -DwarningAsError=true UpperW5.lean
```

The first command must run before the second. Both commands should exit with status 0 and no warnings. Both files print the axioms used by their main theorems. The proofs use no `sorry`, no `native_decide` and no custom axioms; only the standard axioms `propext`, `Classical.choice` and `Quot.sound` appear.

`bash verify_all.sh` also runs both proofs if `lean` is on PATH.

## Expected run times

In a test build, `UpperW234.lean` took about 24 seconds and `UpperW5.lean` about 62 seconds, roughly 1.5 to 2 minutes in total. `UpperW5.lean` used about 8 GB of memory. Times and memory use depend on the machine.

## Model

`step` is Rule 30 on the infinite line: `x(t+1, j) = x(t, j-1) XOR (x(t, j) OR x(t, j+1))`. `evolve x t` is the row after `t` steps. `centreWord x n` is the list of centre values at times 0 to `n-1`. `supported W x` means the starting row is zero outside `[-W, W]`.

These are finite results about starting rows supported on `[-W, W]`. They do not bear on the three Wolfram Rule 30 Prize problems.

## General lemmas (UpperW234.lean)

- `allBits_length`: every list in `allBits n` has length `n`.
- `mem_allBits`: every bit list belongs to the list `allBits` of its own length.
- `window_length`: the window of a row on `[-W, W]` has length `2W+1`.
- `supported_eq_rowOfList`: every row supported on `[-W, W]` is equal to the row built by placing the bits of its window on `[-W, W]` and zeros elsewhere.
- `forall_supported_iff`: a property of centre words holds for every row supported on `[-W, W]` if and only if it holds for every row built from a list of `2W+1` bits.
- `mem_occurring`: a word is in the computed list `occurring W` if and only if some list of `2W+1` bits builds a row that produces that word as its centre word of length `W+2`.
- `forbidden_iff_mem_missing`: for every `W` and every word `w` of length `W+2`, no row supported on `[-W, W]` produces `w` if and only if `w` is in the computed list `missingWords W`.

## Results for each width

For each W = 2, 3, 4, 5:

- `W2_missingWords`, `W3_missingWords`, `W4_missingWords`, `W5_missingWords`: the computed list of missing words equals the explicit list in the table below.
- `W2_forbidden_iff`, `W3_forbidden_iff`, `W4_forbidden_iff`, `W5_forbidden_iff`: a word of length `W+2` is produced by no row supported on `[-W, W]` if and only if it is in that explicit list.
- `W2_occurring_count`, `W3_occurring_count`, `W4_occurring_count`, `W5_occurring_count`: the number of distinct centre words of length `W+2` that do occur is the number in the table.
- `W2_forbidden`, `W3_forbidden`, `W4_forbidden`, `W5_forbidden`: no row supported on `[-W, W]` produces the single example word in the table.

| W | Length | Missing words | Words that occur | Example forbidden word |
|---|---|---|---|---|
| 2 | 4 | `1110` | 15 | `1110` |
| 3 | 5 | `00001`, `01011`, `01111`, `10011`, `10110`, `11010`, `11111` | 25 | `00001` |
| 4 | 6 | `001110`, `010111`, `011110`, `111011`, `111110` | 59 | `111110` |
| 5 | 7 | `0000001`, `0111111`, `1001111`, `1101111`, `1111111` | 123 | `0000001` |

In `UpperW5.lean`, `W5_certificate` additionally combines two statements in one kernel check: the missing words for W = 5 are exactly the list `W5Missing`, and exactly 123 words occur. `W5_missingWords` and `W5_occurring_count` are derived from it.

## Licence

The Lean files are under the MIT License, like `scripts/`. See `../LICENSE`.
