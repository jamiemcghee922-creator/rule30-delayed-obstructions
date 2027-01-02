import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycA_16_c0 : avoidNat 10000 (0x9DDE047D : UInt32).toNat = (0x95D40EDC : UInt32).toNat := by decide +kernel
private theorem CycA_16_c1 : avoidNat 10000 (0x95D40EDC : UInt32).toNat = (0x4DE5BCD7 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c2 : avoidNat 10000 (0x4DE5BCD7 : UInt32).toNat = (0xAB2C7A87 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c3 : avoidNat 10000 (0xAB2C7A87 : UInt32).toNat = (0x5625B50D : UInt32).toNat := by decide +kernel
private theorem CycA_16_c4 : avoidNat 10000 (0x5625B50D : UInt32).toNat = (0x1C2F1C38 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c5 : avoidNat 10000 (0x1C2F1C38 : UInt32).toNat = (0x4686B678 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c6 : avoidNat 10000 (0x4686B678 : UInt32).toNat = (0x4FE51E78 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c7 : avoidNat 10000 (0x4FE51E78 : UInt32).toNat = (0x516C2EC1 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c8 : avoidNat 10000 (0x516C2EC1 : UInt32).toNat = (0xE45105FD : UInt32).toNat := by decide +kernel
private theorem CycA_16_c9 : avoidNat 10000 (0xE45105FD : UInt32).toNat = (0x15D044F4 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c10 : avoidNat 10000 (0x15D044F4 : UInt32).toNat = (0xF31DF679 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c11 : avoidNat 10000 (0xF31DF679 : UInt32).toNat = (0x55C89CDE : UInt32).toNat := by decide +kernel
private theorem CycA_16_c12 : avoidNat 10000 (0x55C89CDE : UInt32).toNat = (0x1C8DCEFA : UInt32).toNat := by decide +kernel
private theorem CycA_16_c13 : avoidNat 10000 (0x1C8DCEFA : UInt32).toNat = (0x68C09995 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c14 : avoidNat 10000 (0x68C09995 : UInt32).toNat = (0x5BE5F02A : UInt32).toNat := by decide +kernel
private theorem CycA_16_c15 : avoidNat 10000 (0x5BE5F02A : UInt32).toNat = (0xFEA0F01F : UInt32).toNat := by decide +kernel
private theorem CycA_16_c16 : avoidNat 10000 (0xFEA0F01F : UInt32).toNat = (0x82FF6B44 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c17 : avoidNat 10000 (0x82FF6B44 : UInt32).toNat = (0xC68013E5 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c18 : avoidNat 10000 (0xC68013E5 : UInt32).toNat = (0xBD3B351D : UInt32).toNat := by decide +kernel
private theorem CycA_16_c19 : avoidNat 10000 (0xBD3B351D : UInt32).toNat = (0x36C69E3D : UInt32).toNat := by decide +kernel
private theorem CycA_16_c20 : avoidNat 10000 (0x36C69E3D : UInt32).toNat = (0x40ACDA91 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c21 : avoidNat 10000 (0x40ACDA91 : UInt32).toNat = (0xF7D40798 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c22 : avoidNat 10000 (0xF7D40798 : UInt32).toNat = (0x9C58E70B : UInt32).toNat := by decide +kernel
private theorem CycA_16_c23 : avoidNat 10000 (0x9C58E70B : UInt32).toNat = (0x1DD52BBD : UInt32).toNat := by decide +kernel
private theorem CycA_16_c24 : avoidNat 10000 (0x1DD52BBD : UInt32).toNat = (0x06291557 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c25 : avoidNat 10000 (0x06291557 : UInt32).toNat = (0xE773731C : UInt32).toNat := by decide +kernel
private theorem CycA_16_c26 : avoidNat 10000 (0xE773731C : UInt32).toNat = (0x899311F7 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c27 : avoidNat 10000 (0x899311F7 : UInt32).toNat = (0x2775CE32 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c28 : avoidNat 10000 (0x2775CE32 : UInt32).toNat = (0xC1668538 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c29 : avoidNat 10000 (0xC1668538 : UInt32).toNat = (0x8F7A747A : UInt32).toNat := by decide +kernel
private theorem CycA_16_c30 : avoidNat 10000 (0x8F7A747A : UInt32).toNat = (0x511B64B8 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c31 : avoidNat 10000 (0x511B64B8 : UInt32).toNat = (0x874CDC15 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c32 : avoidNat 10000 (0x874CDC15 : UInt32).toNat = (0xF73928D2 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c33 : avoidNat 10000 (0xF73928D2 : UInt32).toNat = (0x66F9691D : UInt32).toNat := by decide +kernel
private theorem CycA_16_c34 : avoidNat 10000 (0x66F9691D : UInt32).toNat = (0x1D42FA20 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c35 : avoidNat 10000 (0x1D42FA20 : UInt32).toNat = (0xF72F6990 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c36 : avoidNat 10000 (0xF72F6990 : UInt32).toNat = (0x25054F50 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c37 : avoidNat 10000 (0x25054F50 : UInt32).toNat = (0xFFD6418B : UInt32).toNat := by decide +kernel
private theorem CycA_16_c38 : avoidNat 10000 (0xFFD6418B : UInt32).toNat = (0x98653237 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c39 : avoidNat 10000 (0x98653237 : UInt32).toNat = (0x8D6B5F7D : UInt32).toNat := by decide +kernel
private theorem CycA_16_c40 : avoidNat 10000 (0x8D6B5F7D : UInt32).toNat = (0x4EBB4898 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c41 : avoidNat 10000 (0x4EBB4898 : UInt32).toNat = (0x906EC886 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c42 : avoidNat 10000 (0x906EC886 : UInt32).toNat = (0x47EDBA4E : UInt32).toNat := by decide +kernel
private theorem CycA_16_c43 : avoidNat 10000 (0x47EDBA4E : UInt32).toNat = (0x5BE33D25 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c44 : avoidNat 10000 (0x5BE33D25 : UInt32).toNat = (0xE1E66E81 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c45 : avoidNat 10000 (0xE1E66E81 : UInt32).toNat = (0xF67D115B : UInt32).toNat := by decide +kernel
private theorem CycA_16_c46 : avoidNat 10000 (0xF67D115B : UInt32).toNat = (0xF8A03F72 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c47 : avoidNat 10000 (0xF8A03F72 : UInt32).toNat = (0x4C59FF08 : UInt32).toNat := by decide +kernel
private theorem CycA_16_c48 : avoidNat 10000 (0x4C59FF08 : UInt32).toNat = (0x2192A09F : UInt32).toNat := by decide +kernel
private theorem CycA_16_c49 : avoidNat 10000 (0x2192A09F : UInt32).toNat = (0x22E4C87C : UInt32).toNat := by decide +kernel

theorem cyca_part_16 : ReachesAvoiding bwd seedEdge 500000 0x9DDE047D 0x22E4C87C := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x9DDE047D 0x95D40EDC := reachesAvoiding_of_avoidNat CycA_16_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x9DDE047D 0x4DE5BCD7 := h0.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x9DDE047D 0xAB2C7A87 := h1.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x9DDE047D 0x5625B50D := h2.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x9DDE047D 0x1C2F1C38 := h3.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x9DDE047D 0x4686B678 := h4.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x9DDE047D 0x4FE51E78 := h5.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x9DDE047D 0x516C2EC1 := h6.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x9DDE047D 0xE45105FD := h7.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x9DDE047D 0x15D044F4 := h8.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x9DDE047D 0xF31DF679 := h9.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x9DDE047D 0x55C89CDE := h10.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x9DDE047D 0x1C8DCEFA := h11.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x9DDE047D 0x68C09995 := h12.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x9DDE047D 0x5BE5F02A := h13.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x9DDE047D 0xFEA0F01F := h14.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x9DDE047D 0x82FF6B44 := h15.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x9DDE047D 0xC68013E5 := h16.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x9DDE047D 0xBD3B351D := h17.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x9DDE047D 0x36C69E3D := h18.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x9DDE047D 0x40ACDA91 := h19.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x9DDE047D 0xF7D40798 := h20.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x9DDE047D 0x9C58E70B := h21.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x9DDE047D 0x1DD52BBD := h22.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x9DDE047D 0x06291557 := h23.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0x9DDE047D 0xE773731C := h24.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0x9DDE047D 0x899311F7 := h25.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0x9DDE047D 0x2775CE32 := h26.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0x9DDE047D 0xC1668538 := h27.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0x9DDE047D 0x8F7A747A := h28.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0x9DDE047D 0x511B64B8 := h29.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0x9DDE047D 0x874CDC15 := h30.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0x9DDE047D 0xF73928D2 := h31.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0x9DDE047D 0x66F9691D := h32.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0x9DDE047D 0x1D42FA20 := h33.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0x9DDE047D 0xF72F6990 := h34.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0x9DDE047D 0x25054F50 := h35.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0x9DDE047D 0xFFD6418B := h36.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0x9DDE047D 0x98653237 := h37.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0x9DDE047D 0x8D6B5F7D := h38.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0x9DDE047D 0x4EBB4898 := h39.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0x9DDE047D 0x906EC886 := h40.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0x9DDE047D 0x47EDBA4E := h41.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0x9DDE047D 0x5BE33D25 := h42.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0x9DDE047D 0xE1E66E81 := h43.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0x9DDE047D 0xF67D115B := h44.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0x9DDE047D 0xF8A03F72 := h45.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0x9DDE047D 0x4C59FF08 := h46.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0x9DDE047D 0x2192A09F := h47.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycA_16_c49 (by decide)) (by decide)

end Gap8Cert
