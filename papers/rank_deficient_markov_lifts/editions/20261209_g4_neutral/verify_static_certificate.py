"""Exact rational certificate for the degree-five static obstruction.
No dependencies outside Python standard library. No data/model operations."""
from fractions import Fraction as F
from math import comb

def add(a,b):
    return [sum((a[i] if i<len(a) else 0,b[i] if i<len(b) else 0)) for i in range(max(len(a),len(b)))]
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
def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a
x=[F(0),F(1)]
u=[F(1),F(-1)]
a,b=F(113,1000),F(189,500)
P=scale(mul(mul(x,power(u,2)),power([-F(17,25),F(1)],2)),F(25,2))
Q=scale(mul(mul(power(x,2),u),power([-F(43,50),F(1)],2)),F(137,5))
P1=x
for h,p in [(a,P),(b,Q),(1-b,reflect(Q)),(1-a,reflect(P))]:
    P1=add(P1,scale(p,-h))
assert P1[0]==0
P1x=trim(P1[1:])
assert P1x==[F(v,6250000) for v in [80132,-801271,5484264,-17196875,18683750]]
W=mul(x,u)
W=add(W,scale(add(P,reflect(P)),-a*(1-a)))
W=trim(add(W,scale(add(Q,reflect(Q)),-b*(1-b))))
assert W==trim(scale(mul(mul(x,u),[F(1839988271),F(-4247449975),F(4247449975)]),F(1,6250000000)))
gap=add([F(1,30)],scale(W,-1))
def min_bernstein(poly,m=8,d=4):
    assert len(poly)<=d+1
    vals=[]
    for j in range(m):
        l=F(j,m); w=F(1,m)
        c=[sum((poly[k]*comb(k,i)*l**(k-i)*w**i for k in range(i,len(poly))),F(0)) for i in range(d+1)]
        vals.extend(sum((c[i]*F(comb(k,i),comb(d,i)) for i in range(k+1)),F(0)) for k in range(d+1))
    return min(vals),len(vals)
m1,n1=min_bernstein(P1x); m2,n2=min_bernstein(gap)
assert (m1,n1)==(F(27509943,12800000000),40)
assert (m2,n2)==(F(25633134481,19200000000000),40)
assert m1>0 and m2>0
assert F(199,200)*F(1,30)+F(1,200)*F(1,4)==F(413,12000)<F(1,28)
print("Exact coefficient identities and 80 Bernstein coefficient inequalities verified.")
print("Minimum coefficients:",m1,m2)
print("Strictly positive mixture variance bound:",F(413,12000))
