import ProfileEnumCore

set_option autoImplicit false

namespace Gap8Cert

private theorem enum_3_0 : checkU7Range 1024 (UInt32.ofNat 49152) = true := by decide +kernel
private theorem enum_3_1 : checkU7Range 1024 (UInt32.ofNat 50176) = true := by decide +kernel
private theorem enum_3_2 : checkU7Range 1024 (UInt32.ofNat 51200) = true := by decide +kernel
private theorem enum_3_3 : checkU7Range 1024 (UInt32.ofNat 52224) = true := by decide +kernel
private theorem enum_3_4 : checkU7Range 1024 (UInt32.ofNat 53248) = true := by decide +kernel
private theorem enum_3_5 : checkU7Range 1024 (UInt32.ofNat 54272) = true := by decide +kernel
private theorem enum_3_6 : checkU7Range 1024 (UInt32.ofNat 55296) = true := by decide +kernel
private theorem enum_3_7 : checkU7Range 1024 (UInt32.ofNat 56320) = true := by decide +kernel
private theorem enum_3_8 : checkU7Range 1024 (UInt32.ofNat 57344) = true := by decide +kernel
private theorem enum_3_9 : checkU7Range 1024 (UInt32.ofNat 58368) = true := by decide +kernel
private theorem enum_3_10 : checkU7Range 1024 (UInt32.ofNat 59392) = true := by decide +kernel
private theorem enum_3_11 : checkU7Range 1024 (UInt32.ofNat 60416) = true := by decide +kernel
private theorem enum_3_12 : checkU7Range 1024 (UInt32.ofNat 61440) = true := by decide +kernel
private theorem enum_3_13 : checkU7Range 1024 (UInt32.ofNat 62464) = true := by decide +kernel
private theorem enum_3_14 : checkU7Range 1024 (UInt32.ofNat 63488) = true := by decide +kernel
private theorem enum_3_15 : checkU7Range 1024 (UInt32.ofNat 64512) = true := by decide +kernel

theorem checkU7_part3 (u : Nat) (hlo : 49152 ≤ u) (hhi : u < 65536) :
    (bwd7 (UInt32.ofNat u) &&& 0xFFFF) = 0 → isCanonRot (bwd7 (UInt32.ofNat u)) = true := by
  by_cases hc0 : u < 50176
  · have h := checkU7Range_sound 1024 49152 (by omega) enum_3_0 (u - 49152) (by omega)
    rwa [show 49152 + (u - 49152) = u by omega] at h
  by_cases hc1 : u < 51200
  · have h := checkU7Range_sound 1024 50176 (by omega) enum_3_1 (u - 50176) (by omega)
    rwa [show 50176 + (u - 50176) = u by omega] at h
  by_cases hc2 : u < 52224
  · have h := checkU7Range_sound 1024 51200 (by omega) enum_3_2 (u - 51200) (by omega)
    rwa [show 51200 + (u - 51200) = u by omega] at h
  by_cases hc3 : u < 53248
  · have h := checkU7Range_sound 1024 52224 (by omega) enum_3_3 (u - 52224) (by omega)
    rwa [show 52224 + (u - 52224) = u by omega] at h
  by_cases hc4 : u < 54272
  · have h := checkU7Range_sound 1024 53248 (by omega) enum_3_4 (u - 53248) (by omega)
    rwa [show 53248 + (u - 53248) = u by omega] at h
  by_cases hc5 : u < 55296
  · have h := checkU7Range_sound 1024 54272 (by omega) enum_3_5 (u - 54272) (by omega)
    rwa [show 54272 + (u - 54272) = u by omega] at h
  by_cases hc6 : u < 56320
  · have h := checkU7Range_sound 1024 55296 (by omega) enum_3_6 (u - 55296) (by omega)
    rwa [show 55296 + (u - 55296) = u by omega] at h
  by_cases hc7 : u < 57344
  · have h := checkU7Range_sound 1024 56320 (by omega) enum_3_7 (u - 56320) (by omega)
    rwa [show 56320 + (u - 56320) = u by omega] at h
  by_cases hc8 : u < 58368
  · have h := checkU7Range_sound 1024 57344 (by omega) enum_3_8 (u - 57344) (by omega)
    rwa [show 57344 + (u - 57344) = u by omega] at h
  by_cases hc9 : u < 59392
  · have h := checkU7Range_sound 1024 58368 (by omega) enum_3_9 (u - 58368) (by omega)
    rwa [show 58368 + (u - 58368) = u by omega] at h
  by_cases hc10 : u < 60416
  · have h := checkU7Range_sound 1024 59392 (by omega) enum_3_10 (u - 59392) (by omega)
    rwa [show 59392 + (u - 59392) = u by omega] at h
  by_cases hc11 : u < 61440
  · have h := checkU7Range_sound 1024 60416 (by omega) enum_3_11 (u - 60416) (by omega)
    rwa [show 60416 + (u - 60416) = u by omega] at h
  by_cases hc12 : u < 62464
  · have h := checkU7Range_sound 1024 61440 (by omega) enum_3_12 (u - 61440) (by omega)
    rwa [show 61440 + (u - 61440) = u by omega] at h
  by_cases hc13 : u < 63488
  · have h := checkU7Range_sound 1024 62464 (by omega) enum_3_13 (u - 62464) (by omega)
    rwa [show 62464 + (u - 62464) = u by omega] at h
  by_cases hc14 : u < 64512
  · have h := checkU7Range_sound 1024 63488 (by omega) enum_3_14 (u - 63488) (by omega)
    rwa [show 63488 + (u - 63488) = u by omega] at h
  have h := checkU7Range_sound 1024 64512 (by omega) enum_3_15 (u - 64512) (by omega)
  rwa [show 64512 + (u - 64512) = u by omega] at h

end Gap8Cert
