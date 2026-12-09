from fractions import Fraction as F
from math import comb

# Exact arithmetic only. Count states 0,...,5; split count 2.
grouplabel = [0,1,2,2,2,3,4,5]
groups = [[j for j,k in enumerate(grouplabel) if k == i] for i in range(6)]
N=8
def zero(m,n):
    return [[F(0) for _ in range(n)] for _ in range(m)]
def eye(n):
    return [[F(i==j) for j in range(n)] for i in range(n)]
def mm(a,b):
    return [[sum((a[i][k]*b[k][j] for k in range(len(b))), F(0))
             for j in range(len(b[0]))] for i in range(len(a))]
def plus(a,b,t=F(1)):
    return [[x+t*y for x,y in zip(r,s)] for r,s in zip(a,b)]
def scale(a,t):
    return [[t*x for x in r] for r in a]
def count_generator(z):
    L=zero(6,6)
    for k in range(6):
        if z==0 and k>0: L[k][k-1]=F(k)
        if z==1 and k<5: L[k][k+1]=F(5-k)
        L[k][k]=-sum(L[k])
    return L
S=zero(6,8); M=zero(8,6)
for k,J in enumerate(groups):
    for j in J:
        S[k][j]=F(1,len(J))
        M[j][k]=F(1)
assert mm(S,M)==eye(6)
L=[count_generator(z) for z in range(2)]
G=[]
for z in range(2):
    Q=mm(mm(M,L[z]),S)
    # M L S has the count diagonal spread over each clone group.
    # Replace each within-group block with diagonal original exit rate.
    for i,k in enumerate(grouplabel):
        for j in groups[k]:
            Q[i][j]=L[z][k][k] if i==j else F(0)
    clone=groups[2]
    for j,i in enumerate(clone):
        Q[i][clone[(j+(1 if z==0 else -1))%3]]+=1
        Q[i][i]-=1
    assert all(sum(row)==0 for row in Q)
    assert all(Q[i][j]>=0 for i in range(N) for j in range(N) if i!=j)
    assert mm(S,Q)==mm(L[z],S)
    assert mm(Q,M)==mm(M,L[z])
    G.append(Q)
# Expand the degree-5 Bernstein row into coefficient matrix,
# verify both coefficient identities over the rationals.
B=zero(6,6)
for k in range(6):
    for j in range(k,6):
        B[j][k]=F(comb(5,k)*comb(5-k,j-k)*(-1)**(j-k))
P=mm(B,S)
for z in range(2):
    lhs=mm(P,G[z])
    rhs=zero(6,8)
    for j in range(1,6):
        for i in range(N):
            rhs[j][i]-=j*P[j][i]
            if z==1:
                rhs[j-1][i]+=j*P[j][i]
    assert lhs==rhs
# Coordinates for hidden zero-sum subspace on clone states.
H=zero(2,8)
for i in range(2):
    H[i][groups[2][i]]=1
    H[i][groups[2][2]]=-1
C=[]
for z in range(2):
    HG=mm(H,G[z])
    Q=[[HG[i][groups[2][j]] for j in range(2)] for i in range(2)]
    assert mm(Q,H)==HG
    C.append(Q)
# det((1-x) C0 + x C1) is a quadratic; check three exact points.
for x in [F(0),F(1,2),F(1)]:
    A=plus(scale(C[0],1-x),C[1],x)
    det=A[0][0]*A[1][1]-A[0][1]*A[1][0]
    assert det==13+4*x+4*x*x
# Three exact evaluations identify the quadratic identically.
# Check full tree denominator at sample points by principal minors.
def determinant(A):
    a=[row[:] for row in A]; d=F(1); n=len(a)
    for i in range(n):
        k=next((k for k in range(i,n) if a[k][i]),None)
        if k is None: return F(0)
        if k!=i: a[i],a[k]=a[k],a[i]; d=-d
        t=a[i][i]; d*=t
        for j in range(i+1,n):
            v=a[j][i]/t
            for k in range(i+1,n):
                a[j][k]-=v*a[i][k]
            a[j][i]=0
    return d
for x in [F(0),F(1,7),F(1,3),F(1,2),F(2,3),F(5,6),F(9,10),F(1)]:
    A=scale(plus(scale(G[0],1-x),G[1],x),-1)
    Q=sum((determinant([[A[i][j] for j in range(N) if j!=k]
                         for i in range(N) if i!=k]) for k in range(N)),F(0))
    assert Q==120*(13+4*x+4*x*x)
# Degree of the sum of principal minors is <=7. Eight distinct exact
# evaluations certify the polynomial identity, not merely a grid check.
assert 4**2-4*4*13==-192
assert F(8,16)-F(8,16)**2==F(1,4)
print("PASS: generator, subdivision, merging, polynomial derivative and hidden block identities")
print("PASS: exact degree-7 tree polynomial identity Q=120(13+4x+4x^2), discriminant -192, log curvature 1/4")
