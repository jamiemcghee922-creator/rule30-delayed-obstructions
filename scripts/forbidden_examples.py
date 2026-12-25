#!/usr/bin/env python3
"""Check the nine example forbidden words of length W+2 in Section 4.5."""
def words(W, length):
    out = set()
    n = 2 * W + 1
    span = range(-W - length - 2, W + length + 3)
    for mask in range(1 << n):
        row = {j: 0 for j in span}
        for j in range(-W, W + 1):
            row[j] = (mask >> (j + W)) & 1
        c = []
        for t in range(length):
            c.append(row[0])
            row = {j: row.get(j - 1, 0) ^ (row.get(j, 0) | row.get(j + 1, 0)) for j in span}
        out.add("".join(map(str, c)))
    return out

ex = {0: "10", 1: "001", 2: "1110", 3: "00001", 4: "111110", 5: "0000001", 6: "11111110", 7: "000000001", 8: "1111111110"}
allok = True
for W, e in ex.items():
    b = words(W, W + 2)
    ok = e not in b
    allok &= ok
    print(W, e, "FORBIDDEN as claimed" if ok else "OCCURS - claim fails", f"({len(b)}/{2 ** (W + 2)} occur)")
print("examples:", "PASS" if allok else "FAIL")
raise SystemExit(0 if allok else 1)
