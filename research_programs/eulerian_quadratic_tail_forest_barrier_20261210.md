# Quadratic Eulerian tail bound and a barrier for positive forest relaxations

10 December 2026. Written mathematical derivations under human research direction, AI-assisted. Independent review, priority assessment and formal verification pending. No computations or experiments executed.

## 1. CSP-0076: a quadratic threshold for a bounded-row tail

Use E(a,b) for the number of permutations of a+b+1 with a ascents and b descents, a,b nonnegative integers. By symmetry this is also the Eulerian number with a descents. The Eulerian square in Wang–Yang's Conjecture 4.3 is the submatrix E(n,k-1), n,k>=1. See [Wang and Yang, Total positivity of Narayana matrices](https://arxiv.org/abs/1702.07822), Conjecture 4.3, and [Davis's Eulerian-square dossier](https://itsdavis.com/solved-conjectures/docs/research-results/wang-yang-eulerian-square/), accessed 10 December 2026. The latter establishes strict total positivity in a bounded-row tail by an inclusion-exclusion approximation to a Vandermonde matrix, with a sufficient tail threshold of order A^3 log A for rows up to A. Its approximation and tail reduction are prior work, not new here. The following strengthens that threshold by estimating the inverse of the *normalized* Vandermonde matrix rather than bounding the determinant perturbation term by term.

**Theorem 1.** If A>=1 and M=A+1, the infinite rectangle E(a,b), 0<=a<=A and b>=8M^2, is strictly totally positive. By symmetry the analogous bounded-column tail has the same bound.

*Proof.* It suffices first to handle any strictly increasing row list a_1,...,a_d in [0,A], with d<=M, and consecutive columns b,b+1,...,b+d-1, b>=8M^2. Set x_i=a_i+1 and z_i=x_i/M. Inclusion-exclusion for Eulerian numbers gives, for m=a_i+b+j+1,

    E(a_i,b+j) = sum_(h=0)^a_i (-1)^h binom(m+1,h)(x_i-h)^m.

Here b<=m and m+1<=b+2M. Divide row i by x_i^(a_i+b+1) and column j by M^j (j=0,...,d-1). The resulting matrix is V+Delta, where V_ij=z_i^j. Since 0<z_i<=1 and 1-h/x_i<=exp(-h/x_i),

    |Delta_ij| <= (1+exp(-b/M))^(b+2M)-1 <= exp(u)-1,
    u=(b+2M)exp(-b/M).

For fixed M>=2 the function u decreases for b>=8M^2. The entries of column i of V^(-1) are the coefficients of the Lagrange polynomial

    ell_i(z)=product_(k!=i)(z-z_k)/(z_i-z_k).

The sum of their absolute values is at most

    (2M)^(d-1)/[(i-1)!(d-i)!],

because the z_k lie in (0,1] and their ordered spacings are at least 1/M. Sum over i: the maximum row sum of V^(-1) is at most (4M)^(d-1)/(d-1)! <= exp(4M). Furthermore

    2M exp(4M)u <= 2M(8M^2+2M)exp(-4M) < 1.

The final strict inequality follows from exp(4M)>(4M)^4/24=(32/3)M^4 > 16M^3+4M^2 for M>=2. Thus u<1; exp(u)-1<=2u for 0<=u<=1 (by convexity and e-1<2). Consequently ||V^(-1)Delta||_infinity<=2d exp(4M)u<1. For 0<=theta<=1, I+theta V^(-1)Delta is invertible: a nonzero null vector would contradict the norm bound. The real determinant det(V+theta Delta) therefore never vanishes, and at theta=0 is the strictly positive Vandermonde product. At theta=1 it is still positive, and the original row and column scalings are positive.

For any finite consecutive-column rectangle inside the indicated tail, all solid minors are included in this argument. The classical Fekete criterion for strict total positivity (positivity of all solid minors implies positivity of every minor; see [Fallat, Johnson and Sokal, Total positivity of sums, Hadamard products and Hadamard powers](https://arxiv.org/abs/1612.02210), Theorem 2.2) applies to that finite rectangle. Any desired finite minor is contained in one. This proves the claimed infinite-rectangle statement. QED.

The case A=0 is trivial: E(0,b)=1. The proof does not cover a genuinely mixed unbounded-row and unbounded-column minor. It also does not use or require the spectral-envelope condition that fails in the positive Eulerian tail in [our earlier note](eulerian_rainbow_structural_certificates_20261210.md).

**Finite reduction.** For any fixed h-row set with maximum row A, it suffices to check solid minors of its row-set rectangle starting at a column b<8(A+1)^2 (row contiguity refers to the order in that set, not to all integer row indices). All other solid minors are automatically positive by Theorem 1. The number of these remaining tests is at most 8(A+1)^2 h(h+1)/2. In fact the stronger initial-minor criterion (Fallat–Johnson–Sokal, Theorem 2.1 in the same source, p. 4) only needs contiguous rows and columns with either the first row or the first column included. Put B=8(A+1)^2; on any such finite rectangle, initial minors with starting column b>=B are positive already. Starting the columns at zero, at most h(B-1)+h(h+1)/2 distinct initial minors remain; checking these suffices for all finite rectangles and hence the whole row set. The bound also holds when the starting column is positive. For h of order A this is O(A^3) tests, rather than O(A^4 log A) for the corresponding initial-minor test with the preceding cubic-logarithmic threshold. These are counts of sufficient tests, not measured runtimes or a uniform bound independent of A. All relevant entry arguments have a+b+1=O(A^2) and the inclusion-exclusion formula bounds entry bit lengths by O(A^2 log(A+1)); determinant evaluation and acquisition costs must still be charged. No determinant was computed for this note.

## 2. CSP-0033: the degree-only positive-polynomial relaxation is sharp and inadequate

The protected problem and the exact reduction from finite-state time-homogeneous deterministic uniformity testers to positive stationary forest polynomials are in [our preceding note](causal_forest_gaussian_transfer_20261210.md), Section 2, which also proves a necessary residual exponent imbalance after common-factor cancellation. The following result concerns a relaxation of that reader: two nonzero homogeneous polynomials A,R of the same degree D with nonnegative real coefficients, with no restriction that their coefficients and supports arise from the directed spanning trees of one deterministic transition table. The acceptance and rejection probabilities in the relaxation are A/(A+R) and R/(A+R). Let u be uniform on n>=2 symbols, TV the total variation distance, and 0<delta<1/2.

**Theorem 2.** For every n and every 0<epsilon<=1/8, there exist such polynomials of degree O_delta(1/epsilon), independent of n, satisfying the full uniformity decision inequalities (reject at u with probability at most delta; reject every distribution with TV(p,u)>epsilon with probability at least 1-delta). They have no common monomial factor.

*Proof.* Set C=(1-delta)/delta>1, and take an integer

    D >= max(1+1/epsilon, 2 log(C)/log(1+epsilon)).

Use

    A(p)=(sum_i p_i)^D,
    R(p)=C^(-1) n^(D-1) sum_i p_i^D.

At u the odds R/A are C^(-1), giving error exactly delta. For a distribution p with TV(p,u)>epsilon, let I={i:p_i>1/n}, z=|I|/n>0, and let e=sum_(i in I)(p_i-1/n)>epsilon. By convexity of x^D,

    n^(D-1) sum_i p_i^D >= z(1+e/z)^D >= z(1+epsilon/z)^D.

The derivative of z(1+epsilon/z)^D has the sign of 1-(D-1)epsilon/z, which is nonpositive on 0<z<=1 for our D. Hence the lower bound is at least (1+epsilon)^D>=C^2, and the odds R/A are at least C. Both A and R include a pure power of each coordinate, so for each coordinate the minimum exponent is zero; no common monomial can be removed. Choosing the ceiling of the displayed D yields the claimed order, using log(1+epsilon)>=epsilon/2 in the indicated range. QED.

**Theorem 3 (matching degree lower bound in the relaxation for even n).** For even n, any valid positive-polynomial reader must have D>=c_delta/epsilon when 0<epsilon<=1/8. This holds even after cancellation of any common monomial factor on the positive simplex.

*Proof.* At u, R(u)/A(u)<=1/C. Choose p with half its coordinates (1+eta)/n and half (1-eta)/n, eta=4epsilon<=1/2. Every monomial of degree D has ratio between (1-eta)^D and (1+eta)^D relative to its value at u. The same holds for any nonzero positive-coefficient polynomial. Thus

    C <= R(p)/A(p) <= C^(-1) [(1+eta)/(1-eta)]^D.

Taking logarithms gives D>=2 log(C)/log((1+eta)/(1-eta)). For eta<=1/2, log((1+eta)/(1-eta))=2 atanh(eta)<= (8/3)eta by the integral of 1/(1-x^2), giving D>=3 log(C)/(16epsilon). The cancellation argument applies the identical proof to the residual polynomials, which have a common degree and the same odds. QED.

**Consequences.** Even exact full-alternative inequalities and removal of a common monomial do not force a degree that grows with n in this relaxation. The necessary forest-load inequality of the preceding note is consistent with the example: a rejecting monomial can place all D copies on a single symbol, giving squared imbalance D^2 in every matching. In particular any attempted unconditional sqrt(n)/epsilon degree lower bound using only positive homogeneity and the decision inequalities is false. An additional constraint from *simultaneous realizability by a single deterministic graph* (or a state cost for representing all the high-load alternatives) is needed. The example is not an automaton or a claimed state upper bound. Evaluating it with supplied exact coordinates uses O(n log D) arithmetic multiplications by repeated squaring, but forming such a reader as a transition table is a different task. Its expanded accepting polynomial can have binom(n+D-1,D) distinct terms. No efficient construction of a deterministic tester follows from the succinct algebraic formula.

The two sections pursue the same methodological distinction: entrywise approximation or positive polynomial representation is useful only when one controls the actual object that must be realized. In the first section a sharp enough inverse bound gives that control. In the second section the explicit relaxation witness rules out a degree-only argument, narrowing the remaining obligation rather than silently adding a realizability hypothesis.

## Status

New written results: the quadratic sufficient tail threshold and its finite-test bound, and the order-sharp positive-polynomial relaxation barrier. Prior authors retain credit for the Eulerian tail method, the solid-minor criterion, the finite-state uniformity question and the forest representation. No full conjecture or original automaton complexity gap is claimed solved. Independent review and formal verification pending.
