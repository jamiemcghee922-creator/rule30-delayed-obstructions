import csv, json

def cyclic(w):
    if '1' not in w:
        return None
    if '0' not in w:
        return 0
    return max(len(x) for x in (w + w).split('1'))

n = mism = word_mism = wrap = 0
prev_sum = 1
sum_bad = onset_bad = bound_bad = 0
entry = {}
# streaming comparison
with open('150k_main_rows.jsonl') as a, open('ext150k_front.csv') as b:
    reader = csv.DictReader(b)
    extra = {}
    for line in a:
        r = json.loads(line)
        f = {k: int(v) for k, v in next(reader).items()}
        ew = int(r['ev_white'])
        g = 0 if ew else r['settled_cyclic']
        j = r['j']
        if (f['j'], f['period'], f['onset'], f['ev_white'], f['cyclic']) != (j, r['period'], r['onset'], ew, g):
            mism += 1
        if not ew and cyclic(r['word']) != r['settled_cyclic']:
            word_mism += 1
        if ew and set(r['word']) != {'0'}:
            word_mism += 1
        wrap += f['cyclic'] > f['linear']
        sum_bad += f['bound'] != prev_sum
        prev_sum += g + 1
        onset_bad += f['onset'] > f['frontBound']
        bound_bad += f['frontBound'] > f['bound']
        n += 1
        if j in (0, 1, 87867, 90000, 150000):
            entry[str(j)] = f
        if r['ev_white'] or r['period'] == 1:
            extra[str(j)] = r['word']
    leftover = list(reader)

from fractions import Fraction
mx = Fraction(-1); mk = None; fk = None; last = None
with open('ext150k_front.csv') as b:
    for f in csv.DictReader(b):
        j = int(f['j']); v = int(f['frontBound'])
        if j and Fraction(v, j) > mx:
            mx = Fraction(v, j); mk = j; fk = v

out = dict(rows=n, leftover=len(leftover), diag_front_mismatches=mism,
           word_cyclic_mismatches=word_mism, cyclic_gt_linear=wrap,
           sum_recomputation_errors=sum_bad, onset_gt_frontBound=onset_bad,
           frontBound_gt_sum=bound_bad, max_ratio=float(mx), max_ratio_k=mk,
           frontBound_at_max_ratio=fk, selected=entry, white_or_period1_words=extra)
json.dump(out, open('crosscheck_150k.json','w'), indent=1)
print(json.dumps(out, indent=1))
