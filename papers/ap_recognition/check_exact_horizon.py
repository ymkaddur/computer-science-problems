"""Exact finite certificates for stage 5; no third-party dependency."""
from itertools import combinations, product
from collections import Counter

def free(S):
    S = set(S)
    return all(2*b-a not in S for a,b in combinations(sorted(S),2))

C={0,1,3,4,10,11,13,14,36,37,39,40,45,46,48,49}
T={0,1,4,11,12,14,15,34,35,38,39,45,47,48}
T0,T1=T|{3},T|{5}
for s in (C,T0,T1):
    assert free(s)
    assert set(range(99)) <= {2*c-t for c in C for t in s}
assert T0^T1 == {3,5}

expected={
    (0,1,1): {"12","126","125","1256","124","1245"},
    (1,0,1): {"1346"},
    (1,1,0): {"34","346","236","2356","145","134","1346","1256","1245"}
}
for hi in product((0,1),repeat=3):
    if all(hi): continue
    a,b,c=hi
    rows=[]
    for lo in product((0,1),repeat=6):
        x=[0,*lo]
        if not free(i for i in range(1,7) if x[i]): continue
        if not (a*x[3] or b*x[1]):continue
        if not (a*x[4] or b*x[2]):continue
        if not (a*x[5] or b*x[3] or c*x[1]):continue
        if not (a*x[6] or b*x[4] or c*x[2]):continue
        rows.append("".join(str(i) for i in range(1,7) if x[i]))
    assert set(rows)==expected.get(hi,set())
    # independent verification of all singleton elimination steps
    rem=set(rows)
    for j in (1,2,0):
        v=max(1,6-2*j)
        groups={}
        for A in rem:
            if j and a and str(j) in A:continue
            key=tuple(i for i in A if int(i)>=v)
            groups.setdefault(key,[]).append(A)
        rem -= {g[0] for g in groups.values() if len(g)==1}
    # some classifications require a specific order: j=2 before j=0
    assert not rem,(hi,rem)

def masks(n):
    edges=[(1<<a)|(1<<(a+d))|(1<<(a+2*d))
           for d in range(1,(n+1)//2) for a in range(n-2*d)]
    return [s for s in range(1<<n) if all(s&e!=e for e in edges)]

def matrix(m,n):
    L,R=masks(m),masks(n-m)
    valid=set(masks(n))
    return L,R,[[int(a|(b<<m) in valid) for b in R] for a in L]

def unit_pivots(rows):
    M=[list(r) for r in rows]
    n,m=len(M),len(M[0])
    r=0
    while r<min(n,m):
        ij=next(((i,j) for i in range(r,n) for j in range(r,m)
                 if abs(M[i][j])==1),None)
        if ij is None:break
        i,j=ij
        M[r],M[i]=M[i],M[r]
        for row in M:row[r],row[j]=row[j],row[r]
        if M[r][r]==-1:M[r]=[-x for x in M[r]]
        for i in range(r+1,n):
            a=M[i][r]
            M[i]=[x-a*y for x,y in zip(M[i],M[r])]
        for j in range(r+1,m):
            a=M[r][j]
            for i in range(n):M[i][j]-=a*M[i][r]
        r+=1
    assert all(M[i][j]==int(i==j) for i in range(n) for j in range(m)
               if i<r or j<r)
    return r,[row[r:] for row in M[r:]]

L,R,H=matrix(4,7)
assert len({tuple(r) for r in H})==8
rows={a:r for a,r in zip(L,H)}
assert all(-rows[3][j]+rows[6][j]-rows[12][j]+rows[8][j]-rows[9][j]+rows[13][j]==0
           for j in range(len(R)))
assert unit_pivots(H)[0]==7
L,R,H=matrix(6,12)
assert len(H)==len(H[0])==40
assert len({tuple(r) for r in H})==35
r,M=unit_pivots(H)
assert r==31
cols=[j for j in range(len(M[0])) if any(row[j] for row in M)]
block=[[row[j] for j in cols] for row in M if any(row)]
assert block==[[3,-3],[-2,5],[3,-3]]
assert 3*5-(-3)*(-2)==9

# A distinct independent check of the mixed-radix lift at two scales.
for p in (3,9):
    S={0}
    q=1
    while q<p:
        S|={x+q for x in S};q*=3
    m=(99*p+1)//2
    As=[]
    for t in (T0,T1):
        A={x+1 for x in t}|{99*s+c+1 for s in S if s for c in C}
        assert free(A) and max(A)==m
        P={2*b-a for a,b in combinations(sorted(A),2) if 2*b-a>m}
        assert P==set(range(m+1,2*m))
        As.append(A)
    assert As[0]^As[1]=={4,6}
    print("exact-horizon witness",m,4*m-6,len(As[0]),len(As[1]))
print("PASS: new seed covers; 448 local bit cases; unit pivots and Smith block.")
