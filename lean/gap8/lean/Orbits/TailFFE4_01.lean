import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem TailFFE4_01_c0 : avoidNat 10000 (0x1B431EBB : UInt32).toNat = (0xE55FF25B : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c1 : avoidNat 10000 (0xE55FF25B : UInt32).toNat = (0x0864C91C : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c2 : avoidNat 10000 (0x0864C91C : UInt32).toNat = (0xE34EE10F : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c3 : avoidNat 10000 (0xE34EE10F : UInt32).toNat = (0x6DF108B6 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c4 : avoidNat 10000 (0x6DF108B6 : UInt32).toNat = (0xB7104C86 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c5 : avoidNat 10000 (0xB7104C86 : UInt32).toNat = (0x93078EED : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c6 : avoidNat 10000 (0x93078EED : UInt32).toNat = (0x2A35E48C : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c7 : avoidNat 10000 (0x2A35E48C : UInt32).toNat = (0x102A5A54 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c8 : avoidNat 10000 (0x102A5A54 : UInt32).toNat = (0x8975F99D : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c9 : avoidNat 10000 (0x8975F99D : UInt32).toNat = (0x0A5A832A : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c10 : avoidNat 10000 (0x0A5A832A : UInt32).toNat = (0x9EBBEC38 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c11 : avoidNat 10000 (0x9EBBEC38 : UInt32).toNat = (0xE6892FFC : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c12 : avoidNat 10000 (0xE6892FFC : UInt32).toNat = (0x015F63B5 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c13 : avoidNat 10000 (0x015F63B5 : UInt32).toNat = (0x0F3EE736 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c14 : avoidNat 10000 (0x0F3EE736 : UInt32).toNat = (0x456A27CE : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c15 : avoidNat 10000 (0x456A27CE : UInt32).toNat = (0xEA907380 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c16 : avoidNat 10000 (0xEA907380 : UInt32).toNat = (0xBD7A5163 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c17 : avoidNat 10000 (0xBD7A5163 : UInt32).toNat = (0x181B755C : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c18 : avoidNat 10000 (0x181B755C : UInt32).toNat = (0x605B6ED2 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c19 : avoidNat 10000 (0x605B6ED2 : UInt32).toNat = (0x5E1DF045 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c20 : avoidNat 10000 (0x5E1DF045 : UInt32).toNat = (0x220D9967 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c21 : avoidNat 10000 (0x220D9967 : UInt32).toNat = (0xD0928ADE : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c22 : avoidNat 10000 (0xD0928ADE : UInt32).toNat = (0xE0AF507D : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c23 : avoidNat 10000 (0xE0AF507D : UInt32).toNat = (0xDE19CDDE : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c24 : avoidNat 10000 (0xDE19CDDE : UInt32).toNat = (0x12C8C3A4 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c25 : avoidNat 10000 (0x12C8C3A4 : UInt32).toNat = (0x3246E11A : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c26 : avoidNat 10000 (0x3246E11A : UInt32).toNat = (0x3B87D2A8 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c27 : avoidNat 10000 (0x3B87D2A8 : UInt32).toNat = (0xB8A6EECD : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c28 : avoidNat 10000 (0xB8A6EECD : UInt32).toNat = (0xD293F10F : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c29 : avoidNat 10000 (0xD293F10F : UInt32).toNat = (0xB9F0FC33 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c30 : avoidNat 10000 (0xB9F0FC33 : UInt32).toNat = (0x0E3A4252 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c31 : avoidNat 10000 (0x0E3A4252 : UInt32).toNat = (0x08DC078B : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c32 : avoidNat 10000 (0x08DC078B : UInt32).toNat = (0xA7459E95 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c33 : avoidNat 10000 (0xA7459E95 : UInt32).toNat = (0xAB5233B6 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c34 : avoidNat 10000 (0xAB5233B6 : UInt32).toNat = (0x932BEB71 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c35 : avoidNat 10000 (0x932BEB71 : UInt32).toNat = (0xFA1D7EB7 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c36 : avoidNat 10000 (0xFA1D7EB7 : UInt32).toNat = (0xD45D2829 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c37 : avoidNat 10000 (0xD45D2829 : UInt32).toNat = (0xF609CE15 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c38 : avoidNat 10000 (0xF609CE15 : UInt32).toNat = (0x4F5066F7 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c39 : avoidNat 10000 (0x4F5066F7 : UInt32).toNat = (0x58D164B8 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c40 : avoidNat 10000 (0x58D164B8 : UInt32).toNat = (0x4FFF20A3 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c41 : avoidNat 10000 (0x4FFF20A3 : UInt32).toNat = (0x7A2F6EC0 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c42 : avoidNat 10000 (0x7A2F6EC0 : UInt32).toNat = (0xC7661764 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c43 : avoidNat 10000 (0xC7661764 : UInt32).toNat = (0xE02B46A4 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c44 : avoidNat 10000 (0xE02B46A4 : UInt32).toNat = (0xDE1A0BBD : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c45 : avoidNat 10000 (0xDE1A0BBD : UInt32).toNat = (0x5594BEC3 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c46 : avoidNat 10000 (0x5594BEC3 : UInt32).toNat = (0x00B28C54 : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c47 : avoidNat 10000 (0x00B28C54 : UInt32).toNat = (0xDDC0776F : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c48 : avoidNat 10000 (0xDDC0776F : UInt32).toNat = (0xA774EECB : UInt32).toNat := by decide +kernel
private theorem TailFFE4_01_c49 : avoidNat 10000 (0xA774EECB : UInt32).toNat = (0x05FBDAD3 : UInt32).toNat := by decide +kernel

theorem tailffe4_part_01 : ReachesAvoiding bwd seedEdge 500000 0x1B431EBB 0x05FBDAD3 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x1B431EBB 0xE55FF25B := reachesAvoiding_of_avoidNat TailFFE4_01_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x1B431EBB 0x0864C91C := h0.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x1B431EBB 0xE34EE10F := h1.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x1B431EBB 0x6DF108B6 := h2.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x1B431EBB 0xB7104C86 := h3.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x1B431EBB 0x93078EED := h4.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x1B431EBB 0x2A35E48C := h5.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x1B431EBB 0x102A5A54 := h6.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x1B431EBB 0x8975F99D := h7.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x1B431EBB 0x0A5A832A := h8.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x1B431EBB 0x9EBBEC38 := h9.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x1B431EBB 0xE6892FFC := h10.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x1B431EBB 0x015F63B5 := h11.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x1B431EBB 0x0F3EE736 := h12.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x1B431EBB 0x456A27CE := h13.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x1B431EBB 0xEA907380 := h14.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x1B431EBB 0xBD7A5163 := h15.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x1B431EBB 0x181B755C := h16.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x1B431EBB 0x605B6ED2 := h17.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x1B431EBB 0x5E1DF045 := h18.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x1B431EBB 0x220D9967 := h19.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x1B431EBB 0xD0928ADE := h20.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x1B431EBB 0xE0AF507D := h21.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x1B431EBB 0xDE19CDDE := h22.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x1B431EBB 0x12C8C3A4 := h23.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0x1B431EBB 0x3246E11A := h24.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0x1B431EBB 0x3B87D2A8 := h25.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0x1B431EBB 0xB8A6EECD := h26.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0x1B431EBB 0xD293F10F := h27.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0x1B431EBB 0xB9F0FC33 := h28.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0x1B431EBB 0x0E3A4252 := h29.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0x1B431EBB 0x08DC078B := h30.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0x1B431EBB 0xA7459E95 := h31.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0x1B431EBB 0xAB5233B6 := h32.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0x1B431EBB 0x932BEB71 := h33.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0x1B431EBB 0xFA1D7EB7 := h34.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0x1B431EBB 0xD45D2829 := h35.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0x1B431EBB 0xF609CE15 := h36.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0x1B431EBB 0x4F5066F7 := h37.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0x1B431EBB 0x58D164B8 := h38.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0x1B431EBB 0x4FFF20A3 := h39.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0x1B431EBB 0x7A2F6EC0 := h40.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0x1B431EBB 0xC7661764 := h41.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0x1B431EBB 0xE02B46A4 := h42.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0x1B431EBB 0xDE1A0BBD := h43.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0x1B431EBB 0x5594BEC3 := h44.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0x1B431EBB 0x00B28C54 := h45.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0x1B431EBB 0xDDC0776F := h46.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0x1B431EBB 0xA774EECB := h47.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat TailFFE4_01_c49 (by decide)) (by decide)

end Gap8Cert
