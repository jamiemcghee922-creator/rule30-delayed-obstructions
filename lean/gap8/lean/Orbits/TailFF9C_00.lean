import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem TailFF9C_00_c0 : avoidNat 10000 (0xFF9C0000 : UInt32).toNat = (0x1277D7D4 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c1 : avoidNat 10000 (0x1277D7D4 : UInt32).toNat = (0x91848E57 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c2 : avoidNat 10000 (0x91848E57 : UInt32).toNat = (0x75C6E424 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c3 : avoidNat 10000 (0x75C6E424 : UInt32).toNat = (0x10BFA355 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c4 : avoidNat 10000 (0x10BFA355 : UInt32).toNat = (0x274B5CE1 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c5_q0 : avoidNat 2500 (0x274B5CE1 : UInt32).toNat = (0x7887FC1B : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c5_q1 : avoidNat 2500 (0x7887FC1B : UInt32).toNat = (0x226F93CA : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c5_q2 : avoidNat 2500 (0x226F93CA : UInt32).toNat = (0x759BED2D : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c5_q3 : avoidNat 2500 (0x759BED2D : UInt32).toNat = (0x22C4F698 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c5_reaches : ReachesAvoiding bwd seedEdge 10000 0x274B5CE1 0x22C4F698 := by
  have q0 : ReachesAvoiding bwd seedEdge 2500 0x274B5CE1 0x7887FC1B := reachesAvoiding_of_avoidNat TailFF9C_00_c5_q0 (by decide)
  have q1 : ReachesAvoiding bwd seedEdge 5000 0x274B5CE1 0x226F93CA := q0.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c5_q1 (by decide)) (by decide)
  have q2 : ReachesAvoiding bwd seedEdge 7500 0x274B5CE1 0x759BED2D := q1.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c5_q2 (by decide)) (by decide)
  exact q2.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c5_q3 (by decide)) (by decide)
private theorem TailFF9C_00_c6 : avoidNat 10000 (0x22C4F698 : UInt32).toNat = (0x1DD77E63 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c7 : avoidNat 10000 (0x1DD77E63 : UInt32).toNat = (0x26E17004 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c8 : avoidNat 10000 (0x26E17004 : UInt32).toNat = (0xD32B138B : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c9 : avoidNat 10000 (0xD32B138B : UInt32).toNat = (0x0D8BE7BE : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c10 : avoidNat 10000 (0x0D8BE7BE : UInt32).toNat = (0x7C1E682C : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c11 : avoidNat 10000 (0x7C1E682C : UInt32).toNat = (0xC6F47345 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c12 : avoidNat 10000 (0xC6F47345 : UInt32).toNat = (0x3EC87E0B : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c13 : avoidNat 10000 (0x3EC87E0B : UInt32).toNat = (0xBDB411F2 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c14 : avoidNat 10000 (0xBDB411F2 : UInt32).toNat = (0x28494D41 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c15 : avoidNat 10000 (0x28494D41 : UInt32).toNat = (0x7233FA27 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c16 : avoidNat 10000 (0x7233FA27 : UInt32).toNat = (0xCFE3EC99 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c17 : avoidNat 10000 (0xCFE3EC99 : UInt32).toNat = (0xD7CCE285 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c18 : avoidNat 10000 (0xD7CCE285 : UInt32).toNat = (0x2E3E7681 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c19 : avoidNat 10000 (0x2E3E7681 : UInt32).toNat = (0xD1FFA4B0 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c20 : avoidNat 10000 (0xD1FFA4B0 : UInt32).toNat = (0x5B33BA22 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c21 : avoidNat 10000 (0x5B33BA22 : UInt32).toNat = (0x1D15DFBC : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c22 : avoidNat 10000 (0x1D15DFBC : UInt32).toNat = (0x5A91747D : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c23 : avoidNat 10000 (0x5A91747D : UInt32).toNat = (0x5C3877A9 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c24 : avoidNat 10000 (0x5C3877A9 : UInt32).toNat = (0x2E3E4F9C : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c25 : avoidNat 10000 (0x2E3E4F9C : UInt32).toNat = (0x598B38A5 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c26 : avoidNat 10000 (0x598B38A5 : UInt32).toNat = (0xC5B71031 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c27 : avoidNat 10000 (0xC5B71031 : UInt32).toNat = (0x41DE8713 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c28 : avoidNat 10000 (0x41DE8713 : UInt32).toNat = (0xF4767BF9 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c29 : avoidNat 10000 (0xF4767BF9 : UInt32).toNat = (0xC4076181 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c30 : avoidNat 10000 (0xC4076181 : UInt32).toNat = (0x759E218E : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c31 : avoidNat 10000 (0x759E218E : UInt32).toNat = (0x950FDEC4 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c32 : avoidNat 10000 (0x950FDEC4 : UInt32).toNat = (0x4A0636B4 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c33 : avoidNat 10000 (0x4A0636B4 : UInt32).toNat = (0x6048E57D : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c34 : avoidNat 10000 (0x6048E57D : UInt32).toNat = (0x499BD6C1 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c35 : avoidNat 10000 (0x499BD6C1 : UInt32).toNat = (0x5812A6F3 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c36 : avoidNat 10000 (0x5812A6F3 : UInt32).toNat = (0x4C676AC1 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c37 : avoidNat 10000 (0x4C676AC1 : UInt32).toNat = (0x57B2BB89 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c38 : avoidNat 10000 (0x57B2BB89 : UInt32).toNat = (0x4A28D635 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c39 : avoidNat 10000 (0x4A28D635 : UInt32).toNat = (0x034E75F7 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c40 : avoidNat 10000 (0x034E75F7 : UInt32).toNat = (0x1F81A87D : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c41 : avoidNat 10000 (0x1F81A87D : UInt32).toNat = (0xBE98A0A4 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c42 : avoidNat 10000 (0xBE98A0A4 : UInt32).toNat = (0xA563CE18 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c43 : avoidNat 10000 (0xA563CE18 : UInt32).toNat = (0xC1372CCC : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c44 : avoidNat 10000 (0xC1372CCC : UInt32).toNat = (0x87E8306D : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c45 : avoidNat 10000 (0x87E8306D : UInt32).toNat = (0x4BE09A51 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c46 : avoidNat 10000 (0x4BE09A51 : UInt32).toNat = (0x4895AB5F : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c47 : avoidNat 10000 (0x4895AB5F : UInt32).toNat = (0x743607E1 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c48 : avoidNat 10000 (0x743607E1 : UInt32).toNat = (0xC70564D2 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_00_c49 : avoidNat 10000 (0xC70564D2 : UInt32).toNat = (0xA7685FF0 : UInt32).toNat := by decide +kernel

theorem tailff9c_part_00 : ReachesAvoiding bwd seedEdge 500000 0xFF9C0000 0xA7685FF0 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0xFF9C0000 0x1277D7D4 := reachesAvoiding_of_avoidNat TailFF9C_00_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0xFF9C0000 0x91848E57 := h0.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0xFF9C0000 0x75C6E424 := h1.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0xFF9C0000 0x10BFA355 := h2.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0xFF9C0000 0x274B5CE1 := h3.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0xFF9C0000 0x22C4F698 := h4.trans_eq TailFF9C_00_c5_reaches (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0xFF9C0000 0x1DD77E63 := h5.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0xFF9C0000 0x26E17004 := h6.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0xFF9C0000 0xD32B138B := h7.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0xFF9C0000 0x0D8BE7BE := h8.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0xFF9C0000 0x7C1E682C := h9.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0xFF9C0000 0xC6F47345 := h10.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0xFF9C0000 0x3EC87E0B := h11.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0xFF9C0000 0xBDB411F2 := h12.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0xFF9C0000 0x28494D41 := h13.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0xFF9C0000 0x7233FA27 := h14.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0xFF9C0000 0xCFE3EC99 := h15.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0xFF9C0000 0xD7CCE285 := h16.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0xFF9C0000 0x2E3E7681 := h17.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0xFF9C0000 0xD1FFA4B0 := h18.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0xFF9C0000 0x5B33BA22 := h19.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0xFF9C0000 0x1D15DFBC := h20.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0xFF9C0000 0x5A91747D := h21.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0xFF9C0000 0x5C3877A9 := h22.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0xFF9C0000 0x2E3E4F9C := h23.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0xFF9C0000 0x598B38A5 := h24.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0xFF9C0000 0xC5B71031 := h25.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0xFF9C0000 0x41DE8713 := h26.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0xFF9C0000 0xF4767BF9 := h27.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0xFF9C0000 0xC4076181 := h28.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0xFF9C0000 0x759E218E := h29.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0xFF9C0000 0x950FDEC4 := h30.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0xFF9C0000 0x4A0636B4 := h31.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0xFF9C0000 0x6048E57D := h32.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0xFF9C0000 0x499BD6C1 := h33.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0xFF9C0000 0x5812A6F3 := h34.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0xFF9C0000 0x4C676AC1 := h35.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0xFF9C0000 0x57B2BB89 := h36.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0xFF9C0000 0x4A28D635 := h37.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0xFF9C0000 0x034E75F7 := h38.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0xFF9C0000 0x1F81A87D := h39.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0xFF9C0000 0xBE98A0A4 := h40.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0xFF9C0000 0xA563CE18 := h41.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0xFF9C0000 0xC1372CCC := h42.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0xFF9C0000 0x87E8306D := h43.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0xFF9C0000 0x4BE09A51 := h44.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0xFF9C0000 0x4895AB5F := h45.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0xFF9C0000 0x743607E1 := h46.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0xFF9C0000 0xC70564D2 := h47.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_00_c49 (by decide)) (by decide)

end Gap8Cert
