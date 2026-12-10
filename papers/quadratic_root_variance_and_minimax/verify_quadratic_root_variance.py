"""Exact interval certificate for quadratic hidden tree factors.

This program uses integer arithmetic only. Interval endpoints are integer
multiples of 2**-40, and every multiplication rounds outwards. A box
is removed only by a necessary condition, an impossible weight sign,
or a certified strictly positive polynomial difference. Every split covers
its parent. The asserted completed counts and depth bounds are
reproducibility checks, not assumptions used to certify inequalities.
"""
from math import comb, gcd

SCALE = 1 << 40

def constant(n):
    return n*SCALE, n*SCALE

def add(a,b):
    return a[0]+b[0], a[1]+b[1]

def neg(a):
    return -a[1], -a[0]

def sub(a,b):
    return add(a,neg(b))

def mul(a,b):
    v=[x*y for x in a for y in b]
    return min(v)//SCALE, -((-max(v))//SCALE)

def scale(a,n):
    if n>=0:
        return n*a[0],n*a[1]
    return n*a[1],n*a[0]

def square(a):
    lo=0 if a[0]<=0<=a[1] else min(a[0]**2,a[1]**2)//SCALE
    hi=-((-max(a[0]**2,a[1]**2))//SCALE)
    return lo,hi

def power(a,n):
    if n==0: return constant(1)
    if n==1: return a
    if n%2==0: return square(power(a,n//2))
    return mul(a,power(a,n-1))

def evaluate(coeff,u):
    v=constant(0)
    for c in reversed(coeff):
        v=add(mul(v,u),constant(c))
    return v

def trim(a):
    while len(a)>1 and a[-1]==0:
        a.pop()
    return a

def cheb_u(k):
    assert k>=0
    a=[1]
    if k==0: return a
    b=[0,2]
    for j in range(2,k+1):
        c=[0]+[2*v for v in b]
        for i,v in enumerate(a):
            c[i]-=v
        a,b=b,trim(c)
    return b

def exact_division(a,b):
    a=a[:]
    q=[0]*(len(a)-len(b)+1)
    for k in range(len(q)-1,-1,-1):
        c,rem=divmod(a[k+len(b)-1],b[-1])
        assert rem==0
        q[k]=c
        for i,v in enumerate(b):
            a[k+i]-=c*v
    assert all(v==0 for v in a)
    return q

def choose(n,k):
    return comb(n,k) if 0<=k<=n else 0

def certified(t,u,n,i,j,coeff):
    one=constant(1)
    t2=square(t)
    tu=mul(t,u)
    # H=2D^2 (logarithmic curvature minus 1/2).
    H=sub(sub(scale(t2,8),square(add(one,t2))),
          scale(mul(t2,square(u)),4))
    if H[1]<0:
        return True
    # (1+y)^(n-3) q(y) has nonnegative coefficients.
    for k in range(n):
        wc=add(sub(constant(choose(n-3,k)),
                   scale(tu,2*choose(n-3,k-1))),
               scale(t2,choose(n-3,k-2)))
        if wc[1]<0:
            return True
    D=sub(add(one,t2),scale(tu,2))
    w=[evaluate(coeff[0],u),
       neg(mul(power(t,i),evaluate(coeff[1],u))),
       mul(power(t,j),evaluate(coeff[2],u))]
    # A common nonzero multiple of these three weights must be
    # nonnegative. Test both sign orientations independently.
    for sign in (1,-1):
        v=[scale(x,sign) for x in w]
        if any(x[1]<0 for x in v):
            continue
        A,B,C=[(max(x[0],0),x[1]) for x in v]
        variance_num=add(add(scale(mul(A,B),i*i),
                             scale(mul(A,C),j*j)),
                         scale(mul(B,C),(j-i)**2))
        left=scale(mul(square(D),variance_num),2)
        right=mul(H,square(add(add(A,B),C)))
        if left[0]<=right[1]:
            return False
    return True

def verify(n):
    total=0
    deepest=0
    # Reflection allows t<=1. H>=0 implies t>2/5.
    # This dyadic interval contains the exact rational endpoint 2/5.
    for j in range(2,n+1):
        for i in range(1,j):
            g=gcd(i,j)
            den=cheb_u(g-1)
            coeff=[exact_division(cheb_u(k),den)
                   for k in (j-i-1,j-1,i-1)]
            stack=[((2*SCALE//5,SCALE),(-SCALE,SCALE),0)]
            count=0
            depth=0
            while stack:
                t,u,d=stack.pop()
                count+=1
                depth=max(depth,d)
                # Hard guard: failure is not interpreted as proof.
                assert d<=24 and count<=100000
                if certified(t,u,n,i,j,coeff):
                    continue
                if 2*(t[1]-t[0])>=u[1]-u[0]:
                    m=(t[0]+t[1])//2
                    assert t[0]<m<t[1]
                    stack.append(((t[0],m),u,d+1))
                    stack.append(((m,t[1]),u,d+1))
                else:
                    m=(u[0]+u[1])//2
                    assert u[0]<m<u[1]
                    stack.append((t,(u[0],m),d+1))
                    stack.append((t,(m,u[1]),d+1))
            total+=count
            deepest=max(deepest,depth)
            print(n,i,j,count,depth)
    print("CERTIFIED",n,total,deepest)
    return total,deepest

if __name__=="__main__":
    assert verify(7)==(21037,17)
    assert verify(8)==(59794,19)
    print("PASS: all admissible parameter boxes and support triples")
