import Orbits.TailFF9C_00
import Orbits.TailFF9C_01
import Orbits.TailFF9C_02
import Orbits.TailFF9C_03
import Orbits.TailFF9C_04
import Orbits.TailFF9C_05
import Orbits.TailFF9C_06
import Orbits.TailFF9C_07
import Orbits.TailFF9C_08

set_option autoImplicit false

namespace Gap8Cert

private theorem tailFF9C_pre0 : ReachesAvoiding bwd seedEdge 500000 0xFF9C0000 0xA7685FF0 := tailff9c_part_00
private theorem tailFF9C_pre1 : ReachesAvoiding bwd seedEdge 1000000 0xFF9C0000 0xC2432F25 := tailFF9C_pre0.trans_eq tailff9c_part_01 (by decide)
private theorem tailFF9C_pre2 : ReachesAvoiding bwd seedEdge 1500000 0xFF9C0000 0x080E3607 := tailFF9C_pre1.trans_eq tailff9c_part_02 (by decide)
private theorem tailFF9C_pre3 : ReachesAvoiding bwd seedEdge 2000000 0xFF9C0000 0x9511DC8A := tailFF9C_pre2.trans_eq tailff9c_part_03 (by decide)
private theorem tailFF9C_pre4 : ReachesAvoiding bwd seedEdge 2500000 0xFF9C0000 0x0B09056C := tailFF9C_pre3.trans_eq tailff9c_part_04 (by decide)
private theorem tailFF9C_pre5 : ReachesAvoiding bwd seedEdge 3000000 0xFF9C0000 0x1FEE5A1A := tailFF9C_pre4.trans_eq tailff9c_part_05 (by decide)
private theorem tailFF9C_pre6 : ReachesAvoiding bwd seedEdge 3500000 0xFF9C0000 0x57C5DAEF := tailFF9C_pre5.trans_eq tailff9c_part_06 (by decide)
private theorem tailFF9C_pre7 : ReachesAvoiding bwd seedEdge 4000000 0xFF9C0000 0x7007E9A5 := tailFF9C_pre6.trans_eq tailff9c_part_07 (by decide)
private theorem tailFF9C_pre8 : ReachesAvoiding bwd seedEdge 4077624 0xFF9C0000 0x5F610987 := tailFF9C_pre7.trans_eq tailff9c_part_08 (by decide)

theorem tail_ff9c_reaches : ReachesAvoiding bwd seedEdge 4077624 0xFF9C0000 0x5F610987 := tailFF9C_pre8

end Gap8Cert
