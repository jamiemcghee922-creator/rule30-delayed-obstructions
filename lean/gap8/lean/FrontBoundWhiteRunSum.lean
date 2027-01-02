module

public import Ruliology.CellularAutomata.Rule30FrontLaw
public import Ruliology.CellularAutomata.Rule30LeftReset

/-!
# frontBound_le_whiteRunSum

A conditional reduction: the bound `g` is an assumption, not proved here.

If `g j` bounds the white runs of every non-eventually-white left diagonal `D j` from its front
time on, then `frontBound k ≤ 1 + ∑_{j<k} (g j + 1)`. Eventually white diagonals (white gates)
need no bound on `g`: from their front time on they are white, so they never reset the front.

The instance `g j = 2 ^ j - 1` shows that the hypothesis is satisfiable. It gives exactly
`frontBound k ≤ 2 ^ k`, the kit's existing `Rule30FrontLaw.frontBound_le_two_pow`.
-/

@[expose] public section

namespace Ruliology.CellularAutomata
namespace FrontBoundWhiteRunSum

open Rule30Diagonals Rule30FrontLaw Rule30LeftReset

/-- `WhiteRunBoundedFrom g j s`: from every time `t ≥ s`, `D j` is black somewhere in
`[t, t + g j]`. Equivalently, every white run of `D j`, from time `s` on (including the tail
of a run already under way at `s`), has length at most `g j`. -/
def WhiteRunBoundedFrom (g : Nat → Nat) (j s : Nat) : Prop :=
  ∀ t, s ≤ t → ∃ d, d ≤ g j ∧ D j (t + d) = true

/-- Running sum `1 + ∑_{j<k} (g j + 1)`, defined without Mathlib (kit `periodSum` style). -/
def whiteRunSum (g : Nat → Nat) : Nat → Nat
  | 0 => 1
  | k + 1 => whiteRunSum g k + (g k + 1)

theorem whiteRunSum_mono (g : Nat → Nat) (k : Nat) : whiteRunSum g k ≤ whiteRunSum g (k + 1) := by
  simp only [whiteRunSum]; omega

/-- An eventually white diagonal is white from its front time on: it is periodic with period
`2 ^ j` from `frontBound j`, and a periodic tail that is eventually white is white throughout. -/
theorem evWhite_from_frontBound {j : Nat} (hw : EvWhite (D j)) :
    ∀ t, frontBound j ≤ t → D j t = false := by
  obtain ⟨T, hT⟩ := hw
  intro t ht
  have h1 : T ≤ t + T * 2 ^ j := by
    have : T ≤ T * 2 ^ j := Nat.le_mul_of_pos_right T (Nat.pow_pos (by decide : 0 < 2))
    omega
  have h2 := hT _ h1
  rw [← D_shift_mul (j := j) T t ht]
  exact h2

/-- A diagonal that is not eventually white has a black cell at or after every time. -/
theorem exists_black_after {j : Nat} (hw : ¬ EvWhite (D j)) (s : Nat) :
    ∃ u, s ≤ u ∧ D j u = true := by
  apply Classical.byContradiction
  intro h
  apply hw
  refine ⟨s, fun t ht => ?_⟩
  cases hD : D j t
  · rfl
  · exact absurd ⟨t, ht, hD⟩ h

/-- One front step, non-white middle diagonal: the first black cell of `D (j+1)` at or after
`m = max (frontBound j) (frontBound (j+1))` lies in `[m, m + g (j+1)]`. -/
theorem frontBound_step_le_whiteRun {g : Nat → Nat} {j : Nat}
    (hg : WhiteRunBoundedFrom g (j + 1) (frontBound (j + 1)))
    (hne : ¬ EvWhite (D (j + 1))) :
    frontBound (j + 2) ≤ max (frontBound j) (frontBound (j + 1)) + (g (j + 1) + 1) := by
  have hex := exists_black_after hne (max (frontBound j) (frontBound (j + 1)))
  obtain ⟨u, hu, hblack, hwhite, hR⟩ := frontBound_reset hex
  obtain ⟨d, hd, hdb⟩ := hg (max (frontBound j) (frontBound (j + 1))) (Nat.le_max_right _ _)
  have hule : u ≤ max (frontBound j) (frontBound (j + 1)) + d := by
    apply Classical.byContradiction
    intro hgt
    have := hwhite (max (frontBound j) (frontBound (j + 1)) + d) (by omega) (by omega)
    rw [hdb] at this
    exact Bool.noConfusion this
  omega

/-- One front step, white gate: no increase. -/
theorem frontBound_step_white_gate {j : Nat} (hw : EvWhite (D (j + 1))) :
    frontBound (j + 2) = max (frontBound j) (frontBound (j + 1)) := by
  apply frontBound_white
  rintro ⟨u, hu, hblack⟩
  have h := evWhite_from_frontBound hw u (by omega)
  rw [h] at hblack
  exact Bool.noConfusion hblack

/-- **Main statement.** If `g j` bounds the white runs of `D j` from `frontBound j` on, for every
diagonal that is not eventually white, then `frontBound k ≤ 1 + ∑_{j<k} (g j + 1)`. -/
theorem frontBound_le_whiteRunSum (g : Nat → Nat)
    (hg : ∀ j, ¬ EvWhite (D j) → WhiteRunBoundedFrom g j (frontBound j)) :
    ∀ k, frontBound k ≤ whiteRunSum g k := by
  have pair : ∀ k, frontBound k ≤ whiteRunSum g k ∧
      frontBound (k + 1) ≤ whiteRunSum g (k + 1) := by
    intro k
    induction k with
    | zero =>
      refine ⟨?_, ?_⟩
      · simp [frontBound, whiteRunSum]
      · show frontBound 1 ≤ whiteRunSum g 0 + (g 0 + 1)
        simp [frontBound, whiteRunSum]
    | succ k ih =>
      obtain ⟨h0, h1⟩ := ih
      refine ⟨h1, ?_⟩
      show frontBound (k + 2) ≤ whiteRunSum g (k + 1 + 1)
      have hS : whiteRunSum g (k + 1 + 1) = whiteRunSum g (k + 1) + (g (k + 1) + 1) := rfl
      have hm := whiteRunSum_mono g k
      by_cases hw : EvWhite (D (k + 1))
      · rw [frontBound_step_white_gate hw]
        omega
      · have hstep := frontBound_step_le_whiteRun (j := k) (hg (k + 1) hw) hw
        omega
  exact fun k => (pair k).1

/-- If a window of `2 ^ j` consecutive times starting at `t ≥ frontBound j` is all white,
then `D j` is white from `t` on (periodicity from the front bound). -/
theorem white_forever_of_window {j t : Nat} (ht : frontBound j ≤ t)
    (hw : ∀ d, d < 2 ^ j → D j (t + d) = false) : ∀ s, t ≤ s → D j s = false := by
  intro s hs
  obtain ⟨q, hq⟩ : ∃ q, s - t = q * 2 ^ j + (s - t) % 2 ^ j :=
    ⟨(s - t) / 2 ^ j, (Nat.div_add_mod' _ _).symm⟩
  have hmod : (s - t) % 2 ^ j < 2 ^ j := Nat.mod_lt _ (Nat.pow_pos (by decide))
  have hper := D_shift_mul (j := j) q (t + (s - t) % 2 ^ j) (by omega)
  rw [show t + (s - t) % 2 ^ j + q * 2 ^ j = s by omega] at hper
  rw [hper]
  exact hw _ hmod

/-- `g j = 2 ^ j - 1` satisfies the hypothesis `hg`. -/
theorem hg_pow (j : Nat) (_ : ¬ EvWhite (D j)) :
    WhiteRunBoundedFrom (fun j => 2 ^ j - 1) j (frontBound j) := by
  intro t ht
  apply Classical.byContradiction
  intro hno
  apply ‹¬ EvWhite (D j)›
  refine ⟨t, white_forever_of_window ht ?_⟩
  intro d hd
  have hpos : 1 ≤ 2 ^ j := Nat.one_le_two_pow
  have hd' : d ≤ 2 ^ j - 1 := by omega
  cases hD : D j (t + d)
  · rfl
  · exact absurd ⟨d, hd', hD⟩ hno

/-- Hence the hypothesis is satisfiable, and the reduction yields an unconditional bound. -/
theorem frontBound_le_whiteRunSum_pow (k : Nat) :
    frontBound k ≤ whiteRunSum (fun j => 2 ^ j - 1) k :=
  frontBound_le_whiteRunSum _ hg_pow k

theorem whiteRunSum_pow : ∀ k, whiteRunSum (fun j => 2 ^ j - 1) k = 2 ^ k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    show whiteRunSum (fun j => 2 ^ j - 1) k + (2 ^ k - 1 + 1) = 2 ^ (k + 1)
    rw [ih, Nat.pow_succ]
    have : 1 ≤ 2 ^ k := Nat.one_le_two_pow
    omega

/-- The instance recovers exactly the kit's `frontBound_le_two_pow`. -/
theorem frontBound_le_two_pow_of_whiteRunSum (k : Nat) : frontBound k ≤ 2 ^ k := by
  have := frontBound_le_whiteRunSum_pow k
  rwa [whiteRunSum_pow] at this

end FrontBoundWhiteRunSum
end Ruliology.CellularAutomata
