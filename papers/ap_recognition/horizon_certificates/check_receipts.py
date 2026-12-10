"""Verify the stored positive finite certificates, without searching for new
horizons or enumerating all suffix columns. This is a separate receipt check."""
from pathlib import Path
from math import gcd
import json
from itertools import combinations
from finite_horizons import all_prefixes,survivors,anchors,points,signature
from explore_residual import pairs,residual,apfree,P
from nearcritical_smith import vector

ROOT=Path(__file__).resolve().parent
def read(n):return json.loads((ROOT/n).read_text(encoding="utf-8-sig"))
class Unit:
    def __init__(self,n):self.n=n;self.cols={}
    def reduce(self,v):
        v={i:x for i,x in enumerate(v) if x}
        for j,c in self.cols.items():
            a=v.pop(j,0)
            if a:
                for k,x in c.items():
                    if k==j:continue
                    y=v.get(k,0)-a*x
                    if y:v[k]=y
                    else:v.pop(k,None)
        return v
    def add(self,v,j):
        v=self.reduce(v)
        a=v.get(j,0)
        assert abs(a)==1,(j,a)
        self.cols[j]={i:a*x for i,x in v.items()}

def masks(S):return sum(1<<x for x in set(S))
def prefix_p(A):return {2*y-x for x,y in combinations(sorted(A),2)}
def lower_pair(m,N,A,B):
    A,B=set(A),set(B)
    assert A!=B and A|B<=set(range(1,m+1)) and apfree(A) and apfree(B)
    assert signature(masks(A),masks(prefix_p(A)),m,N-1)==signature(masks(B),masks(prefix_p(B)),m,N-1)

def verify_horizon(m,N,receipt,lower,gcd_values=None):
    lower_pair(m,N,*lower)
    pref=all_prefixes(m);rows=survivors(pref,m,N)
    an=dict(anchors(m,N))
    def col(desc):
        typ,*arg=desc
        if typ=="anchor":
            b,key=arg;v=an[b];assert v>1
            return [int(not(p>>b&1) and (a>>v)==(key>>v)) for a,p in rows]
        assert typ=="suffix"
        assert set(arg)<=set(range(m+1,N+1)) and apfree(set(arg))
        B=set(arg);mask=masks(B);cross=masks(2*x-y for x,y in combinations(sorted(B),2) if 1<=2*x-y<=m)
        return [int(not(p&mask or a&cross)) for a,p in rows]
    bas=Unit(len(rows))
    for j,d in receipt:
        assert j not in bas.cols
        bas.add(col(d),j)
    if len(bas.cols)==len(rows):return len(rows)
    assert gcd_values is not None and len(bas.cols)+1==len(rows)
    j=next(iter(set(range(len(rows)))-set(bas.cols)))
    g=0
    for _,desc in gcd_values:
        v=bas.reduce(col(desc))
        assert set(v)<={j}
        g=gcd(g,v.get(j,0))
        if g==1:break
    assert g==1
    return len(rows)

if __name__=="__main__":
    raw={x["m"]:x for x in read("finite_horizons_2_24.json")}
    ints={x["m"]:x for x in read("all_fields_8_14.json")}
    last={x["m"]:x for x in read("last_unit_quotients.json")}
    for m in range(2,15):
        d=raw[m];N=d["h_st"]
        u=last.get(m,ints.get(m,d))
        assert u.get("N",N)==N
        n=verify_horizon(m,N,u["pivots"],d["lower_pair"],u.get("last_values"))
        print("horizon receipt",m,N,n,flush=True)
    d=read("horizon_15.json")
    print("horizon receipt",15,d["N"],verify_horizon(15,d["N"],d["pivots"],d["lower_pair"]),flush=True)
    for d in read("all_fields_19_22_short.json"):
        print("horizon receipt",d["m"],d["N"],verify_horizon(d["m"],d["N"],d["pivots"],d["lower_pair"]),flush=True)
    for d in read("complete_seeds.json"):
        m=d["m"];C,T=set(d["C"]),set(d["T"]);H=m-1
        assert C^T=={3,5} and max(C)==max(T)==H and 0 in C and apfree(C) and apfree(T)
        df=lambda X,Y:{2*x-y for x in X for y in Y}
        assert set(range(-H,2*H+1))<=df(C,C)&df(C,T)
        assert set(range(H+1,2*H+1))<=df(T,T)
    for d in read("nearcritical_smith_14_44.json"):
        m=d["m"];N=4*m-7;ps=list(pairs(m));data=[(residual(a,m,N),residual(b,m,N)) for a,b in ps]
        assert len(ps)==d["pairs"] and sum(a==b for a,b in data)==d["zero_rows"]
        nz=[(a,b) for a,b in data if a!=b];bas=Unit(len(nz))
        for j,desc in d["pivots"]:
            assert desc[0]=="suffix" and j not in bas.cols
            v=vector(nz,desc[1:]);assert v is not None
            bas.add(v,j)
        assert len(bas.cols)==len(nz)
    # Additional zero-row lower witnesses at 44, not a full Smith claim.
    a={1,2,4,5,12,14,15,31,32,34,35,40,41,43,44}
    b={1,2,4,5,12,13,15,16,32,33,35,40,41,43,44}
    for A in (a,b):
        lower_pair(44,4*44-6,A,(A-{4})|{6})
    print("PASS stored positive certificates, seed covers, and rank reduction receipts")
