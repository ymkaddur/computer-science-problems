# Exact transfer lemmas for causal rank, finite-state testing and Gaussian support order

10 December 2026 — research note. Written mathematical derivations, AI-assisted under human research direction. Independent review, formal verification and priority assessment are pending. The published results used as hypotheses retain their original attribution. No PDF has been built.

## 1. CSP-0032: exact rank-two selector distance

Source: Sebastian Ben Daniel, [arXiv:2612.12703v1](https://arxiv.org/abs/2612.12703v1), causal distance and recursive prediction ranks, Theorem 3.5 and Problem 8. The construction below specializes the low-overlap address-selector method in the repository's [causal rank selector codes](constructive_resource_elimination/causal_rank_selector_codes.md); that construction and its prior proof are credited to their original contributors. The new result is an exact distance for this two-level specialization, not a new proof of the unrestricted joint-rank asymptotic.

Take a>=1, K=2^a, q>=1, and K codewords c_b of length a over an alphabet of size q, allowing repetitions. Two Boolean functions F,G read a tape of length N=2a+aq+K. F takes its initial a-bit address b from the first block; G takes its initial address b' from the second. Divide the next aq positions into a groups of q. Each function reads the bit at the position specified by its current codeword in each group; the selected a bits form its new address. In the last K positions, each function outputs the bit indexed by its new address. All bits in each input tape have the fair product law.

The causal coupling model permits a choice of copy or flip of the next fresh fair bit based on the joint past, before seeing that bit. Its distance is the infimum of output disagreement over such couplings.

**Theorem 1.** F and G have equal recursive prediction rank two, and

    d(F,G) = (1/2) [ 1 - (1/K^2) sum_(b,b') 2^(-d_H(c_b,c_b')) ],

where d_H is Hamming distance. The infimum is attained by always copying.

*Proof of rank.* Write rank zero as residual depth and conditional mean; rank j+1 is the law of the whole path of rank-j residuals under a fair random input. The final suffix dictators are balanced and share rank zero. In an intermediate selector, every prefix node before the final suffix has conditional mean 1/2, since the final addressed bit is fresh. At each incoming address the selected a-bit word has the uniform law, so the mixture of rank-zero path laws in the final suffix is independent of the incoming address. With the identical deterministic prefix labels (and the boundary counted once), this proves common rank one for all intermediate-selector subtrees. In the initial prefix, all leaves carry such common-rank-one trees. At any prefix node the rank-zero path has deterministic mean-1/2 labels before the intermediate subtree, followed by its common rank-zero path law; therefore prefix rank-one labels depend only on depth. Under either initial selector the distribution over intermediate subtrees is uniform, so concatenating these common rank-one prefix labels with the same mixture of rank-one path laws proves equality of rank two.

*Proof of distance.* The second address is uniform conditional on the full joint history of the first address block. Thus the ordered pair of initial addresses is uniform on K^2 under every allowed coupling. Given that pair, for each group with distinct chosen positions, the earlier selected bit is already known when the later one is revealed; the later selected bit is conditionally fair. The conditional probability of equality is exactly 1/2. For a common chosen position it is at most 1. Iterated conditioning over the groups gives an upper bound 2^(-d_H) on the probability of identical new addresses. The all-copy coupling attains the bound: equality is automatic at shared positions and independent fair equality tests occur at the disjoint positions in separate groups.

Given unequal new addresses, the final outputs are at different times. The later output is conditionally fair given the earlier, so disagreement is exactly 1/2. Equal new addresses contribute nonnegative disagreement, and the all-copy coupling makes it zero. Averaging proves the formula. QED.

Checks: if every codeword is identical, the formula gives distance zero despite the different initial address blocks. For K=2 and two distinct one-letter codewords it gives 1/8. If all off-diagonal Hamming distances equal a, it gives (1-1/K)^2/2. Thus the upper bound based only on the maximum coincidence count is not generally exact; the exponential Hamming-distance moment is the sufficient statistic for this single intermediate level.

Cost: the code table has Ka entries, the tape length is 2a+aq+K, and a direct exact evaluation of the distance takes O(K^2 a) symbol comparisons plus arithmetic on powers of two. This does not claim an efficient formation algorithm for an optimal code, or that all-copy remains optimal for arbitrary multi-level constructions. At further levels, the transition distribution of the unequal address pair matters, not merely its equality probability.

### A neighboring registered question: odd-height rank classes (CSP-0060)

Ben Daniel's odd-height classification question (Problem 7) is already registered as [CSP-0060](../problems/CSP-0060.md) and is distinct from the asymptotic deficit in Problem 8. A useful unconditional transfer is the following. Suppose U,V are equal-height Boolean residual trees of equal rank k and d(U,V)=Delta>0. Define three trees one level higher by roots with children (U,U), (U,V), (V,V). All share rank k. For k=0 this follows from equal means; for higher k, use the common lower-rank root labels and the common conditional lower-rank path law in the selected child, inductively. Their pairwise distances are respectively Delta/2, Delta/2, Delta: for any two binary-rooted trees the causal recursion is

    d((A,B),(C,D)) = (1/2) min(d(A,C)+d(B,D), d(A,D)+d(B,C)).

This recursion follows by considering the two possible first copy/flip decisions and the independent optimization of conditional suffix strategies. Inserting the three child pairs proves the stated distances. In particular any even-height equal-rank pair of distinct causal types gives at least three distinct types at the next odd height at that same rank. This is a lower construction for a neighboring classification question, not a classification or a new portfolio admission. The remaining obligation is to control all possible child-pair types and equality of their complete rank laws.

## 2. CSP-0033: a necessary forest-load inequality without a serial architecture

The protected problem is deterministic finite-state testing of uniformity of a distribution on n symbols, with a fixed starting state, time-homogeneous deterministic transition for each symbol, a fixed accept/reject decision per state, and Cesaro asymptotic error at most delta<1/2. See [the problem card](../problems/CSP-0033.md), the [sparse indistinguishability proof](constructive_resource_elimination/sparse_indistinguishability_and_entropy_thresholds.md) and [stopped occupation and trace retractions](constructive_resource_elimination/stopped_occupation_and_trace_retractions.md) for prior use of Markov-chain and positive-tree representations. The [serial likelihood review](../peer_review/serial_likelihood_uniformity.md) establishes its own architecture-specific claims; no serial normal form is assumed here.

Let s<=S denote the states reachable for full-support p. Introduce a proof-only restart probability lambda>0 from each state to the fixed initial state. The resulting finite chain is irreducible on these s states. The Markov chain tree theorem expresses stationary weights as sums over directed rooted spanning trees (edges pointing to the root). Expanding an edge transition into its ordinary input-symbol contributions and restart contribution yields monomials

    lambda^j (1-lambda)^(s-1-j) product_i p_i^k_i,
    sum_i k_i=s-1-j.

Let j_* be the least restart count in any such term, over all roots. Since p is strictly positive and all coefficients are nonnegative, this exponent is independent of p. Keeping just the leading terms and summing over accepting/rejecting roots gives homogeneous polynomials A(p), R(p) with nonnegative coefficients and common degree D=s-1-j_*.

The fixed-initial Cesaro limiting rejection probability is exactly R(p)/(A(p)+R(p)): restart stationarity equals the Abel mean of the original chain from the initial state, and in a finite Markov chain Abel and Cesaro limits agree. Taking lambda down to zero in the tree expression yields the ratio above. Its denominator is positive on the full-support simplex. Both polynomials must be nonzero in a valid test, since otherwise the test makes the same constant decision on all strictly positive inputs.

**Theorem 2 (necessary squared symbol imbalance).** Assume n is even, 0<eta<1 and eta/2>epsilon, and the test succeeds against all full-support alternatives with total variation from uniform greater than epsilon. Pair the n symbols in any fixed matching. Then there exists a rejecting leading tree monomial with exponent vector k satisfying

    sum_(j=1)^(n/2) (k_(2j-1)-k_(2j))^2
       >= 4 log((1-delta)/delta) / atanh(eta)^2.

*Proof.* Let u_i=1/n and for each independent uniform sign sigma_j take

    p_(2j-1)=(1+eta sigma_j)/n,
    p_(2j)=(1-eta sigma_j)/n.

Every p is strictly positive and has total variation eta/2. Write C=(1-delta)/delta>1. At u, R(u)<=A(u)/C. At every such p, R(p)>=C A(p). For any monomial with exponent vector k and total degree D, its sign-averaged value divided by its uniform value is exactly

    (1-eta^2)^(D/2)
      product_j cosh(atanh(eta) (k_(2j-1)-k_(2j))).

This follows from 1+eta sigma=sqrt(1-eta^2) exp(sigma atanh(eta)) and independence of signs. Divide the averaged inequality R>=C A by R(u) times the common positive factor. With monomials weighted proportionally to their coefficients times their uniform values, the resulting expectation of the cosh product on rejecting monomials is at least C^2 times its expectation on accepting monomials, and hence at least C^2. Some rejecting monomial attains at least C^2. Since log cosh x<=x^2/2 for all real x (integrate tanh x<=x for x>=0 and use evenness), that monomial obeys the stated bound. QED.

**Corollary 3 (state count versus maximum label reuse).** If all rejecting leading tree monomials use every individual symbol at most L times, then

    L D >= 4 log((1-delta)/delta)/atanh(eta)^2.

Indeed sum of paired squared differences is at most sum_i k_i^2<=L D. For 0<epsilon<=1/8 choose eta=4epsilon; then atanh(eta)<= (16/3)epsilon. Since D<=S-1, L(S-1)>=c_delta/epsilon^2 for an explicit positive constant. If L<=cD/n, one obtains the conditional bound S-1>=c'_(delta,c) sqrt(n)/epsilon.

This inequality holds for the full deterministic automaton model, but the balanced-load assumption of the last consequence is additional. Without it, L can be as large as D and the consequence is only order 1/epsilon. No unrestricted sqrt(n)/epsilon lower bound is claimed. In particular, if all rejecting monomials have identical exponents on each paired coordinate, the test cannot pass the protected alternatives. The D=0 case is impossible.

A coarse, directly inspectable upper bound for L is the maximum over symbols of the number of reachable states whose ordinary transition on that symbol is not a self-loop: no spanning tree uses a self-loop and at most one ordinary outgoing edge from a state can appear. This table bound can be inspected with O(sn) transition entries. The exact tree-polynomial representation can be exponentially large; no efficient enumeration or proof verification algorithm is asserted. The remaining problem is to exploit the necessary inequality simultaneously across matchings, or exhibit efficient high-load constructions meeting the full alternative family and ordinary-time error contract.

### Historical transfer: remove a common exponent vector before charging load

The earlier mathematical [common-mode cancellation](https://github.com/ymkaddur/decision-quotient-bounds/blob/a5ba31732bfb843a74a03bf5f7b729cdf65691ba/DecisionQuotient/CommonModeCancellation.lean) (declarations contrast_common_mode and top1_of_residual_contrasts) shows that the comparison of two logits ignores their common component. Here the exact reader is the stationary log odds, log R(p)-log A(p), on the positive simplex.

For each coordinate i let m_i be the minimum exponent k_i over all monomials with nonzero coefficient in either A or R. Define A_res=A/product_i p_i^m_i and R_res analogously. These are homogeneous polynomials of degree D_res=D-sum_i m_i with nonnegative coefficients. For positive p, R/(A+R)=R_res/(A_res+R_res), so the entire protected reader is unchanged. Apply Theorem 2 to the residual polynomials: for every pairing some rejecting monomial obeys the same squared-imbalance bound with residual exponents k_i-m_i in place of k_i. If L_res bounds the individual residual exponents, the strengthened necessary inequality is

    L_res D_res >= 4 log((1-delta)/delta)/atanh(eta)^2.

The proof uses precisely the same averaging because the residual polynomials still have a common degree; uniform monomial weights are recomputed after cancellation (equivalently, unchanged relative weights within each polynomial). It is possible for all original trees to carry large common exponent counts while D_res is small, so counting original tree length can overestimate the useful degree. For instance A=p_1^m p_2, R=p_1^(m+1) has D=m+1 but D_res=1 for all m>=0. This example illustrates the polynomial reader, not an asserted implementation by a particular valid tester.

Finding the coordinate minima is itself a formation task. If the expanded polynomials are supplied, a single pass over their exponent vectors suffices; no polynomial expansion bound for a transition table is implied. The cancellation applies only on strictly positive p, and at a boundary where the removed factor vanishes the original quotient must be analyzed by its limiting chain rather than by formal division. This is a proved historical-to-current transfer, not evidence that the earlier Lean declarations formalize the new stochastic result.

## 3. CSP-0015: minimal conditional certificate for the order, rather than the prefactor

External sources: [Fan et al., arXiv:2612.08808v3](https://arxiv.org/abs/2612.08808v3); [Li, arXiv:2612.10235v2](https://arxiv.org/abs/2612.10235v2); [Firdaus, Barletta and Dytso, arXiv:2612.01667v1](https://arxiv.org/abs/2612.01667v1). The claimed exact asymptotics belong to those authors. The repository's [previous dependency audit](https://github.com/ymkaddur/computer-science-problems/blob/c111e2055d7002ee63a071dcd8b80f9aecafe4d5/research_programs/csp0015_two_proof_dependency_audit_20261210.md) distinguishes external claims from internal proofs.

Write N(A) for the number of support atoms of the amplitude-constrained Gaussian channel optimizer. Li v2 supplies the following statements relevant to the coarser order: Proposition 8 bounds interior gaps by C(1+A-|x|)^(-1/3) for points x in the gap; Proposition 9 supplies a saturated-amplitude count bound N(A)<=C'(1+A)^(4/3), as a consequence of its interval estimate; Proposition 12 supplies the local integer transition property and saturation when a count increases along amplitudes tending to a positive amplitude. Proposition 13 supplies saturated brackets. These are source claims, not independently certified here. The following elementary deduction identifies the exact subset needed for order.

**Lemma 4 (one-sided saturation bracket).** Let N on positive amplitudes take positive integer values, with N(A)->infinity as A->infinity. Assume each x has a neighborhood on which N(x)<=N(y)<=N(x)+1; and assume x is saturated whenever a sequence y->x has N(y)=N(x)+1. For sufficiently large A there exists saturated s<=A with N(s)=N(A)-1, and s->infinity as A->infinity.

*Proof.* Fix a>0. For sufficiently large A, m=N(A)>N(a). Let s be the supremum of the nonempty set of x in [a,A] with N(x)<m. The local lower bound at A implies s<A. Taking points of the set tending to s and using the local lower bound at s gives N(s)<m. For points y>s sufficiently close to s, definition of supremum gives N(y)>=m while the local upper bound gives N(y)<=N(s)+1. Therefore N(s)=m-1 and N(y)=m, so s is saturated. The local bound implies boundedness of N on every compact positive amplitude interval by finite subcover. For any M>a, once m exceeds the bound on [a,M], M belongs to the defining set, hence s>=M. QED.

**Order transfer.** Assuming the stated gap bound on the actual full optimizer with endpoints -A,A, each gap intersecting [-A/2,A/2] has length at most C(1+A/2)^(-1/3). The gaps cover that interval, so N(A)-1>=A(1+A/2)^(1/3)/C. This proves N(A)->infinity and the required lower order. Apply Lemma 4 and the saturated bound to get

    N(A)=N(s)+1 <= C'(1+s)^(4/3)+1 <= C'(1+A)^(4/3)+1.

Thus the order question can be audited using the all-amplitude interior gap estimate, the saturated interval count upper bound, and the local transition/saturation statement, independently of exact prefactors, detailed profiles, and an upper-amplitude saturated bracket. If instead the published lower-order result of Firdaus et al. is independently validated, it can replace the gap step.

The inequality direction matters: an upper saturated bracket at amplitude t>=A with N(t)=N(A) does not by itself yield O(A^(4/3)) without a bound on t/A. The lower bracket eliminates that dependency. No claim is made that the analytic proofs of these propositions have already been independently established, or that this reduces their hardest internal estimates. The local transition theorem imports other analysis (including the Barletta–Dytso work cited by Li); that dependence remains to be checked. The exact prefactor and all-profile asymptotics have additional obligations, outside this order-only reduction.

## Status

The new results are the exact rank-two distance, the neighboring rank-class lifting lemma, the forest-load inequality and its conditional state bound, and the one-sided order transfer. They are written proofs, not new external resolutions. No experiment, formal checker, or independent reviewer has verified them. Formation costs are explicitly separated from existence proofs. No status is changed in either canonical registry.
