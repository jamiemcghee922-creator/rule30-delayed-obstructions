import ProfileEnumCore

set_option autoImplicit false

namespace Gap8Cert

private theorem enum_1_0 : checkU7Range 1024 (UInt32.ofNat 16384) = true := by decide +kernel
private theorem enum_1_1 : checkU7Range 1024 (UInt32.ofNat 17408) = true := by decide +kernel
private theorem enum_1_2 : checkU7Range 1024 (UInt32.ofNat 18432) = true := by decide +kernel
private theorem enum_1_3 : checkU7Range 1024 (UInt32.ofNat 19456) = true := by decide +kernel
private theorem enum_1_4 : checkU7Range 1024 (UInt32.ofNat 20480) = true := by decide +kernel
private theorem enum_1_5 : checkU7Range 1024 (UInt32.ofNat 21504) = true := by decide +kernel
private theorem enum_1_6 : checkU7Range 1024 (UInt32.ofNat 22528) = true := by decide +kernel
private theorem enum_1_7 : checkU7Range 1024 (UInt32.ofNat 23552) = true := by decide +kernel
private theorem enum_1_8 : checkU7Range 1024 (UInt32.ofNat 24576) = true := by decide +kernel
private theorem enum_1_9 : checkU7Range 1024 (UInt32.ofNat 25600) = true := by decide +kernel
private theorem enum_1_10 : checkU7Range 1024 (UInt32.ofNat 26624) = true := by decide +kernel
private theorem enum_1_11 : checkU7Range 1024 (UInt32.ofNat 27648) = true := by decide +kernel
private theorem enum_1_12 : checkU7Range 1024 (UInt32.ofNat 28672) = true := by decide +kernel
private theorem enum_1_13 : checkU7Range 1024 (UInt32.ofNat 29696) = true := by decide +kernel
private theorem enum_1_14 : checkU7Range 1024 (UInt32.ofNat 30720) = true := by decide +kernel
private theorem enum_1_15 : checkU7Range 1024 (UInt32.ofNat 31744) = true := by decide +kernel

theorem checkU7_part1 (u : Nat) (hlo : 16384 ≤ u) (hhi : u < 32768) :
    (bwd7 (UInt32.ofNat u) &&& 0xFFFF) = 0 → isCanonRot (bwd7 (UInt32.ofNat u)) = true := by
  by_cases hc0 : u < 17408
  · have h := checkU7Range_sound 1024 16384 (by omega) enum_1_0 (u - 16384) (by omega)
    rwa [show 16384 + (u - 16384) = u by omega] at h
  by_cases hc1 : u < 18432
  · have h := checkU7Range_sound 1024 17408 (by omega) enum_1_1 (u - 17408) (by omega)
    rwa [show 17408 + (u - 17408) = u by omega] at h
  by_cases hc2 : u < 19456
  · have h := checkU7Range_sound 1024 18432 (by omega) enum_1_2 (u - 18432) (by omega)
    rwa [show 18432 + (u - 18432) = u by omega] at h
  by_cases hc3 : u < 20480
  · have h := checkU7Range_sound 1024 19456 (by omega) enum_1_3 (u - 19456) (by omega)
    rwa [show 19456 + (u - 19456) = u by omega] at h
  by_cases hc4 : u < 21504
  · have h := checkU7Range_sound 1024 20480 (by omega) enum_1_4 (u - 20480) (by omega)
    rwa [show 20480 + (u - 20480) = u by omega] at h
  by_cases hc5 : u < 22528
  · have h := checkU7Range_sound 1024 21504 (by omega) enum_1_5 (u - 21504) (by omega)
    rwa [show 21504 + (u - 21504) = u by omega] at h
  by_cases hc6 : u < 23552
  · have h := checkU7Range_sound 1024 22528 (by omega) enum_1_6 (u - 22528) (by omega)
    rwa [show 22528 + (u - 22528) = u by omega] at h
  by_cases hc7 : u < 24576
  · have h := checkU7Range_sound 1024 23552 (by omega) enum_1_7 (u - 23552) (by omega)
    rwa [show 23552 + (u - 23552) = u by omega] at h
  by_cases hc8 : u < 25600
  · have h := checkU7Range_sound 1024 24576 (by omega) enum_1_8 (u - 24576) (by omega)
    rwa [show 24576 + (u - 24576) = u by omega] at h
  by_cases hc9 : u < 26624
  · have h := checkU7Range_sound 1024 25600 (by omega) enum_1_9 (u - 25600) (by omega)
    rwa [show 25600 + (u - 25600) = u by omega] at h
  by_cases hc10 : u < 27648
  · have h := checkU7Range_sound 1024 26624 (by omega) enum_1_10 (u - 26624) (by omega)
    rwa [show 26624 + (u - 26624) = u by omega] at h
  by_cases hc11 : u < 28672
  · have h := checkU7Range_sound 1024 27648 (by omega) enum_1_11 (u - 27648) (by omega)
    rwa [show 27648 + (u - 27648) = u by omega] at h
  by_cases hc12 : u < 29696
  · have h := checkU7Range_sound 1024 28672 (by omega) enum_1_12 (u - 28672) (by omega)
    rwa [show 28672 + (u - 28672) = u by omega] at h
  by_cases hc13 : u < 30720
  · have h := checkU7Range_sound 1024 29696 (by omega) enum_1_13 (u - 29696) (by omega)
    rwa [show 29696 + (u - 29696) = u by omega] at h
  by_cases hc14 : u < 31744
  · have h := checkU7Range_sound 1024 30720 (by omega) enum_1_14 (u - 30720) (by omega)
    rwa [show 30720 + (u - 30720) = u by omega] at h
  have h := checkU7Range_sound 1024 31744 (by omega) enum_1_15 (u - 31744) (by omega)
  rwa [show 31744 + (u - 31744) = u by omega] at h

end Gap8Cert
