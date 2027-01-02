import TailWalk
import RankCert

/-!
# CertGaps9To12: Kernel-checked rank & pruning certificates for gaps 9, 10, 11, and 12

Every finite check (`checkDead`, `checkRank`, `checkCycles`) is verified directly by
Lean's kernel via `decide +kernel`. Pure `Nat` only. No C output is trusted.
-/

set_option autoImplicit false

namespace Gaps9To12

def boolAt (xs : List Bool) (i : Nat) : Bool := xs.getD i false
def natAt (xs : List Nat) (i : Nat) : Nat := xs.getD i 0

/-! ## Gap 9 (16 states, 0 dead, 3 white-tail cycles: {0}, {5, 10}, {15}) -/

def cert9 : GraphCert where
  N       := 16
  dead    := fun _ => false
  delta   := fun _ => 0
  rank    := natAt  [0, 3, 5, 4, 1, 0, 2, 2, 2, 4, 0, 1, 3, 3, 3, 0]
  inCyc   := boolAt [true, false, false, false, false, true, false, false, false, false, true, false, false, false, false, true]
  cycNext := natAt  [0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 5, 0, 0, 0, 0, 15]
  cycPer  := natAt  [1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 0, 0, 1]
  isWhite := boolAt [true, false, false, false, false, true, false, false, false, false, true, false, false, false, false, true]

theorem cert9_dead   : checkDead (isEdgeBool 9) cert9 = true := by decide +kernel
theorem cert9_rank   : checkRank (isEdgeBool 9) cert9 = true := by decide +kernel
theorem cert9_cycles : checkCycles (readout 9) cert9 = true := by decide +kernel

/-! ## Gap 10 (16 states, 9 dead over 7 rounds, 3 white-tail cycles: {0}, {5, 10}, {15}) -/

def cert10 : GraphCert where
  N       := 16
  dead    := boolAt [false, true, true, true, false, false, true, true, false, true, false, false, true, true, true, false]
  delta   := natAt  [0, 1, 7, 2, 0, 0, 3, 3, 0, 6, 0, 0, 5, 5, 4, 0]
  rank    := natAt  [0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0, 1, 0, 0, 0, 0]
  inCyc   := boolAt [true, false, false, false, false, true, false, false, false, false, true, false, false, false, false, true]
  cycNext := natAt  [0, 0, 0, 0, 0, 10, 0, 0, 0, 0, 5, 0, 0, 0, 0, 15]
  cycPer  := natAt  [1, 0, 0, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 0, 0, 1]
  isWhite := boolAt [true, false, false, false, false, true, false, false, false, false, true, false, false, false, false, true]

theorem cert10_dead   : checkDead (isEdgeBool 10) cert10 = true := by decide +kernel
theorem cert10_rank   : checkRank (isEdgeBool 10) cert10 = true := by decide +kernel
theorem cert10_cycles : checkCycles (readout 10) cert10 = true := by decide +kernel

/-! ## Gap 11 (32 states, 0 dead, 3 white-tail cycles + 1 period-11 ether) -/

def cert11 : GraphCert where
  N       := 32
  dead    := fun _ => false
  delta   := fun _ => 0
  rank    := natAt  [0, 0, 0, 2, 0, 1, 1, 0, 2, 0, 0, 1, 2, 2, 4, 0,
                     0, 1, 4, 0, 1, 0, 3, 3, 0, 3, 2, 2, 0, 1, 0, 0]
  inCyc   := boolAt [true, true, true, false, true, false, false, true,
                     false, true, true, false, false, false, false, true,
                     true, false, false, true, false, true, false, false,
                     true, false, false, false, true, false, true, true]
  cycNext := natAt  [0, 16, 1, 0, 2, 0, 0, 19, 0, 4, 21, 0, 0, 0, 0, 7,
                     24, 0, 0, 9, 0, 10, 0, 0, 28, 0, 0, 0, 30, 0, 15, 31]
  cycPer  := natAt  [1, 11, 11, 0, 11, 0, 0, 11, 0, 11, 2, 0, 0, 0, 0, 11,
                     11, 0, 0, 11, 0, 2, 0, 0, 11, 0, 0, 0, 11, 0, 11, 1]
  isWhite := boolAt [true, false, false, false, false, false, false, false,
                     false, false, true, false, false, false, false, false,
                     false, false, false, false, false, true, false, false,
                     false, false, false, false, false, false, false, true]

theorem cert11_dead   : checkDead (isEdgeBool 11) cert11 = true := by decide +kernel
theorem cert11_rank   : checkRank (isEdgeBool 11) cert11 = true := by decide +kernel
theorem cert11_cycles : checkCycles (readout 11) cert11 = true := by decide +kernel

/-! ## Gap 12 (32 states, 12 dead over 3 rounds, 3 white-tail cycles + 1 period-3 ether)
    Cycle exits `0 -> 16` (rank 4 -> 3) and `21 -> 26` (rank 2 -> 1) strictly decrease rank. -/

def cert12 : GraphCert where
  N       := 32
  dead    := boolAt [false, false, false, false, true, true, true, true,
                     false, true, false, false, false, false, true, false,
                     false, false, true, true, false, false, false, false,
                     false, true, false, false, true, true, true, false]
  delta   := natAt  [0, 0, 0, 0, 1, 1, 1, 1, 0, 2, 0, 0, 0, 0, 1, 0,
                     0, 0, 3, 3, 0, 0, 0, 0, 0, 1, 0, 0, 1, 1, 1, 0]
  rank    := natAt  [4, 4, 4, 5, 0, 0, 0, 0, 4, 0, 2, 3, 1, 0, 0, 2,
                     3, 3, 0, 0, 3, 2, 0, 1, 2, 0, 1, 0, 0, 0, 0, 0]
  inCyc   := boolAt [true, false, false, false, false, false, false, false,
                     false, false, true, false, false, true, false, false,
                     false, false, false, false, false, true, true, false,
                     false, false, false, true, false, false, false, true]
  cycNext := natAt  [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 0, 0, 22, 0, 0,
                     0, 0, 0, 0, 0, 10, 27, 0, 0, 0, 0, 13, 0, 0, 0, 31]
  cycPer  := natAt  [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 3, 0, 0,
                     0, 0, 0, 0, 0, 2, 3, 0, 0, 0, 0, 3, 0, 0, 0, 1]
  isWhite := boolAt [true, false, false, false, false, false, false, false,
                     false, false, true, false, false, false, false, false,
                     false, false, false, false, false, true, false, false,
                     false, false, false, false, false, false, false, true]

theorem cert12_dead   : checkDead (isEdgeBool 12) cert12 = true := by decide +kernel
theorem cert12_rank   : checkRank (isEdgeBool 12) cert12 = true := by decide +kernel
theorem cert12_cycles : checkCycles (readout 12) cert12 = true := by decide +kernel

end Gaps9To12
