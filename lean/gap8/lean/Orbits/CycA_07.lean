import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycA_07_c0 : avoidNat 10000 (0xCC4132F5 : UInt32).toNat = (0x92FAD840 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c1 : avoidNat 10000 (0x92FAD840 : UInt32).toNat = (0x0C887DEE : UInt32).toNat := by decide +kernel
private theorem CycA_07_c2 : avoidNat 10000 (0x0C887DEE : UInt32).toNat = (0x7781F5FB : UInt32).toNat := by decide +kernel
private theorem CycA_07_c3 : avoidNat 10000 (0x7781F5FB : UInt32).toNat = (0x0A3D459C : UInt32).toNat := by decide +kernel
private theorem CycA_07_c4 : avoidNat 10000 (0x0A3D459C : UInt32).toNat = (0xFC04B863 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c5 : avoidNat 10000 (0xFC04B863 : UInt32).toNat = (0xBD94AD83 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c6 : avoidNat 10000 (0xBD94AD83 : UInt32).toNat = (0x2969C1BD : UInt32).toNat := by decide +kernel
private theorem CycA_07_c7 : avoidNat 10000 (0x2969C1BD : UInt32).toNat = (0x93C12A18 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c8 : avoidNat 10000 (0x93C12A18 : UInt32).toNat = (0x74C349F5 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c9 : avoidNat 10000 (0x74C349F5 : UInt32).toNat = (0x9EF8BB0B : UInt32).toNat := by decide +kernel
private theorem CycA_07_c10 : avoidNat 10000 (0x9EF8BB0B : UInt32).toNat = (0xB246AC83 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c11 : avoidNat 10000 (0xB246AC83 : UInt32).toNat = (0x530C3916 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c12 : avoidNat 10000 (0x530C3916 : UInt32).toNat = (0xD93BA1AC : UInt32).toNat := by decide +kernel
private theorem CycA_07_c13 : avoidNat 10000 (0xD93BA1AC : UInt32).toNat = (0x27F3A2E5 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c14 : avoidNat 10000 (0x27F3A2E5 : UInt32).toNat = (0x2F6624F1 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c15 : avoidNat 10000 (0x2F6624F1 : UInt32).toNat = (0x4F70B7B3 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c16 : avoidNat 10000 (0x4F70B7B3 : UInt32).toNat = (0x1307A3E4 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c17 : avoidNat 10000 (0x1307A3E4 : UInt32).toNat = (0xFFB948B4 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c18 : avoidNat 10000 (0xFFB948B4 : UInt32).toNat = (0x3AA6F854 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c19 : avoidNat 10000 (0x3AA6F854 : UInt32).toNat = (0xD24D531B : UInt32).toNat := by decide +kernel
private theorem CycA_07_c20 : avoidNat 10000 (0xD24D531B : UInt32).toNat = (0xBA0286A8 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c21 : avoidNat 10000 (0xBA0286A8 : UInt32).toNat = (0x2D6C064D : UInt32).toNat := by decide +kernel
private theorem CycA_07_c22 : avoidNat 10000 (0x2D6C064D : UInt32).toNat = (0xD74610F1 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c23 : avoidNat 10000 (0xD74610F1 : UInt32).toNat = (0x718E5499 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c24 : avoidNat 10000 (0x718E5499 : UInt32).toNat = (0x9F2F0B94 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c25 : avoidNat 10000 (0x9F2F0B94 : UInt32).toNat = (0x1E58DEA6 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c26 : avoidNat 10000 (0x1E58DEA6 : UInt32).toNat = (0x5BF57DD7 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c27 : avoidNat 10000 (0x5BF57DD7 : UInt32).toNat = (0x3BB7FB54 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c28 : avoidNat 10000 (0x3BB7FB54 : UInt32).toNat = (0x5617A043 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c29 : avoidNat 10000 (0x5617A043 : UInt32).toNat = (0x9FF53875 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c30 : avoidNat 10000 (0x9FF53875 : UInt32).toNat = (0xBE79D120 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c31 : avoidNat 10000 (0xBE79D120 : UInt32).toNat = (0xF0049212 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c32 : avoidNat 10000 (0xF0049212 : UInt32).toNat = (0x34970D23 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c33 : avoidNat 10000 (0x34970D23 : UInt32).toNat = (0x6A83E95B : UInt32).toNat := by decide +kernel
private theorem CycA_07_c34 : avoidNat 10000 (0x6A83E95B : UInt32).toNat = (0x5DE4A847 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c35 : avoidNat 10000 (0x5DE4A847 : UInt32).toNat = (0x7F8A2845 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c36 : avoidNat 10000 (0x7F8A2845 : UInt32).toNat = (0x104348C3 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c37 : avoidNat 10000 (0x104348C3 : UInt32).toNat = (0xBA2D5D44 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c38 : avoidNat 10000 (0xBA2D5D44 : UInt32).toNat = (0x974856F5 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c39 : avoidNat 10000 (0x974856F5 : UInt32).toNat = (0x994F815E : UInt32).toNat := by decide +kernel
private theorem CycA_07_c40 : avoidNat 10000 (0x994F815E : UInt32).toNat = (0xDAD958B9 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c41 : avoidNat 10000 (0xDAD958B9 : UInt32).toNat = (0xBD8E3277 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c42 : avoidNat 10000 (0xBD8E3277 : UInt32).toNat = (0x24B5B813 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c43 : avoidNat 10000 (0x24B5B813 : UInt32).toNat = (0xC4AD6F6E : UInt32).toNat := by decide +kernel
private theorem CycA_07_c44 : avoidNat 10000 (0xC4AD6F6E : UInt32).toNat = (0x90E8636B : UInt32).toNat := by decide +kernel
private theorem CycA_07_c45 : avoidNat 10000 (0x90E8636B : UInt32).toNat = (0x24207CBD : UInt32).toNat := by decide +kernel
private theorem CycA_07_c46 : avoidNat 10000 (0x24207CBD : UInt32).toNat = (0x0E9860BB : UInt32).toNat := by decide +kernel
private theorem CycA_07_c47 : avoidNat 10000 (0x0E9860BB : UInt32).toNat = (0x620607FE : UInt32).toNat := by decide +kernel
private theorem CycA_07_c48 : avoidNat 10000 (0x620607FE : UInt32).toNat = (0xAA4EFE03 : UInt32).toNat := by decide +kernel
private theorem CycA_07_c49 : avoidNat 10000 (0xAA4EFE03 : UInt32).toNat = (0x9EEB81B8 : UInt32).toNat := by decide +kernel

theorem cyca_part_07 : ReachesAvoiding bwd seedEdge 500000 0xCC4132F5 0x9EEB81B8 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0xCC4132F5 0x92FAD840 := reachesAvoiding_of_avoidNat CycA_07_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0xCC4132F5 0x0C887DEE := h0.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0xCC4132F5 0x7781F5FB := h1.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0xCC4132F5 0x0A3D459C := h2.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0xCC4132F5 0xFC04B863 := h3.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0xCC4132F5 0xBD94AD83 := h4.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0xCC4132F5 0x2969C1BD := h5.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0xCC4132F5 0x93C12A18 := h6.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0xCC4132F5 0x74C349F5 := h7.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0xCC4132F5 0x9EF8BB0B := h8.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0xCC4132F5 0xB246AC83 := h9.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0xCC4132F5 0x530C3916 := h10.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0xCC4132F5 0xD93BA1AC := h11.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0xCC4132F5 0x27F3A2E5 := h12.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0xCC4132F5 0x2F6624F1 := h13.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0xCC4132F5 0x4F70B7B3 := h14.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0xCC4132F5 0x1307A3E4 := h15.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0xCC4132F5 0xFFB948B4 := h16.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0xCC4132F5 0x3AA6F854 := h17.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0xCC4132F5 0xD24D531B := h18.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0xCC4132F5 0xBA0286A8 := h19.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0xCC4132F5 0x2D6C064D := h20.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0xCC4132F5 0xD74610F1 := h21.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0xCC4132F5 0x718E5499 := h22.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0xCC4132F5 0x9F2F0B94 := h23.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0xCC4132F5 0x1E58DEA6 := h24.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0xCC4132F5 0x5BF57DD7 := h25.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0xCC4132F5 0x3BB7FB54 := h26.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0xCC4132F5 0x5617A043 := h27.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0xCC4132F5 0x9FF53875 := h28.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0xCC4132F5 0xBE79D120 := h29.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0xCC4132F5 0xF0049212 := h30.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0xCC4132F5 0x34970D23 := h31.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0xCC4132F5 0x6A83E95B := h32.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0xCC4132F5 0x5DE4A847 := h33.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0xCC4132F5 0x7F8A2845 := h34.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0xCC4132F5 0x104348C3 := h35.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0xCC4132F5 0xBA2D5D44 := h36.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0xCC4132F5 0x974856F5 := h37.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0xCC4132F5 0x994F815E := h38.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0xCC4132F5 0xDAD958B9 := h39.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0xCC4132F5 0xBD8E3277 := h40.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0xCC4132F5 0x24B5B813 := h41.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0xCC4132F5 0xC4AD6F6E := h42.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0xCC4132F5 0x90E8636B := h43.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0xCC4132F5 0x24207CBD := h44.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0xCC4132F5 0x0E9860BB := h45.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0xCC4132F5 0x620607FE := h46.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0xCC4132F5 0xAA4EFE03 := h47.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycA_07_c49 (by decide)) (by decide)

end Gap8Cert
