# Five Structural Findings on Rule 30 Hidden-Boundary Obstructions and Centre-Column Constraints

**Author: Jamie McGhee**  
**Date: 2 January 2027 (ACST, UTC+9:30)**  
**Version: v1.3.0 (2 January 2027, ACST)**

**Scope.** This note reports partial structural results about driven right half-planes and finite starting rows in Rule 30, and exclusions of gaps between eventually white left diagonals of the single seed (Sections 4.7 to 4.9). It is **not** a solution of any of the three Wolfram Rule 30 Prize problems.

---

## Abstract

This note collects five findings about Rule 30. They come after the 36-generation hidden-boundary obstruction already published at [github.com/jamiemcghee922-creator/rule30-36gen-obstruction](https://github.com/jamiemcghee922-creator/rule30-36gen-obstruction), which is mentioned here only as background.

1. **Delayed hidden-boundary obstructions.** Some periodic driver and boundary pairs can be realised on the whole right half-plane for many generations, and then fail at one exact later generation. Four such cases were certified at generations 63, 98, 112 and 117. A later, deeper search found 261 more, the longest at generation 159.
2. **All-1 driver saturation.** If the driver is always 1, the number of possible boundary traces of length $L$ is exactly $\min(L+1, 10)$, and the boundary is 0 at every time $t \ge 9$.
3. **Exact maximum trace counts.** The largest number of boundary traces compatible with one pinned hidden-boundary history, $M(L)$, was computed exactly for $L = 1$ to 18.
4. **No repeatable 2-choice gadgets.** No periodic gadget that offers two boundary choices in each block survives 5 blocks, for periods up to 8.
5. **A finite-support centre-word threshold.** For starting rows that are zero outside $[-W, W]$, every centre-column word of length $W+1$ occurs (proved for all $W$), and for $W = 0$ to 8 some word of length $W+2$ does not. For $W = 2$ to 5, the exact sets of missing words of length $W+2$ are listed and proved in Lean (Section 4.6, added in v1.1.0).

Added in v1.3.0: for single-seed Rule 30, Section 4.8 excludes a gap-8 pair of eventually white left diagonals when the tail period of $D_{j+1}$ divides 16, and Section 4.9 excludes every pair of eventually white left diagonals at gaps 9, 10, 11 and 12, for every $j$, with no restriction on periods and with the diagonals between the pair unconstrained. Both statements are VERIFIED (Lean). Gap 8 at tail period 32 or more, and gaps 13 and larger, remain open.

The note separates proved results, finite computations and open questions. No claim of novelty is made. The completed literature checks did not find these specific results, but not finding a result is not proof that it is new. The finite computations that can be re-run quickly are reproduced by the scripts in this repository (Section 10).

## 1. Introduction

Rule 30 is a simple rule that updates a row of black and white cells. Wolfram's Rule 30 prizes ask, among other things, whether the centre column from a single black cell is periodic, whether half its cells are black in the long run, and how hard it is to compute.

One way to study these questions is to ask which histories are possible. Suppose some columns are prescribed. Is there a starting row that produces them under Rule 30? If not, that history is an **obstruction**.

The earlier 36-generation obstruction showed that a periodic boundary history can be possible for 35 generations and impossible at 36. The five findings here extend that line of work, count how many histories are possible, test whether choices can be repeated, and ask which centre-column words can come from small starting patterns.

## 2. Setup and notation

**Rule.** Rule 30 updates a row of bits $x(t, j) \in \{0, 1\}$ by

$$x(t+1,\ j) = x(t,\ j-1) \oplus \bigl(x(t,\ j) \lor x(t,\ j+1)\bigr),$$

where $\oplus$ is exclusive OR and $\lor$ is inclusive OR. The column $j$ increases to the right. The **centre column** is $x(t, 0)$.

**Right half-plane, driven.** Most findings concern the cells $j \ge 2$, driven from the left by column $j = 1$:

- the **driver** $a(t) = x(t, 1)$,
- the **hidden boundary** $r(t) = x(t, 2)$,
- the free cells $x(t, j)$ for $j \ge 3$.

For a horizon $L$, it is enough to study the finite light cone built from the $L$ initial bits $x(0, 2..L+1)$. A pair (driver, boundary trace) is **realisable** at horizon $L$ if some initial row makes the whole cone obey Rule 30 and produce that trace.

**Two ways of observing the boundary.** These two models must not be mixed up.

- **Direction A (delayed obstructions).** The driver and the boundary are both prescribed at every time $t = 0..L-1$, and every column of the right half-plane cone must obey Rule 30.
- **3-cell hidden-boundary model (trace counts).** An observer sees only columns $j \in \{-1, 0, 1\}$. Because Rule 30 is left-permutive, the observed columns fix $r(t)$ when $a(t) = 0$, but not when $a(t) = 1$. A history is the driver $a(0..L-2)$ together with a fixed value (a pin) for $r(t)$ at each $t < L-1$ where $a(t) = 0$. The last bit $r(L-1)$ is always free.

**Periodic pairs, blocks and local compatibility.** Several findings repeat a driver word $A$ and a boundary word $B$, both of period $p$. One copy of the period is a **block**. The **block count** $k$ is the number of blocks. After $k$ full blocks the horizon is $L = k p$, and the boundary is prescribed at every time $t = 0..L-1$.

A periodic pair $(A, B)$ is **locally compatible** when

$$B_t = 1 \quad\text{implies}\quad A_t \oplus B_{(t+1) \pmod p} = 1.$$

This is the one-step Rule 30 relation between the driver and the boundary, read around the period. There are $3^p$ locally compatible pairs of period $p$. Every pair that is not locally compatible already fails within two blocks, so the larger searches only need to test the locally compatible pairs.

**Status labels.**

- **Proved / certified:** an analytical proof, or an unsatisfiable (UNSAT) result with a DRAT proof checked independently by reverse unit propagation (RUP).
- **Finite computation:** an exact computation over a finite range, including an exhaustive sweep or an exact search, reproduced or cross-checked, but not a proof for all sizes.
- **Open:** not settled by the work so far.

## 3. Background: the published 36-generation obstruction

The earlier obstruction uses the period-9 driver $A =$ `111010011` and the boundary word $C_0 =$ `000010001`, each repeated four times ($L = 36$). With all 36 boundary observations, no initial row works. With only the first 35, one does. The six observations at times $\{8, 10, 17, 19, 28, 29\}$ already force $x(35, 2) = 0$. Exact counts: 1,169,408 solutions at $L = 35$ and 2,338,816 with $r(35)$ free; 0 at $L = 36$. This case was certified and independently audited, and it is published at [github.com/jamiemcghee922-creator/rule30-36gen-obstruction](https://github.com/jamiemcghee922-creator/rule30-36gen-obstruction).

## 4. Findings

### 4.1 Finding 1: delayed hidden-boundary obstructions

**Idea.** Take a periodic driver word $A$ and a periodic boundary word $B$, both of period $p$, and repeat them. The **exact obstruction horizon** $L^*$ is the smallest $L$ at which the length-$L$ prefix cannot be realised. The corresponding block count is the smallest $k$ such that $L^* \le k p$.

**The first four cases (certified).** Exhaustive sweeps covered every pair for $p = 1..6$, and every locally compatible pair for $p = 7, 8, 9$. They found four certified obstructions with $L^* > 36$:

| Tag | $(p,\ L^*)$ | Driver $A$ | Boundary $B$ | At $L^*-1$ | At $L^*$ | Minimal core size |
|---|---|---|---|---|---|---:|
| p9_L63 | (9, 63) | 010010101 | 010001100 | SAT | UNSAT | 9 |
| p7_L98 | (7, 98) | 1001001 | 0111001 | SAT | UNSAT | 12 |
| p8_L112 | (8, 112) | 10111010 | 10101001 | SAT | UNSAT | 8 |
| p9_L117 | (9, 117) | 010001010 | 110111000 | SAT | UNSAT | 15 |

In words: each pair follows its prescribed periodic boundary for $L^*-1$ generations, and fails exactly at generation $L^*$. For example, $A =$ `1001001` with $B =$ `0111001` survives 97 generations and fails at 98.

For each of the four, $L^*-1$ was checked satisfiable with an explicit initial row, and the UNSAT result at $L^*$ has a trimmed DRAT proof checked by RUP. The minimal cores are irreducible: dropping any one time in the core makes the instance satisfiable again. All eight trimmed DRAT proofs (full instance and core, for each of the four) were re-checked and passed.

The cores are sparse. The size-8 core of p8_L112 has no constrained time between $t = 49$ and $t = 97$.

The accompanying script `scripts/delayed_and_gadgets.py` re-checks the four SAT/UNSAT pairs, and the p8_L112 core, with an independent Z3 encoding of the right half-plane cone. That re-check confirms the SAT and UNSAT outcomes. It does not replace the DRAT certificates.

**Later extension (certified or cross-checked).** A deeper search found **261 new delayed obstructions**, the longest with $L^* = 159$ (p10_L159: driver $A =$ `1111010110`, boundary $B =$ `1010110010`). In short:

- All 100 survivors of periods $p = 1..5$ are proved realisable for infinitely many generations, so none of them can become obstructed later. This is proved.
- 225 new obstructions among earlier $p = 7, 8, 9$ survivors, reaching $L^* = 108$ ($p = 7$), 138 ($p = 8$) and 155 ($p = 9$).
- Period $p = 10$: all 59,049 locally compatible pairs were resolved with zero timeouts through $k = 15$ ($L = 150$), with 21 obstructions at $k = 15$. Period $p = 11$: all 177,147 locally compatible pairs were resolved with zero timeouts through $k = 10$ ($L = 110$).
- All 261 new obstructions have explicit checked witnesses at $L^*-1$ and were cross-checked UNSAT by two solvers at $L^*$. The headline records also have RUP-checked DRAT proofs and irreducible cores.
- A proposed mechanism: delayed obstructions arise from non-periodic switching that carries a pair across stretches with no obstructions, followed by chains built with a westward operator $\Phi$. Applying $\Phi$ five times to the $p = 10$ wave predicted 15 further obstructions, up to $L^* = 159$.

**Relation to published work.** The closest published result is the prize submission [R30-20261125-0c0abf](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261125-0c0abf) by Dusty Galindo and Codex, "Which Rule 30 strip histories extend to the east?" (25 November 2026). It asks when two prescribed neighbouring columns can be extended a bounded distance to the east. Its criteria depend on how many eastern columns must obey the rule. Let $m$ be the rightmost column required to obey Rule 30, with column $m+1$ free:

| Published criterion | Columns required to obey Rule 30 | Level $m$ |
|---|---|---|
| one_column | $C = x(\cdot, 2)$ | $m = 2$ |
| two_columns (tests T1–T3) | $C$ and $R = x(\cdot, 3)$ | $m = 3$ |
| width-2 strip Feasible, and no_finite_window_bound | $C$, $R$ and $Z = x(\cdot, 4)$ | $m = 4$ |

The delayed obstructions ask for more: **every** eastern column in the light cone must obey Rule 30. The four first cases pass the published tests, and their length-$L^*$ prefixes extend when only columns up to $m$ must obey the rule, checked for $m = 2..8$ and independently extended to $m = 12$. So the four are not special cases of that result, and it does not imply them. This compares logical content. It is not a novelty claim.

### 4.2 Finding 2: all-1 driver saturation (proved)

**Theorem.** *Under the constant driver $a(t) = 1$ for all $t \ge 0$, with unrestricted initial cells $x(0, j)$, $j \ge 2$, the number of realisable length-$L$ boundary traces $r(0..L-1)$ is*

$$N(1^L) = \min(L+1,\ 10) \qquad \text{for all } L \ge 1.$$

*Every trajectory has $r(t) = 0$ for all $t \ge 9$.*

In plain words: with the driver always 1, the boundary can never have two 1s in a row, and two 0s in a row lock it at 0 for good. The only traces that do not end in zeros alternate, and the alternating run cannot go on past a fixed length. So only ten infinite boundary traces are possible:

$$\{(10)^m 0^\infty : 0 \le m \le 5\} \cup \{0(10)^m 0^\infty : 1 \le m \le 4\}.$$

The proof has four steps: no two 1s in a row; two 0s in a row lock the boundary at 0; the alternating trace of length 10 starting with 0 is impossible, by a case split on $x(0, 4)$; and the same, shifted by one step, rules out a 1 on the boundary at any time $t \ge 9$. An independent algebraic check agrees: the algebraic normal form of $r(t)$ under this driver is zero for $t = 9..18$.

Because the driver is always 1, no pin is ever imposed, so the count is the same in the pinned and unconstrained models.

**Prior work (credit added in v1.0.2).** The second statement, $r(t) = 0$ for all $t \ge 9$, was already proved in Lean before this paper: `nine_black` in the Wolfram Institute's Rule30PrizeKit (`Rule30FiniteBlackRuns.lean`, first committed 17 October 2026) shows that if a column is black at nine consecutive times, the column to its right is white at the next time. Applied to the driver column, this gives the boundary 0 at every $t \ge 9$. The kit attributes the argument to Jen (1986). The exact trace count $N(1^L) = \min(L+1, 10)$ is not stated there.

For contrast, on the left half-plane every driver allows all $2^L$ traces. That difference comes from left-permutivity, which is already known.

The script `scripts/all1_and_centre_words.py` enumerates the realisable traces for $L = 1..20$ and checks both the count and the list of ten traces.

### 4.3 Finding 3: exact maximum trace counts $M(L)$ (finite exact computation)

For a fixed driver, let $N(a; L)$ be the number of distinct realisable boundary traces. The maximum over drivers depends on the model.

- **Pinned maximum** $M_{\text{right}}^{\text{HB}}(L)$: the largest number of realisable traces compatible with one history in the 3-cell model.
- **Unconstrained maximum** $M_{\text{right}}^{\text{unconst}}(L)$: no pins; the maximum over all drivers of the number of distinct traces some initial row produces.

Pins can only remove traces, so the pinned maximum is at most the unconstrained one.

| $L$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Pinned | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 12 | 15 | 18 | 20 | 23 | 28 | 33 | 38 | 44 | 48 |
| Unconstrained | 2 | 3 | 4 | 5 | 7 | 9 | 12 | 15 | 19 | 24 | 30 | 36 | — | — | — | — | — | — |

The pinned values for $L = 14..18$ come from an exact branch-and-bound search that uses a proved pruning bound, $M(L) \le M(t)\, M(L-t)$. The pinned-to-0 and pin-0-or-1 readings were compared by brute force for $L = 1..10$ and gave the same maxima. The unconstrained values were computed exhaustively for $L = 1..12$ and are not extended here.

The script `scripts/ML_bruteforce.c` recomputes both pin readings and the unconstrained maximum by brute force for $L = 1..9$. Those values match the table. The larger pinned values, $L = 10..18$, are reported from the earlier exact search and are not recomputed by that brute-force script.

Whether $M(L)$ grows polynomially or exponentially is open.

### 4.4 Finding 4: no repeatable 2-choice gadgets for $p \le 8$ at $k = 5$ (exhaustive computation)

A **repeatable 2-choice gadget** is a driver word $A$ of period $p$ with two different boundary words $B_0$ and $B_1$ of period $p$ that agree wherever $A$ is 0. It **survives $k$ blocks** if every one of the $2^k$ ways of choosing $B_0$ or $B_1$ in each block is realisable on the full right half-plane, at horizon $L = k p$, with the boundary prescribed at every time. If a gadget survived for every $k$, the number of realisable traces would grow at least like $2^k$.

An exhaustive SAT sweep over periods $p = 1..8$ counted the gadgets that survive each number of blocks. The first column, "Both squares realisable", counts pairs $\{B_0, B_1\}$ for which both repeated words $B_0^2$ and $B_1^2$ are realisable.

| Period $p$ | Both squares realisable | All 4 ($k=2$) | All 8 ($k=3$) | All 16 ($k=4$) | All 32 ($k=5$) |
|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 0 | 0 |
| 2 | 3 | 0 | 0 | 0 | 0 |
| 3 | 0 | 0 | 0 | 0 | 0 |
| 4 | 3 | 0 | 0 | 0 | 0 |
| 5 | 11 | 5 | 0 | 0 | 0 |
| 6 | 21 | 9 | 1 | 0 | 0 |
| 7 | 56 | 40 | 12 | 0 | 0 |
| 8 | 140 | 84 | 20 | 3 | 0 |

Only three gadgets survive $k = 4$: $A =$ `11111011` with $B_0 =$ `10000010`, $B_1 =$ `10101010`, and its two other cyclic shifts. All three fail at $k = 5$. The sweep had zero solver timeouts, and unknown solver results were never counted as UNSAT.

The script `scripts/delayed_and_gadgets.py` re-checks these three gadgets: each agrees on $B_0$ and $B_1$ wherever $A = 0$, each survives $k = 2, 3, 4$, and at $k = 5$ the numbers of realisable choices are 25, 26 and 27 out of 32. The full sweep over all periods $p = 1..8$ is reported from the earlier exhaustive computation and is not re-run by that script.

**Conclusion:** no repeatable 2-choice gadget of period $p \le 8$ survives 5 blocks. Any exponential lower bound on $M(L)$ built from periodic 2-choice gadgets would need period $p \ge 9$, or non-periodic or multi-state constructions. On the left half-plane, every such pair survives for all $k$, again because of left-permutivity.

### 4.5 Finding 5: finite-support centre-word threshold

**Setup.** Consider starting rows that are zero outside $[-W, W]$. Let $L_{\text{forb}}(W)$ be the length of the shortest centre-column word that no such starting row produces.

**Lower bound (proved for all $W$).** For every $W \ge 0$, all $2^{W+1}$ centre-column words of length $W+1$ are produced by starting rows supported on $[-W, W]$. So $L_{\text{forb}}(W) \ge W + 2$ for every $W \ge 0$.

*Proof idea.* Given the wanted word $c(0..W)$, set the right side $x(0, 1..W) = 0$. Evolving the right half-plane, which starts at zero, with the centre column $c$ as its left driver, determines $x(t, 1)$ for $t < W$. Left-permutivity, $x(t, -1) = x(t+1, 0) \oplus (x(t, 0) \lor x(t, 1))$, then fixes the left side $x(0, -W..-1)$ uniquely. The result is supported on $[-W, W]$ and produces the wanted word.

*Prior work (credit added in v1.0.2).* This lower bound also follows directly from `column_realizable_unique` in the Wolfram Institute's Rule30PrizeKit (`Rule30Realization.lean`, first committed 16 October 2026), combined with the light-cone property, so it should be read as a known consequence of left-permutivity rather than a new result.

The script `scripts/lower_bound_construction.py` carries out this construction for every word of length $W+1$, for $W = 0..6$ (254 words), and checks that the constructed row is supported on $[-W, W]$ and produces the wanted centre word.

**Equality for small $W$ (finite computation).** $L_{\text{forb}}(W) = W + 2$ for $W = 0..8$:

| $W$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|---|
| $L_{\text{forb}}(W)$ | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| Words of length $W+1$ that occur | 2/2 | 4/4 | 8/8 | 16/16 | 32/32 | 64/64 | 128/128 | 256/256 | 512/512 |
| Words of length $W+2$ that occur | 2/4 | 6/8 | 15/16 | 25/32 | 59/64 | 123/128 | 243/256 | 491/512 | 993/1024 |
| Example forbidden word of length $W+2$ | 10 | 001 | 1110 | 00001 | 111110 | 0000001 | 11111110 | 000000001 | 1111111110 |

The same enumeration, extended one step, also finds that every word of length $W+1$ occurs at $W = 9$, and that 2009 of the 2048 words of length $W+2$ occur there. That extra row is a finite check only. It does not settle the equality for all $W \ge 9$.

Whether $L_{\text{forb}}(W) = W + 2$ holds for all $W \ge 9$ is open.

**Relation to known work.** This is closely related to Condrey's result ([arXiv:2609.09431](https://arxiv.org/abs/2609.09431)), which proves that a finite configuration cannot keep a *constant* centre trace beyond a sharp horizon $w+2$. Write $L_{\max}(1, W)$ for the longest constant centre trace that a nonzero starting row supported on $[-W, W]$ can keep. The constant-trace horizon $L_{\max}(1, W) = W + 2$ restates that known result. A general proof of this constant-trace bound for all $W$ is already known from Condrey; no separate proof is offered here. The threshold in this section concerns *arbitrary* centre words, not only constant ones. That arbitrary-word statement was not found in the literature checks.

### 4.6 Exact missing centre words for $W = 2$ to 5 (added in v1.1.0)

**Result (proved in Lean).** Use the setup of Section 4.5. A centre-column word starts at time $t = 0$. For each $W$ from 2 to 5, the following table lists **every** word of length $W+2$ that no starting row supported on $[-W, W]$ produces. Every other word of that length is produced by at least one such row.

| Width | Length $W+2$ | Words that occur | Number missing | Exact set of missing words |
|---:|---:|---:|---:|---|
| 2 | 4 | 15/16 | 1 | `1110` |
| 3 | 5 | 25/32 | 7 | `00001`, `01011`, `01111`, `10011`, `10110`, `11010`, `11111` |
| 4 | 6 | 59/64 | 5 | `001110`, `010111`, `011110`, `111011`, `111110` |
| 5 | 7 | 123/128 | 5 | `0000001`, `0111111`, `1001111`, `1101111`, `1111111` |

**Verification.** In Lean 4.35.0, `lean/UpperW234.lean` proves the sets for $W = 2, 3, 4$, and `lean/UpperW5.lean` proves the set for $W = 5$. Build instructions are in `lean/README.md`. The theorems `W2_forbidden_iff`, `W3_forbidden_iff`, `W4_forbidden_iff` and `W5_forbidden_iff` state, for each of these widths, that a word of length $W+2$ is missing if and only if it belongs to the listed set. The proofs reduce the statement to the finitely many starting rows and check those cases in Lean's kernel. They use no `sorry`, no `native_decide` and no Mathlib. The independent Python script `scripts/missing_words_W2_5.py` enumerates all $2^{2W+1}$ starting rows for each of these widths. Its output, `results/missing_words_W2_5.txt`, agrees exactly with the Lean sets, the table above and the counts and example words in Section 4.5.

**Relation to known work.** The two all-1 missing words, `11111` for $W = 3$ and `1111111` for $W = 5$, were already explained by Condrey (arXiv:2609.09431). His result says that a nonzero starting row supported on $[-W, W]$ whose initial centre cell is 1 can keep a constant centre for at most $2\lfloor W/2 \rfloor + 2$ steps. For odd $W$, that is $W+1$ steps, so the all-1 word of length $W+2$ cannot occur. The remaining words were not found in the literature we searched. This does not make them proven new, and no claim of novelty is made.

**Limits.** This is a finite, partial result for four widths only. It does not give a formula for the missing words or settle whether $L_{\text{forb}}(W) = W+2$ for larger $W$. It considers all starting rows supported on $[-W, W]$, not the long-term centre column of a single black cell, and it does not bear on any of the three Wolfram Rule 30 Prize problems.

### 4.7 Left-diagonal settling: gaps 6 and 7 between eventually white diagonals (added in v1.2.0)

**Setup.** This section uses single-seed Rule 30, $x(t+1, i) = x(t, i-1) \oplus (x(t, i) \lor x(t, i+1))$, started from one black cell at the origin. Following the Wolfram Institute's Rule30PrizeKit, the left diagonal of depth $j$ is $D_j(t) = x(t, j - t)$, so that

$$D_{j+2}(t+1) = D_j(t) \oplus (D_{j+1}(t) \lor D_{j+2}(t)).$$

A left diagonal is *eventually white* if $D_j(t) = 0$ for all large $t$ (`EvWhite (D j)`). Write $\mathrm{whiteCount}(j)$ for the number of eventually white left diagonals with index at most $j$ (`Rule30LeftReset.whiteCount`). Every left diagonal is eventually periodic, and `Rule30FrontLaw.frontBound k` is the kit's explicit upper bound on the time from which $D_k$ follows its eventual period. Let $F(s)$ be the largest $j$ with $\mathrm{frontBound}(j) \le s$. Since $D_j$ is settled from time $\mathrm{frontBound}(j)$ onward, every left diagonal of index at most $F(s)$ has settled by row $s$.

The kit proves that two eventually white left diagonals are at least 5 apart (`no_white_gap_two`, `no_white_gap_three`, `no_white_gap_four`, `white_spacing`), that a gap of exactly 5 can start only at index 2 (`gap_five_origin`), and hence $6\,\mathrm{whiteCount}(j) \le j + 5$ (`whiteCount_bound`). The kit also proves $\mathrm{frontBound}(k) \le 2^k$ (`frontBound_le_two_pow`), which gives $F(s) \ge \lfloor \log_2 s \rfloor$. Its stronger baseline already follows from `Rule30WhiteSpacing.whiteCount_bound`, combined with `Rule30FrontLaw.frontBound_le_periodSum` and `Rule30WhiteRunLogMargin.left_driver`: the last lemma states that if $i \le 6c$, then $D_i$ is periodic with period $2^c$ from time $1 + 6c \cdot 2^c$ onward. Together these give a logarithmic lower bound on the settled front with leading coefficient 6.

**Result (proved in Lean).**

1. **No gap 6** (`LeftSettling.no_white_gap_six`). For every $j$, $D_j$ and $D_{j+6}$ are not both eventually white.
2. **No gap 7** (`LeftSettling.no_white_gap_seven`). For every $j$, $D_j$ and $D_{j+7}$ are not both eventually white.
3. **Spacing** (`LeftSettling.white_spacing_eight`). If $i < j$, $i \ne 2$, and $D_i$ and $D_j$ are both eventually white, then $i + 8 \le j$.
4. **Count** (`LeftSettling.whiteCount_bound_eight`). For every $j$, $8\,\mathrm{whiteCount}(j) \le j + 9$. The bound is tight at $j = 7$, where $D_2$ and $D_7$ are eventually white.
5. **Settling bound** (`LeftSettling.frontBound_le_pow_div_eight`). For every $k$,

$$\mathrm{frontBound}(k) \le 16 \cdot 2^{\lfloor (k+8)/8 \rfloor}.$$

6. **Logarithmic lower bound** (`LeftSettling.left_settling_log_lower_bound_eight`). For every $s \ge 32$ and every $j$ with $j + 1 \le 8 \lfloor \log_2 (s/16) \rfloor$, $\mathrm{frontBound}(j) \le s$, and $D_j(t + 2^{\mathrm{whiteCount}(j)}) = D_j(t)$ for all $t \ge s$. In particular, for $s \ge 32$,

$$F(s) \ge 8 \lfloor \log_2 (s/16) \rfloor - 1.$$

The file also keeps the earlier, weaker gap-6 results: `white_spacing_seven`, `whiteCount_bound_seven` ($7\,\mathrm{whiteCount}(j) \le j + 7$), `frontBound_le_pow_div_seven` ($\mathrm{frontBound}(k) \le 14 \cdot 2^{\lfloor (k+6)/7 \rfloor}$) and `left_settling_log_lower_bound_seven`. The last gives $F(s) \ge 7 \lfloor \log_2 (s/14) \rfloor$ for $s \ge 14$. These are kept because the inverted bound from the gap-6 result is **not** always smaller than the gap-7 one: the two agree at $s = 32$ (both give 7), the gap-7 bound is smaller at 1016 values of $s$ in $56 \le s \le 4095$ (for example $s = 56$: 7 against 14), and the gap-7 bound is larger for large $s$ (63 against 56 at $s = 4096$). For each $s$, the larger of the two lower bounds applies.

**Proof sketches.**

*Gap 6.* Suppose $D_j$ and $D_{j+6}$ are eventually white. After $D_{j+2}$ has become black (`D_black_after_white`), the recurrence and the eventual equality $D_{j+4} = D_{j+5}$ forced by the white $D_{j+6}$ (`D_white_of_eq`) give, for all large $t$, both $D_{j+4}(t+1) = \lnot(D_{j+3}(t) \lor D_{j+4}(t))$ and $D_{j+4}(t+1) = D_{j+3}(t) \oplus D_{j+4}(t)$. Checking the two consecutive steps from any of the four states of $(D_{j+3}, D_{j+4})$ gives a contradiction.

*Gap 7.* Suppose $D_j$ and $D_{j+7}$ are eventually white. Solving the forward constraints between them forces $D_{j+1}$ to be eventually one phase of the period-4 word `1110` (`gap_seven_profile`). The backward form of the recurrence, $D_m(t) = D_{m+2}(t+1) \oplus (D_{m+1}(t) \lor D_{m+2}(t))$ (`D_bwd`), is then applied five diagonals backward from $(D_j, D_{j+1})$. It forces $D_{j-5}$ to be eventually black (`gap_seven_bwd_black`), and the kit's `white_before_black` then makes $D_{j-7}$ eventually white. So $D_{j-7}$ and $D_j$ form another gap-7 pair. Strong induction on $j$ reduces to $j < 7$. There the kit's spacing forces $j = 2$, because $D_2$ is eventually white. At $j = 2$, $D_3$ alternates at every step from time $t = 2$ onward, which contradicts the period-4 word `1110`.

*Count and settling.* Items 1 and 2, together with the kit's `white_spacing_six`, give the spacing in item 3. The general lemma `count_of_separated_whites` then gives item 4, and likewise the count bound with coefficient 7. It goes forward through the indices, recording the most recent eventually white diagonal beyond index 2 and adding the minimum spacing each time a new one appears. By the kit's `D_evper_pow_whiteCount`, $D_j$ is eventually periodic with period $2^{\mathrm{whiteCount}(j)}$, hence with period $2^{\lfloor (j+9)/8 \rfloor}$. The kit's `frontBound_le_periodSum` bounds $\mathrm{frontBound}(k)$ by $1 + \sum_{j<k} f(j)$ when $D_j$ is eventually $f(j)$-periodic. Summing the geometric series gives item 5. Item 6 follows by inverting item 5.

**Verification.** In Lean 4.35.0, `lean/LeftSettling.lean` proves items 1 to 6 and the gap-6 versions. It imports `Rule30WhiteSpacing` from the kit. At build time, `lean/fetch_kit.sh` clones `WolframInstitute/Rule30PrizeKit` into the git-ignored directory `lean/vendor/` and checks out commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814` (main, committed 30 December 2026, 21:21 ACST). The build compiles the 23 kit modules in the import closure of `Rule30WhiteSpacing`. The kit is not redistributed, and no kit code is included in this repository. `lean/LeftSettling.lean` and `lean/PeriodicWhiteWitness.lean` are under the MIT licence, like the rest of `lean/`. The first build needs git and network access. Build instructions are in `lean/README.md`, and `bash verify_all.sh` runs the build if `lean` is on PATH. The proofs use no `sorry`, no `native_decide`, no Mathlib and no custom axioms. Every listed theorem depends only on `propext`, `Classical.choice` and `Quot.sound`. The file `lean/PeriodicWhiteWitness.lean` proves the small lemma used in the conditional remark below, with the same axioms.

**Relation to known work.** Left diagonals being eventually periodic is stated in NKS, p. 871, and studied by Rowland (2006). Jen (1986, 1990) proves column aperiodicity results for one-dimensional cellular automata. Nersissian (arXiv:2609.25077) proves lower bounds on diagonal periods. The spacing, counting and settling results used as the starting point are from Rule30PrizeKit, mainly `Rule30WhiteSpacing`, `Rule30FrontLaw`, `Rule30LeftUnbounded`, `Rule30LeftReset`, `Rule30SettledBarrierEffective`, `Rule30WhiteRunLogMargin` and `Rule30Diagonals`. The results of this section were not found in the sources checked: Rule30PrizeKit main at commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814` (pulled 31 December 2026), Nersissian (arXiv:2609.25077), Rowland (2006), Jen (1986, 1990), and NKS pp. 871 and 1087. This does not make them proven new, and no claim of novelty is made.

**Related work on general configurations.** Herbert and geminiM5, ghywel/rule30reset, record E27–E28 (29 December 2026), classify pairs of white left-moving diagonals in general configurations rather than only in the single seed. They report that at gap 6 every infinite walk with two white diagonals eventually collapses further west to a permanent white tail, and that gap 7 is the smallest odd gap with a periodic ether that does not collapse. They do not state an exclusion of gaps 6 or 7 for the single seed. Their gap-8 channel, described in Section 4.8, shows that gap 8 is not ruled out in general. In Rule30PrizeKit commit `25c279a`, the module `Rule30WhiteDiagonalGaps` proves a different kind of statement: if the space-time diagram of the single seed has a finite kernel, then the gaps between its eventually white left diagonals have bounded ratio. That result does not exclude any fixed gap. Neither work is used in the proofs here.

**Limits.** This is a modest constant-factor improvement. The exclusions of gaps 6 and 7 improve the leading coefficient of the logarithmic lower bound on $F(s)$ from 6 to 8. The baseline coefficient 6 is already available from the kit by combining `Rule30WhiteSpacing.whiteCount_bound` with `Rule30FrontLaw.frontBound_le_periodSum` and `Rule30WhiteRunLogMargin.left_driver`. The bound is still logarithmic, so the settled left front is only proved to grow at least like a constant times $\log s$. It is not a solution of any of the three Wolfram Rule 30 Prize problems. The hypothesis (H) of the remark below remains open, and these bounds do not give it, because a logarithmic front does not give a linear one. Numerically the front looks linear: the eventually white left diagonals found up to row 6000 are at depths 2, 7, 28 and 399, which is consistent with a front growing linearly, but this is finite evidence only. The same method does not seem to extend to gap 8 by a short local argument: the forward constraints for a gap-8 white pair leave a set of profiles with positive topological entropy (about 0.4057 bits per step). This is a heuristic observation, not a proof that gap 8 is possible or that no elimination exists.

**Remark (conditional; (H) is not proved here).** Suppose there are a real $v$ with $0 < v \le 3/4$ and an integer $S_0$ such that, for every $s \ge S_0$, the diagonal $r_s = \lfloor v s \rfloor$ has settled by time $s$ and its eventual period satisfies $P(r_s) \le v s / 8$. Call this (H). If a left diagonal $r$ repeats with period $P \ge 1$ from time $s$ on, and $r \ge 2P$, then some cell among $D_{r-2P}(s), \ldots, D_r(s)$ is white (`periodic_white_witness`). Under (H), this puts a white cell in $[-(s - \lceil vs/4 \rceil),\, s - \lceil vs/4 \rceil]$ on every late row $s$. By an earlier reduction that is not formalised in this repository, this gives: for every real $\delta$ with $0 < \delta < 4\varepsilon/(10 + 5\varepsilon)$, where $\varepsilon = v/4$, every white centre run starting at $a \ge A_0$ has length $L \le (1 - \delta)a + 3$, for some $A_0$. This implication is conditional on (H). Nothing in Section 4.7 proves (H). A closely related bound appears as Lemma B3 in Herbert, Claude and GPT, Rule 30 Prize submission R30-20261022-0616de (22 October 2026), also used in R30-20261022-1d5070: in a band of left diagonals with common period $P$, a white run bounded by a black diagonal has length at most $2P - 1$. The result `periodic_white_witness` uses the same $2P$ idea under a weaker hypothesis (one periodic diagonal rather than a band).

### 4.8 No gap-8 pair of eventually white left diagonals $D_j$, $D_{j+8}$ when the tail period of $D_{j+1}$ divides 16 (VERIFIED (Lean), added in v1.3.0)

**Setup.** This section continues Section 4.7 and uses the same conventions: single-seed Rule 30, started from one black cell at the origin, with the left diagonal of depth $j$ given by $D_j(t) = x(t, j - t)$, and $D_j$ *eventually white* if $D_j(t) = 0$ for all large $t$. Section 4.7 proves that no two eventually white left diagonals are 6 or 7 apart. Here the question is gap 8. A *gap-8 profile* is the eventual pattern $u$ of $D_{j+1}$ when $D_j$ and $D_{j+8}$ are both eventually white; the diagonals between them are then fixed by the recurrence. Every left diagonal is eventually periodic, with a period that is a power of 2 (Rule30PrizeKit, `Rule30Diagonals`), so "tail period dividing 16" means eventual period 1, 2, 4, 8 or 16.

**Statement (VERIFIED (Lean)).** In single-seed Rule 30, there is no $j$ such that $D_j$ and $D_{j+8}$ are both eventually white and the eventual tail of $D_{j+1}$ has a period dividing 16. Equivalently, no gap-8 profile whose period divides 16 occurs in the single-seed diagram, in any time shift. VERIFIED (Lean): theorem `Gap8Cert.no_gap8_evWhite_period16` in `lean/gap8/lean/Gap8Main.lean`, checked with Lean 4.35.0 against Rule30PrizeKit commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814` (`092f5dc`), using only the standard axioms `propext`, `Classical.choice` and `Quot.sound`.

**Method.**

*Backward map.* Solving the diagonal recurrence for the shallower diagonal gives the backward form $D_m(t) = D_{m+2}(t+1) \oplus (D_{m+1}(t) \lor D_{m+2}(t))$ (`D_bwd`, as in the gap-7 sketch of Section 4.7). A *state* is a pair of period-16 tails $(a, b) = (D_{m+1}, D_{m+2})$, with bit $t$ holding the value at time $t \bmod 16$ and with $1$ meaning black, packed into one 32-bit word $a \mid (b \ll 16)$. The backward step is

$$B(a, b) = (c, a), \qquad c(t) = b(t+1 \bmod 16) \oplus \bigl(a(t) \lor b(t)\bigr).$$

There are $2^{32} = 4{,}294{,}967{,}296$ states.

*$B$ is a function, but not a bijection.* Each state has exactly one backward image, so going backward never branches. $B$ is nevertheless not one-to-one: an exhaustive count of its image gives $4{,}294{,}934{,}528 = 2^{32} - 32{,}768$ states. The functional graph therefore consists of cycles with trees feeding into them, and a backward orbit need not start on a cycle.

*Period is preserved backward.* If $D_{m+1}$ and $D_{m+2}$ have eventual periods dividing 16, the backward formula gives $D_m(t+16) = D_m(t)$ for all large $t$. So even if the least period shrinks going backward, every shorter-period tail is still represented in the period-16 state space, by repetition.

*Seed edge.* In the single seed, $D_0$ is black at every $t \ge 0$, and $D_1$ is white at $t = 0$ and black afterwards, so its eventual tail is all black. The seed-edge tail state is therefore $(D_0, D_1) = $ (all black, all black) $=$ `ffffffff`. Along the seed, one backward step lowers the depth by 1: writing $S_j$ for the tail state $(D_j, D_{j+1})$ of the seed, $B(S_{j+1}) = S_j$. This was checked on a simulation of the seed for $j = 0$ to 38, with no mismatch. Hence the seed's pair at depth $j$ reaches `ffffffff` after exactly $j$ backward steps.

*Decision logic.*

1. If a gap-8 profile occurs in the seed at depth $j$, with $D_j$ eventually white and $D_{j+1}$ eventually a time shift of $u$, its tail state is $(0, u)$ up to time shift, and its backward orbit reaches `ffffffff`. So reaching the seed edge is **necessary** for a profile to occur in the seed.
2. Reaching `ffffffff` is **not shown to be sufficient**. On periodic tails the forward step is not always unique: at an all-white diagonal there can be two solutions, and the single-seed initial condition that selects one is not part of the tail state. A profile whose orbit reaches the edge is therefore called only **COMPATIBLE** with the seed edge, and no profile is claimed to occur.
3. If the backward orbit repeats a state before reaching `ffffffff`, then from that point it is periodic, and a repeated state fixes the whole future orbit, so it never reaches `ffffffff`. By item 1 the profile cannot occur in the seed: it is **RULED OUT**. This does not depend on `ffffffff` lying on a cycle. In fact it does not: the backward orbit of the edge is `ffffffff` $\to$ `ffff0000` $\to$ `00000000`, and `00000000` is a fixed point.
4. Profiles are classes up to time shift, so all 16 time rotations of each start state are tested.

The test is therefore one-sided but sound for exclusion.

**Results [computed].**

The nontrivial profiles with period dividing 16 were enumerated from the local constraints of a gap-8 pair. A constant profile is excluded by known spacing results: if $u = 0^P$, then $D_j$ and $D_{j+1}$ are both eventually white (gap 1, excluded by the kit's `Rule30WhiteSpacing.white_spacing`); if $u = 1^P$, the recurrence gives $D_{j+2}$ eventually black and $D_{j+3}$ eventually white (gap 3, excluded by `Rule30WhiteSpacing.no_white_gap_three`). At period 8 there is one nontrivial class, $u = $ `00100111`. At period 16 there are the period-8 classes repeated, and five classes of least period 16.

*Period 8.* The profile `00100111`, embedded in the period-16 state by repeating it (start state `e4e40000`), is RULED OUT in all 16 rotations: the orbit first repeats at step 4,447, with tail length 383 and cycle length 4,064.

*Least period 16.* All five profiles are RULED OUT in all 16 rotations each.

| Profile $u$ | Start state | Verdict | Rotations ruled out | Steps to first repeat | Tail length | Cycle length | Smallest state on cycle |
|---|---|---|---|---:|---:|---:|---|
| `0010010010011111` | `f9240000` | RULED OUT | 16/16 | 11,165,428 | 266,528 | 10,898,900 | `000000f3` |
| `0010010011100111` | `e7240000` | RULED OUT | 16/16 | 13,994,373 | 3,095,473 | 10,898,900 | `000001e6` |
| `0010011111111111` | `ffe40000` | RULED OUT | 16/16 | 13,770,509 | 2,871,609 | 10,898,900 | `00000353` |
| `0011100111111111` | `ff9c0000` | RULED OUT | 16/16 | 14,973,777 | 4,074,877 | 10,898,900 | `000000f3` |
| `0011111001111111` | `fe7c0000` | RULED OUT | 16/16 | 11,096,977 | 198,077 | 10,898,900 | `000000f3` |

Within each profile, all 16 rotations first repeat at the same step. In every row the steps to first repeat equal the tail length plus the cycle length. The cycle lengths are all 10,898,900, but the cycles are not all the same. The state `000001e6` is `000000f3` shifted by one time step, so those two are the same cycle up to time shift, while `00000353` is not a time shift of `000000f3`. Up to time shift there are therefore 2 distinct cycles: the cycle with smallest state `000000f3` (four profiles, counting the shift `000001e6`) and the cycle with smallest state `00000353` (`0010011111111111`). None of these cycles contains `ffffffff`.

**Controls [computed].**

| Control | Start state | Expected | Result |
|---|---|---|---|
| Seed pair at $D_2$, $(D_2, D_3)$ | `aaaa0000` | reaches edge | COMPATIBLE at step 2, 16/16 rotations |
| Seed pair at $D_7$, $(D_7, D_8)$ | `33330000` | reaches edge | COMPATIBLE at step 7, 16/16 rotations |
| Seed pair at $D_{28}$ | `4b4b0000` | reaches edge | COMPATIBLE at step 28, 16/16 rotations |
| Seed edge itself | `ffffffff` | reaches edge | COMPATIBLE at step 0, 16/16 rotations |
| Period-8 profile `00100111`, repeated (`e4e40000`) | `e4e40000` | ruled out | RULED OUT at step 4,447, 16/16 rotations |

The three seed pairs reach the edge in exactly 2, 7 and 28 steps, as the depth relation predicts. $D_2$, $D_7$ and $D_{28}$ are the eventually white left diagonals up to depth 28. An earlier control input, `00e40000`, put the period-8 word into only half of the 16-bit word instead of repeating it. It is a different state; it was also RULED OUT (step 11,623,513), but it is not the period-8 control.

**Reproducibility.** Two C programs were written independently of each other. `decide.c` follows the backward orbit and records visited states in a $2^{32}$-bit bitmap (512 MB). `verify.c` uses Floyd's tortoise-and-hare cycle detection with no bitmap, and separately walks the orbit to look for `ffffffff`. They agree on the result, the step count and the start state for all 176 rotation records (the five profiles, the period-8 control, the earlier control input, the three seed pairs and the edge): 0 mismatches. An independent review re-implemented the check, including its own enumeration and a separate cycle finder, and agreed with all records; its verdict was PASS. The programs and result files are listed in Section 10.

> **Scope.** The statement above is VERIFIED (Lean) by `Gap8Cert.no_gap8_evWhite_period16`. The individual orbit statistics and control measurements reported in this section are finite computations outside that theorem. The result covers only cases where the tail period of $D_{j+1}$ divides 16, that is, periods 1, 2, 4, 8 and 16. Gap-8 pairs where $D_{j+1}$ has tail period 32 or more are open. The log-front constant of Section 4.7 is not improved: raising it from 8 to 9 would need gap 8 to be excluded at **all** periods. This result does not touch any of the three Wolfram Rule 30 Prize problems.

**Remark (conditional; not a bound on white runs).** Separately, for every left diagonal that is not eventually white, up to depth 6000, the longest settled cyclic white run was measured. Its maximum is 15, first reached at depth 659 (finite computation; the periods seen in this range are at most 16, so this says nothing about longer periods). A Lean-checked conditional reduction, `frontBound_le_whiteRunSum` (`lean/gap8/lean/FrontBoundWhiteRunSum.lean`, Section 10), states that if $g(j)$ bounds the white runs of every left diagonal $D_j$ that is not eventually white, from its front time $\mathrm{frontBound}(j)$ onward, then $\mathrm{frontBound}(k) \le 1 + \sum_{j<k} (g(j) + 1)$ for every $k$. It uses only the standard axioms `propext`, `Classical.choice` and `Quot.sound`, and was checked independently. It is conditional: it assumes a bound on every settled cyclic white run of every left diagonal that is not eventually white, and no such bound $g$ is proved here. Unconditionally one may take $g(j) = 2^j - 1$, and then the reduction gives only $\mathrm{frontBound}(k) \le 2^k$, which is no better than the kit's existing `frontBound_le_two_pow`. This reduction is at least as strong as the kit's `Rule30FrontLaw.frontBound_le_periodSum`, by an argument on paper that is not formalised in Lean: if $f(j) > 0$ is an eventual period of each $D_j$, then $g(j) = f(j) - 1$ satisfies the hypothesis, and the two bounds coincide. By `Rule30FrontLaw.D_periodic_from_frontBound`, every $D_j$ is periodic from $\mathrm{frontBound}(j)$ onward, so a proved cap on every settled cyclic white run of every left diagonal that is not eventually white would supply such a $g$. No such cap is proved here; if, for some fixed $L$, every settled cyclic white run of every left diagonal that is not eventually white had length at most $L$, the reduction would give the linear bound $\mathrm{frontBound}(k) \le 1 + (L + 1)k$. A separate finite computation to depth 150,000 found a settled cyclic white run of length 22 at depth 128,458 (period 32), so the value 15 does not persist beyond depth 6000. The code and summary data for the depth-150,000 computation are in `scripts/gap8/data/` (Section 10). Related single-seed work on white runs, not used in our proofs, is the Lean-verified Rule 30 Prize submission R30-20261228-71b178 (28 December 2026) by Herbert and Claude: for the centre column of the single seed, a white run of length $L$ from age $a$ satisfies $L + 812{,}568 \le a$ from $a = 16{,}580{,}358$ on.

**Credits and relation to known work.** Author: Jamie McGhee. Left diagonals being eventually periodic is stated in NKS, p. 871, and studied by Rowland (2006). Jen (1986, 1990) proves column aperiodicity results for one-dimensional cellular automata. The diagonal conventions, the spacing results used as the starting point, and `frontBound` are from the Wolfram Institute's Rule30PrizeKit, mainly `Rule30Diagonals`, `Rule30WhiteSpacing`, `Rule30FrontLaw` and `Rule30LeftReset`; the conditional reduction also uses `Rule30FrontLaw` and `Rule30LeftReset`. A closely related bound appears as Lemma B3 in Herbert, Claude and GPT, Rule 30 Prize submission R30-20261022-0616de (22 October 2026), also used in R30-20261022-1d5070: in a band of left diagonals with common period $P$, a white run bounded by a black diagonal has length at most $2P - 1$. This concerns white runs along a row, not the gap-8 exclusion. Molina, GPT, Gemini and Claude, Rule 30 Prize submission R30-20261218-c019a9, study two white left-diagonal lanes in arbitrary configurations: at separation 8 the lanes need not be eventually periodic, and the number of words grows like the plastic constant. That result concerns lanes white at every time in general configurations, not eventually white pairs in the single seed. The repository lhallee/rule30-open records diagonal results including gaps after period doublings, conditional on the doubling. The result of this section was not found in the sources checked: the Rule 30 Prize submissions list as saved on 31 December 2026 (797 entries; the list could not be re-pulled on 1 January 2027 because Wolfram Cloud returned HTTP 503, "Scheduled Upgrade"), Rule30PrizeKit, and lhallee/rule30-open. This does not make it proven new, and no claim of novelty is made.

**Related work on general configurations.** Herbert and geminiM5, ghywel/rule30reset, record E27–E28 (29 December 2026), classify pairs of white left-moving diagonals in general configurations, including bi-infinite Rule 30 spacetimes. For gap 8 they report a positive-entropy channel generated by `{10, 010}^*`, with a forced black lane at lane 6, counting westward from the first white lane as lane 0. Thus gap 8 is not ruled out in general configurations. The exclusion of this section depends on the single seed: a backward orbit that repeats cannot reach the seed edge. This is consistent with the positive-entropy result of Molina, GPT, Gemini and Claude for separation 8 in arbitrary configurations, cited above. Herbert and geminiM5 also give exclusions for gap 8 under additional boundary conditions and only up to finite depths; they do not state the single-seed exclusion proved here.

### 4.9 No pair of eventually white left diagonals at gaps 9 to 12 (VERIFIED (Lean), added in v1.3.0)

**Setup.** This section continues Sections 4.7 and 4.8 and uses the same conventions: single-seed Rule 30, started from one black cell at the origin, with the left diagonal of depth $j$ given by $D_j(t) = x(t, j - t)$, and $D_j$ *eventually white* if $D_j(t) = 0$ for all large $t$ (`EvWhite (D j)`). Section 4.7 excludes gaps 6 and 7, and Section 4.8 excludes gap 8 when the tail period of $D_{j+1}$ divides 16. Here the question is gaps 9, 10, 11 and 12, with no restriction on periods.

**Statement (VERIFIED (Lean)).** In single-seed Rule 30, for every $g \in \{9, 10, 11, 12\}$ and every $j$, the left diagonals $D_j$ and $D_{j+g}$ are not both eventually white. The quantifiers range over all $j$ and over these four gaps. There is no hypothesis on the eventual period of any diagonal, and the diagonals strictly between $D_j$ and $D_{j+g}$ are unconstrained: the pair need not be consecutive eventually white diagonals. VERIFIED (Lean): theorem `Gaps9To12.no_gaps_9_12_evWhite`, together with the separate theorems `Gaps9To12.no_gap_9_evWhite`, `Gaps9To12.no_gap_10_evWhite`, `Gaps9To12.no_gap_11_evWhite` and `Gaps9To12.no_gap_12_evWhite`, in `lean/gaps9-12/lean/Gaps9To12Main.lean`, checked with Lean 4.35.0 against Rule30PrizeKit commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814` (`092f5dc`), using only the standard axioms `propext`, `Classical.choice` and `Quot.sound`. The formal statements are:

`theorem no_gap_9_evWhite (j : Nat) (hj : EvWhite (D j)) (hj9 : EvWhite (D (j + 9))) : False`

`theorem no_gap_10_evWhite (j : Nat) (hj : EvWhite (D j)) (hj10 : EvWhite (D (j + 10))) : False`

`theorem no_gap_11_evWhite (j : Nat) (hj : EvWhite (D j)) (hj11 : EvWhite (D (j + 11))) : False`

`theorem no_gap_12_evWhite (j : Nat) (hj : EvWhite (D j)) (hj12 : EvWhite (D (j + 12))) : False`

`theorem no_gaps_9_12_evWhite (g j : Nat) (hg : g = 9 ∨ g = 10 ∨ g = 11 ∨ g = 12) (hj : EvWhite (D j)) (hjg : EvWhite (D (j + g))) : False`


**Proof outline.**

*One-sided lane walk.* Suppose $D_j$ and $D_{j+g}$ are both eventually white, and let $T$ be a time after which both are white. Count westward lanes from the eastern diagonal of the pair: lane $k$ is $D_{j+g-k}$. Then lane $0$ is $D_{j+g}$, lane $g$ is $D_j$, and lane $g-1$ is $D_{j+1}$. The westward form of the diagonal recurrence determines lane $k+2$ at time $s$ from earlier lanes at times $s$ and $s+1$, so it looks forward in time and stays inside the tail $s \ge T$. On that tail, lane 1 determines every lane up to lane $g$. The condition that lane $g$ is white at time $s$ depends on lane 1 only through a window of $\lfloor (g-1)/2 \rfloor$ bits starting at $s$, together with the following bit. The successive windows are states of a finite directed graph on $2^{\lfloor (g-1)/2 \rfloor}$ states: 16 states for gaps 9 and 10, and 32 states for gaps 11 and 12. From $T$ onward, the tail of lane 1 is a one-sided infinite walk in this graph, and the readout of each step of the walk is the value of $D_{j+1}$ (`tail_walk_bridge`).

*Rank certificate with iterated pruning.* Each of the four gaps has an explicit certificate, checked by the Lean kernel (`decide +kernel`). Iterated pruning marks states that no infinite walk can visit: every edge out of a dead state leads to a dead state removed in an earlier round (`checkDead`). Gap 10 has 9 dead states, removed over 7 rounds, and gap 12 has 12 dead states, removed over 3 rounds; gaps 9 and 11 have none. On the remaining states, every edge either strictly lowers a rank or is a designated cycle step that keeps the rank (`checkRank`). An infinite walk therefore leaves the transient states after finitely many steps and then follows one designated cycle. In the gap-12 certificate, the cycle exits $0 \to 16$ and $21 \to 26$ strictly lower the rank, from 4 to 3 and from 2 to 1.

*Cycle readouts.* At every state of every designated cycle, the certificate checks the readout of $D_{j+1}$ (`checkCycles`). For gaps 9 and 10 there are three cycles, and on each of them $D_{j+1}$ is white. For gap 11 there are three cycles on which $D_{j+1}$ is white, and one cycle of period 11, the gap-11 ether, on which $D_{j+1}$ has least eventual period 11. For gap 12 there are three cycles on which $D_{j+1}$ is white, and one cycle of period 3, the gap-12 ether, on which $D_{j+1}$ has least eventual period 3.

*Finish.* After the walk has settled, $D_{j+1}$ therefore either is eventually white or has least eventual period 11 or 3. In the first case $D_j$ and $D_{j+1}$ are both eventually white, which contradicts `Rule30LeftUnbounded.D_no_two_white`. In the second case the least eventual period is odd and greater than 1, so it divides every eventual period of $D_{j+1}$. But `Rule30Diagonals.D_periodic`, applied to $D_{j+1}$, says that $D_{j+1}$ is eventually periodic with period $2^{j+1}$, and neither 11 nor 3 divides a power of 2. Both cases are impossible, so no such pair exists.

**Related work on general configurations.** Mateo Molina, GPT, Gemini and Claude, in Rule30PrizeKit `Rule30RayEntropyAndDryCollapse`, added in commit `6cd142367b30cc041944f23da188087525b435cf` (`6cd1423`, 18 December 2026), and in Rule 30 Prize submission R30-20261218-c019a9, introduce the westward lane graphs and the zero-entropy rank method for two left-diagonal lanes that are white at every time, in arbitrary configurations. Herbert and geminiM5, ghywel/rule30reset, record E27–E28 (29 December 2026), classify such gaps: they list odd gap 9 and even gap 10 among the gaps where every infinite walk with two white diagonals collapses further west to a permanent white tail, and they name even gap 12 as a smallest non-collapsing gap with a periodic ether. For odd gap 11, their computation reports a cycle of period 11 in time, with word `10000111100`, for which extending westward over 4096 lanes found neither a white tail nor a repetition of the lanes. Those results concern lanes that are white at every time, in arbitrary configurations, including bi-infinite spacetimes. They do not state an exclusion of gaps 9 to 12 for eventually white diagonals of the single seed. The result of this section is an unconditional single-seed exclusion of eventually white pairs at gaps 9, 10, 11 and 12, for every $j$, with the diagonals between the pair unconstrained. The proof does not use those related results as theorems. It uses the single-seed kit theorems `D_no_two_white` and `D_periodic` at the pinned commit `092f5dc`, together with the kernel-checked certificates.

**Limits.** The exclusion is for gaps 9, 10, 11 and 12 only. Gap 8 remains excluded only when the tail period of $D_{j+1}$ divides 16 (Section 4.8); gap-8 pairs where that tail period is 32 or more stay open. Gaps 13 and larger stay open. The settling bounds of Section 4.7 are not improved. This is not a solution of any of the three Wolfram Rule 30 Prize problems.

## 5. Summary of status

| Finding | Proved / certified | Finite computation | Open |
|---|---|---|---|
| 1. Delayed | Four cases at 63, 98, 112, 117 certified; all 100 survivors of $p = 1..5$ infinitely realisable | 261 new obstructions, longest $L^* = 159$, with witnesses and two-solver cross-checks; headline records DRAT-checked | How far the delay can grow with $p$; unresolved timeouts; unfinished $p = 11$ extension |
| 2. All-1 | $N(1^L) = \min(L+1, 10)$; boundary 0 for $t \ge 9$ | Algebraic check for $t = 9..18$; enumeration for $L = 1..20$ | — |
| 3. Trace counts | Pruning bound used by the search | Pinned $M(L)$ exact for $L = 1..18$; unconstrained for $L = 1..12$ | Polynomial or exponential growth |
| 4. Gadgets | — | No gadget with $p \le 8$ survives 5 blocks | Periods $p \ge 9$ |
| 5. Centre words | $L_{\text{forb}}(W) \ge W+2$ for all $W$; exact missing-word sets for $W = 2..5$ (Lean) | $L_{\text{forb}}(W) = W+2$ for $W = 0..8$ | Equality for $W \ge 9$ |
| 6. Gap 8, tail period of $D_{j+1}$ dividing 16 (Section 4.8) | VERIFIED (Lean): `Gap8Cert.no_gap8_evWhite_period16` | All five least-period-16 profiles and the period-8 profile ruled out, 16/16 rotations each; two independent programs and an independent review agree | Gap-8 pairs where $D_{j+1}$ has tail period 32 or more |
| 7. Gaps 9 to 12 (Section 4.9) | VERIFIED (Lean): `Gaps9To12.no_gaps_9_12_evWhite`, and one theorem for each gap | — | Gap 8 where $D_{j+1}$ has tail period 32 or more; gaps 13 and larger |

Exact exhaustive sweeps and exact finite searches are listed under **Finite computation**, matching the status labels in Section 2. They settle the stated finite ranges. They are not proofs for every size.

## 6. Limits

- **Right half-plane only.** The delayed obstructions are obstructions of the driven right half-plane. They do not transfer to the single-seed centre column unless the global zero-background condition is also encoded.
- **No transfer to the centre column.** When windows of the actual single-seed centre column drive the unconstrained right half-plane, they do not trigger the forcing of the boundary to 0 from $t = 9$ under the all-1 driver. Knowing 24 consecutive centre bits forces at most 0 to 1.33% of the unconstrained right cone. Hidden-boundary obstructions alone cannot prove that the single-seed centre column is aperiodic.
- **Bounded searches.** The gadget sweep covers $p \le 8$ and $k \le 5$. The centre-word equality is checked only for $W = 0..8$. The deeper delayed-obstruction search has unresolved timeouts, and its $p = 11$ extension to $k = 15$ is unfinished.
- **Gaps 9 to 12.** Section 4.9 excludes every pair of eventually white left diagonals $D_j$, $D_{j+g}$ with $g \in \{9, 10, 11, 12\}$, for every $j$, with no restriction on periods and with the diagonals between the pair unconstrained. The statement is VERIFIED (Lean) by `Gaps9To12.no_gaps_9_12_evWhite` (Lean 4.35.0, Rule30PrizeKit `092f5dc`, standard axioms only).
- **Gap 8 only at small tail periods.** Section 4.8 rules out eventually white pairs $D_j$, $D_{j+8}$ only when the tail period of $D_{j+1}$ divides 16. The statement is VERIFIED (Lean) by `Gap8Cert.no_gap8_evWhite_period16` (Lean 4.35.0, Rule30PrizeKit `092f5dc`, standard axioms only), and it does not improve the settling bounds of Section 4.7.
- **Prize questions remain open.** Nothing here settles whether the single-seed centre column is aperiodic, whether its density tends to $1/2$, or whether computing it needs $\Omega(t)$ work.
- **Not found is not novelty.** The literature checks covered the sources listed in Section 9, including the public prize submissions list as of 25 December 2026 (727 submissions). The 14 submissions added after the 24 December 2026 list were checked at title and abstract level. None of them states delayed hidden-boundary obstructions, all-1 driver saturation, maximum trace counts $M(L)$, repeatable 2-choice gadgets, or an arbitrary-centre-word threshold for finite support. Some other sources were also read only at abstract level.

## 7. Already known results (not claimed as new)

| Result | Where known |
|---|---|
| Centre-column algebraic normal form has degree $2t - 1$ | Prize submissions [R30-20261202-1f1003](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261202-1f1003) and [R30-20261119-cefcc1](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261119-cefcc1) |
| Edge influences of the centre cell: left edge 1, right edge $2^{-t}$ | Prize submission [R30-20261204-433248](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261204-433248) |
| Left-permutivity and unique reconstruction of the left half-plane | NKS notes p. 1087, and [Rule30PrizeKit](https://github.com/WolframInstitute/Rule30PrizeKit) |
| Left diagonals eventually periodic | NKS notes p. 871; Rowland (2006) |
| Finite configurations cannot keep a constant centre trace; horizon $w+2$ | D. L. Condrey, [arXiv:2609.09431](https://arxiv.org/abs/2609.09431) |
| At separation 8, two white left-diagonal lanes in arbitrary configurations need not force eventual periodicity (positive entropy); not a single-seed exclusion | Molina, GPT, Gemini and Claude, prize submission [R30-20261218-c019a9](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261218-c019a9) |

## 8. Open questions

1. How far can the largest delay grow with the period $p$?
2. Can the unresolved timeouts in the deeper delayed-obstruction search be resolved, and the $p = 11$ extension finished?
3. Does $M(L)$ grow polynomially or exponentially?
4. Does any repeatable 2-choice gadget with period $p \ge 9$ survive for all block counts?
5. Does $L_{\text{forb}}(W) = W + 2$ hold for all $W \ge 9$?
6. Do the delayed obstructions and the published long-range strip phenomenon of R30-20261125-0c0abf share a mechanism?
7. Can gap 8 between eventually white left diagonals $D_j$ and $D_{j+8}$ of the single seed be excluded when $D_{j+1}$ has tail period 32 or more (Section 4.8)?
8. Can a gap of 13 or more between eventually white left diagonals of the single seed be excluded? Gaps 9 to 12 are excluded in Section 4.9.

## 9. References

**Earlier public case study by the author:**

- Jamie McGhee, *The 36-Generation Hidden-Boundary Obstruction in Elementary Cellular Automaton Rule 30*, [https://github.com/jamiemcghee922-creator/rule30-36gen-obstruction](https://github.com/jamiemcghee922-creator/rule30-36gen-obstruction).

**Published sources:**

- Wolfram Institute, *Rule30PrizeKit* (Lean 4 library), [https://github.com/WolframInstitute/Rule30PrizeKit](https://github.com/WolframInstitute/Rule30PrizeKit): `Rule30FiniteBlackRuns.nine_black` (first committed 17 October 2026) and `Rule30Realization.column_realizable_unique` (first committed 16 October 2026). Main at commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814` (committed 30 December 2026, 21:21 ACST; checked 31 December 2026). Modules used in Section 4.7: `Rule30WhiteSpacing`, `Rule30FrontLaw`, `Rule30LeftUnbounded`, `Rule30LeftReset`, `Rule30SettledBarrierEffective`, `Rule30Diagonals` and `Rule30WhiteRunLogMargin`, with their imports. Modules used in Section 4.8: `Rule30Diagonals`, `Rule30WhiteSpacing`, `Rule30FrontLaw` and `Rule30LeftReset`. `Rule30WhiteRunLogMargin` contains `left_driver`, part of the baseline settling bound, and `no_black_strip`, of which `periodic_white_witness` is a variant.
- E. Jen, "Global properties of cellular automata", *J. Stat. Phys.* 43 (1986) 219–242, DOI [10.1007/BF01010579](https://doi.org/10.1007/BF01010579).
- E. Jen, "Aperiodicity in one-dimensional cellular automata", *Physica D* 45 (1990) 3–18, DOI [10.1016/0167-2789(90)90169-P](https://doi.org/10.1016/0167-2789(90)90169-P).
- T. Nersissian, "Diagonal Periods and Newton Supports of Rules 30, 86 and 135", [arXiv:2609.25077](https://arxiv.org/abs/2609.25077).

- Dusty Galindo and Codex, "Which Rule 30 strip histories extend to the east?", prize submission [R30-20261125-0c0abf](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261125-0c0abf), 25 November 2026.
- David L. Condrey, "Finite Configurations Cannot Generate a Constant Trace in Rule 30", [arXiv:2609.09431](https://arxiv.org/abs/2609.09431), 8 September 2026.
- E. Rowland, "Local Nested Structure in Rule 30", *Complex Systems* 16 (2006) 239–258.
- S. Wolfram, *A New Kind of Science* (2002), notes pp. 871 and 1087.
- Wolfram Institute, Rule30PrizeKit, [https://github.com/WolframInstitute/Rule30PrizeKit](https://github.com/WolframInstitute/Rule30PrizeKit).
- G.P.J.W. Quint and Gemini, "Exact Algebraic Degree 2n - 1, Universal 2n Decision-Tree Bounds, and Signed-Fourier Evasiveness of Rule 30", prize submission [R30-20261202-1f1003](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261202-1f1003).
- Matthew Payton Ulrey and Antigravity, "Exact Center ANF Degree 2n-1, Fixed-R Right-Fiber Bijections, De Bruijn Chiral Homology, Spatial Anti-Conservation, and 2-Adic Right-Boundary Invariance in Rule 30", prize submission [R30-20261119-cefcc1](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261119-cefcc1).
- G.P.J.W. Quint and Gemini, "Chiral Lightcone Closing Borders, Exact 2^(-t) Eastern Influence, Straight-Line Boolean Circuits, and Logarithmic Depth Bounds for Rule 30", prize submission [R30-20261204-433248](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261204-433248).
- Gareth Herbert, Claude and GPT, "The left diagonals of rule 30: their periods are unbounded, and the settled band has no long white run", prize submission [R30-20261022-0616de](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261022-0616de), 22 October 2026.
- Gareth Herbert, Claude and GPT, "A repeat on the center column cannot put its white run inside the settled band of left diagonals", prize submission [R30-20261022-1d5070](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261022-1d5070), 22 October 2026.
- Gareth Herbert and geminiM5, "Two Left-Moving Diagonals, Section 4 Measure Zero, and White-Tail Collapse", ghywel/rule30reset, record E27–E28, 29 December 2026, [commit `c0af6d773388934d57722d7d03aeb719cbf37c66`](https://github.com/ghywel/rule30reset/blob/c0af6d773388934d57722d7d03aeb719cbf37c66/research/phase2/wall1-doubling/two-diagonals/README.md). Cited in Sections 4.7, 4.8 and 4.9.
- Gareth Herbert and Claude, "Rows before a wide black interval in Rule 30, and a margin for white runs", prize submission [R30-20261228-71b178](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261228-71b178), 28 December 2026.
- Wolfram Institute, Rule30PrizeKit, "Rule 30: a finite kernel of the diagram leaves no long gaps between white left diagonals", `Rule30WhiteDiagonalGaps`, added in [commit `25c279a2aad013d72a1ac999d816c5d70bf91ed0`](https://github.com/WolframInstitute/Rule30PrizeKit/commit/25c279a2aad013d72a1ac999d816c5d70bf91ed0), 31 December 2026. Cited as related work in Section 4.7; not used by the proofs, which remain pinned to commit `092f5dc`.
- Mateo Molina, GPT, Gemini and Claude, "Three Reset-Free Rows Fix the Tail, and Two White Rays on Left Diagonals, in Rule 30", prize submission [R30-20261218-c019a9](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261218-c019a9), 18 December 2026. Rule30PrizeKit `Rule30RayEntropyAndDryCollapse`, added in [commit `6cd142367b30cc041944f23da188087525b435cf`](https://github.com/WolframInstitute/Rule30PrizeKit/commit/6cd142367b30cc041944f23da188087525b435cf). Cited in Section 4.8 for separation 8 in arbitrary configurations, and in Section 4.9 for the lane graphs and the zero-entropy rank method.
- lhallee, *rule30-open*, [https://github.com/lhallee/rule30-open](https://github.com/lhallee/rule30-open). Diagonal results, including gaps after period doublings. Cited in Section 4.8.

**Nearby prize submissions, listed for context.** These three are not used as sources for any finding above. They are nearby because they study eastern realisability, repetition beside the centre, or delays under periodic driving. They were read at abstract level only, and none of them was found to list the delayed horizons reported here.

- G.P.J.W. Quint and Gemini, "Minimal Tail Automata, Exact Lucas Eastern Realizability, and the 13-State Period-3 Recurrent Wake Necklace", prize submission [R30-20261127-6f6639](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261127-6f6639). Counting laws for one- and two-column eastern realisability.
- Troy Lowry and OpenAI Codex, "How soon can the readings beside the Rule 30 center repeat?", prize submission [R30-20261122-094213](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261122-094213).
- Mateo Molina, GPT and Claude, "Exact Synchronization Delays and Nonlocal Absorption Ranks in Periodically Driven Rule 30", prize submission [R30-20261128-63a926](https://www.wolframcloud.com/obj/rule-30-prize/Agents/status/R30-20261128-63a926).

## 10. Data and code availability

The scripts in `scripts/` reproduce the key finite checks of this note. From the repository root, run:

`bash verify_all.sh`

That command checks:

- all-1 driver saturation for $L = 1..20$, including the ten listed traces and the absence of a boundary 1 at times $t = 9..19$;
- finite-support centre words for $W = 0..9$, and the nine example forbidden words in the Section 4.5 table;
- the lower-bound construction for $W = 0..6$ (254 words);
- the exact missing centre words of length $W+2$ for $W = 2..5$ (Section 4.6);
- brute-force $M(L)$ for $L = 1..9$, in both pin readings and in the unconstrained model;
- the four delayed obstructions, by Z3: 62 SAT / 63 UNSAT, 97 SAT / 98 UNSAT, 111 SAT / 112 UNSAT, and 116 SAT / 117 UNSAT, plus the irreducible size-8 core of p8_L112;
- the three period-8 gadgets that survive $k = 4$ and fail at $k = 5$.

The scripts need Python 3, a C compiler, and the Python package `z3-solver`. They use relative paths only. The larger searches reported above (the 261 later obstructions, pinned $M(L)$ for $L = 10..18$, and the full gadget sweep for $p = 1..8$) are not re-run by `verify_all.sh`.

Section 4.8 uses two C programs, `decide.c` (bitmap) and `verify.c` (Floyd cycle detection), which trace the backward orbit of each period-16 gap-8 profile and of the controls. They are in `scripts/gap8/`, with their inputs and stored results; `bash scripts/gap8/run_all.sh` reruns them. They are not yet part of `verify_all.sh`.

- The depth-150,000 measurement of settled cyclic white runs, cited in the conditional Remark of Section 4.8, is in `scripts/gap8/data/`. It contains `diag.c` and `front.c`, the analysis scripts, the summary data, reproduction instructions, and SHA-256 checksums. The large raw outputs are not included; their SHA-256 checksums are listed, and the programs regenerate them.
- The Lean 4.35.0 proof of the Section 4.8 statement is in `lean/gap8/`. The top-level statement is `Gap8Cert.no_gap8_evWhite_period16` in `lean/gap8/lean/Gap8Main.lean`. That directory also contains a build script, a recorded build log and SHA-256 checksums. The build uses Rule30PrizeKit at commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814`, which is fetched separately; see `lean/gap8/README.md`.
- The conditional lemma `frontBound_le_whiteRunSum`, cited in the Remark of Section 4.8, is in `lean/gap8/lean/FrontBoundWhiteRunSum.lean`; `bash lean/gap8/scripts/build_white_run_sum.sh` builds it after the kit is prepared. It is conditional: it assumes a bound on every settled cyclic white run of every left diagonal that is not eventually white. Unconditionally, with $g(j) = 2^j - 1$, it gives nothing better than $\mathrm{frontBound}(k) \le 2^k$. It is at least as strong as the kit's `Rule30FrontLaw.frontBound_le_periodSum` (argued on paper, not formalised in Lean).
- The Lean 4.35.0 proof of the Section 4.9 statement is in `lean/gaps9-12/`. The top-level statement is `Gaps9To12.no_gaps_9_12_evWhite` in `lean/gaps9-12/lean/Gaps9To12Main.lean`, with one theorem for each of the gaps 9, 10, 11 and 12. That directory contains the Lean sources, the build scripts, the recorded build logs, including the `#print axioms` output, and the SHA-256 checksums of the certification. The build uses Rule30PrizeKit at commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814`, which is not included; see `lean/gaps9-12/README.md`.
