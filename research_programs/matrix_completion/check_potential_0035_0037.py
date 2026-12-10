"""Finite exact-field diagnostics for the explicit obstruction and rectangle formula.
Not a proof of generic rank or priority. Fixed seed; no rejected samples.
"""
from itertools import product
from random import Random

def rank(rows, p):
    a = [[x % p for x in row] for row in rows]
    if not a:
        return 0
    r = 0
    for j in range(len(a[0])):
        k = next((k for k in range(r, len(a)) if a[k][j]), None)
        if k is None:
            continue
        a[r], a[k] = a[k], a[r]
        t = pow(a[r][j], -1, p)
        a[r] = [x*t % p for x in a[r]]
        for k in range(r+1, len(a)):
            t = a[k][j]
            if t:
                a[k] = [(x-t*y) % p for x,y in zip(a[k],a[r])]
        r += 1
        if r == len(a):
            break
    return r

def basis(i):
    return [int(j == i) for j in range(6)]
def graphvec(a,b,sgn):
    return [int(j == a)+sgn*int(j == 3+b) for j in range(6)]
S = [[basis(i) for i in range(3,6)], [basis(i) for i in range(3)],
     [graphvec(1,2,1), graphvec(2,1,-1)],
     [graphvec(0,2,1), graphvec(2,0,1)],
     [graphvec(0,1,1), graphvec(1,0,-1)]]

def obstruction_matrix(coeff, d):
    cols = []
    for space, blocks in zip(S, coeff):
        for v in space:
            for k in range(d):
                cols.append([v[i]*blocks[j][l][k] for j in range(2)
                             for l in range(d) for i in range(6)])
    return list(zip(*cols))

def stress_rank(E,X,Y,a,b,p):
    m,n=len(X),len(Y)
    cols=[]
    for i,j in E:
        v=[0]*(a*n+b*m)
        v[a*j:a*j+a]=X[i]
        v[a*n+b*i:a*n+b*i+b]=Y[j]
        cols.append(v)
    return rank(list(zip(*cols)),p) if cols else 0

def check_tyomkyn(k,p,rng):
    # 0=a*, a_i^sigma indices 1..2k, x_i^sigma 2k+1..4k
    a=lambda i,s: 1+2*(i%k)+s
    x=lambda i,s: 1+2*k+2*(i%k)+s
    n=4*k+1
    X=[(1,0)]+[(r+2,1) for r in range(2*k)]
    for i in range(k):
        X.extend([(1,0),(0,1)])
    D=[(X[a(i,0)][0]-X[a(i,1)][0])%p for i in range(k)]
    L=[]; V=[]
    for i in range(k):
        l=[0]*n;l[0]=-1;l[a(i,0)]=pow(D[i],-1,p);l[a(i,1)]=-l[a(i,0)]
        L.append(l)
        pair=[]
        for s in range(2):
            v=[0]*n
            v[a(i,s)]=pow(D[i],-1,p)
            v[a(i+1,s)]=-pow(D[(i+1)%k],-1,p)
            for t in range(2):
                v[x(i,t)]=-sum(v[j]*X[j][t] for j in range(2*k+1))
            pair.append(v)
        V.append(pair)
    for i in range(k):
        assert all((u-v-l+l2)%p==0 for u,v,l,l2 in zip(V[i][0],V[i][1],L[i],L[(i+1)%k]))
    vstar=[sum(V[i][0][r] for i in range(k))%p for r in range(n)]
    assert any(vstar) and not any(vstar[:2*k+1])
    U=L+[pair[0] for pair in V]
    assert rank(U,p)<=2*k
    for v in L+sum(V,[])+[vstar]:
        assert any(z%p for z in v)
        assert all(sum(z*X[i][t] for i,z in enumerate(v))%p==0 for t in range(2))
    E=[]
    for i in range(k):
        for s in range(2):
            E += [(r,1+2*i+s) for r in (a(i,s),a(i+1,s),x(i,0),x(i,1))]
            E += [(r,1+2*k+2*i+s) for r in (0,a(i,0),a(i,1))]
    E += [(x(i,s),0) for i in range(k) for s in range(2)]
    assert len(set(E))==16*k
    # Specialization check is deliberately separate from certificate.
    # X_x row duplicates may lower rank. Never infer generic failure from it.
    Y=[[rng.randrange(p) for _ in range(2)] for _ in range(n)]
    return len(E)-stress_rank(E,X,Y,2,2,p)

def rectangle_trial(p,rng):
    a=rng.randrange(1,4);b=rng.randrange(1,4)
    s=rng.randrange(a+1,a+4);m=s+rng.randrange(1,5)
    n=b+rng.randrange(0,6)
    cols=[]
    for j in range(n):
        outside={i for i in range(s,m) if rng.randrange(2)}
        if j<b:
            inside=set(range(s))
        elif rng.randrange(3)==0:
            allrows=rng.sample(range(m),rng.randrange(a+1))
            inside={i for i in allrows if i<s};outside=set(allrows)-inside
        else:
            inside=set(rng.sample(range(s),rng.randrange(a,s+1)))
        cols.append(inside|outside)
    E=[(i,j) for j,U in enumerate(cols) for i in sorted(U)]
    c=[len(U&set(range(s))) for U in cols]
    d=[sum(i in U and len(U)>a for U in cols) for i in range(s,m)]
    expected=sum(max(t-a,0) for t in c)-b*(s-a)+sum(max(t-b,0) for t in d)
    X=[[rng.randrange(p) for _ in range(a)] for _ in range(m)]
    Y=[[rng.randrange(p) for _ in range(b)] for _ in range(n)]
    actual=len(E)-stress_rank(E,X,Y,a,b,p)
    return actual==expected

def main():
    count=0
    for p in (3,5,7):
        for t in product(range(p),repeat=3):
            coeff=[[[[1]],[[0]]],[[[0]],[[1]]]]+[[[[1]],[[v]]] for v in t]
            got=rank(obstruction_matrix(coeff,1),p)
            assert got==(11 if any(t) else 9),(p,t,got)
            count+=1
    I=[[1,0],[0,1]];Z=[[0,0],[0,0]]
    coeff=[[I,Z],[Z,I],[I,[[1,0],[0,-1]]],[I,[[0,1],[1,0]]],[I,I]]
    for p in (3,5,7,10007):
        assert rank(obstruction_matrix(coeff,2),p)==24
    print("Scalar obstruction:",count,"cases; 4 odd-characteristic amplification ranks verified.")
    rng=Random(235037)
    for p in (10007,10009):
        vals=[check_tyomkyn(k,p,rng) for k in range(2,7)]
        print("Tyomkyn certificate checks k=2..6, prime",p,"specialized nullities",vals)
    for p in (10007,10009):
        failures=sum(not rectangle_trial(p,rng) for _ in range(100))
        print("Common rectangle prime",p,"trials=100 mismatches=",failures)
if __name__=="__main__":
    main()
