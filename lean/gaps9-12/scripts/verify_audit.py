#!/usr/bin/env python3
"""Audit helper: comment-stripped forbidden-token scan and statement diff against reference statements."""
import difflib, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


class PaperStatements:
    def read_text(self):
        lines = (ROOT.parent.parent / "PAPER.md").read_text().splitlines()
        return "\n".join(l.strip(chr(96)) + " := by" for l in lines if l.startswith(chr(96) + "theorem no_gap"))


REFERENCE = next(
    (p for p in (
        ROOT / "ReferenceStatements.lean",
        ROOT.parent / "gaps9-12-statement" / "ReferenceStatements.lean",
    ) if p.is_file()),
    PaperStatements(),
)

MAIN = ROOT / "lean" / "Gaps9To12Main.lean"

FORBIDDEN = re.compile(r"\b(sorry|admit|native_decide|bv_decide|ofReduceBool|axiom|unsafe|implemented_by|extern|opaque)\b")

def strip_lean_comments(src: str) -> str:
    """Strip nested /- ... -/ block comments/docstrings and -- line comments, preserving newlines."""
    out = []
    i = 0
    n = len(src)
    depth = 0
    in_str = False
    while i < n:
        if depth > 0:
            if src[i:i+2] == "/-":
                depth += 1
                i += 2
            elif src[i:i+2] == "-/":
                depth -= 1
                i += 2
            else:
                if src[i] == "\n":
                    out.append("\n")
                i += 1
        elif in_str:
            out.append(src[i])
            if src[i] == "\\" and i + 1 < n:
                out.append(src[i+1])
                i += 2
            elif src[i] == '"':
                in_str = False
                i += 1
            else:
                i += 1
        else:
            if src[i:i+2] == "/-":
                depth = 1
                i += 2
            elif src[i:i+2] == "--":
                while i < n and src[i] != "\n":
                    i += 1
            elif src[i] == '"':
                in_str = True
                out.append(src[i])
                i += 1
            else:
                out.append(src[i])
                i += 1
    return "".join(out)

def scan_forbidden():
    print("=== COMMENT-STRIPPED FORBIDDEN-TOKEN SCAN (lean/*.lean) ===")
    hits = 0
    for p in sorted((ROOT / "lean").glob("*.lean")):
        stripped = strip_lean_comments(p.read_text())
        for lineno, line in enumerate(stripped.splitlines(), 1):
            # Allow #print axioms in AxiomCheck*.lean
            if p.name.startswith("AxiomCheck") and line.strip().startswith("#print axioms"):
                continue
            m = FORBIDDEN.search(line)
            if m:
                print(f"HIT {p.name}:{lineno}: {m.group(0)} :: {line.strip()}")
                hits += 1
    if hits == 0:
        print("CLEAN: 0 forbidden tokens across all lean/*.lean files.")
    return hits

def extract_thm_sigs(text: str) -> dict[str, str]:
    """Extract normalized theorem signatures (up to ':=') for the 5 target theorems."""
    names = [
        "no_gap_9_evWhite",
        "no_gap_10_evWhite",
        "no_gap_11_evWhite",
        "no_gap_12_evWhite",
        "no_gaps_9_12_evWhite",
    ]
    stripped = strip_lean_comments(text)
    sigs = {}
    for name in names:
        m = re.search(rf"(theorem\s+{name}\b.*?):=", stripped, re.S)
        if not m:
            raise RuntimeError(f"Missing theorem {name}")
        norm = " ".join(m.group(1).split())
        sigs[name] = norm
    return sigs

def diff_statements():
    if isinstance(REFERENCE, PaperStatements):
        reference_name = "PAPER.md"
    else:
        reference_name = REFERENCE.name
    print(f"=== STATEMENT DIFF vs {reference_name} ===")
    d_sigs = extract_thm_sigs(REFERENCE.read_text())
    m_sigs = extract_thm_sigs(MAIN.read_text())
    diffs = 0
    for name in d_sigs:
        if d_sigs[name] == m_sigs[name]:
            print(f"IDENTICAL: {name}")
            print(f"  {m_sigs[name]}")
        else:
            diffs += 1
            print(f"DIFF: {name}")
            for line in difflib.unified_diff([d_sigs[name]], [m_sigs[name]], fromfile=reference_name, tofile="Gaps9To12Main.lean", lineterm=""):
                print("  " + line)
    return diffs

if __name__ == "__main__":
    h = scan_forbidden()
    d = diff_statements()
    sys.exit(0 if (h == 0 and d == 0) else 1)
