"""Explore only new near-critical residuals and smaller certificates.
Use exact bit operations, no numerical rank and no model execution."""
from collections import Counter
from itertools import combinations
import time

def apfree(A):
    return not any(2*y-x in A for x,y in combinations(sorted(A),2))

def P(A,m):
    return {2*y-x for x,y in combinations(sorted(A),2) if 2*y-x>m}

def residual(A,m,N):
    p=P(A,m)
    allow=set(range(m+1,N+1))-p
    q={(b,2*b-x) for b in allow for x in A if 2*b-x in allow}
    return frozenset(p&set(range(m+1,N+1))),frozenset(q)

def pairs(m):
    lo0={1,2,4,5};lo1={1,2,5,6}
    # The finite local classifier forces m and m-1 into both sets.
    A=lo0|{m-1,m}; B=lo1|{m-1,m}
    if not(apfree(A) and apfree(B)):return
    targets=set(range(2*m-m//2,2*m-2))
    def go(x,A,B):
        if x>=m-1:
            if targets<=P(A,m) and targets<=P(B,m):
                yield A,B
            return
        yield from go(x+1,A,B)
        if apfree(A|{x}) and apfree(B|{x}):
            yield from go(x+1,A|{x},B|{x})
    yield from go(8,A,B)

def minimal_witnesses(A,B,m,N):
    pa,qa=residual(A,m,N);pb,qb=residual(B,m,N)
    if pa!=pb:return [(z,) for z in sorted(pa^pb)]
    return sorted(qa^qb)

if __name__=="__main__":
    for m in range(14,41):
        n=zero=0;counts=Counter();sample=None
        for A,B in pairs(m):
            n+=1
            r0,r1=residual(A,m,4*m-7),residual(B,m,4*m-7)
            if r0==r1:zero+=1
            else:
                w=minimal_witnesses(A,B,m,4*m-7)
                counts[len(w[0])]+=1
                if sample is None:sample=(sorted(A),sorted(B),w[:4])
        print(m,n,zero,dict(counts),sample,flush=True)
