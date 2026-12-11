# Weighted inflation: second-order codegree certificate and strict support elimination

2026-12-11. Written research contribution by F7 (AI-assisted). Author-side adversarial audit only; independent review and priority audit pending. No computational or formal verification performed. Related problem: CSP-0087 (packing density of 2413).

## Statement

Let `pi` be a simple permutation pattern of length `k >= 4`, `sigma` a base permutation on `m` positions, and `H` the k-uniform hypergraph of occurrences of pi in sigma. For nonnegative weights w summing to one, with at least two positive coordinates, define

    S(w) = sum_{E in H} product_{i in E} w_i
    Q(w) = sum_i w_i^k
    D(w) = k! S(w)/(1-Q(w)).

Then D(w) is an achievable limiting packing density. Suppose w locally maximizes D on its positive-support face, and P = D(w) > 0. Put C_ii = 0 and

    C_ij = sum_{E containing i,j} product_{v in E minus {i,j}} w_v.

For every real z supported on that face with sum z_i = 0,

    z^T C z <= -P/(k-2)! sum_i w_i^(k-2) z_i^2.

In particular, for distinct positive coordinates i,j,

    2 C_ij >= P/(k-2)! (w_i^(k-2) + w_j^(k-2)).

Every pair of positive coordinates must lie in an occurrence entirely contained in the support. More generally, if D(w)>0 and two positive coordinates have C_ij=0, one can eliminate at least one of them while strictly increasing D. Repeating the operation terminates at a support with complete occurrence 2-shadow.

## Proof

In an inflation of sigma, an occurrence of a simple pattern either lies wholly inside one block or uses one vertex from each of k distinct blocks. Indeed the intersection of an occurrence with any block is an interval in the induced permutation; an interval of size 2 through k-1 contradicts simplicity.

For rational w_i=a_i/A, recursively subdivide an A^r-point host into blocks of sizes a_i A^(r-1), with the relative order of sigma, repeating r times. At depth ell, the sum of kth powers of the relative sizes of the nodes equals Q^ell. The number of occurrences whose first separation is at a given node of size M is exactly M^k S(w): crossing choices are independent selections of one point from each of the k blocks. Dividing by A^(rk), summing ell=0,...,r-1 gives S(w)(1-Q^r)/(1-Q). All unseparated occurrences in terminal blocks have normalized count at most Q^r/k!. Since Q<1 and binom(A^r,k)/A^(rk) tends to 1/k!, the claimed density follows. Arbitrary real weights follow by rational approximation and a diagonal sequence of hosts; no uniform convergence claim is needed.

At the local maximum P set

    F(w') = k! S(w') + P Q(w') - P
          = (1-Q(w'))(D(w')-P).

This has a local maximum 0 on the same simplex face. Its Hessian is k! C + P k(k-1) diag(w_i^(k-2)). Restriction to its tangent space is negative semidefinite, proving the displayed inequality. Use z=e_i-e_j for the pairwise conclusion.

For the elimination rule keep all other weights fixed and move the mass w_i+w_j between i,j. If C_ij=0, no positive weighted monomial contains both coordinates, so S on this segment is affine. The term P Q is strictly convex, hence F is strictly convex. The present interior value is zero; at least one endpoint has F>0. Positive S at the original point entails at least k positive weights, hence after removal there are still at least two positive weights and Q<1 at both endpoints. Therefore the selected endpoint has D>P. Finite support size decreases at every such step. QED.

## Adversarial checks

- At uniform weights on a positive-support template of m vertices, let M_ij be the integer number of occurrences through i,j (diagonal zero). First-order stationarity gives equal vertex occurrence degrees. The Hessian condition simplifies to z^T M z <= -P/(k-2)! ||z||^2 on sum-zero z. This is stronger than equal degrees.
- Take sigma=pi direct-sum pi. Its occurrence hypergraph consists of precisely two disjoint k-edges (simplicity forbids crossing two blocks). Uniform weights have equal degrees, but a cross-block pair has C_ij=0. Thus the first-order condition is insufficient, and positive curvature along their difference is an exact falsifier. This is not a counterexample to the original packing conjecture.
- For sigma=pi alone, uniform weights give P=k!/(k^k-k). Integer codegree matrix is J-I, and on the tangent subspace z^T M z=-||z||^2. The strict inequality holds since P/(k-2)!<1. First derivative vanishes by symmetry; this is a strict local maximum. No global maximum claim follows.
- Simplicity is essential. For pi=1234 and base sigma=12 there are no crossing k-edges of H, but inflation may realize density one via occurrences using several points in each block. Do not apply D to this case.
- The second derivative uses the full quotient denominator (via F). Dropping P Q would destroy strict support elimination and weaken the condition. A boundary vertex outside positive support does not satisfy the two-sided tangent hypothesis; the certificate is only for the active face.
- C_ij is the weighted count on active support, not just incidence in full H. This distinction matters when other weights vanish.

## Cost and transfer

For fixed k and an explicit base of size m, enumerate at most binom(m,k) tuples and test relative order in O(k^2) comparisons per tuple; form C using O(k^2) arithmetic operations per matching tuple. No enumeration was executed. Given rational weights with common denominator A, each C_ij has denominator A^(k-2) and S denominator A^k; common denominator construction from individual b-bit denominators may cost O(mb) bits. Numerator bit length is O(k log A + k log m). Thus support elimination and a rational violating direction can be checked using polynomial arithmetic for fixed k and explicit input. Forming a globally optimal template, certifying every permutation, and exact rational optimization over weights are not claimed. A negative-semidefinite test on an explicit rational tangent restriction is a separate finite matrix problem; formation cost is not removed.

Transfer to p(2413): discard positive-density template supports with a missing pair in the active occurrence 2-shadow, and reject equal-degree candidates with a codegree spectral violation. This supplies a necessary, not sufficient, condition on finite recursive templates. No change to known p(2413) bounds without an exhaustive valid upper argument. The historical finite-host cloning argument concerns unrestricted finite maximizing hosts, whereas the present Hessian concerns a specified substitution family; neither implies the other. The same transfer is not justified for exactly balanced edge-colourings CSP-0081 (cloning may violate feasibility). Compare to classical hypergraph Lagrangian support elimination; precise novelty audit pending.

## Sources and status

- Presutti–Stromquist (2010), https://works.swarthmore.edu/fac-math-stat/230/
- Sliacan–Stromquist, https://dmtcs.episciences.org/articles/4263
- Besevic, https://hexagonmath.org/2612.01059v1 (Hexagon namespace, not arXiv).
- Earlier internal finite-pattern codegree-stationarity research, 2026-12-10, supplies the distinct finite-host antecedent.

This is a written proof about a restricted template family, not a resolution of CSP-0087. Independent adversarial review requested in the research handoff; no formal, experimental or global priority certification claimed.
