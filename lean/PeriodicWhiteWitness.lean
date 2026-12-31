import Ruliology.CellularAutomata.Rule30Diagonals

/-!
Author: Jamie McGhee. No novelty claim.

If the left diagonal `r` repeats with period `P ≥ 1` from time `s` on, then
some cell among the left diagonals `r - 2P, …, r` is white at time `s`.
A variant of the kit's `Rule30WhiteRunLogMargin.no_black_strip`.
-/

set_option autoImplicit false

namespace LeftSettling

open Ruliology.CellularAutomata Rule30Diagonals

theorem periodic_white_witness (s r P : Nat) (hP : 1 ≤ P) (hr : 2 * P ≤ r)
    (hper : ∀ t, s ≤ t → D r (t + P) = D r t) :
    ∃ d, r - 2 * P ≤ d ∧ d ≤ r ∧ D d s = false := by
  apply Classical.byContradiction
  intro hne
  have hb : ∀ d, r - 2 * P ≤ d → d ≤ r → D d s = true := by
    intro d h1 h2
    cases h : D d s with
    | false => exact False.elim (hne ⟨d, h1, h2, h⟩)
    | true => rfl
  have hw : ∀ k, 1 ≤ k → k ≤ P → ∀ d, r - 2 * P + 2 * k ≤ d → d ≤ r →
      D d (s + k) = false := by
    intro k hk
    induction k with
    | zero => omega
    | succ k ih =>
      intro hkP d h1 h2
      have hd : d = (d - 2) + 2 := by omega
      rw [show s + (k + 1) = (s + k) + 1 by omega, hd, D_step]
      cases k with
      | zero =>
        simp only [Nat.add_zero]
        rw [hb (d - 2) (by omega) (by omega), hb (d - 2 + 1) (by omega) (by omega),
          hb (d - 2 + 2) (by omega) (by omega)]
        rfl
      | succ k' =>
        rw [ih (by omega) (by omega) (d - 2) (by omega) (by omega),
          ih (by omega) (by omega) (d - 2 + 1) (by omega) (by omega),
          ih (by omega) (by omega) (d - 2 + 2) (by omega) (by omega)]
        rfl
  have h0 := hw P hP (Nat.le_refl P) r (by omega) (Nat.le_refl r)
  rw [hper s (Nat.le_refl s), hb r (by omega) (Nat.le_refl r)] at h0
  cases h0

#print axioms periodic_white_witness

end LeftSettling
