"""Exact coefficient certificate for a nonrealizable static quintic.

Only standard-library rational arithmetic. The construction is the
six-coordinate mixture in the companion static-quintic manuscript.
This checks a single forbidden stochastic transition directly.
"""
from fractions import Fraction as F
from math import comb

def add(a,b):
    return [sum((a[i] if i<len(a) else 0,b[i] if i<len(b) else 0))
            for i in range(max(len(a),len(b)))]
def scale(a,s): return [s*v for v in a]
def mul(a,b):
    out=[F(0)]*(len(a)+len(b)-1)
    for i,v in enumerate(a):
        for j,w in enumerate(b): out[i+j]+=v*w
    return out
def power(a,k):
    r=[F(1)]
    for _ in range(k): r=mul(r,a)
    return r
def reflect(a):
    r=[F(0)]
    for i,c in enumerate(a): r=add(r,scale(power([F(1),F(-1)],i),c))
    return r
def pad(a):
    assert len(a)<=6
    return a+[F(0)]*(6-len(a))
x,u=[F(0),F(1)],[F(1),F(-1)]
a,b=F(113,1000),F(189,500)
P=scale(mul(mul(x,power(u,2)),power([-F(17,25),F(1)],2)),F(25,2))
Q=scale(mul(mul(power(x,2),u),power([-F(43,50),F(1)],2)),F(137,5))
P1=x
for h,p in [(a,P),(b,Q),(1-b,reflect(Q)),(1-a,reflect(P))]:
    P1=add(P1,scale(p,-h))
base=[reflect(P1),P,Q,reflect(Q),reflect(P),P1]
mix=[power(u,2)]+[scale(mul(x,u),F(1,2))]*4+[power(x,2)]
cols=[pad(add(scale(p,F(199,200)),scale(q,F(1,200))))
      for p,q in zip(base,mix)]
C=[[cols[j][i] for j in range(6)] for i in range(6)]
h=[0,a,b,1-b,1-a,1]
assert [sum(row) for row in C]==[1,0,0,0,0,0]
assert [sum(v*w for v,w in zip(row,h)) for row in C]==[0,1,0,0,0,0]
# Solve C K = diag(s^i) C by exact elimination.
s=F(9,10)
rhs=[[s**i*v for v in row] for i,row in enumerate(C)]
A=[row[:]+brow[:] for row,brow in zip(C,rhs)]
det=F(1)
for k in range(6):
    pivot=next(i for i in range(k,6) if A[i][k])
    if pivot!=k:
        A[k],A[pivot]=A[pivot],A[k];det=-det
    v=A[k][k];det*=v
    A[k]=[w/v for w in A[k]]
    for i in range(6):
        if i!=k:
            v=A[i][k]
            A[i]=[u-v*w for u,w in zip(A[i],A[k])]
assert det==F(483991544549181423609,40000000000000000)
assert [row[:6] for row in A]==[[F(i==j) for j in range(6)] for i in range(6)]
K=[row[6:] for row in A]
assert [[sum(C[i][k]*K[k][j] for k in range(6))
         for j in range(6)] for i in range(6)]==rhs
assert K[4][2]==-F(2083911944072719248,20267690806884765625)
assert K[4][2]<0
print("PASS: exact normalization, mean, invertibility, unique transition and negative entry.")
print("det C =",det)
print("K[5,3] (one-based) =",K[4][2])
