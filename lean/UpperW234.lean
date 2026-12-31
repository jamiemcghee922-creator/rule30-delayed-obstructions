set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

/-
  rule30-delayed-obstructions, Finding 5 — UPPER bound for W = 2, 3, 4.

  Model:
    Standard elementary Rule 30 on the bi-infinite integer line Z,
      x(t+1, j) = x(t, j-1) XOR (x(t, j) OR x(t, j+1)),
    with no boundary and no driver.
    Centre-column word of length n = [x(0, 0), x(1, 0), ..., x(n-1, 0)].
    "Supported on [-W, W]" means x(0, j) = false for every j with |j| > W.

  Scope:
    - Formally proved here: for W = 2, 3, 4, the exact set of centre words of
      length W + 2 that occur from no initial row supported on [-W, W], and hence
      that some length-(W + 2) word is forbidden (the upper half of Finding 5
      for these three W).
    - NOT proved: the upper half for general W.
    - This is NOT about Wolfram's single-seed prize problems.

  Zero Mathlib dependencies; pure core Lean 4.35.0.  All finite checks use
  kernel `decide` (no `native_decide`).
-/

/-! ### Core model definitions -/

/-- One Rule 30 step on a bi-infinite row. -/
def step (x : Int → Bool) : Int → Bool :=
  fun j => xor (x (j - 1)) (x j || x (j + 1))

/-- The row after `t` steps. -/
def evolve (x : Int → Bool) : Nat → (Int → Bool)
  | 0 => x
  | t + 1 => step (evolve x t)

/-- Centre-column word of length `n`, starting at time 0. -/
def centreWord (x : Int → Bool) (n : Nat) : List Bool :=
  (List.range n).map (fun t => evolve x t 0)

/-- `x` is zero outside [-W, W]. -/
def supported (W : Nat) (x : Int → Bool) : Prop :=
  ∀ j : Int, (j < -(W : Int) ∨ (W : Int) < j) → x j = false

/-! ### Finite reduction -/

/-- The row whose values on columns -W, ..., W are `l[0], ..., l[2W]`
    (so `l[i]` sits at column `i - W`), and 0 elsewhere. -/
def rowOfList (W : Nat) (l : List Bool) : Int → Bool :=
  fun j => if -(W : Int) ≤ j ∧ j ≤ (W : Int) then l.getD (j + W).toNat false else false

/-- All bit lists of length `n`. -/
def allBits : Nat → List (List Bool)
  | 0 => [[]]
  | n + 1 => (allBits n).flatMap fun l => [false :: l, true :: l]

/-- The 2W+1 window values of `x` on [-W, W], left to right. -/
def window (W : Nat) (x : Int → Bool) : List Bool :=
  (List.range (2 * W + 1)).map fun i => x (Int.ofNat i - (W : Int))

theorem allBits_length : ∀ (n : Nat) (l : List Bool), l ∈ allBits n → l.length = n
  | 0, l, h => by
      simp [allBits] at h
      simp [h]
  | n + 1, l, h => by
      simp only [allBits, List.mem_flatMap] at h
      obtain ⟨l', hl', hl⟩ := h
      have ih := allBits_length n l' hl'
      simp at hl
      rcases hl with rfl | rfl <;> simp [ih]

theorem mem_allBits : ∀ (l : List Bool), l ∈ allBits l.length
  | [] => by simp [allBits]
  | b :: l => by
      have ih := mem_allBits l
      simp only [List.length_cons, allBits, List.mem_flatMap]
      refine ⟨l, ih, ?_⟩
      cases b <;> simp

theorem window_length (W : Nat) (x : Int → Bool) : (window W x).length = 2 * W + 1 := by
  simp [window]

/-- Completeness: every row supported on [-W, W] is `rowOfList W` of its window. -/
theorem supported_eq_rowOfList (W : Nat) (x : Int → Bool) (hx : supported W x) :
    x = rowOfList W (window W x) := by
  funext j
  by_cases hin : -(W : Int) ≤ j ∧ j ≤ (W : Int)
  · have hidx : ((j + W).toNat) < 2 * W + 1 := by omega
    have hcast : (((j + W).toNat : Nat) : Int) = j + W := Int.toNat_of_nonneg (by omega)
    have hlen : (j + W).toNat < (window W x).length := by rw [window_length]; exact hidx
    rw [rowOfList]
    simp only [hin]
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlen, Option.getD_some]
    simp only [window, List.getElem_map, List.getElem_range]
    congr 1
    have e : Int.ofNat (j + ↑W).toNat = (((j + ↑W).toNat : Nat) : Int) := rfl
    omega
  · have hout : j < -(W : Int) ∨ (W : Int) < j := by omega
    rw [hx j hout]
    simp [rowOfList, hin]

/-- Reduction lemma: a property of centre words holds for every supported row
    iff it holds for `rowOfList W l` for every bit list `l` of length 2W+1. -/
theorem forall_supported_iff (W n : Nat) (P : List Bool → Prop) :
    (∀ x : Int → Bool, supported W x → P (centreWord x n)) ↔
    (∀ l ∈ allBits (2 * W + 1), P (centreWord (rowOfList W l) n)) := by
  constructor
  · intro h l _
    apply h
    intro j hj
    have : ¬ (-(W : Int) ≤ j ∧ j ≤ (W : Int)) := by omega
    simp [rowOfList, this]
  · intro h x hx
    rw [supported_eq_rowOfList W x hx]
    apply h
    have := mem_allBits (window W x)
    rwa [window_length] at this

/-! ### Computed sets of occurring and missing words -/

/-- Centre words of length `W + 2` that occur from some row supported on [-W, W]
    (with duplicates removed). -/
def occurring (W : Nat) : List (List Bool) :=
  ((allBits (2 * W + 1)).map fun l => centreWord (rowOfList W l) (W + 2)).eraseDups

/-- Centre words of length `W + 2` that occur from no row supported on [-W, W]. -/
def missingWords (W : Nat) : List (List Bool) :=
  (allBits (W + 2)).filter fun w => !(occurring W).contains w

theorem mem_occurring (W : Nat) (w : List Bool) :
    w ∈ occurring W ↔ ∃ l ∈ allBits (2 * W + 1), centreWord (rowOfList W l) (W + 2) = w := by
  simp [occurring, List.mem_eraseDups, List.mem_map]

/-- General link: for a word `w` of length `W + 2`, `w` is forbidden for every row
    supported on [-W, W] iff `w` is in the computed list `missingWords W`. -/
theorem forbidden_iff_mem_missing (W : Nat) (w : List Bool) (hw : w.length = W + 2) :
    (∀ x : Int → Bool, supported W x → centreWord x (W + 2) ≠ w) ↔ w ∈ missingWords W := by
  rw [forall_supported_iff W (W + 2) (fun v => v ≠ w)]
  have hmem : w ∈ allBits (W + 2) := by rw [← hw]; exact mem_allBits w
  simp only [missingWords, List.mem_filter, Bool.not_eq_eq_eq_not, Bool.not_true,
    List.contains_eq_mem, decide_eq_false_iff_not, mem_occurring]
  constructor
  · intro h
    exact ⟨hmem, fun ⟨l, hl, heq⟩ => h l hl heq⟩
  · rintro ⟨_, h⟩ l hl heq
    exact h ⟨l, hl, heq⟩

/-! ### W = 2 -/

/-- The missing length-4 words for W = 2 are exactly `1110`. -/
theorem W2_missingWords : missingWords 2 = [[true, true, true, false]] := by decide

theorem W2_occurring_count : (occurring 2).length = 15 := by decide

/-- `1110` never occurs as a length-4 centre word for W = 2. -/
theorem W2_forbidden :
    ∀ x : Int → Bool, supported 2 x → centreWord x 4 ≠ [true, true, true, false] :=
  (forall_supported_iff 2 4 (fun v => v ≠ [true, true, true, false])).mpr (by decide)

/-- Exact characterisation for W = 2: a length-4 word is forbidden for rows
    supported on [-2, 2] iff it is `1110`. -/
theorem W2_forbidden_iff (w : List Bool) (hw : w.length = 4) :
    (∀ x : Int → Bool, supported 2 x → centreWord x 4 ≠ w) ↔
      w = [true, true, true, false] := by
  rw [forbidden_iff_mem_missing 2 w hw, W2_missingWords]
  simp

/-! ### W = 3 -/

/-- The missing length-5 words for W = 3 are exactly
    `11010 10110 00001 10011 01011 01111 11111` (in the order `missingWords` lists them). -/
theorem W3_missingWords : missingWords 3 =
    [[true, true, false, true, false], [true, false, true, true, false],
     [false, false, false, false, true], [true, false, false, true, true],
     [false, true, false, true, true], [false, true, true, true, true],
     [true, true, true, true, true]] := by decide

theorem W3_occurring_count : (occurring 3).length = 25 := by decide

/-- `00001` never occurs as a length-5 centre word for W = 3. -/
theorem W3_forbidden :
    ∀ x : Int → Bool, supported 3 x → centreWord x 5 ≠ [false, false, false, false, true] :=
  (forall_supported_iff 3 5 (fun v => v ≠ [false, false, false, false, true])).mpr (by decide)

/-- Exact characterisation for W = 3: a length-5 word is forbidden for rows
    supported on [-3, 3] iff it is one of the seven listed words. -/
theorem W3_forbidden_iff (w : List Bool) (hw : w.length = 5) :
    (∀ x : Int → Bool, supported 3 x → centreWord x 5 ≠ w) ↔
      w ∈ [[true, true, false, true, false], [true, false, true, true, false],
           [false, false, false, false, true], [true, false, false, true, true],
           [false, true, false, true, true], [false, true, true, true, true],
           [true, true, true, true, true]] := by
  rw [forbidden_iff_mem_missing 3 w hw, W3_missingWords]

/-! ### W = 4 -/

/-- The missing length-6 words for W = 4 are exactly
    `001110 011110 111110 111011 010111` (in the order `missingWords` lists them). -/
theorem W4_missingWords : missingWords 4 =
    [[false, false, true, true, true, false], [false, true, true, true, true, false],
     [true, true, true, true, true, false], [true, true, true, false, true, true],
     [false, true, false, true, true, true]] := by decide

theorem W4_occurring_count : (occurring 4).length = 59 := by decide

/-- `111110` never occurs as a length-6 centre word for W = 4. -/
theorem W4_forbidden :
    ∀ x : Int → Bool, supported 4 x →
      centreWord x 6 ≠ [true, true, true, true, true, false] :=
  (forall_supported_iff 4 6 (fun v => v ≠ [true, true, true, true, true, false])).mpr (by decide)

/-- Exact characterisation for W = 4: a length-6 word is forbidden for rows
    supported on [-4, 4] iff it is one of the five listed words. -/
theorem W4_forbidden_iff (w : List Bool) (hw : w.length = 6) :
    (∀ x : Int → Bool, supported 4 x → centreWord x 6 ≠ w) ↔
      w ∈ [[false, false, true, true, true, false], [false, true, true, true, true, false],
           [true, true, true, true, true, false], [true, true, true, false, true, true],
           [false, true, false, true, true, true]] := by
  rw [forbidden_iff_mem_missing 4 w hw, W4_missingWords]

#print axioms supported_eq_rowOfList
#print axioms forall_supported_iff
#print axioms forbidden_iff_mem_missing
#print axioms W2_missingWords
#print axioms W2_occurring_count
#print axioms W2_forbidden
#print axioms W2_forbidden_iff
#print axioms W3_missingWords
#print axioms W3_occurring_count
#print axioms W3_forbidden
#print axioms W3_forbidden_iff
#print axioms W4_missingWords
#print axioms W4_occurring_count
#print axioms W4_forbidden
#print axioms W4_forbidden_iff
