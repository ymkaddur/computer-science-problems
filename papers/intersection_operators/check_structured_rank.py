"""Independent exact finite-field checks for structured intersection operators."""
import random

def ap_free(mask, m):
    return not any(
        all(mask & (1 << q) for q in (a, a+d, a+2*d))
        for a in range(m) for d in range(1, (m-a-1)//2+1)
    )

def apply_edges(x, edges, p, inverse=False, transpose=False):
    x = x[:]
    for layer in (reversed(edges) if inverse != transpose else edges):
        for a, b in layer:
            if transpose:
                a, b = b, a
            x[a] = (x[a] + (-1 if inverse else 1)*x[b]) % p
    return x

def verify(family, m, rng):
    n = len(family)
    idx = {a: i for i, a in enumerate(family)}
    edges = [[(i, idx[a ^ (1 << j)]) for i, a in enumerate(family)
              if a & (1 << j)] for j in range(m)]
    size = [a.bit_count() for a in family]
    tests = 0
    for p in (2, 3, 5, 7):
        for t in range(p):
            x = [rng.randrange(p) for _ in family]
            w = apply_edges(x, edges, p, transpose=True)
            w = [v*pow(t-1, k, p)%p for v, k in zip(w, size)]
            y = apply_edges(w, edges, p)
            direct = [sum(pow(t,(a&b).bit_count(),p)*v for b,v in zip(family,x))%p
                      for a in family]
            assert y == direct
            if t != 1:
                q = pow((t-1)%p,-1,p)
                v = apply_edges(y, edges, p, inverse=True)
                v = [u*pow(q,k,p)%p for u,k in zip(v,size)]
                recovered = apply_edges(v, edges, p, inverse=True, transpose=True)
                assert recovered == x
                # Check the displayed trace by summing explicit inverse diagonals.
                trace = sum(sum(pow(q, k, p) for b,k in zip(family,size)
                                if (a&b)==a) for a in family)%p
                assert trace == sum(pow(2*q,k,p) for k in size)%p
            tests += 1
    return tests

rng = random.Random(261210907)
tests = 0
families = 0
for m in range(9):
    full = [a for a in range(1<<m) if ap_free(a,m)]
    tests += verify(full,m,rng)
    families += 1
    for _ in range(4):
        maxima = rng.sample(full,min(len(full),5))
        family = [a for a in full if any(a&b==a for b in maxima)]
        tests += verify(family,m,rng)
        families += 1
print(f"PASS: {families} down-sets; {tests} field/parameter cases; products, inverse round-trips, inverse traces")
