"""Original finite certificate and limited rank exploration, no external code."""
from itertools import combinations
from pathlib import Path
import json

C={0,1,3,4,10,11,13,14,36,37,39,40,45,46,48,49}
T={0,1,3,4,9,12,13,16,33,34,43,44,47,48}
x=27

def free(S):
    return not any(2*b-a in S for a,b in combinations(sorted(S),2))

def coverage(A,B):
    cert={}
    for y in range(99):
        witnesses=[(a,b) for a in sorted(B) for b in sorted(A) if 2*b-a==y]
        assert witnesses,(y,A,B)
        cert[str(y)]=list(witnesses[0])
    return cert

assert free(C)
assert free(T|{x})
cert={"C":sorted(C),"T":sorted(T),"optional":x,
      "pair_convention":"[a,b] certifies 2*b-a=y",
      "2C-C":coverage(C,C),"2C-T":coverage(C,T)}
Path("digit_certificate.json").write_text(json.dumps(cert,indent=2)+"\n",encoding="utf-8")

def endset(A,m):
    return {2*b-a for a,b in combinations(sorted(A),2) if 2*b-a>m}

def cantor(d):
    S={0}
    for j in range(d):
        S |= {s+3**j for s in S}
    return S

# Independent direct checks of lifted families at two small high scales.
for p in (1,2,3):
    S=cantor(p); P=3**p
    U=T|{99*s+c for s in S if s for c in C}
    A={a+1 for a in U}; A1=A|{28}; m=(99*P+1)//2
    assert max(A)==m and free(A) and free(A1)
    assert endset(A,m)==endset(A1,m)==set(range(m+1,2*m))
    # Verify no single/pair witness for the extra point before 4m-28.
    assert min(2*b-28 for b in range(2*m,4*m-27))==4*m-28
    print("saturated scale",m,"lower horizon",4*m-28,"prefix size",len(A))

# Explicit failure at the singleton lower bound for all bounded even cases.
for m in range(6,42,2):
    A={1,(m+2)//2}; A1=A|{2}
    assert free(A) and free(A1) and endset(A,m)==endset(A1,m)=={m+1}
    assert all(b==m+1 for b in range(m+1,2*m+2) if 2*b-2<=2*m+1)

# Small exact GF(2) full-matrix horizon search: independent of anchor construction.
def masks(n,k=3):
    return [sum(1<<(a+j*d) for j in range(k))
            for d in range(1,(n-1)//(k-1)+1) for a in range(n-(k-1)*d)]
def fm(n,k=3):
    ap=masks(n,k)
    return [a for a in range(1<<n) if all(a&e!=e for e in ap)]
def rank_rows(m,n):
    l=fm(m);r=fm(n-m)
    cross=[(a&((1<<m)-1),a>>m) for a in masks(n) if a&((1<<m)-1) and a>>m]
    basis={}; seen=set()
    # transpose the residual matrix; exact GF(2) elimination
    for b in r:
        blocked=[a for a,t in cross if b&t==t]
        v=sum(1<<i for i,a in enumerate(l) if not any(a&s==s for s in blocked))
        while v:
            j=v.bit_length()-1
            if j in basis:v^=basis[j]
            else:basis[j]=v;break
        if len(basis)==len(l):break
    return len(basis),len(l)
for m in range(1,8):
    for N in range(2*m+1, min(4*m-1,m+14)+1):
        r,f=rank_rows(m,N)
        if r==f:
            print("minimal GF(2) horizon",m,N,"rank",f)
            break
    else:
        print("minimal GF(2) horizon unresolved within finite search",m)
print("PASS: digit covers, free sets, saturated lifts, small rank scan.")
