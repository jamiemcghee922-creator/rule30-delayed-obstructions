#!/usr/bin/env bash
# Reproduce the Section 4.8 gap-8 computation from the copied sources.
# Compiles decide.c (bitmap) and verify.c (Floyd), reruns every case, and checks
# the outputs against the stored result files and the summary decision.json.
# Needs gcc and python3. decide uses a 512 MB bitmap. Single-threaded.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p rerun
gcc -O2 -Wall -o rerun/decide decide.c
gcc -O2 -Wall -o rerun/verify verify.c
gcc -O2 -Wall -o rerun/probe probe.c

./rerun/probe > rerun/probe.txt
./rerun/decide controls.txt 200000000 > rerun/controls.json
./rerun/decide neg8.txt 4000000000 > rerun/neg8.json
./rerun/decide five.txt 4000000000 > rerun/five.json
./rerun/verify all.txt > rerun/verify.json

python3 - <<'EOF'
import json, sys
def load(f):
    return json.load(open(f))
def idx(L):
    return {(r['name'], r['rotation']): (r['start'], r['result'], r['steps']) for r in L}
bad = 0
def check(cond, msg):
    global bad
    print(('OK   ' if cond else 'FAIL ') + msg)
    if not cond: bad += 1

for name in ('controls', 'neg8', 'five', 'verify'):
    a, b = load(f'rerun/{name}.json'), load(f'{name}.json')
    check(a == b, f'rerun/{name}.json identical to stored {name}.json ({len(a)} records)')

dec = load('five.json') + load('neg8.json') + load('controls.json')
ver = load('verify.json')
A, B = idx(dec), idx(ver)
mism = [k for k in A if A[k] != B.get(k)]
check(len(A) == 176 and len(B) == 176 and not mism and set(A) == set(B),
      f'decide.c and verify.c agree on all records: {len(A)} decide, {len(B)} verify, {len(mism)} mismatches')

probe = open('rerun/probe.txt').read()
d = load('decision.json')
img = d['bijection']['image_size']
check(f'image_size {img}' in probe and img == 2**32 - 32768,
      f'image of backward map {img} = 2^32 - 32768; probe says: {probe.splitlines()[0]}')

V = {(r['name'], r['rotation']): r for r in ver}
for p in d['profiles']:
    rs = [r for r in dec if r['name'] == 'gap8_' + p['profile']]
    vs = [V[('gap8_' + p['profile'], k)] for k in range(16)]
    ok = (len(rs) == 16 and all(r['result'] == p['verdict'] == 'RULED OUT' for r in rs)
          and all(r['steps'] == p['steps_to_first_repeat'] for r in rs)
          and all(v['tail_length'] == p['tail_length'] and v['cycle_length'] == p['cycle_length'] for v in vs)
          and all(v['tail_length'] + v['cycle_length'] == v['steps'] for v in vs))
    check(ok, f"decision.json profile {p['profile']}: {p['verdict']} 16/16, steps {p['steps_to_first_repeat']}, tail {p['tail_length']}, cycle {p['cycle_length']}")
for c in d['controls']:
    rs = [r for r in dec if r['name'] == c['name']]
    vs = [V[(c['name'], k)] for k in range(16)]
    ok = (len(rs) == 16 and sorted(set(r['result'] for r in rs)) == sorted(c['results'])
          and sorted(set(r['steps'] for r in rs)) == sorted(c['steps'])
          and all(v['tail_length'] == c['tail_length'] and v['cycle_length'] == c['cycle_length'] for v in vs))
    check(ok, f"decision.json control {c['name']}: {c['results'][0]} at step {c['steps'][0]}, tail {c['tail_length']}, cycle {c['cycle_length']}")

print('RESULT:', 'PASS' if bad == 0 else 'FAIL', f'({bad} failures)')
sys.exit(1 if bad else 0)
EOF
