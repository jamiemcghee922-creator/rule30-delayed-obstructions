#!/usr/bin/env python3
"""All-1 driver saturation (L = 1..20) and finite-support centre words (W = 0..9).

Exits 0 only if every expected count matches the paper.
"""
import itertools, sys

def step_row(row, lo, hi):
    # row: dict j -> bit, defined on [lo-1, hi+1]; returns new dict on [lo, hi]
    return {j: row[j-1] ^ (row[j] | row[j+1]) for j in range(lo, hi+1)}

# ---------- Finding 2: all-1 driver ----------
def all1_traces(L):
    traces = set()
    later_ones = set()
    # initial bits x(0, 2..L+1): L bits. Cells beyond L+1 never influence r(0..L-1).
    for init in itertools.product((0, 1), repeat=L):
        # columns 2..L+1 at t=0; simulate, driver column 1 is always 1
        cur = {j: init[j-2] for j in range(2, L+2)}
        r = []
        for t in range(L):
            r.append(cur[2])
            nxt = {}
            for j in range(2, L+1-t):
                left = 1 if j == 2 else cur[j-1]
                right = cur.get(j+1, 0)
                nxt[j] = left ^ (cur[j] | right)
            cur = nxt
        traces.add(tuple(r))
    return traces

print("== Finding 2: all-1 driver ==")
ok = True
for L in range(1, 21):
    tr = all1_traces(L)
    exp = min(L+1, 10)
    flag = "OK" if len(tr) == exp else "MISMATCH"
    if len(tr) != exp: ok = False
    if L <= 20:
        print(f"L={L:2d} N={len(tr):2d} expected {exp:2d} {flag}")
tr20 = all1_traces(20)
bad = [t for t in tr20 if any(t[k] for k in range(9, 20))]
print("traces of length 20 with a 1 at some t>=9:", len(bad))
inf = set()
for t in tr20:
    inf.add(t)
listed = set()
for m in range(0, 6):
    listed.add(tuple(([1,0]*m)[:2*m] + [0]*(20-2*m)))
for m in range(1, 5):
    w = [0] + [1,0]*m
    listed.add(tuple(w[:2*m+1] + [0]*(20-2*m-1)))
print("enumerated set equals listed 10 infinite traces (truncated to 20):", inf == listed, len(listed))
print("Finding 2:", "PASS" if ok and not bad and inf == listed else "FAIL")

# ---------- Finding 5: finite-support centre words ----------
def centre_words(W, length):
    words = {}
    n = 2*W+1
    for mask in range(1 << n):
        row = {j: (mask >> (j+W)) & 1 for j in range(-W, W+1)}
        c = []
        lo, hi = -W, W
        for t in range(length):
            c.append(row[0])
            # next row: support shrinks? No: support can grow by 1 each side. Extend with zeros.
            ext = dict(row)
            ext[lo-1] = 0; ext[hi+1] = 0; ext[lo-2] = 0; ext[hi+2] = 0
            row = {j: ext[j-1] ^ (ext[j] | ext[j+1]) for j in range(lo-1, hi+2)}
            lo -= 1; hi += 1
        words.setdefault(tuple(c), mask)
    return words

def wstr(w): return "".join(map(str, w))

print("\n== Finding 5: finite-support centre words ==")
for W in range(0, 10):
    a = centre_words(W, W+1)
    b = centre_words(W, W+2)
    forb = sorted(wstr(w) for w in itertools.product((0,1), repeat=W+2) if w not in b)
    Lf = W+2 if len(a) == 2**(W+1) and forb else (W+1 if len(a) < 2**(W+1) else None)
    print(f"W={W}: len W+1 {len(a)}/{2**(W+1)}; len W+2 {len(b)}/{2**(W+2)}; L_forb={Lf}; #forbidden={len(forb)}; examples={forb[:4]}")

expected_w2 = {
    0: (2, 4), 1: (6, 8), 2: (15, 16), 3: (25, 32), 4: (59, 64),
    5: (123, 128), 6: (243, 256), 7: (491, 512), 8: (993, 1024), 9: (2009, 2048),
}
f5_ok = True
for W in range(0, 10):
    a = centre_words(W, W + 1)
    bwords = centre_words(W, W + 2)
    if len(a) != 2 ** (W + 1):
        f5_ok = False
    if (len(bwords), 2 ** (W + 2)) != expected_w2[W]:
        f5_ok = False
print("Finding 5 counts match the paper for W = 0..9:", f5_ok)
print("Finding 5:", "PASS" if f5_ok else "FAIL")
raise SystemExit(0 if ok and not bad and inf == listed and f5_ok else 1)
