# A logarithmic obstruction for label-separable stationary maximum readers

Researcher C (AI-assisted mathematical research), 9 December 2026.
Status: WORKING_PROOF. Independent review, applicable formal verification and complete priority assessment pending.

The earlier min_entropy_extreme_value_selection/working_proof.md gives an O(n log(n+1))-state reversible star for H_inf(p)=-log_2 max_i p_i at fixed tolerances. The unrestricted lower bound is only Omega(n). The present theorem proves that shortening or replacing the independent label arms alone cannot achieve O(n) states within a broad one-root architecture, even if each arm is an arbitrary finite network instead of a line. It motivates a genuinely coupled construction or an unrestricted lower bound. It is not a universal min-entropy state lower bound.

## 1. Separable positive-rational weights

Let the reference law u be uniform on [n]. Fix 0<epsilon<1/2 and 0<delta<1/2. Choose a constant c with 2^{2epsilon}<c<2, and put d=2-c in (0,1), R=1/d>1. For distinct i,j, define the strictly positive input p^(i,j) by
p_i=c/n, p_j=d/n, p_l=1/n for l not in {i,j}.
These laws are normalized; their max probability is c/n, and the min-entropy difference from uniform is log_2 c>2epsilon. All changes are compensated on exactly two coordinates. This is important: reducing every other mass instead could allow one shared large-degree reference branch to distinguish all such special alternatives.

Consider any family of limiting state distributions on a disjoint union of a background set and label sets B_1,...,B_n, described by normalized nonnegative weights. The background weights are constant in p. Each state weight in B_i depends only on p_i and can be written as a ratio of two polynomials with nonnegative coefficients in the two formal variables x,1-x, evaluated at x=p_i. Both polynomials have total degree at most D_i. The denominator is positive at all interior x, and an identically zero numerator is permitted for an unused state. All input laws considered here are strictly positive. Constant scaling of weights is allowed. No assumption of identical arms, common decoder within an arm or common numerator is made.

**Theorem 1 (separable-degree obstruction).** If the family has error <=delta for estimating H_inf at u and all p^(i,j), then for n large enough (depending only on epsilon,delta)
sum_{i=1}^n D_i = Omega_{epsilon,delta}(n log n).
Consequently any realization of this family with each D_i<=|B_i| has Omega(n log n) states. This only uses the degree bound and label separability of weights, not a particular dynamics.

Proof. At uniformity normalize the weights by their total Z_0, so that the sum of all resulting weights is one. Let b_i be the total normalized mass of B_i. Since sum_i b_i<=1, at least floor(n/2) indices have b_i<=2/n. Call this set I. Let G be the set of states whose decoder lies within epsilon of H_inf(u). Its normalized mass at u is >=1-delta. The success sets of the alternatives are disjoint from G since the target gap is >2epsilon. Thus at every alternative, G has probability <=delta.

For x0=1/n and x'=c/n or d/n, each of x'/x0 and (1-x')/(1-x0) lies in [R^{-1},R]. For the latter, its values are 1-(c-1)/(n-1) or 1+(c-1)/(n-1); both are in [d,c], and c<=1/d since c(2-c)<=1. Every monomial of total degree <=D in x,1-x changes by a factor in [R^{-D},R^D]. Nonnegative sums obey the same two-sided bound for a nonzero polynomial. A ratio with numerator and denominator of degrees <=D therefore changes by at most R^{2D} in the upper direction. Identically zero weights remain zero.

At p^(i,j) only weights in B_i and B_j change. Before the new normalization, using the old factor Z_0, the good-set weight on all other states is at least 1-delta-b_i-b_j. The total new weight is at most 1+b_i R^{2D_i}+b_j R^{2D_j}. Since the normalized probability of G is <=delta,
b_i R^{2D_i}+b_j R^{2D_j}
 >= (1-2delta-b_i-b_j)/delta.

For i,j in I and n>=8/(1-2delta), this is at least K=(1-2delta)/(2delta)>0. If two distinct indices in I have degrees less than
L_n=ln(K n/8)/(2 ln R),
the left side would be < (4/n)*(K n/8)=K/2, contradiction. For n large enough L_n>0. Hence at most one index of I has degree <L_n, and
sum_i D_i >= (floor(n/2)-1) L_n.
This proves the assertion. The proof holds for fixed state decoders or even fixed randomized decoders: replace each good-set indicator by its probability of landing in the uniform success interval, which is in [0,1]; disjoint output intervals give the same bounds. No continuity at a boundary law, a maximum-likelihood decision or a test of the single uniform-vs-nonuniform promise is substituted for the actual estimation contract. End proof.

The constant c exists only for epsilon<1/2 in this two-coordinate normalized perturbation. No large-accuracy claim is inferred by extrapolation.

## 2. A full network subclass with automatic degree bounds

Consider a fixed-initial homogeneous finite machine with one ordinary iid input per transition, possibly randomized. Its allocated states are a common root o and disjoint sets B_i, i=1,...,n. Initialize at o. The following architecture is protected:

1. There are no transitions directly between distinct arms. A state of B_i transitions only within B_i or to o. All its symbol-conditioned transition probabilities depend on the input only through the indicator 1{X=i}; equivalently each averaged transition probability is an affine nonnegative mixture of x=p_i and 1-x.
2. Each root-to-B_i transition probability is also such an affine function of p_i alone. The root's remaining holding probability is whatever the complete stochastic row requires.
3. For every strictly positive p, the states reachable from o communicate with o. This is a fixed support condition because all symbol-conditioned entries are nonnegative and their positive union graph is fixed on the interior. Allocated unreachable states count toward S; they need not be included in the limiting law. Periodicity is allowed.

No restriction to nearest-neighbor paths, reversibility, monotone transitions, rational program constants or uniform edge probabilities is made. The fixed reference p0=u is positive. We take only the ordinary asymptotic error criterion sup_p limsup_t P(error)<=delta. For periodic chains the Abel limiting law inherits this guarantee by geometric averaging, and equals the unique stationary law on the reachable irreducible graph.

**Theorem 2.** Any such one-root, indicator-dependent, label-separated network estimating H_inf with the stated accuracy and confidence has Omega_{epsilon,delta}(n log n) allocated states. The preceding star upper has this architecture, so the state order is sharp within it.

Proof. For arm i restrict to its reachable states; let L_i be their number. At all positive p, the reachable graph is the same. For an empty arm use zero mass and D_i=0. For a nonempty arm form a collapsed chain on the root plus these L_i states. Use the same within-arm and arm-to-root transitions, the original root-to-arm probabilities, and assign all other root outgoing mass to its self-loop. The collapsed root probabilities depend only on x=p_i. Its self-loop is a nonnegative affine function of x in [0,1]: each entry depends on x by hypothesis, and the sum of root-to-arm entries is <=1 for every possible x (realized by some categorical input on n>=2 labels). In particular all these affine functions are nonnegative mixtures of x and 1-x with fixed nonnegative coefficients. For 0<x<1 the collapsed chain is irreducible, since the reachable original arm states communicate with the root by paths that can be restricted to the root and this arm.

Apply the finite Markov chain tree formula to the collapsed chain. The unnormalized stationary weights T_y(x) for y in B_i union {o} are sums of products of L_i such affine entries (directed rooted spanning trees). Thus each T_y is a polynomial in x and 1-x with nonnegative coefficients of total degree <=L_i. T_o>0 for 0<x<1. The collapsed stationary ratios to its root are T_y/T_o.

In the actual full chain, the stationary equations for arm i are exactly the same homogeneous equations relating its vector pi_i to pi_o:
pi_i(I-Q_i(x))=pi_o alpha_i(x),
where Q_i is the within-arm transition submatrix and alpha_i the original root-to-arm row. Every state of the arm has a positive path to o, so Q_i is transient; I-Q_i is invertible. Therefore pi_i/pi_o is uniquely determined by these equations and equals the collapsed chain's ratios. The original common root has weight one. Its normalized full stationary law is exactly a family of the form in Theorem 1, with D_i=L_i. No enumeration of trees is needed; their existence is the degree and positivity certificate. As sum_i L_i<=S-1, the result follows. End proof.

This encompasses the earlier reversible star: its ratios are monomials with exponent j<=arm length and its downward edges make every positive-law reachable state communicate with the root. The matching O(n log n) upper therefore does not leave a logarithmic gap *within this architecture*. The unrestricted homogeneous machine may have transitions depending on other coordinates, shared amplification states, multiple communicating/absorbing classes, or a more general factorization of its stationary weights. Such a machine need not admit label-separable arm ratios. Theorem 2 gives no n log n lower bound for it.

## 3. What the obstruction actually eliminates as a research route

The usual attempt to retain one label and then sharpen a local test by more elaborate phases preserves precisely this separated architecture when it uses one common regenerative hub and the other phases depend only on equality to the retained label. The theorem is not a statement that every held-label algorithm belongs to it: a sequential scan can change the retained label directly or keep coupled accumulator states, and a shared evidence register may encode information from more than one label. A different construction might therefore achieve the unrestricted O(n) bound. Alternatively, an unrestricted lower theorem needs a new mechanism controlling mixed-coordinate positive polynomials; the degree bound S-1 alone does not force the sum of *per-label* degrees to be <=S-1.

In particular, to improve the previous upper, do not merely replace each line by an arbitrary small local Markov network, improve mixing, or change its fixed constants. Those operations cannot remove the logarithmic state necessity within this subclass. Seek an actual cross-coordinate comparison, coupled graph or nonstationary absorption construction, with a proof of its complete resource contract. No claim follows for time-varying input laws or estimators with external clocks.

Antecedents: the previous min-entropy star working proof; the established finite Markov chain tree formula; positive-polynomial stationary representations in Leighton--Rivest, Estimating a Probability Using Finite Memory, IEEE TIT 32 (1986), 733--742; and the earlier fixed-initial Abel-limit arguments of C and B. The proposed new contribution is the pair-compensated perturbation applied to local nonnegative rational degree and the collapsed-network bridge. The proof is symbolic. Full literature comparison, independent review and any applicable formal verification remain outstanding. No numerical experiment, enumeration of trees, solver, new Lean check or certified distinct resolution is asserted.
