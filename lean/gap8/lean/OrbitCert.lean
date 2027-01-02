import BackwardMap

/-!
# OrbitCert: Fast pure-`Nat` kernel-checked orbit certificates and shared-cycle helper

Using pure `Nat` bitwise operations (`bwdNat`, `avoidNat`) inside `decide +kernel`
avoids `UInt32`/`BitVec` wrapper boxing in the kernel reducer (~4x faster, ~0.5x RSS),
while `bwd_toNat_eq_bwdNat` and `reachesAvoiding_of_avoidNat` bridge back to
`ReachesAvoiding bwd seedEdge` with zero extra axioms.
-/

set_option autoImplicit false

namespace Gap8Cert

/-- Pure `Nat` version of `bwd` on 32-bit values `s < 2^32`. -/
@[inline] def bwdNat (s : Nat) : Nat :=
  let a := s &&& 0xFFFF
  let b := s >>> 16
  let bshift := (b >>> 1) ||| ((b &&& 1) <<< 15)
  let c := bshift ^^^ (a ||| b)
  c ||| (a <<< 16)

/-- Sentinel-based pure `Nat` chunk checker: if any visited state equals `0xFFFFFFFF`,
    sticks at `0xFFFFFFFF`; otherwise returns `iter bwdNat n s`. -/
def avoidNat : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s =>
    if s == 0xFFFFFFFF then 0xFFFFFFFF
    else avoidNat n (bwdNat s)

theorem bwd_toNat_eq_bwdNat (s : UInt32) : (bwd s).toNat = bwdNat s.toNat := by
  have hlt : bwdNat s.toNat < 4294967296 := by
    simp only [bwdNat]
    have hs : s.toNat < 4294967296 := s.toBitVec.isLt
    have ha : s.toNat &&& 0xFFFF < 65536 := by
      have h1 := Nat.and_le_right (n := s.toNat) (m := 0xFFFF)
      omega
    have hb : s.toNat >>> 16 < 65536 := by
      rw [Nat.shiftRight_eq_div_pow]
      omega
    have hb1 : (s.toNat >>> 16) >>> 1 < 32768 := by
      rw [Nat.shiftRight_eq_div_pow]
      omega
    have hb2 : ((s.toNat >>> 16) &&& 1) <<< 15 < 65536 := by
      have h1 := Nat.and_le_right (n := s.toNat >>> 16) (m := 1)
      rw [Nat.shiftLeft_eq]
      omega
    have hbs : ((s.toNat >>> 16) >>> 1) ||| (((s.toNat >>> 16) &&& 1) <<< 15) < 65536 :=
      Nat.or_lt_two_pow (n := 16) (by omega) hb2
    have hab : (s.toNat &&& 0xFFFF) ||| (s.toNat >>> 16) < 65536 :=
      Nat.or_lt_two_pow (n := 16) ha hb
    have hc : (((s.toNat >>> 16) >>> 1) ||| (((s.toNat >>> 16) &&& 1) <<< 15)) ^^^
              ((s.toNat &&& 0xFFFF) ||| (s.toNat >>> 16)) < 65536 :=
      Nat.xor_lt_two_pow (n := 16) hbs hab
    have ha16 : (s.toNat &&& 0xFFFF) <<< 16 < 4294967296 := by
      rw [Nat.shiftLeft_eq]
      omega
    exact Nat.or_lt_two_pow (n := 32) (by omega) ha16
  have htb : ∀ k, s.toNat.testBit k = if h : k < 32 then s.toBitVec[k] else false := by
    intro k
    have h1 : s.toNat.testBit k = s.toBitVec.getLsbD k := rfl
    rw [h1]
    by_cases h : k < 32
    · simp [h, BitVec.getLsbD_eq_getElem]
    · simp only [h, ↓reduceDIte]
      have hlt2 : s.toBitVec.toNat < 2 ^ k :=
        Nat.lt_of_lt_of_le s.toBitVec.isLt (Nat.pow_le_pow_right (by omega) (by omega))
      exact Nat.testBit_lt_two_pow hlt2
  have hmod2 : decide (s.toNat % 2 = 1) = s.toBitVec[0] := by
    have h0 := htb 0
    simpa [Nat.testBit_zero] using h0
  have h65535 : ∀ k, Nat.testBit 65535 k = decide (k < 16) := by
    intro k; exact Nat.testBit_two_pow_sub_one 16 k
  have h1bit : ∀ k, Nat.testBit 1 k = decide (k < 1) := by
    intro k; exact Nat.testBit_two_pow_sub_one 1 k
  have hbv : (bwd s).toBitVec = BitVec.ofNat 32 (bwdNat s.toNat) := by
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    simp only [bwd, bwdNat, BitVec.getLsbD_ofNat,
      UInt32.toBitVec_or, UInt32.toBitVec_and, UInt32.toBitVec_xor,
      UInt32.toBitVec_shiftLeft, UInt32.toBitVec_shiftRight,
      BitVec.getLsbD_or, BitVec.getLsbD_and, BitVec.getLsbD_xor,
      Nat.testBit_or, Nat.testBit_xor, Nat.testBit_and,
      Nat.testBit_shiftLeft, Nat.testBit_shiftRight]
    have hi_cases :
        i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨
        i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 ∨
        i = 16 ∨ i = 17 ∨ i = 18 ∨ i = 19 ∨ i = 20 ∨ i = 21 ∨ i = 22 ∨ i = 23 ∨
        i = 24 ∨ i = 25 ∨ i = 26 ∨ i = 27 ∨ i = 28 ∨ i = 29 ∨ i = 30 ∨ i = 31 := by omega
    rcases hi_cases with
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      first | simp [htb, h65535, h1bit] | simp [htb, hmod2, h65535, h1bit]
  have h1 : (bwd s).toNat = (BitVec.ofNat 32 (bwdNat s.toNat)).toNat := by
    show (bwd s).toBitVec.toNat = _
    rw [hbv]
  rw [h1, BitVec.toNat_ofNat]
  exact Nat.mod_eq_of_lt hlt

theorem avoidNat_ffff (n : Nat) : avoidNat n 0xFFFFFFFF = 0xFFFFFFFF := by
  cases n with
  | zero => rfl
  | succ n => simp [avoidNat]

/-- Soundness of `avoidNat`: if `avoidNat n s.toNat = s'.toNat` and `s' ≠ seedEdge`,
    then `ReachesAvoiding bwd seedEdge n s s'`. -/
theorem reachesAvoiding_of_avoidNat {n : Nat} {s s' : UInt32}
    (h : avoidNat n s.toNat = s'.toNat)
    (hne : s' ≠ seedEdge) :
    ReachesAvoiding bwd seedEdge n s s' := by
  induction n generalizing s with
  | zero =>
    simp only [avoidNat] at h
    have heq : s = s' := UInt32.eq_of_toBitVec_eq (BitVec.eq_of_toNat_eq h)
    subst heq
    exact ReachesAvoiding.refl bwd seedEdge s
  | succ n ih =>
    simp only [avoidNat] at h
    cases hbeq : (s.toNat == 0xFFFFFFFF) with
    | true =>
      rw [hbeq] at h
      simp only [↓reduceIte] at h
      have hff : s'.toNat = seedEdge.toNat := h.symm
      exact False.elim (hne (UInt32.eq_of_toBitVec_eq (BitVec.eq_of_toNat_eq hff)))
    | false =>
      rw [hbeq] at h
      simp only [Bool.false_eq_true, ↓reduceIte] at h
      rw [← bwd_toNat_eq_bwdNat s] at h
      have hrest := ih h
      have hsne : s ≠ seedEdge := by
        intro heq
        subst heq
        simp [seedEdge] at hbeq
      refine ⟨?_, ?_⟩
      · rw [iter_succ]; exact hrest.1
      · intro k hk
        cases k with
        | zero => exact hsne
        | succ k =>
          rw [iter_succ]
          exact hrest.2 k (Nat.lt_of_succ_lt_succ hk)

/-- If `iter f d a = b` and `a` never reaches `target`, then `b` never reaches `target`.
    Allows sharing a single certified cycle across multiple tails that enter it at different points. -/
theorem never_reaches_of_reachable {α : Type} {f : α → α} {target a b : α} {d : Nat}
    (hreach : iter f d a = b) (ha : ∀ n, iter f n a ≠ target) :
    ∀ n, iter f n b ≠ target := by
  intro n
  rw [← hreach, ← iter_add]
  exact ha (d + n)

end Gap8Cert
