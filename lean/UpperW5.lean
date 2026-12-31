import UpperW234

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

/-
  rule30-delayed-obstructions, Finding 5 — UPPER bound for W = 5.

  Model: standard elementary Rule 30 on the bi-infinite integer line Z,
    x(t+1, j) = x(t, j-1) XOR (x(t, j) OR x(t, j+1)),
  with no boundary and no driver. Imported unchanged from UpperW234.lean.
  All initial rows supported on [-5, 5] (2048 rows); centre words of length 7.

  NOT about Wolfram's single-seed prize problems.
  Zero Mathlib dependencies. All finite checks use kernel `decide` (no `native_decide`).
-/

/-- The five missing length-7 centre words for W = 5, in the order `missingWords` lists them:
    `0000001 1001111 1101111 0111111 1111111`. -/
def W5Missing : List (List Bool) :=
  [[false, false, false, false, false, false, true],
   [true, false, false, true, true, true, true],
   [true, true, false, true, true, true, true],
   [false, true, true, true, true, true, true],
   [true, true, true, true, true, true, true]]

/-- Combined finite certificate, so the enumeration is checked once per phase. -/
theorem W5_certificate :
    missingWords 5 = W5Missing ∧ (occurring 5).length = 123 := by
  decide +kernel

/-- The missing length-7 words for W = 5 are exactly the five words of `W5Missing`. -/
theorem W5_missingWords : missingWords 5 =
    [[false, false, false, false, false, false, true],
     [true, false, false, true, true, true, true],
     [true, true, false, true, true, true, true],
     [false, true, true, true, true, true, true],
     [true, true, true, true, true, true, true]] :=
  W5_certificate.1

/-- Exactly 123 of the 128 length-7 centre words occur for W = 5. -/
theorem W5_occurring_count : (occurring 5).length = 123 :=
  W5_certificate.2

/-- `0000001` never occurs as a length-7 centre word for W = 5. -/
theorem W5_forbidden :
    ∀ x : Int → Bool, supported 5 x →
      centreWord x 7 ≠ [false, false, false, false, false, false, true] :=
  (forbidden_iff_mem_missing 5 [false, false, false, false, false, false, true] rfl).mpr
    (by rw [W5_missingWords]; decide)

/-- Exact characterisation for W = 5: a length-7 word is forbidden for rows
    supported on [-5, 5] iff it is one of the five listed words. -/
theorem W5_forbidden_iff (w : List Bool) (hw : w.length = 7) :
    (∀ x : Int → Bool, supported 5 x → centreWord x 7 ≠ w) ↔
      w ∈ [[false, false, false, false, false, false, true],
           [true, false, false, true, true, true, true],
           [true, true, false, true, true, true, true],
           [false, true, true, true, true, true, true],
           [true, true, true, true, true, true, true]] := by
  rw [forbidden_iff_mem_missing 5 w hw, W5_missingWords]

#print axioms W5_certificate
#print axioms W5_missingWords
#print axioms W5_occurring_count
#print axioms W5_forbidden
#print axioms W5_forbidden_iff
