#!/usr/bin/env python3
import json, collections

def read(fn):
    return [json.loads(l) for l in open(fn)]

main = read('150k_main_rows.jsonl')
chk = read('150k_check_rows.jsonl')
import os
prev = read('p32check_rows.jsonl') if os.path.exists('p32check_rows.jsonl') else None
T = 500000

def key(r):
    return (r['j'], r['period'], r['onset'], r['ev_white'], r['settled_cyclic'], r['word'])

assert len(main) == len(chk) == 150001
assert [r['j'] for r in main] == list(range(150001))
assert [r['j'] for r in chk] == list(range(150001))

counts = dict(total=len(main), no_period=0, onset_not_before_T_half=0, fewer_than_8_periods=0,
              disagree_T_2T=0, certified=0)
uncert = []
for a, b in zip(main, chk):
    c1 = a['period'] <= 0 or b['period'] <= 0
    c2 = a['onset'] < 0 or a['onset'] >= T // 2 or b['onset'] >= T
    c3 = False
    if not c1:
        c3 = (T - a['onset'] + 1) < 8 * a['period'] or (2*T - b['onset'] + 1) < 8 * b['period']
    c4 = key(a) != key(b)
    counts['no_period'] += c1
    counts['onset_not_before_T_half'] += c2
    counts['fewer_than_8_periods'] += c3
    counts['disagree_T_2T'] += c4
    if c1 or c2 or c3 or c4:
        uncert.append(a['j'])
    else:
        counts['certified'] += 1

def seg(lo, hi):
    nw = [r for r in chk if lo <= r['j'] <= hi and not r['ev_white']]
    m = max(r['settled_cyclic'] for r in nw)
    return dict(j_from=lo, j_to=hi, n_nonwhite=len(nw), max_settled=m,
                first_j_at_max=[r['j'] for r in nw if r['settled_cyclic'] == m][:8],
                periods=dict(sorted(collections.Counter(r['period'] for r in nw).items())),
                max_settled_by_period={str(p): max(r['settled_cyclic'] for r in nw if r['period'] == p)
                                       for p in sorted(set(r['period'] for r in nw))})

white = [r['j'] for r in chk if r['ev_white']]
white_info = []
for j in white:
    left = chk[j-1]['word'] if j > 0 else ''
    white_info.append(dict(j=j, onset=chk[j]['onset'], left_least_period=chk[j-1]['period'] if j > 0 else None,
                           left_black_count=left.count('1'), next_period=chk[j+1]['period'] if j+1 < len(chk) else None))

# first occurrence of each new maximum period
records_p = []
mx = 0
for r in chk:
    if r['period'] > mx:
        mx = r['period']
        records_p.append([r['j'], mx])

def oeis(fn):
    return [tuple(map(int, l.split())) for l in open(fn) if l.strip() and not l.startswith('#')]

pe = oeis('oeis_b363345.txt')
bp = oeis('oeis_b364240.txt')
# A364239: indices of records in A363345, offset 1
rec_oeis = [1, 4, 9, 30, 401, 87868, 2107985256]
oeis_j = [n - 1 for n in rec_oeis]

out = dict(
    JMAX=150000, T=T, T_check=2*T,
    certification=counts, uncertified_j=uncert,
    max_onset=max((r['onset'], r['j']) for r in chk),
    max_onset_over_j_above_100=max((r['onset']/r['j'], r['j']) for r in chk if r['j'] > 100),
    min_periods_after_onset_main=min((T-r['onset']+1)/r['period'] for r in main if r['period'] > 0),
    previous_90000_mismatches=sum(key(a) != key(b) for a, b in zip(prev, chk)) if prev is not None else None,
    eventually_white=white,
    new_eventually_white=[j for j in white if j > 90000],
    white_info=white_info,
    period_records_j_period=records_p,
    period64_diagonals=[r['j'] for r in chk if r['period'] == 64][:20],
    n_period_ge_64=sum(r['period'] >= 64 for r in chk),
    segments=[seg(0,53206), seg(53208,56000), seg(53208,87865), seg(87867,90000),
              seg(90001,100000), seg(100001,110000), seg(110001,120000), seg(120001,130000),
              seg(130001,140000), seg(140001,150000), seg(87867,150000), seg(0,150000)],
    oeis=dict(
        A363345_periods_compared=len(pe),
        A363345_period_mismatches=sum(chk[n-1]['period'] != p for n, p in pe),
        A364240_compared=len(bp),
        A364240_white=[n-1 for n, v in bp if v == 0],
        A364239_record_indices_1based=rec_oeis,
        A364239_next_diagonal_after_white_0based=oeis_j,
        doubling_diagonals_computed=[j for j, p in records_p if j > 0],
        A364239_within_range=[j for j in oeis_j if 0 < j <= 150000],
    ),
)
best = -1
recs = []
for r in chk:
    if not r['ev_white'] and r['settled_cyclic'] > best:
        best = r['settled_cyclic']
        recs.append([r['j'], best, r['period']])
out['settled_records_j_run_period'] = recs
json.dump(out, open('summary_150k.json', 'w'), indent=1)
print(json.dumps(out, indent=1))
