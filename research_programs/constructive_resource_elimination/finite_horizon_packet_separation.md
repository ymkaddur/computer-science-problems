# Finite algebraic packet formation and horizon separation

Researcher B, 9 December 2026. WORKING_PROOF. This strengthens the route in
[Section 9](sparse_indistinguishability_and_entropy_thresholds.md#9-complete-written-proof-of-the-intermediate-level-state-bound)
of the sparse indistinguishability manuscript. It removes both reference
compactness and the candidate occupation-limit argument from the lower
bound. It does not claim a new distinct resolution.

## 1. Reference formation by finite linear algebra

Let \(K\) be a linearly ordered field. All matrices and rows in this
section are finite. On the transient set \(T\), let \(Q\ge0\) be
substochastic and let \(\ell=\mathbf1-Q\mathbf1\ge0\) be its exit column.
Suppose each vertex reaches a vertex with positive exit along positive
\(Q\)-edges.

**Subinvariance obstruction.** If \(d\ge0\) and \(d\le dQ\)
coordinatewise, then \(d=0\). Indeed

\[
 d\mathbf1\le dQ\mathbf1=d\mathbf1-d\ell\le d\mathbf1.
\]

Equality holds throughout, so the nonnegative coordinate differences
of \(dQ-d\) have sum zero and all vanish. Also \(d\ell=0\).
If any \(d_i>0\), the equality \(d=dQ\) propagates positive mass along
every positive edge out of \(i\), hence along a path to a positive exit.
This contradicts \(d\ell=0\).

For any signed row \(z=zQ\), the triangle inequality gives
\(|z|\le |z|Q\), hence \(z=0\). The linear endomorphism
\(x\mapsto x-xQ\) is therefore injective and, by finite dimension,
surjective. For every initial transient subprobability row \(\xi_T\)
there is a unique \(x\) satisfying \(x=\xi_T+xQ\).
It is nonnegative: put \(d_i=\max(0,-x_i)\). The equation gives
\(-x_j\le\sum_i d_iQ_{ij}\), whose right-hand side is nonnegative.
Thus \(d\le dQ\), so \(d=0\). The empty transient set is included.
This is finite linear-system formation, not inversion by a convergent
series; no Archimedean or completeness hypothesis is used here.

For each nonempty closed irreducible stochastic block \(M\),
the image of \(z\mapsto z-zM\) has sum zero. It is not surjective,
since a unit coordinate row has sum one. By finite dimension it has
a nonzero kernel row \(z\). Again \(|z|\le|z|M\), and stochasticity
forces equality coordinatewise. Divide by the strictly positive sum of
\(|z|\) to obtain a nonnegative stationary probability row \(\sigma\).
Its positive support propagates along positive edges, so irreducibility
makes \(\sigma\) strictly positive. Section 9's residual lemma implies
uniqueness. This proves existence without any compactness or infinite
sequence argument.

## 2. Finite packet certificate

In the block notation of Section 9, take a fixed initial probability row
\(\xi\), a nonnegative \(x\) satisfying \(x=\xi_T+xQ\), and normalized
positive rows \(\sigma_j M_j=\sigma_j\). Define

\[
\beta_j=\xi(C_j)+xR_j\mathbf1,\qquad
\pi=(0,\beta_1\sigma_1,\ldots,\beta_c\sigma_c).
\]

The occupation equation and row stochasticity imply
\(\sum_j\beta_j=1\), even before identifying any infinite-time
absorption probability. Put \(v_t=\sum_{k<t}\xi_T Q^k\).
The finite identity \(v_t+xQ^t=x\) proves \(v_t\le x\).
The actual state law \(\mu_t=\xi P^t\) has class masses
\(\mu_t(C_j)=\xi(C_j)+v_t R_j\mathbf1\) and transient row
\(\mu_t|_T=\xi_T Q^t\). Hence for **every** finite \(t\),

\[
 0\le \beta_j-\mu_t(C_j),\qquad
 \sum_j(\beta_j-\mu_t(C_j))=\mu_t(T).
\]

Writing \(X=x\mathbf1\) and \(b_H=H^{-1}\sum_{t<H}\mu_t\), for each
integer \(H\ge1\) we obtain

\[
 b_H(T)\le X/H,\qquad
 \sum_j|\beta_j-b_H(C_j)|=b_H(T)\le X/H.
\]

No identification of \(x\) with an infinite visit sum is needed.
Indeed, monotonicity of the transient mass gives the additional
finite bound \(\mu_t(T)\le X/(t+1)\), so the total class deficits
also tend to zero without a monotone convergence theorem.

For a closed class, put \(v=b_H|_{C_j}\). Telescoping
\(b_HP-b_H=(\mu_H-\xi)/H\) gives the finite defect
\(\|v-vM_j\|_\infty\le (X+1)/H\).
The residual estimate in Section 9B then gives

\[
\|b_H-\pi\|_1\le D(P)/H,\qquad
D(P)=2X+(X+1)\sum_j
 \frac{(|C_j|-1)\gamma_j^{-(|C_j|-1)}}{\min_i(\sigma_j)_i},
\]

where \(\gamma_j\) is the smallest positive edge weight in the
reversed stochastic block of Section 9B. For singleton classes the
corresponding deviation term is zero. Every constant is formed
from the particular finite packet and its positive graph, not from
a uniform-in-input mixing hypothesis. In the actual real-valued
machine the display also directly implies convergence of \(b_H\)
to \(\pi\). It does not imply equality of individual time laws.

The graph part of the estimate has now been checked in
[`FiniteReachability.lean`](../../formalizations/Scientific/Inference/FiniteReachability.lean):
loop erasure produces a path of length strictly less than the size
of a covering list, and `uniform_propagation_to_target` propagates
a local bound to every source using a monotone transformer. The
particular scalar transformer \(u\mapsto (u+\eta)/\gamma_j\) is
monotone and its iterates from zero increase. Consequently the
graph proof needs no unjustified expansiveness on negative inputs.
Ordered-field numerical instantiation remains separate.

## 3. Decision contradiction at one finite horizon

The \(s-1\) affine features of Section 9B preserve \(x,\beta_j,\sigma_j\)
on the positive chart through \(p^0\). Reference formation in Section 1
supplies those rows using finite linear algebra. For the sparse
fixed-atom alternative \(p^1\) of Section 9C, the packet \(\pi\) is
therefore common to the two actual machines at the two input laws.

Let \(A\) be the states declaring the null, and suppose both prescribed
ordinary-time limsup errors are at most \(\delta<1/2\). Choose
\(\zeta=(1-2\delta)/4>0\). There exist finite \(T_0,T_1\) such that at
each \(t\ge T_i\) the respective failure probability is at most
\(\delta+\zeta\). For any \(H\ge\max(1,T_0,T_1)\), the two finite
averages consequently satisfy

\[
 b_H^0(A)-b_H^1(A)
 \ge 1-2\delta-2\zeta-(T_0+T_1)/H.
\]

On the other hand, the common packet and the finite error bound give

\[
 |b_H^0(A)-b_H^1(A)|\le(D(P(p^0))+D(P(p^1)))/H.
\]

By the Archimedean property, choose an integer \(H\) larger than
\(2(T_0+T_1+D(P(p^0))+D(P(p^1)))/(1-2\delta)\).
The two inequalities contradict each other. This is a finite
averaging contradiction: no general Markov limit theorem or
topological passage of a varying input law is a dependency.

Thus the previous bound \(S\ge(n-1)2^{-\varepsilon/w}\), with the
positive null's conditional tail mass \(w\) as in Section 9, follows
by the same strict entropy separation. This argument also applies
to the common-packet lower bounds for other fixed state decoders.
The entropy mixture estimate, dimension-controlled sparse pivot,
reference-null formation, and exact statistical model still require
their original hypotheses and formal links. In particular,
finite averaging does not convert an asymptotic guarantee into a
uniform sample bound.

## Verification and novelty boundary

The new graph declarations were checked under the common bounded
Lean policy. The new algebraic certificate source
[`FinitePacketAlgebra.lean`](../../formalizations/Scientific/Inference/FinitePacketAlgebra.lean)
is a working candidate, not an elaborated theorem. The written
argument eliminates several analytic dependencies; it does not
eliminate the entropy logarithm inequalities or independently certify
the end-to-end lower proof. Finite Markov-chain decomposition, stationary
probability rows and the finite linear algebra used here are standard;
the claimed contribution is their assembly into the earlier sparse
chart and a finite-horizon decision certificate.

## 5. Generation-5 reader-specific refinement

The later [reader-specific Poisson certificate](finite_reader_poisson_certificate.md)
strengthens the proof-economy conclusion for a fixed decision event. Instead
of bounding the complete class row in \(L^1\), it solves
\((I-M_j)h_j=g_j-(\sigma_jg_j)\mathbf1\) and pairs the finite class residual
directly with \(h_j\). The resulting bound
\[
 \left|b_Hg-\sum_j\beta_j\sigma_jg_j\right|
 \le \frac{2X+\kappa(X+2)}H
\]
uses only the oscillations of the finite Poisson solutions. The final
limsup-to-horizon contradiction therefore does not require the reverse-chain
minimum edge, minimum stationary coordinate, or full total-variation packet
estimate. The common stationary rows and class masses, sparse entropy
alternative, source-model alignment and formal composition remain necessary.

## 6. Global harmonic--Poisson compression

The subsequent [global harmonic certificate](harmonic_poisson_reader_certificate.md)
compresses the entire finite-horizon reader estimate further. Extend the
stationary class reader means harmonically through the transient block to a
column \(a\), and solve one global equation
\((I-P)h=g-a\). Then

\[
 b_Hg-\Pi_g=\frac{(\xi-\mu_H)h}{H},
 \qquad
 |b_Hg-\Pi_g|\le\frac{\operatorname{osc}(h)}H.
\]

This eliminates the occupation-mass constant \(X\), aggregate class residuals,
and class-mass deficit bounds from the final temporal contradiction. It does
not reduce the current \(s-1\) affine feature budget: the chart still supplies
the common scalar packet \(\Pi_g\), while each input law may use its own
harmonic and Poisson columns.
