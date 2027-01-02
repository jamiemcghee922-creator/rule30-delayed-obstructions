import SeedEdge

/-!
# ProfileEnumCore: White-spacing gaps 1–4, forward 16-periodicity propagation, and
# soundness of the 2^16 backward-7 gap-8 profile classifier.
-/

set_option autoImplicit false

namespace Gap8Cert

open Ruliology.CellularAutomata.Rule30Diagonals
open Ruliology.CellularAutomata.Rule30LeftReset

/-! ### Gaps 1–4 white spacing (self-contained from `Rule30Diagonals` + `Rule30LeftReset`) -/

def EvBlack (f : Nat → Bool) : Prop := ∃ T, ∀ t, T ≤ t → f t = true

theorem not_white_black {f : Nat → Bool} (hw : EvWhite f) (hb : EvBlack f) : False := by
  obtain ⟨T, hT⟩ := hw
  obtain ⟨S, hS⟩ := hb
  have h1 := hT (max T S) (by omega)
  have h2 := hS (max T S) (by omega)
  rw [h2] at h1
  contradiction

theorem white_index_ge_two {j : Nat} (h : EvWhite (D j)) : 2 ≤ j := by
  obtain ⟨T, hT⟩ := h
  match j with
  | 0 => have := hT T (by omega); rw [D_zero] at this; contradiction
  | 1 => have := hT (T + 1) (by omega); rw [D_one] at this; contradiction
  | j + 2 => omega

theorem white_before_black {j : Nat} (hb : EvBlack (D (j + 2))) : EvWhite (D j) := by
  obtain ⟨T, hT⟩ := hb
  refine ⟨T, fun t ht => ?_⟩
  have hs := D_step j t
  rw [hT t ht, hT (t + 1) (by omega)] at hs
  cases h : D j t <;> simp [h] at hs ⊢

theorem no_white_gap_one : ∀ j : Nat, ¬ (EvWhite (D j) ∧ EvWhite (D (j + 1)))
  | 0, ⟨h0, _⟩ => by
    have := white_index_ge_two h0; omega
  | j + 1, ⟨h1, h2⟩ => by
    obtain ⟨T1, hT1⟩ := h1
    obtain ⟨T2, hT2⟩ := h2
    have h0 : EvWhite (D j) := by
      refine ⟨max T1 T2, fun t ht => ?_⟩
      rw [D_white_of_eq hT2 t (by omega)]
      exact hT1 t (by omega)
    exact no_white_gap_one j ⟨h0, ⟨T1, hT1⟩⟩

theorem black_after_white {j : Nat} (hw : EvWhite (D j)) : EvBlack (D (j + 2)) := by
  obtain ⟨T, hT⟩ := hw
  have hnw : ¬ EvWhite (D (j + 1)) := fun h1 => no_white_gap_one j ⟨⟨T, hT⟩, h1⟩
  have hex : ∃ t0, T ≤ t0 ∧ D (j + 1) t0 = true := by
    apply Classical.byContradiction
    intro hne
    apply hnw
    refine ⟨T, fun t ht => ?_⟩
    cases h : D (j + 1) t
    · rfl
    · exact False.elim (hne ⟨t, ht, h⟩)
  obtain ⟨t0, ht0, hb0⟩ := hex
  refine ⟨t0 + 1, fun t ht => ?_⟩
  obtain ⟨n, rfl⟩ : ∃ n, t = t0 + 1 + n := ⟨t - (t0 + 1), by omega⟩
  induction n with
  | zero =>
    have hs := D_step j t0
    rw [hT t0 ht0, hb0] at hs
    simpa using hs
  | succ n ih =>
    have hs := D_step j (t0 + 1 + n)
    rw [hT (t0 + 1 + n) (by omega), ih (by omega)] at hs
    simpa [Nat.add_assoc] using hs

theorem no_black_pair (j : Nat) : ¬ (EvBlack (D (j + 2)) ∧ EvBlack (D (j + 3))) := by
  rintro ⟨h1, h2⟩
  exact no_white_gap_one j ⟨white_before_black h1, white_before_black (j := j + 1) h2⟩

theorem no_white_gap_two (j : Nat) : ¬ (EvWhite (D j) ∧ EvWhite (D (j + 2))) := by
  rintro ⟨h1, h2⟩
  exact not_white_black h2 (black_after_white h1)

theorem no_white_gap_three (j : Nat) : ¬ (EvWhite (D j) ∧ EvWhite (D (j + 3))) := by
  rintro ⟨hw, ⟨T, hT⟩⟩
  have hj := white_index_ge_two hw
  obtain ⟨S, hS⟩ := black_after_white hw
  have hb : EvBlack (D (j + 1)) := by
    refine ⟨max T S, fun t ht => ?_⟩
    rw [D_white_of_eq (j := j + 1) hT t (by omega)]
    exact hS t (by omega)
  have hn := no_black_pair (j - 1)
  have he1 : j - 1 + 2 = j + 1 := by omega
  have he2 : j - 1 + 3 = j + 2 := by omega
  rw [he1, he2] at hn
  exact hn ⟨hb, ⟨S, hS⟩⟩

theorem no_white_gap_four (j : Nat) : ¬ (EvWhite (D j) ∧ EvWhite (D (j + 4))) := by
  rintro ⟨hw, ⟨T, hT⟩⟩
  obtain ⟨S, hS⟩ := black_after_white hw
  have hb : EvBlack (D (j + 3)) := by
    refine ⟨max T S, fun t ht => ?_⟩
    rw [← D_white_of_eq (j := j + 2) hT t (by omega)]
    exact hS t (by omega)
  exact no_black_pair j ⟨⟨S, hS⟩, hb⟩

theorem evPeriodic_step_of_not_white {j p : Nat}
    (h0 : EvPeriodic p (D j)) (h1 : EvPeriodic p (D (j + 1))) (hnw : ¬ EvWhite (D (j + 1))) :
    EvPeriodic p (D (j + 2)) := by
  rcases D_evper_or_evwhite h0 h1 with h2 | hw
  · exact h2
  · exact False.elim (hnw hw)

/-- If `D j` and `D (j + 8)` are eventually white and `D (j + 1)` is eventually 16-periodic,
    then ALL diagonals `D 0 .. D (j + 8)` share a common cutoff `T ≥ 1` where they are
    16-periodic and `D j`, `D (j + 8)` are all-false. -/
theorem gap8_common_cutoff {j : Nat}
    (hj : EvWhite (D j)) (hj8 : EvWhite (D (j + 8))) (hp : EvPeriodic 16 (D (j + 1))) :
    ∃ T : Nat, 1 ≤ T ∧
      (∀ t, T ≤ t → D j t = false) ∧
      (∀ t, T ≤ t → D (j + 8) t = false) ∧
      (∀ m, m ≤ j + 8 → ∀ t, T ≤ t → D m (t + 16) = D m t) := by
  have hnw1 : ¬ EvWhite (D (j + 1)) := fun h => no_white_gap_one j ⟨hj, h⟩
  have hnw2 : ¬ EvWhite (D (j + 2)) := fun h => no_white_gap_two j ⟨hj, h⟩
  have hnw3 : ¬ EvWhite (D (j + 3)) := fun h => no_white_gap_three j ⟨hj, h⟩
  have hnw4 : ¬ EvWhite (D (j + 4)) := fun h => no_white_gap_four j ⟨hj, h⟩
  have hnw5 : ¬ EvWhite (D (j + 5)) := fun h => no_white_gap_three (j + 5) ⟨h, hj8⟩
  have hnw6 : ¬ EvWhite (D (j + 6)) := fun h => no_white_gap_two (j + 6) ⟨h, hj8⟩
  have hnw7 : ¬ EvWhite (D (j + 7)) := fun h => no_white_gap_one (j + 7) ⟨h, hj8⟩
  have hp0 : EvPeriodic 16 (D j) := evPeriodic_of_evWhite hj
  have hp2 : EvPeriodic 16 (D (j + 2)) := evPeriodic_step_of_not_white hp0 hp hnw1
  have hp3 : EvPeriodic 16 (D (j + 3)) := evPeriodic_step_of_not_white hp hp2 hnw2
  have hp4 : EvPeriodic 16 (D (j + 4)) := evPeriodic_step_of_not_white hp2 hp3 hnw3
  have hp5 : EvPeriodic 16 (D (j + 5)) := evPeriodic_step_of_not_white hp3 hp4 hnw4
  have hp6 : EvPeriodic 16 (D (j + 6)) := evPeriodic_step_of_not_white hp4 hp5 hnw5
  have hp7 : EvPeriodic 16 (D (j + 7)) := evPeriodic_step_of_not_white hp5 hp6 hnw6
  have hp8 : EvPeriodic 16 (D (j + 8)) := evPeriodic_step_of_not_white hp6 hp7 hnw7
  obtain ⟨Tw, hTw⟩ := hj
  obtain ⟨Tw8, hTw8⟩ := hj8
  obtain ⟨T, hTge, hTper⟩ := evPeriodic_downward (p := 16) (max Tw Tw8) (j + 7) hp7 hp8
  refine ⟨T, by omega, fun t ht => hTw t (by omega), fun t ht => hTw8 t (by omega), hTper⟩

/-! ### Backward-7 enumeration checker and soundness -/

@[inline] def bwd7 (s : UInt32) : UInt32 :=
  bwd (bwd (bwd (bwd (bwd (bwd (bwd s))))))

theorem bwd7_eq_iter (s : UInt32) : bwd7 s = iter bwd 7 s := rfl

def isCanonState (s : UInt32) : Prop :=
  s = 0x00000000 ∨ s = 0xFFFF0000 ∨ s = 0xE4E40000 ∨
  s = 0xF9240000 ∨ s = 0xE7240000 ∨ s = 0xFFE40000 ∨
  s = 0xFF9C0000 ∨ s = 0xFE7C0000

@[inline] def isCanonBool (s : UInt32) : Bool :=
  s == 0x00000000 || s == 0xFFFF0000 || s == 0xE4E40000 ||
  s == 0xF9240000 || s == 0xE7240000 || s == 0xFFE40000 ||
  s == 0xFF9C0000 || s == 0xFE7C0000

theorem isCanonState_of_bool {s : UInt32} (h : isCanonBool s = true) : isCanonState s := by
  simp only [isCanonBool, Bool.or_eq_true, beq_iff_eq] at h
  rcases h with ((((((h | h) | h) | h) | h) | h) | h) | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))))

def isCanonRotGo : Nat → UInt32 → Bool
  | 0, _ => false
  | r + 1, cur => if isCanonBool cur then true else isCanonRotGo r (rot1 cur)

def isCanonRot (s : UInt32) : Bool := isCanonRotGo 16 s

theorem isCanonRotGo_sound : ∀ r (s : UInt32), isCanonRotGo r s = true →
    ∃ k, isCanonState (rot k s)
  | 0, _, h => by simp [isCanonRotGo] at h
  | r + 1, s, h => by
    simp only [isCanonRotGo] at h
    cases hb : isCanonBool s with
    | true => exact ⟨0, isCanonState_of_bool hb⟩
    | false =>
      rw [hb] at h
      simp only [Bool.false_eq_true, ↓reduceIte] at h
      obtain ⟨k, hk⟩ := isCanonRotGo_sound r (rot1 s) h
      exact ⟨k + 1, hk⟩

theorem isCanonRot_sound {s : UInt32} (h : isCanonRot s = true) :
    ∃ k, isCanonState (rot k s) :=
  isCanonRotGo_sound 16 s h

def checkU7Range : Nat → UInt32 → Bool
  | 0, _ => true
  | n + 1, cur =>
    let s0 := bwd7 cur
    if (s0 &&& 0xFFFF) == 0 then
      if isCanonRot s0 then checkU7Range n (cur + 1) else false
    else
      checkU7Range n (cur + 1)

theorem checkU7Range_sound :
    ∀ (n : Nat) (base : Nat), base + n ≤ 65536 →
      checkU7Range n (UInt32.ofNat base) = true →
      ∀ (k : Nat), k < n →
        (bwd7 (UInt32.ofNat (base + k)) &&& 0xFFFF) = 0 →
        isCanonRot (bwd7 (UInt32.ofNat (base + k))) = true
  | 0, _, _, _, _, hk => absurd hk (Nat.not_lt_zero _)
  | n + 1, base, hle, hchk, k, hk => by
    simp only [checkU7Range] at hchk
    cases k with
    | zero =>
      intro hmask
      have hmask' : (bwd7 (UInt32.ofNat base) &&& 0xFFFF == 0) = true := by
        simpa using hmask
      rw [hmask'] at hchk
      simp only [↓reduceIte] at hchk
      cases hcan : isCanonRot (bwd7 (UInt32.ofNat base)) with
      | true => simp
      | false => rw [hcan] at hchk; simp at hchk
    | succ k =>
      have hnext : checkU7Range n (UInt32.ofNat (base + 1)) = true := by
        have hadd : UInt32.ofNat base + 1 = UInt32.ofNat (base + 1) := by
          rw [UInt32.ofNat_add]; rfl
        rw [← hadd]
        cases h1 : (bwd7 (UInt32.ofNat base) &&& 0xFFFF == 0) with
        | false => rw [h1] at hchk; simpa using hchk
        | true =>
          rw [h1] at hchk
          cases h2 : isCanonRot (bwd7 (UInt32.ofNat base)) with
          | true => rw [h2] at hchk; simpa using hchk
          | false => rw [h2] at hchk; simp at hchk
      have ih := checkU7Range_sound n (base + 1) (by omega) hnext k (by omega)
      have heq : base + 1 + k = base + (k + 1) := by omega
      rw [heq] at ih
      exact ih

theorem pack16_toNat_lt (f : Nat → Bool) (T : Nat) : (pack16 f T).toNat < 65536 := by
  show (pack16 f T).toBitVec.toNat < 65536
  simp only [pack16, UInt32.toBitVec_ofBitVec, BitVec.zeroExtend, BitVec.toNat_setWidth]
  have h1 := (packBits f T 16).isLt
  have h2 : (packBits f T 16).toNat % 2 ^ 32 = (packBits f T 16).toNat :=
    Nat.mod_eq_of_lt (by omega)
  rw [h2]
  exact h1

private theorem iter_bwd_rot_comm (k n : Nat) (x : UInt32) :
    iter bwd n (rot k x) = rot k (iter bwd n x) := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    simp only [rot, iter_succ] at *
    rw [ih (rot1 x), iter_comm bwd_rot1]

private theorem rot_seedEdge (k : Nat) : rot k seedEdge = seedEdge := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [rot, iter_succ_right] at *
    rw [ih, rot1_seedEdge]

/-- If `rot k s = c` and `c` never reaches `seedEdge`, then `s` never reaches `seedEdge`. -/
theorem never_reaches_of_rot_eq {s c : UInt32} {k : Nat}
    (hrot : rot k s = c) (hc : ∀ n, iter bwd n c ≠ seedEdge) :
    ∀ n, iter bwd n s ≠ seedEdge := by
  intro n hreach
  have h1 := iter_bwd_rot_comm k n s
  rw [hrot, hreach, rot_seedEdge] at h1
  exact hc n h1

end Gap8Cert
