# Scoped mathematical review: serial likelihood uniformity testing

9 December 2026.

Reviewed source:
`research_programs/constructive_resource_elimination/deterministic_weighted_ratio_uniformity.md`,
SHA-256
`04D3D88CA9E67A5278CB6A1DAF80BACA9677422BA1F882AFF1161E5F2EE03C26`,
Git blob `2d89cd5568e16698f365ffaa52912cb683594b51`, integrated at commit
`3710208490351349c5eb289d4059e45799973bf5`.

Disposition: favorable scoped mathematical review of the Section 9 serial
upper bound for both the TV and collision promises, and of the Section 10 lower
bound inside its explicitly stated local serial class. This is not a review of
the unrestricted matching lower bound, priority certification, kernel
verification, a sample-time theorem, or a certified resolution of CSP-0033.

## 1. Aggregate tour separation

Let \(A\) be the symmetric degree-16 normalized adjacency and let
\(y_i=\log p_i-n^{-1}\sum_j\log p_j\). The directed Euler tour includes every
nonloop labelled arc once. Hence
\[
 \sum_{(i,j)\text{ in tour}}(y_i-y_j)^2
 =32\,y^\top(I-A)y\ge\|y\|_2^2,
\]
using the stated spectral gap \(1/32\); deleted loops contribute zero.

For
\[
 J_K(p)=\sum_{(i,j)\text{ in tour}}\log\cosh(K(y_i-y_j)),
\]
the elementary bounds
\(\log\cosh z\ge z^2/4\) for \(|z|\le1\) and
\(\log\cosh z\ge1/4\) for \(|z|\ge1\) imply the following. If
\(J_K\le1/16\), every scaled edge difference is below one and
\(\|y\|_2\le1/(2K)\). Since \(p_i=e^{y_i}/Z\), \(Z\ge n\), and orthogonal
projection to the mean-zero space cannot increase Euclidean norm,
\[
 \|p-u\|_2\le\frac{e^{1/2}}n\|y\|_2,
 \qquad n\|p-u\|_2^2<\frac1{nK^2},
 \qquad \operatorname{TV}(p,u)<\frac1{K\sqrt n}.
\]
Choosing the least integer \(K\) with \(nK^2\varepsilon^2\ge1\) therefore
forces \(J_K>1/16\) under either \(\operatorname{TV}(p,u)>\varepsilon\) or
the collision promise
\(n\sum_i p_i^2>1+\varepsilon^2\), because
\(n\sum_i p_i^2-1=n\|p-u\|_2^2\).

Repeating the closed tour
\(L=16\lceil\log_2(16/\delta^2)\rceil\) times gives
\[
 R(p)=\prod_k
 \frac{p_{i_k}^{2K}+p_{j_k}^{2K}}
      {2(p_{i_k}p_{j_k})^K}
 =e^{LJ_K(p)}.
\]
It equals one at uniformity and exceeds \(16/\delta^2\) on either positive
alternative. This checks the contrast consumed below rather than taking it as
an unreviewed premise.

## 2. Embedded likelihood chain

For tour edge occurrence \(k\), the upward homogeneous-word event has
probability
\[
 U_k=\frac12(p_{i_k}^{2K}+p_{j_k}^{2K}),
\]
where the factor one half is the fair direction choice. The downward event
chooses the opposite direction and accepts either alternating word, so its
probability is
\[
 D_k=\frac12\,2(p_{i_k}p_{j_k})^K=(p_{i_k}p_{j_k})^K.
\]
Thus \(U_k/D_k\) is exactly the local arithmetic/geometric ratio, including
all direction factors.

At checkpoint zero the inward move is gated by \(a\); at checkpoint \(m\) the
inward move is gated by \(b\). Detailed balance therefore gives
\[
 w_0=1,
 \quad w_l=a\prod_{k\le l}\frac{U_k}{D_k}\ (1\le l<m),
 \quad w_m=\frac ab\prod_{k\le m}\frac{U_k}{D_k}=zR(p),
\]
because \(a=zb\). At uniformity every local ratio is one, the middle total is
at most \((m-1)a\le z\), and the last weight is \(z\). On the positive
alternative the previously proved product contrast gives \(zR(p)>2/\delta\).
The case \(m=1\) has no middle checkpoints and obeys the same formulas.

## 3. Fresh fair bits and exact holding factors

For membership probability \(0<\alpha<1\), the von Neumann extractor stops on
the first unequal pair. For every possible number of discarded pairs, the two
terminal orientations have equal probability
\[
 [\alpha^2+(1-\alpha)^2]^{r-1}\alpha(1-\alpha).
\]
Hence its returned bit is fair and independent of its own duration. More
generally, the finite-cylinder stopped-product lemma proves that each completed
extractor or word-test episode leaves a fresh iid future. No external random
source or independence between a general episode duration and its exit is
assumed.

Every interior checkpoint consumes one extracted bit and exactly \(2K\)
ordinary symbols. Both endpoints consume the same fixed number
\(1+\log_2(1/a)\) of extracted bits and exactly \(2K\) symbols; the shallower
gate ignores the extra bits. Thus
\[
 \ell_I=\frac1{\alpha(1-\alpha)}+2K,
 \qquad
 \ell_E=\frac{1+\log_2(1/a)}{\alpha(1-\alpha)}+2K,
 \qquad \ell_I\le\ell_E.
\]
The endpoint factors are exactly equal, which is the cancellation required by
the final likelihood comparison.

## 4. Ordinary-time Cesàro law

The embedded checkpoint chain alone does not determine the ordinary-time
decision law. Use one stopped episode for each checkpoint visit, with all
microstates decoding the pre-update checkpoint. The stopped-occupation identity
\[
                         VP=V-A+QA
\]
lifts an embedded stationary row \(\rho\) to the ordinary invariant occupation
row \(\rho V\), without requiring duration/exit independence. Its reward on
checkpoint \(l\) is \(\rho_l\ell_l\).

For positive \(p\), the embedded chain is finite and irreducible, every
microepisode has finite mean, and every reachable microstate exits to a
checkpoint. The resulting finite microchain has one recurrent class; periodicity
is harmless for Cesàro convergence. Therefore its ordinary-time decision
weights are proportional to \(w_l\ell_l\). After division by \(\ell_E\), null
reject weight is at most \(2z\le\delta/2\), while on the alternative the accept
probability is at most \(1/(1+zR)<\delta/2\). This supplies the original
Cesàro contract, not a finite-time sample guarantee.

The initialization extractor contributes no limiting mass when
\(0<\alpha<1\). If \(\alpha\in\{0,1\}\), it never exits and every one of its
states decodes reject, which is correct away from uniformity.

## 5. Boundary inputs

When \(0<\alpha<1\) but some symbol probabilities vanish, a positive-positive
tour edge permits both directions, a mixed edge permits only the upward
direction, and a zero-zero edge permits neither. If the first edge is
zero-zero, initialization from a positive observed symbol lies beyond an
impassable edge and checkpoint zero is unreachable. Otherwise the first mixed
edge before the first zero-zero edge is reachable upward from checkpoint zero
and cannot be crossed downward. Thus checkpoint zero is transient. Since every
extractor phase is almost surely finite at \(0<\alpha<1\), accepting phases
occur only finitely often and their Cesàro mass is zero. This argument uses the
connected Euler-tour order and would not follow for an arbitrary list of
independent edge tests.

## 6. State count

The current checkpoint is encoded by the allocated state. A word phase stores
only its fixed edge, position, one of the classes endpoint-one/endpoint-two/
other, and a failure flag; it consumes the full block after an early mismatch.
An interior checkpoint therefore costs \(O(K)\) states. Each endpoint adds a
serial gate-depth counter, for \(O(K+\log(m/\delta))\) states, rather than a
Cartesian product of gate and word positions. The initial symbol is used only
by a fixed symbol-to-tour-occurrence transition and is not retained. Hence the
displayed count
\[
 O\!\left((n+\sqrt n/\varepsilon)(1+\log(1/\delta))\right)
\]
matches the actual persistent-state inventory. Exponentially small move
probabilities affect acquisition time but are not omitted state labels.

## 7. Restricted serial lower bound

The perturbation proof is valid under the stated nonnegative-coefficient,
bounded-locality, one-sided-ratio and holding-factor hypotheses. Long links
touch fewer than \(n/4\) coordinates. On the untouched coordinates, opposite
sign pairs can be chosen inside the two holding-factor parts, preserving their
masses. For every short-link monomial, each individual coordinate and each
complement mass changes by a factor \(1+t h\) with \(|h|\le1\); for a
complement this is the average of the \(h_i\) outside the local coordinate
set. At \(|t|\le1/2\), the first and second logarithmic derivatives are bounded
as stated.

The null minimum makes each link's first logarithmic derivative vanish, and
the nonnegative one-sided hypothesis makes every prefix weight nondecreasing.
Summing the short-link second-order changes gives
\[
 G\le32b\eta^2D_{\rm tot}^2/n.
\]
Preservation of the supplied holding-factor partition leaves every ordinary
time factor unchanged. The reject probability can therefore grow by at most
\(e^G\), forcing
\(G\ge\log((1-\delta)/\delta)\). With
\(D_{\rm tot}\le CS\), this yields
\(S=\Omega_{\delta,b,C}(\sqrt n/\varepsilon)\).

This conclusion cannot be transferred to an arbitrary deterministic automaton:
signed local contrasts, nonlocal dependencies, a different recurrent graph,
or parameter-dependent holding factors violate the hypotheses. The reviewed
upper construction does satisfy the class assumptions link by link.

## 8. Remaining obligation

The next unrestricted question is structural. Natural routes include improving
the upper bound with signed or nonlocal evidence, proving a stronger
architecture-free obstruction through positive generators or predictive
residuals, or finding an intermediate normal form that yields a different
joint order. The present occupation machinery removes no part of that
structural gap. A useful formal next step is the exact detailed-balance prefix
law together with the stopped-occupation reward lift; the expander contrast,
microstate formation, boundary transience and any unrestricted normal form
remain separate obligations.
