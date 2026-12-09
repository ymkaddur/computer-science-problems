"""Exact finite horizon certificates using integral anchor-column elimination.
Every returned lower certificate is a pair of identical residual functions.
Every upper certificate is a unit-pivot elimination of actual integral
column combinations. No floating point rank is used."""
from itertools import combinations
from collections import defaultdict
from pathlib import Path
import json

def points(bits):
    while bits:
        low=bits&-bits
        yield low.bit_length()-1
        bits^=low

def free_prefixes(m):
    def visit(a,p,start):
        yield (a,p)
        for x in range(start,m+1):
            if p>>x&1:continue
            yield from visit(a|(1<<x),p|sum(1<<(2*x-y) for y in points(a)),x+1)
    # OR is necessary when a new completion coincides with an old one.
    yield from visit(0,0,1)

def all_prefixes(m):
    # The sum in visit has distinct exponents for fixed x, so it is OR.
    return list(free_prefixes(m))

def anchors(m,N):
    return [(b,max(1,2*b-N)) for j in range(m//2+1)
            if m<(b:=2*m-j)<=N]

def survivors(pref,m,N):
    an=anchors(m,N)
    full=[b for b,v in an if v==1]
    return [(a,p) for a,p in pref if all(p>>b&1 for b in full)]

def signature(a,p,m,N):
    tailmask=((1<<(N+1))-1)^((1<<(m+1))-1)
    p &= tailmask
    q=tuple((b,2*b-x) for b in range(m+1,N+1) if not p>>b&1
            for x in points(a) if b<2*b-x<=N and not p>>(2*b-x)&1)
    # ordering fixed by increasing b then x; duplicate-free
    return p,q

def duplicate(pref,m,N):
    cand=survivors(pref,m,N)
    seen={}
    for a,p in cand:
        sig=signature(a,p,m,N)
        if sig in seen:return seen[sig],a,len(cand)
        seen[sig]=a
    return None

class UnitBasis:
    def __init__(self,n):
        self.n=n;self.vectors={};self.receipt=[];self.pending=[]
    def reduce(self,v):
        # insertion order is triangular: new vectors vanish at prior pivots.
        v=list(v)
        for i,b in self.vectors.items():
            if v[i]:
                z=v[i]
                v=[a-z*c for a,c in zip(v,b)]
        return v
    def add(self,v,desc):
        v=self.reduce(v)
        j=next((i for i,x in enumerate(v) if abs(x)==1),None)
        if j is None:
            if any(v):self.pending.append((v,desc))
            return
        if v[j]<0:v=[-x for x in v]
        self.vectors[j]=v;self.receipt.append((j,desc))
    def rank(self):return len(self.vectors)
    def full(self):return self.rank()==self.n
    def settle(self):
        while self.pending and not self.full():
            p=self.pending;self.pending=[];r=self.rank()
            for v,d in p:
                self.add(v,d)
                if self.full():break
            if self.rank()==r:break

def certify(pref,m,N):
    rows=survivors(pref,m,N)
    bas=UnitBasis(len(rows))
    an=anchors(m,N)
    for b,v in an:
        if v==1:continue
        groups=defaultdict(list)
        for i,(a,p) in enumerate(rows):
            if not p>>b&1:
                groups[a>>v].append(i)
        for key,inds in groups.items():
            col=[0]*len(rows)
            for i in inds:col[i]=1
            bas.add(col,("anchor",b,key<<v))
            if bas.full():return len(rows),bas
    # Each valid suffix yields a true column, restricted to survivors.
    P=[p for a,p in rows]
    A=[a for a,p in rows]
    def vector(B):
        mask=sum(1<<b for b in B)
        if any(2*y-x in B for x,y in combinations(B,2)):return None
        cross=sum(1<<v for v in set(2*x-y for x,y in combinations(B,2) if 1<=2*x-y<=m))
        return [int(not(p&mask or a&cross)) for a,p in zip(A,P)]
    bas.settle()
    if bas.full():return len(rows),bas
    for k in range(0,4):
        for B in combinations(range(m+1,N+1),k):
            col=vector(B)
            if col is not None:bas.add(col,("suffix",*B))
            if bas.full():return len(rows),bas
        bas.settle()
        if bas.full():return len(rows),bas
    # deterministic useful extension: witness sets combined with anchors
    # (only used if singleton/pair/triple columns are insufficient).
    for a,p in rows:
        T=tuple(points(a))
        for b,v in an:
            V=[t for t in T if t>=v]
            for k in range(min(3,len(V))+1):
                for sub in combinations(V,k):
                    B=tuple(sorted({b}|{2*b-t for t in sub}))
                    col=vector(B)
                    if col is not None:bas.add(col,("suffix",*B))
                    if bas.full():return len(rows),bas
    return len(rows),bas

def solve(m):
    pref=all_prefixes(m)
    lo,hi=2*m,4*m-2 if m>=2 else 3
    if m>=12:hi=4*m-6
    # Find exact deterministic horizon, using only new finite sizes/fields.
    while hi-lo>1:
        mid=(lo+hi)//2
        if duplicate(pref,m,mid) is None:hi=mid
        else:lo=mid
    dup=duplicate(pref,m,hi-1)
    assert dup is not None
    d0,d1,nlow=dup
    assert signature(d0,dict(pref)[d0],m,hi-1)==signature(d1,dict(pref)[d1],m,hi-1)
    # At already-proved general upper horizon the existing theorem suffices.
    # Otherwise prove full row rank over every field by integral unit pivots.
    if (m>=12 and hi==4*m-6) or (m>=2 and hi==4*m-2):
        result={"m":m,"prefixes":len(pref),"h_st":hi,"h_all_fields":hi,
                "lower_pair":[list(points(d0)),list(points(d1))],
                "upper":"existing general theorem"}
    else:
        n,bas=certify(pref,m,hi)
        result={"m":m,"prefixes":len(pref),"h_st":hi,
                "h_all_fields":hi if bas.full() else None,
                "lower_pair":[list(points(d0)),list(points(d1))],
                "survivors":n,"unit_pivots":bas.rank(),
                "pivots":bas.receipt}
    return result

if __name__=="__main__":
    import sys
    start=int(sys.argv[1]) if len(sys.argv)>1 else 2
    end=int(sys.argv[2]) if len(sys.argv)>2 else 25
    out=[]
    for m in range(start,end+1):
        r=solve(m);out.append(r)
        print({k:v for k,v in r.items() if k!="pivots"},flush=True)
        Path(f"finite_horizons_{start}_{end}.json").write_text(json.dumps(out,indent=2)+"\n")
