# Algebraic boundary sparsification of stochastic readers and universal finite-memory lower bounds

**Working proof, 11 December 2026.** A supplement to the finite-prefix cut proof in [PR 56, revision 9f5353543d722bdf5900278d7267ad3e5390fce8](https://github.com/ymkaddur/computer-science-problems/blob/9f5353543d722bdf5900278d7267ad3e5390fce8/research_programs/constructive_resource_elimination/csp0028_finite_cut_closure_20261211.md). It replaces the fixed-discount global optimization used in the earlier sparse-reader theorem with an explicit one-variable boundary construction. It also gives a single lower-bound principle for a family of statistical functionals under the original pointwise ordinary-time model. Written proof only; formal verification, independent review and priority assessment remain outstanding.

## 1. An algebraic sparsification theorem, without global maximization

Let \(M_1,\ldots,M_N\) be rational row-stochastic matrices on \(s\ge2\) states. Assume every mixture \(M(q)=\sum_i q_iM_i\), \(q\in\Delta_N\), is irreducible. It suffices that every vertex matrix is irreducible, since a positive component's graph is contained in the mixture graph. Let \(q^0\in\Delta_N\) be rational and \(\sigma^0\) the positive stationary probability row of \(M(q^0)\). Let \(v\in\mathbb Q^s\setminus\{0\}\) have \(v\mathbf1=0\). There exist a real algebraic \(t_*\ge0\), an algebraic probability row \(\sigma^*=\sigma^0+t_*v\), and a probability vector \(q^*\) with real algebraic entries and support at most \(\min(N,s-1)\) such that
\[
 \sigma^* M(q^*)=\sigma^*.
 \tag{1}
\]
If support reduction is needed after a full-rank \(s\)-point reduction, then \(t_*>0\). In other cases \(t_*=0\) may be used. No optimization over the entire simplex, derivative, stationary-distribution limit, or compactness of the simplex is required.

Consequently, for any rational matrix of linear observations \(G\) with \(s\) rows, if \(\operatorname{rank}[\mathbf1,G]<s\), choose a nonzero rational \(v\) annihilating both \(\mathbf1\) and \(G\). Equation (1) preserves **all** the observations \(\sigma^*G=\sigma^0G\) using at most \(s-1\) mixture components. For a single nonconstant reader \(g\), this preserves its value exactly for \(s\ge3\). For any \(s\ge2\) one can instead select \(v=e_j-e_i\) with \(g_j\ge g_i\), and obtain \(\sigma^*g\ge\sigma^0g\), including the two-state case. Thus the usual sparse domination bound holds without a maximizer. In the case of real reader columns the same existence proof uses a real \(v\); the algebraic encoding guarantee applies to rational \(v\).

### Proof

Stationary probability rows of irreducible finite stochastic matrices exist, are strictly positive and are unique over an ordered field with the finite positive solver: ground one vertex, solve the remaining killed system, normalize, and use mass balance for the omitted vertex. Alternatively the finite tree identity proves positivity. For the rational reference this is an exact rational formation, not a supplied stationary oracle.

First hold \(\sigma^0\) fixed. The conditions
\[
 q_i\ge0,\quad\sum_iq_i=1,\quad \sum_iq_i(\sigma^0M_i-\sigma^0)=0
\]
are linear in \(q\). Each row difference has zero sum; at most \(s-1\) coordinates are independent. If the current positive support has more than \(s\) elements, there is a nonzero rational direction annihilating these equations. Orient it to have a negative entry and move to the first zero weight. Repeat; this leaves at most \(s\) positive weights and the same stationary row. If at most \(s-1\) remain, (1) holds with \(t_*=0\). If precisely \(s\) remain but the linear system on this support is rank-deficient, the same pivot removes another weight. Hence only a full-rank \(s\)-element support \(J\) remains.

Set \(T=\min_{v_i<0}\sigma^0_i/(-v_i)>0\); such an index exists because \(v\ne0\) and \(v\mathbf1=0\). The target row \(\sigma(t)=\sigma^0+tv\) is a positive probability row for \(0\le t<T\), and at \(T\) it has at least one zero. On \(J\) consider the square linear system in the \(s\) weights:
\[
 \sum_{i\in J}q_i(t)=1,\qquad
 \sum_{i\in J}q_i(t)\bigl(\sigma(t)M_i-\sigma(t)\bigr)_j=0
 \quad (j=1,\ldots,s-1).
 \tag{2}
\]
The remaining coordinate equation follows from zero row sums. Write \(A(t)\) for its coefficient matrix and \(b=(1,0,\ldots,0)^\top\). The first row is constant and all remaining rows are affine in \(t\). Hence its determinant \(D(t)\) and the Cramer numerators \(D_i(t)\) are rational polynomials of degree at most \(s-1\), with \(D(0)\ne0\) and \(D_i(0)\ne0\). Their coefficients can be formed by exact polynomial arithmetic or interpolation on \(s\) distinct rational parameters.

Until the first positive root of these finitely many nonzero polynomials, each ratio \(D_i(t)/D(t)\) stays strictly positive: numerator and denominator cannot change sign without a root, and the initial weights are positive. The ratios sum to one by (2). There must be a root in \((0,T]\). Otherwise (2) at \(T\) gives a positive mixture for which the nonnegative normalized stationary row \(\sigma(T)\) has a zero entry; this is impossible for an irreducible matrix.

Let \(t_*\) be the least such root in \((0,T]\). We show that (2) is feasible there **even if the determinant vanishes**. On \(0\le t<t_*\), \(0<q_i(t)\le1\). Factor each numerator and denominator in \(\mathbb Q(t_*)[t]\) at \(t_*\):
\[
 D(t)=(t-t_*)^a d(t),\qquad D_i(t)=(t-t_*)^{b_i}d_i(t),
\]
where the residual factors are nonzero at \(t_*\). Necessarily \(b_i\ge a\): otherwise \(|q_i(t)|\) would become arbitrarily large on approach from the left, since the nonzero residual factors remain bounded away from zero there. This uses only continuity of one-variable polynomials and elementary ordered-field arithmetic. Cancel the common factor to obtain a continuous value \(q_i^*\) at \(t_*\), algebraic and nonnegative. It equals zero if \(b_i>a\), and equals \(d_i(t_*)/d(t_*)\) if \(b_i=a\). Polynomial substitution or continuous evaluation after cancellation gives \(A(t_*)q^*=b\). Thus \(\sum_iq_i^*=1\) and \(\sigma(t_*)\) is stationary for \(M(q^*)\).

In fact \(t_*<T\): equality would contradict the positivity of every normalized stationary row of an irreducible matrix. If some \(q_i^*=0\), the support is already at most \(s-1\). Otherwise \(D(t_*)=0\), because at least one numerator or the denominator vanished, and a numerator zero with nonzero denominator gives a zero coefficient. The singular linear system has a nonzero kernel vector over \(\mathbb Q(t_*)\). Its sum is zero by the first row of (2). Move along it to the first simplex boundary, retaining all equations and the stationary row \(\sigma(t_*)\). This removes at least one of the \(s\) weights. Equation (1) follows.

This argument starts from a rational reference, follows a *specified* stationary-row line, and uses only first-root selection in finitely many univariate polynomials plus linear pivots. It never needs a real stationary-system solve at a moving mixture: the candidate stationary row is explicitly \(\sigma(t)\). For \(N<s\) the initial support reduction is vacuous. For \(s=1\) every mixture has the same reader and a single vertex suffices, rather than a zero-point support.

### Formation, verification and boundary of the claim

The initial linear pivots can be performed with exact rational arithmetic; one may equivalently use linear elimination on a fixed support, charging every formation operation. There are at most \(N\) deletions. The final square polynomial system has degree-one entries except the constant normalization row, and all determinant polynomials have degree at most \(s-1\). Exact univariate real-root isolation, for example by the classical Sturm sign-variation method, and finite comparisons of algebraic numbers give the least root; the algebraic field has degree at most \(s-1\). Cancellation, kernel formation and the final pivot operate in that single algebraic field. A certificate consists of the retained support, root polynomial and isolating interval, algebraic coordinates of \(q^*,t_*\), the nonnegative normalization conditions, and (2). It is possible to verify (1) directly without verifying that the chosen root was first: first-root selection is a formation proof, not an extra premise for checking a witness.

For rational inputs these are univariate algebraic operations, not a general multivariate real-optimization oracle. A bit-complexity improvement over existing methods is not claimed here: coefficient heights, exact rational pivot growth, root isolation and output representation all count. In the full statistical application the starting real program may have unencoded real entries; forming a sufficiently precise rational proxy is an existence argument with explicit precision, not a free algorithm to read these entries. The old fixed-discount sparse-reader maximum theorem remains an antecedent. The new claim is the direct boundary construction and simultaneous-observation consequence.

The rank restriction is necessary for the exact multi-reader claim. Take \(N=s\), and let \(M_i\) have every row equal to \((1-\lambda)e_i+\lambda u_s\) for rational \(0<\lambda<1\). Each matrix is strictly positive, and the stationary row of a mixture is exactly \((1-\lambda)q+\lambda u_s\). Requiring all \(s-1\) independent coordinates of the uniform reference forces \(q=u_s\), whose support is \(s\). In particular for \(s=2\) exact preservation of one nonconstant reader may fail, though domination always holds. This also falsifies the tempting extension that every full stationary row admits an \(s-1\)-point representation.

## 2. Transfer to arbitrary real ordinary-time statistical tests

Let \(p_1,\ldots,p_N\) be strictly positive probability laws on a finite alphabet \(\mathcal X\), and let \(p(q)=\sum_i q_i p_i\). Fix a rational reference coefficient vector \(q^0\). Suppose a test must accept the exact actual law \(p(q^0)\) and reject every \(p(q)\) for which \(|\operatorname{supp}q|\le k\), with pointwise limiting upper error at most \(\delta<1/2\) in both cases. Here \(k\ge1\). A homogeneous finite machine observes one iid symbol per ordinary update, starts in a fixed state, and uses arbitrary real nonnegative stochastic symbol matrices and a fixed binary reader. If both promise classes are nonempty, we prove
\[
 \boxed{S\ge k+2.}
 \tag{3}
\]
The implication is vacuous if the two promises overlap, in which case no machine exists. No restriction on rationality of the actual input laws or machine transitions is introduced.

To prove this, assume the reachable state count \(s\le k+1\). Two nonempty promises force \(s\ge2\) and the reader \(g\) nonconstant. Set \(m=s-1\le k\), and \(\gamma=(1-2\delta)/2>0\). Write \(P_i=\sum_x p_i(x)K_x\) for the actual real vertex mixture. Every \(p_i>0\) gives the same union graph; restrict to the closed reachable carrier. Choose rational \(0<e\le\gamma/(64\max(1,s-1))\). Approximate each **composed** real row \(P_i\) by a rational normalized row \(\widehat P_i\) with entrywise relative error at most \(e\) and exact zero pattern. This is possible by finite grid rounding, assigning residual mass to a largest entry. Since comparison of nonnegative terms survives mixtures,
\[
 (1-e)P(q)\le\widehat P(q)\le(1+e)P(q)
 \qquad(q\in\Delta_N).
 \tag{4}
\]
In particular this does not round the actual reference law or require it to be rational.

A second finite approximation is chosen **before** the risk cutoff and discount. Let \(a=\min_{i,x}p_i(x)>0\) and \(U_{uv}=\sum_x(K_x)_{uv}\). Then \(aU_{uv}\le(P_i)_{uv}\le U_{uv}\); the proxies satisfy the corresponding bounds with factors \(1-e,1+e\). Choose an integer \(D\) with
\[
 \frac{2m}{D}\le \frac{e(1-e)a}{1+e}.
\]
Let \(\mathcal G\) be the finite set of probability vectors on the \(N\) vertices with denominator \(D\) and support at most \(m\). Every real \(q_*\) of support at most \(m\) has a \(q'\in\mathcal G\) obtained by rounding on its own support, with \(\|q'-q_*\|_1\le 2m/D\). Thus
\[
 |\widehat P(q')_{uv}-\widehat P(q_*)_{uv}|
 \le(1+e)U_{uv}\|q'-q_*\|_1
 \le e\widehat P(q_*)_{uv}.
 \tag{5}
\]
Zero entries are covered as well. This grid precision depends on the minimum **input-law** mass \(a\), not the smallest machine transition. Its cardinality is at most \(\sum_{j=1}^m\binom Nj\binom{D-1}{j-1}\), with invalid binomial indices interpreted as zero. It is not asserted small in the joint parameters. The grid is a proof device, not an executed enumeration.

All actual laws \(p(q)\) for \(q\in\mathcal G\) are strict or non-strict promised alternatives as specified by the test. The actual null \(p(q^0)\) is fixed. The pointwise risk assumptions give a common finite time \(L\) for this *finite* family such that the actual reader gap is at least \(\gamma\) for every \(t\ge L\), by taking the maximum of individual cutoffs with slack \((1-2\delta)/4\). Choose rational \(0<z<1\) with \(z(L+1)\le\gamma/16\). Define the rational reset vertex matrices
\[
 R_i=(1-z)\widehat P_i+z\mathbf1\xi .
\]
They are irreducible on the reachable carrier, and all mixtures \(R(q)\) are irreducible. For rational \(q\), their stationary row \(\sigma_z(q)\) is formed by the checked finite killed solver (leakage \(z\)); define \(F_z(q)=\sigma_z(q)g\).

Apply the finite cut theorem of the pinned predecessor to each fixed actual null/alternative pair and its rational reset comparators. For a sufficiently long finite padded prefix the residual term is at most \(\gamma/8\) in its numerator, and the relative term is at most \(3(s-1)e\). The padded actual reader gap is at least \(7\gamma/8\), because its weights prior to \(L\) have mass at most \(zL\) and the final padded term is at a time at least \(L\). Consequently
\[
 F_z(q^0)-F_z(q)> \gamma/2\quad(q\in\mathcal G).
 \tag{6}
\]
Only the rational stationary edge flows determine how long the finite prefix must be; the relative approximation tolerance was chosen independently.

Now use Section 1 on the rational reset family \(R_i\) and reference \(q^0\), choosing \(v=e_j-e_i\) with \(g_j>g_i\). We obtain an algebraic \(q_*\) supported on at most \(m\) vertices, and an explicitly represented positive stationary row \(\sigma^*\) with \(\sigma^*g\ge F_z(q^0)\). Round \(q_*\) to the pre-fixed grid using (5). The reset matrices retain the same relative comparison. Apply the zero-residual case of the cut theorem to the algebraic stationary row and rational comparator \(\sigma_z(q')\):
\[
 |\sigma^*g-F_z(q')|
 \le 3(s-1)e/4\le3\gamma/256.
\]
This contradicts (6). Thus \(s\ge k+2\), and (3) follows. The order of choices is essential: the grid of actual alternative laws is fixed before \(L,z\); only the sparse algebraic witness is chosen after \(z\). No uniformity over all input laws, no joint limit of discount and a moving law, and no real stationary solve for an actual machine is assumed.

## 3. One principle, many functionals

### Intermediate Shannon level (CSP-0028)

Let \(N=n-1\), \(0<\alpha<1\), and \(w\) the exact real root of \(h_2(w)+w\log_2N=\alpha\log_2n\), whose existence and uniqueness follow from the scalar argument of the preceding proof. Suppose the lower promise is nonempty and \(s-1<B=N2^{-\varepsilon/w}\). Put \(m=s-1\); choose strictly positive dyadic \(\lambda<1\) with
\[
 w\{(1-\lambda)\log_2(N/m)-h_2(\lambda)\}>\varepsilon.
\]
It exists by strictness and the explicit binary entropy bound at dyadic values in the predecessor. Use vertices
\[
 p_i=(1-w,\ w[(1-\lambda)e_i+\lambda u_N]),\qquad q^0=u_N.
\]
All vertices are positive, and \(p(q^0)=(1-w,wu_N)\) has the exact real null entropy. Every \(m\)-supported precursor gives an actual strict lower-promise alternative by the finite entropy chain rule and the entropy bound on support size. Apply (3) with \(k=m\), a contradiction. Thus \(S\ge1+\lceil B\rceil\) on the nonempty contract. The class-sensitive lower bounds of the earlier finite cut proof are retained; this route eliminates its global fixed-discount maximization and compact-simplex step for the stronger universal bound. A reference mass which is not rational is never changed in the actual law.

### Every positive-order Rényi entropy, including Shannon and min-entropy

For real \(\beta>0\), \(\beta\ne1\), define \(H_\beta(p)=(1-\beta)^{-1}\log_2\sum_i p_i^\beta\); at \(\beta=1\) use Shannon entropy, and at \(\beta=\infty\) use \(-\log_2\max_i p_i\). All these functionals equal \(\log_2n\) at the uniform law. For the ordinary-time fixed-decoder estimator of any one such entropy, with additive tolerance \(\eta>0\) and pointwise upper limiting error \(\delta<1/2\) on every distribution, we prove for \(\log_2n>2\eta\)
\[
 \boxed{S\ \ge\ 1+\left\lceil n\,2^{-2\eta}\right\rceil.} \tag{7}
\]
The assertion is a lower bound, not an upper construction for every order.

The hypothesis \(\log_2 n>2\eta\) makes a one-state estimator impossible: the success intervals for the uniform and a point-mass law are disjoint. Thus \(s\ge2\). If \(s-1=m<n2^{-2\eta}\), choose \(2\eta<\varepsilon<\log_2(n/m)\). Use \(n\) vertices \(p_i=(1-\lambda)e_i+\lambda u_n\) for rational \(0<\lambda<1\), and \(q^0=u_n\). For any precursor supported on at most \(m\) coordinates, take a superset \(A\) of size \(m\); the mixed input has mass \(1-\lambda+\lambda m/n\) on \(A\), and each outside coordinate equals \(\lambda/n\). Define
\[
 a_\lambda=(1-\lambda)/m+\lambda/n,\qquad b_\lambda=\lambda/n.
\]
The entropy of the mixed input is at most \(H_\beta\) of the row with \(m\) copies of \(a_\lambda\) and \(n-m\) copies of \(b_\lambda\). For \(\beta<1\), this follows by concavity of \(x^\beta\) and Jensen on \(A\); for \(\beta>1\), convexity reverses the comparison of the power sums but the negative factor \(1/(1-\beta)\) reverses it back. For Shannon use concavity of \(-x\log x\), and for min-entropy the maximal coordinate is at least \(a_\lambda\). The bound tends to \(\log_2m\) as \(\lambda\downarrow0\) for every positive order, including the two endpoints just defined. Choose one \(\lambda>0\) sufficiently small for this bound to be strictly below \(\log_2n-\varepsilon\), uniformly over all sparse precursors. A fixed threshold at \(\log_2n-\varepsilon/2\) converts the estimator to the test of Section 2, without adding a state, because \(\varepsilon>2\eta\). Contradiction. This proves (7).

For Shannon this recovers the direct fixed-error lower-bound mechanism of the earlier repository, with the universal integer saving obtained by sparse boundary domination, and the prior attributed upper construction supplies \(\Theta(n)\) at fixed positive tolerances. The positive-order Rényi and min-entropy claims are new transfers in this proof; no exhaustive priority claim is made. The same proof does not work at order zero: any strictly positive smoothing has full support, so \(H_0\) is identically \(\log_2 n\) on these mixtures. Discontinuity at the boundary invalidates the entropy separation, not the cut certificate.

### Uniformity in total variation and reverse relative entropy

For the uniform null \(u_n\) and alternative \(\operatorname{TV}(p,u_n)\ge\varepsilon\), take \(n\ge2\) and \(0<\varepsilon\le1-1/n\), so the lower promise is nonempty and \(s\ge2\). A precursor supported on \(m\) coordinates has total variation at least \(1-m/n\). Smoothing multiplies the distance by \(1-\lambda\) exactly. If \(s-1<n(1-\varepsilon)\), choose \(\lambda>0\) small enough to preserve a strict gap, and apply (3). Thus any such homogeneous randomized tester has
\[
 S\ge1+\lceil n(1-\varepsilon)\rceil .
\]
At \(\varepsilon=1-1/n\) the displayed bound is the trivial two-state consequence; no smoothing of a point mass is required. If \(\varepsilon>1-1/n\) the alternative is empty and the bound is not asserted. This is a lower-bound transfer, not a resolution of the joint accuracy dependence of the separate deterministic model. Known uniformity bounds are antecedents.

For the reverse relative entropy \(D(u_n\Vert p)=n^{-1}\sum_j\log_2[(1/n)/p_j]\), consider the uniform null versus \(D(u_n\Vert p)\ge\varepsilon>0\), on strictly positive laws only, for \(n\ge2\). The alternative is nonempty since a positive coordinate can approach zero. Thus \(s\ge2\). With \(m=s-1<n\), take a superset of size \(m\) of the precursor support; all \(n-m\) coordinates outside it equal \(\lambda/n\), and every other coordinate is at most one. Hence
\[
 D(u_n\Vert p)\ge (1-m/n)\log_2(1/\lambda)-(m/n)\log_2 n.
\]
This tends to \(+\infty\) as \(\lambda\downarrow0\), uniformly over the precursor. Therefore \(S\ge n+1\) for every fixed positive separation, regardless of \(\delta<1/2\). No infinite-valued divergence at a boundary law is required.

These examples share exactly one finite-algebraic principle. The sufficient condition for any further functional is an actual full-support affine family for which every \(k\)-sparse precursor is an alternative and the reference is an exact null. The result does not assert that every functional has such a family, or that its upper bound is linear.

## 4. Exact regressions, obstruction and verification status

The scalar rational-function case \(D(t)=(1-2t)^2,\ D_1(t)=(1-2t)^2/3,\ D_2(t)=2(1-2t)^2/3\) shows why a singular parameter cannot be treated by direct division, although the normalized bounded solution extends there. The actual stochastic examples below test both boundary mechanisms separately.

For a concrete positive family of three states and three components with rows \((1-\lambda)e_i+\lambda u_3\), take \(\lambda=1/4\), \(q^0=u_3\), and reader \(g=(0,0,1)^\top\). The direction \(v=(-1,1,0)\) preserves the reader exactly. The initial stationary row is \(u_3\); solving (2) gives \(q(t)=(1/3-4t/3,1/3+4t/3,1/3)\). The first numerator zero is \(t=1/4<T=1/3\), giving \(q^*=(0,2/3,1/3)\) and \(\sigma^*=(1/12,7/12,1/3)\). The reader is unchanged. The full stationary vector cannot be preserved with two components, as already proved. For two states the analogous family with \(\lambda=1/2\) and \(g=(0,1)^\top\) has reference \(1/2\) and vertex reader values \(1/4,3/4\), disproving exact scalar preservation while satisfying one-sided domination.

For the singular event an explicit rational stochastic instance is as follows. Start with any irreducible positive rational \(3\times3\) reference matrix \(R_0\) with stationary row \(u\); choose \(R_0=\mathbf1u\). Let \(x=(1,-1,0)^\top\), \(y=(1,1,-2)^\top\), \(r=(1,-1,0)\), \(h=(1,1,-2)\). A family perturbation \(\Delta_i\) of the form \(a_i\mathbf1 r+b_i xh+c_i\mathbf1 h\) has zero row sums; choose small rational coefficients so all entries stay positive. For \(\sigma(t)=u+t(-1,1,0)\), \(\sigma(t)x=-2t\). Choosing \(c_i=2t_0b_i\) gives \(\sigma(t)\Delta_i=a_i r+2(t_0-t)b_i h\), so the coefficient matrix of (2) becomes singular at \(t=t_0\). Taking \(t_0>0\) small, choose the \(a_i\) to have mean zero and the \(b_i\) to have mean zero under \(q^0=u_3\); choose independent coefficient directions \((a_i),(b_i)\) modulo constants. Since the target \(\sigma(t)-u=-tr\), the equations reduce to \(\sum_iq_i a_i=-t\), \(\sum_iq_i b_i=0\) for \(t\ne t_0\). In particular set \(a=(1/24,-1/24,0)\), \(b=(1/48,1/48,-1/24)\), \(t_0=1/144\). All perturbations have entry magnitudes less than \(1/3\) (use \(|a_i|\le1/24, |b_i|\le1/24, |x_i|\le1, |h_j|\le2,\ |c_i|\le1/1728\)). At \(t_0\) the unique pre-event weights tend to \(q=(1/4,5/12,1/3)\), all positive. The matrix is singular, and its kernel has direction \((1,1,-2)\) because the \(b\)-constraint disappears. Moving to the first face along that direction gives \((5/12,7/12,0)\), with the same \(\sigma(t_0)\), reader and nonnegative mass. The other coordinates remain positive prior to \(t_0\); the first numerator roots cannot occur earlier. The resulting stochastic row is \((1/3-1/144,1/3+1/144,1/3)\). This is an exact example of the removable singularity and final null pivot. (The first example above corresponds to the nonsingular event.)

The strongest remaining obligations are now sharply separated. The finite prefix cut candidate from the preceding revision has not been kernel-checked; its concrete real adapter and rational cast remain to be verified. The new boundary proof would need formal finite linear dependence, a one-variable polynomial-root/sign and cancellation interface, and positive solver reuse. The class-sensitive route avoids even these algebraic-root requirements: its sparse rational pivot and comparison are sufficient to close the original linear order. Neither proof bypasses the entropy inequalities or ordinary-time risk cutoff; the upper literal automaton proof remains a separate formal obligation. No executable experiment or PDF build was performed, no new kernel receipts are claimed, and no canonical problem-status change follows from this manuscript.

## References

* T. Berg, O. Ordentlich, O. Shayevitz, *Memory Complexity of Estimating Entropy and Mutual Information*, IEEE Trans. Inf. Theory 71(5), 3334--3349, 2025, DOI 10.1109/TIT.2025.3547871, [arXiv:2406.06312v3](https://arxiv.org/html/2406.06312v3). Sections V and VII contain the original Shannon lower-bound setting and intermediate testing question.
* *Sparse reader domination without a full affine packet*, previous working proof, [revision 85529fd](https://github.com/ymkaddur/computer-science-problems/blob/85529fd9239bc3c919508c14c341bf6a4a220c09/research_programs/constructive_resource_elimination/csp0028_sparse_reader_optimization.md). Sections 2--4 use fixed-discount maximization, exact null directions and joint limits. The present direct boundary argument is an alternative proof and multi-observation extension, not a new claim of the original sparsity theorem.
* *Finite cut certificates for the real entropy-testing lower bound*, [revision 9f53535](https://github.com/ymkaddur/computer-science-problems/blob/9f5353543d722bdf5900278d7267ad3e5390fce8/research_programs/constructive_resource_elimination/csp0028_finite_cut_closure_20261211.md), Sections 3--7. Finite comparison, risk prefix and Shannon composition are reused.
