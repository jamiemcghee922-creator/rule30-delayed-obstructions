import Ruliology.CellularAutomata.Rule30LeftUnbounded
import CertGaps9To12

/-!
# Gaps9To12Main: Machine-checked exclusion of Rule 30 eventually-white diagonal pairs at gaps 9–12

Built against pinned `WolframInstitute/Rule30PrizeKit` commit
`092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814`.
Model: standard single-seed infinite Rule 30 (kit `D`, `EvWhite`, `D_periodic`, `D_no_two_white`).
Zero `sorry`, zero `admit`, zero `native_decide`, zero `bv_decide`, standard axioms only.
-/

set_option autoImplicit false

namespace Gaps9To12

open Ruliology.CellularAutomata.Rule30Diagonals
open Ruliology.CellularAutomata.Rule30LeftReset
open Ruliology.CellularAutomata.Rule30LeftUnbounded

/-- Exclude gap `g` given a kernel-checked `GraphCert` with `c.N = 2 ^ stateWidth g`. -/
theorem no_gap_of_cert {g : Nat} (hg : 3 ≤ g) {c : GraphCert}
    (hN : c.N = 2 ^ stateWidth g)
    (hdead : checkDead (isEdgeBool g) c = true)
    (hrank : checkRank (isEdgeBool g) c = true)
    (hcyc  : checkCycles (readout g) c = true)
    (j : Nat) (hj : EvWhite (D j)) (hjg : EvWhite (D (j + g))) : False := by
  obtain ⟨T, hT⟩ := tail_walk_bridge hg hj hjg
  have hres := walk_cert_sound hdead hrank hcyc
    (v := walkState j g) (f := D (j + 1)) (T := T)
    (fun t ht => by rw [hN]; exact (hT t ht).1)
    (fun t ht => (hT t ht).2.1)
    (fun t ht => (hT t ht).2.2)
  rcases hres with hwhite | ⟨p, hodd, hgt1, hlp⟩
  · exact D_no_two_white j ⟨hj, hwhite⟩
  · exact not_evPeriodic_two_pow_of_leastEvPeriod hlp hodd hgt1 (j + 1) (D_periodic (j + 1))

/-- **Gap 9 exclusion:** no `j : Nat` has both `D j` and `D (j + 9)` eventually white. -/
theorem no_gap_9_evWhite (j : Nat) (hj : EvWhite (D j)) (hj9 : EvWhite (D (j + 9))) : False :=
  no_gap_of_cert (by decide) rfl cert9_dead cert9_rank cert9_cycles j hj hj9

/-- **Gap 10 exclusion:** no `j : Nat` has both `D j` and `D (j + 10)` eventually white. -/
theorem no_gap_10_evWhite (j : Nat) (hj : EvWhite (D j)) (hj10 : EvWhite (D (j + 10))) : False :=
  no_gap_of_cert (by decide) rfl cert10_dead cert10_rank cert10_cycles j hj hj10

/-- **Gap 11 exclusion:** no `j : Nat` has both `D j` and `D (j + 11)` eventually white. -/
theorem no_gap_11_evWhite (j : Nat) (hj : EvWhite (D j)) (hj11 : EvWhite (D (j + 11))) : False :=
  no_gap_of_cert (by decide) rfl cert11_dead cert11_rank cert11_cycles j hj hj11

/-- **Gap 12 exclusion:** no `j : Nat` has both `D j` and `D (j + 12)` eventually white. -/
theorem no_gap_12_evWhite (j : Nat) (hj : EvWhite (D j)) (hj12 : EvWhite (D (j + 12))) : False :=
  no_gap_of_cert (by decide) rfl cert12_dead cert12_rank cert12_cycles j hj hj12

/-- **MAIN THEOREM (Combined form):** in standard single-seed infinite Rule 30, no pair of
    eventually-white left diagonals `D j` and `D (j + g)` exists with `g ∈ {9, 10, 11, 12}`. -/
theorem no_gaps_9_12_evWhite (g j : Nat)
    (hg : g = 9 ∨ g = 10 ∨ g = 11 ∨ g = 12)
    (hj : EvWhite (D j)) (hjg : EvWhite (D (j + g))) : False := by
  rcases hg with rfl | rfl | rfl | rfl
  · exact no_gap_9_evWhite j hj hjg
  · exact no_gap_10_evWhite j hj hjg
  · exact no_gap_11_evWhite j hj hjg
  · exact no_gap_12_evWhite j hj hjg

end Gaps9To12
