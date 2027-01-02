# Changelog

## v1.3.0 (2 January 2027, ACST)

- Added Section 4.8, "No gap-8 pair of eventually white left diagonals $D_j$, $D_{j+8}$ when the tail period of $D_{j+1}$ divides 16". The main theorem is Lean-verified by `Gap8Cert.no_gap8_evWhite_period16` (Lean 4.35.0, Rule30PrizeKit commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814` (`092f5dc`), standard axioms only: `propext`, `Classical.choice` and `Quot.sound`): there is no $j$ such that $D_j$ and $D_{j+8}$ are both eventually white left diagonals of single-seed Rule 30 and the eventual tail of the intermediate diagonal $D_{j+1}$ has a period dividing 16. The period-8 profile and all five least-period-16 profiles are ruled out in all 16 time rotations, because their backward orbits repeat a state before reaching the seed edge.
- The additional orbit statistics, backward-map image size, control runs and white-run measurements remain finite computations, not Lean proofs.
- Added matching notes to Sections 5, 6, 7, 8, 9 and 10.
- Added the Section 4.8 programs, the depth-150,000 white-run measurement, and the related Lean source files, and listed them in Section 10 and the README.
- Added the conditional Lean lemma `frontBound_le_whiteRunSum`.
- Added credit to Herbert and geminiM5 (ghywel/rule30reset, record E27–E28, 29 December 2026) in Sections 4.7 and 4.8 and the references, to Herbert and Claude (prize submission R30-20261228-71b178) in Section 4.8 and the references, and to Rule30PrizeKit commit `25c279a` (`Rule30WhiteDiagonalGaps`). These credits in Section 4.7 are in a new paragraph, "Related work on general configurations"; the mathematical results of Section 4.7 are unchanged. The proof remains pinned to `092f5dc`.
- Added Section 4.9, "No pair of eventually white left diagonals at gaps 9 to 12". The main theorem is Lean-verified by `Gaps9To12.no_gaps_9_12_evWhite`, with one theorem for each of the gaps 9, 10, 11 and 12 (Lean 4.35.0, Rule30PrizeKit commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814` (`092f5dc`), standard axioms only: `propext`, `Classical.choice` and `Quot.sound`): for every $g$ in {9, 10, 11, 12} and every $j$, the left diagonals $D_j$ and $D_{j+g}$ of single-seed Rule 30 are not both eventually white. There is no restriction on periods, and the diagonals between the pair are unconstrained.
- Added credit in Section 4.9 and the references to Mateo Molina, GPT, Gemini and Claude (Rule30PrizeKit `Rule30RayEntropyAndDryCollapse`, commit `6cd1423`, and prize submission R30-20261218-c019a9) for the lane graphs and the zero-entropy rank method, and to Herbert and geminiM5 (ghywel/rule30reset, record E27–E28, 29 December 2026) for the gap classification, the ether cycles and the reported period-11 cycle at gap 11. Those results concern lanes that are white at every time in arbitrary configurations; Section 4.9 is an unconditional single-seed exclusion of eventually white pairs.
- Added the Section 4.9 Lean sources in `lean/gaps9-12/`, and listed them in Section 10 and the README.
- Scope of Section 4.9: gaps 9, 10, 11 and 12. Gap 8 at tail period 32 or more, and gaps 13 and larger, remain open. Gaps 6 and 7 are unchanged. Not a prize result.
- Scope of Section 4.8: only cases where the tail period of $D_{j+1}$ divides 16; other periods, such as 32, are open. The settling bounds of Section 4.7 are unchanged. Not a prize result.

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
