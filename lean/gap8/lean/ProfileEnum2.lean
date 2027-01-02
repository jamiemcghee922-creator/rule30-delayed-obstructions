import ProfileEnumCore

set_option autoImplicit false

namespace Gap8Cert

private theorem enum_2_0 : checkU7Range 1024 (UInt32.ofNat 32768) = true := by decide +kernel
private theorem enum_2_1 : checkU7Range 1024 (UInt32.ofNat 33792) = true := by decide +kernel
private theorem enum_2_2 : checkU7Range 1024 (UInt32.ofNat 34816) = true := by decide +kernel
private theorem enum_2_3 : checkU7Range 1024 (UInt32.ofNat 35840) = true := by decide +kernel
private theorem enum_2_4 : checkU7Range 1024 (UInt32.ofNat 36864) = true := by decide +kernel
private theorem enum_2_5 : checkU7Range 1024 (UInt32.ofNat 37888) = true := by decide +kernel
private theorem enum_2_6 : checkU7Range 1024 (UInt32.ofNat 38912) = true := by decide +kernel
private theorem enum_2_7 : checkU7Range 1024 (UInt32.ofNat 39936) = true := by decide +kernel
private theorem enum_2_8 : checkU7Range 1024 (UInt32.ofNat 40960) = true := by decide +kernel
private theorem enum_2_9 : checkU7Range 1024 (UInt32.ofNat 41984) = true := by decide +kernel
private theorem enum_2_10 : checkU7Range 1024 (UInt32.ofNat 43008) = true := by decide +kernel
private theorem enum_2_11 : checkU7Range 1024 (UInt32.ofNat 44032) = true := by decide +kernel
private theorem enum_2_12 : checkU7Range 1024 (UInt32.ofNat 45056) = true := by decide +kernel
private theorem enum_2_13 : checkU7Range 1024 (UInt32.ofNat 46080) = true := by decide +kernel
private theorem enum_2_14 : checkU7Range 1024 (UInt32.ofNat 47104) = true := by decide +kernel
private theorem enum_2_15 : checkU7Range 1024 (UInt32.ofNat 48128) = true := by decide +kernel

theorem checkU7_part2 (u : Nat) (hlo : 32768 ≤ u) (hhi : u < 49152) :
    (bwd7 (UInt32.ofNat u) &&& 0xFFFF) = 0 → isCanonRot (bwd7 (UInt32.ofNat u)) = true := by
  by_cases hc0 : u < 33792
  · have h := checkU7Range_sound 1024 32768 (by omega) enum_2_0 (u - 32768) (by omega)
    rwa [show 32768 + (u - 32768) = u by omega] at h
  by_cases hc1 : u < 34816
  · have h := checkU7Range_sound 1024 33792 (by omega) enum_2_1 (u - 33792) (by omega)
    rwa [show 33792 + (u - 33792) = u by omega] at h
  by_cases hc2 : u < 35840
  · have h := checkU7Range_sound 1024 34816 (by omega) enum_2_2 (u - 34816) (by omega)
    rwa [show 34816 + (u - 34816) = u by omega] at h
  by_cases hc3 : u < 36864
  · have h := checkU7Range_sound 1024 35840 (by omega) enum_2_3 (u - 35840) (by omega)
    rwa [show 35840 + (u - 35840) = u by omega] at h
  by_cases hc4 : u < 37888
  · have h := checkU7Range_sound 1024 36864 (by omega) enum_2_4 (u - 36864) (by omega)
    rwa [show 36864 + (u - 36864) = u by omega] at h
  by_cases hc5 : u < 38912
  · have h := checkU7Range_sound 1024 37888 (by omega) enum_2_5 (u - 37888) (by omega)
    rwa [show 37888 + (u - 37888) = u by omega] at h
  by_cases hc6 : u < 39936
  · have h := checkU7Range_sound 1024 38912 (by omega) enum_2_6 (u - 38912) (by omega)
    rwa [show 38912 + (u - 38912) = u by omega] at h
  by_cases hc7 : u < 40960
  · have h := checkU7Range_sound 1024 39936 (by omega) enum_2_7 (u - 39936) (by omega)
    rwa [show 39936 + (u - 39936) = u by omega] at h
  by_cases hc8 : u < 41984
  · have h := checkU7Range_sound 1024 40960 (by omega) enum_2_8 (u - 40960) (by omega)
    rwa [show 40960 + (u - 40960) = u by omega] at h
  by_cases hc9 : u < 43008
  · have h := checkU7Range_sound 1024 41984 (by omega) enum_2_9 (u - 41984) (by omega)
    rwa [show 41984 + (u - 41984) = u by omega] at h
  by_cases hc10 : u < 44032
  · have h := checkU7Range_sound 1024 43008 (by omega) enum_2_10 (u - 43008) (by omega)
    rwa [show 43008 + (u - 43008) = u by omega] at h
  by_cases hc11 : u < 45056
  · have h := checkU7Range_sound 1024 44032 (by omega) enum_2_11 (u - 44032) (by omega)
    rwa [show 44032 + (u - 44032) = u by omega] at h
  by_cases hc12 : u < 46080
  · have h := checkU7Range_sound 1024 45056 (by omega) enum_2_12 (u - 45056) (by omega)
    rwa [show 45056 + (u - 45056) = u by omega] at h
  by_cases hc13 : u < 47104
  · have h := checkU7Range_sound 1024 46080 (by omega) enum_2_13 (u - 46080) (by omega)
    rwa [show 46080 + (u - 46080) = u by omega] at h
  by_cases hc14 : u < 48128
  · have h := checkU7Range_sound 1024 47104 (by omega) enum_2_14 (u - 47104) (by omega)
    rwa [show 47104 + (u - 47104) = u by omega] at h
  have h := checkU7Range_sound 1024 48128 (by omega) enum_2_15 (u - 48128) (by omega)
  rwa [show 48128 + (u - 48128) = u by omega] at h

end Gap8Cert
