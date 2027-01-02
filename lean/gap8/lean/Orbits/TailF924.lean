import Orbits.TailF924_00

set_option autoImplicit false

namespace Gap8Cert

private theorem tailF924_pre0 : ReachesAvoiding bwd seedEdge 272916 0xF9240000 0x1B035605 := tailf924_part_00

theorem tail_f924_reaches : ReachesAvoiding bwd seedEdge 272916 0xF9240000 0x1B035605 := tailF924_pre0

end Gap8Cert
