import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem TailFFE4_00_c0 : avoidNat 10000 (0xFFE40000 : UInt32).toNat = (0xBE4B1539 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c1 : avoidNat 10000 (0xBE4B1539 : UInt32).toNat = (0x8857A52E : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c2 : avoidNat 10000 (0x8857A52E : UInt32).toNat = (0x03295291 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c3 : avoidNat 10000 (0x03295291 : UInt32).toNat = (0xB22972C3 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c4 : avoidNat 10000 (0xB22972C3 : UInt32).toNat = (0x22251AF7 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c5 : avoidNat 10000 (0x22251AF7 : UInt32).toNat = (0x87AAC55A : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c6 : avoidNat 10000 (0x87AAC55A : UInt32).toNat = (0xFCD98F34 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c7 : avoidNat 10000 (0xFCD98F34 : UInt32).toNat = (0x69005C71 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c8 : avoidNat 10000 (0x69005C71 : UInt32).toNat = (0xEC39AD22 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c9 : avoidNat 10000 (0xEC39AD22 : UInt32).toNat = (0x02B75B26 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c10 : avoidNat 10000 (0x02B75B26 : UInt32).toNat = (0x721A04BD : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c11 : avoidNat 10000 (0x721A04BD : UInt32).toNat = (0x472EB6A2 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c12 : avoidNat 10000 (0x472EB6A2 : UInt32).toNat = (0x87A00448 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c13 : avoidNat 10000 (0x87A00448 : UInt32).toNat = (0x43D30958 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c14 : avoidNat 10000 (0x43D30958 : UInt32).toNat = (0x9FEC73F7 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c15 : avoidNat 10000 (0x9FEC73F7 : UInt32).toNat = (0xCBB47EEB : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c16 : avoidNat 10000 (0xCBB47EEB : UInt32).toNat = (0x83B64617 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c17 : avoidNat 10000 (0x83B64617 : UInt32).toNat = (0x43FFF938 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c18 : avoidNat 10000 (0x43FFF938 : UInt32).toNat = (0xF1614B7B : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c19 : avoidNat 10000 (0xF1614B7B : UInt32).toNat = (0x4D3362E1 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c20 : avoidNat 10000 (0x4D3362E1 : UInt32).toNat = (0x3E33A3D0 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c21 : avoidNat 10000 (0x3E33A3D0 : UInt32).toNat = (0x69976495 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c22 : avoidNat 10000 (0x69976495 : UInt32).toNat = (0x4319BDC7 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c23 : avoidNat 10000 (0x4319BDC7 : UInt32).toNat = (0x914ED1FC : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c24 : avoidNat 10000 (0x914ED1FC : UInt32).toNat = (0x8F7F4958 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c25 : avoidNat 10000 (0x8F7F4958 : UInt32).toNat = (0xB3FF6111 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c26 : avoidNat 10000 (0xB3FF6111 : UInt32).toNat = (0xD9A269C1 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c27 : avoidNat 10000 (0xD9A269C1 : UInt32).toNat = (0x0A580758 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c28 : avoidNat 10000 (0x0A580758 : UInt32).toNat = (0x00557F6B : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c29 : avoidNat 10000 (0x00557F6B : UInt32).toNat = (0x6EA31613 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c30 : avoidNat 10000 (0x6EA31613 : UInt32).toNat = (0x7946E24C : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c31 : avoidNat 10000 (0x7946E24C : UInt32).toNat = (0x96A8DB61 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c32 : avoidNat 10000 (0x96A8DB61 : UInt32).toNat = (0x98C9B90E : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c33 : avoidNat 10000 (0x98C9B90E : UInt32).toNat = (0x7E02EF14 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c34 : avoidNat 10000 (0x7E02EF14 : UInt32).toNat = (0x8630E59D : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c35 : avoidNat 10000 (0x8630E59D : UInt32).toNat = (0x0016BD5F : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c36 : avoidNat 10000 (0x0016BD5F : UInt32).toNat = (0x57F2C66C : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c37 : avoidNat 10000 (0x57F2C66C : UInt32).toNat = (0xA9B8C826 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c38 : avoidNat 10000 (0xA9B8C826 : UInt32).toNat = (0xB7030C1B : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c39 : avoidNat 10000 (0xB7030C1B : UInt32).toNat = (0x847BE6E1 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c40 : avoidNat 10000 (0x847BE6E1 : UInt32).toNat = (0xDE93C0F2 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c41 : avoidNat 10000 (0xDE93C0F2 : UInt32).toNat = (0x8160C63F : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c42 : avoidNat 10000 (0x8160C63F : UInt32).toNat = (0x5A3AA9CC : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c43 : avoidNat 10000 (0x5A3AA9CC : UInt32).toNat = (0x9072BCE3 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c44 : avoidNat 10000 (0x9072BCE3 : UInt32).toNat = (0xEC6D1B1A : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c45 : avoidNat 10000 (0xEC6D1B1A : UInt32).toNat = (0x450FB3CC : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c46 : avoidNat 10000 (0x450FB3CC : UInt32).toNat = (0x4A6439F6 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c47 : avoidNat 10000 (0x4A6439F6 : UInt32).toNat = (0x65C926DD : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c48 : avoidNat 10000 (0x65C926DD : UInt32).toNat = (0x01732A47 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_00_c49 : avoidNat 10000 (0x01732A47 : UInt32).toNat = (0x1B431EBB : UInt32).toNat := by decide +kernel

theorem tailffe4_part_00 : ReachesAvoiding bwd seedEdge 500000 0xFFE40000 0x1B431EBB := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0xFFE40000 0xBE4B1539 := reachesAvoiding_of_avoidNat TailFFE4_00_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0xFFE40000 0x8857A52E := h0.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0xFFE40000 0x03295291 := h1.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0xFFE40000 0xB22972C3 := h2.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0xFFE40000 0x22251AF7 := h3.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0xFFE40000 0x87AAC55A := h4.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0xFFE40000 0xFCD98F34 := h5.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0xFFE40000 0x69005C71 := h6.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0xFFE40000 0xEC39AD22 := h7.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0xFFE40000 0x02B75B26 := h8.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0xFFE40000 0x721A04BD := h9.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0xFFE40000 0x472EB6A2 := h10.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0xFFE40000 0x87A00448 := h11.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0xFFE40000 0x43D30958 := h12.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0xFFE40000 0x9FEC73F7 := h13.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0xFFE40000 0xCBB47EEB := h14.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0xFFE40000 0x83B64617 := h15.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0xFFE40000 0x43FFF938 := h16.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0xFFE40000 0xF1614B7B := h17.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0xFFE40000 0x4D3362E1 := h18.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0xFFE40000 0x3E33A3D0 := h19.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0xFFE40000 0x69976495 := h20.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0xFFE40000 0x4319BDC7 := h21.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0xFFE40000 0x914ED1FC := h22.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0xFFE40000 0x8F7F4958 := h23.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0xFFE40000 0xB3FF6111 := h24.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0xFFE40000 0xD9A269C1 := h25.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0xFFE40000 0x0A580758 := h26.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0xFFE40000 0x00557F6B := h27.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0xFFE40000 0x6EA31613 := h28.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0xFFE40000 0x7946E24C := h29.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0xFFE40000 0x96A8DB61 := h30.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0xFFE40000 0x98C9B90E := h31.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0xFFE40000 0x7E02EF14 := h32.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0xFFE40000 0x8630E59D := h33.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0xFFE40000 0x0016BD5F := h34.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0xFFE40000 0x57F2C66C := h35.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0xFFE40000 0xA9B8C826 := h36.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0xFFE40000 0xB7030C1B := h37.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0xFFE40000 0x847BE6E1 := h38.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0xFFE40000 0xDE93C0F2 := h39.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0xFFE40000 0x8160C63F := h40.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0xFFE40000 0x5A3AA9CC := h41.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0xFFE40000 0x9072BCE3 := h42.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0xFFE40000 0xEC6D1B1A := h43.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0xFFE40000 0x450FB3CC := h44.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0xFFE40000 0x4A6439F6 := h45.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0xFFE40000 0x65C926DD := h46.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0xFFE40000 0x01732A47 := h47.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_00_c49 (by decide)) (by decide)

end Gap8Cert
