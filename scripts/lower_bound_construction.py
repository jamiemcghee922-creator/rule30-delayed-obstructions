#!/usr/bin/env python3
"""Small standalone check of the Finding 5 lower-bound construction, W = 0..6.
Right side starts at 0 and evolves with the centre column as its left driver;
the left side is then recovered by left-permutivity. Independent of builder code."""
def step(row):
    return {j: row.get(j-1, 0) ^ (row.get(j, 0) | row.get(j+1, 0)) for j in range(min(row)-1, max(row)+2)}

total = fails = 0
for W in range(0, 7):
    fw = 0
    for m in range(1 << (W+1)):
        c = [(m >> t) & 1 for t in range(W+1)]
        # columns as time series: col[j][t]
        col = {0: c[:]}
        right = [[0]*(W+4) for _ in range(W+1)]
        for t in range(W+1):
            right[t][0] = c[t]
        for t in range(W):
            for j in range(1, W+3):
                right[t+1][j] = right[t][j-1] ^ (right[t][j] | right[t][j+1])
        col[1] = [right[t][1] for t in range(W+1)]
        for j in range(0, -W, -1):
            col[j-1] = [col[j][t+1] ^ (col[j][t] | col[j+1][t]) for t in range(len(col[j])-1)]
        seed = {j: (col[j][0] if j <= 1 else 0) for j in range(-W, W+1)}
        row = dict(seed); got = []
        for t in range(W+1):
            got.append(row.get(0, 0)); row = step(row)
        total += 1
        if got != c or any(seed[j] for j in range(1, W+1)):
            fails += 1; fw += 1
    print(f"W={W}: {1 << (W+1)} words, construction failures={fw}")
print(f"TOTAL {total} words, failures={fails}: {'PASS' if fails == 0 else 'FAIL'}")
raise SystemExit(0 if fails == 0 and total == 254 else 1)
