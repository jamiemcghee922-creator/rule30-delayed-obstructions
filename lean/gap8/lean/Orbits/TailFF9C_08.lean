import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem TailFF9C_08_c0 : avoidNat 10000 (0x7007E9A5 : UInt32).toNat = (0x5857A8E0 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_08_c1 : avoidNat 10000 (0x5857A8E0 : UInt32).toNat = (0xAECC02C2 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_08_c2 : avoidNat 10000 (0xAECC02C2 : UInt32).toNat = (0xB3BE9986 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_08_c3 : avoidNat 10000 (0xB3BE9986 : UInt32).toNat = (0xF82BD6A0 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_08_c4 : avoidNat 10000 (0xF82BD6A0 : UInt32).toNat = (0x02AA5228 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_08_c5 : avoidNat 10000 (0x02AA5228 : UInt32).toNat = (0xEC5ED8B7 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_08_c6 : avoidNat 10000 (0xEC5ED8B7 : UInt32).toNat = (0xA268CEB6 : UInt32).toNat := by decide +kernel
private theorem TailFF9C_08_c7 : avoidNat 7624 (0xA268CEB6 : UInt32).toNat = (0x5F610987 : UInt32).toNat := by decide +kernel

theorem tailff9c_part_08 : ReachesAvoiding bwd seedEdge 77624 0x7007E9A5 0x5F610987 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x7007E9A5 0x5857A8E0 := reachesAvoiding_of_avoidNat TailFF9C_08_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x7007E9A5 0xAECC02C2 := h0.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_08_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x7007E9A5 0xB3BE9986 := h1.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_08_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x7007E9A5 0xF82BD6A0 := h2.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_08_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x7007E9A5 0x02AA5228 := h3.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_08_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x7007E9A5 0xEC5ED8B7 := h4.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_08_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x7007E9A5 0xA268CEB6 := h5.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_08_c6 (by decide)) (by decide)
  exact h6.trans_eq (reachesAvoiding_of_avoidNat TailFF9C_08_c7 (by decide)) (by decide)

end Gap8Cert
