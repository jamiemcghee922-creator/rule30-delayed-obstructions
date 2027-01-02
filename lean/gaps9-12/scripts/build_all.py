#!/usr/bin/env python3
"""Clean, guarded build script for Rule 30 gaps 9-12 Lean 4 certification."""
import argparse, os, re, shutil, subprocess, sys, time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GUARDED = ROOT / "scripts" / "guarded_lean.py"
KIT_MODS = [
    "Rule30Jen",
    "Rule30Prize",
    "Rule30Diagonals",
    "Rule30FrontLaw",
    "Rule30LeftReset",
    "Rule30LeftUnbounded",
]
PROJ_MODS = [
    "TailWalk",
    "PeriodLemma",
    "RankCert",
    "CertGaps9To12",
    "Gaps9To12Main",
]
CHECKS = [
    "AxiomCheckTailWalk",
    "AxiomCheckMain",
]

def clean():
    for d in [ROOT / "kit" / "oleans", ROOT / "lean"]:
        if not d.exists():
            continue
        for ext in ("*.olean", "*.olean.private", "*.olean.server", "*.ir", "*.ir.sig"):
            for p in d.rglob(ext):
                p.unlink()
    (ROOT / "kit" / "oleans" / "Ruliology" / "CellularAutomata").mkdir(parents=True, exist_ok=True)
    (ROOT / "logs").mkdir(parents=True, exist_ok=True)

def run_step(cwd: Path, lean_path: str, log_name: str, lean_args: list[str], timeout_s: int, max_rss_mib: int):
    cmd = [
        sys.executable, str(GUARDED),
        "--lean-path", lean_path,
        "--timeout", str(timeout_s),
        "--max-rss-mib", str(max_rss_mib),
        "--log", str(ROOT / "logs" / log_name),
        "--",
    ] + lean_args
    rc = subprocess.run(cmd, cwd=str(cwd)).returncode
    if rc != 0:
        sys.exit(rc)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--clean", action="store_true", help="Delete all .olean/.ir/.sig artifacts (including kit) before building")
    ap.add_argument("--timeout", type=int, default=300)
    ap.add_argument("--max-rss-mib", type=int, default=6144)
    args = ap.parse_args()

    t_start = time.monotonic()
    if args.clean:
        clean()

    kit_dir = ROOT / "kit"
    kit_lp = str(kit_dir / "oleans")
    for m in KIT_MODS:
        run_step(
            kit_dir, kit_lp, f"kit_{m}.log",
            ["-DwarningAsError=true", "-o", f"oleans/Ruliology/CellularAutomata/{m}.olean", f"Ruliology/CellularAutomata/{m}.lean"],
            args.timeout, args.max_rss_mib,
        )

    lean_dir = ROOT / "lean"
    proj_lp = f"{kit_lp}:{lean_dir}"
    for m in PROJ_MODS:
        run_step(
            lean_dir, proj_lp, f"{m}.log",
            ["-DwarningAsError=true", "-o", f"{m}.olean", f"{m}.lean"],
            args.timeout, args.max_rss_mib,
        )

    for c in CHECKS:
        run_step(
            lean_dir, proj_lp, f"{c}.log",
            ["-DwarningAsError=true", f"{c}.lean"],
            args.timeout, args.max_rss_mib,
        )

    total_wall = time.monotonic() - t_start
    # Parse all logs for exact per-step sum and peak RSS
    sum_wall = 0.0
    max_rss = 0.0
    for name in [f"kit_{m}.log" for m in KIT_MODS] + [f"{m}.log" for m in PROJ_MODS] + [f"{c}.log" for c in CHECKS]:
        txt = (ROOT / "logs" / name).read_text()
        w = float(re.search(r"wall_s: ([0-9.]+)", txt).group(1))
        r = float(re.search(r"peak_rss_mib: ([0-9.]+)", txt).group(1))
        sum_wall += w
        if r > max_rss:
            max_rss = r
    print(f"=== CLEAN BUILD COMPLETE ===")
    print(f"total_wall_s: {total_wall:.3f} (sum_step_wall_s: {sum_wall:.3f})")
    print(f"peak_rss_mib: {max_rss:.2f}")

if __name__ == "__main__":
    main()
