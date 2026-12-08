"""Finite exact diagnostics for projected Koszul block counts and rectangle ideals.

Uses only the Python standard library. These bounded tests are not proofs.
"""
from itertools import combinations, combinations_with_replacement
from math import comb


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def rank_mod(columns, prime):
    pivots = {}
    for column in columns:
        v = {i: x % prime for i, x in column.items() if x % prime}
        while v:
            i = min(v)
            c = v[i]
            if i not in pivots:
                inv = pow(c, -1, prime)
                pivots[i] = {j: (x * inv) % prime for j, x in v.items()}
                break
            for j, x in pivots[i].items():
                y = (v.get(j, 0) - c * x) % prime
                if y:
                    v[j] = y
                else:
                    v.pop(j, None)
    return len(pivots)


def projected_columns(a, b, t, p):
    # A = X union Z, B = Y union Z; original output labels remain distinct.
    d = a + b - t
    A = list(range(a - t)) + list(range(a + b - 2*t, d))
    B = list(range(a - t, a + b - 2*t)) + list(range(a + b - 2*t, d))
    rows = {S: i for i, S in enumerate(combinations(range(d), p + 1))}
    block = len(rows)
    def wedge(i, W):
        if i in W:
            return None
        return rows[tuple(sorted((i,) + W))], (-1)**sum(j < i for j in W)
    for i, alpha in enumerate(A):
        for j, beta in enumerate(B):
            for W in combinations(range(d), p):
                col = {}
                z = wedge(alpha, W)
                if z is not None:
                    k, sign = z
                    col[(a+j)*block+k] = sign
                z = wedge(beta, W)
                if z is not None:
                    k, sign = z
                    col[i*block+k] = -sign
                yield col


def projected_formula(a, b, t, p):
    result = 0
    for x in range(a-t+1):
        for y in range(b-t+1):
            for z in range(t+1):
                l, r = x+z, y+z
                ways = choose(a-t,x)*choose(b-t,y)*choose(t,z)
                if x+y+z == p+1 and l*r:
                    result += ways*(l+r)
                if x+y+z == p+2 and l*r:
                    g = r-z if l == 1 else l-z if r == 1 else l+r-1
                    result += ways*g
    return result


def rectangle_formula(t, u, v, w):
    o = t-u-v+w
    return (choose(t-v+2,3) + choose(t-u+2,3)
            - choose(o+2,3) + w*choose(o+1,2))


def rectangle_enumeration(t, u, v, w):
    U = set(range(u))
    W = set(range(w)) | set(range(u, u+v-w))
    forbidden = {tuple(sorted((i,j))) for i in U for j in W}
    return sum(not any(pair in forbidden for pair in combinations(m, 2))
               for m in combinations_with_replacement(range(t), 3))


if __name__ == "__main__":
    count = 0
    for a in range(1,4):
        for b in range(a,4):
            for t in range(a+1):
                for p in range(1,a+b-t):
                    expected = projected_formula(a,b,t,p)
                    for prime in (3,5,101):
                        actual = rank_mod(projected_columns(a,b,t,p),prime)
                        assert actual == expected, (a,b,t,p,prime,actual,expected)
                        if p == 1:
                            assert actual == (a+b-t)*a*b-choose(t+2,3)
                        count += 1
    print(f"Projected Koszul: {count} exact modular rank cases passed.")
    count = 0
    for t in range(9):
        for u in range(t+1):
            for v in range(t+1):
                for w in range(max(0,u+v-t),min(u,v)+1):
                    actual = rectangle_enumeration(t,u,v,w)
                    expected = rectangle_formula(t,u,v,w)
                    assert actual == expected, (t,u,v,w,actual,expected)
                    count += 1
    print(f"Missing rectangle: {count} standard-monomial counting cases passed.")
