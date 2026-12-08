"""Exact finite checks of robust selection and its oracle obstruction."""
from fractions import Fraction as F
from itertools import product
from random import Random

def robust_direct(a,l,u,S,strict):
    H=len(a)
    inside=tuple(S)
    outside=tuple(j for j in range(len(a[0])) if j not in S)
    def cmp(x,y):
        return x>y if strict else x>=y
    for c in product(*[(l[h],u[h]) for h in range(H)]):
        f=[max(a[h][j]-c[h] for h in range(H)) for j in range(len(a[0]))]
        if not cmp(min(f[i] for i in inside),max(f[j] for j in outside)):
            return False
    return True

def robust_fast(a,l,u,S,strict):
    H=len(a)
    v=[max(row[j] for j in range(len(row)) if j not in S) for row in a]
    for i in S:
        ranks=sorted(range(H),key=lambda g:a[g][i]-u[g],reverse=True)
        for h in range(H):
            c=a[h][i]
            if H>1:
                g=ranks[1] if ranks[0]==h else ranks[0]
                c=max(c,l[h]+a[g][i]-u[g])
            if (c<=v[h]) if strict else (c<v[h]):
                return False
    return True

def winner(rows,m):
    scores=[max(row[i]/sum(row) for row in rows for i in range(j*m,(j+1)*m)) for j in range(2)]
    assert scores[0]!=scores[1]
    return int(scores[1]>scores[0])

def summary(rows,m):
    return tuple(tuple(max(row[j*m:(j+1)*m]) for j in range(2)) for row in rows)

def check_oracle(m):
    a=[F(1,16)]*(2*m)
    b=a.copy()
    a[0],a[m]=F(1),F(1,4)
    b[0],b[m]=F(1,4),F(1)
    b[1]+=F(1,32)
    assert winner((a,b),m)==0
    z=summary((a,b),m)
    for i in range(2*m):
        if i in (0,m):continue
        aa=a.copy()
        aa[i]+=F(1,16)
        assert summary((aa,b),m)==z
        assert winner((aa,b),m)==1
    return 2*m-2

if __name__=="__main__":
    rng=Random(20261208)
    count=0
    for H in range(1,7):
        for _ in range(250):
            B=rng.randrange(2,9)
            a=[[rng.randrange(-7,8) for j in range(B)] for h in range(H)]
            l=[rng.randrange(-4,5) for h in range(H)]
            u=[x+rng.randrange(0,7) for x in l]
            S=set(rng.sample(range(B),rng.randrange(1,B)))
            for strict in (False,True):
                assert robust_direct(a,l,u,S,strict)==robust_fast(a,l,u,S,strict)
                count+=1
    variants=sum(check_oracle(m) for m in range(2,42))
    print("PASS exact robust tests:",count,"single-coordinate reversal variants:",variants)
