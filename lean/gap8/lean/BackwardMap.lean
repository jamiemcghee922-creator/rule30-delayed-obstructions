import CycleCert

/-!
# BackwardMap: Packed 32-bit period-16 backward map and rotation equivariance

Matches `decide.c` and `verify.c` bit-for-bit:
- State `s : UInt32` packs `a = s &&& 0xFFFF` (low 16 bits, `D_m`)
  and `b = s >>> 16` (high 16 bits, `D_{m+1}`).
- Bit `t` (`0 ≤ t < 16`) of `a` is `D_m(t)`, and bit `t` of `b` is `D_{m+1}(t)`.
- Backward step: `c(t) = b((t + 1) mod 16) xor (a(t) || b(t))`, returning `c ||| (a <<< 16)`.
- Seed-edge state: `seedEdge = 0xFFFFFFFF`.
-/

set_option autoImplicit false

namespace Gap8Cert

/-- 1-step cyclic left shift on a 16-bit word stored in the low 16 bits of a `UInt32`. -/
@[inline] def rotl16_1 (x : UInt32) : UInt32 :=
  ((x <<< 1) ||| (x >>> 15)) &&& 0xFFFF

/-- 1-step cyclic right shift on a 16-bit word stored in the low 16 bits of a `UInt32`. -/
@[inline] def rotr16_1 (x : UInt32) : UInt32 :=
  ((x >>> 1) ||| ((x &&& 1) <<< 15)) &&& 0xFFFF

/-- Backward map `B` on packed 32-bit period-16 pair-tail states.
    Bit `t` of `c` is `b((t+1) mod 16) xor (a(t) or b(t))`. -/
@[inline] def bwd (s : UInt32) : UInt32 :=
  let a := s &&& 0xFFFF
  let b := s >>> 16
  let bshift := ((b >>> 1) ||| ((b &&& 1) <<< 15)) &&& 0xFFFF
  let c := (bshift ^^^ (a ||| b)) &&& 0xFFFF
  c ||| (a <<< 16)

/-- 1-step time rotation of both 16-bit halves of a packed 32-bit state.
    Matches `rotstate(s, 1)` in `decide.c`. -/
@[inline] def rot1 (s : UInt32) : UInt32 :=
  let a := s &&& 0xFFFF
  let b := s >>> 16
  rotl16_1 a ||| (rotl16_1 b <<< 16)

/-- Inverse 1-step time rotation of both 16-bit halves. -/
@[inline] def unrot1 (s : UInt32) : UInt32 :=
  let a := s &&& 0xFFFF
  let b := s >>> 16
  rotr16_1 a ||| (rotr16_1 b <<< 16)

/-- `r`-step time rotation of a packed 32-bit state. -/
def rot (r : Nat) (s : UInt32) : UInt32 := iter rot1 r s

/-- The single-seed edge tail state `(D_0, D_1) = (all 1, all 1)`. -/
def seedEdge : UInt32 := 0xFFFFFFFF

theorem rot1_seedEdge : rot1 seedEdge = seedEdge := by decide +kernel

theorem unrot1_rot1 (s : UInt32) : unrot1 (rot1 s) = s := by
  apply UInt32.eq_of_toBitVec_eq
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  simp only [unrot1, rot1, rotl16_1, rotr16_1,
    UInt32.toBitVec_or, UInt32.toBitVec_and, UInt32.toBitVec_shiftLeft, UInt32.toBitVec_shiftRight,
    BitVec.getLsbD_or, BitVec.getLsbD_and]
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
    simp

theorem rot1_injective : ∀ x y : UInt32, rot1 x = rot1 y → x = y := by
  intro x y h
  have := congrArg unrot1 h
  rwa [unrot1_rot1, unrot1_rot1] at this

theorem bwd_rot1 (s : UInt32) : bwd (rot1 s) = rot1 (bwd s) := by
  apply UInt32.eq_of_toBitVec_eq
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  simp only [bwd, rot1, rotl16_1,
    UInt32.toBitVec_or, UInt32.toBitVec_and, UInt32.toBitVec_xor,
    UInt32.toBitVec_shiftLeft, UInt32.toBitVec_shiftRight,
    BitVec.getLsbD_or, BitVec.getLsbD_and, BitVec.getLsbD_xor]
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
    simp

/-- Rotation symmetry transfer for `bwd` and `seedEdge`. -/
theorem never_reaches_edge_all_rotations {s : UInt32}
    (h : ∀ n, iter bwd n s ≠ seedEdge) :
    ∀ r n, iter bwd n (rot r s) ≠ seedEdge :=
  never_reaches_of_equivariant_iter bwd_rot1 rot1_seedEdge rot1_injective h

end Gap8Cert
