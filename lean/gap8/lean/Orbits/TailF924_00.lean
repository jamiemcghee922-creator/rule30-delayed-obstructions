import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem TailF924_00_c0 : avoidNat 10000 (0xF9240000 : UInt32).toNat = (0x71792FBA : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c1 : avoidNat 10000 (0x71792FBA : UInt32).toNat = (0x20366CD6 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c2 : avoidNat 10000 (0x20366CD6 : UInt32).toNat = (0x0CC29F37 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c3 : avoidNat 10000 (0x0CC29F37 : UInt32).toNat = (0xDCCBB073 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c4 : avoidNat 10000 (0xDCCBB073 : UInt32).toNat = (0x915E3066 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c5 : avoidNat 10000 (0x915E3066 : UInt32).toNat = (0xDAAEA90A : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c6 : avoidNat 10000 (0xDAAEA90A : UInt32).toNat = (0x14EA4FF7 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c7 : avoidNat 10000 (0x14EA4FF7 : UInt32).toNat = (0xFD790784 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c8 : avoidNat 10000 (0xFD790784 : UInt32).toNat = (0x6C0265AF : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c9 : avoidNat 10000 (0x6C0265AF : UInt32).toNat = (0xDAFAC0B2 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c10 : avoidNat 10000 (0xDAFAC0B2 : UInt32).toNat = (0xF0FC2850 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c11 : avoidNat 10000 (0xF0FC2850 : UInt32).toNat = (0x10A8BA45 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c12 : avoidNat 10000 (0x10A8BA45 : UInt32).toNat = (0xD251D8B7 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c13 : avoidNat 10000 (0xD251D8B7 : UInt32).toNat = (0x2A68F231 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c14 : avoidNat 10000 (0x2A68F231 : UInt32).toNat = (0x07FCCFE1 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c15 : avoidNat 10000 (0x07FCCFE1 : UInt32).toNat = (0xAA6DEBDB : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c16 : avoidNat 10000 (0xAA6DEBDB : UInt32).toNat = (0xEF767A23 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c17 : avoidNat 10000 (0xEF767A23 : UInt32).toNat = (0x05E0BF8F : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c18 : avoidNat 10000 (0x05E0BF8F : UInt32).toNat = (0x1843E2DA : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c19 : avoidNat 10000 (0x1843E2DA : UInt32).toNat = (0xF1266E3B : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c20 : avoidNat 10000 (0xF1266E3B : UInt32).toNat = (0x29369B1A : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c21 : avoidNat 10000 (0x29369B1A : UInt32).toNat = (0x809AF832 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c22 : avoidNat 10000 (0x809AF832 : UInt32).toNat = (0x424490EC : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c23 : avoidNat 10000 (0x424490EC : UInt32).toNat = (0x196EE7CC : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c24 : avoidNat 10000 (0x196EE7CC : UInt32).toNat = (0x3B8C80DD : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c25 : avoidNat 10000 (0x3B8C80DD : UInt32).toNat = (0x7CA0F398 : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c26 : avoidNat 10000 (0x7CA0F398 : UInt32).toNat = (0xFEF42E8B : UInt32).toNat := by decide +kernel
private theorem TailF924_00_c27 : avoidNat 2916 (0xFEF42E8B : UInt32).toNat = (0x1B035605 : UInt32).toNat := by decide +kernel

theorem tailf924_part_00 : ReachesAvoiding bwd seedEdge 272916 0xF9240000 0x1B035605 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0xF9240000 0x71792FBA := reachesAvoiding_of_avoidNat TailF924_00_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0xF9240000 0x20366CD6 := h0.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0xF9240000 0x0CC29F37 := h1.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0xF9240000 0xDCCBB073 := h2.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0xF9240000 0x915E3066 := h3.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0xF9240000 0xDAAEA90A := h4.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0xF9240000 0x14EA4FF7 := h5.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0xF9240000 0xFD790784 := h6.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0xF9240000 0x6C0265AF := h7.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0xF9240000 0xDAFAC0B2 := h8.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0xF9240000 0xF0FC2850 := h9.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0xF9240000 0x10A8BA45 := h10.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0xF9240000 0xD251D8B7 := h11.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0xF9240000 0x2A68F231 := h12.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0xF9240000 0x07FCCFE1 := h13.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0xF9240000 0xAA6DEBDB := h14.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0xF9240000 0xEF767A23 := h15.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0xF9240000 0x05E0BF8F := h16.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0xF9240000 0x1843E2DA := h17.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0xF9240000 0xF1266E3B := h18.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0xF9240000 0x29369B1A := h19.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0xF9240000 0x809AF832 := h20.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0xF9240000 0x424490EC := h21.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0xF9240000 0x196EE7CC := h22.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0xF9240000 0x3B8C80DD := h23.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0xF9240000 0x7CA0F398 := h24.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0xF9240000 0xFEF42E8B := h25.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c26 (by decide)) (by decide)
  exact h26.trans_eq (reachesAvoiding_of_avoidNat TailF924_00_c27 (by decide)) (by decide)

end Gap8Cert
