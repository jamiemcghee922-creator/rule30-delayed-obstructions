import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycA_01_c0 : avoidNat 10000 (0x6C4CCACA : UInt32).toNat = (0x26213B4D : UInt32).toNat := by decide +kernel
private theorem CycA_01_c1 : avoidNat 10000 (0x26213B4D : UInt32).toNat = (0x4818339C : UInt32).toNat := by decide +kernel
private theorem CycA_01_c2 : avoidNat 10000 (0x4818339C : UInt32).toNat = (0xA16BED6D : UInt32).toNat := by decide +kernel
private theorem CycA_01_c3 : avoidNat 10000 (0xA16BED6D : UInt32).toNat = (0x4CBBF908 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c4 : avoidNat 10000 (0x4CBBF908 : UInt32).toNat = (0x8AECA7D6 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c5 : avoidNat 10000 (0x8AECA7D6 : UInt32).toNat = (0x38EB8CF3 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c6 : avoidNat 10000 (0x38EB8CF3 : UInt32).toNat = (0xD64BC10A : UInt32).toNat := by decide +kernel
private theorem CycA_01_c7 : avoidNat 10000 (0xD64BC10A : UInt32).toNat = (0xE35A775E : UInt32).toNat := by decide +kernel
private theorem CycA_01_c8 : avoidNat 10000 (0xE35A775E : UInt32).toNat = (0x890179E4 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c9 : avoidNat 10000 (0x890179E4 : UInt32).toNat = (0xD389B5E0 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c10 : avoidNat 10000 (0xD389B5E0 : UInt32).toNat = (0xF59C53A5 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c11 : avoidNat 10000 (0xF59C53A5 : UInt32).toNat = (0xAD310118 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c12 : avoidNat 10000 (0xAD310118 : UInt32).toNat = (0x54068E8F : UInt32).toNat := by decide +kernel
private theorem CycA_01_c13 : avoidNat 10000 (0x54068E8F : UInt32).toNat = (0x0E539F50 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c14 : avoidNat 10000 (0x0E539F50 : UInt32).toNat = (0x2CEC18CB : UInt32).toNat := by decide +kernel
private theorem CycA_01_c15 : avoidNat 10000 (0x2CEC18CB : UInt32).toNat = (0x56B7A3B0 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c16 : avoidNat 10000 (0x56B7A3B0 : UInt32).toNat = (0xF7F21784 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c17 : avoidNat 10000 (0xF7F21784 : UInt32).toNat = (0x630931EF : UInt32).toNat := by decide +kernel
private theorem CycA_01_c18 : avoidNat 10000 (0x630931EF : UInt32).toNat = (0xE4A24F86 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c19 : avoidNat 10000 (0xE4A24F86 : UInt32).toNat = (0x3E52CB30 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c20 : avoidNat 10000 (0x3E52CB30 : UInt32).toNat = (0x306BCC85 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c21 : avoidNat 10000 (0x306BCC85 : UInt32).toNat = (0x34AE6543 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c22 : avoidNat 10000 (0x34AE6543 : UInt32).toNat = (0x24016F9E : UInt32).toNat := by decide +kernel
private theorem CycA_01_c23 : avoidNat 10000 (0x24016F9E : UInt32).toNat = (0x09968A48 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c24 : avoidNat 10000 (0x09968A48 : UInt32).toNat = (0x6BFA4057 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c25 : avoidNat 10000 (0x6BFA4057 : UInt32).toNat = (0x11B4D83E : UInt32).toNat := by decide +kernel
private theorem CycA_01_c26 : avoidNat 10000 (0x11B4D83E : UInt32).toNat = (0x9B73A4B8 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c27 : avoidNat 10000 (0x9B73A4B8 : UInt32).toNat = (0x4ADAB268 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c28 : avoidNat 10000 (0x4ADAB268 : UInt32).toNat = (0xE48254AE : UInt32).toNat := by decide +kernel
private theorem CycA_01_c29 : avoidNat 10000 (0xE48254AE : UInt32).toNat = (0x9AD96194 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c30 : avoidNat 10000 (0x9AD96194 : UInt32).toNat = (0x69745018 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c31 : avoidNat 10000 (0x69745018 : UInt32).toNat = (0xBBECE135 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c32 : avoidNat 10000 (0xBBECE135 : UInt32).toNat = (0x29847A31 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c33 : avoidNat 10000 (0x29847A31 : UInt32).toNat = (0xC5627B23 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c34 : avoidNat 10000 (0xC5627B23 : UInt32).toNat = (0xE2089AA9 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c35 : avoidNat 10000 (0xE2089AA9 : UInt32).toNat = (0x9E671128 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c36 : avoidNat 10000 (0x9E671128 : UInt32).toNat = (0x7631817D : UInt32).toNat := by decide +kernel
private theorem CycA_01_c37 : avoidNat 10000 (0x7631817D : UInt32).toNat = (0xAEBE0EEF : UInt32).toNat := by decide +kernel
private theorem CycA_01_c38 : avoidNat 10000 (0xAEBE0EEF : UInt32).toNat = (0xD020FE96 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c39 : avoidNat 10000 (0xD020FE96 : UInt32).toNat = (0x36F8EA9E : UInt32).toNat := by decide +kernel
private theorem CycA_01_c40 : avoidNat 10000 (0x36F8EA9E : UInt32).toNat = (0x4F5BF3C4 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c41 : avoidNat 10000 (0x4F5BF3C4 : UInt32).toNat = (0x1C450017 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c42 : avoidNat 10000 (0x1C450017 : UInt32).toNat = (0xCA600D53 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c43 : avoidNat 10000 (0xCA600D53 : UInt32).toNat = (0x03595827 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c44 : avoidNat 10000 (0x03595827 : UInt32).toNat = (0x1BD0870C : UInt32).toNat := by decide +kernel
private theorem CycA_01_c45 : avoidNat 10000 (0x1BD0870C : UInt32).toNat = (0x61AD5553 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c46 : avoidNat 10000 (0x61AD5553 : UInt32).toNat = (0xC1C24B15 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c47 : avoidNat 10000 (0xC1C24B15 : UInt32).toNat = (0x27AA3C0C : UInt32).toNat := by decide +kernel
private theorem CycA_01_c48 : avoidNat 10000 (0x27AA3C0C : UInt32).toNat = (0x43C34E04 : UInt32).toNat := by decide +kernel
private theorem CycA_01_c49 : avoidNat 10000 (0x43C34E04 : UInt32).toNat = (0x2A8E4265 : UInt32).toNat := by decide +kernel

theorem cyca_part_01 : ReachesAvoiding bwd seedEdge 500000 0x6C4CCACA 0x2A8E4265 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x6C4CCACA 0x26213B4D := reachesAvoiding_of_avoidNat CycA_01_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x6C4CCACA 0x4818339C := h0.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x6C4CCACA 0xA16BED6D := h1.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x6C4CCACA 0x4CBBF908 := h2.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x6C4CCACA 0x8AECA7D6 := h3.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x6C4CCACA 0x38EB8CF3 := h4.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x6C4CCACA 0xD64BC10A := h5.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x6C4CCACA 0xE35A775E := h6.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x6C4CCACA 0x890179E4 := h7.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x6C4CCACA 0xD389B5E0 := h8.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x6C4CCACA 0xF59C53A5 := h9.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x6C4CCACA 0xAD310118 := h10.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x6C4CCACA 0x54068E8F := h11.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x6C4CCACA 0x0E539F50 := h12.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x6C4CCACA 0x2CEC18CB := h13.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x6C4CCACA 0x56B7A3B0 := h14.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x6C4CCACA 0xF7F21784 := h15.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x6C4CCACA 0x630931EF := h16.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x6C4CCACA 0xE4A24F86 := h17.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x6C4CCACA 0x3E52CB30 := h18.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x6C4CCACA 0x306BCC85 := h19.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x6C4CCACA 0x34AE6543 := h20.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x6C4CCACA 0x24016F9E := h21.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x6C4CCACA 0x09968A48 := h22.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x6C4CCACA 0x6BFA4057 := h23.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0x6C4CCACA 0x11B4D83E := h24.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0x6C4CCACA 0x9B73A4B8 := h25.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0x6C4CCACA 0x4ADAB268 := h26.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0x6C4CCACA 0xE48254AE := h27.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0x6C4CCACA 0x9AD96194 := h28.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0x6C4CCACA 0x69745018 := h29.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0x6C4CCACA 0xBBECE135 := h30.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0x6C4CCACA 0x29847A31 := h31.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0x6C4CCACA 0xC5627B23 := h32.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0x6C4CCACA 0xE2089AA9 := h33.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0x6C4CCACA 0x9E671128 := h34.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0x6C4CCACA 0x7631817D := h35.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0x6C4CCACA 0xAEBE0EEF := h36.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0x6C4CCACA 0xD020FE96 := h37.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0x6C4CCACA 0x36F8EA9E := h38.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0x6C4CCACA 0x4F5BF3C4 := h39.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0x6C4CCACA 0x1C450017 := h40.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0x6C4CCACA 0xCA600D53 := h41.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0x6C4CCACA 0x03595827 := h42.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0x6C4CCACA 0x1BD0870C := h43.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0x6C4CCACA 0x61AD5553 := h44.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0x6C4CCACA 0xC1C24B15 := h45.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0x6C4CCACA 0x27AA3C0C := h46.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0x6C4CCACA 0x43C34E04 := h47.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycA_01_c49 (by decide)) (by decide)

end Gap8Cert
