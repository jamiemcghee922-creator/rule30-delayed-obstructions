import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycB_00_c0 : avoidNat 10000 (0x00000353 : UInt32).toNat = (0x0D5ACCE8 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c1 : avoidNat 10000 (0x0D5ACCE8 : UInt32).toNat = (0x0544B9C1 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c2 : avoidNat 10000 (0x0544B9C1 : UInt32).toNat = (0xD207F540 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c3 : avoidNat 10000 (0xD207F540 : UInt32).toNat = (0x606C29C9 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c4 : avoidNat 10000 (0x606C29C9 : UInt32).toNat = (0x0B1D9D86 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c5 : avoidNat 10000 (0x0B1D9D86 : UInt32).toNat = (0xFED7F7A4 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c6 : avoidNat 10000 (0xFED7F7A4 : UInt32).toNat = (0x20F6CE35 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c7 : avoidNat 10000 (0x20F6CE35 : UInt32).toNat = (0x0B0E7D2E : UInt32).toNat := by decide +kernel
private theorem CycB_00_c8 : avoidNat 10000 (0x0B0E7D2E : UInt32).toNat = (0x623CEB5D : UInt32).toNat := by decide +kernel
private theorem CycB_00_c9 : avoidNat 10000 (0x623CEB5D : UInt32).toNat = (0x183ACD9C : UInt32).toNat := by decide +kernel
private theorem CycB_00_c10 : avoidNat 10000 (0x183ACD9C : UInt32).toNat = (0x37890A59 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c11 : avoidNat 10000 (0x37890A59 : UInt32).toNat = (0xFF9441F0 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c12 : avoidNat 10000 (0xFF9441F0 : UInt32).toNat = (0x93103FCB : UInt32).toNat := by decide +kernel
private theorem CycB_00_c13 : avoidNat 10000 (0x93103FCB : UInt32).toNat = (0x72554EA5 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c14 : avoidNat 10000 (0x72554EA5 : UInt32).toNat = (0x10DEF958 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c15 : avoidNat 10000 (0x10DEF958 : UInt32).toNat = (0x95DBA536 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c16 : avoidNat 10000 (0x95DBA536 : UInt32).toNat = (0x26D5B52F : UInt32).toNat := by decide +kernel
private theorem CycB_00_c17 : avoidNat 10000 (0x26D5B52F : UInt32).toNat = (0x6883B578 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c18 : avoidNat 10000 (0x6883B578 : UInt32).toNat = (0x0355EA62 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c19 : avoidNat 10000 (0x0355EA62 : UInt32).toNat = (0x7FCA3A83 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c20 : avoidNat 10000 (0x7FCA3A83 : UInt32).toNat = (0xC13C02E2 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c21 : avoidNat 10000 (0xC13C02E2 : UInt32).toNat = (0x83EFE562 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c22 : avoidNat 10000 (0x83EFE562 : UInt32).toNat = (0xF39BFEE7 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c23 : avoidNat 10000 (0xF39BFEE7 : UInt32).toNat = (0xC132930A : UInt32).toNat := by decide +kernel
private theorem CycB_00_c24 : avoidNat 10000 (0xC132930A : UInt32).toNat = (0xFBBAEF31 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c25 : avoidNat 10000 (0xFBBAEF31 : UInt32).toNat = (0x91D17DF2 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c26 : avoidNat 10000 (0x91D17DF2 : UInt32).toNat = (0xE07BF301 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c27 : avoidNat 10000 (0xE07BF301 : UInt32).toNat = (0xB6F6DCF9 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c28 : avoidNat 10000 (0xB6F6DCF9 : UInt32).toNat = (0x7670BAC0 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c29 : avoidNat 10000 (0x7670BAC0 : UInt32).toNat = (0x0EAC75C0 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c30 : avoidNat 10000 (0x0EAC75C0 : UInt32).toNat = (0x9F328BB9 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c31 : avoidNat 10000 (0x9F328BB9 : UInt32).toNat = (0x555B8B08 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c32 : avoidNat 10000 (0x555B8B08 : UInt32).toNat = (0xDC26B758 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c33 : avoidNat 10000 (0xDC26B758 : UInt32).toNat = (0x261FB8D9 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c34 : avoidNat 10000 (0x261FB8D9 : UInt32).toNat = (0x55D4D620 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c35 : avoidNat 10000 (0x55D4D620 : UInt32).toNat = (0xA3F92BC8 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c36 : avoidNat 10000 (0xA3F92BC8 : UInt32).toNat = (0x7B3A717F : UInt32).toNat := by decide +kernel
private theorem CycB_00_c37 : avoidNat 10000 (0x7B3A717F : UInt32).toNat = (0xA872D746 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c38 : avoidNat 10000 (0xA872D746 : UInt32).toNat = (0x0498F0F6 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c39 : avoidNat 10000 (0x0498F0F6 : UInt32).toNat = (0x5DA622FA : UInt32).toNat := by decide +kernel
private theorem CycB_00_c40 : avoidNat 10000 (0x5DA622FA : UInt32).toNat = (0x29AD2105 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c41 : avoidNat 10000 (0x29AD2105 : UInt32).toNat = (0x5CC4BB4F : UInt32).toNat := by decide +kernel
private theorem CycB_00_c42 : avoidNat 10000 (0x5CC4BB4F : UInt32).toNat = (0x087BBFD6 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c43 : avoidNat 10000 (0x087BBFD6 : UInt32).toNat = (0xA827C857 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c44 : avoidNat 10000 (0xA827C857 : UInt32).toNat = (0xEE32DEE6 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c45 : avoidNat 10000 (0xEE32DEE6 : UInt32).toNat = (0xE1F2E0F7 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c46 : avoidNat 10000 (0xE1F2E0F7 : UInt32).toNat = (0x42BC5BD4 : UInt32).toNat := by decide +kernel
private theorem CycB_00_c47 : avoidNat 10000 (0x42BC5BD4 : UInt32).toNat = (0xFEEBC1FF : UInt32).toNat := by decide +kernel
private theorem CycB_00_c48 : avoidNat 10000 (0xFEEBC1FF : UInt32).toNat = (0xE0713FEF : UInt32).toNat := by decide +kernel
private theorem CycB_00_c49 : avoidNat 10000 (0xE0713FEF : UInt32).toNat = (0x2C60F3D8 : UInt32).toNat := by decide +kernel

theorem cycb_part_00 : ReachesAvoiding bwd seedEdge 500000 0x00000353 0x2C60F3D8 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x00000353 0x0D5ACCE8 := reachesAvoiding_of_avoidNat CycB_00_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x00000353 0x0544B9C1 := h0.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x00000353 0xD207F540 := h1.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x00000353 0x606C29C9 := h2.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x00000353 0x0B1D9D86 := h3.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x00000353 0xFED7F7A4 := h4.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x00000353 0x20F6CE35 := h5.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x00000353 0x0B0E7D2E := h6.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x00000353 0x623CEB5D := h7.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x00000353 0x183ACD9C := h8.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x00000353 0x37890A59 := h9.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x00000353 0xFF9441F0 := h10.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x00000353 0x93103FCB := h11.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x00000353 0x72554EA5 := h12.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x00000353 0x10DEF958 := h13.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x00000353 0x95DBA536 := h14.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x00000353 0x26D5B52F := h15.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x00000353 0x6883B578 := h16.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x00000353 0x0355EA62 := h17.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x00000353 0x7FCA3A83 := h18.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x00000353 0xC13C02E2 := h19.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x00000353 0x83EFE562 := h20.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x00000353 0xF39BFEE7 := h21.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x00000353 0xC132930A := h22.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x00000353 0xFBBAEF31 := h23.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0x00000353 0x91D17DF2 := h24.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0x00000353 0xE07BF301 := h25.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0x00000353 0xB6F6DCF9 := h26.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0x00000353 0x7670BAC0 := h27.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0x00000353 0x0EAC75C0 := h28.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0x00000353 0x9F328BB9 := h29.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0x00000353 0x555B8B08 := h30.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0x00000353 0xDC26B758 := h31.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0x00000353 0x261FB8D9 := h32.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0x00000353 0x55D4D620 := h33.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0x00000353 0xA3F92BC8 := h34.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0x00000353 0x7B3A717F := h35.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0x00000353 0xA872D746 := h36.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0x00000353 0x0498F0F6 := h37.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0x00000353 0x5DA622FA := h38.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0x00000353 0x29AD2105 := h39.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0x00000353 0x5CC4BB4F := h40.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0x00000353 0x087BBFD6 := h41.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0x00000353 0xA827C857 := h42.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0x00000353 0xEE32DEE6 := h43.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0x00000353 0xE1F2E0F7 := h44.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0x00000353 0x42BC5BD4 := h45.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0x00000353 0xFEEBC1FF := h46.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0x00000353 0xE0713FEF := h47.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycB_00_c49 (by decide)) (by decide)

end Gap8Cert
