import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycA_20_c0 : avoidNat 10000 (0xA44E3A73 : UInt32).toNat = (0xFEF11AF3 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c1 : avoidNat 10000 (0xFEF11AF3 : UInt32).toNat = (0x61F5E492 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c2 : avoidNat 10000 (0x61F5E492 : UInt32).toNat = (0xC7B25096 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c3 : avoidNat 10000 (0xC7B25096 : UInt32).toNat = (0x5AC8C1AE : UInt32).toNat := by decide +kernel
private theorem CycA_20_c4 : avoidNat 10000 (0x5AC8C1AE : UInt32).toNat = (0x6BFDC0C4 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c5 : avoidNat 10000 (0x6BFDC0C4 : UInt32).toNat = (0x74CFB75D : UInt32).toNat := by decide +kernel
private theorem CycA_20_c6 : avoidNat 10000 (0x74CFB75D : UInt32).toNat = (0xE3DCB999 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c7 : avoidNat 10000 (0xE3DCB999 : UInt32).toNat = (0xCFE7C9B3 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c8 : avoidNat 10000 (0xCFE7C9B3 : UInt32).toNat = (0x629BF25B : UInt32).toNat := by decide +kernel
private theorem CycA_20_c9 : avoidNat 10000 (0x629BF25B : UInt32).toNat = (0xD9F783D5 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c10 : avoidNat 10000 (0xD9F783D5 : UInt32).toNat = (0x19ACA2A2 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c11 : avoidNat 10000 (0x19ACA2A2 : UInt32).toNat = (0x5AFA433D : UInt32).toNat := by decide +kernel
private theorem CycA_20_c12 : avoidNat 10000 (0x5AFA433D : UInt32).toNat = (0x4FBBB3B9 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c13 : avoidNat 10000 (0x4FBBB3B9 : UInt32).toNat = (0x337ED2EF : UInt32).toNat := by decide +kernel
private theorem CycA_20_c14 : avoidNat 10000 (0x337ED2EF : UInt32).toNat = (0x0EB7AECA : UInt32).toNat := by decide +kernel
private theorem CycA_20_c15 : avoidNat 10000 (0x0EB7AECA : UInt32).toNat = (0x02A7F95F : UInt32).toNat := by decide +kernel
private theorem CycA_20_c16 : avoidNat 10000 (0x02A7F95F : UInt32).toNat = (0xFF54D871 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c17 : avoidNat 10000 (0xFF54D871 : UInt32).toNat = (0x1A9A0B1B : UInt32).toNat := by decide +kernel
private theorem CycA_20_c18 : avoidNat 10000 (0x1A9A0B1B : UInt32).toNat = (0x81FCBE77 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c19 : avoidNat 10000 (0x81FCBE77 : UInt32).toNat = (0x6260E18A : UInt32).toNat := by decide +kernel
private theorem CycA_20_c20 : avoidNat 10000 (0x6260E18A : UInt32).toNat = (0xF774BA6E : UInt32).toNat := by decide +kernel
private theorem CycA_20_c21 : avoidNat 10000 (0xF774BA6E : UInt32).toNat = (0x63810ECD : UInt32).toNat := by decide +kernel
private theorem CycA_20_c22 : avoidNat 10000 (0x63810ECD : UInt32).toNat = (0xC0C1386F : UInt32).toNat := by decide +kernel
private theorem CycA_20_c23 : avoidNat 10000 (0xC0C1386F : UInt32).toNat = (0x954D906D : UInt32).toNat := by decide +kernel
private theorem CycA_20_c24 : avoidNat 10000 (0x954D906D : UInt32).toNat = (0x1F2F12BF : UInt32).toNat := by decide +kernel
private theorem CycA_20_c25_q0 : avoidNat 2500 (0x1F2F12BF : UInt32).toNat = (0x097BF40E : UInt32).toNat := by decide +kernel
private theorem CycA_20_c25_q1 : avoidNat 2500 (0x097BF40E : UInt32).toNat = (0x4DDA91AF : UInt32).toNat := by decide +kernel
private theorem CycA_20_c25_q2 : avoidNat 2500 (0x4DDA91AF : UInt32).toNat = (0x456447C6 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c25_q3 : avoidNat 2500 (0x456447C6 : UInt32).toNat = (0xFE5E9404 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c25_reaches : ReachesAvoiding bwd seedEdge 10000 0x1F2F12BF 0xFE5E9404 := by
  have q0 : ReachesAvoiding bwd seedEdge 2500 0x1F2F12BF 0x097BF40E := reachesAvoiding_of_avoidNat CycA_20_c25_q0 (by decide)
  have q1 : ReachesAvoiding bwd seedEdge 5000 0x1F2F12BF 0x4DDA91AF := q0.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c25_q1 (by decide)) (by decide)
  have q2 : ReachesAvoiding bwd seedEdge 7500 0x1F2F12BF 0x456447C6 := q1.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c25_q2 (by decide)) (by decide)
  exact q2.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c25_q3 (by decide)) (by decide)
private theorem CycA_20_c26 : avoidNat 10000 (0xFE5E9404 : UInt32).toNat = (0xC0CB50E2 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c27 : avoidNat 10000 (0xC0CB50E2 : UInt32).toNat = (0x68593B90 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c28 : avoidNat 10000 (0x68593B90 : UInt32).toNat = (0xC8C9E4C1 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c29 : avoidNat 10000 (0xC8C9E4C1 : UInt32).toNat = (0x67E2CEB9 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c30 : avoidNat 10000 (0x67E2CEB9 : UInt32).toNat = (0x7D6C4776 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c31 : avoidNat 10000 (0x7D6C4776 : UInt32).toNat = (0x723CB0F6 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c32 : avoidNat 10000 (0x723CB0F6 : UInt32).toNat = (0x161BE7FA : UInt32).toNat := by decide +kernel
private theorem CycA_20_c33 : avoidNat 10000 (0x161BE7FA : UInt32).toNat = (0xD42D6504 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c34 : avoidNat 10000 (0xD42D6504 : UInt32).toNat = (0x43EAEA13 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c35 : avoidNat 10000 (0x43EAEA13 : UInt32).toNat = (0x3A4165AC : UInt32).toNat := by decide +kernel
private theorem CycA_20_c36 : avoidNat 10000 (0x3A4165AC : UInt32).toNat = (0x400AA0E4 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c37 : avoidNat 10000 (0x400AA0E4 : UInt32).toNat = (0xE1F47100 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c38 : avoidNat 10000 (0xE1F47100 : UInt32).toNat = (0xD2C79AED : UInt32).toNat := by decide +kernel
private theorem CycA_20_c39 : avoidNat 10000 (0xD2C79AED : UInt32).toNat = (0x05C93BFB : UInt32).toNat := by decide +kernel
private theorem CycA_20_c40 : avoidNat 10000 (0x05C93BFB : UInt32).toNat = (0x5491057B : UInt32).toNat := by decide +kernel
private theorem CycA_20_c41 : avoidNat 10000 (0x5491057B : UInt32).toNat = (0x189EF709 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c42 : avoidNat 10000 (0x189EF709 : UInt32).toNat = (0xFD6D9568 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c43 : avoidNat 10000 (0xFD6D9568 : UInt32).toNat = (0x3D600300 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c44 : avoidNat 10000 (0x3D600300 : UInt32).toNat = (0x4EA16C7D : UInt32).toNat := by decide +kernel
private theorem CycA_20_c45 : avoidNat 10000 (0x4EA16C7D : UInt32).toNat = (0x98EF5AE8 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c46 : avoidNat 10000 (0x98EF5AE8 : UInt32).toNat = (0x4678C047 : UInt32).toNat := by decide +kernel
private theorem CycA_20_c47 : avoidNat 10000 (0x4678C047 : UInt32).toNat = (0x5529F1BF : UInt32).toNat := by decide +kernel
private theorem CycA_20_c48 : avoidNat 10000 (0x5529F1BF : UInt32).toNat = (0xABD36AAB : UInt32).toNat := by decide +kernel
private theorem CycA_20_c49 : avoidNat 10000 (0xABD36AAB : UInt32).toNat = (0x4D1C331B : UInt32).toNat := by decide +kernel

theorem cyca_part_20 : ReachesAvoiding bwd seedEdge 500000 0xA44E3A73 0x4D1C331B := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0xA44E3A73 0xFEF11AF3 := reachesAvoiding_of_avoidNat CycA_20_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0xA44E3A73 0x61F5E492 := h0.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0xA44E3A73 0xC7B25096 := h1.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0xA44E3A73 0x5AC8C1AE := h2.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0xA44E3A73 0x6BFDC0C4 := h3.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0xA44E3A73 0x74CFB75D := h4.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0xA44E3A73 0xE3DCB999 := h5.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0xA44E3A73 0xCFE7C9B3 := h6.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0xA44E3A73 0x629BF25B := h7.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0xA44E3A73 0xD9F783D5 := h8.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0xA44E3A73 0x19ACA2A2 := h9.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0xA44E3A73 0x5AFA433D := h10.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0xA44E3A73 0x4FBBB3B9 := h11.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0xA44E3A73 0x337ED2EF := h12.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0xA44E3A73 0x0EB7AECA := h13.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0xA44E3A73 0x02A7F95F := h14.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0xA44E3A73 0xFF54D871 := h15.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0xA44E3A73 0x1A9A0B1B := h16.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0xA44E3A73 0x81FCBE77 := h17.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0xA44E3A73 0x6260E18A := h18.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0xA44E3A73 0xF774BA6E := h19.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0xA44E3A73 0x63810ECD := h20.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0xA44E3A73 0xC0C1386F := h21.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0xA44E3A73 0x954D906D := h22.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0xA44E3A73 0x1F2F12BF := h23.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0xA44E3A73 0xFE5E9404 := h24.trans_eq CycA_20_c25_reaches (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0xA44E3A73 0xC0CB50E2 := h25.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0xA44E3A73 0x68593B90 := h26.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0xA44E3A73 0xC8C9E4C1 := h27.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0xA44E3A73 0x67E2CEB9 := h28.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0xA44E3A73 0x7D6C4776 := h29.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0xA44E3A73 0x723CB0F6 := h30.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0xA44E3A73 0x161BE7FA := h31.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0xA44E3A73 0xD42D6504 := h32.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0xA44E3A73 0x43EAEA13 := h33.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0xA44E3A73 0x3A4165AC := h34.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0xA44E3A73 0x400AA0E4 := h35.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0xA44E3A73 0xE1F47100 := h36.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0xA44E3A73 0xD2C79AED := h37.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0xA44E3A73 0x05C93BFB := h38.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0xA44E3A73 0x5491057B := h39.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0xA44E3A73 0x189EF709 := h40.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0xA44E3A73 0xFD6D9568 := h41.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0xA44E3A73 0x3D600300 := h42.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0xA44E3A73 0x4EA16C7D := h43.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0xA44E3A73 0x98EF5AE8 := h44.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0xA44E3A73 0x4678C047 := h45.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0xA44E3A73 0x5529F1BF := h46.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0xA44E3A73 0xABD36AAB := h47.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycA_20_c49 (by decide)) (by decide)

end Gap8Cert
