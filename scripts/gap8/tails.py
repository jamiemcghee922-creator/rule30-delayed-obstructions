#!/usr/bin/env python3
"""Periodic tails of the single seed's left diagonal pairs, period 16 (bit t = time mod 16), from late rows."""
import numpy as np, json
T=4000; W=2*T+3
row=np.zeros(W,dtype=np.uint8); row[T+1]=1
rows=np.zeros((T+1,W),dtype=np.uint8); rows[0]=row
for t in range(T):
    l=np.zeros(W,dtype=np.uint8); r=np.zeros(W,dtype=np.uint8)
    l[1:]=row[:-1]; r[:-1]=row[1:]
    row=l^(row|r); rows[t+1]=row
off=T+1
def word(j):
    # times T-16+1 .. T, bit index = t mod 16
    w=0
    for t in range(T-15,T+1): w |= int(rows[t,off+j-t]) << (t%16)
    return w
def s(x): return format(x,'016b')[::-1]
out=[]
for j in range(0,40):
    a,b=word(j),word(j+1)
    out.append(dict(j=j,state='%08x'%(a|(b<<16)),Dj=s(a),Dj1=s(b)))
    print(j,'%08x'%(a|(b<<16)),s(a),s(b))
json.dump(out,open('seed_tails.json','w'),indent=1)
