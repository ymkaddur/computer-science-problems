"""Independent finite checks of the certificate packing, in integer coordinates."""
from fractions import Fraction
from itertools import product

def inside(u,s,Q,gamma):
    u,s=Fraction(u,Q),Fraction(s,Q)
    if not (0<=u<1 and 0<=s<Fraction(3,4)):
        return False
    if s<Fraction(1,4):
        v=u if u<Fraction(1,2) else u-Fraction(1,2)
        return v<min(Fraction(1,4),s+Fraction(1,2)-gamma)
    return max(0,s-gamma)<=u<Fraction(1,2)

def packed(Q,W):
    assert Q>=120 and 960*W<=Q
    R=1<<((Q//(480*W)).bit_length()-1)
    h=R.bit_length()-1
    r=(Q+3)//4
    seen={}
    steps=0
    for A,e in product(range((Q+59)//60,Q//30+1),range(W,2*W)):
        B=A+Q//3
        C=A+2*Q//3
        p=[(B,r+e)]
        q=[(C,r-e-1)]
        for i in range(h):
            p.append(((2*p[-1][0]-C)%Q,2*p[-1][1]-q[0][1]))
            q.append(((2*q[-1][0]-B)%Q,2*q[-1][1]-p[0][1]))
        for z in p+q:
            assert inside(*z,Q,Fraction(1,4))
            assert inside(*z,Q,Fraction(1,2))
            assert z not in seen,(Q,W,z,A,e,seen.get(z))
            seen[z]=(A,e)
        for i in range(h):
            for x,y,z in [(p[i+1],p[i],q[0]),(q[i+1],q[i],p[0])]:
                assert all((a+c-2*b)%Q==0 for a,b,c in zip(x,y,z))
                assert 16*sum((a-c)**2 for a,c in zip(x,z))>=Q*Q
                steps+=1
    return len(set(seen.values())),len(seen),steps

def check_upper(Q,D):
    r=(Q+3)//4
    t=D//(2*Q)
    assert 2*t*Q<=D
    assert Fraction(t,1)+Fraction(1,2)>=Fraction(D+Q,6*Q)
    sigma=Fraction(2*r-1,2*Q)
    gap=Fraction(2*t+1,2*Q)
    for j in range(Q):
        if r-t<=j<r+t:continue
        s=Fraction(j,Q)
        assert s<=sigma-gap if 4*j<Q else s>=sigma+gap
    assert 6*Q*sigma/(Fraction(t)+Fraction(1,2))+2<=29*Fraction(Q*Q,D+Q)

if __name__=="__main__":
    cases=[(1920,1),(1921,2),(4093,1),(4093,4),(8191,3),(10007,10),(24593,12),(65537,8)]
    nc=np=ns=0
    for Q,W in cases:
        c,p,s=packed(Q,W)
        nc+=c;np+=p;ns+=s
        print(Q,W,c,p,s)
    for Q in range(1920,2120):
        for D in (0,1,Q*Q//230400):
            check_upper(Q,D)
    print("PASS packed certificates:",nc,"distinct points:",np,"midpoint checks:",ns,"gap checks: 600")
