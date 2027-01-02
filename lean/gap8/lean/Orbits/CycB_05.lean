import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycB_05_c0 : avoidNat 10000 (0x86F87EC0 : UInt32).toNat = (0x8DCF38CD : UInt32).toNat := by decide +kernel
private theorem CycB_05_c1 : avoidNat 10000 (0x8DCF38CD : UInt32).toNat = (0xB5B033B3 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c2 : avoidNat 10000 (0xB5B033B3 : UInt32).toNat = (0xE908B4FA : UInt32).toNat := by decide +kernel
private theorem CycB_05_c3 : avoidNat 10000 (0xE908B4FA : UInt32).toNat = (0x82D8F748 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c4 : avoidNat 10000 (0x82D8F748 : UInt32).toNat = (0x3A2DC2DD : UInt32).toNat := by decide +kernel
private theorem CycB_05_c5 : avoidNat 10000 (0x3A2DC2DD : UInt32).toNat = (0xDB494E0C : UInt32).toNat := by decide +kernel
private theorem CycB_05_c6 : avoidNat 10000 (0xDB494E0C : UInt32).toNat = (0x42787B94 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c7 : avoidNat 10000 (0x42787B94 : UInt32).toNat = (0x20FF6863 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c8 : avoidNat 10000 (0x20FF6863 : UInt32).toNat = (0xA04DE45D : UInt32).toNat := by decide +kernel
private theorem CycB_05_c9 : avoidNat 10000 (0xA04DE45D : UInt32).toNat = (0x089E15CC : UInt32).toNat := by decide +kernel
private theorem CycB_05_c10 : avoidNat 10000 (0x089E15CC : UInt32).toNat = (0x3136A299 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c11 : avoidNat 10000 (0x3136A299 : UInt32).toNat = (0xCAC4062B : UInt32).toNat := by decide +kernel
private theorem CycB_05_c12 : avoidNat 10000 (0xCAC4062B : UInt32).toNat = (0x758384EE : UInt32).toNat := by decide +kernel
private theorem CycB_05_c13 : avoidNat 10000 (0x758384EE : UInt32).toNat = (0xF6A09147 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c14 : avoidNat 10000 (0xF6A09147 : UInt32).toNat = (0x56FD8E6A : UInt32).toNat := by decide +kernel
private theorem CycB_05_c15 : avoidNat 10000 (0x56FD8E6A : UInt32).toNat = (0x229759D8 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c16 : avoidNat 10000 (0x229759D8 : UInt32).toNat = (0xE2A5E45D : UInt32).toNat := by decide +kernel
private theorem CycB_05_c17 : avoidNat 10000 (0xE2A5E45D : UInt32).toNat = (0x4BF88086 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c18 : avoidNat 10000 (0x4BF88086 : UInt32).toNat = (0xA5C31084 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c19 : avoidNat 10000 (0xA5C31084 : UInt32).toNat = (0x6A84B070 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c20 : avoidNat 10000 (0x6A84B070 : UInt32).toNat = (0xA4A3A45C : UInt32).toNat := by decide +kernel
private theorem CycB_05_c21 : avoidNat 10000 (0xA4A3A45C : UInt32).toNat = (0xC8FBA26F : UInt32).toNat := by decide +kernel
private theorem CycB_05_c22 : avoidNat 10000 (0xC8FBA26F : UInt32).toNat = (0xCE62C7A2 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c23 : avoidNat 10000 (0xCE62C7A2 : UInt32).toNat = (0xC519D90F : UInt32).toNat := by decide +kernel
private theorem CycB_05_c24 : avoidNat 10000 (0xC519D90F : UInt32).toNat = (0x63337924 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c25 : avoidNat 10000 (0x63337924 : UInt32).toNat = (0x0AC1CBA3 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c26 : avoidNat 10000 (0x0AC1CBA3 : UInt32).toNat = (0x2539A664 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c27 : avoidNat 10000 (0x2539A664 : UInt32).toNat = (0x3DAEA1A4 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c28 : avoidNat 10000 (0x3DAEA1A4 : UInt32).toNat = (0xD7CB242E : UInt32).toNat := by decide +kernel
private theorem CycB_05_c29 : avoidNat 10000 (0xD7CB242E : UInt32).toNat = (0x630809A2 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c30 : avoidNat 10000 (0x630809A2 : UInt32).toNat = (0x494222D9 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c31 : avoidNat 10000 (0x494222D9 : UInt32).toNat = (0xF9D07AA5 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c32 : avoidNat 10000 (0xF9D07AA5 : UInt32).toNat = (0x111205D2 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c33 : avoidNat 10000 (0x111205D2 : UInt32).toNat = (0xC86B1648 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c34 : avoidNat 10000 (0xC86B1648 : UInt32).toNat = (0x9F568D12 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c35 : avoidNat 10000 (0x9F568D12 : UInt32).toNat = (0x060D1536 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c36 : avoidNat 10000 (0x060D1536 : UInt32).toNat = (0xD9083683 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c37 : avoidNat 10000 (0xD9083683 : UInt32).toNat = (0x16CB9340 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c38 : avoidNat 10000 (0x16CB9340 : UInt32).toNat = (0x848EBE8A : UInt32).toNat := by decide +kernel
private theorem CycB_05_c39 : avoidNat 10000 (0x848EBE8A : UInt32).toNat = (0x2EAE0F12 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c40 : avoidNat 10000 (0x2EAE0F12 : UInt32).toNat = (0x4F246B98 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c41 : avoidNat 10000 (0x4F246B98 : UInt32).toNat = (0x872262B7 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c42 : avoidNat 10000 (0x872262B7 : UInt32).toNat = (0x78A4328C : UInt32).toNat := by decide +kernel
private theorem CycB_05_c43 : avoidNat 10000 (0x78A4328C : UInt32).toNat = (0x38AC9050 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c44 : avoidNat 10000 (0x38AC9050 : UInt32).toNat = (0x1E5525BF : UInt32).toNat := by decide +kernel
private theorem CycB_05_c45 : avoidNat 10000 (0x1E5525BF : UInt32).toNat = (0x02298CF5 : UInt32).toNat := by decide +kernel
private theorem CycB_05_c46 : avoidNat 10000 (0x02298CF5 : UInt32).toNat = (0xF1343C1A : UInt32).toNat := by decide +kernel
private theorem CycB_05_c47 : avoidNat 10000 (0xF1343C1A : UInt32).toNat = (0xDFB661EB : UInt32).toNat := by decide +kernel
private theorem CycB_05_c48 : avoidNat 10000 (0xDFB661EB : UInt32).toNat = (0x15C4AA2A : UInt32).toNat := by decide +kernel
private theorem CycB_05_c49 : avoidNat 10000 (0x15C4AA2A : UInt32).toNat = (0x054E64D5 : UInt32).toNat := by decide +kernel

theorem cycb_part_05 : ReachesAvoiding bwd seedEdge 500000 0x86F87EC0 0x054E64D5 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x86F87EC0 0x8DCF38CD := reachesAvoiding_of_avoidNat CycB_05_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x86F87EC0 0xB5B033B3 := h0.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x86F87EC0 0xE908B4FA := h1.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x86F87EC0 0x82D8F748 := h2.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x86F87EC0 0x3A2DC2DD := h3.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x86F87EC0 0xDB494E0C := h4.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x86F87EC0 0x42787B94 := h5.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x86F87EC0 0x20FF6863 := h6.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x86F87EC0 0xA04DE45D := h7.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x86F87EC0 0x089E15CC := h8.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x86F87EC0 0x3136A299 := h9.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x86F87EC0 0xCAC4062B := h10.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x86F87EC0 0x758384EE := h11.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x86F87EC0 0xF6A09147 := h12.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x86F87EC0 0x56FD8E6A := h13.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x86F87EC0 0x229759D8 := h14.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x86F87EC0 0xE2A5E45D := h15.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x86F87EC0 0x4BF88086 := h16.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x86F87EC0 0xA5C31084 := h17.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x86F87EC0 0x6A84B070 := h18.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x86F87EC0 0xA4A3A45C := h19.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x86F87EC0 0xC8FBA26F := h20.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x86F87EC0 0xCE62C7A2 := h21.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x86F87EC0 0xC519D90F := h22.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x86F87EC0 0x63337924 := h23.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0x86F87EC0 0x0AC1CBA3 := h24.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0x86F87EC0 0x2539A664 := h25.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0x86F87EC0 0x3DAEA1A4 := h26.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0x86F87EC0 0xD7CB242E := h27.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0x86F87EC0 0x630809A2 := h28.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0x86F87EC0 0x494222D9 := h29.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0x86F87EC0 0xF9D07AA5 := h30.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0x86F87EC0 0x111205D2 := h31.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0x86F87EC0 0xC86B1648 := h32.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0x86F87EC0 0x9F568D12 := h33.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0x86F87EC0 0x060D1536 := h34.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0x86F87EC0 0xD9083683 := h35.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0x86F87EC0 0x16CB9340 := h36.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0x86F87EC0 0x848EBE8A := h37.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0x86F87EC0 0x2EAE0F12 := h38.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0x86F87EC0 0x4F246B98 := h39.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0x86F87EC0 0x872262B7 := h40.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0x86F87EC0 0x78A4328C := h41.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0x86F87EC0 0x38AC9050 := h42.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0x86F87EC0 0x1E5525BF := h43.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0x86F87EC0 0x02298CF5 := h44.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0x86F87EC0 0xF1343C1A := h45.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0x86F87EC0 0xDFB661EB := h46.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0x86F87EC0 0x15C4AA2A := h47.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycB_05_c49 (by decide)) (by decide)

end Gap8Cert
