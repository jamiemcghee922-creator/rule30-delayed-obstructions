#!/usr/bin/env python3
"""Guarded Lean 4 runner: taskset -c 0-3, timeout, RSS cap (~6 GiB), exit reason logging."""
import os, sys, time, subprocess, resource, argparse
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

def read_rss_kb(pid: int) -> int:
    try:
        with open(f"/proc/{pid}/status") as f:
            for line in f:
                if line.startswith("VmRSS:"):
                    return int(line.split()[1])
    except Exception:
        pass
    return 0

def run_lean(args, lean_path: str, timeout_s: int, max_rss_mib: int, log_path: Path):
    env = os.environ.copy()
    env["PATH"] = str(Path.home() / ".elan" / "bin") + ":" + env.get("PATH", "")
    env["LEAN_PATH"] = lean_path
    cmd = ["taskset", "-c", "0-3", "lean"] + args
    t0 = time.monotonic()
    peak_rss_kb = 0
    exit_reason = "done"
    with open(log_path, "w") as lf:
        lf.write(f"cmd: {' '.join(cmd)}\n")
        lf.write(f"LEAN_PATH: {lean_path}\n")
        lf.flush()
        proc = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, env=env, text=True)
        out_chunks = []
        # Poll RSS and timeout
        import select
        while True:
            rc = proc.poll()
            rss = read_rss_kb(proc.pid)
            if rss > peak_rss_kb:
                peak_rss_kb = rss
            elapsed = time.monotonic() - t0
            if rc is not None:
                rem = proc.stdout.read()
                if rem:
                    out_chunks.append(rem)
                break
            if elapsed > timeout_s:
                proc.kill()
                proc.wait()
                exit_reason = "timeout"
                break
            if peak_rss_kb > max_rss_mib * 1024:
                proc.kill()
                proc.wait()
                exit_reason = "OOM"
                break
            rlist, _, _ = select.select([proc.stdout], [], [], 0.1)
            if rlist:
                line = proc.stdout.readline()
                if line:
                    out_chunks.append(line)
        wall = time.monotonic() - t0
        rc = proc.returncode
        if exit_reason == "done" and rc != 0:
            exit_reason = f"error({rc})"
        output = "".join(out_chunks)
        lf.write(output)
        lf.write(f"\n---\nexit_code: {rc}\nexit_reason: {exit_reason}\nwall_s: {wall:.3f}\npeak_rss_mib: {peak_rss_kb/1024:.2f}\n")
    print(f"{log_path.name}: {exit_reason} wall={wall:.2f}s peak_rss={peak_rss_kb/1024:.1f}MiB")
    if output.strip():
        print(output.strip())
    return rc

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--lean-path", required=True)
    p.add_argument("--timeout", type=int, default=300)
    p.add_argument("--max-rss-mib", type=int, default=6144)
    p.add_argument("--log", required=True)
    p.add_argument("lean_args", nargs=argparse.REMAINDER)
    ns = p.parse_args()
    la = ns.lean_args
    if la and la[0] == "--":
        la = la[1:]
    sys.exit(run_lean(la, ns.lean_path, ns.timeout, ns.max_rss_mib, Path(ns.log)))
