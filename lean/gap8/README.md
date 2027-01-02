# Lean files for Section 4.8

These are the Lean 4.35.0 sources (no Mathlib) for `Gap8Cert.no_gap8_evWhite_period16` in `lean/Gap8Main.lean`. They use Rule30PrizeKit at commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814`. The kit is not redistributed here.

From this directory:

```
git clone https://github.com/WolframInstitute/Rule30PrizeKit /tmp/Rule30PrizeKit
git -C /tmp/Rule30PrizeKit checkout --detach 092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814
bash scripts/prepare_kit.sh /tmp/Rule30PrizeKit
python3 scripts/build_all.py --clean --workers 4
```

The original recorded clean build took about 24 minutes and reached about 3.6 GiB of memory. Its log, including the `#print axioms` output, is in `logs/build_clean.log`. The build script uses Linux features (CPU affinity and /proc).

## Conditional lemma on settled white runs

`lean/FrontBoundWhiteRunSum.lean` contains the conditional lemma `frontBound_le_whiteRunSum`. It assumes a bound on every settled cyclic white run of every left diagonal that is not eventually white. Unconditionally, the instance `g j = 2 ^ j - 1` gives only `frontBound k ≤ 2 ^ k`. It builds separately, after the kit is prepared:

```
bash scripts/build_white_run_sum.sh
```

Its build log and axioms are in `logs/build_white_run_sum.log`. The full build `scripts/build_all.py` does not need to compile this file; this separate script does.

`SHA256SUMS` covers these files. The gap-8 Lean sources and the build script are unchanged copies.
