import Orbits.CycA_00
import Orbits.CycA_01
import Orbits.CycA_02
import Orbits.CycA_03
import Orbits.CycA_04
import Orbits.CycA_05
import Orbits.CycA_06
import Orbits.CycA_07
import Orbits.CycA_08
import Orbits.CycA_09
import Orbits.CycA_10
import Orbits.CycA_11
import Orbits.CycA_12
import Orbits.CycA_13
import Orbits.CycA_14
import Orbits.CycA_15
import Orbits.CycA_16
import Orbits.CycA_17
import Orbits.CycA_18
import Orbits.CycA_19
import Orbits.CycA_20
import Orbits.CycA_21

set_option autoImplicit false

namespace Gap8Cert

private theorem cycA_pre0 : ReachesAvoiding bwd seedEdge 500000 0x000000F3 0x6C4CCACA := cyca_part_00
private theorem cycA_pre1 : ReachesAvoiding bwd seedEdge 1000000 0x000000F3 0x2A8E4265 := cycA_pre0.trans_eq cyca_part_01 (by decide)
private theorem cycA_pre2 : ReachesAvoiding bwd seedEdge 1500000 0x000000F3 0x43C533C6 := cycA_pre1.trans_eq cyca_part_02 (by decide)
private theorem cycA_pre3 : ReachesAvoiding bwd seedEdge 2000000 0x000000F3 0x6CC45028 := cycA_pre2.trans_eq cyca_part_03 (by decide)
private theorem cycA_pre4 : ReachesAvoiding bwd seedEdge 2500000 0x000000F3 0x2B996F34 := cycA_pre3.trans_eq cyca_part_04 (by decide)
private theorem cycA_pre5 : ReachesAvoiding bwd seedEdge 3000000 0x000000F3 0xCEB3FD62 := cycA_pre4.trans_eq cyca_part_05 (by decide)
private theorem cycA_pre6 : ReachesAvoiding bwd seedEdge 3500000 0x000000F3 0xCC4132F5 := cycA_pre5.trans_eq cyca_part_06 (by decide)
private theorem cycA_pre7 : ReachesAvoiding bwd seedEdge 4000000 0x000000F3 0x9EEB81B8 := cycA_pre6.trans_eq cyca_part_07 (by decide)
private theorem cycA_pre8 : ReachesAvoiding bwd seedEdge 4500000 0x000000F3 0x1D564805 := cycA_pre7.trans_eq cyca_part_08 (by decide)
private theorem cycA_pre9 : ReachesAvoiding bwd seedEdge 5000000 0x000000F3 0x2577309B := cycA_pre8.trans_eq cyca_part_09 (by decide)
private theorem cycA_pre10 : ReachesAvoiding bwd seedEdge 5500000 0x000000F3 0x94BB3E8B := cycA_pre9.trans_eq cyca_part_10 (by decide)
private theorem cycA_pre11 : ReachesAvoiding bwd seedEdge 6000000 0x000000F3 0xE2F60460 := cycA_pre10.trans_eq cyca_part_11 (by decide)
private theorem cycA_pre12 : ReachesAvoiding bwd seedEdge 6500000 0x000000F3 0x9538E59B := cycA_pre11.trans_eq cyca_part_12 (by decide)
private theorem cycA_pre13 : ReachesAvoiding bwd seedEdge 7000000 0x000000F3 0x6D14B030 := cycA_pre12.trans_eq cyca_part_13 (by decide)
private theorem cycA_pre14 : ReachesAvoiding bwd seedEdge 7500000 0x000000F3 0x311F52D1 := cycA_pre13.trans_eq cyca_part_14 (by decide)
private theorem cycA_pre15 : ReachesAvoiding bwd seedEdge 8000000 0x000000F3 0x9DDE047D := cycA_pre14.trans_eq cyca_part_15 (by decide)
private theorem cycA_pre16 : ReachesAvoiding bwd seedEdge 8500000 0x000000F3 0x22E4C87C := cycA_pre15.trans_eq cyca_part_16 (by decide)
private theorem cycA_pre17 : ReachesAvoiding bwd seedEdge 9000000 0x000000F3 0x44EB944F := cycA_pre16.trans_eq cyca_part_17 (by decide)
private theorem cycA_pre18 : ReachesAvoiding bwd seedEdge 9500000 0x000000F3 0x0C0F4D2E := cycA_pre17.trans_eq cyca_part_18 (by decide)
private theorem cycA_pre19 : ReachesAvoiding bwd seedEdge 10000000 0x000000F3 0xA44E3A73 := cycA_pre18.trans_eq cyca_part_19 (by decide)
private theorem cycA_pre20 : ReachesAvoiding bwd seedEdge 10500000 0x000000F3 0x4D1C331B := cycA_pre19.trans_eq cyca_part_20 (by decide)
private theorem cycA_pre21 : ReachesAvoiding bwd seedEdge 10898900 0x000000F3 0x000000F3 := cycA_pre20.trans_eq cyca_part_21 (by decide)

theorem cycA_cycle : ReachesAvoiding bwd seedEdge 10898900 0x000000F3 0x000000F3 := cycA_pre21

theorem cycA_never_reaches : ∀ n : Nat, iter bwd n 0x000000F3 ≠ seedEdge :=
  never_reaches_of_cycle (by decide) cycA_cycle

theorem cycA_never_at_e724 : ∀ n : Nat, iter bwd n 0xEF0A6BE7 ≠ seedEdge :=
  never_reaches_of_reachable (cyca_part_00_to_450000).1 cycA_never_reaches

theorem cycA_never_at_f924 : ∀ n : Nat, iter bwd n 0x1B035605 ≠ seedEdge :=
  never_reaches_of_reachable ((cycA_pre3.trans cyca_part_04_to_2260000)).1 cycA_never_reaches

theorem cycA_never_at_fe7c : ∀ n : Nat, iter bwd n 0x6FD84B6F ≠ seedEdge :=
  never_reaches_of_reachable ((cycA_pre11.trans cyca_part_12_to_6180000)).1 cycA_never_reaches

theorem cycA_never_at_ff9c : ∀ n : Nat, iter bwd n 0x5F610987 ≠ seedEdge :=
  never_reaches_of_reachable ((cycA_pre16.trans cyca_part_17_to_8620000)).1 cycA_never_reaches

end Gap8Cert
