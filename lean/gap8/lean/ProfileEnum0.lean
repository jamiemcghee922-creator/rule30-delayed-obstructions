import ProfileEnumCore

set_option autoImplicit false

namespace Gap8Cert

private theorem enum_0_0 : checkU7Range 1024 (UInt32.ofNat 0) = true := by decide +kernel
private theorem enum_0_1 : checkU7Range 1024 (UInt32.ofNat 1024) = true := by decide +kernel
private theorem enum_0_2 : checkU7Range 1024 (UInt32.ofNat 2048) = true := by decide +kernel
private theorem enum_0_3 : checkU7Range 1024 (UInt32.ofNat 3072) = true := by decide +kernel
private theorem enum_0_4 : checkU7Range 1024 (UInt32.ofNat 4096) = true := by decide +kernel
private theorem enum_0_5 : checkU7Range 1024 (UInt32.ofNat 5120) = true := by decide +kernel
private theorem enum_0_6 : checkU7Range 1024 (UInt32.ofNat 6144) = true := by decide +kernel
private theorem enum_0_7 : checkU7Range 1024 (UInt32.ofNat 7168) = true := by decide +kernel
private theorem enum_0_8 : checkU7Range 1024 (UInt32.ofNat 8192) = true := by decide +kernel
private theorem enum_0_9 : checkU7Range 1024 (UInt32.ofNat 9216) = true := by decide +kernel
private theorem enum_0_10 : checkU7Range 1024 (UInt32.ofNat 10240) = true := by decide +kernel
private theorem enum_0_11 : checkU7Range 1024 (UInt32.ofNat 11264) = true := by decide +kernel
private theorem enum_0_12 : checkU7Range 1024 (UInt32.ofNat 12288) = true := by decide +kernel
private theorem enum_0_13 : checkU7Range 1024 (UInt32.ofNat 13312) = true := by decide +kernel
private theorem enum_0_14 : checkU7Range 1024 (UInt32.ofNat 14336) = true := by decide +kernel
private theorem enum_0_15 : checkU7Range 1024 (UInt32.ofNat 15360) = true := by decide +kernel

theorem checkU7_part0 (u : Nat) (hlo : 0 ≤ u) (hhi : u < 16384) :
    (bwd7 (UInt32.ofNat u) &&& 0xFFFF) = 0 → isCanonRot (bwd7 (UInt32.ofNat u)) = true := by
  by_cases hc0 : u < 1024
  · have h := checkU7Range_sound 1024 0 (by omega) enum_0_0 (u - 0) (by omega)
    rwa [show 0 + (u - 0) = u by omega] at h
  by_cases hc1 : u < 2048
  · have h := checkU7Range_sound 1024 1024 (by omega) enum_0_1 (u - 1024) (by omega)
    rwa [show 1024 + (u - 1024) = u by omega] at h
  by_cases hc2 : u < 3072
  · have h := checkU7Range_sound 1024 2048 (by omega) enum_0_2 (u - 2048) (by omega)
    rwa [show 2048 + (u - 2048) = u by omega] at h
  by_cases hc3 : u < 4096
  · have h := checkU7Range_sound 1024 3072 (by omega) enum_0_3 (u - 3072) (by omega)
    rwa [show 3072 + (u - 3072) = u by omega] at h
  by_cases hc4 : u < 5120
  · have h := checkU7Range_sound 1024 4096 (by omega) enum_0_4 (u - 4096) (by omega)
    rwa [show 4096 + (u - 4096) = u by omega] at h
  by_cases hc5 : u < 6144
  · have h := checkU7Range_sound 1024 5120 (by omega) enum_0_5 (u - 5120) (by omega)
    rwa [show 5120 + (u - 5120) = u by omega] at h
  by_cases hc6 : u < 7168
  · have h := checkU7Range_sound 1024 6144 (by omega) enum_0_6 (u - 6144) (by omega)
    rwa [show 6144 + (u - 6144) = u by omega] at h
  by_cases hc7 : u < 8192
  · have h := checkU7Range_sound 1024 7168 (by omega) enum_0_7 (u - 7168) (by omega)
    rwa [show 7168 + (u - 7168) = u by omega] at h
  by_cases hc8 : u < 9216
  · have h := checkU7Range_sound 1024 8192 (by omega) enum_0_8 (u - 8192) (by omega)
    rwa [show 8192 + (u - 8192) = u by omega] at h
  by_cases hc9 : u < 10240
  · have h := checkU7Range_sound 1024 9216 (by omega) enum_0_9 (u - 9216) (by omega)
    rwa [show 9216 + (u - 9216) = u by omega] at h
  by_cases hc10 : u < 11264
  · have h := checkU7Range_sound 1024 10240 (by omega) enum_0_10 (u - 10240) (by omega)
    rwa [show 10240 + (u - 10240) = u by omega] at h
  by_cases hc11 : u < 12288
  · have h := checkU7Range_sound 1024 11264 (by omega) enum_0_11 (u - 11264) (by omega)
    rwa [show 11264 + (u - 11264) = u by omega] at h
  by_cases hc12 : u < 13312
  · have h := checkU7Range_sound 1024 12288 (by omega) enum_0_12 (u - 12288) (by omega)
    rwa [show 12288 + (u - 12288) = u by omega] at h
  by_cases hc13 : u < 14336
  · have h := checkU7Range_sound 1024 13312 (by omega) enum_0_13 (u - 13312) (by omega)
    rwa [show 13312 + (u - 13312) = u by omega] at h
  by_cases hc14 : u < 15360
  · have h := checkU7Range_sound 1024 14336 (by omega) enum_0_14 (u - 14336) (by omega)
    rwa [show 14336 + (u - 14336) = u by omega] at h
  have h := checkU7Range_sound 1024 15360 (by omega) enum_0_15 (u - 15360) (by omega)
  rwa [show 15360 + (u - 15360) = u by omega] at h

end Gap8Cert
