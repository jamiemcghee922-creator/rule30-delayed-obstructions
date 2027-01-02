import Orbits.CycB_00
import Orbits.CycB_01
import Orbits.CycB_02
import Orbits.CycB_03
import Orbits.CycB_04
import Orbits.CycB_05
import Orbits.CycB_06
import Orbits.CycB_07
import Orbits.CycB_08
import Orbits.CycB_09
import Orbits.CycB_10
import Orbits.CycB_11
import Orbits.CycB_12
import Orbits.CycB_13
import Orbits.CycB_14
import Orbits.CycB_15
import Orbits.CycB_16
import Orbits.CycB_17
import Orbits.CycB_18
import Orbits.CycB_19
import Orbits.CycB_20
import Orbits.CycB_21

set_option autoImplicit false

namespace Gap8Cert

private theorem cycB_pre0 : ReachesAvoiding bwd seedEdge 500000 0x00000353 0x2C60F3D8 := cycb_part_00
private theorem cycB_pre1 : ReachesAvoiding bwd seedEdge 1000000 0x00000353 0x3C6A77BD := cycB_pre0.trans_eq cycb_part_01 (by decide)
private theorem cycB_pre2 : ReachesAvoiding bwd seedEdge 1500000 0x00000353 0x58E0017C := cycB_pre1.trans_eq cycb_part_02 (by decide)
private theorem cycB_pre3 : ReachesAvoiding bwd seedEdge 2000000 0x00000353 0xDF3EC6D5 := cycB_pre2.trans_eq cycb_part_03 (by decide)
private theorem cycB_pre4 : ReachesAvoiding bwd seedEdge 2500000 0x00000353 0x86F87EC0 := cycB_pre3.trans_eq cycb_part_04 (by decide)
private theorem cycB_pre5 : ReachesAvoiding bwd seedEdge 3000000 0x00000353 0x054E64D5 := cycB_pre4.trans_eq cycb_part_05 (by decide)
private theorem cycB_pre6 : ReachesAvoiding bwd seedEdge 3500000 0x00000353 0x458D2DD2 := cycB_pre5.trans_eq cycb_part_06 (by decide)
private theorem cycB_pre7 : ReachesAvoiding bwd seedEdge 4000000 0x00000353 0x1C97E992 := cycB_pre6.trans_eq cycb_part_07 (by decide)
private theorem cycB_pre8 : ReachesAvoiding bwd seedEdge 4500000 0x00000353 0x5BC8055F := cycB_pre7.trans_eq cycb_part_08 (by decide)
private theorem cycB_pre9 : ReachesAvoiding bwd seedEdge 5000000 0x00000353 0xAB329490 := cycB_pre8.trans_eq cycb_part_09 (by decide)
private theorem cycB_pre10 : ReachesAvoiding bwd seedEdge 5500000 0x00000353 0x1EB69342 := cycB_pre9.trans_eq cycb_part_10 (by decide)
private theorem cycB_pre11 : ReachesAvoiding bwd seedEdge 6000000 0x00000353 0x3C5A4DC1 := cycB_pre10.trans_eq cycb_part_11 (by decide)
private theorem cycB_pre12 : ReachesAvoiding bwd seedEdge 6500000 0x00000353 0xFBDE92BC := cycB_pre11.trans_eq cycb_part_12 (by decide)
private theorem cycB_pre13 : ReachesAvoiding bwd seedEdge 7000000 0x00000353 0x2C3BDD48 := cycB_pre12.trans_eq cycb_part_13 (by decide)
private theorem cycB_pre14 : ReachesAvoiding bwd seedEdge 7500000 0x00000353 0xA8A375A3 := cycB_pre13.trans_eq cycb_part_14 (by decide)
private theorem cycB_pre15 : ReachesAvoiding bwd seedEdge 8000000 0x00000353 0x8A9149F3 := cycB_pre14.trans_eq cycb_part_15 (by decide)
private theorem cycB_pre16 : ReachesAvoiding bwd seedEdge 8500000 0x00000353 0x1CEF4094 := cycB_pre15.trans_eq cycb_part_16 (by decide)
private theorem cycB_pre17 : ReachesAvoiding bwd seedEdge 9000000 0x00000353 0x3E364786 := cycB_pre16.trans_eq cycb_part_17 (by decide)
private theorem cycB_pre18 : ReachesAvoiding bwd seedEdge 9500000 0x00000353 0x3917795A := cycB_pre17.trans_eq cycb_part_18 (by decide)
private theorem cycB_pre19 : ReachesAvoiding bwd seedEdge 10000000 0x00000353 0xA50B3991 := cycB_pre18.trans_eq cycb_part_19 (by decide)
private theorem cycB_pre20 : ReachesAvoiding bwd seedEdge 10500000 0x00000353 0x14FCFB37 := cycB_pre19.trans_eq cycb_part_20 (by decide)
private theorem cycB_pre21 : ReachesAvoiding bwd seedEdge 10898900 0x00000353 0x00000353 := cycB_pre20.trans_eq cycb_part_21 (by decide)

theorem cycB_cycle : ReachesAvoiding bwd seedEdge 10898900 0x00000353 0x00000353 := cycB_pre21

theorem cycB_never_reaches : ∀ n : Nat, iter bwd n 0x00000353 ≠ seedEdge :=
  never_reaches_of_cycle (by decide) cycB_cycle

theorem cycB_never_at_ffe4 : ∀ n : Nat, iter bwd n 0xAF4BA3A7 ≠ seedEdge :=
  never_reaches_of_reachable ((cycB_pre11.trans cycb_part_12_to_6220000)).1 cycB_never_reaches

end Gap8Cert
