# Settled white runs to depth 150,000

`diag.c` computes the left diagonals and the longest cyclic white run of each periodic tail. `front.c` computes the kit's `frontBound` recursion and checks it against the sum bound. The JSON files are the stored summaries. `omitted_raw_files.json` gives the SHA-256 hashes of the large raw outputs, which are regenerated below.

From this directory:

```
gcc -O2 -o diag diag.c
gcc -O2 -o front front.c
./diag 150000 500000 150k_main
./diag 150000 1000000 150k_check
./front 150000 500000 ext150k
# optional earlier run, for comparison:
./diag 90000 600000 p32check
python3 analyze_150k.py
python3 crosscheck_150k.py
```

The original main and check runs took about 481 s and 860 s, run in parallel; front took about 166 s. Each of these used under 3 MB of memory. Allow about 2 GB of memory for `analyze_150k.py`. If `p32check_rows.jsonl` is absent, `previous_90000_mismatches` in the regenerated summary is null.

The stored files `oeis_b363345.txt` and `oeis_b364240.txt` are data from the OEIS (https://oeis.org/A363345 and https://oeis.org/A364240), subject to the OEIS End-User License Agreement (https://oeis.org/LICENSE).

Check the included files with `sha256sum -c SHA256SUMS`. To keep the stored summaries, run the reproduction commands in a copy of this directory.
