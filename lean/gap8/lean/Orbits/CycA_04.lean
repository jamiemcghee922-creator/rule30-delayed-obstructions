import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem CycA_04_c0 : avoidNat 10000 (0x6CC45028 : UInt32).toNat = (0x79F9E85B : UInt32).toNat := by decide +kernel
private theorem CycA_04_c1 : avoidNat 10000 (0x79F9E85B : UInt32).toNat = (0x16735496 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c2 : avoidNat 10000 (0x16735496 : UInt32).toNat = (0x84BBDDD7 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c3 : avoidNat 10000 (0x84BBDDD7 : UInt32).toNat = (0x81AE2FFE : UInt32).toNat := by decide +kernel
private theorem CycA_04_c4 : avoidNat 10000 (0x81AE2FFE : UInt32).toNat = (0x0FF9F8AB : UInt32).toNat := by decide +kernel
private theorem CycA_04_c5 : avoidNat 10000 (0x0FF9F8AB : UInt32).toNat = (0x0A23C377 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c6 : avoidNat 10000 (0x0A23C377 : UInt32).toNat = (0x13B85860 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c7 : avoidNat 10000 (0x13B85860 : UInt32).toNat = (0x29F4E0E0 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c8 : avoidNat 10000 (0x29F4E0E0 : UInt32).toNat = (0x68BF8CFA : UInt32).toNat := by decide +kernel
private theorem CycA_04_c9 : avoidNat 10000 (0x68BF8CFA : UInt32).toNat = (0x5122F6F9 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c10 : avoidNat 10000 (0x5122F6F9 : UInt32).toNat = (0x7F158BDF : UInt32).toNat := by decide +kernel
private theorem CycA_04_c11 : avoidNat 10000 (0x7F158BDF : UInt32).toNat = (0x1ED1A42A : UInt32).toNat := by decide +kernel
private theorem CycA_04_c12 : avoidNat 10000 (0x1ED1A42A : UInt32).toNat = (0x26708538 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c13 : avoidNat 10000 (0x26708538 : UInt32).toNat = (0x102EC05C : UInt32).toNat := by decide +kernel
private theorem CycA_04_c14 : avoidNat 10000 (0x102EC05C : UInt32).toNat = (0xA3C71578 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c15 : avoidNat 10000 (0xA3C71578 : UInt32).toNat = (0xAE85EA1E : UInt32).toNat := by decide +kernel
private theorem CycA_04_c16 : avoidNat 10000 (0xAE85EA1E : UInt32).toNat = (0x5689117E : UInt32).toNat := by decide +kernel
private theorem CycA_04_c17 : avoidNat 10000 (0x5689117E : UInt32).toNat = (0xEC892F5C : UInt32).toNat := by decide +kernel
private theorem CycA_04_c18 : avoidNat 10000 (0xEC892F5C : UInt32).toNat = (0x0D2192D0 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c19 : avoidNat 10000 (0x0D2192D0 : UInt32).toNat = (0x11F57EE5 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c20 : avoidNat 10000 (0x11F57EE5 : UInt32).toNat = (0x35FD5CE0 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c21 : avoidNat 10000 (0x35FD5CE0 : UInt32).toNat = (0xDD5E0089 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c22 : avoidNat 10000 (0xDD5E0089 : UInt32).toNat = (0x678A5738 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c23 : avoidNat 10000 (0x678A5738 : UInt32).toNat = (0x6B421D79 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c24 : avoidNat 10000 (0x6B421D79 : UInt32).toNat = (0x8C2E7BB4 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c25 : avoidNat 10000 (0x8C2E7BB4 : UInt32).toNat = (0x1B035605 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c26 : avoidNat 10000 (0x1B035605 : UInt32).toNat = (0x16423525 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c27 : avoidNat 10000 (0x16423525 : UInt32).toNat = (0x471B6D8A : UInt32).toNat := by decide +kernel
private theorem CycA_04_c28 : avoidNat 10000 (0x471B6D8A : UInt32).toNat = (0x735FA8BC : UInt32).toNat := by decide +kernel
private theorem CycA_04_c29 : avoidNat 10000 (0x735FA8BC : UInt32).toNat = (0xA77D76BF : UInt32).toNat := by decide +kernel
private theorem CycA_04_c30 : avoidNat 10000 (0xA77D76BF : UInt32).toNat = (0x50DC1642 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c31 : avoidNat 10000 (0x50DC1642 : UInt32).toNat = (0x65D74CE3 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c32 : avoidNat 10000 (0x65D74CE3 : UInt32).toNat = (0x736F289C : UInt32).toNat := by decide +kernel
private theorem CycA_04_c33 : avoidNat 10000 (0x736F289C : UInt32).toNat = (0xE05CEFCF : UInt32).toNat := by decide +kernel
private theorem CycA_04_c34 : avoidNat 10000 (0xE05CEFCF : UInt32).toNat = (0x199D008D : UInt32).toNat := by decide +kernel
private theorem CycA_04_c35 : avoidNat 10000 (0x199D008D : UInt32).toNat = (0x2AC86530 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c36 : avoidNat 10000 (0x2AC86530 : UInt32).toNat = (0x3796C280 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c37 : avoidNat 10000 (0x3796C280 : UInt32).toNat = (0x11992013 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c38 : avoidNat 10000 (0x11992013 : UInt32).toNat = (0x69F8D724 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c39 : avoidNat 10000 (0x69F8D724 : UInt32).toNat = (0x6FADB33B : UInt32).toNat := by decide +kernel
private theorem CycA_04_c40 : avoidNat 10000 (0x6FADB33B : UInt32).toNat = (0xE0DA1FD5 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c41 : avoidNat 10000 (0xE0DA1FD5 : UInt32).toNat = (0x7FDC9B6D : UInt32).toNat := by decide +kernel
private theorem CycA_04_c42 : avoidNat 10000 (0x7FDC9B6D : UInt32).toNat = (0x5CE91F62 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c43 : avoidNat 10000 (0x5CE91F62 : UInt32).toNat = (0x3D033AC4 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c44 : avoidNat 10000 (0x3D033AC4 : UInt32).toNat = (0x5381C5FE : UInt32).toNat := by decide +kernel
private theorem CycA_04_c45 : avoidNat 10000 (0x5381C5FE : UInt32).toNat = (0xD701D144 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c46 : avoidNat 10000 (0xD701D144 : UInt32).toNat = (0xA8790871 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c47 : avoidNat 10000 (0xA8790871 : UInt32).toNat = (0x04BAC493 : UInt32).toNat := by decide +kernel
private theorem CycA_04_c48 : avoidNat 10000 (0x04BAC493 : UInt32).toNat = (0xFEFD4D6B : UInt32).toNat := by decide +kernel
private theorem CycA_04_c49 : avoidNat 10000 (0xFEFD4D6B : UInt32).toNat = (0x2B996F34 : UInt32).toNat := by decide +kernel

theorem cyca_part_04_to_2260000 : ReachesAvoiding bwd seedEdge 260000 0x6CC45028 0x1B035605 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x6CC45028 0x79F9E85B := reachesAvoiding_of_avoidNat CycA_04_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x6CC45028 0x16735496 := h0.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x6CC45028 0x84BBDDD7 := h1.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x6CC45028 0x81AE2FFE := h2.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x6CC45028 0x0FF9F8AB := h3.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x6CC45028 0x0A23C377 := h4.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x6CC45028 0x13B85860 := h5.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x6CC45028 0x29F4E0E0 := h6.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x6CC45028 0x68BF8CFA := h7.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x6CC45028 0x5122F6F9 := h8.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x6CC45028 0x7F158BDF := h9.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x6CC45028 0x1ED1A42A := h10.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x6CC45028 0x26708538 := h11.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x6CC45028 0x102EC05C := h12.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x6CC45028 0xA3C71578 := h13.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x6CC45028 0xAE85EA1E := h14.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x6CC45028 0x5689117E := h15.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x6CC45028 0xEC892F5C := h16.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x6CC45028 0x0D2192D0 := h17.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x6CC45028 0x11F57EE5 := h18.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x6CC45028 0x35FD5CE0 := h19.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x6CC45028 0xDD5E0089 := h20.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x6CC45028 0x678A5738 := h21.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x6CC45028 0x6B421D79 := h22.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x6CC45028 0x8C2E7BB4 := h23.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c24 (by decide)) (by decide)
  exact h24.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c25 (by decide)) (by decide)

theorem cyca_part_04 : ReachesAvoiding bwd seedEdge 500000 0x6CC45028 0x2B996F34 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x6CC45028 0x79F9E85B := reachesAvoiding_of_avoidNat CycA_04_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x6CC45028 0x16735496 := h0.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x6CC45028 0x84BBDDD7 := h1.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x6CC45028 0x81AE2FFE := h2.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x6CC45028 0x0FF9F8AB := h3.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x6CC45028 0x0A23C377 := h4.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x6CC45028 0x13B85860 := h5.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x6CC45028 0x29F4E0E0 := h6.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x6CC45028 0x68BF8CFA := h7.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x6CC45028 0x5122F6F9 := h8.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c9 (by decide)) (by decide)
  have h10 : ReachesAvoiding bwd seedEdge 110000 0x6CC45028 0x7F158BDF := h9.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c10 (by decide)) (by decide)
  have h11 : ReachesAvoiding bwd seedEdge 120000 0x6CC45028 0x1ED1A42A := h10.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c11 (by decide)) (by decide)
  have h12 : ReachesAvoiding bwd seedEdge 130000 0x6CC45028 0x26708538 := h11.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c12 (by decide)) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 140000 0x6CC45028 0x102EC05C := h12.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c13 (by decide)) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 150000 0x6CC45028 0xA3C71578 := h13.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c14 (by decide)) (by decide)
  have h15 : ReachesAvoiding bwd seedEdge 160000 0x6CC45028 0xAE85EA1E := h14.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c15 (by decide)) (by decide)
  have h16 : ReachesAvoiding bwd seedEdge 170000 0x6CC45028 0x5689117E := h15.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c16 (by decide)) (by decide)
  have h17 : ReachesAvoiding bwd seedEdge 180000 0x6CC45028 0xEC892F5C := h16.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c17 (by decide)) (by decide)
  have h18 : ReachesAvoiding bwd seedEdge 190000 0x6CC45028 0x0D2192D0 := h17.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c18 (by decide)) (by decide)
  have h19 : ReachesAvoiding bwd seedEdge 200000 0x6CC45028 0x11F57EE5 := h18.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c19 (by decide)) (by decide)
  have h20 : ReachesAvoiding bwd seedEdge 210000 0x6CC45028 0x35FD5CE0 := h19.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c20 (by decide)) (by decide)
  have h21 : ReachesAvoiding bwd seedEdge 220000 0x6CC45028 0xDD5E0089 := h20.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c21 (by decide)) (by decide)
  have h22 : ReachesAvoiding bwd seedEdge 230000 0x6CC45028 0x678A5738 := h21.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c22 (by decide)) (by decide)
  have h23 : ReachesAvoiding bwd seedEdge 240000 0x6CC45028 0x6B421D79 := h22.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c23 (by decide)) (by decide)
  have h24 : ReachesAvoiding bwd seedEdge 250000 0x6CC45028 0x8C2E7BB4 := h23.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c24 (by decide)) (by decide)
  have h25 : ReachesAvoiding bwd seedEdge 260000 0x6CC45028 0x1B035605 := h24.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c25 (by decide)) (by decide)
  have h26 : ReachesAvoiding bwd seedEdge 270000 0x6CC45028 0x16423525 := h25.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c26 (by decide)) (by decide)
  have h27 : ReachesAvoiding bwd seedEdge 280000 0x6CC45028 0x471B6D8A := h26.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c27 (by decide)) (by decide)
  have h28 : ReachesAvoiding bwd seedEdge 290000 0x6CC45028 0x735FA8BC := h27.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c28 (by decide)) (by decide)
  have h29 : ReachesAvoiding bwd seedEdge 300000 0x6CC45028 0xA77D76BF := h28.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c29 (by decide)) (by decide)
  have h30 : ReachesAvoiding bwd seedEdge 310000 0x6CC45028 0x50DC1642 := h29.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c30 (by decide)) (by decide)
  have h31 : ReachesAvoiding bwd seedEdge 320000 0x6CC45028 0x65D74CE3 := h30.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c31 (by decide)) (by decide)
  have h32 : ReachesAvoiding bwd seedEdge 330000 0x6CC45028 0x736F289C := h31.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c32 (by decide)) (by decide)
  have h33 : ReachesAvoiding bwd seedEdge 340000 0x6CC45028 0xE05CEFCF := h32.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c33 (by decide)) (by decide)
  have h34 : ReachesAvoiding bwd seedEdge 350000 0x6CC45028 0x199D008D := h33.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c34 (by decide)) (by decide)
  have h35 : ReachesAvoiding bwd seedEdge 360000 0x6CC45028 0x2AC86530 := h34.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c35 (by decide)) (by decide)
  have h36 : ReachesAvoiding bwd seedEdge 370000 0x6CC45028 0x3796C280 := h35.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c36 (by decide)) (by decide)
  have h37 : ReachesAvoiding bwd seedEdge 380000 0x6CC45028 0x11992013 := h36.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c37 (by decide)) (by decide)
  have h38 : ReachesAvoiding bwd seedEdge 390000 0x6CC45028 0x69F8D724 := h37.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c38 (by decide)) (by decide)
  have h39 : ReachesAvoiding bwd seedEdge 400000 0x6CC45028 0x6FADB33B := h38.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c39 (by decide)) (by decide)
  have h40 : ReachesAvoiding bwd seedEdge 410000 0x6CC45028 0xE0DA1FD5 := h39.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c40 (by decide)) (by decide)
  have h41 : ReachesAvoiding bwd seedEdge 420000 0x6CC45028 0x7FDC9B6D := h40.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c41 (by decide)) (by decide)
  have h42 : ReachesAvoiding bwd seedEdge 430000 0x6CC45028 0x5CE91F62 := h41.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c42 (by decide)) (by decide)
  have h43 : ReachesAvoiding bwd seedEdge 440000 0x6CC45028 0x3D033AC4 := h42.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c43 (by decide)) (by decide)
  have h44 : ReachesAvoiding bwd seedEdge 450000 0x6CC45028 0x5381C5FE := h43.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c44 (by decide)) (by decide)
  have h45 : ReachesAvoiding bwd seedEdge 460000 0x6CC45028 0xD701D144 := h44.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c45 (by decide)) (by decide)
  have h46 : ReachesAvoiding bwd seedEdge 470000 0x6CC45028 0xA8790871 := h45.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c46 (by decide)) (by decide)
  have h47 : ReachesAvoiding bwd seedEdge 480000 0x6CC45028 0x04BAC493 := h46.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c47 (by decide)) (by decide)
  have h48 : ReachesAvoiding bwd seedEdge 490000 0x6CC45028 0xFEFD4D6B := h47.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c48 (by decide)) (by decide)
  exact h48.trans_eq (reachesAvoiding_of_avoidNat CycA_04_c49 (by decide)) (by decide)

end Gap8Cert
