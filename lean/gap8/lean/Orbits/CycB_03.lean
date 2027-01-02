import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycB_03_c0 : avoidNat 10000 (0x58E0017C : UInt32).toNat = (0x424A285E : UInt32).toNat := by decide +kernel
private theorem CycB_03_c1 : avoidNat 10000 (0x424A285E : UInt32).toNat = (0xA960A300 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c2 : avoidNat 10000 (0xA960A300 : UInt32).toNat = (0xF5C1E9C3 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c3 : avoidNat 10000 (0xF5C1E9C3 : UInt32).toNat = (0x8D922868 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c4 : avoidNat 10000 (0x8D922868 : UInt32).toNat = (0xFF0E520B : UInt32).toNat := by decide +kernel
private theorem CycB_03_c5 : avoidNat 10000 (0xFF0E520B : UInt32).toNat = (0x88EA315D : UInt32).toNat := by decide +kernel
private theorem CycB_03_c6 : avoidNat 10000 (0x88EA315D : UInt32).toNat = (0x65F4F728 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c7 : avoidNat 10000 (0x65F4F728 : UInt32).toNat = (0xD7577AA3 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c8 : avoidNat 10000 (0xD7577AA3 : UInt32).toNat = (0xDB9B3AB5 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c9 : avoidNat 10000 (0xDB9B3AB5 : UInt32).toNat = (0xFD1771E1 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c10 : avoidNat 10000 (0xFD1771E1 : UInt32).toNat = (0x2635B73F : UInt32).toNat := by decide +kernel
private theorem CycB_03_c11 : avoidNat 10000 (0x2635B73F : UInt32).toNat = (0x0F099F5A : UInt32).toNat := by decide +kernel
private theorem CycB_03_c12 : avoidNat 10000 (0x0F099F5A : UInt32).toNat = (0xF3D14213 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c13 : avoidNat 10000 (0xF3D14213 : UInt32).toNat = (0xE570A1BE : UInt32).toNat := by decide +kernel
private theorem CycB_03_c14 : avoidNat 10000 (0xE570A1BE : UInt32).toNat = (0x77E3695A : UInt32).toNat := by decide +kernel
private theorem CycB_03_c15 : avoidNat 10000 (0x77E3695A : UInt32).toNat = (0x3782F5DC : UInt32).toNat := by decide +kernel
private theorem CycB_03_c16 : avoidNat 10000 (0x3782F5DC : UInt32).toNat = (0x2E00E5EF : UInt32).toNat := by decide +kernel
private theorem CycB_03_c17 : avoidNat 10000 (0x2E00E5EF : UInt32).toNat = (0x6D7EB7E7 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c18 : avoidNat 10000 (0x6D7EB7E7 : UInt32).toNat = (0xFBB19B28 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c19 : avoidNat 10000 (0xFBB19B28 : UInt32).toNat = (0x5F40A910 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c20 : avoidNat 10000 (0x5F40A910 : UInt32).toNat = (0xAAAF20B4 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c21 : avoidNat 10000 (0xAAAF20B4 : UInt32).toNat = (0xC05DECAB : UInt32).toNat := by decide +kernel
private theorem CycB_03_c22 : avoidNat 10000 (0xC05DECAB : UInt32).toNat = (0x3D5D5D6A : UInt32).toNat := by decide +kernel
private theorem CycB_03_c23 : avoidNat 10000 (0x3D5D5D6A : UInt32).toNat = (0xEB26BEB1 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c24 : avoidNat 10000 (0xEB26BEB1 : UInt32).toNat = (0xD39083D0 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c25 : avoidNat 10000 (0xD39083D0 : UInt32).toNat = (0xDDF77E12 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c26 : avoidNat 10000 (0xDDF77E12 : UInt32).toNat = (0x393A00F9 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c27 : avoidNat 10000 (0x393A00F9 : UInt32).toNat = (0xB6D234EF : UInt32).toNat := by decide +kernel
private theorem CycB_03_c28 : avoidNat 10000 (0xB6D234EF : UInt32).toNat = (0x8F1AF8EB : UInt32).toNat := by decide +kernel
private theorem CycB_03_c29 : avoidNat 10000 (0x8F1AF8EB : UInt32).toNat = (0x5AC71E9E : UInt32).toNat := by decide +kernel
private theorem CycB_03_c30 : avoidNat 10000 (0x5AC71E9E : UInt32).toNat = (0x0423E5FA : UInt32).toNat := by decide +kernel
private theorem CycB_03_c31 : avoidNat 10000 (0x0423E5FA : UInt32).toNat = (0xEEC78F7F : UInt32).toNat := by decide +kernel
private theorem CycB_03_c32 : avoidNat 10000 (0xEEC78F7F : UInt32).toNat = (0x4DDF5A47 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c33 : avoidNat 10000 (0x4DDF5A47 : UInt32).toNat = (0x4AB38F64 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c34 : avoidNat 10000 (0x4AB38F64 : UInt32).toNat = (0xDAB3C80F : UInt32).toNat := by decide +kernel
private theorem CycB_03_c35 : avoidNat 10000 (0xDAB3C80F : UInt32).toNat = (0xDBBD5211 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c36 : avoidNat 10000 (0xDBBD5211 : UInt32).toNat = (0x224409FA : UInt32).toNat := by decide +kernel
private theorem CycB_03_c37 : avoidNat 10000 (0x224409FA : UInt32).toNat = (0x7F3683A2 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c38 : avoidNat 10000 (0x7F3683A2 : UInt32).toNat = (0x7FDB85F0 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c39 : avoidNat 10000 (0x7FDB85F0 : UInt32).toNat = (0xABC556BD : UInt32).toNat := by decide +kernel
private theorem CycB_03_c40 : avoidNat 10000 (0xABC556BD : UInt32).toNat = (0xF7091670 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c41 : avoidNat 10000 (0xF7091670 : UInt32).toNat = (0x1E7A5D7D : UInt32).toNat := by decide +kernel
private theorem CycB_03_c42 : avoidNat 10000 (0x1E7A5D7D : UInt32).toNat = (0x41E44A91 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c43 : avoidNat 10000 (0x41E44A91 : UInt32).toNat = (0xC343F92F : UInt32).toNat := by decide +kernel
private theorem CycB_03_c44 : avoidNat 10000 (0xC343F92F : UInt32).toNat = (0x570F8416 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c45 : avoidNat 10000 (0x570F8416 : UInt32).toNat = (0x6359AE50 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c46 : avoidNat 10000 (0x6359AE50 : UInt32).toNat = (0x954F8305 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c47 : avoidNat 10000 (0x954F8305 : UInt32).toNat = (0x539857D2 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c48 : avoidNat 10000 (0x539857D2 : UInt32).toNat = (0x3C34E729 : UInt32).toNat := by decide +kernel
private theorem CycB_03_c49 : avoidNat 10000 (0x3C34E729 : UInt32).toNat = (0xDF3EC6D5 : UInt32).toNat := by decide +kernel

theorem cycb_part_03 : ReachesAvoiding bwd seedEdge 500000 0x58E0017C 0xDF3EC6D5 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x58E0017C 0x424A285E := reachesAvoiding_of_avoidNat CycB_03_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x58E0017C 0xA960A300 := h0.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x58E0017C 0xF5C1E9C3 := h1.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x58E0017C 0x8D922868 := h2.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x58E0017C 0xFF0E520B := h3.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x58E0017C 0x88EA315D := h4.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x58E0017C 0x65F4F728 := h5.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x58E0017C 0xD7577AA3 := h6.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x58E0017C 0xDB9B3AB5 := h7.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x58E0017C 0xFD1771E1 := h8.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x58E0017C 0x2635B73F := h9.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x58E0017C 0x0F099F5A := h10.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x58E0017C 0xF3D14213 := h11.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x58E0017C 0xE570A1BE := h12.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x58E0017C 0x77E3695A := h13.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x58E0017C 0x3782F5DC := h14.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x58E0017C 0x2E00E5EF := h15.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x58E0017C 0x6D7EB7E7 := h16.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x58E0017C 0xFBB19B28 := h17.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x58E0017C 0x5F40A910 := h18.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x58E0017C 0xAAAF20B4 := h19.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x58E0017C 0xC05DECAB := h20.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x58E0017C 0x3D5D5D6A := h21.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x58E0017C 0xEB26BEB1 := h22.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x58E0017C 0xD39083D0 := h23.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0x58E0017C 0xDDF77E12 := h24.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0x58E0017C 0x393A00F9 := h25.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0x58E0017C 0xB6D234EF := h26.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0x58E0017C 0x8F1AF8EB := h27.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0x58E0017C 0x5AC71E9E := h28.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0x58E0017C 0x0423E5FA := h29.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0x58E0017C 0xEEC78F7F := h30.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0x58E0017C 0x4DDF5A47 := h31.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0x58E0017C 0x4AB38F64 := h32.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0x58E0017C 0xDAB3C80F := h33.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0x58E0017C 0xDBBD5211 := h34.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0x58E0017C 0x224409FA := h35.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0x58E0017C 0x7F3683A2 := h36.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0x58E0017C 0x7FDB85F0 := h37.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0x58E0017C 0xABC556BD := h38.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0x58E0017C 0xF7091670 := h39.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0x58E0017C 0x1E7A5D7D := h40.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0x58E0017C 0x41E44A91 := h41.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0x58E0017C 0xC343F92F := h42.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0x58E0017C 0x570F8416 := h43.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0x58E0017C 0x6359AE50 := h44.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0x58E0017C 0x954F8305 := h45.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0x58E0017C 0x539857D2 := h46.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0x58E0017C 0x3C34E729 := h47.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycB_03_c49 (by decide)) (by decide)

end Gap8Cert
