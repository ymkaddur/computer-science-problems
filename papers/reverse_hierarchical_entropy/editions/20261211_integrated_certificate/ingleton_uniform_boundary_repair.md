# Exact boundary repair and uniform finite-cardinality approximation of the Ingleton envelope

11 December 2026. Written mathematical result for the fixed finite-pair question CSP-0163 and the boundary continuity issue raised in Csirmaz–Csirmaz, [arXiv:2612.04559v1](https://arxiv.org/html/2612.04559v1), Definition 2, equations (7)–(8), and the paragraph following Claim 4. Their exact cardinality question is still open; the present result is accuracy-dependent. The previous [square-root posterior coarsening proof](../20261211_serial_certificate/ingleton_auxiliary_compression.md) covered positive constraint strips. Here the exact-zero axes are included, and the approximation is uniform over the entire square. All entropies are in bits. No kernel certificate or independent review of this new proof is claimed.

Let A,B be fixed finite variables with alphabet sizes a,b and joint support size m. Write X=(A,B), r=I(A;B). Let z_f(x,y) be the infimum of I(C;D) over all finite extensions with prescribed X marginal and I(A;B|C)<=x, I(A;B|D)<=y, for 0<=x,y<=r. The subscript f deliberately denotes exact constraints on finite auxiliaries, so the relationship with the closed region is part of the proof rather than an assumed continuity property. Let z_M use the same constraints and auxiliary alphabet sizes at most M.

## 1. Product refinement of a nearly independent posterior

**Lemma.** Given a finite extension X,C,D, write x=I(A;B|C). There is a finite refinement C^+=(C,W) preserving the entire original X,C,D marginal, with I(A;B|C^+)=0 and

$$I(C^+;D)\le I(C;D)+\Gamma(x),$$

where, for C_0=a+b, L=log_2 m and sufficiently small x,

$$\Gamma(x)=h_2(C_0\sqrt{x})+C_0\sqrt{x}\,L
=O_{a,b}(\sqrt{x}\log(2/x)).$$

At x=0 use Gamma(0)=0. The simpler bound

$$\Gamma_0(x)=(4+L)\sqrt{C_0}\,x^{1/4}$$

is valid for all x>=0 (as an upper bound on the actual added information, without evaluating h_2 outside its domain).

**Proof.** Fix a positive-mass value c. Let P be the conditional law of X and Q=P_A tensor P_B. The natural-log divergence D_e(P||Q) equals (ln 2)I_P(A;B). The elementary logarithm inequality -ln t>=1-t applied to t=sqrt(Q/P) on positive P entries gives

$$\sum_{ij}(\sqrt{P_{ij}}-\sqrt{Q_{ij}})^2
=2(1-\sum_{ij}\sqrt{P_{ij}Q_{ij}})
\le D_e(P\|Q).$$

Thus with h=sqrt(D_e(P||Q)), every entry satisfies sqrt(P_ij)>=sqrt(Q_ij)-h. Define the product subprobability

$$R_{ij}=(P_A(i)-h)_+(P_B(j)-h)_+.$$

It is entrywise dominated by P. Indeed, if either factor vanishes this is immediate; otherwise Cauchy--Schwarz on the two-dimensional vectors (sqrt(P_A(i)-h),sqrt(h)) and (sqrt(P_B(j)-h),sqrt(h)) gives

$$\sqrt{R_{ij}}+h\le\sqrt{P_A(i)P_B(j)}.$$

Combining the two inequalities proves sqrt(R_ij)<=sqrt(P_ij), including cells of zero P. No positive lower bound on posterior coordinates is needed. Its residual mass e=1-sum R_ij is at most (a+b)h: each marginal loses at most its alphabet size times h, and 1-uv<=(1-u)+(1-v) for u,v in [0,1].

Decompose P into the single normalized product R/(1-e) of weight 1-e when that weight is positive, and the singleton product laws at each atom with weights P_ij-R_ij. If e=0 or e=1 omit the zero-weight component. Given X and c sample the component label W from its conditional law in this mixture; explicitly the posterior component probability is its subprobability at X divided by P(X), only where P(X)>0. Make this extra choice conditionally independent of D given X,C. This preserves the original full marginal and makes A and B conditionally independent given C,W. Moreover

$$I(C,W;D)-I(C;D)=I(W;D|C)\le I(W;X|C)\le H(W|C).$$

Conditional on c the component label entropy is at most h_2(e)+e log_2 m. By concavity of binary entropy, averaging this bound gives h_2(ebar)+ebar L. Cauchy--Schwarz gives ebar<=C_0 sqrt((ln 2)x)<=C_0 sqrt(x). For C_0 sqrt(x)<=1/2, monotonicity on [0,1/2] proves the stronger stated upper expression. For every e in [0,1], h_2(e)<=4 sqrt(e): use -e ln e<=sqrt(e), -(1-e)ln(1-e)<=e, and ln 2>=1/2. Also e<=sqrt(e). Hence the conditional entropy bound is at most (4+L)sqrt(ebar), which yields Gamma_0. All component counts are finite (at most m+1 per old c). This is an existence/refinement proof, not an efficient solver for an unknown posterior. ∎

This lemma is a quantitative repair of an exact conditional-independence constraint, preserving the fixed source distribution and controlling mutual information with every pre-existing auxiliary D. A naive deterministic merge of different independent posteriors need not preserve independence. The repair uses an actual product subprobability and not a projection that changes the source marginal.

## 2. Boundary continuity, closure and a uniform modulus

For 0<=x,y<=r, apply the lemma to a near-minimizing finite extension and let its objective slack tend to zero. Monotonicity then gives

$$0\le z_f(0,y)-z_f(x,y)\le\Gamma_0(x),$$

and the stronger Gamma bound near zero. The same holds in the other coordinate, uniformly in the coordinate not repaired. Thus there can be no jump at a zero axis of the exact finite-auxiliary envelope, including the origin. This addresses the specific edge-continuity uncertainty discussed after Claim 4, subject to independent review. It does not characterize the numerical envelope.

For completeness let 0<=x_1<=x_2<=r and d=x_2-x_1>0. If x_2>0, replace C by an independently flagged choice between C and A, with reveal probability d/x_2. The exact conditional mutual information is at most (1-d/x_2)x_2=x_1 and the increase of I(C;D) is at most Ld/x_2. This gives another bound for the difference between the two envelope values, in addition to the axis bound Gamma(x_2). If x_2<=d^(2/3), use the axis bound O_(a,b)(d^(1/3) log(2/d)) for sufficiently small d; otherwise use Ld^(1/3). The corresponding argument for y and the triangle inequality prove uniform continuity on the entire square, with modulus O_(a,b)(d^(1/3) log(2/d)) per coordinate. Constants may depend on the fixed finite alphabets; this is not claimed uniform under taking arbitrarily many independent source copies. The simpler fourth-root repair bound also gives a weaker power modulus without the logarithm.

The closed-region envelope equals z_f. One inequality follows by approximating finite witnesses in the closed region and its upper-set convention (equivalently, flagged erasure can increase x or y to the desired value without increasing the objective, and shared independent entropy can increase z). Conversely, a point in the closure at (x,y,z) is the limit of finite triplets whose first two coordinates are at most x+o(1),y+o(1); truncate these relaxed thresholds at r, using z_f(r,y)=z_f(x,r)=0 if needed. Uniform continuity of z_f implies z_f(x,y)<=z. Taking the infimum over such points proves the equality. Thus the finite exact-constraint/closure distinction does not hide an axis jump. The trivial case r=0 is immediate.

## 3. Compress exact product posteriors using a finite unbiased grid

**Lemma.** If I(A;B|C)=0, then for any integer k>=1 there exists a replacement C' with I(A;B|C')=0 and

$$|\mathcal C'|\le {k+a-1\choose a-1}{k+b-1\choose b-1},\qquad
I(C';D)\le I(C;D)+\frac{a+b-2}{k\ln 2}.$$

It preserves the prescribed joint marginal of X,D. In particular its bound is independent of the old auxiliary cardinality.

**Proof.** For each positive-mass c write the conditional product p tensor q. As a finite mixture representation, take independent multinomial empirical frequency vectors P',Q' of k draws from p,q respectively. They are supported on the two denominator-k simplex grids and have expectations p,q. The mean product is exactly p tensor q. This is a finite decomposition, not an assumption that extra observations of the true source are available. Choose the grid pair G=(P',Q') conditionally on the given X,C using its posterior component probability in the product mixture, independently of D conditional on X,C. Set C'=G and discard the old c. For every c,G with positive probability the conditional law of X is the product specified by G, independent of c; mixing over c preserves it. Thus the constraint remains exactly zero, including support faces. The grid-pair count is the displayed stars-and-bars product.

The information added conditional on C equals the mean KL divergence from the grid product to the old product. For any p and its frequency vector P', coordinates with p_i=0 remain zero; on the others use ln t<=t-1:

$$\mathbb E D_2(P'\|p)\le\frac1{\ln2}\sum_{p_i>0}\frac{\operatorname{Var}(P'_i)}{p_i}
\le\frac{a-1}{k\ln2}.$$

The same argument for q and additivity on products give the bound. Finally I(C';D)<=I(C,C';D)<=I(C;D)+I(C';X|C), because the extra choice was conditionally independent of D. ∎

The posterior-grid conditional choice is essential: a mixture of grid products with the correct barycenter preserves the entire marginal, whereas choosing a nearby product deterministically could change X or its correlations with D. The proof uses real probability mixtures and finite information inequalities, with no numerical search or code execution.

## 4. Uniform finite approximation with exact constraints, including axes

**Theorem.** For every fixed finite pair (A,B) and every 0<e<1 there is an explicit finite M(e), independent of x,y and of the old auxiliary alphabets, such that

$$0\le z_{M(e)}(x,y)-z_f(x,y)\le e\qquad (0\le x,y\le r).$$

For m>=2 one may take M(e) polynomial in 1/e with exponent at most max(5(m-1)/2,a+b-2). Constants may depend on the finite alphabets. This is a uniform finite approximation at nonzero objective tolerance, not an exact fixed-cardinality theorem.

**Proof.** Remove unused alphabet symbols; if r=0 use constant auxiliaries. Otherwise put L=log_2 m and C_0=a+b. Define

$$\alpha=(e/[8(4+L)])^2,\quad \eta=(\alpha/C_0)^2,\quad
k=\lceil 8C_0/(e\ln2)\rceil,\quad \beta=e\eta/[8(L+1)].$$

Start from any finite near-optimal extension at x,y. Transform C while preserving X,D and accounting for its objective increase.

If x<=eta, the product refinement of Section 1 costs at most Gamma_0(eta)=(4+L)sqrt(alpha)=e/8. Then apply the grid product lemma with k, which costs at most e/8 and leaves I(A;B|C')=0<=x. The resulting alphabet size is bounded by the grid product in Section 3.

If x>eta, apply the deterministic square-root-posterior coarsening of the earlier C7 supplement with information accuracy beta. Its explicit bound is

$$M_1=m(\lfloor1/h\rfloor+1)^{m-1},\qquad h=\sqrt{\beta\ln2/[2(m^2-1)]}.$$

It does not increase I(C;D), and changes I(A;B|C) by at most beta. Repair the exact constraint by independently replacing the coarsened variable with a tagged copy of A with probability beta/(x+beta). This keeps the conditional mutual information at most x and raises the objective by at most beta L/(x+beta)<=e/8. The size is at most M_1+m. This step uses the earlier theorem only with its precise positive-strip hypothesis; it does not apply deterministic coarsening at a zero constraint.

Apply exactly the same procedure to D while preserving X,C' and the already repaired C' constraint. The objective increase in both operations together is at most e/2. Set M(e) to the maximum of the product grid cardinality and M_1+m (and 1). The construction works for every finite witness; taking the initial near-optimality gap to zero yields the stated inequality. Since eta is a constant multiple of e^4 and beta of e^5 for fixed alphabets, the displayed cardinality exponent follows. At these fixed cardinalities the constrained optimization is over a compact finite joint simplex and has a minimum by continuity. No claim is made that finding that minimum takes polynomial time. ∎

**Scope and relevance.** The proof eliminates the singular zero-constraint obstruction to uniform approximation of the fixed-source lower envelope. It neither proves nor refutes CSP-0163's exact uniform cardinality at zero objective tolerance; it does not solve the necklace diagonal or exact Ingleton-score conjectures. It gives a new route for treating finite auxiliary cardinalities in other information regions whenever the relevant approximate independence constraints admit a source-preserving product refinement and the objective has the conditional data-processing bound used above. Such transfers require checking their exact hypotheses. The bounded-alphabet approximations should be reviewed independently against the source's precise closure convention and channel-degrading/upgrading literature (e.g. Kartowsky–Tal, IEEE TIT 2019; Ordentlich–Tal, arXiv:2004.00869). No priority claim or formal certificate is asserted.
