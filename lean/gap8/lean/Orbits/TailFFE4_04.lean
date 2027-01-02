import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem TailFFE4_04_c0 : avoidNat 10000 (0xB7231D7F : UInt32).toNat = (0xFBA8AD73 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c1 : avoidNat 10000 (0xFBA8AD73 : UInt32).toNat = (0x36C3268A : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c2 : avoidNat 10000 (0x36C3268A : UInt32).toNat = (0x98F81F31 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c3 : avoidNat 10000 (0x98F81F31 : UInt32).toNat = (0x4219BC9F : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c4 : avoidNat 10000 (0x4219BC9F : UInt32).toNat = (0x167833D0 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c5 : avoidNat 10000 (0x167833D0 : UInt32).toNat = (0x295EBCCD : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c6 : avoidNat 10000 (0x295EBCCD : UInt32).toNat = (0xE34AD0EF : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c7 : avoidNat 10000 (0xE34AD0EF : UInt32).toNat = (0x58293759 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c8 : avoidNat 10000 (0x58293759 : UInt32).toNat = (0xEC3EB14A : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c9 : avoidNat 10000 (0xEC3EB14A : UInt32).toNat = (0xFAAB5A51 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c10 : avoidNat 10000 (0xFAAB5A51 : UInt32).toNat = (0xB7ABADF2 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c11 : avoidNat 10000 (0xB7ABADF2 : UInt32).toNat = (0x7320768E : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c12 : avoidNat 10000 (0x7320768E : UInt32).toNat = (0xB83468DA : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c13 : avoidNat 10000 (0xB83468DA : UInt32).toNat = (0x1EB5A090 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c14 : avoidNat 10000 (0x1EB5A090 : UInt32).toNat = (0x8B04B37E : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c15_q0 : avoidNat 2500 (0x8B04B37E : UInt32).toNat = (0x149AEFD4 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c15_q1 : avoidNat 2500 (0x149AEFD4 : UInt32).toNat = (0x0BA45E2C : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c15_q2 : avoidNat 2500 (0x0BA45E2C : UInt32).toNat = (0x2A386FA1 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c15_q3 : avoidNat 2500 (0x2A386FA1 : UInt32).toNat = (0xD07EA0A8 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c15_reaches : ReachesAvoiding bwd seedEdge 10000 0x8B04B37E 0xD07EA0A8 := by
  have q0 : ReachesAvoiding bwd seedEdge 2500 0x8B04B37E 0x149AEFD4 := reachesAvoiding_of_avoidNat TailFFE4_04_c15_q0 (by decide)
  have q1 : ReachesAvoiding bwd seedEdge 5000 0x8B04B37E 0x0BA45E2C := q0.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c15_q1 (by decide)) (by decide)
  have q2 : ReachesAvoiding bwd seedEdge 7500 0x8B04B37E 0x2A386FA1 := q1.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c15_q2 (by decide)) (by decide)
  exact q2.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c15_q3 (by decide)) (by decide)
private theorem TailFFE4_04_c16 : avoidNat 10000 (0xD07EA0A8 : UInt32).toNat = (0xF68DD898 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c17_q0 : avoidNat 2500 (0xF68DD898 : UInt32).toNat = (0xEA28EB75 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c17_q1 : avoidNat 2500 (0xEA28EB75 : UInt32).toNat = (0xB4AEE48A : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c17_q2 : avoidNat 2500 (0xB4AEE48A : UInt32).toNat = (0x6AF48DB7 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c17_q3 : avoidNat 2500 (0x6AF48DB7 : UInt32).toNat = (0x0F000360 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c17_reaches : ReachesAvoiding bwd seedEdge 10000 0xF68DD898 0x0F000360 := by
  have q0 : ReachesAvoiding bwd seedEdge 2500 0xF68DD898 0xEA28EB75 := reachesAvoiding_of_avoidNat TailFFE4_04_c17_q0 (by decide)
  have q1 : ReachesAvoiding bwd seedEdge 5000 0xF68DD898 0xB4AEE48A := q0.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c17_q1 (by decide)) (by decide)
  have q2 : ReachesAvoiding bwd seedEdge 7500 0xF68DD898 0x6AF48DB7 := q1.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c17_q2 (by decide)) (by decide)
  exact q2.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c17_q3 (by decide)) (by decide)
private theorem TailFFE4_04_c18 : avoidNat 10000 (0x0F000360 : UInt32).toNat = (0xD73A54B1 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c19 : avoidNat 10000 (0xD73A54B1 : UInt32).toNat = (0x4D8746C0 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c20 : avoidNat 10000 (0x4D8746C0 : UInt32).toNat = (0xC7D2F8E0 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c21 : avoidNat 10000 (0xC7D2F8E0 : UInt32).toNat = (0x7753F9D8 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c22 : avoidNat 10000 (0x7753F9D8 : UInt32).toNat = (0xD1BBB200 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c23 : avoidNat 10000 (0xD1BBB200 : UInt32).toNat = (0xA6909FF1 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c24 : avoidNat 10000 (0xA6909FF1 : UInt32).toNat = (0xF63343EE : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c25 : avoidNat 10000 (0xF63343EE : UInt32).toNat = (0x6FF8CAA4 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c26 : avoidNat 10000 (0x6FF8CAA4 : UInt32).toNat = (0x5FF1FF9F : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c27 : avoidNat 10000 (0x5FF1FF9F : UInt32).toNat = (0x7E8E97A5 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c28 : avoidNat 10000 (0x7E8E97A5 : UInt32).toNat = (0xDFD77D4B : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c29 : avoidNat 10000 (0xDFD77D4B : UInt32).toNat = (0x8E6CD6E4 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c30 : avoidNat 10000 (0x8E6CD6E4 : UInt32).toNat = (0xD4CC165C : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c31 : avoidNat 10000 (0xD4CC165C : UInt32).toNat = (0x9AB20373 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c32 : avoidNat 10000 (0x9AB20373 : UInt32).toNat = (0xA56B479A : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c33 : avoidNat 10000 (0xA56B479A : UInt32).toNat = (0xDE77BFC6 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c34 : avoidNat 10000 (0xDE77BFC6 : UInt32).toNat = (0x2CF26EBC : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c35 : avoidNat 10000 (0x2CF26EBC : UInt32).toNat = (0x9865FCEA : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c36 : avoidNat 10000 (0x9865FCEA : UInt32).toNat = (0xD4CAA165 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c37 : avoidNat 10000 (0xD4CAA165 : UInt32).toNat = (0x8F2C08A2 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c38 : avoidNat 10000 (0x8F2C08A2 : UInt32).toNat = (0x305664CF : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c39 : avoidNat 10000 (0x305664CF : UInt32).toNat = (0x686FA141 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c40 : avoidNat 10000 (0x686FA141 : UInt32).toNat = (0x05A45285 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c41 : avoidNat 10000 (0x05A45285 : UInt32).toNat = (0xE501A250 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c42 : avoidNat 10000 (0xE501A250 : UInt32).toNat = (0x4472716F : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c43 : avoidNat 10000 (0x4472716F : UInt32).toNat = (0x7F8DF2D2 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c44 : avoidNat 10000 (0x7F8DF2D2 : UInt32).toNat = (0xB9D7A2A6 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c45 : avoidNat 10000 (0xB9D7A2A6 : UInt32).toNat = (0xA3BC1140 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c46 : avoidNat 10000 (0xA3BC1140 : UInt32).toNat = (0xFB55D7D8 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c47 : avoidNat 10000 (0xFB55D7D8 : UInt32).toNat = (0x57B0099F : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c48 : avoidNat 10000 (0x57B0099F : UInt32).toNat = (0x1594A5C5 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_04_c49 : avoidNat 10000 (0x1594A5C5 : UInt32).toNat = (0x8B87B57B : UInt32).toNat := by decide +kernel

theorem tailffe4_part_04 : ReachesAvoiding bwd seedEdge 500000 0xB7231D7F 0x8B87B57B := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0xB7231D7F 0xFBA8AD73 := reachesAvoiding_of_avoidNat TailFFE4_04_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0xB7231D7F 0x36C3268A := h0.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0xB7231D7F 0x98F81F31 := h1.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0xB7231D7F 0x4219BC9F := h2.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0xB7231D7F 0x167833D0 := h3.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0xB7231D7F 0x295EBCCD := h4.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0xB7231D7F 0xE34AD0EF := h5.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0xB7231D7F 0x58293759 := h6.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0xB7231D7F 0xEC3EB14A := h7.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0xB7231D7F 0xFAAB5A51 := h8.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0xB7231D7F 0xB7ABADF2 := h9.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0xB7231D7F 0x7320768E := h10.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0xB7231D7F 0xB83468DA := h11.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0xB7231D7F 0x1EB5A090 := h12.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0xB7231D7F 0x8B04B37E := h13.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0xB7231D7F 0xD07EA0A8 := h14.trans_eq TailFFE4_04_c15_reaches (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0xB7231D7F 0xF68DD898 := h15.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0xB7231D7F 0x0F000360 := h16.trans_eq TailFFE4_04_c17_reaches (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0xB7231D7F 0xD73A54B1 := h17.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0xB7231D7F 0x4D8746C0 := h18.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0xB7231D7F 0xC7D2F8E0 := h19.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0xB7231D7F 0x7753F9D8 := h20.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0xB7231D7F 0xD1BBB200 := h21.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0xB7231D7F 0xA6909FF1 := h22.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0xB7231D7F 0xF63343EE := h23.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0xB7231D7F 0x6FF8CAA4 := h24.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0xB7231D7F 0x5FF1FF9F := h25.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0xB7231D7F 0x7E8E97A5 := h26.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0xB7231D7F 0xDFD77D4B := h27.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0xB7231D7F 0x8E6CD6E4 := h28.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0xB7231D7F 0xD4CC165C := h29.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0xB7231D7F 0x9AB20373 := h30.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0xB7231D7F 0xA56B479A := h31.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0xB7231D7F 0xDE77BFC6 := h32.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0xB7231D7F 0x2CF26EBC := h33.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0xB7231D7F 0x9865FCEA := h34.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0xB7231D7F 0xD4CAA165 := h35.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0xB7231D7F 0x8F2C08A2 := h36.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0xB7231D7F 0x305664CF := h37.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0xB7231D7F 0x686FA141 := h38.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0xB7231D7F 0x05A45285 := h39.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0xB7231D7F 0xE501A250 := h40.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0xB7231D7F 0x4472716F := h41.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0xB7231D7F 0x7F8DF2D2 := h42.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0xB7231D7F 0xB9D7A2A6 := h43.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0xB7231D7F 0xA3BC1140 := h44.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0xB7231D7F 0xFB55D7D8 := h45.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0xB7231D7F 0x57B0099F := h46.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0xB7231D7F 0x1594A5C5 := h47.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_04_c49 (by decide)) (by decide)

end Gap8Cert
