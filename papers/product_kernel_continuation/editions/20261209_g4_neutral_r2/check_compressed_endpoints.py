"""Bounded integer diagnostic, not a proof of the asymptotic result.

Compare independently enumerated ball extrema and direct weighted
sums against Walsh convolution on binary Hamming-code cosets.
Only the [7,4,3] code is used; no external inputs or dependencies.
"""
from functools import reduce
from operator import xor


def syndrome(x, d):
    return reduce(xor, (i + 1 for i in range(d) if x >> i & 1), 0)


def fwht(values):
    out = list(values)
    step = 1
    while step < len(out):
        for start in range(0, len(out), 2 * step):
            for i in range(start, start + step):
                a, b = out[i], out[i + step]
                out[i], out[i + step] = a + b, a - b
        step *= 2
    return out


def convolve(f, g):
    n = len(f)
    h = fwht([a * b for a, b in zip(fwht(f), fwht(g))])
    assert all(v % n == 0 for v in h)
    return [v // n for v in h]


def main():
    d = 7
    n = 1 << d
    basis = []
    for i in range(1, d + 1):
        if i & (i - 1):
            v = 1 << (i - 1)
            for k in (1, 2, 4):
                if i & k:
                    v ^= 1 << (k - 1)
            assert syndrome(v, d) == 0
            basis.append(v)
    centers = [
        reduce(xor, (v for i, v in enumerate(basis) if j >> i & 1), 0)
        for j in range(1 << len(basis))
    ]
    reps = [0] + [1 << i for i in range(d)]
    balls = [[c ^ r for r in reps] for c in centers]
    assert sorted(x for ball in balls for x in ball) == list(range(n))
    s = [(7 * c + 3) % 17 for c in centers]
    z = [(11 * c + 5) % 19 for c in centers]
    checks = 0
    # t = 1/2, 2/3, and 5/7: integer scaling by denominator**d.
    for p, b in ((1, 2), (2, 3), (5, 7)):
        powers = [p**h * b**(d - h) for h in range(d + 1)]
        for r in reps:
            low = [powers[min(d, (r ^ c).bit_count() + 1)] for c in centers]
            high = [powers[max(0, (r ^ c).bit_count() - 1)] for c in centers]
            convs = [convolve(k, mass) for k in (low, high) for mass in (s, z)]
            for j, a in enumerate(centers):
                x = r ^ a
                extrema = [
                    (min(ws), max(ws))
                    for ball in balls
                    for ws in [[powers[(x ^ y).bit_count()] for y in ball]]
                ]
                expected = [
                    sum(ext[i] * v for ext, v in zip(extrema, mass))
                    for i in (0, 1)
                    for mass in (s, z)
                ]
                assert [v[j] for v in convs] == expected
                checks += 4
    print(f"PASS: {checks} exact integer convolution values; {n} keys, {len(centers)} cells")


if __name__ == "__main__":
    main()
