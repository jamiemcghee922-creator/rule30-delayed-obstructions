import ProfileEnum0
import ProfileEnum1
import ProfileEnum2
import ProfileEnum3

/-!
# ProfileEnum: Complete verified proof of `gap8_profile_classification`

Combines `ProfileEnumCore` (white-spacing gaps 1–4 + `Rule30LeftReset.period_or_white`)
with the 4-way `decide +kernel` exhaustion of all 65,536 values of `u7 : UInt16`.
-/

set_option autoImplicit false

namespace Gap8Cert

open Ruliology.CellularAutomata.Rule30Diagonals
open Ruliology.CellularAutomata.Rule30LeftReset

theorem checkU7_all (u : Nat) (hu : u < 65536) :
    (bwd7 (UInt32.ofNat u) &&& 0xFFFF) = 0 → isCanonRot (bwd7 (UInt32.ofNat u)) = true := by
  by_cases h0 : u < 16384
  · exact checkU7_part0 u (by omega) h0
  by_cases h1 : u < 32768
  · exact checkU7_part1 u (by omega) h1
  by_cases h2 : u < 49152
  · exact checkU7_part2 u (by omega) h2
  exact checkU7_part3 u (by omega) hu

/-- **VERIFIED Gap-8 Profile Classification:**
    If `EvWhite (D j)`, `EvWhite (D (j + 8))`, and `EvPeriodic 16 (D (j + 1))`, then there
    exists `T ≥ 1` such that `iter bwd j (pairState j T) = seedEdge` AND `rot k (pairState j T)`
    is one of the 8 canonical states (`00000000`, `ffff0000`, `e4e40000`, `f9240000`,
    `e7240000`, `ffe40000`, `ff9c0000`, `fe7c0000`). -/
theorem gap8_profile_classification {j : Nat}
    (hj : EvWhite (D j)) (hj8 : EvWhite (D (j + 8))) (hp : EvPeriodic 16 (D (j + 1))) :
    ∃ T k : Nat, iter bwd j (pairState j T) = seedEdge ∧ isCanonState (rot k (pairState j T)) := by
  obtain ⟨T, hT1, hTw, hTw8, hTper⟩ := gap8_common_cutoff hj hj8 hp
  have hreach : iter bwd j (pairState j T) = seedEdge := by
    rw [iter_bwd_pairState T j (fun m hm => hTper (m + 2) (by omega) T (Nat.le_refl T))]
    exact pairState_zero T hT1
  have hbwd7 : bwd7 (pairState (j + 7) T) = pairState j T := by
    unfold bwd7
    rw [bwd_pairState (j + 6) T (hTper (j + 8) (by omega) T (Nat.le_refl T)),
        bwd_pairState (j + 5) T (hTper (j + 7) (by omega) T (Nat.le_refl T)),
        bwd_pairState (j + 4) T (hTper (j + 6) (by omega) T (Nat.le_refl T)),
        bwd_pairState (j + 3) T (hTper (j + 5) (by omega) T (Nat.le_refl T)),
        bwd_pairState (j + 2) T (hTper (j + 4) (by omega) T (Nat.le_refl T)),
        bwd_pairState (j + 1) T (hTper (j + 3) (by omega) T (Nat.le_refl T)),
        bwd_pairState j       T (hTper (j + 2) (by omega) T (Nat.le_refl T))]
  have hs7 : pairState (j + 7) T = pack16 (D (j + 7)) T := by
    unfold pairState
    rw [pack16_eq_zero_of_false (fun k _ => hTw8 (T + k) (by omega))]
    simp
  have hs0_mask : (pairState j T &&& 0xFFFF) = 0 := by
    unfold pairState
    rw [pack16_eq_zero_of_false (fun k _ => hTw (T + k) (by omega))]
    apply UInt32.eq_of_toBitVec_eq
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    simp only [UInt32.toBitVec_or, UInt32.toBitVec_and, UInt32.toBitVec_shiftLeft,
      BitVec.getLsbD_or, BitVec.getLsbD_and]
    by_cases h16 : i < 16
    · simp [h16]
    · have hi_cases :
          i = 16 ∨ i = 17 ∨ i = 18 ∨ i = 19 ∨ i = 20 ∨ i = 21 ∨ i = 22 ∨ i = 23 ∨
          i = 24 ∨ i = 25 ∨ i = 26 ∨ i = 27 ∨ i = 28 ∨ i = 29 ∨ i = 30 ∨ i = 31 := by omega
      rcases hi_cases with
        rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
        rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp
  have hu_lt : (pack16 (D (j + 7)) T).toNat < 65536 := pack16_toNat_lt (D (j + 7)) T
  have hu_eq : UInt32.ofNat (pack16 (D (j + 7)) T).toNat = pack16 (D (j + 7)) T :=
    UInt32.ofNat_toNat
  have hcan : isCanonRot (pairState j T) = true := by
    have h := checkU7_all (pack16 (D (j + 7)) T).toNat hu_lt
    rw [hu_eq, ← hs7, hbwd7] at h
    exact h hs0_mask
  obtain ⟨k, hk⟩ := isCanonRot_sound hcan
  exact ⟨T, k, hreach, hk⟩

end Gap8Cert
