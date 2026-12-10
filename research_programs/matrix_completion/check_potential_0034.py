"""Finite diagnostic for A-CLAIM-0034; not a proof or a polynomial implementation."""
import random
from functools import lru_cache

def rankmod(A, p):
    if not A:
        return 0
    A = [[x % p for x in row] for row in A]
    r = 0
    for j in range(len(A[0])):
        pivot = next((k for k in range(r, len(A)) if A[k][j]), None)
        if pivot is None:
            continue
        A[r], A[pivot] = A[pivot], A[r]
        t = pow(A[r][j], -1, p)
        A[r] = [(x*t) % p for x in A[r]]
        for k in range(r+1, len(A)):
            c = A[k][j]
            if c:
                A[k] = [(x-c*y) % p for x,y in zip(A[k], A[r])]
        r += 1
        if r == len(A):
            break
    return r

def predicted(m, n, a, b, neigh):
    assert sum(len(s) >= a+2 for s in neigh) <= b
    heavy = [j for j in range(n) if len(neigh[j]) > a+1]
    light = [j for j in range(n) if len(neigh[j]) == a+1]
    masks = [sum(1 << i for i in s) for s in neigh]
    @lru_cache(None)
    def r(s):
        if not s:
            return 0
        u = 0
        for j in range(n):
            if s >> j & 1:
                u |= masks[j]
        best = u.bit_count() - a
        t = s
        low = s & -s
        while t:
            if t != s and t & low:
                best = min(best, r(t) + r(s ^ t))
            t = (t-1) & s
        return best
    d = 0
    for bits in range(1 << len(light)):
        s = sum(1 << j for i,j in enumerate(light) if bits >> i & 1)
        v = bits.bit_count() - (b-len(heavy))*r(s)
        for j in heavy:
            v -= r(s | (1 << j)) - (len(neigh[j])-a)
        d = max(d, v)
    return d

def measured(m, n, a, b, neigh, rng, p):
    X = [[rng.randrange(p) for _ in range(a)] for _ in range(m)]
    Y = [[rng.randrange(p) for _ in range(b)] for _ in range(n)]
    M = []
    for j,s in enumerate(neigh):
        for i in sorted(s):
            row = [0]*(a*n+b*m)
            row[a*j:a*j+a] = X[i]
            row[a*n+b*i:a*n+b*i+b] = Y[j]
            M.append(row)
    return sum(map(len,neigh)) - rankmod(M,p)

def main():
    rng = random.Random(340032)
    checks = 0
    mismatches = []
    def test(m,n,a,b,N,expected=None):
        nonlocal checks
        pr = predicted(m,n,a,b,N)
        if expected is not None:
            assert pr == expected, (m,n,pr,expected)
        for p in (10007,10009):
            q = measured(m,n,a,b,N,rng,p)
            checks += 1
            if q != pr:
                mismatches.append((m,n,a,b,pr,q,p,[sorted(s) for s in N]))
    for trial in range(220):
        m = rng.randrange(3,10)
        n = rng.randrange(2,10)
        a = rng.randrange(1,min(3,m)+1)
        b = rng.randrange(1,min(3,n)+1)
        heavy = set(rng.sample(range(n),rng.randrange(b+1)))
        N = [set(rng.sample(range(m),rng.randrange(0,(m if j in heavy else min(m,a+1))+1))) for j in range(n)]
        test(m,n,a,b,N)
    for h in range(1,6):
        m = n = 2*h+1
        for present in (False,True):
            N = [set(range(1,m)) | ({0} if present else set())] + [{0,2*i+1,2*i+2} for i in range(h) for _ in range(2)]
            test(m,n,2,2,N,h-1+int(present))
    print("comparisons", checks, "mismatches",len(mismatches))
    for item in mismatches:
        print(item)
    assert not mismatches, "Investigate mismatches; no resampling to hide them."

if __name__ == "__main__":
    main()
