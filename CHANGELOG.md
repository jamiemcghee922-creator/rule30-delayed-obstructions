# Changelog

## v1.2.1 (1 January 2027, ACST)

- Added a citation of Lemma B3 of Herbert, Claude and GPT (prize submission R30-20261022-0616de, also used in R30-20261022-1d5070) beside `periodic_white_witness` (Lemma W) in Section 4.7, with matching references.
- Corrected the v1.2.0 changelog heading by removing its leftover status label.
- Updated the version to v1.2.1, rebuilt the PDF and regenerated the checksums.
- No mathematical changes.

## v1.2.0 (31 December 2026, ACST)

- Added Section 4.7, "Left-diagonal settling: gaps 6 and 7 between eventually white diagonals". For single-seed Rule 30 it proves that no two eventually white left diagonals are 6 or 7 apart (`no_white_gap_six`, `no_white_gap_seven`), that `8 * whiteCount j <= j + 9`, that `frontBound k <= 16 * 2^((k+8)/8)`, and that `F(s) >= 8 * floor(log2(s/16)) - 1` for `s >= 32`. The earlier gap-6 bounds with coefficient 7 are kept, because the coefficient-8 inverted bound is smaller at 1016 values of `s` in 56..4095.
- Added Lean proofs in `lean/LeftSettling.lean` and `lean/PeriodicWhiteWitness.lean`, which are under the MIT licence, like the rest of `lean/`. At build time, `lean/fetch_kit.sh` fetches Rule30PrizeKit at the pinned commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814` into the git-ignored `lean/vendor/`. The kit is not redistributed, and no kit code is included in this repository. The first build requires git and network access. The proofs use only the standard axioms `propext`, `Classical.choice` and `Quot.sound`.
- Added build instructions for Section 4.7 to `lean/README.md`, a Section 4.7 Lean step to `verify_all.sh`, and git-ignore entries for the fetched kit and compiled Lean files.
- Added references for Section 4.7.
- Scope: a constant-factor improvement. The gap-6 and gap-7 exclusions improve the leading coefficient of the logarithmic settling bound from 6 to 8. The baseline coefficient 6 already follows from the kit's `Rule30WhiteSpacing.whiteCount_bound`, combined with `Rule30FrontLaw.frontBound_le_periodSum` and `Rule30WhiteRunLogMargin.left_driver`. Not a prize result. The hypothesis (H) remains open.
