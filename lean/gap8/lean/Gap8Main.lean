import ProfileEnum
import Period8Control
import Orbits.FiveProfiles

/-!
# Gap8Main: Machine-checked exclusion of Rule 30 gap-8 eventually-white pairs with tail period dividing 16

Built against pinned `WolframInstitute/Rule30PrizeKit` commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814`.
Zero `sorry`, zero `admit`, zero `native_decide`, zero `bv_decide`, only standard Lean axioms.
-/

set_option autoImplicit false

namespace Gap8Cert

open Ruliology.CellularAutomata.Rule30Diagonals
open Ruliology.CellularAutomata.Rule30LeftReset

/-- Constant-0 profile `0x00000000` is a fixed point of `bwd`, so it never reaches `seedEdge`. -/
theorem const0_never_reaches_edge : ∀ n : Nat, iter bwd n 0x00000000 ≠ seedEdge :=
  never_reaches_of_cycle (by decide)
    (reachesAvoiding_of_avoidChunk (by decide +kernel : avoidChunk bwd seedEdge 1 0x00000000 = some 0x00000000))

/-- Constant-1 profile `0xFFFF0000` steps to `0x00000000` in 1 step, so it never reaches `seedEdge`. -/
theorem const1_never_reaches_edge : ∀ n : Nat, iter bwd n 0xFFFF0000 ≠ seedEdge :=
  never_reaches_of_tail
    (reachesAvoiding_of_avoidChunk (by decide +kernel : avoidChunk bwd seedEdge 1 0xFFFF0000 = some 0x00000000))
    const0_never_reaches_edge

/-- **MAIN THEOREM:** In standard single-seed infinite Rule 30, there is no `j : Nat` such that
    `D j` and `D (j + 8)` are both eventually white and the eventual tail period of `D (j + 1)`
    divides 16. -/
theorem no_gap8_evWhite_period16 (j : Nat)
    (hj : EvWhite (D j))
    (hj8 : EvWhite (D (j + 8)))
    (hp : EvPeriodic 16 (D (j + 1))) : False := by
  obtain ⟨T, k, hreach, hcanon⟩ := gap8_profile_classification hj hj8 hp
  obtain ⟨h1, h2, h3, h4, h5⟩ := five_period16_profiles_never_reach_edge
  rcases hcanon with h | h | h | h | h | h | h | h
  · exact never_reaches_of_rot_eq h const0_never_reaches_edge j hreach
  · exact never_reaches_of_rot_eq h const1_never_reaches_edge j hreach
  · exact never_reaches_of_rot_eq h period8_control_never_reaches_edge j hreach
  · exact never_reaches_of_rot_eq h h1 j hreach
  · exact never_reaches_of_rot_eq h h2 j hreach
  · exact never_reaches_of_rot_eq h h3 j hreach
  · exact never_reaches_of_rot_eq h h4 j hreach
  · exact never_reaches_of_rot_eq h h5 j hreach

end Gap8Cert
