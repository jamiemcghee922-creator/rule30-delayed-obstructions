#!/usr/bin/env python3
"""Exact missing centre words of length W+2 for W = 2..5 (Section 4.6).
Enumerates every starting row supported on [-W, W]. Compares the result with
the sets proved in lean/UpperW234.lean and lean/UpperW5.lean and with both tables in PAPER.md."""
import itertools
from pathlib import Path

# Transcribed from W2_missingWords, W3_missingWords, W4_missingWords, W5_missingWords.
LEAN_MISSING = {
    2: ["1110"],
    3: ["00001", "01011", "01111", "10011", "10110", "11010", "11111"],
    4: ["001110", "010111", "011110", "111011", "111110"],
    5: ["0000001", "0111111", "1001111", "1101111", "1111111"],
}


def centre_word(start, W, length):
    # Use a list with enough zero cells on both sides for the whole evolution.
    pad = length + 1
    row = [0] * pad + list(start) + [0] * pad
    centre = pad + W
    word = []
    for _ in range(length):
        word.append(str(row[centre]))
        row = [0] + [
            row[j - 1] ^ (row[j] | row[j + 1])
            for j in range(1, len(row) - 1)
        ] + [0]
    return "".join(word)


def cells(line):
    return [c.strip() for c in line.strip().strip("|").split("|")]


def paper_tables():
    text = (Path(__file__).resolve().parents[1] / "PAPER.md").read_text(encoding="utf-8")
    lines = text.splitlines()

    # Section 4.5: columns are widths W = 0..8.
    header = next(
        i for i, line in enumerate(lines)
        if line.startswith("| $W$ |") and "0" in cells(line)
    )
    widths = cells(lines[header])
    table45 = {}
    for line in lines[header + 2:]:
        if not line.startswith("|"):
            break
        row = cells(line)
        table45[row[0]] = dict(zip(widths[1:], row[1:]))

    # Section 4.6: rows give the exact missing-word sets.
    table46 = {}
    section = text.split("### 4.6 ", 1)[1].split("\n## ", 1)[0]
    for line in section.splitlines():
        if line.startswith("|"):
            row = cells(line)
            if row[0].isdigit():
                table46[int(row[0])] = row[1:]
    return table45, table46


def main():
    table45, table46 = paper_tables()
    allok = set(table46) == set(LEAN_MISSING)
    for W in range(2, 6):
        length = W + 2
        occurring = set()
        rows = 0
        for start in itertools.product((0, 1), repeat=2 * W + 1):
            occurring.add(centre_word(start, W, length))
            rows += 1
        all_words = [
            "".join(w) for w in itertools.product("01", repeat=length)
        ]
        missing = [w for w in all_words if w not in occurring]
        prefixes = {w[:W + 1] for w in occurring}

        key = str(W)
        counts_ok = (
            table45["$L_{\\text{forb}}(W)$"][key] == str(W + 2)
            and table45["Words of length $W+1$ that occur"][key]
            == f"{len(prefixes)}/{2 ** (W + 1)}"
            and table45["Words of length $W+2$ that occur"][key]
            == f"{len(occurring)}/{2 ** length}"
            and table45["Example forbidden word of length $W+2$"][key] in missing
        )
        same_lean = missing == sorted(LEAN_MISSING[W])
        expected46 = [
            str(length),
            f"{len(occurring)}/{2 ** length}",
            str(len(missing)),
            ", ".join(f"`{w}`" for w in missing),
        ]
        same46 = table46.get(W) == expected46
        ok = same_lean and counts_ok and same46
        allok &= ok
        print(
            f"W={W}: length {length}; rows {rows}; "
            f"occurring {len(occurring)}/{2 ** length}; "
            f"missing {len(missing)}: {' '.join(missing)}"
        )
        print(
            f"  matches Lean set: {same_lean}; "
            f"matches Section 4.5 table: {counts_ok}; "
            f"matches Section 4.6 table: {same46}"
        )
    print("missing words, W = 2..5:", "PASS" if allok else "FAIL")
    raise SystemExit(0 if allok else 1)


if __name__ == "__main__":
    main()
