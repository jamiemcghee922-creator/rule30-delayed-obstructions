import OrbitCert

set_option autoImplicit false

namespace Gap8Cert

private theorem TailE724_06_c0 : avoidNat 10000 (0x9229759E : UInt32).toNat = (0x10FB0B7D : UInt32).toNat := by decide +kernel
private theorem TailE724_06_c1 : avoidNat 10000 (0x10FB0B7D : UInt32).toNat = (0x4ADEF397 : UInt32).toNat := by decide +kernel
private theorem TailE724_06_c2 : avoidNat 10000 (0x4ADEF397 : UInt32).toNat = (0xDCC6883C : UInt32).toNat := by decide +kernel
private theorem TailE724_06_c3 : avoidNat 10000 (0xDCC6883C : UInt32).toNat = (0xA226286E : UInt32).toNat := by decide +kernel
private theorem TailE724_06_c4 : avoidNat 10000 (0xA226286E : UInt32).toNat = (0x649DD373 : UInt32).toNat := by decide +kernel
private theorem TailE724_06_c5 : avoidNat 10000 (0x649DD373 : UInt32).toNat = (0x33B5D219 : UInt32).toNat := by decide +kernel
private theorem TailE724_06_c6 : avoidNat 10000 (0x33B5D219 : UInt32).toNat = (0x3B3A111E : UInt32).toNat := by decide +kernel
private theorem TailE724_06_c7 : avoidNat 10000 (0x3B3A111E : UInt32).toNat = (0xAC7BC66D : UInt32).toNat := by decide +kernel
private theorem TailE724_06_c8 : avoidNat 10000 (0xAC7BC66D : UInt32).toNat = (0xFA0743AF : UInt32).toNat := by decide +kernel
private theorem TailE724_06_c9 : avoidNat 10000 (0xFA0743AF : UInt32).toNat = (0xCCDDDF33 : UInt32).toNat := by decide +kernel
private theorem TailE724_06_c10 : avoidNat 2395 (0xCCDDDF33 : UInt32).toNat = (0xEF0A6BE7 : UInt32).toNat := by decide +kernel

theorem taile724_part_06 : ReachesAvoiding bwd seedEdge 102395 0x9229759E 0xEF0A6BE7 := by
  have h0 : ReachesAvoiding bwd seedEdge 10000 0x9229759E 0x10FB0B7D := reachesAvoiding_of_avoidNat TailE724_06_c0 (by decide)
  have h1 : ReachesAvoiding bwd seedEdge 20000 0x9229759E 0x4ADEF397 := h0.trans_eq (reachesAvoiding_of_avoidNat TailE724_06_c1 (by decide)) (by decide)
  have h2 : ReachesAvoiding bwd seedEdge 30000 0x9229759E 0xDCC6883C := h1.trans_eq (reachesAvoiding_of_avoidNat TailE724_06_c2 (by decide)) (by decide)
  have h3 : ReachesAvoiding bwd seedEdge 40000 0x9229759E 0xA226286E := h2.trans_eq (reachesAvoiding_of_avoidNat TailE724_06_c3 (by decide)) (by decide)
  have h4 : ReachesAvoiding bwd seedEdge 50000 0x9229759E 0x649DD373 := h3.trans_eq (reachesAvoiding_of_avoidNat TailE724_06_c4 (by decide)) (by decide)
  have h5 : ReachesAvoiding bwd seedEdge 60000 0x9229759E 0x33B5D219 := h4.trans_eq (reachesAvoiding_of_avoidNat TailE724_06_c5 (by decide)) (by decide)
  have h6 : ReachesAvoiding bwd seedEdge 70000 0x9229759E 0x3B3A111E := h5.trans_eq (reachesAvoiding_of_avoidNat TailE724_06_c6 (by decide)) (by decide)
  have h7 : ReachesAvoiding bwd seedEdge 80000 0x9229759E 0xAC7BC66D := h6.trans_eq (reachesAvoiding_of_avoidNat TailE724_06_c7 (by decide)) (by decide)
  have h8 : ReachesAvoiding bwd seedEdge 90000 0x9229759E 0xFA0743AF := h7.trans_eq (reachesAvoiding_of_avoidNat TailE724_06_c8 (by decide)) (by decide)
  have h9 : ReachesAvoiding bwd seedEdge 100000 0x9229759E 0xCCDDDF33 := h8.trans_eq (reachesAvoiding_of_avoidNat TailE724_06_c9 (by decide)) (by decide)
  exact h9.trans_eq (reachesAvoiding_of_avoidNat TailE724_06_c10 (by decide)) (by decide)

end Gap8Cert
