"""Exact Smith certificate for near-critical swap pairs; small residual only."""
from explore_residual import *
from finite_horizons import UnitBasis
from pathlib import Path
import json

def vector(data,B):
    B=set(B)
    if not apfree(B):return
    def accept(sig):
        p,q=sig
        return not(p&B or any(x in B and y in B for x,y in q))
    return [int(accept(x))-int(accept(y)) for x,y in data]

def solve(m):
    N=4*m-7
    pairs_m=list(pairs(m))
    data=[(residual(a,m,N),residual(b,m,N)) for a,b in pairs_m]
    z=[i for i,(p,q) in enumerate(data) if p==q]
    for i,((P0,Q0),(P1,Q1)) in enumerate(data):
        assert (i in z)==(P0==P1 and set(range(m+2,2*m))<=P0)
    nz=[(x,y) for x,y in data if x!=y]
    bas=UnitBasis(len(nz))
    for k in range(1,5):
        if bas.full():break
        for B in combinations(range(m+1,N+1),k):
            v=vector(nz,B)
            if v is not None:bas.add(v,("suffix",*B))
            if bas.full():break
        bas.settle()
    return {"m":m,"pairs":len(data),"zero_rows":len(z),
            "nonzero_rows":len(nz),"unit_pivots":bas.rank(),
            "complete_smith":bas.full(),
            "zero_pairs":[[sorted(a),sorted(b)] for i,(a,b) in enumerate(pairs_m) if i in z],
            "pivots":bas.receipt}
if __name__=="__main__":
    ans=[]
    for m in range(14,45):
        r=solve(m)
        ans.append(r)
        print({k:v for k,v in r.items() if k not in ("pivots","zero_pairs")},flush=True)
        Path("nearcritical_smith_14_44.json").write_text(json.dumps(ans,indent=2)+"\n")
