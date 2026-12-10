# Sparse reader domination without a full affine packet

**Status:** working mathematical proof, 10 December 2026. No independent review, formal verification, or priority certification is claimed. This is a new lower-bound route for CSP-0028; the earlier exact-affine-fibre obstruction remains valid.

## 1. Statement

Let \(\xi\) be a fixed initial probability row on a finite state set, \(g\in[0,1]^s\) a fixed reader column, and \(K_a\) row-stochastic real \(s\times s\) matrices for \(a=0,\ldots,N\). Restrict to states reachable from the initial support in the union graph; write \(s\) for their number. For \(p\) in the input simplex put \(P(p)=\sum_a p_a K_a\). The ordinary Cesàro reader is
\[
 R(p)=\lim_{H\to\infty}\frac1H\sum_{t=0}^{H-1}\xi P(p)^t g.
\]
We prove its existence below, including reducible and periodic chains.

Fix \(0<w<1\), a strictly positive tail distribution \(\rho\in\Delta_N\), and \(0<\lambda<1\). Write
\[
 p_\lambda(q)=(1-w,w[(1-\lambda)q+\lambda\rho]),\qquad q\in\Delta_N.
\]

**Theorem 1 (regularized sparse maximizer).** There is a maximizer of \(R(p_\lambda(q))\) on this entire simplex whose tail precursor \(q\) has support at most \(\min(N,\max(1,s-1))\). In particular it dominates the reader at the reference \(p^0=(1-w,w\rho)\). If \(g\) is constant, a vertex suffices. The input \(p_\lambda(q)\), unlike the precursor, remains strictly positive.

The theorem requires neither equality of the stationary law nor equality of the absorption probabilities, and does not assume irreducibility. The support saving concerns the precursor, not the positive mixed input. It is not a claim about preserving the exact reader level on an affine segment.

## 2. A finite discounted optimization lemma

For \(0<\gamma<1\) define the discounted occupation row and value column
\[
 d(P)=(1-\gamma)\xi(I-\gamma P)^{-1},\quad
 v(P)=(1-\gamma)(I-\gamma P)^{-1}g,\quad
 F(P)=d(P)g=\xi v(P).
\]
The Neumann series establishes existence, uniqueness, \(d\mathbf1=1\), \(d\ge0\), and \(0\le v\le1\). The Bellman equation \(v=(1-\gamma)g+\gamma Pv\) implies that \(v\) is nonconstant whenever \(g\) is nonconstant.

For fixed \(\gamma,\lambda\), maximize the continuous function \(F(P(p_\lambda(q)))\) on the compact simplex, and among its maximizers choose one of minimum support size \(m\). Let \(J\) be that support. For every tangent \(u\) supported on \(J\) with \(\sum u_a=0\), set \(D=w(1-\lambda)\sum u_aK_a\). The perturbation \(q+tu\) is feasible for all sufficiently small \(t\) of either sign. Denote the matrix at the maximizer by \(P\).

The exact discounted occupation equations, subtracted and multiplied by the resolvent, give
\[
 F(P+tD)-F(P)=\frac{\gamma t}{1-\gamma}\,d(P+tD)D v(P).
\]
Indeed \( (d(P+tD)-d(P))(I-\gamma P)=\gamma t d(P+tD)D\). By two-sided optimality and continuity of \(d\), \(d(P)D v(P)=0\). Also \(d(P)D\mathbf1=0\), since every \(K_a\mathbf1=\mathbf1\).

When \(g\) is nonconstant, the two columns \(\mathbf1,v(P)\) are linearly independent. Thus the image of the linear tangent map \(u\mapsto d(P)D\) lies in a subspace of dimension \(s-2\). The tangent space has dimension \(m-1\). If \(m>s-1\), its kernel contains a nonzero \(u\). This direction has both signs and \(d(P)D=0\), an exact vector equality, not merely a vanishing directional derivative.

Move to the first face boundary at
\[
 t_*=\min_{a\in J:\,u_a<0}q_a/(-u_a)>0 .
\]
Then \(q'=q+t_*u\) is feasible and has strictly smaller support. The row \(d(P)\) solves
\[
 d(P)(I-\gamma(P+t_*D))=(1-\gamma)\xi.
\]
Uniqueness for the new stochastic matrix implies the same discounted occupation row and hence the same objective. This contradicts the minimal support of the maximizer. Therefore \(m\le s-1\). If \(g\) is constant, every point maximizes and a vertex suffices; this includes \(s=1\).

The exact null direction is essential: a zero first derivative alone does not imply equality along a finite segment. The proof uses the first derivative only to remove a dimension before finding an exact null direction.

## 3. Passing to ordinary time without a full packet

Put \(L=I-P\), acting on columns. We first prove
\[
 \mathbb R^s=\ker L\oplus\operatorname{im} L.
\]
If \(x=Lh\) and \(Px=x\), then \(H x=\sum_{t=0}^{H-1}P^t Lh=h-P^Hh\), a uniformly bounded column. Hence \(x=0\); rank-nullity supplies the direct sum. Consequently \(g=a+Lh\) for a unique harmonic column \(a\in\ker L\) and some \(h\). Telescoping gives
\[
 H^{-1}\sum_{t=0}^{H-1}P^t g=a+(h-P^Hh)/H\longrightarrow a.
\]
In particular \(R(p)=\xi a\). No stationary-law or occupation matrix is formed.

On a fixed positive support graph, the dimension of \(\ker(I-P)\) is the number of terminal strongly connected components. Here is a proof. A harmonic column is constant on each closed strongly connected component by the maximum principle: at a maximum, each positive-probability successor must have the same value. Every transient state has a directed path to some terminal component. If a harmonic column vanishes on all terminal components, any positive maximum or negative minimum propagates along such a path, a contradiction. Thus terminal constants determine the column. Conversely, prescribe arbitrary constants on terminal components, with transient block \(Q\); the transient harmonic equation is \((I-Q)a_T=P_{TC}a_C\). The same zero-boundary maximum principle proves \(I-Q\) injective, hence invertible. This proves the claimed dimension, including empty transient sets, periodic terminal components and singleton components.

We need a joint limit, not merely pointwise Abel convergence. Suppose \(P_k\to P\) with all matrices and \(P\) on the same support graph, \(\gamma_k\uparrow1\), and let \(v_k=(1-\gamma_k)(I-\gamma_k P_k)^{-1}g\). Each \(v_k\) is bounded between zero and one. For any convergent subsequence with limit \(v\), the Bellman equation gives \(Pv=v\). Moreover
\[
 g-v_k=\frac{\gamma_k}{1-\gamma_k}(I-P_k)v_k\in\operatorname{im}(I-P_k).
\]
These matrices have constant rank \(r=s-\dim\ker(I-P)\). If \(r>0\), choose \(r\) independent columns of \(I-P\) and a nonzero \(r\times r\) minor on those columns. For all sufficiently large \(k\) these columns are a basis of the corresponding image. Coordinates of \(g-v_k\) in that basis, obtained from the chosen minor, converge to the coordinates given by the limiting minor. Hence \(g-v\in\operatorname{im}(I-P)\). If \(r=0\) the image is zero throughout. The direct sum then gives \(v=a\). Every cluster point is the same, so the whole sequence converges.

For the regularized simplex the lower floor \(p_a\ge\lambda p^0_a\) on tail coordinates and \(p_0=1-w>0\) ensures that all \(P\), including limits, have the same union support graph. For a sequence \(\gamma_k\uparrow1\), take the sparse discounted maximizers from Section 2 and a convergent subsequence \(q_k\to q_*\). The set of distributions supported on at most \(\max(1,s-1)\) coordinates is a finite union of closed faces, so the support bound survives. For every fixed \(q\), discounted maximality gives \(F_{\gamma_k}(P(p_\lambda(q_k)))\ge F_{\gamma_k}(P(p_\lambda(q)))\). The joint limit proves \(R(p_\lambda(q_*))\ge R(p_\lambda(q))\). This proves Theorem 1.

The order of choices matters: fix \(\lambda>0\) first, let the discount approach one, and only then use the two fixed ordinary-time input laws. There is no assumption of uniform mixing, no change of the machine's clock and no risk guarantee applied to a moving input law.

## 4. Consequence for the original entropy-testing contract

Use base-two entropy, \(n\ge2,\ N=n-1,\ 0<\alpha<1,\ \epsilon>0,\ 0\le\delta<1/2\), and \(H_0=\alpha\log_2 n\). The original test distinguishes \(H(p)=H_0\) from \(H(p)\le H_0-\epsilon\) with the supremum of pointwise ordinary-time limsup error at most \(\delta\) in each class. Each update uses one independent input and fixed homogeneous randomized transitions, with a fixed initial state and binary state reader. Denote its allocated number of states by \(S\).

There is a unique \(w\in(0,N/(N+1))\) satisfying
\[
 h_2(w)+w\log_2 N=H_0.
\]
The continuous left side increases strictly from zero to \(\log_2 n\) on that interval (its derivative is \(\log_2[N(1-w)/w]\)). The uniform-tail reference \(p^0=(1-w,wu_N)\) belongs to the null promise.

**Corollary 2.** When the alternative is nonempty, equivalently \(\epsilon\le H_0\), every such machine satisfies
\[
 S\ \ge\ s\ \ge\ 1+\left\lceil (n-1)2^{-\epsilon/w}\right\rceil .
\]
When \(\epsilon>H_0\), the alternative is empty and no strengthened bound is asserted.

Proof. Nonempty promises require a nonconstant decision on reachable states, so \(s\ge2\). This remains true for alternatives supported on a single symbol. Suppose \(s-1<B=N2^{-\epsilon/w}\). Necessarily \(s-1<N\). Choose a fixed positive dyadic \(\lambda<1\) so small that
\[
 w[(1-\lambda)\log_2(N/(s-1))-h_2(\lambda)]>\epsilon .
\]
Such a choice exists by continuity at zero and the strict inequality. By Theorem 1 there is \(q_*\) with at most \(s-1\) support and \(R(p_\lambda(q_*))\ge R(p^0)\). The entropy of a mixture is at most the entropy of its selector plus its conditional entropy, so
\[
 H((1-\lambda)q_*+\lambda u_N)
 \le h_2(\lambda)+(1-\lambda)\log_2(s-1)+\lambda\log_2 N.
\]
Thus \(H(p_\lambda(q_*))<H_0-\epsilon\), even though all input probabilities are positive. Choose the reader to indicate the null. The limsup error guarantee for each fixed law implies the same bound on the limit of ordinary Cesàro averages (a bounded sequence with limsup at most \(b\) has average limsup at most \(b\)). Hence \(R(p^0)\ge1-\delta\) and \(R(p_\lambda(q_*))\le\delta\). Domination contradicts \(\delta<1/2\). This proves \(s-1\ge B\), and integrality yields the stated inequality.

For \(n=2\) and for the boundary \(\epsilon=H_0\), the same statement is covered by \(s\ge2\) whenever \(B\le1\). For fixed \(\alpha,\epsilon,\delta\) and large \(n\), \(w\to\alpha\). The lower-bound order remains linear, as in the earlier result; the gain is one state in the finite lower bound on the nonempty contract, not an improved asymptotic order. The previously attributed C5 upper construction is unchanged.

## 5. Sharpness and adversarial checks

### 5.1. Hub and leaves: support \(s-1\) really can be necessary

Let \(d=s-1\ge1\). Use a hub 0 and leaves \(1,\ldots,d\). Each input symbol moves the hub to leaf \(i\) with probability \(c>0\), with \(dc<1\), otherwise remaining at the hub. Leaf \(i\) returns to the hub exactly on active symbol \(i\); otherwise it remains there. Include a distinguished fixed atom and one slack tail symbol (neither is active). The reader is the hub indicator. For all positive inputs the chain is irreducible, with a hub self-loop. The balance equations give
\[
 R(p)=[1+\sum_{i=1}^{d}c/p_i]^{-1}.
\]
This is the hub-leaf family used in the earlier exact-affine-fibre obstruction, now with equal exit weights. On the regularized simplex with uniform reference tail of size \(d+1\), maximizing the reader minimizes the reciprocal sum. Allocating precursor mass to the slack symbol is strictly suboptimal: shifting it to an active symbol strictly decreases the sum. With all precursor mass assigned to active symbols, their total probability is fixed. Strict convexity of \(1/x\) makes the unique minimizer equal active probabilities, so all \(d\) active precursor coordinates are positive. Theorem 1 is sharp as a universal support bound, not necessarily as a lower bound for entropy-testing machines. The maximizing precursor improves the reader over the reference and changes the state distribution. The previously established absence of a general lower-dimensional exact-affine level fibre is not contradicted.

### 5.2. The positivity floor cannot be dropped from the limiting argument

For two states \(t,A\), start at \(t\), and read \(1_A\). On one symbol of probability \(x>0\), move from \(t\) to absorbing \(A\), otherwise stay at \(t\). The ordinary reader is 1 for \(x>0\), and 0 for \(x=0\). The discounted reader is
\[
 F_\gamma=\frac{\gamma x}{1-\gamma+\gamma x}.
\]
Taking \(x=1-\gamma\) gives a limit of \(1/2\) at a boundary matrix with ordinary reader zero. Taking \(x=(1-\gamma)^2\) gives a limit of zero despite each positive-input ordinary reader being one. This falsifies an unrestricted joint Abel assertion. Fixing the regularization first and using constant rank repairs it.

### 5.3. More than one terminal class

Use states \(t,A,B,D\), start at \(t\), read \(1_A\). The distinguished symbol and a slack symbol act as identity. Symbol 1 sends \(t\) to \(A\) and both \(A,B\) to \(A\). Symbol 2 sends \(t\) to absorbing \(D\) and both \(A,B\) to \(B\). All symbols fix \(D\). For positive probabilities \(p_1,p_2\), the eventual chance to enter \(\{A,B\}\) is \(r=p_1/(p_1+p_2)\); its invariant reader is \(r\). Thus the ordinary reader is \(r^2\). For the uniform reference tail \(\{1,2,\text{slack}\}\), this is \(1/4\). Mixing the vertex at symbol 1 with that reference gives \(r=(3-2\lambda)/(3-\lambda)>1/2\) for \(0<\lambda<1\), hence a strictly higher reader while both the absorption and class stationary probabilities change. This is a concrete witness against requiring their equality for a one-sided decision contradiction.

### 5.4. Relation to the grouped hub--leaf obstruction

The earlier [cross-identity review, Proposition G](../../peer_review/csp0028_g5_independent_composition_review_g_20261210.md) gives a distinct, important obstruction at the uniform reference: partition the \(N\) tail symbols into \(d=s-1\) nonempty groups, with reference group masses \(y_i^0\); choose hub exit rates \(c_i\) proportional to \((y_i^0)^2\). The hub reader is maximized precisely when \(y=y^0\), by Cauchy--Schwarz on \(\sum_i c_i/y_i\); missing a group yields zero ordinary hub occupation. At this maximizing reference, one-sided domination also forces the exact same group masses. The chain rule implies \(H(\rho)\ge H(y^0)\) for every dominating law. For equal groups this is \(\log_2(s-1)\), even with regularization: the precursor must have positive mass in every group to reach \(y^0\) after mixing. For unequal groups the exact threshold is \(H(y^0)\). This independently explains why a universal one-sided single-reference entropy-deficiency lemma cannot improve the finite lower-bound constant using that mechanism alone (on the equal-group subsequence). The machine is not a correct entropy tester, so this is not a lower or upper limit on the true optimal testing complexity. Proposition G is the earlier reviewer's result; this is its transfer to the new domination contract.

## 6. An independent one-sided certificate

For completeness, the earlier harmonic-Poisson construction also admits a direct weakening without discount optimization. Let \(P^0\) have the common positive graph, \(g=a+(I-P^0)h\) its direct-sum decomposition, \(T\) transient and \(C\) terminal states. On a candidate matrix \(P\) with the same graph impose
\[
 (Pa)_i\ge a_i\quad(i\in T),\qquad
 (Ph)_i\ge(P^0h)_i\quad(i\in C).
\]
Harmonic \(a\) is constant within each terminal class, so \(Pa\ge a\) globally. Write \(r=g-a-(I-P)h=(P-P^0)h\); then \(r\ge0\) on \(C\). Every state of \(T\) has a positive path to \(C\) within \(L=\max(1,s-1)\) steps. Let \(b>0\) be the minimum over \(T\) of the probability of one such chosen path (if \(T=\varnothing\), the transient contribution is zero). The expected visits to \(T\) are at most \(L/b\), by the geometric block estimate. With \(M=\max(0,\max_{i\in T}(-r_i))\) when \(T\ne\varnothing\), telescoping proves
\[
 H^{-1}\sum_{t=0}^{H-1}\xi P^t g
 \ge \xi a-[\operatorname{osc}(h)+ML/b]/H .
\]
Thus \(R(P)\ge R(P^0)\). This certificate uses at most \(s\) scalar inequalities, potentially fewer after constants are discarded. It permits a finite constructive support pivot: for \(k\) nonconstant scalar feature rows, the barycenter of the reference can be weakly increased by a distribution of support at most \(\max(1,k)\). Start with the reference, use affine dependencies until the support is at most \(k+1\); if there are \(k+1\) affinely independent columns, the tangent map onto \(\mathbb R^k\) is bijective, so move in the direction mapping to \(\mathbf1\) until a weight reaches zero. If dependent, use a null direction. A fixed positive mixture preserves the weak inequalities. This is a separate, weaker general bound than Theorem 1, but its finite proof gives an explicit pivot alternative.

## 7. A contemporary comparison: independently selectable rows

Sangalli, Quaeghebeur and Krak, *Lower and Upper Stationary Distributions and the Limit Behaviour of Imprecise Markov Chains*, arXiv:2612.13469v1 (submitted 8 December 2026, 16:29:46 UTC), https://arxiv.org/html/2612.13469v1, provide a relevant contemporary comparator. Section 2.5 assumes compact convex transition uncertainty with separately specified rows; Definition 3.7 optimizes stationary expectations under irreducibility, Theorem 3.8 relates indicator extrema to return-time extrema, and Theorem 4.1 interchanges stationary extrema with limits of Cesàro extrema. Its proof identifies cluster points of Cesàro matrices through the telescoping stationarity defect and uniqueness of the irreducible stationary row. Our joint Abel argument instead uses a constant-rank direct sum to select the harmonic limit even for multiple terminal classes.

A precise obstruction to importing rowwise optimization is already present in two states. Consider the coupled family
\[
 P(x)=\begin{pmatrix}1-x&x\\x&1-x\end{pmatrix},
 \qquad 0<a\le x\le b<1,\quad a<b.
\]
It is a convex segment of stochastic kernels, realized by a common input mixing two symbol matrices. For every admissible shared law the ordinary reader of state 0 is \(1/2\). The rectangular relaxation with independently selectable rows admits
\[
 \widetilde P=\begin{pmatrix}1-a&a\\b&1-b\end{pmatrix},
\]
whose reader is \(b/(a+b)>1/2\). Both models have strictly positive support. Thus a rowwise optimal policy may not correspond to any admissible common input, even without reducibility or boundary issues. The relaxation can give bounds, but not an exact sparse witness for the original contract. The new comparator is not claimed to establish the support theorem or its priority.

## 8. Scope, sources, and cost

The primary problem and homogeneous finite-memory model are in T. Berg, O. Ordentlich and O. Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, arXiv:2406.06312v3 (23 April 2025), Section I and Section VII, https://arxiv.org/html/2406.06312v3. The earlier repository note [sparse indistinguishability and entropy thresholds](sparse_indistinguishability_and_entropy_thresholds.md) used discounted/Abel occupation preservation and ordinary sparse affine fibres. The later [harmonic-tree end-to-end proof and affine sharpness](csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md) supplies the full-packet proof, the finite bound without the extra state, and the exact-affine-fibre obstruction. [The harmonic-Poisson reader certificate](harmonic_poisson_reader_certificate.md) is another predecessor. Those results are not withdrawn. Classical ingredients here are finite-dimensional rank-nullity, stochastic resolvents, the maximum principle, entropy's selector inequality and compactness. The proposed new contribution is the use of optimality to remove one dimension before exact occupation-preserving support elimination, and the resulting one-sided global domination and finite lower bound. Priority remains open.

Theorem 1 is existential: finding a global discounted maximizer is not asserted to be efficient, and the limiting proof is not an implemented algorithm. Explicit dense input comprises \(O(ns^2)\) scalar entries. At a supplied optimal discounted point, evaluation of the row and column involves linear solves of size \(s\); the tangent nullspace and a boundary pivot involve finite linear algebra in at most \(N\) tail coordinates, not a free oracle for the optimal point. Section 6 is constructive in exact real arithmetic given the reference harmonic and Poisson columns (obtainable from linear equations), with at most \(N-1\) support-reduction pivots. These arithmetic claims are not bit-complexity bounds for arbitrary real inputs, nor are they new resource bounds for the original machine itself.

All proofs above are written proofs, with explicit boundary and counterexample checks. No executable experiment or Lean check was run. The rank and resolvent lemmas, the sparse maximum theorem and the entropy corollary are distinct review obligations. No problem status promotion, new certification, or change to the original input/risk contract follows solely from this note.
