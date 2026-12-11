# A cubic threshold for degree-monotone extremal graphs by a duplicate-class budget

11 December 2026. Working proof; independent review and comprehensive priority assessment pending.

## 1. Statement

In Caro--Tuza, *The Albertson--Turan problem and degree-monotone paths*, [arXiv:2612.16388v1](https://arxiv.org/html/2612.16388v1), let mp(G) be the maximum order of a path whose vertex degrees in G are nondecreasing (reversing a path permits the equivalent nonincreasing version). Let R(G) count edges joining equal-degree vertices. For integers r>=2 and n>=binom(r+1,2), put

    Q_r(n)=min { sum_i binom(a_i,2) : a_i positive distinct integers, sum a_i=n },
    f(n,r+1)=binom(n,2)-Q_r(n),
    g(n,r+1)=max { e(G) : |V(G)|=n, mp(G)<=r },
    AT_r(n,s)=max { e(G) : |V(G)|=n, chi(G)<=r, R(G)<=s }.

The cited paper, Theorem 9 and Corollary 10, gives g=f above a sufficient threshold of order r^4; Lemma 5 and Theorem 6 give the eventual equality for AT_r(n,s) at fixed r and s=o(n^2). Its final Section 6 leaves the exact small-n range and the supersaturation function open. We improve the sufficient threshold and the repeated-degree subgraph certificate by counting the number of duplicate part sizes, rather than charging the entire missing-edge budget against a single repeated part.

Define

    C_r = r(r+1)(r+2)/12,
    L_r(n) = n/r - sqrt(C_r) - r(r+1)/2.

**Theorem.** For every r-colorable n-vertex graph with e(G)>f(n,r+1), whenever L_r(n)>=0, there is a complete bipartite subgraph K_{m,m} all of whose vertices have the SAME degree in G, with

    m >= floor(L_r(n))+1.

Consequently R(G)>=m^2 and mp(G)>=2m. In particular

    g(n,r+1)=f(n,r+1)

for every integer n>=binom(r+1,2) satisfying

    n >= r [ sqrt(C_r) + r(r+1)/2 + ceil((r+1)/2)-1 ].

This is an explicit O(r^3) sufficient threshold (leading upper-bound term r^3/2). Similarly AT_r(n,s)=f(n,r+1) if L_r(n)>=0 and (floor(L_r(n))+1)^2>s. The exact all-n extremal question remains open.

## 2. A variance budget proportional to duplicate classes

Write n=r l + r(r-1)/2 + q with 0<=q<r and l>=1. Choose r consecutive positive integers l,l+1,...,l+r-1 and increase the largest q of them by one. The resulting r numbers are still distinct and have sum n. Their centered sum of squares around n/r is

    V_* = r(r^2-1)/12 + (r+1)q(r-q)/r <= C_r.

Derivation: start with deviations i-(r-1)/2, i=0,...,r-1, whose squared sum is r(r^2-1)/12. The increments are 0 or 1 minus their mean q/r. Their squared sum is q(r-q)/r. Twice the cross sum is q(r-q), since the mean of the largest q original deviations is (r-q)/2. This proves the identity and the bound using q(r-q)<=r^2/4. It is also the explicit distinct partition of Caro--Tuza Proposition 4. We need only the upper bound, not a proof of its optimality.

Let G be r-colorable and e(G)>f. Fix an r-partition into independent sets (permit empty classes initially), of sizes a_1,...,a_r, and let H be its complete multipartite completion. Put M=e(H)-e(G)>=0, V_H=sum_i(a_i-n/r)^2, and let V_min be the minimum centered sum of squares over distinct positive integer r-partitions of n. Then

    e(H)-f = (V_min - V_H)/2,    M < (V_min - V_H)/2.

In particular V_H<V_min<=V_*<=C_r. If L_r(n)>=0 then every a_i> n/r-sqrt(C_r)>=r(r+1)/2>0. If all part sizes were distinct, V_H>=V_min, contradicting e(G)>f. Let d be the number of distinct sizes, and k=r-d>=1 the number of duplicate classes counted with multiplicity beyond one per size.

For any d distinct integers x_1<...<x_d and any real center z,

    sum_j (x_j-z)^2 >= d(d^2-1)/12.

Indeed the mean minimizes squared distance, and sum_j(x_j-mean)^2=(1/d)sum_{i<j}(x_j-x_i)^2 >= (1/d)sum_{i<j}(j-i)^2 = d(d^2-1)/12. Taking one representative of each distinct part size and discarding the other nonnegative summands gives V_H>=d(d^2-1)/12.

The crucial estimate is now

    M < (V_min-V_H)/2
      <= [r(r^2-1)-d(d^2-1)]/24 + r(r+1)/8
      <= k(3r^2-1)/24 + k r(r+1)/8
      <= k r(r+1)/4.

For the third line use r^3-d^3-(r-d)=k(r^2+rd+d^2-1)<=k(3r^2-1) and k>=1. This budgets missing edges per duplicate class by O(r^2), even though the total possible Turan deficit is O(r^3). No extremal graph enumeration is needed.

## 3. Simultaneous untouched vertices

Call a vertex untouched if it is incident to no edge of H minus G. Then its degree in G is n-a_i for its class V_i, and every cross-class edge between untouched vertices is present.

Let a_min=min_i a_i and U=a_min-2M/k. Suppose each size group contains at most one class having at least U untouched vertices. In each size group of multiplicity j there are at least j-1 remaining classes with fewer than U untouched vertices. Over all size groups this gives k distinct classes, each having more than a_min-U=2M/k touched vertices. Thus more than 2M vertices (counting once within each class) would be endpoints of missing edges. But M missing edges have at most 2M endpoints. Contradiction.

Therefore some two equal-size classes each have at least U untouched vertices. The preceding variance and duplicate budget imply

    U > n/r-sqrt(C_r)-r(r+1)/2 = L_r(n).

Taking m=floor(L_r(n))+1 untouched vertices from each produces K_{m,m}, all of whose vertices have the same actual degree in G. The m^2 cross edges are all repeated-degree edges, and its alternating Hamiltonian path has order 2m. This yields the claimed repeated-degree certificate. The factor two in the endpoint count is needed in this argument: deleting a perfect matching between two equal-sized classes touches both entire classes with only one missing edge per pair of endpoints.

For the extremal consequence use the established inequality chi(G)<=mp(G), e.g. Caro--Tuza Lemma 8 (orient edges by increasing degree with a total-order tie break and use longest directed paths to color). If mp(G)<=r then G is r-colorable. The displayed threshold ensures m>=ceil((r+1)/2), contradicting mp(G)<=r for every graph with e(G)>f. Conversely the complete multipartite graph attaining Q_r(n) has distinct part sizes, hence distinct degrees on distinct parts; along a monotone path no part can be revisited after leaving it, so mp<=r and f is attained. The same extremal construction has R(G)=0. Thus the assertions for g and AT follow.

For a sharper n-dependent threshold one may keep V_* in place of C_r, and replace r(r+1)/2 by

    [r(r^2-1)-d(d^2-1)]/(12k) + (r+1)q(r-q)/(rk)

when the actual number k of duplicate classes is known. This is simply twice the bound on M/k before taking worst cases. The theorem uses only the uniform upper bound and does not assume this k is observable from an unknown extremal graph without finding a coloring. It is an extremal proof, not a general graph-coloring algorithm.

## 4. Checks, comparison, and remaining gap

The case k=1 is included; the large total Turan deficit cannot be spent entirely on a single duplicate pair because the other r-1 distinct part sizes already consume most of the variance budget. At the opposite extreme k=r-1, the budget bound is loose but valid. Empty classes are excluded only after the numerical condition L_r(n)>=0 has been applied. Strict inequality e(G)>f gives strict variance and endpoint estimates, so rounding m at an integer L_r(n) is valid. For the attained lower bound, n>=binom(r+1,2) guarantees existence of a distinct positive partition. The bound is asymptotically cubic in r, not a claim that the exact threshold has that growth or that the new expression is smaller at every small r.

The source's Corollary 10 has sufficient threshold r times an expression with leading cubic term r^3/24. The present bound is r times an expression with leading quadratic term r^2/2. Their ratio grows on the order of r as r tends to infinity. This is an improvement in the sufficient range of a theorem, not a measured runtime or a solution for the entire small-n range. The certificate also directly bounds the supersaturation target from the source's final Section 6; it is not the exact optimum as a function of the excess.

The reusable principle is to charge the loss budget to multiplicity excess in an integer partition, then force two classes with equal invariant values to retain many untouched representatives. It complements the earlier rainbow hub argument, where a bounded codegree and cross-intersection concentrate families at a vertex. The two settings have different degree constraints; deleting and cloning vertices generally does not preserve exact color balance, so the transfer is at the level of a proven endpoint budget, not an asserted stationarity identity for balanced colorings. Future use of the sharper n-dependent formula must preserve the actual coloring and the excess parameter.

Source: Caro and Tuza, arXiv:2612.16388v1, Proposition 4, Lemmas 5 and 8, Theorems 6, 9 and 11, Corollary 10, and Section 6. The prior distinct-size construction, eventual equality and chromatic bound are attributed to them and their cited antecedents. The new derivation is the variance lower bound with multiplicity excess, the simultaneous untouched-pair certificate and the resulting sufficient thresholds. Written reasoning only; independent review, formal verification and comprehensive priority assessment pending. No experiment or computational check was executed.
