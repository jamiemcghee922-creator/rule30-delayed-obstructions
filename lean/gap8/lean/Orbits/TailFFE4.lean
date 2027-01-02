import Orbits.TailFFE4_00
import Orbits.TailFFE4_01
import Orbits.TailFFE4_02
import Orbits.TailFFE4_03
import Orbits.TailFFE4_04
import Orbits.TailFFE4_05

set_option autoImplicit false

namespace Gap8Cert

private theorem tailFFE4_pre0 : ReachesAvoiding bwd seedEdge 500000 0xFFE40000 0x1B431EBB := tailffe4_part_00
private theorem tailFFE4_pre1 : ReachesAvoiding bwd seedEdge 1000000 0xFFE40000 0x05FBDAD3 := tailFFE4_pre0.trans_eq tailffe4_part_01 (by decide)
private theorem tailFFE4_pre2 : ReachesAvoiding bwd seedEdge 1500000 0xFFE40000 0x5174BBA1 := tailFFE4_pre1.trans_eq tailffe4_part_02 (by decide)
private theorem tailFFE4_pre3 : ReachesAvoiding bwd seedEdge 2000000 0xFFE40000 0xB7231D7F := tailFFE4_pre2.trans_eq tailffe4_part_03 (by decide)
private theorem tailFFE4_pre4 : ReachesAvoiding bwd seedEdge 2500000 0xFFE40000 0x8B87B57B := tailFFE4_pre3.trans_eq tailffe4_part_04 (by decide)
private theorem tailFFE4_pre5 : ReachesAvoiding bwd seedEdge 2880199 0xFFE40000 0xAF4BA3A7 := tailFFE4_pre4.trans_eq tailffe4_part_05 (by decide)

theorem tail_ffe4_reaches : ReachesAvoiding bwd seedEdge 2880199 0xFFE40000 0xAF4BA3A7 := tailFFE4_pre5

end Gap8Cert
