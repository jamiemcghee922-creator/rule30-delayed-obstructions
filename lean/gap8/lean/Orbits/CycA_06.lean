import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycA_06_c0 : avoidNat 10000 (0xCEB3FD62 : UInt32).toNat = (0xA609F155 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c1 : avoidNat 10000 (0xA609F155 : UInt32).toNat = (0x00BF7B05 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c2 : avoidNat 10000 (0x00BF7B05 : UInt32).toNat = (0x8895F02C : UInt32).toNat := by decide +kernel
private theorem CycA_06_c3 : avoidNat 10000 (0x8895F02C : UInt32).toNat = (0x32F496AD : UInt32).toNat := by decide +kernel
private theorem CycA_06_c4 : avoidNat 10000 (0x32F496AD : UInt32).toNat = (0x90B0D208 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c5 : avoidNat 10000 (0x90B0D208 : UInt32).toNat = (0xD4C9672C : UInt32).toNat := by decide +kernel
private theorem CycA_06_c6 : avoidNat 10000 (0xD4C9672C : UInt32).toNat = (0x54BD63C5 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c7 : avoidNat 10000 (0x54BD63C5 : UInt32).toNat = (0x368F92C0 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c8 : avoidNat 10000 (0x368F92C0 : UInt32).toNat = (0xFE86A160 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c9 : avoidNat 10000 (0xFE86A160 : UInt32).toNat = (0x0F9F9B39 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c10 : avoidNat 10000 (0x0F9F9B39 : UInt32).toNat = (0xCE236C30 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c11 : avoidNat 10000 (0xCE236C30 : UInt32).toNat = (0x0F041ABF : UInt32).toNat := by decide +kernel
private theorem CycA_06_c12 : avoidNat 10000 (0x0F041ABF : UInt32).toNat = (0x2766B81B : UInt32).toNat := by decide +kernel
private theorem CycA_06_c13 : avoidNat 10000 (0x2766B81B : UInt32).toNat = (0x6C287E21 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c14 : avoidNat 10000 (0x6C287E21 : UInt32).toNat = (0xC8A86ABA : UInt32).toNat := by decide +kernel
private theorem CycA_06_c15 : avoidNat 10000 (0xC8A86ABA : UInt32).toNat = (0x1F1B12B1 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c16 : avoidNat 10000 (0x1F1B12B1 : UInt32).toNat = (0x5388F1AA : UInt32).toNat := by decide +kernel
private theorem CycA_06_c17 : avoidNat 10000 (0x5388F1AA : UInt32).toNat = (0x7D06C391 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c18 : avoidNat 10000 (0x7D06C391 : UInt32).toNat = (0x31E0D6E3 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c19 : avoidNat 10000 (0x31E0D6E3 : UInt32).toNat = (0x91027C3D : UInt32).toNat := by decide +kernel
private theorem CycA_06_c20 : avoidNat 10000 (0x91027C3D : UInt32).toNat = (0xC5DE1E50 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c21 : avoidNat 10000 (0xC5DE1E50 : UInt32).toNat = (0xFDCA295A : UInt32).toNat := by decide +kernel
private theorem CycA_06_c22 : avoidNat 10000 (0xFDCA295A : UInt32).toNat = (0x1967E1C6 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c23 : avoidNat 10000 (0x1967E1C6 : UInt32).toNat = (0x9101E8E0 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c24 : avoidNat 10000 (0x9101E8E0 : UInt32).toNat = (0xB454342C : UInt32).toNat := by decide +kernel
private theorem CycA_06_c25 : avoidNat 10000 (0xB454342C : UInt32).toNat = (0xD8909C3E : UInt32).toNat := by decide +kernel
private theorem CycA_06_c26 : avoidNat 10000 (0xD8909C3E : UInt32).toNat = (0x82D7F57B : UInt32).toNat := by decide +kernel
private theorem CycA_06_c27 : avoidNat 10000 (0x82D7F57B : UInt32).toNat = (0x21AB8D10 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c28 : avoidNat 10000 (0x21AB8D10 : UInt32).toNat = (0x839939D9 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c29 : avoidNat 10000 (0x839939D9 : UInt32).toNat = (0x05CE9151 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c30 : avoidNat 10000 (0x05CE9151 : UInt32).toNat = (0x23E9AD70 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c31 : avoidNat 10000 (0x23E9AD70 : UInt32).toNat = (0xF2270112 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c32 : avoidNat 10000 (0xF2270112 : UInt32).toNat = (0xA45DC007 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c33 : avoidNat 10000 (0xA45DC007 : UInt32).toNat = (0xDF6047FF : UInt32).toNat := by decide +kernel
private theorem CycA_06_c34 : avoidNat 10000 (0xDF6047FF : UInt32).toNat = (0x3D97DD03 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c35 : avoidNat 10000 (0x3D97DD03 : UInt32).toNat = (0xA068BC8E : UInt32).toNat := by decide +kernel
private theorem CycA_06_c36 : avoidNat 10000 (0xA068BC8E : UInt32).toNat = (0xEE78452D : UInt32).toNat := by decide +kernel
private theorem CycA_06_c37 : avoidNat 10000 (0xEE78452D : UInt32).toNat = (0x2EC9E701 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c38 : avoidNat 10000 (0x2EC9E701 : UInt32).toNat = (0x0AB28AB7 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c39 : avoidNat 10000 (0x0AB28AB7 : UInt32).toNat = (0xCCAC4C36 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c40 : avoidNat 10000 (0xCCAC4C36 : UInt32).toNat = (0x8C1544BA : UInt32).toNat := by decide +kernel
private theorem CycA_06_c41 : avoidNat 10000 (0x8C1544BA : UInt32).toNat = (0x71D7766B : UInt32).toNat := by decide +kernel
private theorem CycA_06_c42 : avoidNat 10000 (0x71D7766B : UInt32).toNat = (0xD5FFD37C : UInt32).toNat := by decide +kernel
private theorem CycA_06_c43 : avoidNat 10000 (0xD5FFD37C : UInt32).toNat = (0x9B5C7192 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c44 : avoidNat 10000 (0x9B5C7192 : UInt32).toNat = (0x0301482B : UInt32).toNat := by decide +kernel
private theorem CycA_06_c45 : avoidNat 10000 (0x0301482B : UInt32).toNat = (0x7B64F7AE : UInt32).toNat := by decide +kernel
private theorem CycA_06_c46 : avoidNat 10000 (0x7B64F7AE : UInt32).toNat = (0x9024A83D : UInt32).toNat := by decide +kernel
private theorem CycA_06_c47 : avoidNat 10000 (0x9024A83D : UInt32).toNat = (0xCB303D4B : UInt32).toNat := by decide +kernel
private theorem CycA_06_c48 : avoidNat 10000 (0xCB303D4B : UInt32).toNat = (0xF409CCC7 : UInt32).toNat := by decide +kernel
private theorem CycA_06_c49 : avoidNat 10000 (0xF409CCC7 : UInt32).toNat = (0xCC4132F5 : UInt32).toNat := by decide +kernel

theorem cyca_part_06 : ReachesAvoiding bwd seedEdge 500000 0xCEB3FD62 0xCC4132F5 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0xCEB3FD62 0xA609F155 := reachesAvoiding_of_avoidNat CycA_06_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0xCEB3FD62 0x00BF7B05 := h0.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0xCEB3FD62 0x8895F02C := h1.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0xCEB3FD62 0x32F496AD := h2.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0xCEB3FD62 0x90B0D208 := h3.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0xCEB3FD62 0xD4C9672C := h4.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0xCEB3FD62 0x54BD63C5 := h5.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0xCEB3FD62 0x368F92C0 := h6.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0xCEB3FD62 0xFE86A160 := h7.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0xCEB3FD62 0x0F9F9B39 := h8.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0xCEB3FD62 0xCE236C30 := h9.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0xCEB3FD62 0x0F041ABF := h10.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0xCEB3FD62 0x2766B81B := h11.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0xCEB3FD62 0x6C287E21 := h12.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0xCEB3FD62 0xC8A86ABA := h13.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0xCEB3FD62 0x1F1B12B1 := h14.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0xCEB3FD62 0x5388F1AA := h15.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0xCEB3FD62 0x7D06C391 := h16.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0xCEB3FD62 0x31E0D6E3 := h17.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0xCEB3FD62 0x91027C3D := h18.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0xCEB3FD62 0xC5DE1E50 := h19.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0xCEB3FD62 0xFDCA295A := h20.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0xCEB3FD62 0x1967E1C6 := h21.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0xCEB3FD62 0x9101E8E0 := h22.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0xCEB3FD62 0xB454342C := h23.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0xCEB3FD62 0xD8909C3E := h24.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0xCEB3FD62 0x82D7F57B := h25.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0xCEB3FD62 0x21AB8D10 := h26.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0xCEB3FD62 0x839939D9 := h27.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0xCEB3FD62 0x05CE9151 := h28.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0xCEB3FD62 0x23E9AD70 := h29.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0xCEB3FD62 0xF2270112 := h30.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0xCEB3FD62 0xA45DC007 := h31.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0xCEB3FD62 0xDF6047FF := h32.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0xCEB3FD62 0x3D97DD03 := h33.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0xCEB3FD62 0xA068BC8E := h34.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0xCEB3FD62 0xEE78452D := h35.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0xCEB3FD62 0x2EC9E701 := h36.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0xCEB3FD62 0x0AB28AB7 := h37.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0xCEB3FD62 0xCCAC4C36 := h38.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0xCEB3FD62 0x8C1544BA := h39.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0xCEB3FD62 0x71D7766B := h40.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0xCEB3FD62 0xD5FFD37C := h41.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0xCEB3FD62 0x9B5C7192 := h42.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0xCEB3FD62 0x0301482B := h43.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0xCEB3FD62 0x7B64F7AE := h44.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0xCEB3FD62 0x9024A83D := h45.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0xCEB3FD62 0xCB303D4B := h46.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0xCEB3FD62 0xF409CCC7 := h47.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycA_06_c49 (by decide)) (by decide)

end Gap8Cert
