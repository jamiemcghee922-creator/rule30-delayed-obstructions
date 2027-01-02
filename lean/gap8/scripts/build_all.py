#!/usr/bin/env python3
"""Guarded, checkpointed, 4-core parallel builder for rule30-gap8-certify.
- Enforces max 4 workers pinned to cores 0-3.
- Monitors combined physical RSS across all active workers; aborts if total > 6 GiB.
- Supports --clean (delete all .olean files first) for clean from-scratch rebuild.
- Logs detailed timings, peak combined RSS, and exit reason to logs/build_all.log.
"""
import argparse, glob, os, signal, subprocess, sys, time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))  # derived from this script's location (scripts/..)
KIT_DIR = os.path.join(ROOT, "kit")
LEAN_DIR = os.path.join(ROOT, "lean")
LOG_DIR = os.path.join(ROOT, "logs")
RSS_CAP_KB = 6 * 1024 * 1024  # 6 GiB combined physical RSS cap

def get_procs_rss_kb(root_pids):
    if not root_pids:
        return 0
    children = {}
    rss = {}
    try:
        for entry in os.listdir("/proc"):
            if not entry.isdigit():
                continue
            pid = int(entry)
            try:
                with open(f"/proc/{pid}/status", "r") as f:
                    ppid = None
                    vmrss = 0
                    for line in f:
                        if line.startswith("PPid:"):
                            ppid = int(line.split()[1])
                        elif line.startswith("VmRSS:"):
                            vmrss = int(line.split()[1])
                    if ppid is not None:
                        children.setdefault(ppid, []).append(pid)
                    rss[pid] = vmrss
            except OSError:
                pass
    except OSError:
        return 0
    total = 0
    seen = set()
    stack = list(root_pids)
    while stack:
        p = stack.pop()
        if p in seen:
            continue
        seen.add(p)
        total += rss.get(p, 0)
        stack.extend(children.get(p, []))
    return total

def run_batch(jobs, max_workers, env, cwd, stage_name, timeout_per_job=900):
    """jobs: list of (label, cmd_list, olean_path_or_None)"""
    t0 = time.monotonic()
    pending = []
    skipped = 0
    for label, cmd, olean in jobs:
        if olean and os.path.exists(olean):
            skipped += 1
            continue
        pending.append((label, cmd, olean))

    active = []  # list of (label, proc, start_time, core_id)
    free_cores = list(range(max_workers))
    peak_comb_rss_kb = 0
    completed = 0
    total_to_run = len(pending)

    def kill_all():
        for _, p, _, _ in active:
            try:
                os.killpg(os.getpgid(p.pid), signal.SIGKILL)
            except OSError:
                pass

    idx = 0
    while idx < len(pending) or active:
        while idx < len(pending) and free_cores:
            core = free_cores.pop(0)
            label, cmd, _ = pending[idx]
            idx += 1
            full_cmd = ["taskset", "-c", str(core)] + cmd
            p = subprocess.Popen(
                full_cmd, cwd=cwd, env=env,
                stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                text=True, start_new_session=True
            )
            active.append((label, p, time.monotonic(), core))

        comb_rss = get_procs_rss_kb([p.pid for _, p, _, _ in active])
        if comb_rss > peak_comb_rss_kb:
            peak_comb_rss_kb = comb_rss
        if comb_rss > RSS_CAP_KB:
            kill_all()
            raise RuntimeError(f"OOM_guard in {stage_name}: combined RSS {comb_rss/1024:.1f} MiB > 6144 MiB")

        still_active = []
        now = time.monotonic()
        for label, p, st, core in active:
            ret = p.poll()
            if ret is None:
                if now - st > timeout_per_job:
                    kill_all()
                    raise RuntimeError(f"timeout in {stage_name}: job {label} exceeded {timeout_per_job}s")
                still_active.append((label, p, st, core))
            else:
                out, err = p.communicate()
                free_cores.append(core)
                free_cores.sort()
                if ret != 0:
                    kill_all()
                    raise RuntimeError(f"error({ret}) in {stage_name} job {label}:\nSTDOUT:\n{out}\nSTDERR:\n{err}")
                completed += 1
                if total_to_run >= 8 and (completed % 8 == 0 or completed == total_to_run):
                    print(f"  [{stage_name}] {completed}/{total_to_run} done ({now - t0:.1f}s, peak_rss={peak_comb_rss_kb/1024:.0f} MiB)", flush=True)
        active = still_active
        if active:
            time.sleep(0.1)

    dt = time.monotonic() - t0
    print(f"[STAGE {stage_name}] ran={total_to_run} skipped={skipped} wall={dt:.2f}s peak_combined_rss={peak_comb_rss_kb/1024:.1f} MiB", flush=True)
    return dt, peak_comb_rss_kb

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--clean", action="store_true", help="Delete all .olean/.ir/.sig files before building")
    ap.add_argument("--workers", type=int, default=4)
    args = ap.parse_args()

    os.makedirs(LOG_DIR, exist_ok=True)
    env = os.environ.copy()
    env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + env.get("PATH", "")

    if args.clean:
        removed = 0
        for base in [os.path.join(KIT_DIR, "oleans"), LEAN_DIR]:
            for ext in ("*.olean", "*.olean.private", "*.olean.server", "*.ir", "*.ir.sig"):
                for f in glob.glob(os.path.join(base, "**", ext), recursive=True):
                    os.remove(f)
                    removed += 1
        print(f"[CLEAN] Removed {removed} build artifacts.", flush=True)

    t_all = time.monotonic()
    overall_peak_rss = 0
    stages = []

    try:
        # Stage 1: Kit (5 modules, sequential)
        kit_env = env.copy()
        kit_env["LEAN_PATH"] = "oleans"
        kit_mods = ["Rule30Jen", "Rule30Prize", "Rule30Diagonals", "Rule30FrontLaw", "Rule30LeftReset"]
        kit_jobs = [
            (m, ["lean", "-DwarningAsError=true", "-o", f"oleans/Ruliology/CellularAutomata/{m}.olean", f"Ruliology/CellularAutomata/{m}.lean"],
             os.path.join(KIT_DIR, f"oleans/Ruliology/CellularAutomata/{m}.olean"))
            for m in kit_mods
        ]
        dt, rss = run_batch(kit_jobs, 1, kit_env, KIT_DIR, "kit")
        overall_peak_rss = max(overall_peak_rss, rss); stages.append(("kit", dt, rss))

        lean_env = env.copy()
        lean_env["LEAN_PATH"] = os.path.join(KIT_DIR, "oleans") + ":."

        def lean_job(rel_mod):
            # rel_mod like "CycleCert" or "Orbits/CycA_00"
            return (rel_mod, ["lean", "-DwarningAsError=true", "-o", f"{rel_mod}.olean", f"{rel_mod}.lean"],
                    os.path.join(LEAN_DIR, f"{rel_mod}.olean"))

        # Stage 2: Core modules (sequential)
        core_mods = ["CycleCert", "BackwardMap", "SeedEdge", "Period8Control", "ProfileEnumCore", "OrbitCert"]
        dt, rss = run_batch([lean_job(m) for m in core_mods], 1, lean_env, LEAN_DIR, "core")
        overall_peak_rss = max(overall_peak_rss, rss); stages.append(("core", dt, rss))

        # Stage 3: ProfileEnum0..3 (parallel) + ProfileEnum
        dt, rss = run_batch([lean_job(f"ProfileEnum{i}") for i in range(4)], args.workers, lean_env, LEAN_DIR, "profile_enum_parts")
        overall_peak_rss = max(overall_peak_rss, rss); stages.append(("profile_enum_parts", dt, rss))
        dt, rss = run_batch([lean_job("ProfileEnum")], 1, lean_env, LEAN_DIR, "profile_enum")
        overall_peak_rss = max(overall_peak_rss, rss); stages.append(("profile_enum", dt, rss))

        # Stage 4: All leaf orbit modules (parallel on up to 4 cores)
        leaf_files = sorted(glob.glob(os.path.join(LEAN_DIR, "Orbits", "*_[0-9][0-9].lean")))
        leaf_mods = ["Orbits/" + os.path.splitext(os.path.basename(f))[0] for f in leaf_files]
        dt, rss = run_batch([lean_job(m) for m in leaf_mods], args.workers, lean_env, LEAN_DIR, "orbit_leaves", timeout_per_job=900)
        overall_peak_rss = max(overall_peak_rss, rss); stages.append(("orbit_leaves", dt, rss))

        # Stage 5: Orbit aggregators (parallel) + FiveProfiles + Gap8Main
        agg_mods = ["Orbits/CycA", "Orbits/CycB", "Orbits/TailFE7C", "Orbits/TailF924", "Orbits/TailE724", "Orbits/TailFF9C", "Orbits/TailFFE4"]
        dt, rss = run_batch([lean_job(m) for m in agg_mods], args.workers, lean_env, LEAN_DIR, "orbit_aggs")
        overall_peak_rss = max(overall_peak_rss, rss); stages.append(("orbit_aggs", dt, rss))

        dt, rss = run_batch([lean_job("Orbits/FiveProfiles"), lean_job("Gap8Main")], 1, lean_env, LEAN_DIR, "main")
        overall_peak_rss = max(overall_peak_rss, rss); stages.append(("main", dt, rss))

        # Stage 6: AxiomCheckMain
        t_ax = time.monotonic()
        ax_proc = subprocess.run(
            ["taskset", "-c", "0-3", "lean", "-DwarningAsError=true", "AxiomCheckMain.lean"],
            cwd=LEAN_DIR, env=lean_env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True
        )
        if ax_proc.returncode != 0:
            raise RuntimeError(f"AxiomCheckMain failed ({ax_proc.returncode}):\n{ax_proc.stdout}\n{ax_proc.stderr}")
        ax_dt = time.monotonic() - t_ax
        print("=== AXIOMS (AxiomCheckMain.lean) ===", flush=True)
        print(ax_proc.stdout.strip(), flush=True)

        total_dt = time.monotonic() - t_all
        summary = (
            f"mode: {'clean' if args.clean else 'incremental'}\n"
            f"exit_reason: done\n"
            f"total_wall_s: {total_dt:.2f}\n"
            f"peak_combined_rss_kb: {overall_peak_rss}\n"
            f"peak_combined_rss_mib: {overall_peak_rss/1024:.1f}\n"
            f"stages:\n" +
            "".join(f"  {n}: wall={d:.2f}s peak_rss={r/1024:.1f} MiB\n" for n, d, r in stages) +
            f"  axioms: wall={ax_dt:.2f}s\n" +
            f"axiom_output:\n{ax_proc.stdout}"
        )
        log_name = "build_clean.log" if args.clean else "build_incremental.log"
        with open(os.path.join(LOG_DIR, log_name), "w") as f:
            f.write(summary)
        print(f"\n[ALL DONE] total_wall={total_dt:.2f}s ({total_dt/60:.2f} min), peak_combined_rss={overall_peak_rss/1024:.1f} MiB", flush=True)
    except Exception as e:
        total_dt = time.monotonic() - t_all
        with open(os.path.join(LOG_DIR, "build_error.log"), "w") as f:
            f.write(f"exit_reason: error\ntotal_wall_s: {total_dt:.2f}\nerror: {e}\n")
        print(f"[FAILED] {e}", file=sys.stderr, flush=True)
        sys.exit(1)

if __name__ == "__main__":
    main()
