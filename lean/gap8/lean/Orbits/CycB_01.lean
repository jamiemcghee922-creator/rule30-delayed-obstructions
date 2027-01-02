import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycB_01_c0 : avoidNat 10000 (0x2C60F3D8 : UInt32).toNat = (0x3E059A69 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c1 : avoidNat 10000 (0x3E059A69 : UInt32).toNat = (0x25505051 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c2 : avoidNat 10000 (0x25505051 : UInt32).toNat = (0x2086F9F2 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c3 : avoidNat 10000 (0x2086F9F2 : UInt32).toNat = (0xF842C760 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c4 : avoidNat 10000 (0xF842C760 : UInt32).toNat = (0xA050058C : UInt32).toNat := by decide +kernel
private theorem CycB_01_c5 : avoidNat 10000 (0xA050058C : UInt32).toNat = (0x765CE210 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c6 : avoidNat 10000 (0x765CE210 : UInt32).toNat = (0xFF59604C : UInt32).toNat := by decide +kernel
private theorem CycB_01_c7 : avoidNat 10000 (0xFF59604C : UInt32).toNat = (0xBE0F4B26 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c8 : avoidNat 10000 (0xBE0F4B26 : UInt32).toNat = (0xB63B8F26 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c9 : avoidNat 10000 (0xB63B8F26 : UInt32).toNat = (0x9691BB85 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c10 : avoidNat 10000 (0x9691BB85 : UInt32).toNat = (0x06AE412F : UInt32).toNat := by decide +kernel
private theorem CycB_01_c11 : avoidNat 10000 (0x06AE412F : UInt32).toNat = (0xF7F7A1EC : UInt32).toNat := by decide +kernel
private theorem CycB_01_c12 : avoidNat 10000 (0xF7F7A1EC : UInt32).toNat = (0x883830FA : UInt32).toNat := by decide +kernel
private theorem CycB_01_c13 : avoidNat 10000 (0x883830FA : UInt32).toNat = (0x8E6E2ABC : UInt32).toNat := by decide +kernel
private theorem CycB_01_c14 : avoidNat 10000 (0x8E6E2ABC : UInt32).toNat = (0x0A544312 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c15 : avoidNat 10000 (0x0A544312 : UInt32).toNat = (0x069EA12F : UInt32).toNat := by decide +kernel
private theorem CycB_01_c16 : avoidNat 10000 (0x069EA12F : UInt32).toNat = (0x45CD82BB : UInt32).toNat := by decide +kernel
private theorem CycB_01_c17 : avoidNat 10000 (0x45CD82BB : UInt32).toNat = (0x4CDCE112 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c18 : avoidNat 10000 (0x4CDCE112 : UInt32).toNat = (0x6A03FAD3 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c19 : avoidNat 10000 (0x6A03FAD3 : UInt32).toNat = (0x583BC8A5 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c20 : avoidNat 10000 (0x583BC8A5 : UInt32).toNat = (0x90425116 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c21 : avoidNat 10000 (0x90425116 : UInt32).toNat = (0x525EC211 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c22 : avoidNat 10000 (0x525EC211 : UInt32).toNat = (0x62888014 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c23 : avoidNat 10000 (0x62888014 : UInt32).toNat = (0xEAB04FFA : UInt32).toNat := by decide +kernel
private theorem CycB_01_c24 : avoidNat 10000 (0xEAB04FFA : UInt32).toNat = (0xAD715CFF : UInt32).toNat := by decide +kernel
private theorem CycB_01_c25 : avoidNat 10000 (0xAD715CFF : UInt32).toNat = (0x4104A0D5 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c26 : avoidNat 10000 (0x4104A0D5 : UInt32).toNat = (0xF3B475C2 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c27 : avoidNat 10000 (0xF3B475C2 : UInt32).toNat = (0x70964C3D : UInt32).toNat := by decide +kernel
private theorem CycB_01_c28 : avoidNat 10000 (0x70964C3D : UInt32).toNat = (0x9BFAF98E : UInt32).toNat := by decide +kernel
private theorem CycB_01_c29 : avoidNat 10000 (0x9BFAF98E : UInt32).toNat = (0x389BBEA6 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c30 : avoidNat 10000 (0x389BBEA6 : UInt32).toNat = (0x1B5B3D50 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c31 : avoidNat 10000 (0x1B5B3D50 : UInt32).toNat = (0x0A290091 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c32 : avoidNat 10000 (0x0A290091 : UInt32).toNat = (0x3AE75D7F : UInt32).toNat := by decide +kernel
private theorem CycB_01_c33 : avoidNat 10000 (0x3AE75D7F : UInt32).toNat = (0x08E7EB9A : UInt32).toNat := by decide +kernel
private theorem CycB_01_c34 : avoidNat 10000 (0x08E7EB9A : UInt32).toNat = (0x2AA87201 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c35 : avoidNat 10000 (0x2AA87201 : UInt32).toNat = (0x01C3C272 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c36 : avoidNat 10000 (0x01C3C272 : UInt32).toNat = (0x74CA1E02 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c37 : avoidNat 10000 (0x74CA1E02 : UInt32).toNat = (0x3682DE56 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c38 : avoidNat 10000 (0x3682DE56 : UInt32).toNat = (0x211F2D3A : UInt32).toNat := by decide +kernel
private theorem CycB_01_c39 : avoidNat 10000 (0x211F2D3A : UInt32).toNat = (0x920A5560 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c40 : avoidNat 10000 (0x920A5560 : UInt32).toNat = (0x0B8486C3 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c41 : avoidNat 10000 (0x0B8486C3 : UInt32).toNat = (0x8983CA56 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c42 : avoidNat 10000 (0x8983CA56 : UInt32).toNat = (0x418EAE5D : UInt32).toNat := by decide +kernel
private theorem CycB_01_c43 : avoidNat 10000 (0x418EAE5D : UInt32).toNat = (0x09E5FBDE : UInt32).toNat := by decide +kernel
private theorem CycB_01_c44 : avoidNat 10000 (0x09E5FBDE : UInt32).toNat = (0xE3ED0D37 : UInt32).toNat := by decide +kernel
private theorem CycB_01_c45 : avoidNat 10000 (0xE3ED0D37 : UInt32).toNat = (0x0CEEDADD : UInt32).toNat := by decide +kernel
private theorem CycB_01_c46 : avoidNat 10000 (0x0CEEDADD : UInt32).toNat = (0x4764813B : UInt32).toNat := by decide +kernel
private theorem CycB_01_c47 : avoidNat 10000 (0x4764813B : UInt32).toNat = (0x6EF4FA2E : UInt32).toNat := by decide +kernel
private theorem CycB_01_c48 : avoidNat 10000 (0x6EF4FA2E : UInt32).toNat = (0x1209F02F : UInt32).toNat := by decide +kernel
private theorem CycB_01_c49 : avoidNat 10000 (0x1209F02F : UInt32).toNat = (0x3C6A77BD : UInt32).toNat := by decide +kernel

theorem cycb_part_01 : ReachesAvoiding bwd seedEdge 500000 0x2C60F3D8 0x3C6A77BD := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x2C60F3D8 0x3E059A69 := reachesAvoiding_of_avoidNat CycB_01_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x2C60F3D8 0x25505051 := h0.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x2C60F3D8 0x2086F9F2 := h1.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x2C60F3D8 0xF842C760 := h2.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x2C60F3D8 0xA050058C := h3.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x2C60F3D8 0x765CE210 := h4.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x2C60F3D8 0xFF59604C := h5.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x2C60F3D8 0xBE0F4B26 := h6.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x2C60F3D8 0xB63B8F26 := h7.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x2C60F3D8 0x9691BB85 := h8.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x2C60F3D8 0x06AE412F := h9.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x2C60F3D8 0xF7F7A1EC := h10.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x2C60F3D8 0x883830FA := h11.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x2C60F3D8 0x8E6E2ABC := h12.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x2C60F3D8 0x0A544312 := h13.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x2C60F3D8 0x069EA12F := h14.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x2C60F3D8 0x45CD82BB := h15.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x2C60F3D8 0x4CDCE112 := h16.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x2C60F3D8 0x6A03FAD3 := h17.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x2C60F3D8 0x583BC8A5 := h18.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x2C60F3D8 0x90425116 := h19.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x2C60F3D8 0x525EC211 := h20.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x2C60F3D8 0x62888014 := h21.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x2C60F3D8 0xEAB04FFA := h22.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x2C60F3D8 0xAD715CFF := h23.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0x2C60F3D8 0x4104A0D5 := h24.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0x2C60F3D8 0xF3B475C2 := h25.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0x2C60F3D8 0x70964C3D := h26.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0x2C60F3D8 0x9BFAF98E := h27.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0x2C60F3D8 0x389BBEA6 := h28.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0x2C60F3D8 0x1B5B3D50 := h29.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0x2C60F3D8 0x0A290091 := h30.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0x2C60F3D8 0x3AE75D7F := h31.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0x2C60F3D8 0x08E7EB9A := h32.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0x2C60F3D8 0x2AA87201 := h33.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0x2C60F3D8 0x01C3C272 := h34.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0x2C60F3D8 0x74CA1E02 := h35.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0x2C60F3D8 0x3682DE56 := h36.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0x2C60F3D8 0x211F2D3A := h37.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0x2C60F3D8 0x920A5560 := h38.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0x2C60F3D8 0x0B8486C3 := h39.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0x2C60F3D8 0x8983CA56 := h40.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0x2C60F3D8 0x418EAE5D := h41.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0x2C60F3D8 0x09E5FBDE := h42.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0x2C60F3D8 0xE3ED0D37 := h43.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0x2C60F3D8 0x0CEEDADD := h44.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0x2C60F3D8 0x4764813B := h45.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0x2C60F3D8 0x6EF4FA2E := h46.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0x2C60F3D8 0x1209F02F := h47.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycB_01_c49 (by decide)) (by decide)

end Gap8Cert
