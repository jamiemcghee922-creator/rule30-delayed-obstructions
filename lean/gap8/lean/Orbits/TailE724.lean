import Orbits.TailE724_00
import Orbits.TailE724_01
import Orbits.TailE724_02
import Orbits.TailE724_03
import Orbits.TailE724_04
import Orbits.TailE724_05
import Orbits.TailE724_06

set_option autoImplicit false

namespace Gap8Cert

private theorem tailE724_pre0 : ReachesAvoiding bwd seedEdge 500000 0x73920000 0xB8B180B7 := taile724_part_00
private theorem tailE724_pre1 : ReachesAvoiding bwd seedEdge 1000000 0x73920000 0x1B4E61F9 := tailE724_pre0.trans_eq taile724_part_01 (by decide)
private theorem tailE724_pre2 : ReachesAvoiding bwd seedEdge 1500000 0x73920000 0x140295DF := tailE724_pre1.trans_eq taile724_part_02 (by decide)
private theorem tailE724_pre3 : ReachesAvoiding bwd seedEdge 2000000 0x73920000 0x5BACC3A4 := tailE724_pre2.trans_eq taile724_part_03 (by decide)
private theorem tailE724_pre4 : ReachesAvoiding bwd seedEdge 2500000 0x73920000 0x478D01FD := tailE724_pre3.trans_eq taile724_part_04 (by decide)
private theorem tailE724_pre5 : ReachesAvoiding bwd seedEdge 3000000 0x73920000 0x9229759E := tailE724_pre4.trans_eq taile724_part_05 (by decide)
private theorem tailE724_pre6 : ReachesAvoiding bwd seedEdge 3102395 0x73920000 0xEF0A6BE7 := tailE724_pre5.trans_eq taile724_part_06 (by decide)

theorem tail_e724_reaches : ReachesAvoiding bwd seedEdge 3102395 0x73920000 0xEF0A6BE7 := tailE724_pre6

end Gap8Cert
