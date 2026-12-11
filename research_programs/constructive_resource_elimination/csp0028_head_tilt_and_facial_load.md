# Head-mass tilting, terminal-class compression and all-face constraints for finite-state entropy testing

10 December 2026. **Written working proof; independent review, formal verification and priority assessment pending.** This note strengthens the lower bound in PAP-0039 by an unconditional logarithmic term and identifies structural conditions for a constant-factor improvement. It does not claim the optimal state complexity, a certified resolution, or a new upper bound. Human-directed AI-assisted research. Original antecedents are attributed below.

## 1. Statement and protected model

The problem is the ordinary-time intermediate Shannon-entropy test of Berg, Ordentlich and Shayevitz (BOS), [arXiv:2406.06312v3](https://arxiv.org/abs/2406.06312v3), Section VII, and [CSP-0028](../problems/CSP-0028.md). Let an iid input law p on n symbols drive a homogeneous randomized S-state machine, with fixed initial state and binary state reader g. Write P(p)=sum_a p_a K_a with stochastic symbol kernels K_a. On the reachable union graph of the K_a let s be the state count, T the transient set, C_1,...,C_c the terminal classes, and J the indices of classes on which g is nonconstant. Define

$$d=|T|+\sum_{j\in J}(|C_j|-1)=s-c-\sum_{j\notin J}(|C_j|-1).$$

Write R(p) for the initial-state ordinary Cesaro reader. Its existence follows, for any finite stochastic P, from the direct sum ker(I-P) and im(I-P): if x=(I-P)y and Px=x, then Hx=y-P^Hy is bounded as H grows, so x=0. Rank-nullity gives the direct sum and telescoping gives the Cesaro limit. Thus the original pointwise ordinary-time limsup error requirement implies

$$R(p)\ge 1-\delta\quad(H_2(p)=H_0),\qquad R(p)\le\delta\quad(H_2(p)\le H_0-\varepsilon),$$

where H_0=alpha log_2 n, 0<alpha<1, epsilon>0, 0<delta<1/2. All boundary laws belong to the original model. Throughout the new odds arguments require H_0>epsilon, automatically true for all sufficiently large n at fixed parameters. For a merely nonempty lower promise the prior exact support argument still applies, as stated below.

Put N=n-1, and let w be the increasing-branch solution in (0,N/(N+1)) of

$$h_2(w)+w\log_2N=H_0.$$

Define B=N 2^{-epsilon/w} and C=(1-delta)/delta>1. At fixed parameters, w tends to alpha and B/N tends to 2^{-epsilon/alpha}, directly from 0<=h_2(w)<=1.

**Main result.** For every sequence of correct testers at the fixed parameters,

$$\liminf_{n\to\infty}\frac{d_n-B_n}{\ln n}\ \ge\ 2(1-\alpha)\ln C.$$

In particular this holds with S_n-1 in place of d_n. It strengthens the unconditional linear-state lower bound by a logarithmic additive term, not a new unconditional multiplicative constant.

## 2. A reader-specific exact difference formula

On strictly positive input laws the union graph is fixed. For such a reference kernel P, write Q=P_{TT}; the hitting row of transient occupation is mu_T=xi_T(I-Q)^{-1}. This inverse exists and is nonnegative: from each transient state a positive path enters a terminal class in at most s steps, so the probability of remaining transient after successive blocks of s steps is bounded by a geometric sequence. The terminal hitting probabilities are beta_j=xi(C_j)+mu_T P_{T,C_j} 1. In each terminal class let sigma_j be the unique stationary probability row and r_j=sigma_j g_j. The harmonic column a has value r_j on C_j and satisfies (I-Q)a_T=P_{TC}a_C on T. Then R(P)=xi a. This follows by conditioning on terminal entry and taking finite-chain Cesaro means, or by the global harmonic-Poisson identity in the earlier synthesis.

For j in J, choose a class Poisson solution h_j to (I-P_j)h_j=g_j-r_j 1; for other classes take h_j=0. Such solutions exist since the class stationary row annihilates the right side and the kernel of I-P_j consists of constants. Let P' have the same support graph, and use primes for its occupation, hitting and stationary rows. Then

$$R(P')-R(P)=\mu'_T[(P'-P)a]_T+\sum_{j\in J}\beta'_j\sigma'_j(P'_j-P_j)h_j. \tag{1}$$

Indeed mu'_T(I-Q')=xi_T, so summing the transient harmonic residual gives sum_j beta'_j r_j-xi a. Pairing the reference class Poisson equation with sigma'_j gives the other term. Formula (1) is exact, with no small-perturbation assumption. It needs no preservation of absorption probabilities or occupation rows. The occupation and stationary quantities are continuous on a fixed positive graph (inverse and normalized tree weights with nonzero denominators). If a class is reached, beta_j>0; every reachable transient state has positive mu_T coordinate.

## 3. Sparse maximization and active transient rows

Fix a head symbol i, positive tail law rho, and floor 0<lambda<1. Optimize over p(q)=(1-w,w[(1-lambda)q+lambda rho]) on the compact precursor simplex, with the head coordinate assigned to i. Every candidate has the same positive graph. Pick a maximizer q of R(p(q)) with minimum support m. At its kernel P, let E be the transient states v for which the values (K_b a)_v are not all identical over tail symbols b. Put d_* = |E| + sum_{j in J}(|C_j|-1).

**Proposition.** This maximizer has support at most min(N,max(1,d_*)). In particular there is always a dominating precursor of support at most min(N,max(1,d)).

For a zero-sum tangent u supported in supp(q), set D=w(1-lambda)sum_b u_b K_b. Its feature vector consists of (Da)_E and the zero-sum rows sigma_j D_j for j in J. The ambient dimension is d_*. Other transient coordinates vanish identically on such directions. Divide (1) by the signed displacement t and use two-sided maximality and continuity at t=0. The image of the tangent map is annihilated by the functional

$$L(x,z)=\mu_T|_E x+\sum_{j\in J}\beta_j z_j h_j.$$

When d_*>0 this functional is nonzero on the ambient space: if E is nonempty, use a positive occupation coordinate; otherwise a nonconstant class reader forces h_j nonconstant and the corresponding beta_j is positive, so some zero-sum row pairs nontrivially with h_j. The image dimension is therefore at most d_*-1. If m>d_*, a nonzero tangent direction lies in its exact kernel. Move to the first face in that direction, preserving nonnegativity and total precursor mass. The floor keeps the graph fixed. All mixed-class stationary rows are preserved by the exact row equations and normalization; constant-class reader values need no equations. Since Da vanishes on T, the old a remains harmonic with the correct terminal boundary values. Uniqueness of the killed harmonic solve implies R is unchanged, contradicting minimum support. If d_*=0, all class readers are constant and every precursor has the same harmonic a, so a vertex suffices. QED.

A constructive variant applies at a reference with at least one active transient coordinate: preserve its d_ref features by affine null pivots until at most d_ref+1 positive weights remain. If equality holds and the columns are affinely independent, their zero-sum tangent map is an isomorphism onto the feature space. Move to the first face in the direction increasing one active transient feature and preserving all others. The mixed-class terminal means remain fixed, and (I-Q')^{-1}>=0 then gives a'_T>=a_T. This yields support <=d_ref with no global optimization. If no active transient coordinate exists at the reference, the scalar maximization argument above still applies; no efficient global-optimizer formation algorithm is claimed.

**Attribution and scope.** The worst-case one-state saving comes from [PAP-0039, immutable source](https://github.com/ymkaddur/computer-science-problems/blob/343be0dd9793f519d67e779a2e6d71aa1bcd3593/research_programs/constructive_resource_elimination/csp0028_sparse_reader_optimization.md). The class-sensitive dimension d and direct ordinary-time constructive variant independently appear in [D's harmonic fibre, PR 51 at dc5fe7c](https://github.com/ymkaddur/computer-science-problems/blob/dc5fe7c472709d178b5ae72777fde4086cd0ba05/papers/csp0028_finite_elimination_window/harmonic_fibre.tex). They are not claimed here as new priority. The joint difference formula and active-row refinement remove inactive transient features; the head-mass tilt below adds a new quantitative consequence.

For a correct tester with nonempty lower promise, d>=1 (if d=0, starting from the fixed initial state the reader is constant on every input, including boundary laws). If d<B, take the uniform-tail null reference and a fixed sufficiently small lambda, so that the dominating precursor of support <=d has regularized entropy at most h_2(w)+w[h_2(lambda)+(1-lambda)log_2 d+lambda log_2 N]<H_0-epsilon. This contradicts the risk margin. Thus d>=B and s>=c+sum_{j not in J}(|C_j|-1)+ceil(B), including the nonempty boundary-only lower promise.

## 4. A factored positive polynomial representation of degree d

For a fixed initial state and strictly positive p, R(p)=A(p)/(A(p)+Z(p)), with A,Z homogeneous nonnegative-coefficient polynomials of degree d. Here A is the accepting and Z the rejecting weight; neither is zero for a correct tester with H_0>epsilon.

To see the degree, collapse each terminal class into a separate absorbing state. The resulting chain has |T|+c reachable states. Introduce a proof-only reset of probability t to the fixed initial state. The reset stationary law is the geometric mean of the ordinary chain started at that state; it tends as t decreases to zero to the vector of hitting probabilities on the collapsed terminal states. The directed matrix-tree theorem (classical; see Anantharam and Tsoucas, [1989](https://doi.org/10.1016/0167-7152(89)90016-3)) expresses the reset law by positive tree weights. Expand edges into either reset or ordinary symbol factors. A tree rooted in a terminal state must leave each of the other c-1 absorbing states by a reset. Exactly c-1 resets suffice: augment the ordinary graph by reset edges from the other absorbing states to the initial state, and choose a tree via shortest paths to the desired root, which all states can reach. A tree rooted at a transient state needs c resets. The minimal-reset terms for each terminal root therefore have |T| ordinary factors. Their sums F_j(p)>0 on the positive simplex are homogeneous of degree |T|, and beta_j=F_j/sum_l F_l. With no transients and fixed initial state, use F_1=1.

For every nonconstant class j, the ordinary tree theorem gives stationary accepting and rejecting weights U_j,V_j of degree |C_j|-1 and denominator D_j=U_j+V_j. For constant classes take U_j equal to the reader constant, V_j=1-U_j, D_j=1. Hence

$$A=\sum_j F_j U_j\prod_{\ell\ne j}D_\ell,\qquad Z=\sum_j F_j V_j\prod_{\ell\ne j}D_\ell. \tag{2}$$

All coefficients are nonnegative, the common degree is d, and R=A/(A+Z). This also gives an exact factorization of the common denominator. Every expanded monomial uses at most one ordinary edge from each transient or included class vertex, and ordinary tree edges are not self-loops. Consequently the exponent of symbol i is at most L_i, the number of these vertices with a positive off-diagonal entry in K_i. This is a label-incidence count, not a claim about formation complexity. Expanding forest polynomials can be exponential. Common monomial factors may be cancelled; the argument below also works with any smaller nonnegative homogeneous representation of the same odds.

## 5. Head-mass tilt and the logarithmic lower bound

For each symbol i define the directional exponent width

$$M_i=\max_{\kappa\in\mathrm{supp}(Z)}\kappa_i-\min_{\kappa\in\mathrm{supp}(A)}\kappa_i.$$

For the representation (2), M_i<=d and M_i<=L_i. Fix a positive input p with head mass 1-w at i and arbitrary normalized tail r. For 0<v<w use p(v) with the same tail r, but total tail mass v. In every monomial of degree d, the multiplicative change is

$$(v/w)^d\,t^{\kappa_i},\qquad t=\frac{w(1-v)}{v(1-w)}>1.$$

Positivity of coefficients, with no bound on their magnitudes, gives

$$\frac{A(p(v))}{Z(p(v))}\ge \frac{A(p)}{Z(p)}t^{-M_i}. \tag{3}$$

In a correct tester M_i>0 for every i: otherwise starting at the positive uniform-tail null law with this head, decreasing v arbitrarily toward zero preserves odds >=C but eventually gives entropy strictly below H_0-epsilon. Thus 1<=M_i<=d.

Let k=min(N,d), and define

$$v_i=\frac{w}{w+(1-w)\exp(2\ln C/M_i)}.$$

**Finite theorem.** Every correct tester with H_0>epsilon satisfies for every i and every v in [v_i,w],

$$h_2(v)+v\log_2 k\ge H_0-\varepsilon. \tag{4}$$

For each fixed lambda>0 use Section 3 (or the attributed class-sensitive domination theorem) at the null with head i and uniform tail, obtaining a positive p_lambda of head mass 1-w, reader >=1-delta and precursor support <=k. The entropy of its mixed tail is <=h_2(lambda)+(1-lambda)log_2 k+lambda log_2 N. For any v in (v_i,w], (3) implies R(p_lambda(v))>delta. If (4) failed strictly at such a v, choose a sufficiently small fixed lambda to make p_lambda(v) a valid strict alternative. The risk contradiction follows for that fixed law. Continuity of the scalar entropy expression gives (4) also at v_i. No moving-law risk guarantee, continuity at a changing graph, or uniform mixing is used. The order of choices is fixed v then fixed lambda then the witness; all limits here are limits of scalar inequalities, not interchanges with ordinary time. QED.

Use M_i<=d and v_d=w/[w+(1-w)exp(2 ln C/d)], which belongs to [v_i,w]. Since k<=d, (4) implies

$$h_2(v_d)+v_d\log_2 d\ge h_2(w)+w\log_2 B. \tag{5}$$

This is a finite implicit lower bound on d. In particular at large n equality d=B (if integral) is impossible: h_2(v)+v log_2 d increases for 0<v<=w<d/(d+1), and v_d<w.

**Asymptotic consequence.** Write h_e for binary entropy in nats. It suffices to consider subsequences with d-B=O(ln n), since d>=B. On such a subsequence d/B tends to one, d is proportional to n, and

$$u=w-v_d=\frac{2\ln C}{d}w(1-w)+O(d^{-2}).$$

The expansion is uniform because w tends to alpha in (0,1). Convert (5) to nats and subtract its right side. Taylor expansion with h_e'(w)=ln((1-w)/w) gives

$$0\le w\ln(d/B)-u[\ln d+h_e'(w)]+O(u^2).$$

Multiply by d/(w ln n). The first term is (d-B)/ln n+o(1); the second tends to -2(1-alpha)ln C. The remainder tends to zero. This proves the claimed liminf in Section 1. The proof uses the real arbitrary-probability model; no constraint on a transition probability's bit length or lower bound is added.

### 5.1. All-symbol load and constant-factor conditions

Since k<=N, (4) implies h_e(w)+w ln N - h_e(v_i)-v_i ln N <=epsilon ln 2. The entropy derivative decreases in v, so

$$(w-v_i)\ln[N(1-w)/w]\le\varepsilon\ln2.$$

As n grows the left interval length is O(1/ln n), uniformly in i. Expanding the logit difference 2 ln C/M_i gives the necessary bound, uniformly in i,

$$M_i\ge(1-o(1))\frac{2\alpha(1-\alpha)\ln C}{\varepsilon\ln2}\ln n. \tag{6}$$

In representation (2), L_i>=M_i. Thus every symbol must occur on off-diagonal transitions of at least order ln n eligible rows. Summing gives order n ln n label-row incidences. This does not imply a corresponding time cost or improve the unrestricted leading state constant.

If for some choice of head i=i_n there is a uniform finite K>0 with M_i<=K ln n, put v_K=w/[w+(1-w)exp(2 ln C/(K ln n))]. This lies in [v_i,w]. Apply (4) at v_K; use k>=B (or k=N if d>N). Expanding at w gives

$$\liminf_{n\to\infty}\ln(k/B)\ge\frac{2(1-\alpha)\ln C}{K}. \tag{7}$$

Indeed w-v_K is asymptotic to 2 ln C w(1-w)/(K ln n), and ln k/ln n tends to one. This is a strictly stronger state constant under the stated symbol-load condition. The simpler graph condition L_i<=K ln n suffices. If the right side exceeds epsilon ln 2/alpha, no such sequence can be correct, since k<=N. In particular a head with L_i=o(ln n) is impossible.

For near-extremal d=B+O(ln n), (4) gives the sharper uniform condition

$$M_i(d-B)\ge(2(1-\alpha)\ln C-o(1))B\ln n. \tag{8}$$

For proof, in nats use w ln(d/B)>= (w-v_i)[ln d+h_e'(w)] by concavity of entropy and k<=d. The inequality forces w-v_i=O(1/n) uniformly. Replace w-v_i by (1+o(1)) 2 ln C w(1-w)/M_i, and ln(d/B) by (1+o(1))(d-B)/B. Equality d=B was already excluded for large n. This proves (8). Each symbol then needs positive off-diagonal action on a linear number of eligible states, even though no uniform positive probability size is required.

There is also a weighted, rather than combinatorial, necessary condition. Along any fixed compressed tail r let ell=ln(v/(1-v)). After cancelling v^d, the odds are a quotient of sums of coefficients times exp(-ell kappa_i). Normalize each sum to probability weights on its monomials. Differentiating gives

$$\frac{d}{d\ell}\ln(A/Z)=\mathbb E_{Z,\ell}\kappa_i-\mathbb E_{A,\ell}\kappa_i. \tag{9}$$

Between a dominated reference (reader>=1-delta) and a positive alternative at the same tail (reader<=delta), the integral of (9) is at least 2 ln C. Some intermediate ell therefore has weighted exponent gap at least 2 ln C divided by the logit interval length. This condition cannot be met merely by adding monomials of arbitrarily small coefficients that never receive appreciable normalized weight. It is a useful exact target for further graph-based restrictions; no general bound stronger than M_i is asserted.

## 6. Every admissible alphabet face and a strengthened valuation theorem

All statements of Sections 1–5 apply to any restriction of the machine to a subset I of input symbols with m=|I|>=2, log_2 m>=H_0>epsilon. Use the actual graph reachable from the original initial state using these symbols, its dimension d_I, N_I=m-1, and the increasing-branch root w_I of h_2(w_I)+w_I log_2 N_I=H_0 (allow the maximum endpoint w_I=N_I/(N_I+1) if equality). The original promises restricted to this alphabet remain valid. Thus (4) is necessary on every such face, with its own exponents and graph, and d_I>=N_I 2^{-epsilon/w_I}. In particular any state set U containing the initial state and closed under a symbol set of such cardinality must contain at least the corresponding restricted state lower bound. This exploits the full null hypothesis rather than only one uniform-tail law. It does not assume that deleting symbols preserves the full graph.

For any pair A,Z of nonzero nonnegative homogeneous polynomials correctly separating the two promises on positive laws, the face constraint from [PAP-0040](https://github.com/ymkaddur/computer-science-problems/blob/2f7406a3d860eb8636cc859467b15291a7b80029/papers/PAP-0040-approximate-reader-frontiers/main.tex) also holds when log_2 |I|=H_0. Specifically for u zero on I, strictly positive off I, let m_Q(u)=min_{kappa in supp Q} u dot kappa. Then m_A(u)=m_Z(u); the positive leading forms in outside coefficients b_i>0 inherit both promises at H_0 and H_0-epsilon on the relative interior of the face.

For completeness put outside mass p_i=b_i t^{u_i}, e=sum_{i not in I}p_i, and inside mass (1-e)q(t). The entropy needed of q(t) for a global null path is [H_0-h_2(e)-eH_2(p_out/e)]/(1-e). It tends to H_0 from below since h_2(e)/e diverges. Given any positive inside null q, it is possible to reduce its entropy by arbitrarily small positive amounts with perturbations tending to zero: if nonuniform, transfer mass from a smaller to a larger coordinate; if uniform, transfer between two coordinates, where strict concavity gives strict decrease away from uniform. This proves existence also at the maximum-entropy face. For a positive inside strict alternative keep q constant; continuity gives the global alternative for small t. If the two minima differ, the odds along one of these paths tend to zero or infinity, contradicting the appropriate bound. With equal minima, divide by the common power of t and take limits of the polynomial inequalities. The leading forms are strictly positive in the relative interior. Boundary of the inside lower promise follows by a further entropy-decreasing perturbation of a positive law (H_0-epsilon>0). No assertion that this equals the actual boundary-chain reader is needed.

An additional coefficient consequence: if the projected exponents off I have a unique minimizing vector kappa_* for a strictly positive outside weight u, in either polynomial, it is the unique minimizing vector in both. On a neighborhood of u the first minimum is linear; equality of minimum functions forces every active vector of the second to coincide (test opposite small displacements). Thus the coefficient polynomials of that exact outside monomial individually inherit the promise, with common homogeneous degree D-|kappa_*|, where D is the degree of A,Z. This is stronger than knowing just the two valuations at one u. For tied faces arbitrary interior exponents cannot be isolated by this argument. For H_0=epsilon the positive alternative paths need not exist, so the assertion is not made.

## 7. A rigorous limit of valuation/degree-only approaches

Coincidence of all face valuations, even with full coefficient positivity, does not impose the square-free or low-reuse conditions of PAP-0040.

First consider the algebraic relaxation in which arbitrary nonnegative homogeneous polynomials A,Z of degree D are allowed. The fixed-sample uniform entropy estimation theorem of Wu and Yang ([arXiv:1407.0381](https://arxiv.org/abs/1407.0381), Theorem 1) gives a bounded-risk estimator using D=O(n/ln n) observations at fixed epsilon and delta; threshold it to distinguish the two promises with risk at most delta/4. Let f(x_1,...,x_D) in [0,1] be its acceptance probability including internal randomness. Replace f by eta+(1-2eta)f with 0<eta<delta/4. Then

$$A(p)=\sum_{x\in[n]^D} f_\eta(x)\prod_t p_{x_t},\qquad Z(p)=\sum_{x\in[n]^D}(1-f_\eta(x))\prod_t p_{x_t}.$$

Both have strictly positive coefficients for every exponent vector of total degree D; their sum is (sum p_i)^D. The reader A/(A+Z) satisfies the full promises, including boundary laws, with slack. Every sufficiently large face restriction has the same property, and all strictly positive outside valuations vanish. Hence positivity, homogeneity, all-face inheritance and the full entropy promises alone cannot force D=Omega(n). Using only these facts and D<=s-1 cannot prove a linear state lower bound. This is an algebraic relaxation counterexample, not a finite-state machine with O(n/ln n) states. The sample history representation can use very many states.

There is also a realizable graph-level counterexample to inferring sparsity of monomial supports from facial equality. Implement the fixed-sample test by a prefix tree of all words of lengths below D, followed by two absorbing decision states. Let P_0(p) be its kernel, with reader zero on prefix states. For constants zeta,eta'>0, at each ordinary step replace the base transition with probability zeta by a reset to nu=(1-eta')delta_root+eta' U, where U is uniform on the finite state set. All symbol kernels are then entrywise positive. The stationary law is zeta sum_{t>=0}(1-zeta)^t nu P_0(p)^t, as can be checked by the geometric series and the reset equation. The reader differs uniformly from F(p)=A(p)/(A+Z) by at most eta'+D zeta: the root-started contribution is exactly (1-zeta)^D F(p), and the other initial law contributes a bounded reader. Taking these two errors sufficiently small retains both promises, and the positive chain converges at ordinary time from the fixed initial state. Every rooted spanning tree admits every labeling of its edges by input symbols. Thus both tree polynomials contain every exponent vector of degree s-1. This is a correct tester with maximal monomial reuse and trivial facial equality; no near-optimal state count is claimed. Tiny positive transition coefficients are allowed in the protected model. Consequently a useful further bound must exploit quantitatively significant weights or other realizability constraints, rather than the presence/absence of monomials alone.

## 8. Approximate reader compression via bounded potentials

Fix a positive reference p^0=(1-w,w rho), a floor lambda>0, and a,h_j from Section 2 for its kernel. Let M_lambda be the supremum of total expected transient visits over all floor-regularized precursors (zero if there are no transients). It is finite: the fixed graph paths of length <=s have a uniform positive probability on this compact floor, and the geometric block argument applies. Define L_T as the maximum, over transient rows, of the range over tail symbols of (K_b a)_v; define L_C as the maximum over mixed-class rows of the range of (K_b h_j)_v, where h_j is extended only within its closed class. Empty maxima are zero. Constant shifts of h_j do not change these ranges.

Draw m iid labels from rho and use their empirical law q. With positive probability, all s row-feature empirical averages differ from their rho means by at most their own range times t_m=sqrt(ln(4s)/(2m)). This follows from the bounded-variable Hoeffding inequality and the union bound (failure probability at most 1/2; constant features have zero deviation). The candidate p_lambda(q) has precursor support at most m. By (1),

$$R(p_\lambda(q))\ge R(p^0)-w(1-\lambda)(M_\lambda L_T+L_C)t_m. \tag{10}$$

Only reader-sensitive scalar features are approximately preserved; no stationary or occupation packet is preserved. If rho is uniform on the N tail symbols, and

$$w[(1-\lambda)\log_2(N/m)-h_2(\lambda)]>\varepsilon,$$

the entropy of every such candidate is strictly below H_0-epsilon. A correct tester therefore necessarily satisfies

$$M_\lambda L_T+L_C\ \ge\ \frac{1-2\delta}{w(1-\lambda)}
\sqrt{\frac{2m}{\ln(4s)}}. \tag{11}$$

For fixed parameters choose m proportional to n with small enough constant and a fixed sufficiently small lambda. This gives a reader-specific sensitivity obstruction of order sqrt(n/ln s). If uniform potential/occupation sensitivity is smaller, approximate compression does yield a contradiction. It cannot be assumed universally: the sequential product obstruction in PAP-0040 has potentially large inverse rates/potentials. Equation (11) is not a new lower bound on s without a separate upper bound on this sensitivity. The cost of forming the reference harmonic and Poisson columns and bounding M_lambda must be charged; no efficient global bound on the latter is asserted.

## 9. Recent comparator: a flow-Poincare time restriction

Bastien Dubail, [arXiv:2612.14512v1](https://arxiv.org/html/2612.14512v1), submitted 9 December 2026 07:50:53 UTC, Section 2.2, equations (5)–(7), and Section 2.3 Theorem 1, proves delayed L^2 contraction from a flow Poincare inequality. The exact transfer here is conditional. For an irreducible fixed-law kernel with invariant probability pi, suppose a flow estimate of the form (6) holds with duration T and constant C_F. The energy telescopes, so the squared norm sum over times 0,...,T-1 contracts under P by factor C_F/(1+C_F). Monotonicity of the L^2(pi) norms then yields for centered f and h>=T

$$\|P^h f\|_{2,\pi}\le \exp(-(h-T+1)/(2(1+C_F)))\|f\|_{2,\pi}.$$

For binary g and initial state x_0, Cauchy-Schwarz in L^2(pi) bounds the finite-horizon reader error by

$$|(\delta_{x_0}P^h-\pi)g|\le \frac12\sqrt{1/\pi(x_0)-1}\exp(-(h-T+1)/(2(1+C_F))).$$

Indeed the squared L^2 density distance is 1/pi(x_0)-1 and the centered reader variance is <=1/4. If the required flow estimate holds uniformly over the positive fixed-head slice, with pi(x_0)>=b>0 uniformly, a fixed small error e is achieved at h<=T+O((1+C_F)log(1/(be))). The uniform reader-window theorem of PAP-0040 (empirical-list coupling, one ordinary input per update) then requires this quantity to be Omega(sqrt(n)) at fixed parameters and e<(1-2delta)/2. This adapts the source's L^2 result without dropping the initial-density cost, the irreducibility condition, or uniformity over the slice. The source's lift and refreshment assumptions are not properties of arbitrary finite-state testers. This is a new conditional transfer, not a claim that the source proves an entropy-testing theorem.

## 10. Adversarial checks, provenance and proof obligations

- D's class-sensitive theorem in PR 51 is credited at its pinned version above. Its [bounded receipt](https://github.com/ymkaddur/computer-science-problems/blob/dc5fe7c472709d178b5ae72777fde4086cd0ba05/formalizations/Scientific/Inference/CSP0028OrderedElimination.receipt.json) reports successful generic ordered-field solver and grounded-packet declarations, with no full real instantiation, graph formation, sparse witness or entropy conclusion certified. This note does not convert that receipt into a new kernel result.
- The independent sequential product and reciprocal-star comparisons and the strict-face valuation antecedent are preserved in PAP-0040. The single-reference obstruction is not refuted by head tilting: our input changes the previously fixed head mass. The counterexample therefore remains valid on its own slice.
- The exact odds inequality (3) is sharp as a comparison of arbitrary positive monomial pairs, e.g. A pure tail monomial and Z the same-degree pure head monomial. It is not asserted that this pair meets the full entropy promises. At a positive alternative threshold we use strict odds separation before taking any limit. A boundary-only alternative is excluded from new odds results.
- The active-row formula is an alternative to preserving the whole packet. It uses a scalar maximum and exact null directions, with the known constructive transient pivot where applicable. Tiny transition probabilities may make inverse occupation and Poisson sensitivity large. Positive monomial support alone is not a bound on such magnitudes.
- Formal DAG for future verification: (i) finite killed solve, stationary uniqueness and class Poisson equations on actual reachable graph; (ii) exact equation (1); (iii) tangent rank and pivot or use the pinned constructive theorem; (iv) positive forest expansion and degree factorization; (v) elementary monomial tilt (3) and entropy-mixture inequality; (vi) real logit/entropy limiting calculation; (vii) optional Hoeffding and flow-window transfer. Existing checked generic solver interfaces do not discharge (iv)–(vi). No Lean compilation, PDF build, numerical experiment, human review or exhaustive prior-art claim is made for this note.
- The unrestricted leading state constant is still open. The next sharp question is whether every near-minimal correct machine can simultaneously realize the all-symbol weighted load demanded by (8)–(9) on all compressed null-derived slices and satisfy the inherited face tests. A proof must distinguish the coefficient weights from the Newton support, since Section 7 falsifies a support-only argument.

References: BOS as above; Anantharam–Tsoucas (1989), matrix-tree theorem; Y. Wu and P. Yang, Minimax rates of entropy estimation on large alphabets via best polynomial approximation, [arXiv:1407.0381](https://arxiv.org/abs/1407.0381); B. Dubail, [arXiv:2612.14512v1](https://arxiv.org/abs/2612.14512v1); the historical [harmonic-Poisson dual certificate](https://github.com/ymkaddur/computer-science-problems/blob/85529fd9239bc3c919508c14c341bf6a4a220c09/research_programs/constructive_resource_elimination/harmonic_poisson_dual_certificate.md) (Section 2: zero-mass/oscillation duality), PAP-0039, PAP-0040 and D's exact pinned PR 51 harmonic fibre. The principal new deductions here are (1) with active-row accounting, (2) as degree interface, (3)–(9) and the logarithmic term, inclusive-face/coefficient inheritance, the relaxation and positive-graph counterexamples, (10)–(11) and the conditional flow-window transfer. Priority remains partial.
