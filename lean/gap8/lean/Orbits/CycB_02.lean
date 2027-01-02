import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycB_02_c0 : avoidNat 10000 (0x3C6A77BD : UInt32).toNat = (0x0FCBE28F : UInt32).toNat := by decide +kernel
private theorem CycB_02_c1 : avoidNat 10000 (0x0FCBE28F : UInt32).toNat = (0xC1CBA3B2 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c2 : avoidNat 10000 (0xC1CBA3B2 : UInt32).toNat = (0x214067A5 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c3 : avoidNat 10000 (0x214067A5 : UInt32).toNat = (0xCE700C82 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c4 : avoidNat 10000 (0xCE700C82 : UInt32).toNat = (0xF7D7277A : UInt32).toNat := by decide +kernel
private theorem CycB_02_c5 : avoidNat 10000 (0xF7D7277A : UInt32).toNat = (0x755C1DC0 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c6 : avoidNat 10000 (0x755C1DC0 : UInt32).toNat = (0x7653A312 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c7 : avoidNat 10000 (0x7653A312 : UInt32).toNat = (0xC3082BA6 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c8 : avoidNat 10000 (0xC3082BA6 : UInt32).toNat = (0x0383D62C : UInt32).toNat := by decide +kernel
private theorem CycB_02_c9 : avoidNat 10000 (0x0383D62C : UInt32).toNat = (0x6FAA4290 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c10 : avoidNat 10000 (0x6FAA4290 : UInt32).toNat = (0x24527199 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c11 : avoidNat 10000 (0x24527199 : UInt32).toNat = (0xDDD0FD51 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c12 : avoidNat 10000 (0xDDD0FD51 : UInt32).toNat = (0x0FE9745B : UInt32).toNat := by decide +kernel
private theorem CycB_02_c13 : avoidNat 10000 (0x0FE9745B : UInt32).toNat = (0xE08CBADD : UInt32).toNat := by decide +kernel
private theorem CycB_02_c14 : avoidNat 10000 (0xE08CBADD : UInt32).toNat = (0x30B52FEE : UInt32).toNat := by decide +kernel
private theorem CycB_02_c15 : avoidNat 10000 (0x30B52FEE : UInt32).toNat = (0xC1B8B70D : UInt32).toNat := by decide +kernel
private theorem CycB_02_c16 : avoidNat 10000 (0xC1B8B70D : UInt32).toNat = (0xECAEB8B1 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c17 : avoidNat 10000 (0xECAEB8B1 : UInt32).toNat = (0x6D31215E : UInt32).toNat := by decide +kernel
private theorem CycB_02_c18 : avoidNat 10000 (0x6D31215E : UInt32).toNat = (0xDADB8C0A : UInt32).toNat := by decide +kernel
private theorem CycB_02_c19 : avoidNat 10000 (0xDADB8C0A : UInt32).toNat = (0x5BE8DDA2 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c20 : avoidNat 10000 (0x5BE8DDA2 : UInt32).toNat = (0x7046C6E5 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c21 : avoidNat 10000 (0x7046C6E5 : UInt32).toNat = (0x1D49B296 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c22 : avoidNat 10000 (0x1D49B296 : UInt32).toNat = (0xB5784F24 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c23 : avoidNat 10000 (0xB5784F24 : UInt32).toNat = (0xB801428B : UInt32).toNat := by decide +kernel
private theorem CycB_02_c24 : avoidNat 10000 (0xB801428B : UInt32).toNat = (0xDEE53F02 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c25 : avoidNat 10000 (0xDEE53F02 : UInt32).toNat = (0x0C97BD94 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c26 : avoidNat 10000 (0x0C97BD94 : UInt32).toNat = (0x74AB9583 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c27 : avoidNat 10000 (0x74AB9583 : UInt32).toNat = (0xD18BE262 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c28 : avoidNat 10000 (0xD18BE262 : UInt32).toNat = (0x0EA3B80B : UInt32).toNat := by decide +kernel
private theorem CycB_02_c29 : avoidNat 10000 (0x0EA3B80B : UInt32).toNat = (0xA7696741 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c30 : avoidNat 10000 (0xA7696741 : UInt32).toNat = (0x56914F77 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c31 : avoidNat 10000 (0x56914F77 : UInt32).toNat = (0xA184D464 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c32 : avoidNat 10000 (0xA184D464 : UInt32).toNat = (0x690F526C : UInt32).toNat := by decide +kernel
private theorem CycB_02_c33 : avoidNat 10000 (0x690F526C : UInt32).toNat = (0x272969E3 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c34 : avoidNat 10000 (0x272969E3 : UInt32).toNat = (0x0FF4417E : UInt32).toNat := by decide +kernel
private theorem CycB_02_c35 : avoidNat 10000 (0x0FF4417E : UInt32).toNat = (0x4D9904E7 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c36 : avoidNat 10000 (0x4D9904E7 : UInt32).toNat = (0xE40CAC3B : UInt32).toNat := by decide +kernel
private theorem CycB_02_c37 : avoidNat 10000 (0xE40CAC3B : UInt32).toNat = (0x973A4C6D : UInt32).toNat := by decide +kernel
private theorem CycB_02_c38 : avoidNat 10000 (0x973A4C6D : UInt32).toNat = (0xE047EB5D : UInt32).toNat := by decide +kernel
private theorem CycB_02_c39 : avoidNat 10000 (0xE047EB5D : UInt32).toNat = (0x82010294 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c40 : avoidNat 10000 (0x82010294 : UInt32).toNat = (0xA7AA5E2F : UInt32).toNat := by decide +kernel
private theorem CycB_02_c41 : avoidNat 10000 (0xA7AA5E2F : UInt32).toNat = (0xD31D335C : UInt32).toNat := by decide +kernel
private theorem CycB_02_c42 : avoidNat 10000 (0xD31D335C : UInt32).toNat = (0x6B8F3596 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c43 : avoidNat 10000 (0x6B8F3596 : UInt32).toNat = (0xFFDD0AB2 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c44 : avoidNat 10000 (0xFFDD0AB2 : UInt32).toNat = (0xA43CF44B : UInt32).toNat := by decide +kernel
private theorem CycB_02_c45 : avoidNat 10000 (0xA43CF44B : UInt32).toNat = (0x615CE319 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c46 : avoidNat 10000 (0x615CE319 : UInt32).toNat = (0x04AEDA9D : UInt32).toNat := by decide +kernel
private theorem CycB_02_c47 : avoidNat 10000 (0x04AEDA9D : UInt32).toNat = (0xBC4F5E73 : UInt32).toNat := by decide +kernel
private theorem CycB_02_c48 : avoidNat 10000 (0xBC4F5E73 : UInt32).toNat = (0x4E132FCD : UInt32).toNat := by decide +kernel
private theorem CycB_02_c49 : avoidNat 10000 (0x4E132FCD : UInt32).toNat = (0x58E0017C : UInt32).toNat := by decide +kernel

theorem cycb_part_02 : ReachesAvoiding bwd seedEdge 500000 0x3C6A77BD 0x58E0017C := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x3C6A77BD 0x0FCBE28F := reachesAvoiding_of_avoidNat CycB_02_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x3C6A77BD 0xC1CBA3B2 := h0.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x3C6A77BD 0x214067A5 := h1.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x3C6A77BD 0xCE700C82 := h2.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x3C6A77BD 0xF7D7277A := h3.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x3C6A77BD 0x755C1DC0 := h4.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x3C6A77BD 0x7653A312 := h5.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x3C6A77BD 0xC3082BA6 := h6.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x3C6A77BD 0x0383D62C := h7.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x3C6A77BD 0x6FAA4290 := h8.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x3C6A77BD 0x24527199 := h9.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x3C6A77BD 0xDDD0FD51 := h10.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x3C6A77BD 0x0FE9745B := h11.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x3C6A77BD 0xE08CBADD := h12.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x3C6A77BD 0x30B52FEE := h13.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x3C6A77BD 0xC1B8B70D := h14.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x3C6A77BD 0xECAEB8B1 := h15.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x3C6A77BD 0x6D31215E := h16.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x3C6A77BD 0xDADB8C0A := h17.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x3C6A77BD 0x5BE8DDA2 := h18.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x3C6A77BD 0x7046C6E5 := h19.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x3C6A77BD 0x1D49B296 := h20.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x3C6A77BD 0xB5784F24 := h21.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x3C6A77BD 0xB801428B := h22.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x3C6A77BD 0xDEE53F02 := h23.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0x3C6A77BD 0x0C97BD94 := h24.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0x3C6A77BD 0x74AB9583 := h25.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0x3C6A77BD 0xD18BE262 := h26.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0x3C6A77BD 0x0EA3B80B := h27.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0x3C6A77BD 0xA7696741 := h28.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0x3C6A77BD 0x56914F77 := h29.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0x3C6A77BD 0xA184D464 := h30.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0x3C6A77BD 0x690F526C := h31.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0x3C6A77BD 0x272969E3 := h32.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0x3C6A77BD 0x0FF4417E := h33.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0x3C6A77BD 0x4D9904E7 := h34.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0x3C6A77BD 0xE40CAC3B := h35.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0x3C6A77BD 0x973A4C6D := h36.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0x3C6A77BD 0xE047EB5D := h37.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0x3C6A77BD 0x82010294 := h38.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0x3C6A77BD 0xA7AA5E2F := h39.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0x3C6A77BD 0xD31D335C := h40.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0x3C6A77BD 0x6B8F3596 := h41.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0x3C6A77BD 0xFFDD0AB2 := h42.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0x3C6A77BD 0xA43CF44B := h43.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0x3C6A77BD 0x615CE319 := h44.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0x3C6A77BD 0x04AEDA9D := h45.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0x3C6A77BD 0xBC4F5E73 := h46.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0x3C6A77BD 0x4E132FCD := h47.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycB_02_c49 (by decide)) (by decide)

end Gap8Cert
