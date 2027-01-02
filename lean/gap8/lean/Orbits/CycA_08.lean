import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycA_08_c0 : avoidNat 10000 (0x9EEB81B8 : UInt32).toNat = (0xAC837778 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c1 : avoidNat 10000 (0xAC837778 : UInt32).toNat = (0xFD4D4731 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c2 : avoidNat 10000 (0xFD4D4731 : UInt32).toNat = (0x1CC633B6 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c3 : avoidNat 10000 (0x1CC633B6 : UInt32).toNat = (0xBE29F68A : UInt32).toNat := by decide +kernel
private theorem CycA_08_c4 : avoidNat 10000 (0xBE29F68A : UInt32).toNat = (0x160B9F1F : UInt32).toNat := by decide +kernel
private theorem CycA_08_c5 : avoidNat 10000 (0x160B9F1F : UInt32).toNat = (0x6041DD44 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c6 : avoidNat 10000 (0x6041DD44 : UInt32).toNat = (0x1AE4A0FB : UInt32).toNat := by decide +kernel
private theorem CycA_08_c7 : avoidNat 10000 (0x1AE4A0FB : UInt32).toNat = (0x179770F1 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c8 : avoidNat 10000 (0x179770F1 : UInt32).toNat = (0x647F4F9C : UInt32).toNat := by decide +kernel
private theorem CycA_08_c9 : avoidNat 10000 (0x647F4F9C : UInt32).toNat = (0x8F5E71E8 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c10 : avoidNat 10000 (0x8F5E71E8 : UInt32).toNat = (0x035B00E4 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c11 : avoidNat 10000 (0x035B00E4 : UInt32).toNat = (0xFED93F06 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c12 : avoidNat 10000 (0xFED93F06 : UInt32).toNat = (0x8C12F7DC : UInt32).toNat := by decide +kernel
private theorem CycA_08_c13 : avoidNat 10000 (0x8C12F7DC : UInt32).toNat = (0x39F2CF9A : UInt32).toNat := by decide +kernel
private theorem CycA_08_c14 : avoidNat 10000 (0x39F2CF9A : UInt32).toNat = (0xFF4D2FE1 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c15 : avoidNat 10000 (0xFF4D2FE1 : UInt32).toNat = (0x7CEE7C26 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c16 : avoidNat 10000 (0x7CEE7C26 : UInt32).toNat = (0x25BC8822 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c17 : avoidNat 10000 (0x25BC8822 : UInt32).toNat = (0xBD0F241B : UInt32).toNat := by decide +kernel
private theorem CycA_08_c18 : avoidNat 10000 (0xBD0F241B : UInt32).toNat = (0xD7AC7134 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c19 : avoidNat 10000 (0xD7AC7134 : UInt32).toNat = (0x40DB48FF : UInt32).toNat := by decide +kernel
private theorem CycA_08_c20 : avoidNat 10000 (0x40DB48FF : UInt32).toNat = (0x91C4442B : UInt32).toNat := by decide +kernel
private theorem CycA_08_c21 : avoidNat 10000 (0x91C4442B : UInt32).toNat = (0xBC43AA4D : UInt32).toNat := by decide +kernel
private theorem CycA_08_c22 : avoidNat 10000 (0xBC43AA4D : UInt32).toNat = (0x33203097 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c23 : avoidNat 10000 (0x33203097 : UInt32).toNat = (0x800AC445 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c24 : avoidNat 10000 (0x800AC445 : UInt32).toNat = (0xADD4054D : UInt32).toNat := by decide +kernel
private theorem CycA_08_c25 : avoidNat 10000 (0xADD4054D : UInt32).toNat = (0x466BEE09 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c26 : avoidNat 10000 (0x466BEE09 : UInt32).toNat = (0xC50AC840 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c27 : avoidNat 10000 (0xC50AC840 : UInt32).toNat = (0xCC64176F : UInt32).toNat := by decide +kernel
private theorem CycA_08_c28 : avoidNat 10000 (0xCC64176F : UInt32).toNat = (0xE5F9799C : UInt32).toNat := by decide +kernel
private theorem CycA_08_c29 : avoidNat 10000 (0xE5F9799C : UInt32).toNat = (0xD4D6A415 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c30 : avoidNat 10000 (0xD4D6A415 : UInt32).toNat = (0xAACBD731 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c31 : avoidNat 10000 (0xAACBD731 : UInt32).toNat = (0xCDFC4E7A : UInt32).toNat := by decide +kernel
private theorem CycA_08_c32 : avoidNat 10000 (0xCDFC4E7A : UInt32).toNat = (0x95776317 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c33 : avoidNat 10000 (0x95776317 : UInt32).toNat = (0xF2B547F4 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c34 : avoidNat 10000 (0xF2B547F4 : UInt32).toNat = (0x64C10C43 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c35 : avoidNat 10000 (0x64C10C43 : UInt32).toNat = (0x825A301D : UInt32).toNat := by decide +kernel
private theorem CycA_08_c36 : avoidNat 10000 (0x825A301D : UInt32).toNat = (0x795DBBC9 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c37 : avoidNat 10000 (0x795DBBC9 : UInt32).toNat = (0x5E547143 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c38 : avoidNat 10000 (0x5E547143 : UInt32).toNat = (0xABA3979C : UInt32).toNat := by decide +kernel
private theorem CycA_08_c39 : avoidNat 10000 (0xABA3979C : UInt32).toNat = (0x5EDA2737 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c40 : avoidNat 10000 (0x5EDA2737 : UInt32).toNat = (0x7382DD0E : UInt32).toNat := by decide +kernel
private theorem CycA_08_c41 : avoidNat 10000 (0x7382DD0E : UInt32).toNat = (0x000F0FCB : UInt32).toNat := by decide +kernel
private theorem CycA_08_c42 : avoidNat 10000 (0x000F0FCB : UInt32).toNat = (0xF9F1CE62 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c43 : avoidNat 10000 (0xF9F1CE62 : UInt32).toNat = (0x15D6504F : UInt32).toNat := by decide +kernel
private theorem CycA_08_c44 : avoidNat 10000 (0x15D6504F : UInt32).toNat = (0x4B34D632 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c45 : avoidNat 10000 (0x4B34D632 : UInt32).toNat = (0x39BA3911 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c46 : avoidNat 10000 (0x39BA3911 : UInt32).toNat = (0xE222335D : UInt32).toNat := by decide +kernel
private theorem CycA_08_c47 : avoidNat 10000 (0xE222335D : UInt32).toNat = (0xD941DA0A : UInt32).toNat := by decide +kernel
private theorem CycA_08_c48 : avoidNat 10000 (0xD941DA0A : UInt32).toNat = (0x4AE9DD10 : UInt32).toNat := by decide +kernel
private theorem CycA_08_c49 : avoidNat 10000 (0x4AE9DD10 : UInt32).toNat = (0x1D564805 : UInt32).toNat := by decide +kernel

theorem cyca_part_08 : ReachesAvoiding bwd seedEdge 500000 0x9EEB81B8 0x1D564805 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x9EEB81B8 0xAC837778 := reachesAvoiding_of_avoidNat CycA_08_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x9EEB81B8 0xFD4D4731 := h0.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x9EEB81B8 0x1CC633B6 := h1.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x9EEB81B8 0xBE29F68A := h2.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x9EEB81B8 0x160B9F1F := h3.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x9EEB81B8 0x6041DD44 := h4.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x9EEB81B8 0x1AE4A0FB := h5.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x9EEB81B8 0x179770F1 := h6.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x9EEB81B8 0x647F4F9C := h7.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x9EEB81B8 0x8F5E71E8 := h8.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x9EEB81B8 0x035B00E4 := h9.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x9EEB81B8 0xFED93F06 := h10.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x9EEB81B8 0x8C12F7DC := h11.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x9EEB81B8 0x39F2CF9A := h12.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x9EEB81B8 0xFF4D2FE1 := h13.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x9EEB81B8 0x7CEE7C26 := h14.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x9EEB81B8 0x25BC8822 := h15.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x9EEB81B8 0xBD0F241B := h16.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x9EEB81B8 0xD7AC7134 := h17.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x9EEB81B8 0x40DB48FF := h18.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x9EEB81B8 0x91C4442B := h19.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x9EEB81B8 0xBC43AA4D := h20.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x9EEB81B8 0x33203097 := h21.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x9EEB81B8 0x800AC445 := h22.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x9EEB81B8 0xADD4054D := h23.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0x9EEB81B8 0x466BEE09 := h24.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0x9EEB81B8 0xC50AC840 := h25.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0x9EEB81B8 0xCC64176F := h26.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0x9EEB81B8 0xE5F9799C := h27.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0x9EEB81B8 0xD4D6A415 := h28.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0x9EEB81B8 0xAACBD731 := h29.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0x9EEB81B8 0xCDFC4E7A := h30.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0x9EEB81B8 0x95776317 := h31.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0x9EEB81B8 0xF2B547F4 := h32.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0x9EEB81B8 0x64C10C43 := h33.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0x9EEB81B8 0x825A301D := h34.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0x9EEB81B8 0x795DBBC9 := h35.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0x9EEB81B8 0x5E547143 := h36.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0x9EEB81B8 0xABA3979C := h37.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0x9EEB81B8 0x5EDA2737 := h38.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0x9EEB81B8 0x7382DD0E := h39.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0x9EEB81B8 0x000F0FCB := h40.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0x9EEB81B8 0xF9F1CE62 := h41.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0x9EEB81B8 0x15D6504F := h42.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0x9EEB81B8 0x4B34D632 := h43.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0x9EEB81B8 0x39BA3911 := h44.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0x9EEB81B8 0xE222335D := h45.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0x9EEB81B8 0xD941DA0A := h46.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0x9EEB81B8 0x4AE9DD10 := h47.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycA_08_c49 (by decide)) (by decide)

end Gap8Cert
