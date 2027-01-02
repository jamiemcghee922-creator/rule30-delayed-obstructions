import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem TailFE7C_00_c0 : avoidNat 10000 (0xFE7C0000 : UInt32).toNat = (0xDA9479FB : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c1 : avoidNat 10000 (0xDA9479FB : UInt32).toNat = (0x64778FB0 : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c2 : avoidNat 10000 (0x64778FB0 : UInt32).toNat = (0x95E56AD1 : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c3 : avoidNat 10000 (0x95E56AD1 : UInt32).toNat = (0x37CB515E : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c4 : avoidNat 10000 (0x37CB515E : UInt32).toNat = (0xD8929733 : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c5 : avoidNat 10000 (0xD8929733 : UInt32).toNat = (0x2F1140F5 : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c6 : avoidNat 10000 (0x2F1140F5 : UInt32).toNat = (0xC5D09182 : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c7 : avoidNat 10000 (0xC5D09182 : UInt32).toNat = (0xB63F5FB8 : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c8 : avoidNat 10000 (0xB63F5FB8 : UInt32).toNat = (0x602A81CF : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c9 : avoidNat 10000 (0x602A81CF : UInt32).toNat = (0x950BFB2B : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c10 : avoidNat 10000 (0x950BFB2B : UInt32).toNat = (0xD86F3B31 : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c11 : avoidNat 10000 (0xD86F3B31 : UInt32).toNat = (0xB641BE3E : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c12 : avoidNat 10000 (0xB641BE3E : UInt32).toNat = (0x2448F543 : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c13 : avoidNat 10000 (0x2448F543 : UInt32).toNat = (0xE0B699AD : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c14 : avoidNat 10000 (0xE0B699AD : UInt32).toNat = (0x250232FC : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c15 : avoidNat 10000 (0x250232FC : UInt32).toNat = (0x39A0585D : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c16 : avoidNat 10000 (0x39A0585D : UInt32).toNat = (0x78463694 : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c17 : avoidNat 10000 (0x78463694 : UInt32).toNat = (0x76E37294 : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c18 : avoidNat 10000 (0x76E37294 : UInt32).toNat = (0xB8CF5BDF : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c19 : avoidNat 10000 (0xB8CF5BDF : UInt32).toNat = (0x8C328133 : UInt32).toNat := by decide +kernel
private theorem TailFE7C_00_c20 : avoidNat 7924 (0x8C328133 : UInt32).toNat = (0x6FD84B6F : UInt32).toNat := by decide +kernel

theorem tailfe7c_part_00 : ReachesAvoiding bwd seedEdge 207924 0xFE7C0000 0x6FD84B6F := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0xFE7C0000 0xDA9479FB := reachesAvoiding_of_avoidNat TailFE7C_00_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0xFE7C0000 0x64778FB0 := h0.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0xFE7C0000 0x95E56AD1 := h1.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0xFE7C0000 0x37CB515E := h2.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0xFE7C0000 0xD8929733 := h3.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0xFE7C0000 0x2F1140F5 := h4.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0xFE7C0000 0xC5D09182 := h5.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0xFE7C0000 0xB63F5FB8 := h6.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0xFE7C0000 0x602A81CF := h7.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0xFE7C0000 0x950BFB2B := h8.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0xFE7C0000 0xD86F3B31 := h9.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0xFE7C0000 0xB641BE3E := h10.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0xFE7C0000 0x2448F543 := h11.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0xFE7C0000 0xE0B699AD := h12.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0xFE7C0000 0x250232FC := h13.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0xFE7C0000 0x39A0585D := h14.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0xFE7C0000 0x78463694 := h15.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0xFE7C0000 0x76E37294 := h16.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0xFE7C0000 0xB8CF5BDF := h17.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0xFE7C0000 0x8C328133 := h18.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c19 (by decide)) (by decide)
  exact h19.trans_eq (reachesAvoiding_of_avoidNat TailFE7C_00_c20 (by decide)) (by decide)

end Gap8Cert
