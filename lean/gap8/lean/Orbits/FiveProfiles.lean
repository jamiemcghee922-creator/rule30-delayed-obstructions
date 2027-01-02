import ProfileEnumCore
import Orbits.CycA
import Orbits.CycB
import Orbits.TailFE7C
import Orbits.TailF924
import Orbits.TailE724
import Orbits.TailFF9C
import Orbits.TailFFE4

/-!
# FiveProfiles: Verified exclusion of all 5 least-period-16 gap-8 canonical states

Uses 2 shared cycles (`0x000000F3` and `0x00000353`, length 10,898,900 each) and
5 tails (10,541,058 tail steps; 32,338,858 steps in total including both cycles). For `0xE7240000`, proves `rot 15 0xE7240000 = 0x73920000`
by `decide +kernel` and transfers exclusion via `never_reaches_of_rot_eq`.
-/

set_option autoImplicit false

namespace Gap8Cert

theorem p16_fe7c_never_reaches_edge : ∀ n : Nat, iter bwd n 0xFE7C0000 ≠ seedEdge :=
  never_reaches_of_tail tail_fe7c_reaches cycA_never_at_fe7c

theorem p16_f924_never_reaches_edge : ∀ n : Nat, iter bwd n 0xF9240000 ≠ seedEdge :=
  never_reaches_of_tail tail_f924_reaches cycA_never_at_f924

private theorem rot15_e724 : rot 15 0xE7240000 = 0x73920000 := by decide +kernel

theorem p16_e724_rot15_never_reaches_edge : ∀ n : Nat, iter bwd n 0x73920000 ≠ seedEdge :=
  never_reaches_of_tail tail_e724_reaches cycA_never_at_e724

theorem p16_e724_never_reaches_edge : ∀ n : Nat, iter bwd n 0xE7240000 ≠ seedEdge :=
  never_reaches_of_rot_eq rot15_e724 p16_e724_rot15_never_reaches_edge

theorem p16_ff9c_never_reaches_edge : ∀ n : Nat, iter bwd n 0xFF9C0000 ≠ seedEdge :=
  never_reaches_of_tail tail_ff9c_reaches cycA_never_at_ff9c

theorem p16_ffe4_never_reaches_edge : ∀ n : Nat, iter bwd n 0xFFE40000 ≠ seedEdge :=
  never_reaches_of_tail tail_ffe4_reaches cycB_never_at_ffe4

theorem five_period16_profiles_never_reach_edge :
    (∀ n, iter bwd n 0xF9240000 ≠ seedEdge) ∧
    (∀ n, iter bwd n 0xE7240000 ≠ seedEdge) ∧
    (∀ n, iter bwd n 0xFFE40000 ≠ seedEdge) ∧
    (∀ n, iter bwd n 0xFF9C0000 ≠ seedEdge) ∧
    (∀ n, iter bwd n 0xFE7C0000 ≠ seedEdge) :=
  ⟨p16_f924_never_reaches_edge, p16_e724_never_reaches_edge,
   p16_ffe4_never_reaches_edge, p16_ff9c_never_reaches_edge,
   p16_fe7c_never_reaches_edge⟩

end Gap8Cert
