import Orbits.TailFE7C_00

set_option autoImplicit false

namespace Gap8Cert

private theorem tailFE7C_pre0 : ReachesAvoiding bwd seedEdge 207924 0xFE7C0000 0x6FD84B6F := tailfe7c_part_00

theorem tail_fe7c_reaches : ReachesAvoiding bwd seedEdge 207924 0xFE7C0000 0x6FD84B6F := tailFE7C_pre0

end Gap8Cert
