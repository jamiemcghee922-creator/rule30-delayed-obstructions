import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycB_04_c0 : avoidNat 10000 (0xDF3EC6D5 : UInt32).toNat = (0xA124EF0D : UInt32).toNat := by decide +kernel
private theorem CycB_04_c1 : avoidNat 10000 (0xA124EF0D : UInt32).toNat = (0xA6EBC14E : UInt32).toNat := by decide +kernel
private theorem CycB_04_c2 : avoidNat 10000 (0xA6EBC14E : UInt32).toNat = (0xF968C443 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c3 : avoidNat 10000 (0xF968C443 : UInt32).toNat = (0x1041FABA : UInt32).toNat := by decide +kernel
private theorem CycB_04_c4 : avoidNat 10000 (0x1041FABA : UInt32).toNat = (0x883A88B8 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c5 : avoidNat 10000 (0x883A88B8 : UInt32).toNat = (0xB1A84B9A : UInt32).toNat := by decide +kernel
private theorem CycB_04_c6 : avoidNat 10000 (0xB1A84B9A : UInt32).toNat = (0x43B7D7CB : UInt32).toNat := by decide +kernel
private theorem CycB_04_c7 : avoidNat 10000 (0x43B7D7CB : UInt32).toNat = (0x962796C2 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c8 : avoidNat 10000 (0x962796C2 : UInt32).toNat = (0x19C959F2 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c9 : avoidNat 10000 (0x19C959F2 : UInt32).toNat = (0x46CF9C5D : UInt32).toNat := by decide +kernel
private theorem CycB_04_c10 : avoidNat 10000 (0x46CF9C5D : UInt32).toNat = (0xC3AA7D95 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c11 : avoidNat 10000 (0xC3AA7D95 : UInt32).toNat = (0x03DEC4ED : UInt32).toNat := by decide +kernel
private theorem CycB_04_c12 : avoidNat 10000 (0x03DEC4ED : UInt32).toNat = (0xEF9A5273 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c13 : avoidNat 10000 (0xEF9A5273 : UInt32).toNat = (0x13BBEF68 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c14 : avoidNat 10000 (0x13BBEF68 : UInt32).toNat = (0x681BA30C : UInt32).toNat := by decide +kernel
private theorem CycB_04_c15 : avoidNat 10000 (0x681BA30C : UInt32).toNat = (0x985E6D3D : UInt32).toNat := by decide +kernel
private theorem CycB_04_c16 : avoidNat 10000 (0x985E6D3D : UInt32).toNat = (0x14C61397 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c17 : avoidNat 10000 (0x14C61397 : UInt32).toNat = (0x86709D30 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c18 : avoidNat 10000 (0x86709D30 : UInt32).toNat = (0x8AE04BED : UInt32).toNat := by decide +kernel
private theorem CycB_04_c19 : avoidNat 10000 (0x8AE04BED : UInt32).toNat = (0xF07C3483 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c20 : avoidNat 10000 (0xF07C3483 : UInt32).toNat = (0x53C75A99 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c21 : avoidNat 10000 (0x53C75A99 : UInt32).toNat = (0x254210A7 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c22 : avoidNat 10000 (0x254210A7 : UInt32).toNat = (0x7E150BF6 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c23 : avoidNat 10000 (0x7E150BF6 : UInt32).toNat = (0x23C79F02 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c24 : avoidNat 10000 (0x23C79F02 : UInt32).toNat = (0x7FA2300D : UInt32).toNat := by decide +kernel
private theorem CycB_04_c25 : avoidNat 10000 (0x7FA2300D : UInt32).toNat = (0x0954309D : UInt32).toNat := by decide +kernel
private theorem CycB_04_c26 : avoidNat 10000 (0x0954309D : UInt32).toNat = (0xAAEF1B40 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c27 : avoidNat 10000 (0xAAEF1B40 : UInt32).toNat = (0x90039357 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c28 : avoidNat 10000 (0x90039357 : UInt32).toNat = (0xC9A1CD94 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c29 : avoidNat 10000 (0xC9A1CD94 : UInt32).toNat = (0x0BEC20AD : UInt32).toNat := by decide +kernel
private theorem CycB_04_c30 : avoidNat 10000 (0x0BEC20AD : UInt32).toNat = (0x9454330C : UInt32).toNat := by decide +kernel
private theorem CycB_04_c31 : avoidNat 10000 (0x9454330C : UInt32).toNat = (0x92160C6B : UInt32).toNat := by decide +kernel
private theorem CycB_04_c32 : avoidNat 10000 (0x92160C6B : UInt32).toNat = (0x17901689 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c33 : avoidNat 10000 (0x17901689 : UInt32).toNat = (0x84A8531E : UInt32).toNat := by decide +kernel
private theorem CycB_04_c34 : avoidNat 10000 (0x84A8531E : UInt32).toNat = (0x4354A7FD : UInt32).toNat := by decide +kernel
private theorem CycB_04_c35 : avoidNat 10000 (0x4354A7FD : UInt32).toNat = (0xEE3A06D5 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c36 : avoidNat 10000 (0xEE3A06D5 : UInt32).toNat = (0x04BB6E36 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c37 : avoidNat 10000 (0x04BB6E36 : UInt32).toNat = (0x2D1E9F71 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c38 : avoidNat 10000 (0x2D1E9F71 : UInt32).toNat = (0x0384A7DB : UInt32).toNat := by decide +kernel
private theorem CycB_04_c39 : avoidNat 10000 (0x0384A7DB : UInt32).toNat = (0x2DAC4FC6 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c40 : avoidNat 10000 (0x2DAC4FC6 : UInt32).toNat = (0x75B45E8A : UInt32).toNat := by decide +kernel
private theorem CycB_04_c41 : avoidNat 10000 (0x75B45E8A : UInt32).toNat = (0x84F1605B : UInt32).toNat := by decide +kernel
private theorem CycB_04_c42 : avoidNat 10000 (0x84F1605B : UInt32).toNat = (0xF203CBDB : UInt32).toNat := by decide +kernel
private theorem CycB_04_c43 : avoidNat 10000 (0xF203CBDB : UInt32).toNat = (0xA40CC9CD : UInt32).toNat := by decide +kernel
private theorem CycB_04_c44 : avoidNat 10000 (0xA40CC9CD : UInt32).toNat = (0xD61266E7 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c45 : avoidNat 10000 (0xD61266E7 : UInt32).toNat = (0x268D6455 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c46 : avoidNat 10000 (0x268D6455 : UInt32).toNat = (0xA589B09E : UInt32).toNat := by decide +kernel
private theorem CycB_04_c47 : avoidNat 10000 (0xA589B09E : UInt32).toNat = (0x8DEA2F61 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c48 : avoidNat 10000 (0x8DEA2F61 : UInt32).toNat = (0x1AF5C5D9 : UInt32).toNat := by decide +kernel
private theorem CycB_04_c49 : avoidNat 10000 (0x1AF5C5D9 : UInt32).toNat = (0x86F87EC0 : UInt32).toNat := by decide +kernel

theorem cycb_part_04 : ReachesAvoiding bwd seedEdge 500000 0xDF3EC6D5 0x86F87EC0 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0xDF3EC6D5 0xA124EF0D := reachesAvoiding_of_avoidNat CycB_04_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0xDF3EC6D5 0xA6EBC14E := h0.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0xDF3EC6D5 0xF968C443 := h1.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0xDF3EC6D5 0x1041FABA := h2.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0xDF3EC6D5 0x883A88B8 := h3.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0xDF3EC6D5 0xB1A84B9A := h4.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0xDF3EC6D5 0x43B7D7CB := h5.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0xDF3EC6D5 0x962796C2 := h6.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0xDF3EC6D5 0x19C959F2 := h7.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0xDF3EC6D5 0x46CF9C5D := h8.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0xDF3EC6D5 0xC3AA7D95 := h9.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0xDF3EC6D5 0x03DEC4ED := h10.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0xDF3EC6D5 0xEF9A5273 := h11.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0xDF3EC6D5 0x13BBEF68 := h12.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0xDF3EC6D5 0x681BA30C := h13.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0xDF3EC6D5 0x985E6D3D := h14.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0xDF3EC6D5 0x14C61397 := h15.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0xDF3EC6D5 0x86709D30 := h16.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0xDF3EC6D5 0x8AE04BED := h17.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0xDF3EC6D5 0xF07C3483 := h18.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0xDF3EC6D5 0x53C75A99 := h19.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0xDF3EC6D5 0x254210A7 := h20.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0xDF3EC6D5 0x7E150BF6 := h21.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0xDF3EC6D5 0x23C79F02 := h22.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0xDF3EC6D5 0x7FA2300D := h23.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0xDF3EC6D5 0x0954309D := h24.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0xDF3EC6D5 0xAAEF1B40 := h25.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0xDF3EC6D5 0x90039357 := h26.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0xDF3EC6D5 0xC9A1CD94 := h27.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0xDF3EC6D5 0x0BEC20AD := h28.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0xDF3EC6D5 0x9454330C := h29.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0xDF3EC6D5 0x92160C6B := h30.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0xDF3EC6D5 0x17901689 := h31.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0xDF3EC6D5 0x84A8531E := h32.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0xDF3EC6D5 0x4354A7FD := h33.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0xDF3EC6D5 0xEE3A06D5 := h34.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0xDF3EC6D5 0x04BB6E36 := h35.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0xDF3EC6D5 0x2D1E9F71 := h36.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0xDF3EC6D5 0x0384A7DB := h37.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0xDF3EC6D5 0x2DAC4FC6 := h38.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0xDF3EC6D5 0x75B45E8A := h39.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0xDF3EC6D5 0x84F1605B := h40.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0xDF3EC6D5 0xF203CBDB := h41.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0xDF3EC6D5 0xA40CC9CD := h42.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0xDF3EC6D5 0xD61266E7 := h43.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0xDF3EC6D5 0x268D6455 := h44.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0xDF3EC6D5 0xA589B09E := h45.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0xDF3EC6D5 0x8DEA2F61 := h46.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0xDF3EC6D5 0x1AF5C5D9 := h47.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycB_04_c49 (by decide)) (by decide)

end Gap8Cert
