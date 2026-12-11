# Rational proxy certificates and a bounded-bias ordinary clock for finite-state entropy

11 December 2026. **WORKING_PROOF; independent review and priority adjudication pending.** Human-directed AI-assisted mathematics; byline pending. This is a standalone supplement to [PR 51, exact preceding commit 524b8c1](https://github.com/ymkaddur/computer-science-problems/tree/524b8c1fc3f257b37a292631ea13eeac53d4e02d/papers/csp0028_finite_elimination_window). It changes neither the protected problem nor a canonical registry status.

The earlier positive-pivot solver, affine packet, grounded Poisson identity, variance schedule and even-moment argument are antecedents, not new results here. The new lower route works with a *rational auxiliary program* and proves a contradiction along the **actual real ordinary-time trajectories**, without forming a real stationary distribution, real matrix inverse, real Poisson solution, or Markov limit. It charges the necessary positive-support floor and approximation precision. The upper route adds a small rational probability of abandoning a collection trial. A finite clock potential gives a geometric completion tail uniformly in the input law. The entropy-coin table and a clipped decoder can be formed by rational and integer arithmetic.

## 1. Protected statement

For an alphabet of size n ≥ 2, put N=n−1. A fixed initial state, a fixed binary reader g, and real nonnegative row-stochastic matrices K_i on S allocated states define

$$P(p)=\sum_i p_iK_i,\qquad \mu_t(p)=\xi P(p)^t,\qquad r_t(p)=\mu_t(p)g.$$

One independent input symbol is consumed in every ordinary update. All private randomization is part of the fixed input-conditioned rows. Fix 0<α<1, ε>0 and 0≤δ<1/2. The hypotheses are exactly H(p)=α log₂n and H(p)≤α log₂n−ε. The required risk is pointwise limsup at most δ for each promised law, equivalently the supremum of those pointwise limsups is at most δ. The equality decision is one. No uniform cutoff in the input law is assumed. The proof also allows a fixed real probability initial row and fixed real g∈[0,1] if these are rationally approximated as described below, but the original deterministic initial/binary-reader contract needs no such approximation.

Let w=w_n be the unique root on (0,N/(N+1)) of

$$h_2(w)+w\log_2N=\alpha\log_2n.$$

Continuity at the endpoints and the derivative log₂(N(1−w)/w)>0 in the open interval prove existence and uniqueness, including N=1. The reference law is p⁰=(1−w,w u_N), where u_N is the uniform tail. Write

$$B_n=N2^{-\varepsilon/w}.$$

We prove the original lower bound S≥B_n by a finite rational certificate route. The class-sensitive refinement below also gives a stronger bound whenever the reachable graph has transients. For fixed α, ε and positive δ<1/2, the upper construction gives O(n) states and therefore Θ(n) state complexity. Entropy is measured in bits, with 0 log 0=0.

## 2. Finite path and rational certificate lemmas

Restrict to the s≤S states reachable from the initial support in the union of the positive symbol edges. This carrier is closed under every symbol matrix, including at boundary input laws. All strictly positive input laws have exactly the union graph: all summands are nonnegative, so a positive edge cannot cancel. The condensation of a finite directed graph into strongly connected components is acyclic; following edges in this finite condensation reaches a sink. The sinks are the terminal communicating classes C_1,...,C_c. Pick one anchor r_j in each, and let T be the other, transient, components. Every nonanchor has a positive path to an anchor. Delete repeated vertices to bound the number of steps by s. In the case of transients, every transient similarly reaches a terminal class within s steps.

**Lemma 1 (finite escape estimate).** Let P be any real stochastic matrix with the above graph. Suppose every positive transition is at least β, where 0<β≤1. For a subset D such that every state in D reaches its complement by a path of at most s positive edges, write Q=P_{D,D}. Then

$$Q^s\mathbf1\le(1-\beta^s)\mathbf1.$$

Indeed, expand the ordinary s-step row into finite products of transition entries. The submatrix power Q^s counts exactly those state words remaining in D. From each starting state, the chosen path to the complement has weight at least β^s, and extensions of that prefix to length s have the same total weight by row stochasticity. All these extensions are outside the counted words. This argument uses neither an infinite probability space nor convergence of powers. In particular, if u_t=μ_t(T), terminal classes being closed gives u_{t+s}≤(1−β^s)u_t and u_{t+1}≤u_t. For every integer H,

$$\sum_{t=0}^{H-1}u_t\le s/\beta^s=:L_\beta.$$

Group the finite sum into s-step blocks and use the finite geometric identity, with u_0≤1. If D is empty, the matrix assertion is vacuous and if T is empty the sum is zero.

**Lemma 2 (rational certificate formation and bound).** For a rational stochastic P on this graph and rational g∈[0,1], there are rational columns a,h satisfying

$$Pa=a,\qquad (I-P)h=g-a,\qquad 0\le a\le1,\qquad h(r_j)=0.$$

They are formed as follows. In a finite killed system Q with accessible positive leakage ℓ=1−Q1, eliminate vertices in order of increasing shortest distance to a leak. At a pivot k, d_k=1−Q_{kk}=ℓ_k+∑_{i≠k}Q_{ki}>0. On the remainder use Q'_{ij}=Q_{ij}+Q_{ik}Q_{kj}/d_k and ℓ'_i=ℓ_i+Q_{ik}ℓ_k/d_k. The reduced row sums are 1−ℓ'_i; old positive edges and leaks persist, and every edge to an eliminated positive leak creates a positive leak. Thus the static distance order gives positive pivots by induction. Substitution for a column equation (I−Q)v=b gives b'_i=b_i+Q_{ik}b_k/d_k; back substitution is v_k=(b_k+∑_{i≠k}Q_{ki}v_i)/d_k. The transpose equation is obtained by the same reversible substitution, with the corresponding transposed coefficients. Existence, uniqueness and nonnegativity for nonnegative right-hand sides follow by finite induction.

For each terminal class, kill at its anchor, solve the row system with RHS equal to the anchor's outgoing row to the other class states, set the anchor weight to one and normalize. All equations except the anchor equation hold by construction; the last follows from mass conservation. This forms σ_j, a nonnegative stationary probability row whose anchor coordinate is positive. Prescribe a(r_j)=σ_j g. The global killed system on nonanchors forms its harmonic extension, which is constant on each terminal class by uniqueness of the same killed solve restricted to the class. Comparison with zero and with the all-ones vector gives 0≤a≤1. Set h=0 at the anchors and solve (I−Q)h_D=(g−a)_D on the nonanchors D. The remaining residual at any anchor vanishes after pairing with its supported stationary row σ_j: the stationary part and the reader-centering part are both zero, and σ_j(r_j)>0. This proves the full Poisson equation. Every operation in this formation is rational.

If positive edges are at least β, Lemma 1 gives ||h||∞≤L_β. In fact unrolling h_D=(g−a)_D+Qh_D through s steps yields

$$\|h_D\|_\infty\le s+(1-\beta^s)\|h_D\|_\infty.$$

The norm bound follows by subtraction and division by β^s. We use this coarse bound only to select approximation precision and a finite contradiction window. It is not a uniform mixing estimate. Empty nonanchor sets give h=0. The stationary and Poisson formation is inherited from the earlier manuscript and generic checked modules; the new role of the bound is to transport certificates to real kernels without constructing real solutions.

## 3. Exact sparse tail formation and entropy budget

For the positive rational reference law, form a and the stationary rows as above. Write J={j: g is not constant on C_j}. Use the following rational feature columns, one per input symbol:

- (K_i a)_v for every transient v;
- (σ_j K_i)_k for j∈J and k∈C_j excluding its anchor (σ_j is extended by zero off its class).

Their number is

$$d=|T|+\sum_{j\in J}(|C_j|-1)=s-c-\sum_{j\notin J}(|C_j|-1)\le s-1.$$

The exact affine fibre through the reference preserves the expectations of these features. On terminal classes P'a=a automatically because a is constant on each class and rows stay in it. The nonanchor stationary equations for σ_j are preserved for mixed-reader classes; the omitted anchor equation follows by row mass conservation. Constant-reader classes need no stationary constraint. Thus the same a is harmonic for P' and has the correct terminal means. By the positive solver and the anchor residual argument, P' has a rational h' satisfying (I−P')h'=g−a.

Here is an elementary dimension argument, with no vector-space library premise. For a system with M columns and r<M rows, a nonzero homogeneous vector exists over any field. Induct on the row count. With no rows, choose a unit vector on one column. If the first row is identically zero, discard it. Otherwise choose a nonzero entry, solve that equation for its column coefficient and substitute into the remaining equations. There are M−1 columns and r−1 rows, so the induction hypothesis supplies a nonzero vector on the remaining columns. Back substitution preserves its nonzero coordinate and solves all the original equations.

Apply this to the d feature rows and the extra all-ones row on the current positive tail support. If more than d+1 columns remain, orient a nonzero null vector v to have a negative coordinate. Replace q by q+t v with t=min_{v_i<0} q_i/(-v_i)>0. Normalization and all feature expectations are preserved; all weights remain nonnegative and at least one becomes zero. Restrict to the surviving coordinates and repeat. This yields a rational q with support at most d+1. The proof uses exact rational pivots; it is not an efficient real-bit algorithm in the absence of an encoding of the transition entries.

If T is nonempty, one more coordinate can be deleted while increasing the harmonic reader. When d+1 columns remain, either there is a further affine null direction or their tangent map from the zero-mass vectors onto the d feature coordinates is invertible, by the same finite elimination. In the latter case move in the direction whose feature increment is one transient coordinate and zero on all other coordinates. Move to the first nonnegative face as before. Class features remain exact, transient features weakly increase. The target harmonic column a' has the same terminal means as a, and its transient difference solves

$$(I-Q')(a'_T-a_T)=(P'a-a)_T\ge0.$$

Hence a'≥a and ξa'≥ξa. This is the previously derived one-sided class-sensitive fibre, now applied solely to rational data. It does not claim a new universal one-state improvement over [PR 50](https://github.com/ymkaddur/computer-science-problems/pull/50). When T is empty, the d+1 exact fibre suffices for the principal lower theorem; the earlier real maximum argument for the stronger d support bound remains a separate written route.

**Lemma 3 (exact entropy envelope for a positive floor).** Fix a set A of m tail coordinates, 1≤m<N. For any precursor q supported on A and 0<λ<1, set ρ=(1−λ)q+λu_N. Put r=m/N and u=1−λ+λr. Its mass on A is exactly u; its conditional law outside A is uniform. The finite chain rule and the entropy maximum on m points give

$$H(\rho)\le h_2(u)+u\log_2m+(1-u)\log_2(N-m).$$

Equality holds when q is uniform on A. Consequently

$$\log_2N-H(\rho)\ge D_2(\operatorname{Ber}(u)\Vert\operatorname{Ber}(r)),$$

where D₂ is binary relative entropy in bits. For support at most m, take any superset of size m, so the same bound applies. This sharper envelope does not charge the entropy of an artificial independent mixture label. The two-fibre entropy decomposition is classical; the contemporaneous tilted-measure comparison of [Jahangiri, arXiv:2612.17059v1, Sections 3 and 6](https://arxiv.org/abs/2612.17059v1) motivates this exact application, not the matrix or CSP theorem. Sawin's union inequality is unnecessary here.

In particular, put b=λ(1−r). Then the binary divergence equals log₂(1/r)−h₂(b)−b log₂((1−r)/r). With λ=2^{-j}, j≥1, the loss from log₂(1/r) is at most

$$2^{-j}\bigl(j+2+\log_2(1/r)\bigr).$$

Use b≤λ≤1/2, monotonicity of h₂ there, and h₂(2^{-j})≤(j+2)2^{-j}; the latter follows from −(1−λ)ln(1−λ)≤λ and ln2>1/2. Thus if m<B_n, a strictly positive rational dyadic λ can be selected before the witness q is formed, with w times this divergence strictly greater than ε. The actual law (1−w,wρ) is a strict lower-promise alternative. This is an explicit scalar selection bound, not a continuity claim about Markov laws.

More generally, for disjoint blocks of sizes N_j and fixed masses w_j>0 with sum one, add one mass equation per block to d features. The same pivot gives total precursor support ∑m_j≤d+b for b nonempty blocks. Relative to the block-uniform reference, blockwise positive smoothing yields entropy loss at least ∑w_j D₂(Ber(1−λ+λm_j/N_j)||Ber(m_j/N_j)), with a zero summand for m_j=N_j. This provides a sharper finite allocation criterion; no universal improvement of the asymptotic lower-bound constant follows without solving or bounding the permitted allocation problem. The special case of a fixed atom is exactly the original entropy witness.

## 4. Robust ordinary-time transfer: no real stationary solve

**Theorem 4 (rational proxy proof of the real lower contract).** Every real machine in Section 1 satisfies S≥B_n. More precisely, for the reachable graph and its d above, d+1≥B_n; if T is nonempty then d≥B_n.

Proof. Suppose first that m=d+1<B_n. In the one-sided case T≠∅ we may instead take m=d≥1 and suppose m<B_n. Since B_n≤N, we have 1≤m<N. Select λ as in Lemma 3. For every q∈Δ_N, the actual input law

$$p(q)=(1-w,w[(1-\lambda)q+\lambda u_N])$$

has all coordinates at least a_* = min(1−w,wλ/N)>0. The reference corresponds to q=u_N. Let k_* be the minimum positive entry of the finitely many restricted symbol matrices; it is positive.

Approximate each symbol row by a normalized rational row with exactly the same zero entries, and all positive entries at least k_*/2. For example choose a large integer denominator D, round all but one of the positive entries down to the grid 1/D and assign the remaining positive entry the residual. With D large enough every retained entry stays positive, and the row l¹ error is at most 2(s−1)/D. Choose a rational w̃ arbitrarily close to w with 0<w̃<1 and min(1−w̃,w̃λ/N)≥a_*/2. The rational proxy uses p̃(q) with w̃ in place of w. For all q the actual and proxy mixtures have the same support graph and every positive edge is at least

$$\beta=a_*k_*/4.$$

If the largest symbol-row l¹ error is e_K, their matrix row l¹ difference is at most E=e_K+2|w−w̃|, uniformly in q. This follows by adding and subtracting the mixture with the same weights and using row stochasticity. Fix the proxy precision so that 4E L_β<γ/2, where γ=(1−2δ)/2>0. The floor β depends on the original machine and λ, not on the eventual witness. The approximations exist by rational density and the explicit grid construction; they need not preserve correctness of the auxiliary machine on any promise.

On the proxy reference p̃(u_N), form the rational certificates and rational features of Sections 2–3. The finite support pivot gives a rational q with support at most m, whose smoothed proxy law p̃(q) preserves all feature expectations (or satisfies the one-sided comparison in the transient case). Thus, for the two proxy mixtures P̃_0,P̃_1, there are rational a_j,h_j, j=0,1, with

$$P̃_j a_j=a_j,\qquad (I-P̃_j)h_j=g-a_j,\qquad 0\le a_j\le1,\qquad \|h_j\|_\infty\le L_\beta,$$

and Π_1=ξa_1≥Π_0=ξa_0. In the exact fibre the a_j coincide. All certificate formation here is rational. The **actual** laws p⁰=p(u_N) and p¹=p(q) are, respectively, in the equality promise and strict lower promise by the exact real entropy choice and Lemma 3. In particular no rational approximation of the null entropy is substituted for equality.

Let P_j denote the actual real mixture at these two fixed laws. The column a_j is constant on every terminal class of the common graph. Therefore the defect (P_j−P̃_j)a_j is zero on terminal classes and has absolute value at most E on transient states. Along the actual real trajectory μ_t^j=ξP_j^t,

$$
|\mu_t^j a_j-\Pi_j|
 \le E\sum_{\ell=0}^{t-1}\mu_\ell^j(T)
 \le E L_\beta.
$$

This is a finite telescoping consequence of Lemma 1, using the defect only on transients. Bounding its absolute value by E at *all* times and multiplying by t would not suffice; the support of the defect is decisive.

The exact proxy Poisson equation now gives an approximate identity for every actual ordinary time:

$$r_t^j-\Pi_j=
\mu_t^j h_j-\mu_{t+1}^j h_j+\epsilon_t^j,
\qquad |\epsilon_t^j|\le 2E L_\beta.$$

Indeed the error is the preceding harmonic-expectation difference plus μ_t^j(P_j−P̃_j)h_j. The second term is bounded by E L_β by the matrix row norm and probability normalization. Neither a real Poisson equation nor an actual real stationary row was used.

From the original pointwise limsup risks, choose the two law-specific cutoffs with slack (1−2δ)/4 and then take their maximum T₀. For all t≥T₀, r_t^0−r_t^1≥γ. Define F_t=μ_t^0 h_0−μ_t^1 h_1. It lies in [−2L_β,2L_β]. At every such time,

$$F_t-F_{t+1}=r_t^0-r_t^1+\Pi_1-\Pi_0-(\epsilon_t^0-\epsilon_t^1)
\ge\gamma-4E L_\beta>\gamma/2.$$

Summing on a window starting at T₀ and choosing an integer H>8L_β/γ contradicts its bounded range. This proves d+1≥B_n and the claimed d≥B_n when there are transients. Since d+1≤s≤S, the original finite-n lower bound follows. For n→∞ at fixed α, use 0≤h₂(w)≤1 to obtain w_n→α from the root equation, hence S=Ω(n). ∎

**Extension to a real initial distribution and a randomized real reader.** The proof just given uses the original deterministic initial state and binary reader. More generally, suppose the fixed initial probability row is ξ and the equality-decision probability at a state is g∈[0,1]. Approximate ξ by a rational probability row ξ̃ with exactly the same support, and approximate g by a rational g̃∈[0,1], assigning equal values to equal entries and distinct values to the finitely many distinct entries. This preserves the reachable carrier and the set of constant-reader terminal classes. Let e_ξ=||ξ−ξ̃||₁ and e_g=||g−g̃||∞. Form the proxy certificate with ξ̃,g̃, so Π_j=ξ̃a_j and Π_1≥Π_0. The actual trajectory still starts from ξ and uses the actual P_j and g. Since 0≤a_j≤1, the harmonic-expectation error is at most E L_β+e_ξ, and the Poisson reader error is at most 2E L_β+e_ξ+e_g. The same descent argument holds upon choosing the errors before the sparse witness so that 4E L_β+2e_ξ+2e_g<γ/2. All approximations are finite; no uniform computability of unencoded real data is presumed. Thus the same lower bounds hold for this broader reader model, without changing the original theorem's hypotheses.

**Why the floors cannot be deleted.** On states 0,1 starting at 0, with g=(0,1), compare I with P_e having row 0=(1−e,e), row 1=(0,1). The ordinary reader changes from zero to one even though the row l¹ perturbation is 2e. Thus a change of graph can invalidate the transfer. Even with the same support, compare two irreducible two-state matrices having rates (0→1,1→0)=(e,e) and (2e,e), respectively, for 0<e<1/2. Their stationary reader values are 1/2 and 2/3 but the row norm tends to zero. A uniform modulus without a lower edge floor is false. Classical perturbation theory already recognizes dependence on communicating classes and sensitivity (Schweitzer, *Perturbation theory and finite Markov chains*, 1968, DOI 10.1017/S0021900200110083; consulted abstract, no priority adjudication). Our scoped contribution is the finite rational-proxy drift composition for this protected risk, not invention of Markov perturbation theory.

The floor may be very small. The product-chain obstruction in [PAP-0040, pinned main 85529fd](https://github.com/ymkaddur/computer-science-problems/blob/85529fd9239bc3c919508c14c341bf6a4a220c09/papers/PAP-0040-approximate-reader-frontiers/main.tex) has calibration of order (w/d)^d, and illustrates why rounding rare transitions to zero or asserting uniform precision independent of the program is unjustified. The bound L_β is deliberately coarse. With a supplied positive floor, grid precision requires a number of bits on the order of s log(1/β)+log(s/(1−2δ)), in addition to the bits needed to retain positive symbol entries. This is not a bit-acquisition algorithm for arbitrary unencoded real coefficients. The proxy computation is a proof witness, not a replacement of the actual tester or an extra persistent state.

## 5. Upper construction: finite rational coins and killed collection

Fix η>0 and 0<δ<1. Set d₀=ceil(max(1,128/η)), k=ceil(log₂(2/δ)), κ=128k, R=ceil(log₂n). The upper theorem below also has a simpler variance schedule with κ=ceil(32/δ). All real input laws, including zero masses, are retained.

### 5.1 Explicit offline entropy-coin formation

The earlier plug-in primitive used a fixed coin of probability h₂(j/m) after j ones in m accepted child samples. The existence of dyadic approximations is enough for state complexity, but no exact logarithm oracle is needed even to form this table. The parity-series coefficient mechanism is attributed to the [C6 parity and rational-race line](https://github.com/ymkaddur/computer-science-problems/blob/6eafe36b2ab1071741b81e826f2efa1647fdbe00/papers/reverse_hierarchical_entropy/editions/20261210_resolvent_quadrature/main.tex). Here it is applied *offline* to the plug-in coin, not implemented as a parity trial in the persistent machine.

For x=|1−2q|, set F(x)=((1+x)ln(1+x)+(1−x)ln(1−x))/2, with its continuous endpoint convention. Then h₂(q)=1−F(x)/ln2. Put a_j=1/((2j−1)2j), A_L=∑_{j=1}^L a_j, F_L(x)=∑_{j=1}^L a_jx^{2j}. Since F''(x)=1/(1−x²), twice integrating the finite geometric identity gives, for 0≤x<1,

$$0\le F(x)-F_L(x)=\int_0^x\frac{(x-y)y^{2L}}{1-y^2}\,dy
\le\int_0^1\frac{y^{2L}}{1+y}\,dy.$$

At x=1 the same bound follows directly from F(1)=ln2 and the finite alternating expansion of ∫₀¹(1+y)^{-1}dy: its exact remainder is R_L=ln2−A_L=∫₀¹ y^{2L}/(1+y)dy≤1/(2L+1). Thus no infinite probability series is required. The rational normalized polynomial

$$C_L(q)=\frac{A_L-F_L(|1-2q|)}{A_L}\in[0,1]$$

differs from h₂(q) by at most R_L/ln2≤2/(2L+1). To see this, decompose h₂=(A_L/ln2)C_L+(R_L-(F−F_L))/ln2; the last numerator lies in [0,R_L].

At layer precision d, set m=4d and L=8d. Evaluate C_L(j/m) exactly, then round down to a dyadic grid with denominator the smallest power of two ≥8d. Its error from h₂(j/m) is ≤1/(4d), and its range is [0,1]. Endpoints and the midpoint are exact when present. A common denominator m^{2L}(2L)! suffices for the polynomial terms; its bit length is O(L log(mL)). The table has m+1 entries, so direct rational arithmetic constructs it in polynomial bit time in d, with no claims of efficient formation for an arbitrary real-parameter oracle. These coins and later hazard coins are fixed independently of p.

### 5.2 Literal architecture

Pad the n symbols with zero-mass leaves to a complete binary tree of height R. At layer r=0,...,R−1 from deepest to root let P_r=2^{R-r-1}≤n2^{-r} be the number of parents, d_r=d₀2^{floor(r/16)}, m_r=4d_r, N_r=κ d_r², B_r=(r+1)N_r+1. The parents partition the true symbols. For a parent U, let a_U=p(U), and when a_U>0 let q_U be its conditional child-one probability. The elementary binary entropy identity telescopes to H(p)=∑_r z_r with z_r=∑_{a_U>0}a_Uh₂(q_U).

Each layer performs N_r trials. A selection state consumes one symbol, stores its parent U, and enters collection with counters v=k'=0. Collection accepts only symbols within U, updating v and the child-one counter k'; on the m_r-th acceptance it finishes with the fixed dyadic coin from 5.1. **New rule:** at every collection update, with probability e_r=1/(8m_rP_rd_r) abandon collection and finish with bit zero; otherwise use the old transition. Thus each ordinary update still consumes exactly one symbol, including an abandonment. This is a fixed rational stochastic row with at most three destinations. It requires no additional states; it may require more than one binary private choice at an update if one imposes that extra restriction, which is not the BOS row model.

The allocated selection states are (r,i,A), 0≤i<N_r, 0≤A<B_r. Collection adds U and 0≤k'≤v<m_r. Initially r=i=A=0. The register invariant is A=N_r a_r+s_i, where a_r is the incoming rounded accumulator, 0≤a_r≤r, it is a multiple of 1/d_{r−1} when r>0, and 0≤s_i≤i counts successes. The divisor d_{r−1} divides N_r. At completion with bit c set A'=A+c. Unless this is the last trial, go to (r,i+1,A'). Otherwise set j=floor(d_r A'/N_r), a_{r+1}=j/d_r. For another layer enter with register N_{r+1}j/d_r and trial zero; the divisibility again holds. At the final layer enter absorbing output o=floor(d₀j/d_r), 0≤o≤R d₀. All arithmetic is fixed at row formation, and the invariant proves A'≤(r+1)N_r and no invalid reachable destination. Totalize unreachable allocated states by any fixed valid row.

Use decoder min(o/d₀,C_n), where C_n=j_n/d₀ and j_n is the largest integer with 2^{j_n}≤n^{d₀}. Then C_n≤log₂n<C_n+1/d₀; integer comparisons form the cap, and clipping to it adds at most 1/d₀ to absolute error because H(p)∈[0,log₂n]. Use an arbitrary fixed bounded reader on active states. All program rows and output values can be rational; exact bit-level implementation of the private probabilities is a separate resource model.

### 5.3 Finite bit law and total bias

The old binomial plug-in bias obeys 0≤h₂(q)−E h₂(J/m)≤1/(m ln2) for J a finite sum of m independent Bernoulli(q) bits. For 0<q<1, multiplying the difference by ln2 gives E D_nat(Ber(J/m)||Ber(q)), by E(J/m)=q. Nonnegativity and the upper bound D_nat≤(J/m−q)²/[q(1−q)] follow by ln x≤x−1 (use inverse ratios for nonnegativity). The binomial variance is q(1−q)/m. Endpoint distributions are deterministic. Thus with m=4d_r, the layer plug-in bias is at most 1/(2d_r); the rational coin approximation adds at most 1/(4d_r) in absolute value.

The actual modified harmonic value inside a positive parent has an especially simple finite formula. Put

$$b_U=\frac{(1-e_r)a_U}{e_r+(1-e_r)a_U}\in[0,1].$$

At state (v,k'), let J' be a finite binomial sum with m_r−v trials and parameter q_U. The harmonic one-output value is b_U^{m_r-v} E c_r(k'+J'), where c_r is the fixed coin table. To check the one-step recursion, the abort term is zero, the reject self-loop has weight (1−e_r)(1−a_U), and the two accepted children have total weight (1−e_r)a_U; factoring b_U and splitting the first remaining Bernoulli bit gives the identity, including the final acceptance. The denominator is positive even when a_U=0; zero-mass parents are never selected, and their killed collection states have one-output value zero. No conditional probability is needed there.

Consequently the ideal bit mean in layer r is the parent-weighted sum of these values at (0,0). Its loss from the old rational plug-in mean is nonnegative and at most

$$\sum_{a_U>0}a_U(1-b_U^{m_r})\le
\sum_{a_U>0}m_ra_U(1-b_U)\le m_rP_re_r=1/(8d_r).$$

The last inequality uses e_r+(1−e_r)a_U≥a_U, so a_U(1−b_U)≤e_r. This finite identity does not require the formation of a general real inverse. The total absolute bias across layers is therefore at most (7/8)∑_r d_r^{-1}≤28/d₀, since ∑ d_r^{-1}≤32/d₀.

To identify the complete output law, for any set E of absorbing output indices, assign the indicator at outputs. At a selection boundary b with two fixed finish destinations F_b(0),F_b(1), define its value as the mixture of the values there with the layer bit mean. This finite recursion is well-founded because either finish decreases the number of remaining trials. Inside collection use the convex combination of those two destination values with the local harmonic one-output value from the previous paragraph. The one-step equations prove harmonicity and range [0,1] on reachable states, with selection giving exactly the parent mixture. Thus μ_tH_E=H_E(initial) for every finite t. Expanding the boundary recursion identifies H_E(initial) with the output law of a finite product of independent Bernoulli bits, N_r per layer, followed by the same deterministic register and rounding arithmetic. We do not infer independence from actual completed-trial marginals or condition on all trials having completed by t.

### 5.4 Confidence by finite moments and exact state inventory

Let θ_r be the modified ideal mean, and Z the sum of centered ideal layer means. The independent finite product gives E Z²≤16/(3κd₀²), because Var(Bernoulli)≤1/4 and ∑_r d_r^{-2}≤64/(3d₀²). For the simpler choice κ=ceil(32/δ), the pointwise squared-deviation inequality gives probability at most δ/6 of |Z|>1/d₀.

For κ=128k use the earlier finite even-moment argument. For independent Bernoulli bits B_i with arbitrary means θ_i and real weights w_i, take independent copies B_i'. Conditional finite Jensen for the convex even power gives E(∑w_i(B_i−θ_i))^{2k}≤E(∑w_i(B_i−B_i'))^{2k}. The differences are independent and symmetric; odd multiplicities vanish in the expansion, and even multiplicity terms are nonnegative and bounded by products of |w_i|. Every ordered tuple of indices with even multiplicities can be paired at equal indices. Summing over all (2k−1)!! pairings overcounts in the safe direction and gives at most (2k)^k(∑w_i²)^k. Jensen for this particular even power follows from the polynomial tangent inequality, or its nonnegative second derivative; only a finite expectation is involved. Here weights are 1/N_r per trial in layer r, so ∑w_i²=∑_r 1/N_r≤64/(3κ d₀²). The pointwise bound 1_{|Z|>1/d₀}≤(d₀Z)^{2k} proves

$$\Pr(|Z|>1/d_0)\le(128k/(3\kappa))^k=3^{-k}\le\delta/2.$$

On the complementary event, layer and final grid rounding contribute at most 33/d₀, the total bias at most 28/d₀, the random deviation at most 1/d₀, and rational clipping at most 1/d₀. Hence absolute error ≤63/d₀<η. This includes all zero-mass and endpoint cases, and all constants are independent of p. No new state records moment order, copies, or a probability law.

The exact allocated count remains

$$S=Rd_0+1+\sum_{r=0}^{R-1}N_rB_r\left(1+P_r\frac{m_r(m_r+1)}2\right).$$

Since B_r≤2(r+1)N_r and 1+P_r m_r(m_r+1)/2≤11P_r d_r², each summand is at most 22nκ²d₀⁶(r+1)2^{-r+6 floor(r/16)}. Writing r=16j+l, 0≤l<16, use r+1≤16(j+1)≤16·2^j and the finite geometric sums to bound the sum of the weights by 32/(1−2^{-9})<64. Also Rd₀+1≤nd₀. Thus

$$S\le n(1408\kappa^2d_0^6+d_0).$$

The table formation and integer register arithmetic were charged separately; a literal row table has O(nS) input-state pairs, each with at most three destinations. There is no assertion that the allocated machine has been instantiated or executed.

### 5.5 Uniform clock without a long rare-parent tail

For a selection boundary b=(r,i,A) define

$$V(b)=(N_r-i)(1+1/e_r)+\sum_{j>r}N_j(1+1/e_j).$$

Let W_b=V(b)−(1+1/e_r), the value at either finish destination. On its collection states set V=W_b+1/e_r and on outputs set V=0. Selection decreases V by one. Collection has probability at least e_r of finishing on each update, hence decreases V in expectation by at least one; intermediate accepted or rejected transitions keep the same V. At all reachable states V≥0, and V−PV≥1_active. Let

$$M=\sum_{r<R}N_r(1+1/e_r)=\sum_{r<R}N_r(1+8m_rP_rd_r).$$

This positive integer bounds V uniformly, including from every reachable state at every time. Absorption gives nonincreasing active mass u_t. For any t≥0 and integer L≥1, telescope just that finite prefix:

$$L u_{t+L}\le\sum_{j=0}^{L-1}u_{t+j}
\le\mu_t V-\mu_{t+L}V\le M u_t.$$

The final factor u_t uses V=0 at outputs. With L=2M, induction yields u_t≤2^{-floor(t/(2M))}. A bound on the expectation at the initial state alone would not justify this geometric iteration. The all-reachable-state potential is essential. For an output event E, its ideal probability H_E(initial) and its ordinary probability (for any active-state decoder) both lie between the current mass of absorbing E states and that mass plus u_t. This follows from harmonic conservation and 0≤H_E≤1. Thus the ideal and actual bad-event risks differ by at most u_t, with no conditioning on success by time t.

Since m_r=4d_r,

$$M\le33n\kappa d_0^4\sum_{r<R}2^{-r+4\lfloor r/16\rfloor}<132n\kappa d_0^4,$$

using the finite block-geometric bound 2/(1−2^{-12})<4. With the moment schedule,

$$\Pr_p(|\widehat H_t-H(p)|>\eta)
\le 3^{-k}+2^{-\lfloor t/(2M)\rfloor}.$$

In particular t≥2Mk suffices for risk≤δ uniformly over every input law. This block estimate gives a sufficient ordinary horizon at fixed η of O(n(1+log(1/δ))²), rather than the previous O(n(1+log(1/δ))/δ); Section 5.6 sharpens it further. The state bound is O(n(1+log(1/δ))²) at fixed η. The variance schedule instead gives δ/6 plus the same geometric clock term, with its original polynomial confidence coefficient in S. No optimal dependence on η or δ is asserted.

### 5.6 Stronger one-logarithm clock by a finite multiplicative potential

The block argument just given is useful for arbitrary uniformly bounded work potentials, but the explicit killed hierarchy admits a sharper clock. No moment-generating-function theorem, independence of completion times, or infinite stopping-time expectation is necessary.

Write B=max_r(1/e_r), a positive integer, and z=1+1/(2B). For each layer set the rational number

$c_r=\frac{ze_r}{1-z(1-e_r)}.$

The denominator is positive: with h=z−1=1/(2B), h/e_r≤1/2, so e_r−h(1−e_r)≥e_r/2. Also c_r≥1 and z[(1−e_r)c_r+e_r]=c_r.

Build a weight backwards through the finite sequence of trials. Use the auxiliary weight 1 after the last trial. If W_after is the weight of the next selection boundary (or 1 after the last trial), give every collection state of the present trial weight c_r W_after, and give its selection state weight z c_r W_after. These weights depend only on the remaining trial indices, not the parent, count, register, p, or the bit returned. Assign weight zero to the actual absorbing output states; the auxiliary value 1 is used only to define the last trial weights. Denote the resulting column by W. Every reachable active state has W≥1. At selection, zPW=W. At collection, the completion probability is at least e_r. Since any completion goes to weight at most W_after and any continuation retains weight c_r W_after≥W_after, the defining identity for c_r gives zPW≤W. At outputs both sides vanish. Consequently finite iteration gives μ_tW≤z^{-t}W(initial), so u_t≤z^{-t}W(initial). This charges no extra persistent state: the potential is an analytical certificate, not a stored clock.

For completeness the initial weight can be bounded using only integer powers and ordered rational arithmetic. Put x=h/e_r∈(0,1/2]. Since (1+2x)(1−x)≥1, we have (1−x)^{-1}≤1+2x. The integer Bernoulli inequality, proved by induction for h≥0, gives

$
c_r\le \frac{z}{1-h/e_r}
\le z(1+2h/e_r)
\le z^{1+2/e_r}.
$

Thus z c_r≤z^{2(1+1/e_r)} and the finite product of the selection factors satisfies W(initial)≤z^{2M}, with the same M as above. Also z^{2B}≥1+2Bh=2. Hence for any integer t≥2M,

$u_t\le z^{-(t-2M)}
\le 2^{-\lfloor (t-2M)/(2B)\rfloor}.$

In particular t≥2M+2Bk suffices for u_t≤2^{-k}≤δ/2, uniformly over the law. This combines with the already proved moment bound 3^{-k}≤δ/2. For the actual parameters,

$B=\max_r 32P_rd_r^2\le32nd_0^2,\qquad
t_*=2M+2Bk<264n\kappa d_0^4+64nd_0^2 k.$

The bound on B follows from P_r≤n2^{-r} and 2 floor(r/16)≤r. With κ=128k, this gives a sufficient ordinary horizon **O(n d₀⁴(1+log(1/δ)))**, and hence O(n(1+log(1/δ))) at fixed positive tolerance, with exactly the earlier state inventory. The variance schedule also benefits from this clock, replacing only the moment error by δ/6 and choosing κ as in Section 5.4. This strengthens the two-logarithm block estimate above for the explicit hierarchy. It is not a claimed optimal joint state-time trade-off.

The strict positivity of e_r is essential. For a single trial with e=1/B and completion exactly e at each collection update, the bound is obtained directly by solving a one-variable inequality; for a trial that always completes at its first collection update, zPW≤W still holds (the inequality need not be tight). When actual outputs have zero potential, the last trial has inequality rather than equality at collection completion; the auxiliary factor does not assign a positive value to an absorbing state. The proof uses only the finite ordinary prefix row recursion, including across layer changes and at zero parent mass, and does not infer a pathwise deterministic time bound.

**Adversarial checks.** In the old un-killed collection, a padded three-symbol alphabet has two deepest-layer parents. Give one mass a=1/t. Selecting that parent and then seeing no accepted symbol for t ordinary updates has probability a(1−a)^t≥1/(4t) for integer t≥2. The inequality follows from monotonicity of (1−1/x)^x on x≥2 (differentiate its log and use ln y≤y−1). Hence there is no uniform exponential completion bound for the old primitive. This is a completion-tail obstruction, not a risk lower bound for all possible active readers or all machines. With one required acceptance, parent mass 1/4, abandonment 1/8 and old terminal bit one, the new harmonic value is exactly 7/11; loss 4/11≤(1/8)·4. At zero parent mass the killed primitive returns bit zero in its harmonic law. At deterministic children the entropy coin is exactly zero. In the entropy-envelope example N=4, m=2, λ=1/2, the exact guaranteed gap is 1−h₂(3/4)>0; the old selector-based bound could be negative. Independent centered fair bits of weight one have second and fourth moment 1/2 for their sum; identical copies instead give one for both, demonstrating the need for the product-law link.

The killing mechanism also transfers to other bit primitives. For an absorbing primitive with harmonic bit column H∈[0,1] and nonnegative work V satisfying V−PV=1_active and V=0 at outputs, kill active rows with probability e into zero. On the active block Q, solve the new equation with Q_e=(1−e)Q (all leaks at least e). Positivity gives 0≤H_e≤1. The exact residual (I−Q_e)(H−H_e)=eH and (I−Q_e)V=(1−e)1+eV≥1 (V≥1 on active states) prove 0≤H−H_e≤eV. The new uniform work supersolution is 1/e. The C6 disagreement-race manuscript supplies the finite harmonic and work columns and an average accepted-work bound 16K_r over scales. Parent-selection weight cancels the 1/a_U in work, so e_r=1/(128d_r K_rP_r) contributes at most 1/(8d_r) to bit bias. Its decoder doubles the bit estimate, so this bias is doubled there; its distinct register and state inventory must be retained. This is a precise transfer of the killing lemma, not certification of the C6 quadrature/compiled hierarchy or a claim that the earlier checked compiler already implements it.

## 6. Composition of the principal theorems

For CSP-0028 take η=ε/3 in the rational upper machine, and choose a fixed decoder threshold strictly between α log₂n−2η and α log₂n−η. Under the null, every estimate within η is above this threshold; under the alternative it is below. A rational threshold exists even if α is an arbitrary fixed real; its acquisition for an unencoded α is not assumed to be algorithmically free. The classifier changes only the reader, and its ordinary-time error at every t is bounded by the estimation error. Hence at fixed α, ε and 0<δ<1/2 the lower and upper state bounds give Θ(n). If the lower promise is empty for small n, the original unstrengthened inequality remains valid (and a one-state classifier may suffice); the argument with m<B_n would itself produce a nonempty strict alternative, so this cannot be a loophole. The lower argument also covers δ=0, while the displayed upper estimator requires δ>0.

For CSP-0008, the upper estimator works at every fixed η>0 and fixed 0<δ<1/2. Conversely a correct entropy estimator at this tolerance yields a CSP-0028 tester with α=1/2 and ε=3η by exactly the same fixed threshold rule, with no added states. The real lower theorem applies and w_n→1/2. This gives Θ(n) for ordinary-time Shannon entropy estimation at arbitrary fixed positive additive tolerance. There is no claim for tolerances increasing with n, or zero error in the upper construction.

## 7. Verification and provenance boundary

The public predecessor 524b8c1 has exact successful Lean 4.33.1 receipts for the generic ordered-field positive solver, grounded certificate formation, ordinary-time drift, harmonic comparison and positive symbol-mixture transfer. The latter ends at symbol_chart_gap_false. Those receipts do not instantiate Mathlib's concrete real type or certify the entropy theorem. The present supplement is a new complete written composition using real scalar ordered arithmetic, rational finite certificate formation, finite products and entropy inequalities. No kernel receipt is asserted for the new rational-proxy perturbation identity, elementary support pivot, entropy envelope, rational coin formation, killed-clock compiler, or integrated principal theorems. No extra machine execution, simulation or PDF build is asserted. The real-proxy route is an alternative to the expensive real-library adapter, not a false assertion that its failed check has succeeded.

Sources and scope: the original problem is [Berg, Ordentlich and Shayevitz, arXiv:2406.06312v3, Section VII](https://arxiv.org/abs/2406.06312v3). The earlier finite tree, harmonic-Poisson, affine sharpness and class-sensitive proofs, GTH positive elimination and sparse reader domination are credited by the pinned predecessor bibliography and PR 50. The PAP-0040 product obstruction concerns a single-reference method, not a correct entropy tester; our proof assumes correctness on the full promised pair of law classes and makes no contradictory general approximate compression claim. Jahangiri's paper was submitted 10 December 2026, 16:35:15 UTC; its two-fibre and multiple-pivot entropy bounds suggest the exact envelope in Section 3, not any union-closed theorem transfer. The finite parity polynomial and rational race are from the attributed prior C6 work. The classical perturbation, convex mixture, finite moment and geometric killing ingredients have extensive antecedents. The claimed contributions are the exact proof compositions and resource bounds above; exhaustive priority, independent review and canonical registration remain pending.
