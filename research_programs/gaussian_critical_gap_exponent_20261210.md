# The critical gap exponent in a saturated Gaussian interpolation argument

10 December 2026. Written mathematical derivation, AI-assisted under human research direction. This note separates a reusable conditional inequality from the source authors' results and does not claim independent certification of either published Gaussian asymptotic proof.

## 1. Exact dependency update for CSP-0015

The [previous note](causal_forest_gaussian_transfer_20261210.md), Section 3, gives the one-sided saturated-bracket argument for the order of the support cardinality. The previously inaccessible transition source has now been retrieved: [Luca Barletta and Alex Dytso, On the Evolution of the Capacity-Achieving Input Support for the Amplitude-Constrained AWGN Channel, arXiv:2609.10039v1](https://arxiv.org/html/2609.10039v1), 9 September 2026. Its Theorem 3 and proof use a bound on KKT zero multiplicities, local holomorphic continuity, stability of nondegenerate support points, and the four local possibilities at the origin. In particular, Theorem 3 states that every nonzero support point persists locally, and that at a fixed positive amplitude the nearby count is either the count there or larger by one. The proof does not establish global monotonicity (Remark 3). The four local cases are no zero contact, nondegenerate supported zero, unsupported contact of order two, and supported degenerate contact of order four. The multiplicity bound and weak continuity constrain the latter two; the remaining compact part has strict KKT slack. This is the original source's theorem.

In [Longguang Li, arXiv:2612.10235v2](https://arxiv.org/html/2612.10235v2), Proposition 12, the saturation conclusion uses the transition theorem and local uniform convergence of the contact function and its second derivative. When the count increases near A_0, either an unsupported contact appears at zero in the limit, or two symmetric contacts merge at zero. In the first case continuity gives a double zero, and in the second Rolle's theorem gives a vanishing second derivative at the limit, hence the quartic contact using the source's zero bounds. Both spend two additional KKT zero multiplicities above the baseline 2n_0-2. The Gaussian variation-diminishing estimate in (151) then forces 2n_0-1 simple zeros of the derivative of the positive output density: the logarithmic derivative has the same signs, and the maximal number of sign changes equals the maximal multiplicity count. This verifies the *logical location* of saturation in the bracket argument, conditional on the cited analytic results. There is no assumption of monotone support cardinality. The complete Barletta–Dytso continuity appendix and the Gaussian variation-diminishing/zero theorems have not been independently re-proved in this note.

Li's proof of Proposition 9 compares interpolation costs by a positive mixed derivative matrix. Equations (348)-(353) establish its nonnegative entries (a confluent determinant identity and Gaussian total positivity) and unit row and column sums (translation and symmetry). Equations (358)-(362) put the displacements into a bilinear form with these weights. The endpoint interpolation bound (377), the uniform normalized atom-mass bound, and the strip estimate (325) are separate dependencies. The following mathematical transfer isolates the exponent calculation in (363)-(383) and tests which gap exponents could support this same mechanism.

### A finite-difference proof of the mixed derivative gate

The strict positivity of confluent Gaussian determinants is stronger than needed for nonnegativity in (348)-(350). Here is an independent proof of that gate from ordinary minors. Use the Gaussian kernel K(s,t)=exp(-(s-t)^2/2); a positive constant normalization does not affect the mixed logarithmic derivatives. Let D(s,t)=det[K(s_i,t_j)] for two strictly increasing real lists of the same positive length m. The following arguments use only distinct sites until the final derivative limit.

First, ordinary Gaussian minors are strictly positive. Positive row and column factors reduce K to exp(s_i t_j). Translating each list separately by a sufficiently large constant makes all sites strictly positive and changes this exponential kernel only by positive row and column factors. For positive increasing nodes x_1,...,x_m and nonnegative increasing integer exponents k_1,...,k_m, the generalized Vandermonde determinant det[x_i^(k_j)] is positive. It is nonzero because a nonzero m-term polynomial in distinct powers has at most m-1 distinct positive zeros: divide by the least power and apply Rolle's theorem and induction to the derivative (discarding any zero coefficients). Its sign is constant on the connected region of strictly increasing positive nodes. At x_i=T^i as T tends to infinity the identity permutation contributes the unique largest power by the strict rearrangement inequality, with positive sign. This proves positivity. Apply the finite Cauchy–Binet formula to sum_(k=0)^H s_i^k t_j^k/k!, H>=m-1. Every term in the determinant is nonnegative, and the term with exponents 0,...,m-1 is strictly positive and independent of H. Passing to the entrywise limit proves D>0. This classical exponential-kernel argument is recalled here to make the gate self-contained.

For small h,l>0 insert s_k+h immediately after s_k and t_r+l immediately after t_r in the two ordered lists, so all sites remain distinct. Denote by D00,D10,D01,D11 the size-m determinants using respectively the old or the new kth row and rth column, with all other rows and columns unchanged. Let Dplus be the size-(m+1) determinant on the augmented lists, and Dminus the size-(m-1) determinant deleting both designated row sites and both designated column sites, with the empty determinant equal to one. The Desnanot–Jacobi identity on these adjacent row/column pairs gives

    D00 D11 - D10 D01 = Dplus Dminus > 0.

All five nonempty ordinary determinants are positive. Take logarithms of the positive ratio and divide by hl. The resulting finite mixed difference of log D is nonnegative. Let h,l tend to zero; smoothness on the strictly ordered lists gives partial_(s_k) partial_(t_r) log D>=0. Row sums equal one by factoring the kernel after translating all column sites together:

    log D(s,t+l 1)-log D(s,t)=l sum_i(s_i-t_i)-m l^2/2.

Differentiate in l at zero and in s_k. Column sums follow from symmetry. Thus the mixed logarithmic derivative matrix is doubly stochastic, as needed in the displacement estimate, without assuming strictly positive confluent derivative blocks. This is a different proof of an existing source lemma, not a new total-positivity theorem. The limiting nonvanishing of confluent determinants in (355), used for the normalized interpolation costs themselves, is a separate premise and is not proved by the nonnegative finite-difference limit. The adjacent-minor identity is also the same determinant mechanism used in the Eulerian problem, but ordinary Gaussian total positivity does not automatically transfer to the Eulerian array.

## 2. A gap-tail and displacement estimate with arbitrary exponent

Let A>=1 and -A=x_1<...<x_N=A. Write d(x)=A-|x| and g_j=x_{j+1}-x_j. Suppose for constants C>0 and 0<alpha<1 that

    g_j <= C (1+d(x))^(-alpha) for every x in [x_j,x_{j+1}].       (H1)

This is a gap upper bound, not an average spacing or a lower bound. Let L>0, and let nonnegative displacement arrays u,v of the same length satisfy sum u=L. Suppose every positive u entry is bounded by an assigned g_j with at most k_u occurrences per gap and similarly every positive v entry is bounded by a gap with at most k_v occurrences. Let W be any nonnegative matrix with each row sum and column sum at most one.

**Lemma 1.** There is a constant K depending only on C,alpha,k_u,k_v such that

    sum_(i,j) W_ij u_i v_j <= K L^(1-alpha).                         (1)

*Proof.* For lambda>0, a gap longer than lambda lies in the two boundary strips with d(x)<(C/lambda)^(1/alpha). Using disjoint interiors and H1,

    sum_(g_j>lambda) g_j^2
       = sum_(g_j>lambda) integral_[x_j,x_{j+1}] g_j dx
       <= 2C integral_0^((C/lambda)^(1/alpha)) (1+s)^(-alpha) ds
       <= K_0 lambda^(-(1-alpha)/alpha).

Here K_0=2 C^(1/alpha)/(1-alpha), using (1+s)^(-alpha)<=s^(-alpha) for s>0; the integral at zero is finite precisely for alpha<1. For nonnegative p,q,

    pq <= lambda p + p^2 1_(p>lambda) + q^2 1_(q>lambda).

Indeed if q<=lambda the first term suffices, and otherwise the square of the larger of p,q is among the two square terms. Multiply by W_ij and use its row and column bounds. The multiplicity assumptions give

    sum W_ij u_i v_j <= lambda L+(k_u+k_v)K_0 lambda^(-(1-alpha)/alpha).

Taking lambda=L^(-alpha) gives (1). For L=0 all u entries vanish and the left side is zero. This argument requires neither independence of the arrays nor a particular ordering of the rows of W. QED.

The alpha=1/3 case and the concrete displacements with k_u=1,k_v=3 are in Li's proof. The result here is the general-alpha and substochastic version; it follows from the same mechanism. In particular the loss in this comparison does not grow with N. Merely bounding each displacement by its maximum would give a bound proportional to L and lose this exponent.

## 3. Necessary critical exponent for the strip-count mechanism

**Theorem 2 (conditional compatibility).** In addition to H1 on the mesh, suppose an unbounded sequence of amplitudes has positive costs c_i and positive masses a_i with constants uniform over amplitudes and indices. Assume:

- a_i<=C_1; and at both endpoints log(c_i/a_i^2)<=C_1.
- For each i and either endpoint e, the absolute difference of log(c_i/a_i^2) and log(c_e/a_e^2) is bounded by a fixed constant times a bilinear form as in Lemma 1, with L=|x_i-x_e| and bounded multiplicities, or directly by K L^(1-alpha).
- For every h>=1 and a support site x_i in an interval J of length at most h, its strip cost satisfies N(J)<=K_1(1+h^2+log c_i). This is an explicit hypothesis, not a consequence of H1.

Then

    N >= 1+C^(-1) A(1+A/2)^alpha,
    N <= K_2(1+A)^((3-alpha)/2).                                  (2)

Consequently alpha<=1/3. At alpha=1/3 the hypotheses give N of exact order A^(4/3), and they cannot all hold on an unbounded sequence with alpha>1/3.

*Proof.* Cover the central interval [-A/2,A/2] by its intersections with mesh gaps. Any gap meeting it has length at most C(1+A/2)^(-alpha) by H1 at the intersection. Its length contribution is at most that value; summing over at most N-1 gaps gives the lower bound. For the upper bound, compare each cost with the nearer endpoint; Lemma 1 and the mass bound give

    log c_i <= C_2(1+d(x_i))^(1-alpha) <= C_2(1+A)^(1-alpha)

with a uniform positive C_2 (increase it if necessary). Take h=(1+A)^((1-alpha)/2)>=1. Partition [-A,A] into at most 1+2A/h intervals of length at most h, choosing one support site per occupied interval. The strip hypothesis gives O(h^2) points in each, so N<=K_3(h^2+Ah)<=K_2(1+A)^((3-alpha)/2). If alpha>1/3, the exponent of the lower bound exceeds the upper exponent, impossible on the unbounded sequence. At equality the two exponents are both 4/3. QED.

This is not a proof of H1 with alpha=1/3 for a new channel, nor a derivation of the exact Gaussian prefactor. In Li v2 the concrete hypotheses, in the saturated regime, are supplied by (56), (34), (340)-(369), (377), and (381); the order result then extends by the earlier one-sided bracket. In particular, the endpoint norm bound and the strip estimate cannot be inferred merely from a positive Gaussian kernel or from Lemma 1. Conversely if only a weaker alpha<1/3 were available, (2) would leave a genuine exponent gap. The comparison mechanism alone is insufficient to bootstrap that weaker upper-gap exponent to the critical one. At alpha=1 the power-tail proof breaks at its integration step, so no extrapolation of (1) is asserted.

## 4. Costs and evidence

All estimates above are written. No interpolation determinant, atom location, Gaussian integral, formal proof or numerical experiment was executed. The inequality for the bilinear form can be applied without forming W once the row/column and multiplicity hypotheses have been proved; acquiring or proving those hypotheses remains part of the cost. The source authors' asymptotics, the concrete mixed Gaussian derivative identity, the endpoint interpolant and the original alpha=1/3 argument are attributed to them. New here is the general compatibility bound for arbitrary power exponent and the separation of the precise transition and saturation dependencies. The actual optimizer's full analytic proof, prefactor, independent peer review and priority remain distinct open verification tasks.
