# BUILD: Rule 30 Gaps 9–12 Lean 4 Certification

Lean version: Lean 4.35.0 (`~/.elan/bin/lean`, core only, no Mathlib).
Pinned kit: `WolframInstitute/Rule30PrizeKit` commit `092f5dc2b36e19c230da24ac9d1dd3b5e6ba9814` (6 source files copied into `kit/Ruliology/CellularAutomata/`, verified by SHA-256).

## One-Command Clean Rebuild from Scratch

```bash
cd <build-root>
python3 scripts/build_all.py --clean
```

This deletes every `.olean`, `.olean.private`, `.olean.server`, `.ir`, and `.ir.sig` under both `kit/oleans/` and `lean/`, compiles all 6 pinned kit modules from source, compiles all 5 project modules (`TailWalk`, `PeriodLemma`, `RankCert`, `CertGaps9To12`, `Gaps9To12Main`) with `-DwarningAsError=true`, and runs `AxiomCheckTailWalk.lean` and `AxiomCheckMain.lean`. All steps run pinned to cores `0–3` (`taskset -c 0-3`), with a 300 s timeout and a 6144 MiB RSS cap via `scripts/guarded_lean.py`.

## Audit & Integrity Checks

```bash
cd <build-root>
python3 scripts/verify_audit.py
sha256sum -c SHA256SUMS
```

## Measured Clean-Rebuild Timing (2 Jan 2027, ACST)

- Total wall time: `8.307 s` (sum of Lean step times: `7.860 s`)
- Peak RSS: `545.96 MiB` (under 6 GiB cap)
- Exit code: `0` (all 13 steps `done`)
