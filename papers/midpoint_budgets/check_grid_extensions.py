"""Exact integer checks for the perturbed midpoint chains and doubling quotient.

This is a finite sanity check of the construction and a discovery scan for
finite obstructions; the universal statements are proved in the supplement.
No external packages, numerical solver, or model execution.
"""
from fractions import Fraction
from itertools import combinations, combinations_with_replacement
from collections import defaultdict


def in_block(p, Q, gamma):
    u, s = (Fraction(z, Q) for z in p)
    if not (0 <= u < 1 and 0 <= s < Fraction(3, 4)):
        return False
    if s < Fraction(1, 4):
        half_u = u if u < Fraction(1, 2) else u-Fraction(1, 2)
        return half_u < min(Fraction(1, 4), s+Fraction(1, 2)-gamma)
    return max(0, s-gamma) <= u < Fraction(1, 2)


def chains(Q):
    assert Q >= 240
    R = 1 << ((Q//120).bit_length()-1)
    h = R.bit_length()-1
    B = 21*Q//60
    C = 41*Q//60
    S = (Q+3)//4
    p, q = [(B,S)], [(C,S-1)]
    for i in range(h):
        p.append(((2*p[-1][0]-C) % Q, 2*p[-1][1]-(S-1)))
        q.append(((2*q[-1][0]-B) % Q, 2*q[-1][1]-S))
    assert 120*R <= Q < 240*R
    return p, q, R


def check(Q):
    p,q,R=chains(Q)
    for x in p+q:
        assert all(in_block(x,Q,gamma) for gamma in (Fraction(1,4),Fraction(1,2)))
    for i in range(len(p)-1):
        for x,y,z in ((p[i+1],p[i],q[0]),(q[i+1],q[i],p[0])):
            assert all((a+c-2*b)%Q==0 for a,b,c in zip(x,y,z))
            assert 16*sum((a-c)**2 for a,c in zip(x,z)) >= Q*Q
    return len(p)-1


def quotient_core(Q, gamma):
    """Peel positive-cost rules on classes indexed by 2x modulo Q."""
    points=[(u,s) for u in range(Q) for s in range(Q)
            if in_block((u,s),Q,gamma)]
    key=lambda p: tuple((2*z)%Q for z in p)
    classes={key(p) for p in points}
    # Each midpoint class of a pair of endpoints is determined by their sum.
    rules=defaultdict(set)
    for x,z in combinations(points,2):
        mid=tuple((a+b)%Q for a,b in zip(x,z))
        if mid in classes:
            rules[mid].add((key(x),key(z)))
    core=set(classes)
    while True:
        remove={y for y in core if not any(x in core and z in core for x,z in rules[y])}
        if not remove:
            return len(points), len(classes), core, rules
        core-=remove


def integer_potential(p, Q):
    i,j=p
    r=(Q+3)//4
    v=2*i-(Q if 4*j<Q and 2*i>=Q else 0)
    return 12*Q*Q*max(0,2*r-1-2*j)+v*v+4*j*j


def verify_upper(Q,gamma):
    points=[(u,s) for u in range(Q) for s in range(Q)
            if in_block((u,s),Q,gamma)]
    doubles=defaultdict(list)
    vals={p:integer_potential(p,Q) for p in points}
    for p in points:
        doubles[tuple((2*z)%Q for z in p)].append(p)
    if not vals:
        return 0
    assert max(vals.values())-min(vals.values())<=6*Q**3+16*Q**2
    n=0
    for x,z in combinations_with_replacement(points,2):
        key=tuple((a+b)%Q for a,b in zip(x,z))
        d=sum((a-b)**2 for a,b in zip(x,z))
        for y in doubles.get(key,()):
            assert 2*vals[y]+2*d<=vals[x]+vals[z],(Q,gamma,x,y,z)
            n+=1
    return n


if __name__=="__main__":
    qs=list(range(240,2201))+[4093,8191,16381,65537,100003,1000000007]
    n=sum(check(Q) for Q in qs)
    print("grid checks:",len(qs),"depth steps:",n,"max denominator:",max(qs))
    found=0
    triples=0
    for Q in range(1,37):
        for g in (Fraction(1,4),Fraction(2,5),Fraction(1,2)):
            triples+=verify_upper(Q,g)
            n,c,core,rules=quotient_core(Q,g)
            if Q%2:
                assert not core, (Q,g,core)
            if core:
                found+=1
                if found<=3:
                    print("positive-cost quotient core:",Q,str(g),"size",len(core),
                          "points",n,"classes",c)
                    print("first rules:", [(y,min((x,z) for x,z in rules[y] if x in core and z in core))
                                            for y in sorted(core)][:8])
    print("finite quotient scan: nonempty cores",found)
    print("integer potential verified on",triples,"modular triples including degenerate endpoints")
