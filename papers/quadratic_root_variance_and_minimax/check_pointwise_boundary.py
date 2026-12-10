"""Exact obstruction to the pointwise conditional variance method at n=9."""
from fractions import Fraction as F
from math import comb
n, t, u = 9, F(21, 40), F(1, 2)
D = 1 - 2*t*u + t*t
H = 8*t*t - (1+t*t)**2 - 4*t*t*u*u
def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0
w = [choose(n-3,k)-2*t*u*choose(n-3,k-1)+t*t*choose(n-3,k-2)
     for k in range(n)]
assert min(w) >= 0 and H > 0 and D > 0
# q(z)=1-t*z+t^2*z^2 divides 1+t^9*z^9:
# for r=t*z, r^2=r-1 implies r^3=-1, hence r^9=-1.
r = (F(1), F(0))
for _ in range(n):
    r = (-r[1], r[0]+r[1])
assert r == (-1, 0)
gap = H/(2*D*D)-n*n*t**n/(1+t**n)**2
assert gap == F(2319067960027652271959, 95863132532290612726322) > 0
print("PASS: positive exact gap", gap)
