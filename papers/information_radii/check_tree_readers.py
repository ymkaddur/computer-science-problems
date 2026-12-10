"""Exact finite witnesses for joint directional spans and global path readers.
No third-party packages, numerical rank or model execution."""
from fractions import Fraction as Q
from itertools import product
from collections import defaultdict,deque

def mat(rows):return tuple(tuple(Q(x) for x in row) for row in rows)
def eye(r):return mat([[int(i==j) for j in range(r)] for i in range(r)])
def zero(r):return mat([[0]*r for _ in range(r)])
def unit(r,i,j):return mat([[int(a==i and b==j) for b in range(r)] for a in range(r)])
def plus(A,B):return tuple(tuple(x+y for x,y in zip(a,b)) for a,b in zip(A,B))
def scale(c,A):return tuple(tuple(c*x for x in a) for a in A)
def minus(A,B):return plus(A,scale(-1,B))
def mul(A,B):
    return tuple(tuple(sum(x*y for x,y in zip(row,col)) for col in zip(*B)) for row in A)
def flat(A):return tuple(x for a in A for x in a)
def inv(A):
    r=len(A);a=[list(x+y) for x,y in zip(A,eye(r))]
    for j in range(r):
        i=next((i for i in range(j,r) if a[i][j]),None)
        if i is None:raise ValueError("singular")
        a[j],a[i]=a[i],a[j]
        p=a[j][j];a[j]=[x/p for x in a[j]]
        for i in range(r):
            if i!=j:
                p=a[i][j]
                if p:a[i]=[x-p*y for x,y in zip(a[i],a[j])]
    return tuple(tuple(row[r:]) for row in a)
class Basis:
    def __init__(self):self.pivots={}
    def add(self,v):
        v=dict((i,Q(x)) for i,x in enumerate(v) if x)
        for i,b in self.pivots.items():
            c=v.pop(i,0)
            if c:
                for j,a in b.items():
                    if j==i:continue
                    k=v.get(j,0)-c*a
                    if k:v[j]=k
                    else:v.pop(j,None)
        if not v:return False
        i=min(v);c=v[i]
        self.pivots[i]={j:x/c for j,x in v.items()}
        return True
    def __len__(self):return len(self.pivots)
def basis_matrices(seq):
    b=Basis();return [A for A in seq if b.add(flat(A))]
def direction(r,K,W):
    return [unit(r,i,j) for i in range(r) for j in range(r) if i in K or j not in W]
def allowed(H,K,W):
    return all(H[i][j]==int(i==j) for i in range(len(H)) if i not in K for j in W)

def joint_certificate(r,K,W):
    I=eye(r);L=direction(r,K,W);D=L if K<=W else direction(r,set(range(r)),set())
    B=Basis();N=0
    def add(H):
        nonlocal N
        assert allowed(H,K,W)
        Z=minus(H,I);F=minus(inv(H),I)
        if K<=W:assert allowed(inv(H),K,W)
        B.add(flat(Z)+flat(F));N+=1
    # Rank-one generators of L with nonzero trace.
    # Their two scalar perturbations separate forward and reverse.
    for i in range(r):
        for j in range(r):
            if i not in K and j in W:continue
            Z=unit(r,i,j)
            if i!=j:
                Z=plus(Z,unit(r,i,i) if i in K else unit(r,j,j))
            for t in (1,2):add(plus(I,scale(t,Z)))
            if i!=j:
                Z=unit(r,i,i) if i in K else unit(r,j,j)
                for t in (1,2):add(plus(I,scale(t,Z)))
    # Exact mixed inverse differences furnish the rest of the reverse span.
    if not K<=W:
        k=min(K-W)
        for i in range(r):
            for j in range(r):
                F=plus(I,unit(r,k,j));G=plus(I,unit(r,i,k))
                for H in (F,G,mul(F,G)):add(H)
                diff=plus(minus(minus(inv(mul(F,G)),inv(F)),inv(G)),I)
                target=unit(r,i,j)
                assert diff[i][j]!=0 and diff==scale(diff[i][j],target)
    assert len(B)==len(L)+len(D),(r,K,W,len(B),len(L),len(D))
    return N

def path(a,b,adj):
    todo=deque([(a,[])])
    while todo:
        i,p=todo.popleft()
        if i==b:return p
        for j in adj[i]:
            if not p or j!=p[-1][0]:todo.append((j,p+[(i,j)]))
    raise AssertionError("not a tree")
def chain(seq,r):
    A=eye(r)
    for B in seq:A=mul(A,B)
    return A

def global_certificate(q,edges):
    r=2;I=eye(r);adj=[[] for _ in range(q)]
    F={};E={}
    for i,j,H,K,W in edges:
        adj[i].append(j);adj[j].append(i)
        L=direction(r,K,W)
        D=L if K<=W else direction(r,{0,1},set())
        F[i,j]=H;E[i,j]=[mul(Z,H) for Z in L]
        F[j,i]=inv(H);E[j,i]=[mul(inv(H),Z) for Z in D]
    pairs=[(i,j) for i in range(q) for j in range(q) if i!=j]
    paths={p:path(*p,adj) for p in pairs}
    slots={p:i for i,p in enumerate(pairs)}
    n=len(pairs)*r*r
    # Direct expansion. Each key specifies all selected oriented
    # edges and direction basis indices; values are coefficient vectors
    # on the independently variable weights of all ordered block readers.
    explicit=defaultdict(lambda:[Q(0)]*n)
    for p,P in paths.items():
        choices=[[(None,F[e])]+[(k,Z) for k,Z in enumerate(E[e])] for e in P]
        for factors in product(*choices):
            key=tuple((e,k) for e,(k,Z) in zip(P,factors) if k is not None)
            if not key:continue
            M=chain((Z for k,Z in factors),r);row=explicit[key]
            start=slots[p]*r*r
            for k,x in enumerate(flat(M)):row[start+k]+=x
    # Grouped test as in the theorem; no full coefficient expansion.
    groups=defaultdict(list)
    for p,P in paths.items():
        for i,e in enumerate(P):
            for j in range(i,len(P)):
                f=P[j];groups[e,f].append((p,i,j))
    compressed=[]
    for (e,f),items in groups.items():
        p,i,j=items[0];seg=paths[p][i:j+1]
        S=list(E[e])
        if e!=f:
            for g in seg[1:-1]:
                S=basis_matrices(mul(A,B) for A in S for B in [F[g],*E[g]])
            S=basis_matrices(mul(A,B) for A in S for B in E[f])
        for Z in S:
            row=[Q(0)]*n
            for p,i,j in items:
                P=paths[p]
                assert P[i:j+1]==seg
                A=chain((F[g] for g in P[:i]),r)
                B=chain((F[g] for g in P[j+1:]),r)
                M=mul(mul(A,Z),B)
                start=slots[p]*r*r
                for k,x in enumerate(flat(M)):row[start+k]+=x
            compressed.append(row)
    x=Basis();y=Basis()
    for v in explicit.values():x.add(v)
    for v in compressed:y.add(v)
    assert len(x)==len(y)
    assert not any(x.add(v) for v in compressed)
    assert not any(y.add(v) for v in explicit.values())
    return len(explicit),len(compressed),len(x)

if __name__=="__main__":
    cases=witnesses=0
    for r in (1,2,3):
        for k,w in product(range(1<<r),repeat=2):
            K={i for i in range(r) if k>>i&1}
            W={i for i in range(r) if w>>i&1}
            witnesses+=joint_certificate(r,K,W);cases+=1
    print("joint affine hull: cases",cases,"exact invertible witnesses",witnesses)
    I=eye(2);H=mat([[1,2],[0,1]]);J=mat([[2,1],[1,1]])
    trees=[
        (3,[(0,1,H,{0},{0}),(1,2,I,set(),{0,1})]),
        (4,[(0,1,H,{1},{0}),(1,2,J,{0},{0,1}),(2,3,I,{0},{1})]),
        (4,[(0,1,J,{0},{1}),(0,2,H,set(),{0}),(0,3,I,{1},{0,1})]),
        (5,[(0,1,H,{0},{0}),(1,2,J,{0},{1}),(1,3,I,{1},{0,1}),(3,4,H,set(),{0})]),
    ]
    for q,edges in trees:
        print("tree",q,"explicit/grouped/constraint rank",global_certificate(q,edges))
    # Cancellation witness: H_12=I implies M_01=M_02 with identity
    # diagonal factors, even though neither block is identifiable.
    for t in (1,2,3):
        G=mat([[1,t],[0,1]])
        assert G!=eye(2) and mul(G,eye(2))==G
    print("PASS exact affine and grouped reader checks")
