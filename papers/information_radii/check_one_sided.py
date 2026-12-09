"""Independent exact polynomial checks of the rank-two row-class criterion.
Uses only Python fractions and sparse polynomial dictionaries."""
from fractions import Fraction as Q
from itertools import product
from check_tree_readers import Basis,mat,mul,inv,eye,flat

def pclean(a):return {m:c for m,c in a.items() if c}
def pplus(a,b):
    c=dict(a)
    for m,x in b.items():c[m]=c.get(m,0)+x
    return pclean(c)
def pscale(k,a):return pclean({m:k*c for m,c in a.items()})
def pmul(a,b):
    c={}
    for m,x in a.items():
        for n,y in b.items():
            w=tuple(sorted(m+n))
            c[w]=c.get(w,0)+x*y
    return pclean(c)
def pprod(seq):
    a={():Q(1)}
    for b in seq:a=pmul(a,b)
    return a
def pvalue(a,u):
    from functools import reduce
    from operator import mul
    return sum(c*reduce(mul,(u[i] for i in m),Q(1)) for m,c in a.items())
def linear_comb(coeff,polys):
    out={}
    for c,p in zip(coeff,polys):out=pplus(out,pscale(c,p))
    return out
def generic(P,s):
    U=[[{(2*i+j,):Q(1)} for j in range(2)] for i in range(s)]
    V=[[linear_comb(row,[U[k][j] for k in range(s)]) for j in range(2)] for row in P]
    f=pplus(pmul(V[0][0],V[1][1]),pscale(-1,pmul(V[0][1],V[1][0])))
    adj=[[V[1][1],pscale(-1,V[0][1])],[pscale(-1,V[1][0]),V[0][0]]]
    # tr(A U adj(V)), coefficient of A[i,k] is (U adj(V))[k,i].
    N=[pplus(pmul(U[k][0],adj[0][i]),pmul(U[k][1],adj[1][i]))
       for i in range(2) for k in range(s)]
    return f,N

def nullspace(P):
    a=[list(row) for row in P];m,n=len(a),len(a[0]);piv=[];k=0
    for j in range(n):
        i=next((i for i in range(k,m) if a[i][j]),None)
        if i is None:continue
        a[k],a[i]=a[i],a[k]
        p=a[k][j];a[k]=[x/p for x in a[k]]
        for i in range(m):
            if i!=k:
                c=a[i][j];a[i]=[x-c*y for x,y in zip(a[i],a[k])]
        piv.append(j);k+=1
        if k==m:break
    out=[]
    for j in set(range(n))-set(piv):
        v=[Q(0)]*n;v[j]=Q(1)
        for i,k in enumerate(piv):v[k]=-a[i][j]
        out.append(v)
    return out

def compare(Ps):
    s=len(Ps[0][0]);k=len(Ps);size=2*s*k
    data=[generic(P,s) for P in Ps]
    den=[x[0] for x in data]
    assert all(den)
    # Choose a rational point with nonzero denominators.
    for t in range(1,100):
        u=tuple(Q(1 if j==0 else t**i) for i in range(s) for j in range(2))
        if all(pvalue(f,u) for f in den):break
    else:raise AssertionError("no test reference")
    full=pprod(den)
    coeff={}
    for g,(f,nums) in enumerate(data):
        other=pprod(x for h,x in enumerate(den) if h!=g)
        for i,N in enumerate(nums):
            c=pvalue(N,u)/pvalue(f,u)
            pol=pplus(pmul(N,other),pscale(-c,full))
            for mon,val in pol.items():
                coeff.setdefault(mon,[Q(0)]*size)[g*2*s+i]+=val
    direct=[]
    for g,P in enumerate(Ps):
        for v in nullspace(P):
            for i in range(2):
                row=[Q(0)]*size;idx=g*2*s+i*s
                row[idx:idx+s]=v;direct.append(row)
    x,y=Basis(),Basis()
    for v in coeff.values():x.add(v)
    for v in direct:y.add(v)
    assert len(x)==len(y)
    assert not any(x.add(v) for v in direct)
    assert not any(y.add(v) for v in coeff.values())
    return k,s,len(coeff),len(direct),len(x)

if __name__=="__main__":
    # Full-rank observations on two tree edges and mixed closing row.
    H1=mat([[1,1],[0,1]]);J1=mat([[2,0],[-1,1]])
    H2=mat([[1,-1],[0,1]]);J2=mat([[2,0],[1,1]])
    for H,J in ((H1,J1),(H2,J2)):
        assert H[0][0]==1 and H[1][0]==0 and J[0][1]==0 and J[1][1]==1
        inv(H);inv(J)
    assert tuple((a+b)/2 for a,b in zip(mul(H1,J1)[0],mul(H2,J2)[0]))==(1,0)
    assert (J1[0][0]+J2[0][0])/2==2
    print("strict cyclic affine-slice witness verified")
    fixtures=[
      [mat([[1,0,0],[0,1,0]]),mat([[1,0,0],[0,0,1]])],
      [mat([[1,0,0],[0,1,0]]),mat([[1,0,0],[0,0,1]]),mat([[1,0,0],[0,1,1]])],
      [mat([[1,0,0,0],[0,1,0,0]]),mat([[1,0,0,0],[0,0,1,0]]),mat([[1,0,0,0],[0,0,0,1]])],
      [mat([[1,1,0,0],[0,1,1,0]]),mat([[0,1,0,1],[1,0,1,0]])]
    ]
    for Ps in fixtures:
        print("classes,dim S,polynomial rows,row-space rows,rank:",compare(Ps))
    print("PASS exact polynomial and row-space constraint spans")
