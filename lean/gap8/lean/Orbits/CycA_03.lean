import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycA_03_c0 : avoidNat 10000 (0x43C533C6 : UInt32).toNat = (0x8DA2628F : UInt32).toNat := by decide +kernel
private theorem CycA_03_c1 : avoidNat 10000 (0x8DA2628F : UInt32).toNat = (0xBE83417A : UInt32).toNat := by decide +kernel
private theorem CycA_03_c2 : avoidNat 10000 (0xBE83417A : UInt32).toNat = (0x0F5B349E : UInt32).toNat := by decide +kernel
private theorem CycA_03_c3 : avoidNat 10000 (0x0F5B349E : UInt32).toNat = (0x262699A9 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c4 : avoidNat 10000 (0x262699A9 : UInt32).toNat = (0xE1869E94 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c5 : avoidNat 10000 (0xE1869E94 : UInt32).toNat = (0x69CE86B6 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c6 : avoidNat 10000 (0x69CE86B6 : UInt32).toNat = (0xEBEECB3F : UInt32).toNat := by decide +kernel
private theorem CycA_03_c7 : avoidNat 10000 (0xEBEECB3F : UInt32).toNat = (0x22D7F7DC : UInt32).toNat := by decide +kernel
private theorem CycA_03_c8 : avoidNat 10000 (0x22D7F7DC : UInt32).toNat = (0x7990A5F5 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c9 : avoidNat 10000 (0x7990A5F5 : UInt32).toNat = (0x566611B5 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c10 : avoidNat 10000 (0x566611B5 : UInt32).toNat = (0x79363970 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c11 : avoidNat 10000 (0x79363970 : UInt32).toNat = (0x5478801A : UInt32).toNat := by decide +kernel
private theorem CycA_03_c12 : avoidNat 10000 (0x5478801A : UInt32).toNat = (0xA61CA60F : UInt32).toNat := by decide +kernel
private theorem CycA_03_c13 : avoidNat 10000 (0xA61CA60F : UInt32).toNat = (0x26474971 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c14 : avoidNat 10000 (0x26474971 : UInt32).toNat = (0xFAAC7E0E : UInt32).toNat := by decide +kernel
private theorem CycA_03_c15 : avoidNat 10000 (0xFAAC7E0E : UInt32).toNat = (0x14689A91 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c16 : avoidNat 10000 (0x14689A91 : UInt32).toNat = (0x644C5D5C : UInt32).toNat := by decide +kernel
private theorem CycA_03_c17 : avoidNat 10000 (0x644C5D5C : UInt32).toNat = (0xA9D2094E : UInt32).toNat := by decide +kernel
private theorem CycA_03_c18 : avoidNat 10000 (0xA9D2094E : UInt32).toNat = (0x0AE5D260 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c19 : avoidNat 10000 (0x0AE5D260 : UInt32).toNat = (0x56077292 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c20 : avoidNat 10000 (0x56077292 : UInt32).toNat = (0x8B8AF68F : UInt32).toNat := by decide +kernel
private theorem CycA_03_c21 : avoidNat 10000 (0x8B8AF68F : UInt32).toNat = (0x2A797E53 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c22 : avoidNat 10000 (0x2A797E53 : UInt32).toNat = (0x3975BCB3 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c23 : avoidNat 10000 (0x3975BCB3 : UInt32).toNat = (0xB0EA1776 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c24 : avoidNat 10000 (0xB0EA1776 : UInt32).toNat = (0x1D971CC1 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c25 : avoidNat 10000 (0x1D971CC1 : UInt32).toNat = (0xFBE0D796 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c26 : avoidNat 10000 (0xFBE0D796 : UInt32).toNat = (0x47EF722C : UInt32).toNat := by decide +kernel
private theorem CycA_03_c27 : avoidNat 10000 (0x47EF722C : UInt32).toNat = (0xD46E2187 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c28 : avoidNat 10000 (0xD46E2187 : UInt32).toNat = (0x41415184 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c29 : avoidNat 10000 (0x41415184 : UInt32).toNat = (0x7BDA8001 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c30 : avoidNat 10000 (0x7BDA8001 : UInt32).toNat = (0xC146F407 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c31 : avoidNat 10000 (0xC146F407 : UInt32).toNat = (0xE47FB019 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c32 : avoidNat 10000 (0xE47FB019 : UInt32).toNat = (0x256E0278 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c33 : avoidNat 10000 (0x256E0278 : UInt32).toNat = (0x26D3B060 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c34 : avoidNat 10000 (0x26D3B060 : UInt32).toNat = (0xA3F56834 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c35 : avoidNat 10000 (0xA3F56834 : UInt32).toNat = (0xE675E80F : UInt32).toNat := by decide +kernel
private theorem CycA_03_c36 : avoidNat 10000 (0xE675E80F : UInt32).toNat = (0xEC9A4C94 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c37 : avoidNat 10000 (0xEC9A4C94 : UInt32).toNat = (0xE484DD2F : UInt32).toNat := by decide +kernel
private theorem CycA_03_c38 : avoidNat 10000 (0xE484DD2F : UInt32).toNat = (0x9DF7BBB4 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c39 : avoidNat 10000 (0x9DF7BBB4 : UInt32).toNat = (0x0178096A : UInt32).toNat := by decide +kernel
private theorem CycA_03_c40 : avoidNat 10000 (0x0178096A : UInt32).toNat = (0x8F748C0F : UInt32).toNat := by decide +kernel
private theorem CycA_03_c41 : avoidNat 10000 (0x8F748C0F : UInt32).toNat = (0xD8E8A813 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c42 : avoidNat 10000 (0xD8E8A813 : UInt32).toNat = (0x27933699 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c43 : avoidNat 10000 (0x27933699 : UInt32).toNat = (0x79E6817C : UInt32).toNat := by decide +kernel
private theorem CycA_03_c44 : avoidNat 10000 (0x79E6817C : UInt32).toNat = (0xC3DBC9CE : UInt32).toNat := by decide +kernel
private theorem CycA_03_c45 : avoidNat 10000 (0xC3DBC9CE : UInt32).toNat = (0xF81B8D65 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c46 : avoidNat 10000 (0xF81B8D65 : UInt32).toNat = (0xD0B9CBC3 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c47 : avoidNat 10000 (0xD0B9CBC3 : UInt32).toNat = (0x77001376 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c48 : avoidNat 10000 (0x77001376 : UInt32).toNat = (0xE3DB8A71 : UInt32).toNat := by decide +kernel
private theorem CycA_03_c49 : avoidNat 10000 (0xE3DB8A71 : UInt32).toNat = (0x6CC45028 : UInt32).toNat := by decide +kernel

theorem cyca_part_03 : ReachesAvoiding bwd seedEdge 500000 0x43C533C6 0x6CC45028 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x43C533C6 0x8DA2628F := reachesAvoiding_of_avoidNat CycA_03_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x43C533C6 0xBE83417A := h0.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x43C533C6 0x0F5B349E := h1.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x43C533C6 0x262699A9 := h2.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x43C533C6 0xE1869E94 := h3.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x43C533C6 0x69CE86B6 := h4.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x43C533C6 0xEBEECB3F := h5.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x43C533C6 0x22D7F7DC := h6.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x43C533C6 0x7990A5F5 := h7.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x43C533C6 0x566611B5 := h8.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x43C533C6 0x79363970 := h9.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x43C533C6 0x5478801A := h10.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x43C533C6 0xA61CA60F := h11.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x43C533C6 0x26474971 := h12.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x43C533C6 0xFAAC7E0E := h13.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x43C533C6 0x14689A91 := h14.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x43C533C6 0x644C5D5C := h15.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x43C533C6 0xA9D2094E := h16.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x43C533C6 0x0AE5D260 := h17.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x43C533C6 0x56077292 := h18.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x43C533C6 0x8B8AF68F := h19.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x43C533C6 0x2A797E53 := h20.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x43C533C6 0x3975BCB3 := h21.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x43C533C6 0xB0EA1776 := h22.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x43C533C6 0x1D971CC1 := h23.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0x43C533C6 0xFBE0D796 := h24.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0x43C533C6 0x47EF722C := h25.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0x43C533C6 0xD46E2187 := h26.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0x43C533C6 0x41415184 := h27.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0x43C533C6 0x7BDA8001 := h28.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0x43C533C6 0xC146F407 := h29.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0x43C533C6 0xE47FB019 := h30.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0x43C533C6 0x256E0278 := h31.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0x43C533C6 0x26D3B060 := h32.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0x43C533C6 0xA3F56834 := h33.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0x43C533C6 0xE675E80F := h34.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0x43C533C6 0xEC9A4C94 := h35.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0x43C533C6 0xE484DD2F := h36.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0x43C533C6 0x9DF7BBB4 := h37.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0x43C533C6 0x0178096A := h38.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0x43C533C6 0x8F748C0F := h39.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0x43C533C6 0xD8E8A813 := h40.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0x43C533C6 0x27933699 := h41.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0x43C533C6 0x79E6817C := h42.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0x43C533C6 0xC3DBC9CE := h43.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0x43C533C6 0xF81B8D65 := h44.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0x43C533C6 0xD0B9CBC3 := h45.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0x43C533C6 0x77001376 := h46.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0x43C533C6 0xE3DB8A71 := h47.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycA_03_c49 (by decide)) (by decide)

end Gap8Cert
