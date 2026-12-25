#!/usr/bin/env python3
"""Z3 checks: four delayed obstructions (Direction A full cone),
the p8_L112 core, and the three k=4 gadget survivors.
Requires the Python package z3-solver. Exits 0 only if every expected outcome matches.
"""
import z3, itertools

def cone_solver(L, driver, boundary, drop=()):
    """Direction A: a(t)=driver(t) for t<L-1, r(t)=x(t,2)=boundary(t) for all t=0..L-1.
    Variables x(t,j), j=2..L+1-t. Returns (solver, obs dict t->constraint literal)."""
    s = z3.Solver()
    X = {}
    for t in range(L):
        for j in range(2, L + 2 - t):
            X[(t, j)] = z3.Bool(f"x_{t}_{j}")
    for t in range(L - 1):
        for j in range(2, L + 1 - t):
            left = z3.BoolVal(bool(driver(t))) if j == 2 else X[(t, j - 1)]
            s.add(X[(t + 1, j)] == z3.Xor(left, z3.Or(X[(t, j)], X[(t, j + 1)])))
    obs = {}
    for t in range(L):
        if t in drop:
            continue
        lit = z3.Bool(f"obs_{t}")
        s.add(z3.Implies(lit, X[(t, 2)] == bool(boundary(t))))
        obs[t] = lit
    s.add([obs[t] for t in obs])
    return s, obs

def per(word):
    p = len(word)
    return lambda t: int(word[t % p])

cases = [
    ("p9_L63", 63, "010010101", "010001100", 9),
    ("p7_L98", 98, "1001001", "0111001", 12),
    ("p8_L112", 112, "10111010", "10101001", 8),
    ("p9_L117", 117, "010001010", "110111000", 15),
]
print("== four delayed obstructions ==")
for tag, Ls, A, B, mus in cases:
    s1, _ = cone_solver(Ls - 1, per(A), per(B))
    r1 = s1.check()
    s2, _ = cone_solver(Ls, per(A), per(B))
    r2 = s2.check()
    print(f"{tag}: L*-1={Ls-1} {r1}; L*={Ls} {r2}")

# core of p8_L112: times 17, 25, 33, 41, 49, 97, 105, 111 (from earlier certified records)
core = [17, 25, 33, 41, 49, 97, 105, 111]
L = 112
drop = set(range(L)) - set(core)
s, obs = cone_solver(L, per("10111010"), per("10101001"), drop=drop)
print("p8_L112 core only:", s.check(), "size", len(core))
irr = []
for t in core:
    s2, _ = cone_solver(L, per("10111010"), per("10101001"), drop=drop | {t})
    irr.append((t, str(s2.check())))
print("drop-one results:", irr)
print("core times strictly between 49 and 97:", [t for t in core if 49 < t < 97], "; unconstrained times 50..96 count:", 96 - 50 + 1)

print("\n== gadget survivors at p=8 ==")
gads = [
    ("11111011", "10000010", "10101010"),
    ("11110111", "00000101", "01010101"),
    ("11101111", "00001010", "10101010"),
]
def gadget_counts(A, B0, B1, k):
    p = len(A)
    L = k * p
    good = 0
    bad = []
    for choice in itertools.product((0, 1), repeat=k):
        def bnd(t, choice=choice):
            blk = t // p
            w = B1 if choice[blk] else B0
            return int(w[t % p])
        s, _ = cone_solver(L, per(A), bnd)
        if s.check() == z3.sat:
            good += 1
        else:
            bad.append("".join(map(str, choice)))
    return good, 1 << k, bad

for A, B0, B1 in gads:
    agree = all(B0[i] == B1[i] for i in range(len(A)) if A[i] == "0")
    res = []
    for k in (2, 3, 4, 5):
        g, n, bad = gadget_counts(A, B0, B1, k)
        res.append(f"k={k}: {g}/{n}")
    print(A, B0, B1, "agree where A=0:", agree, "|", "; ".join(res))

def shifts(w):
    return {w[i:] + w[:i] for i in range(len(w))}
A0 = gads[0]
print("other two are cyclic shifts of the first (same shift on A, B0, B1):",
      all(any(g[0] == A0[0][i:] + A0[0][:i] and g[1] == A0[1][i:] + A0[1][:i] and g[2] == A0[2][i:] + A0[2][:i] for i in range(8)) for g in gads[1:]))

checks = []
for tag, Ls, A, B, mus in cases:
    s1, _ = cone_solver(Ls - 1, per(A), per(B))
    s2, _ = cone_solver(Ls, per(A), per(B))
    checks.append(s1.check() == z3.sat and s2.check() == z3.unsat)
s, obs = cone_solver(L, per("10111010"), per("10101001"), drop=drop)
checks.append(s.check() == z3.unsat)
for t in core:
    s2, _ = cone_solver(L, per("10111010"), per("10101001"), drop=drop | {t})
    checks.append(s2.check() == z3.sat)
checks.append([t for t in core if 49 < t < 97] == [])
expected_k5 = [25, 26, 27]
for (A, B0, B1), want in zip(gads, expected_k5):
    agree = all(B0[i] == B1[i] for i in range(len(A)) if A[i] == "0")
    checks.append(agree)
    for k in (2, 3, 4):
        g, n, bad = gadget_counts(A, B0, B1, k)
        checks.append(g == n)
    g, n, bad = gadget_counts(A, B0, B1, 5)
    checks.append(g == want and n == 32 and g < n)
print("delayed obstructions and gadgets:", "PASS" if all(checks) else "FAIL")
raise SystemExit(0 if all(checks) else 1)
