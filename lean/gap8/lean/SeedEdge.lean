import Ruliology.CellularAutomata.Rule30Diagonals
import Ruliology.CellularAutomata.Rule30LeftReset
import BackwardMap

/-!
# SeedEdge: Connecting single-seed Rule 30 diagonals to the 32-bit backward map `bwd`

Proves (with zero `sorry`, against pinned `Rule30PrizeKit` commit `092f5dc`):
1. `D_bwd`: backward recurrence for left diagonals `D j`.
2. `evPeriodic_bwd` & `evPeriodic_downward`: eventual period dividing `p` (in particular 16)
   is preserved going backward along the seed, giving a common cutoff `T ≥ T0` for `D 0 .. D (j+1)`.
3. `bwd_pairState`: one step of the 32-bit map `bwd` drops depth by 1 along the seed:
   `bwd (pairState (m + 1) T) = pairState m T`.
4. `pairState_zero`: at depth 0, `pairState 0 T = seedEdge` (`0xFFFFFFFF`) for `T ≥ 1`.
5. `seed_reaches_edge`: if `D j` and `D (j + 1)` are eventually 16-periodic, then for every `T0`
   there exists `T ≥ max 1 T0` with `iter bwd j (pairState j T) = seedEdge`.
6. `seed_reaches_edge_of_evWhite`: if `EvWhite (D j)` and `EvPeriodic 16 (D (j + 1))`,
   then there exists `T ≥ 1` where `pack16 (D j) T = 0` and `iter bwd j (pairState j T) = seedEdge`.
-/

set_option autoImplicit false

namespace Gap8Cert

open Ruliology.CellularAutomata.Rule30Diagonals
open Ruliology.CellularAutomata.Rule30LeftReset

/-- A boolean sequence is eventually `p`-periodic (equivalently, its eventual least period divides `p`). -/
def EvPeriodic (p : Nat) (f : Nat → Bool) : Prop :=
  ∃ T : Nat, ∀ t : Nat, T ≤ t → f (t + p) = f t

theorem evPeriodic_of_evWhite {p : Nat} {f : Nat → Bool} (hw : EvWhite f) : EvPeriodic p f := by
  obtain ⟨T, hT⟩ := hw
  exact ⟨T, fun t ht => by rw [hT (t + p) (by omega), hT t ht]⟩

/-- Backward form of `D_step`: `D j t` is uniquely determined by `D (j + 1) t`, `D (j + 2) t`,
    and `D (j + 2) (t + 1)`. -/
theorem D_bwd (j t : Nat) :
    D j t = xor (D (j + 2) (t + 1)) (D (j + 1) t || D (j + 2) t) := by
  have h := D_step j t
  cases a : D j t <;> cases b : D (j + 1) t <;> cases c : D (j + 2) t <;> simp_all

/-- Eventual `p`-periodicity is preserved going backward along left diagonals. -/
theorem evPeriodic_bwd {p j : Nat}
    (h1 : EvPeriodic p (D (j + 1))) (h2 : EvPeriodic p (D (j + 2))) :
    EvPeriodic p (D j) := by
  obtain ⟨T1, hT1⟩ := h1
  obtain ⟨T2, hT2⟩ := h2
  refine ⟨max T1 T2, fun t ht => ?_⟩
  rw [D_bwd j (t + p), D_bwd j t]
  have h2s : D (j + 2) (t + p + 1) = D (j + 2) (t + 1) := by
    have : t + p + 1 = (t + 1) + p := by omega
    rw [this]; exact hT2 (t + 1) (by omega)
  rw [h2s, hT1 t (by omega), hT2 t (by omega)]

/-- If `D j` and `D (j + 1)` are eventually `p`-periodic, then all shallower diagonals
    `D 0, ..., D (j + 1)` share a single cutoff `T ≥ T0` from which they are `p`-periodic. -/
theorem evPeriodic_downward {p : Nat} (T0 : Nat) :
    ∀ j : Nat, EvPeriodic p (D j) → EvPeriodic p (D (j + 1)) →
      ∃ T : Nat, max 1 T0 ≤ T ∧ ∀ m, m ≤ j + 1 → ∀ t, T ≤ t → D m (t + p) = D m t
  | 0, _, _ => by
    refine ⟨max 1 T0, Nat.le_refl _, fun m hm t ht => ?_⟩
    have hm_cases : m = 0 ∨ m = 1 := by omega
    rcases hm_cases with rfl | rfl
    · rw [D_zero, D_zero]
    · obtain ⟨t', rfl⟩ : ∃ t', t = t' + 1 := ⟨t - 1, by omega⟩
      have h1 : t' + 1 + p = (t' + p) + 1 := by omega
      rw [h1, D_one, D_one]
  | j + 1, h1, h2 => by
    have h0 : EvPeriodic p (D j) := evPeriodic_bwd h1 h2
    obtain ⟨Tprev, hTprev_ge, hTprev⟩ := evPeriodic_downward T0 j h0 h1
    obtain ⟨T2, hT2⟩ := h2
    refine ⟨max Tprev T2, by omega, fun m hm t ht => ?_⟩
    by_cases hle : m ≤ j + 1
    · exact hTprev m hle t (by omega)
    · have hmeq : m = j + 2 := by omega
      subst hmeq
      exact hT2 t (by omega)

/-- Pack `n` consecutive values `f (T + 0), ..., f (T + n - 1)` into an `n`-bit vector. -/
def packBits (f : Nat → Bool) (T : Nat) : (n : Nat) → BitVec n
  | 0 => 0#0
  | n + 1 => BitVec.cons (f (T + n)) (packBits f T n)

theorem packBits_getLsbD (f : Nat → Bool) (T : Nat) :
    ∀ n i, (packBits f T n).getLsbD i = if i < n then f (T + i) else false
  | 0, i => by simp [packBits]
  | n + 1, i => by
    simp only [packBits, BitVec.getLsbD_cons]
    by_cases hin : i = n
    · subst hin; simp
    · simp only [hin, ↓reduceIte, packBits_getLsbD f T n i]
      by_cases hlt : i < n
      · have hlt' : i < n + 1 := by omega
        simp [hlt, hlt']
      · have hge : ¬ i < n + 1 := by omega
        simp [hlt, hge]

/-- Pack 16 consecutive values `f (T + 0), ..., f (T + 15)` into the low 16 bits of a `UInt32`. -/
def pack16 (f : Nat → Bool) (T : Nat) : UInt32 :=
  UInt32.ofBitVec (BitVec.zeroExtend 32 (packBits f T 16))

/-- The 32-bit packed pair-tail state `(D j, D (j + 1))` at starting time `T`. -/
def pairState (j T : Nat) : UInt32 :=
  pack16 (D j) T ||| (pack16 (D (j + 1)) T <<< 16)

theorem pack16_getLsbD (f : Nat → Bool) (T i : Nat) (hi : i < 32) :
    (pack16 f T).toBitVec.getLsbD i = if i < 16 then f (T + i) else false := by
  simp [pack16, packBits_getLsbD, hi]

theorem pack16_getElem (f : Nat → Bool) (T i : Nat) (hi : i < 32) :
    (pack16 f T).toBitVec[i] = if i < 16 then f (T + i) else false := by
  rw [← BitVec.getLsbD_eq_getElem hi]
  exact pack16_getLsbD f T i hi

theorem pack16_eq_zero_of_false {f : Nat → Bool} {T : Nat}
    (hf : ∀ k, k < 16 → f (T + k) = false) :
    pack16 f T = 0 := by
  apply UInt32.eq_of_toBitVec_eq
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  rw [pack16_getLsbD f T i hi]
  by_cases h16 : i < 16
  · simp [h16, hf i h16]
  · simp [h16]

theorem pack16_eq_ffff_of_true {f : Nat → Bool} {T : Nat}
    (hf : ∀ k, k < 16 → f (T + k) = true) :
    pack16 f T = 0xFFFF := by
  apply UInt32.eq_of_toBitVec_eq
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  rw [pack16_getLsbD f T i hi]
  have hi_cases :
      i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨
      i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 ∨
      i = 16 ∨ i = 17 ∨ i = 18 ∨ i = 19 ∨ i = 20 ∨ i = 21 ∨ i = 22 ∨ i = 23 ∨
      i = 24 ∨ i = 25 ∨ i = 26 ∨ i = 27 ∨ i = 28 ∨ i = 29 ∨ i = 30 ∨ i = 31 := by omega
  rcases hi_cases with
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals first
    | (simp; simpa using hf 0 (by omega))
    | (simp; exact hf _ (by omega))
    | simp

/-- At depth 0, for any `T ≥ 1`, the single-seed pair state is `seedEdge = 0xFFFFFFFF`. -/
theorem pairState_zero (T : Nat) (hT : 1 ≤ T) : pairState 0 T = seedEdge := by
  unfold pairState
  have h0 : pack16 (D 0) T = 0xFFFF := pack16_eq_ffff_of_true (fun k _ => D_zero (T + k))
  have h1 : pack16 (D 1) T = 0xFFFF := pack16_eq_ffff_of_true (fun k _ => by
    obtain ⟨t', ht'⟩ : ∃ t', T + k = t' + 1 := ⟨T + k - 1, by omega⟩
    rw [ht']; exact D_one t')
  rw [h0, h1]
  decide +kernel

/-- One backward step of `bwd` drops the depth by 1 along the single seed, provided
    `D (m + 2)` satisfies 16-periodicity at `T`: `D (m + 2) (T + 16) = D (m + 2) T`. -/
theorem bwd_pairState (m T : Nat) (hper : D (m + 2) (T + 16) = D (m + 2) T) :
    bwd (pairState (m + 1) T) = pairState m T := by
  apply UInt32.eq_of_toBitVec_eq
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  simp only [bwd, pairState,
    UInt32.toBitVec_or, UInt32.toBitVec_and, UInt32.toBitVec_xor,
    UInt32.toBitVec_shiftLeft, UInt32.toBitVec_shiftRight,
    BitVec.getLsbD_or, BitVec.getLsbD_and, BitVec.getLsbD_xor]
  have hi_cases :
      i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨
      i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 ∨
      i = 16 ∨ i = 17 ∨ i = 18 ∨ i = 19 ∨ i = 20 ∨ i = 21 ∨ i = 22 ∨ i = 23 ∨
      i = 24 ∨ i = 25 ∨ i = 26 ∨ i = 27 ∨ i = 28 ∨ i = 29 ∨ i = 30 ∨ i = 31 := by omega
  rcases hi_cases with
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals simp [pack16_getElem]
  all_goals rw [D_bwd m]
  all_goals simp [Nat.add_assoc]
  exact hper.symm

/-- Iterating `bwd` `j` times from `pairState j T` lands at `pairState 0 T`. -/
theorem iter_bwd_pairState (T : Nat) :
    ∀ j : Nat, (∀ m, m < j → D (m + 2) (T + 16) = D (m + 2) T) →
      iter bwd j (pairState j T) = pairState 0 T
  | 0, _ => rfl
  | j + 1, hper => by
    rw [iter_succ, bwd_pairState j T (hper j (Nat.lt_succ_self j))]
    exact iter_bwd_pairState T j (fun m hm => hper m (Nat.lt_trans hm (Nat.lt_succ_self j)))

/-- **Seed-edge necessity theorem:** if `D j` and `D (j + 1)` are eventually 16-periodic,
    then for every `T0` there exists `T ≥ max 1 T0` such that `j` backward steps of `bwd`
    from `pairState j T` reach `seedEdge = 0xFFFFFFFF`. -/
theorem seed_reaches_edge {j : Nat} (T0 : Nat)
    (h0 : EvPeriodic 16 (D j)) (h1 : EvPeriodic 16 (D (j + 1))) :
    ∃ T : Nat, max 1 T0 ≤ T ∧ iter bwd j (pairState j T) = seedEdge := by
  obtain ⟨T, hT_ge, hT⟩ := evPeriodic_downward (p := 16) T0 j h0 h1
  refine ⟨T, hT_ge, ?_⟩
  rw [iter_bwd_pairState T j (fun m hm => hT (m + 2) (by omega) T (Nat.le_refl T))]
  exact pairState_zero T (by omega)

/-- **White-diagonal seed-edge necessity:** if `EvWhite (D j)` and `EvPeriodic 16 (D (j + 1))`,
    then there exists `T ≥ 1` such that `D j` is all-white on `[T, T+15]` (so `pairState j T`
    has low 16 bits zero) and `iter bwd j (pairState j T) = seedEdge`. -/
theorem seed_reaches_edge_of_evWhite {j : Nat}
    (hw : EvWhite (D j)) (h1 : EvPeriodic 16 (D (j + 1))) :
    ∃ T : Nat, 1 ≤ T ∧
      (∀ t, T ≤ t → D j t = false) ∧
      (∀ t, T ≤ t → D (j + 1) (t + 16) = D (j + 1) t) ∧
      pairState j T = pack16 (D (j + 1)) T <<< 16 ∧
      iter bwd j (pairState j T) = seedEdge := by
  obtain ⟨Tw, hTw⟩ := hw
  obtain ⟨Tp, hTp⟩ := h1
  have h0 : EvPeriodic 16 (D j) := evPeriodic_of_evWhite ⟨Tw, hTw⟩
  obtain ⟨T, hT_ge, hreach⟩ := seed_reaches_edge (max Tw Tp) h0 ⟨Tp, hTp⟩
  refine ⟨T, by omega, fun t ht => hTw t (by omega), fun t ht => hTp t (by omega), ?_, hreach⟩
  unfold pairState
  rw [pack16_eq_zero_of_false (fun k _ => hTw (T + k) (by omega))]
  simp

end Gap8Cert
