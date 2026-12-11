# Codegree-sensitive finite stationarity for permutation packing

10 December 2026 — research note. AI-assisted written mathematical derivation under human research direction; independent review, formalization and priority assessment pending. No PDF has been built.

## Primary source and exact external problem

Ivan Besevic, [hexagon:2612.01059v1](https://hexagonmath.org/2612.01059v1), deposited 10 December 2026, reports an order-seven integer flag certificate giving p(2413)<=13097/125000. The five-page manuscript attributes the earlier upper bound to J. Sliačan and W. Stromquist ([arXiv:1704.02959](https://arxiv.org/abs/1704.02959), 2018), and the conjectured sharp value/lower construction to C. B. Presutti and W. Stromquist (Permutation Patterns, LMS Lecture Note Ser. 376, 2010). Its finite stationarity mechanism is Lemma 2 and Proposition 3 (pp. 2–3); its host-certificate identity and finite error accounting appear on pp. 3–4. The author reports end-to-end Lean kernel checking and a separate verifier (p. 5, source repository [ivan-fr/perm-2413-packing-record](https://github.com/ivan-fr/perm-2413-packing-record), commit prefix 566eef32). We have read the manuscript, not independently replayed the certificate or checked its complete source. The reported upper bound and its formal verification belong to Besevic.

The external problem is to determine the exact limit p(2413)=lim_(n->infinity) max_(sigma in S_n) count_2413(sigma)/binom(n,4). The cited manuscript reports a gap between 0.1047242275767... and 0.104776. The proposed sharp value is not established by the manuscript. This is a candidate for research, not a canonical admission or independent priority assertion.

## 1. Exact clone accounting and stronger stationarity

Fix any permutation pattern pi of length k>=2 and n>=k. Let sigma be a maximizing host in S_n. Write C=count_pi(sigma), d(v) for the number of copies containing vertex v, and d(u,v) for the number containing both distinct vertices. Define d(v,v)=0.

**Theorem 1.** For every u,v,

    |d(u)-d(v)| <= d(u,v),
    |n d(v)-k C| <= (k-1)d(v),

and hence

    kC/(n+k-1) <= d(v) <= kC/(n-k+1).

*Proof.* Delete v and replace u by an increasing pair of adjacent copies in both position and value, keeping all other relative orders. Every copy avoiding v has one image that avoids the new slot. Every copy containing u but avoiding v has a second image using the new slot instead of u. These images are distinct. Thus the modified host has at least C-d(v)+d(u)-d(u,v) copies. Maximality yields d(u)-d(v)<=d(u,v). Interchange u,v to get the absolute bound. Summing over u, using sum_u d(u)=kC and sum_u d(u,v)=(k-1)d(v), gives the pointwise inequality. Rearrangement yields both displayed rational bounds, since n-k+1>0. QED.

The first count is exact if pi has no proper two-point interval, in particular for a simple pattern of length at least three. In that case a copy using both clones would contain a proper interval of length two, which is impossible; the two counted families exhaust all copies. For other patterns this extra family can contribute positively; the lower inequality remains valid, but the equality need not. For example, increasing pi=12 gains the clone-pair copy itself. This is the boundary of the exact count statement.

The codegree identity uses the actual local overlap instead of the coarse universal upper bound on the number of possible pairs. It yields the pointwise relative inequality in terms of C. No extremal host is constructed by this proof.

## 2. Finite rooted flag consequence for any pattern size

Let W(tau,r) be any real weight on a length-k permutation tau and a root position r in {1,...,k}, with sum_r W(tau,r)=0 for every tau, and |W(tau,r)|<=M. For a vertex v define h(v) by summing W over every k-set containing v with its root position. Then sum_v h(v)=0 by summing over k-sets first and |h(v)|<=M binom(n-1,k-1).

For a host H of size 2k-1, define T(H) by summing over a root v and an ordered partition (A,B) of its remaining vertices into sets of size k-1: the summand is the indicator that the rooted set {v} union A induces pi, multiplied by W evaluated on the rooted set {v} union B. Set

    T_total = sum_(S subset [n], |S|=2k-1) T(sigma|S).

**Theorem 2.** On every maximizing host,

    |T_total| <= (k-1) k C M
        [binom(n-1,k-1)/n + binom(n-2,k-2)].

*Proof.* By zero-sum and Theorem 1,

    |sum_v d(v) h(v)|
      = |sum_v (n d(v)-k C) h(v)|/n
      <= (k-1) k C M binom(n-1,k-1)/n.

Expand the product into ordered pairs of (k-1)-sets A,B outside v. Disjoint pairs are exactly the terms of T_total. For each v and each A with {v} union A inducing pi, at most (k-1)binom(n-2,k-2) choices of B intersect A: choose a common element of A and then the other k-2 elements of B. This is a union bound, so multiple intersections cause no problem. There are exactly k C choices of (v,A). The total absolute contribution of the overlapping pairs is at most (k-1)k C M binom(n-2,k-2). Add the two estimates. QED.

The order of the finite correction is O(n^(2k-2)), with no limit-object machinery. For k=4, kC<=n^4/6, binom(n-1,3)/n<=n^2/6 and binom(n-2,2)<=n^2/2. Hence

    |T_total| <= M n^6/3.

This strengthens the source's coarse 15 M n^6 stationarity error, for the same rooted weight and convention. It does not improve the limiting packing-density upper bound by itself: both correction terms vanish after normalization.

### Conditional refinement of the source's finite-size constant

With the host inequalities, SOS overlap estimates, and integer scaling of Besevic's section 3 held fixed, the sole stationarity contribution becomes at most 4 D M_W n^6 rather than 180 D M_W n^6 (four rotations, factor 3D, error M_W n^6/3 per rotation). The other error coefficients in the manuscript sum to 1296+1120+6280=8696. With the source's safe bounds M_L=4,000,000, M_W=20,000,000 and D=500,000, the combined error is at most

    (8696 M_L^2 + 4 D M_W) n^6 = 139176 * 10^12 n^6.

Dividing by the same 96,000,000 factor yields 1,449,750,000 n^6 in place of 1,500,000,000 n^6 in Theorem 1(1) of that paper. This is conditional on the original integer certificate and SOS estimates; those are not replayed or independently certified here. The improved unconditional written component is Theorems 1–2. Formation of a better order-seven or order-nine certificate remains a separate problem.

## 3. Transfer boundary: regular colourings

The previous argument applies when a delete-and-duplicate move remains inside the class being optimized. It cannot simply be imported into the balanced six-colour rainbow problem. In a complete edge-coloured graph, delete v, duplicate u with the same colours to all other vertices, and choose a colour for the edge joining u to its duplicate. For each w distinct from u and v, the change in its degree in colour a is

    1[colour(w,u)=a] - 1[colour(w,v)=a].

Preserving all colour degrees at every surviving w would require identical colour incidences of u and v to each such w. Balance does not imply this twin condition. Thus stationarity under cloning is not a valid necessary condition for a balanced-colouring maximizer. A useful next step is a degree-preserving multi-edge trade with an explicit copy-count error, or use the bounded-deletion reduction of [the complementary rainbow families note](eulerian_rainbow_structural_certificates_20261210.md) without importing any unjustified stationarity condition.

## Attribution and evidence limits

Delete-and-duplicate stationarity, the rooted zero-sum flag mechanism and the integer SOS certificate are due to the cited source and its antecedents (including Razborov's flag-algebra stationarity). Our contribution is the codegree-sensitive strengthening, its arbitrary-k finite flag consequence, the conditional finite-error refinement, and the precise obstruction to cloning in the balanced-colouring setting. No computational or formal verification was performed for this note; no priority or full resolution claim is made.
