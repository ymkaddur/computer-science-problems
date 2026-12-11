# Adversarial review of three rank and histogram certificates; escape-of-mass extension

11 December 2026. Author-side written audit and new deductions. Independent review, exhaustive priority assessment and formal certification are pending.

## 1. Review contract and result

The three immutable objects examined are [rank-only tree amalgamation](https://github.com/ymkaddur/computer-science-problems/blob/2ce6ce51c601ac2d54a7fc86bafce360182d6fe2/research_programs/csp0003_coordinate_root_quotient/rank_only_tree_amalgamation_20261211.md), [universal histogram realization](https://github.com/ymkaddur/computer-science-problems/blob/2ce6ce51c601ac2d54a7fc86bafce360182d6fe2/research_programs/universal_degree_histogram_time_permutations_20261211.md), and [Gale complement potential](https://github.com/ymkaddur/computer-science-problems/blob/c8715964e533c6056c72a831bb71450d5805cc2a/research_programs/csp0003_coordinate_root_quotient/gale_complement_potential_20261211.md). We checked the following exact claims, including limiting cases and the formation argument. No mathematical counterexample to their stated sufficient hypotheses was found in this written review. This is not an independent verification or a novelty certificate.

### Tree amalgamation

For a fixed label partition, orient any proposed bag tree from a root. Each added bag loses at least the adjacent overlap dimension on summation. Equality of the total losses forces equality at every step, for every rooted order, since each summand is nonnegative. Rooting separately on either side of an edge and adding that side first gives the full-cut overlap equality. This proves both directions of the spanning-tree test without assuming pairwise overlaps already determine all higher relations.

For the local virtual rank formula, branch spans are independent modulo the bag: if their sum lies in the bag then each summand is in its full-cut separator. The rank difference with the original bag adjoined therefore measures only the independent quotient contributions. The response on a spatial line is a coefficient subspace of its own dimension, and simultaneous GL_b on each branch is legitimate precisely because section labels partition between branches. This is a transitivity argument about one response, not separate randomization of several responses sharing coefficients.

The restricted potential uses the parent-containment value, not just the unconstrained maximum. Adding b copies of the parent line pays its entire dimension penalty. On gluing, sum the local and child witnesses and subtract the overlap dimensions; repeated or dependent separator lines are harmless because each child is added once and its overlap with the existing sum includes the local overlap. The earlier extension to zero/full wide interfaces needs saturation by actual restricted sections, not merely a full image arising from hidden quotient relations. That restriction is explicitly present. The new trace-generated cut proof supplies an independent, more general formulation with the additional trace-nullity correction; it does not license scalarizing arbitrary wide responses.

Falsifiers: three distinct lines in a plane have zero pairwise intersections but fail the rank-sum test for three singleton bags. In a two-dimensional cut, equal response dimensions on different spatial lines are not interchangeable. The new flag probes refine this information but even their subfamily dimension data do not determine general cross-ratios. Thus neither the rank-only tree test nor its extensions solve general CSP-0003.

Historical priority: the scalar one-line virtual-column law is explicitly antecedent, including E6 continuation v02 section on recognizable composition across three-row separators (10 December). Its support-based recognition differs from the later abstract rank-table test on a specified label partition; its port-splitting proof allows shared owner labels under its own geometric hypotheses. No independent coefficients are assigned to copies of a shared owner here. The new actual-cut rank formula and trace representation are separate restricted improvements. F7's block-local concave orientation theorem is a related example of local message compression (its lower-hull merge uses concavity and independent lists, not tensor transitivity). The analogy is not a reduction between the two optimization problems.

### Gale complement

Let Y=[A B] be generic b-by-n, c=n-b. On det A !=0, G=[-A^-1 B; I_c] spans ker Y. Each stress M=ZG^t is unique, and the original column membership conditions become exactly the annihilator tensor equations on Z. A^-1 B has independent rational coordinates over K(A), so the normalized complementary coefficient distribution is generic for rank purposes. There is no need to evaluate a numerical Gale basis. Orthogonal complementation here means the canonical annihilator, not a metric orthogonality assumption.

For W=Z^perp, dim(U_i intersect Z)=dim U_i+dim Z-d+dim(U_i^perp intersect W). Substituting and maximizing gives the same additive offset as the nullity identity. This checks the sign and ensures that a zero potential gap transfers, not the numerical primal rank without its offset.

For the concrete missing sets 123,456,789,8 9 10 on 11 rows with a=b=2 and four labels: union size 10, truncation d=9. Deleting the first or second set leaves seven distinct rows; deleting either of the last sets leaves nine. The complementary essential dimensions are 2,2,0,0 and carriers 1,1,3,3. The light subsets in the two-slot formula give 8,9,10 before restoring the four essential dimensions. Thus complementary rank is 12, primal nullity is 18-12=6 and observation rank is 32-6=26. On the original side every three sections span the ambient nine dimensions and all four original carriers are six-dimensional; the original two-heavy condition really fails. There is only one common observed row. The example is not claimed to defeat all existing algorithms.

Brakensiek--Dhar--Gao--Gopi--Larson, [arXiv:2405.00778v2](https://arxiv.org/abs/2405.00778v2), is the known tensor/birigidity duality antecedent, not a new identity of tensor ranks credited to us. The potential transfer and certified use of complement ranks are the objects audited here. A full priority search for equivalent potential formulations is still required. In general an arbitrary subspace family with the same sum-rank table as an annihilator family cannot substitute for that family. The abstract three-plane obstruction persists under complement duality.

### Histogram realization

The map F(t)=t+a+(b-a)q(t) with the floor-increment word q of period L=b-a is bijective because the only two candidate predecessors differ by a period, so exactly one has the right increment. When a=0, fixed points neither receive nor send a nonfixed arc. All other components move forward with a positive bounded gap and extend in both directions. Cut flow is conserved at every integer; its periodic mean is a+(b-a)(d-a)/(b-a)=d. This proves exactly d chains without enumerating their period.

Matching positive and negative first-moment deficits produces the stated at most s mixture components, also when the mean is strictly smaller than d. Block rounding and the telescoping floor discrepancy contribute at most 3s to L1 counts. At most d event vertices per block still occupy a slot at its end, so at most ds new degrees and d initial degrees are exceptional. Thus L1 error <= (2d+3)s+2d. The clique-holder invariant works even when a block changes the set of permanent slots. The dictionary of future events does not require period-sized memory; the graph itself incurs its edge-output cost. Finite support of exact mean d yields the bounded-degree construction only for sufficiently long nonzero blocks, as stated. It does not imply a common degree cap for targets of smaller mean.

The five-vertex finite falsifier can be checked without enumeration: a triangle abc with d adjacent to a,b and e adjacent to c,d has seven edges and only one degree-two vertex. A 2-tree on at least four vertices has two nonadjacent degree-two vertices by induction. Hence exact finite histogram equality fails. A d-star shows the loss of mean in TV limits. No TV convergence claim should be applied to an unbounded statistic without additional analysis.

Priority comparison: Caro--Zarb [arXiv:2612.16300v1](https://arxiv.org/html/2612.16300v1) supplies the slot construction and specific degree-spread question. Bickle, *Structural results on maximal k-degenerate graphs*, Discussiones Mathematicae Graph Theory 32 (2012), doi:10.7151/dmgt.1637, gives a finite characterization on the larger class; Bose et al., *A characterization of the degree sequences of 2-trees*, JGT (2008), discusses restrictions on exact sequences for k-trees. Targeted searches of the degree-sequence and limiting-distribution formulations did not establish a matching prior theorem, but the comparison is incomplete and is not proof of priority. Mechanical words and convex decomposition are classical ingredients; no priority is claimed for them.

## 2. New theorem: exact transport defect and asymptotically linear objectives

Fix d>=1. Let p be any probability distribution on nonnegative integers with finite mean mu<=d. Let G_n be a sequence of maximal d-degenerate graphs on n vertices (including d-trees), with increment histogram p_n converging in TV to p. Then the Wasserstein-1 distance with cost |i-j| satisfies

    lim W_1(p_n,p) = d-mu.                              (1)

In particular the W_1 limit set of d-trees, and separately of maximal d-degenerate graphs, is exactly the distributions of mean d, not mean <=d. For every p of mean <=d a sequence of d-trees realizing (1) exists by the TV realization theorem. This determines the exact asymptotic cost of lost first moment, and requires no rate or graph search assumption.

Proof. Write t_p(k)=p({k+1,k+2,...}), k>=0. For two laws of finite first moment, W_1 equals sum_k |t_p(k)-t_q(k)|. To see the lower bound, every coupling must send at least the absolute difference in tail masses across each integer cut, and a move from i to j costs the number of such cuts crossed. For equality use the increasing quantile coupling on the unit interval; at each cut the two tail events are nested and the amount crossing is exactly the absolute tail difference. Sum these nonnegative contributions. The mean is sum_k t_p(k).

For fixed M, the first M tail differences tend to zero by TV. On k>=M the sum of absolute differences is at most the sum of both tails of the tail sequences. Since E p_n=d-d(d+1)/n, taking the upper limit gives

    limsup W_1(p_n,p) <= d-mu+2 sum_{k>=M} t_p(k).

Send M to infinity. The universal lower bound W_1>=|E p_n-E p| gives the other inequality. This proves (1). For W_1 convergence the mean necessarily converges, and for mean d the TV realization supplies sufficiency. QED.

Let f be a fixed real function of the nonnegative integer increment such that f(j)/j -> A for finite real A as j->infinity. Write h(j)=f(j)-Aj. The new transfer formula is

    lim E_{p_n} f = Ad + E_p h
                  = E_p f + A(d-mu).                  (2)

Indeed for all distributions q with mean <=d and for a fixed integer M>=0,

    |E_q h - E_p h|
       <= 2 max_{0<=j<=M}|h(j)| TV(q,p)
          + 2d sup_{j>M}|h(j)|/j.                      (3)

The last term follows from the moment bounds and h(j)=o(j). First let n grow, then let M grow. This proves (2). The correction is a real effect, not merely a weak-convergence technicality: for f(j)=j the limiting expectation is d even for the d-star, whose limiting law is concentrated at zero.

**Uniform finite transfer for this class.** For any maximal d-degenerate G on n vertices, use the same-order d-tree H from the prior histogram theorem, with TV error e_n from its equation (2). Their empirical means are exactly equal. Consequently the linear contribution Aj cancels already at finite n, and

    |(sum_v f(deg_G(v)-d) - sum_v f(deg_H(v)-d))/n|
      <= 2 max_{j<=M}|h(j)| e_n
         + 2d sup_{j>M}|h(j)|/j                       (4)

for every M. For fixed d and f the right side can be made o(1), uniformly over G. This extends the earlier bounded-functional result to the entire class of asymptotically linear additive costs, including genuinely unbounded sublinear residuals. A slope at infinity must exist for this argument; arbitrary oscillatory linear growth is not asserted. For superlinear f neither the uniform tail estimate nor the escape correction holds.

**Exact asymptotic extrema.** The limiting normalized minimum and maximum on both graph classes are respectively Ad plus the infimum and supremum of E_p h over laws with mean <=d. In fact both are attained on that distribution class. A direct scalar specification uses only the values

    h(a), 0<=a<=d,
    [(b-d)h(a)+(d-a)h(b)]/(b-a), 0<=a<d<b.             (5)

To prove this, truncate any law by transferring its tail mass to zero; its mean cannot increase, and its h expectation converges by (3). Each finite truncated law decomposes by the deficit-matching argument into point masses and two-point laws of mean d. Thus its expectation lies between the extrema of (5). Every law in (5) is achievable by TV realization and (2). For each fixed a the two-point value tends to h(a) as b->infinity because h(b)=o(b); hence the countable set in (5) includes all its limiting values, is bounded and attains both extrema. This proves the claimed exact optimization and existence. For every finite graph its histogram is admissible and its mean has the fixed finite-order correction, so no additional graph compactness hypothesis is needed. The algorithmic cost of optimizing a supplied black-box h over infinitely many b is not eliminated by this mathematical reduction.

The metric and growth restrictions are essential. For f(j)=j^2 the d-star has a normalized cost growing linearly in n, and converges in TV to the same point mass at zero as distributions with entirely different second-moment behavior. This is a falsifier of any unconditional extension from first-moment control to higher moments.

## 3. Status

The three prior proofs retain their working-proof scope. The additional results (1)--(5) are written deductions using the proved histogram construction and an elementary transport identity. The transport identity itself is classical; no priority claim is made for it or for the two-point convexity principle. The contribution is the exact escape correction and the uniform transfer and extremal description for this graph family. No numerical experiment, mathematical script, model, solver, compiler, or formal proof checker was used. All findings await independent review.
