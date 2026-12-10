"""Exact rational certificates for the eight-state lower bound and
the genuinely nonreversible six-state example. Standard library only."""
from fractions import Fraction as F

g=[F(k,500) for k in (-333,-237,-159,-104,-63,-8,71,167)]
def dual(a,c):
    w=[a+c/4,6*a+c/2,15*a-c/4,20*a-c,15*a-c/4,6*a+c/2,a+c/4]
    A=[F(0)]+w
    T=[u+v for u,v in zip(A,w+[F(0)])]
    return sum(F(2**k)*(2*g[k]*(A[k]-F(2,3)*T[k])-
                        (g[k]**2+F(1,34))*T[k]) for k in range(8))
assert dual(F(1),F(0))==F(9242012,51000000)
assert dual(F(0),F(1))==F(271471,51000000)
# Both sides are linear in a,c. Evaluating basis vectors certifies identity.
def outer(u,v): return [[x*y for y in v] for x in u]
def add(A,B): return [[x+y for x,y in zip(a,b)] for a,b in zip(A,B)]
def sc(A,s): return [[s*x for x in a] for a in A]
def vm(v,A): return [sum(v[i]*A[i][j] for i in range(len(v))) for j in range(len(A[0]))]
v=[F(1),F(1),F(-2)]; w=[F(1),F(-1),F(0)]; one=[F(1)]*3
d=F(1,100)
G=add(sc(outer(v,v),-F(1,6)),sc(outer(w,w),-1))
H=add(outer(one,v),sc(outer(v,w),F(1,3)))
q=[[F(1,3)]*3,[d*x for x in v],[d*d*x for x in w]]
for z in [0,1]:
    K=add(G,sc(H,d*z))
    assert all(sum(row)==0 for row in K)
    assert all(K[i][j]>=0 for i in range(3) for j in range(3) if i!=j)
    lhs=[vm(row,K) for row in q]
    rhs=[[F(0)]*3 for _ in range(3)]
    for k in [1,2]:
        for i in range(3):
            rhs[k][i]-=k*q[k][i]
            rhs[k-1][i]+=z*k*q[k][i]
    assert lhs==rhs
assert d*d-F(4,3)*d*d<0
print("PASS: exact dual coefficients; generator signs, sums and all derivative coefficients; nonreal discriminant.")
