import BackwardMap

/-!
# Period8Control: Kernel-checked exclusion of the period-8 gap-8 profile `00100111`

Start state: `0xE4E40000` (period-8 word `00100111` repeated into 16 bits in `D_{j+1}`,
all-white `0x0000` in `D_j`).
Orbit: tail length `mu = 383` reaching `0x00001717`, followed by a cycle of length
`lam = 4064` returning to `0x00001717`, never hitting `seedEdge = 0xFFFFFFFF`.
Total steps certified: 4,447, split into 6 chunks checked by kernel `decide +kernel`.
-/

set_option autoImplicit false

namespace Gap8Cert

private theorem p8_tail :
    avoidChunk bwd seedEdge 383 0xE4E40000 = some 0x00001717 := by
  decide +kernel

private theorem p8_cyc1 :
    avoidChunk bwd seedEdge 1000 0x00001717 = some 0xFAFA2020 := by
  decide +kernel

private theorem p8_cyc2 :
    avoidChunk bwd seedEdge 1000 0xFAFA2020 = some 0x9F9F6A6A := by
  decide +kernel

private theorem p8_cyc3 :
    avoidChunk bwd seedEdge 1000 0x9F9F6A6A = some 0x48489191 := by
  decide +kernel

private theorem p8_cyc4 :
    avoidChunk bwd seedEdge 1000 0x48489191 = some 0x2D2D6060 := by
  decide +kernel

private theorem p8_cyc5 :
    avoidChunk bwd seedEdge 64 0x2D2D6060 = some 0x00001717 := by
  decide +kernel

theorem period8_control_tail :
    ReachesAvoiding bwd seedEdge 383 0xE4E40000 0x00001717 :=
  reachesAvoiding_of_avoidChunk p8_tail

theorem period8_control_cycle :
    ReachesAvoiding bwd seedEdge 4064 0x00001717 0x00001717 := by
  have h12 : ReachesAvoiding bwd seedEdge 2000 0x00001717 0x9F9F6A6A :=
    (reachesAvoiding_of_avoidChunk p8_cyc1).trans_eq (reachesAvoiding_of_avoidChunk p8_cyc2) (by decide)
  have h13 : ReachesAvoiding bwd seedEdge 3000 0x00001717 0x48489191 :=
    h12.trans_eq (reachesAvoiding_of_avoidChunk p8_cyc3) (by decide)
  have h14 : ReachesAvoiding bwd seedEdge 4000 0x00001717 0x2D2D6060 :=
    h13.trans_eq (reachesAvoiding_of_avoidChunk p8_cyc4) (by decide)
  exact h14.trans_eq (reachesAvoiding_of_avoidChunk p8_cyc5) (by decide)

/-- The embedded period-8 profile `0xE4E40000` never reaches `seedEdge = 0xFFFFFFFF`
    under backward iteration of `bwd`. -/
theorem period8_control_never_reaches_edge :
    ∀ n : Nat, iter bwd n 0xE4E40000 ≠ seedEdge :=
  never_reaches_of_tail_and_cycle (by decide) period8_control_tail period8_control_cycle

/-- All time rotations of the embedded period-8 profile `0xE4E40000` never reach `seedEdge`. -/
theorem period8_control_all_rotations :
    ∀ r n : Nat, iter bwd n (rot r 0xE4E40000) ≠ seedEdge :=
  never_reaches_edge_all_rotations period8_control_never_reaches_edge

end Gap8Cert
