"""New exact certificates: negative seed coverage, variable extensions,
and the one-step-below-horizon integral reduction."""
from itertools import combinations

def free(A):
    return not any(2*b-a in A for a,b in combinations(sorted(A),2))

def diff(A,B):
    return {2*a-b for a in A for b in B}

C={0,1,3,4,10,11,13,14,36,37,39,40,45,46,48,49}
T={0,1,4,11,12,14,15,34,35,38,39,45,47,48}
S0,S1=T|{3},T|{5}
assert set(range(-49,0))<=diff(C,C)
for S in (S0,S1):
    assert set(range(-23,0))<=diff(C,S)

def extend(C,A,B,H,L):
    high={L+x for x in C}
    return C|high,A|high,B|high,H+L

def verify(C,A,B,H):
    assert C|A|B<=set(range(H+1))
    assert 0 in C and max(C)==max(A)==max(B)==H
    assert A^B=={3,5}
    assert all(free(X) for X in (C,A,B))
    assert all(set(range(-H,2*H+1))<=diff(C,X) for X in (C,A,B))
    assert all(set(range(H+1,2*H+1))<=diff(X,X) for X in (A,B))

for L in range(99,123):
    verify(*extend(C,S0,S1,49,L))
for L in (99,110,122):
    c,a,b,h=extend(C,S0,S1,49,L)
    for nextL in (2*h+1,3*h+1):
        verify(*extend(c,a,b,h,nextL))

a,b=148,171
intervals=[(a,b)]
for _ in range(4):
    assert all(3*(H+1)+1<=4*H+2 for H in range(a,b))
    a,b=3*a+1,4*b+1
    intervals.append((a,b))
assert intervals==[(148,171),(445,685),(1336,2741),(4009,10965),(12028,43861)]
assert b>=3*a

expected={
    (0,1):(7,[4,1],{(1,2,4,5),(1,2,5,6)}),
    (0,2):(1,[1],set()),
    (1,2):(4,[4],set()),
    (0,1,3):(9,[6,1],{(1,2,4,5),(1,2,5,6)}),
    (0,2,3):(1,[1],set())
}
table={}
for hm in range(16):
    J={i for i in range(4) if (hm>>i)&1}
    if not free(J):continue
    def blocked(A,j):return any(j-2*t in A for t in J)
    candidates=[]
    for lm in range(128):
        A=frozenset(i+1 for i in range(7) if (lm>>i)&1)
        if free(A) and all(blocked(A,j) for j in range(3,8)):
            candidates.append(A)
    if not candidates:continue
    groups=[]
    for j in range(3):
        v=max(1,7-2*j)
        d={}
        for A in candidates:
            if not blocked(A,j):
                d.setdefault(tuple(sorted(x for x in A if x>=v)),set()).add(A)
        groups.extend(d.values())
    rem=set(candidates);peeled=[]
    while True:
        singles={next(iter(rem&G)) for G in groups if len(rem&G)==1}
        if not singles:break
        peeled.append(len(singles));rem-=singles
    residual={tuple(sorted(A)) for A in rem}
    table[tuple(sorted(J))]=(len(candidates),peeled,residual)
    if rem:
        assert len(rem)==2
        assert rem in groups or any(G&rem==rem for G in groups)
        assert any(not blocked(A,0) for A in rem)
        assert len({tuple(x for x in A if x>=7) for A in rem})==1
assert table==expected
print("PASS: new negative seed covers, 30 variable-block extensions, five width intervals, exact near-critical peeling table")
