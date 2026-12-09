# Interface reconciliation for finite-state entropy bounds

9 December 2026.

Status: **WORKING_PROOF**. This note composes the direct occupation chart, the
stopped-occupation/trace theorem, the sparse-fiber construction, and the
reverse-hierarchical entropy estimator at their exact stated contracts. It
does not change a canonical problem status. Independent review, priority
assessment, the external formal-source port, and kernel verification remain
separate obligations. The reverse-hierarchy Lean bridge remains in its
separately attributed isolated commit `b2440dd7f07dfc59755724841416f3a0921d41a3`;
this branch records and uses its theorem interface without copying or
reattributing that source.

The complete direct-chart and intermediate-level proof is already integrated
canonically in Section 9 of
`sparse_indistinguishability_and_entropy_thresholds.md` at commit
`a4ad15f78661c62fecb5d63e26e5026d58ab3267`. Sections 2, 3 and 6 below are a
self-contained interface-normalized restatement of that argument, included so
the stopped-occupation, feature-count, accepted-bit and threshold dependencies
can be audited in one order. They are not a competing authorship claim. The new
scope here is the reconciliation with the latest isolated stopped-bit source,
the notation correction, the commutative-ring trace/reward algebra, the finite
Cesàro identity, and the exact boundary of the remaining formal obligations.

## 1. Reconciled notation and scope

An observer is indexed by \(a\). Its number of reachable states is \(m_a\).
For every strictly positive input law its reachable graph has transient set
\(T_a\) and closed communicating classes
\(C_{a,1},\ldots,C_{a,c_a}\), with class sizes \(c_{a,\ell}=|C_{a,\ell}|\).
This avoids the earlier use of the same symbol for an observer size and a
class size.

The transition blocks are
\[
 Q_a(p):T_a\times T_a\to[0,1],\qquad
 R_{a,\ell}(p):T_a\times C_{a,\ell}\to[0,1],\qquad
 M_{a,\ell}(p):C_{a,\ell}\times C_{a,\ell}\to[0,1].
\]
For a stopped episode, \(B_a\) remains the exit-state row. In a trace block
matrix the transient-to-entry block is denoted by \(H\), as in the corrected
stopped-occupation manuscript, so it is not confused with \(B_a\).

For the reverse binary hierarchy, a parent event is \(U=U_0\sqcup U_1\), and
the right child \(U_1\) is the Bernoulli-success child:
\[
 q_U=\frac{p(U_1)}{p(U)}.
\]
This is the orientation used by
`ReverseHierarchicalEntropy.entropyAtomBits_split`. Interchanging the two
children does not change binary entropy, but keeping one orientation removes
an unnecessary source-to-formalization mismatch.

All logarithms in the entropy consequences are base two.

## 2. A complete direct occupation chart

Let observer \(a\) have a nonempty finite reachable state set,
symbol-conditioned stochastic matrices \(P_{a,x}\), a fixed normalized
nonnegative initial row \(\xi_a\), and averaged kernel
\[
                    P_a(p)=\sum_x p_xP_{a,x}.           \tag{1}
\]
Fix a strictly positive reference input \(p^0\). Restrict to states reachable
from the initial support in the union of the symbol-conditioned support
graphs. Since every coordinate of \(p\) is positive, the positive-entry graph
of \(P_a(p)\) is exactly this same graph for every positive \(p\). Hence its
transient set and closed classes are independent of the positive input.

Write \(\xi_{a,T}\) for the transient part of the initial row. At the reference
input define the transient occupation row
\[
 x_a^0=\sum_{t\ge0}\xi_{a,T}Q_a(p^0)^t                 \tag{2}
\]
and let \(\sigma_{a,\ell}^0\) be the normalized stationary row of
\(M_{a,\ell}(p^0)\).

### Existence without a candidate-point inverse

If \(T_a=\varnothing\), its occupation row is the unique empty row and every
transient equation below is vacuous. Assume therefore that \(T_a\ne\varnothing\).
For a fixed positive \(p\), every transient state has a directed positive
path to a closed class. Choose one such path from each transient state. Since
there are finitely many states, there are an integer \(L\) and a number
\(\eta>0\) such that, starting from any transient state, the probability of
leaving the transient set within \(L\) steps is at least \(\eta\). Indeed, take
\(L\) to be the maximum chosen path length and \(\eta\) the minimum of the
finitely many positive path-probability products. Consequently
\[
       \|Q_a(p)^{kL}{\bf1}\|_\infty\le(1-\eta)^k.       \tag{3}
\]
The nonnegative series
\(\sum_{t\ge0}\xi_{a,T}Q_a(p)^t\) therefore converges coordinatewise to a
finite row \(y_a(p)\), and shifting the series gives
\[
                     y_a(p)=\xi_{a,T}+y_a(p)Q_a(p).     \tag{4}
\]
No inverse at the candidate input and no continuity of an inverse are used.

### The chart

For every observer impose the following affine equations on \(p\):
\[
\begin{aligned}
 x_a^0Q_a(p)&=x_a^0-\xi_{a,T},                                      \tag{5}\\
 x_a^0R_{a,\ell}(p){\bf1}
   &=x_a^0R_{a,\ell}(p^0){\bf1} &&(1\le\ell<c_a),                  \tag{6}\\
 (\sigma_{a,\ell}^0M_{a,\ell}(p))_j
   &=(\sigma_{a,\ell}^0)_j
     &&(j\ne j_{a,\ell}^{\rm last}).                               \tag{7}
\end{aligned}
\]
Add normalization and any supplied affine reader equations \(Ap=Ap^0\).
Every displayed equation is linear in \(p\) by (1).

**Theorem 1 (canonical direct positive-input chart, restated).** Every strictly positive input in
this affine chart has, for each observer, the same limiting Cesàro state law
as the reference input. The number of observer equations before normalization
is at most
\[
 |T_a|+(c_a-1)+\sum_{\ell=1}^{c_a}(c_{a,\ell}-1)=m_a-1.             \tag{8}
\]

**Proof.** When \(T_a\) is empty, the occupation and flux assertions are
immediate and only the closed-class stationary equations remain. Otherwise,
Equation (5) makes \(x_a^0\) a nonnegative solution of the
occupation equation at the new input. The finite-prefix identity gives
\[
 \sum_{t<N}\xi_{a,T}Q_a(p)^t+x_a^0Q_a(p)^N=x_a^0.                  \tag{9}
\]
Taking the increasing limit of the first term shows
\(0\le y_a(p)\le x_a^0\). Their difference
\(d=x_a^0-y_a(p)\) is nonnegative and satisfies \(d=dQ_a(p)\).

Put
\(\lambda_i=1-\sum_jQ_a(p)_{ij}\), the probability of leaving the transient
set in one step. Row conservation and the occupation conservation identity
give
\[
                         \sum_i d_i\lambda_i=0.                    \tag{10}
\]
If \(d_i>0\), then every positive edge \(i\to j\) forces \(d_j>0\), because
\(d_j=\sum_kd_kQ_{kj}\). Following a positive path to a state with
\(\lambda_j>0\) makes one summand in (10) positive, a contradiction. Thus
\(d=0\), so \(x_a^0\) is the actual occupation row at every positive chart
point.

Equations (6) preserve all but one exit flux. The omitted flux follows from
total transient-mass conservation. The fixed initial mass already inside a
class is independent of \(p\), so every class absorption mass is preserved.
Equation (7), together with stochastic row sums, supplies the omitted
stationary coordinate. The positive graph of each class is fixed and
irreducible, hence its normalized stationary row is unique; it is therefore
\(\sigma_{a,\ell}^0\).

The finite-chain entrance theorem now applies: transient Cesàro mass tends to
zero, class masses tend to the preserved absorption masses, and every
subsequential Cesàro limit is stationary. Uniqueness inside each irreducible
class forces the complete limit. This proves equality with the reference
limiting law. Formula (8) is direct counting. \(\square\)

The proof uses only positivity of the input to keep the graph fixed. It makes
no continuity claim at a sparse boundary point.

## 3. Sparse endpoints with no remaining rank hypothesis

For \(J\) observers and \(r\) extra independent affine equations, let
\[
                 k=1+r+\sum_{a=1}^J(m_a-1).                       \tag{11}
\]
The initial `1` is normalization. The chart feature columns live in a vector
space of dimension at most \(k\). If a feasible point has more than \(k\)
positive coordinates, the indexed augmented feature columns are linearly
dependent. The normalization coordinate forces the coefficients to sum to
zero. A nonzero zero-sum coefficient vector has both signs, and extending it
by zero outside the current support gives a supported affine direction.
Moving to the first vanishing coordinate preserves every chart equation and
strictly reduces support. Iteration terminates.

**Theorem 2 (canonical formed sparse chart endpoint, restated).** The chart contains a probability
row \(q\) with
\[
                       |\operatorname{supp}q|\le k.                 \tag{12}
\]
For every \(0\le u<1\),
\[
                       p_u=(1-u)p^0+uq                              \tag{13}
\]
is strictly positive, lies in the same chart, and has the reference limiting
Cesàro state law for every observer.

This discharges the conditional null-direction premise in the earlier
`SparseFiber.sparse_of_directions`. The companion candidate declaration is
`SparseFiber.sparse_of_feature_count` in the canonical
`SparseFiberDimension` module.

If one atom of mass \(1-w\) is protected, write every law on that slice as
\(p=(1-w,w\rho)\). Subtract the fixed atom contribution from every chart row
and divide by \(w>0\). The chart becomes the same number of affine feature
equations directly on the conditional tail law \(\rho\). Applying
`sparse_of_feature_count` on the tail therefore leaves at most \(S\) tail
symbols for an \(S\)-state observer, without adding a protected-atom feature
and then subtracting one support point.

### Exact rational formation

For explicitly rational symbol-conditioned matrices, rational \(p^0\), and
rational extra readers, the whole lower certificate is formable by ordinary
exact linear algebra. Scan the union support graph, restrict to reachable
states, and compute its strongly connected components. The transient escape
paths prove nonsingularity of the reference occupation system; Gaussian
elimination forms \(x_a^0\). In each closed class, normalization plus all but
one stationary coordinate forms \(\sigma_{a,\ell}^0\). These rows give the
fixed rational chart matrix.

At a feasible point with excessive support, Gaussian elimination on the
current indexed chart columns returns a supported zero-sum null direction.
Move by the least nonnegative ratio at a negative direction coordinate. At
least one support coordinate disappears and no absent coordinate appears, so
at most \(n\) pivots are needed. Directions can be selected from minors of the
fixed chart matrix; determinant and common-denominator bounds keep all output
heights polynomial in the explicit rational input and the number of pivots.
A verifier checks the graph partition and positive escape paths, the reference
linear equations, the chart equations, nonnegativity, normalization and the
final support. It need not invert a candidate-point transient matrix or
reconstruct an auxiliary reset limit.

## 4. A common limiting law contradicts separated decisions

Let a finite observer have fixed decoder \(d\). If its ordinary-time failure
probability has limsup at most \(\delta\), then its Cesàro-averaged failure
probability also has limsup at most \(\delta\): after a finite prefix every
term is at most \(\delta+\gamma\), and the prefix contribution vanishes.

Suppose two positive inputs have the same limiting Cesàro state law \(\pi\),
and their correct decoder sets \(S_0,S_1\) are disjoint. Then
\(\pi(S_i)\ge1-\delta\) for both inputs. For \(\delta<1/2\), this is impossible
because \(\pi(S_0)+\pi(S_1)>1\). This is the finite-law argument formalized by
`Scientific.Inference.equal_law_estimate_gap` and
`Scientific.Inference.disjoint_success_gap`.

We also use the elementary support bound. If a probability row \(r\) has
exactly \(k\) positive entries, concavity of \(\log_2\) gives
\[
 H(r)=\sum_{i:r_i>0}r_i\log_2\frac1{r_i}
 \le \log_2\!\left(\sum_{i:r_i>0}r_i\frac1{r_i}\right)
 =\log_2 k.
\]
Zero entries are omitted, so no endpoint convention is hidden.

## 5. CSP-0008: a direct lower bound and the linear upper theorem

### Lower bound

Apply Theorems 1 and 2 to one \(S\)-state observer at the uniform law
\(u_n\), with no extra affine reader. Its reachable size is at most \(S\), so
the endpoint has support at most \(S\). Hence
\[
                         H(q)\le\log_2 S.                            \tag{14}
\]
If
\[
                         S<n\,2^{-2\varepsilon},                    \tag{15}
\]
put \(L=\log_2(n/S)>2\varepsilon\). For
\(0<\lambda<1\), take the strictly positive chart point
\[
                  p_\lambda=(1-\lambda)q+\lambda u_n.
\]
Introduce only for the entropy calculation a Bernoulli selector of the two
mixture components. The chain rule and nonnegative conditional entropy give
\[
 H(p_\lambda)\le h_2(\lambda)+(1-\lambda)\log_2S
                         +\lambda\log_2n,
\]
and therefore
\[
 H(u_n)-H(p_\lambda)\ge (1-\lambda)L-h_2(\lambda).
\]
For \(\lambda=2^{-k}\), \(k\ge1\), the elementary bound
\(h_2(\lambda)\le(k+2)2^{-k}\) shows that some \(k\) satisfies
\[
          2^{-k}(L+k+2)<L-2\varepsilon.
\]
For that explicit positive input the entropy gap is larger than
\(2\varepsilon\). The two success intervals are disjoint, although the inputs
share the same limiting Cesàro law. Section 4 gives a contradiction whenever
\(\delta<1/2\). Therefore
\[
              \boxed{S^*(n,\varepsilon,\delta)\ge n2^{-2\varepsilon}}.
                                                                        \tag{16}
\]
This proof uses the direct chart and an explicit positive dyadic mixture, not
an Abel reset limit or continuity at a sparse boundary point.

### Stopped-product acquisition lemma

Realize every fixed randomized transition by an independent program-coin
coordinate, independent of the iid input and of all other program coins. Let
\((Y_t)_{t\ge1}\) be the resulting iid sequence of input/coin pairs on a finite
set, and let \(\mathcal F_t\) be its natural filtration. If \(\tau\) is an
almost surely finite stopping time, then for
every \(A\in\mathcal F_\tau\) and every finite future cylinder \(C\),
\[
 \Pr\bigl(A\cap\{(Y_{\tau+1},\ldots,Y_{\tau+r})\in C\}\bigr)
   =\Pr(A)\Pr\bigl((Y_1,\ldots,Y_r)\in C\bigr).                     \tag{17}
\]
Indeed, partition by \(\{\tau=t\}\). The event
\(A\cap\{\tau=t\}\) belongs to \(\mathcal F_t\), and iid product
independence factors it from the next \(r\) coordinates. Summing the disjoint
pieces proves (17). This is the finite-cylinder specialization of the recovered
`WalkRestart.after_stopping` declaration identified in the source-intelligence
record.

Fix a selected parent \(U\) with \(p(U)>0\). For a symbol \(y\in U\), the
first accepted observation after a fresh start has probability
\[
 \sum_{s\ge0}(1-p(U))^s p(y)=\frac{p(y)}{p(U)}.
\]
The same geometric sum gives mean waiting time \(1/p(U)\). Applying (17) at
each accepted time proves inductively that all accepted observations are iid
with law \(p(\cdot\mid U)\), independently of the completed past.

In a reverse-hierarchy trial, a fixed program coin first chooses a partition
pair with probability \(|c_j|/C\). Within that pair and layer the parent events
are disjoint. The next ordinary sample therefore selects parent \(U\) with
probability exactly \(p(U)\), or completes an immediate zero bit if it lies in
no active parent; a negative coefficient complements the final bit but does
not alter parent selection. Consequently a zero-mass parent is never entered,
and the selection-weighted mean of the \(m/p(U)\) conditional waits is at most
\(m\) times the number of allocated parents.

Thus the right-child count among \(m\) accepted observations is exactly
\(\operatorname{Bin}(m,q_U)\). Repeating the complete trial after its stopping
time gives iid trial bits conditional on every completed earlier layer. This
supplies the exact binomial and conditional Hoeffding premises in the reviewed
reverse-hierarchy proof; duration/output independence is neither used nor
true in general.

At proof-source level the separately attributed `StoppedIID.lean` extracts
`WalkRestart.after_stopping`, and
`StoppedBitProtocol.acceptedWordEvent_bernoulli` in
`AcceptedBitFreshness.lean` proves the exact Bernoulli probability of every
finite accepted bit word. The remaining estimator-specific obligation is now
only to instantiate the protocol's finite history labels, measurability,
disjointness, state preservation and one-step masses; no additional abstract
independence theorem is needed.

### Upper bound

For completeness, the estimator proof can be assembled without an additional
stationary or reset argument. Let
\((\mathcal A_j,\mathcal B_j)\) be supplied nested partition pairs and let
\(c_j\) be fixed coefficients. Discard zero coefficients and put
\[
 F=\sum_j|\mathcal B_j|,\qquad
 C=\sum_j|c_j|,\qquad
 G(p)=\sum_jc_jH_p(\mathcal B_j\mid\mathcal A_j).
\]
The case \(C=0\) is constant. Otherwise, for every coarse cell, pad its fine children to
a complete binary tree. At reverse depth \(r\), all active parents within a
fixed partition pair are disjoint, and the total number \(P_r\) of allocated
tagged parents obeys
\[
                            P_r\le F2^{-r}.                          \tag{18}
\]
The binary split identity telescopes the target into layer contributions.
After shifting negative coefficients, each layer has a normalized target
\(z_r\in[0,1]\).

At tolerance \(0<\alpha\le1\), take
\(m=\lceil8/\alpha\rceil\) accepted observations in a selected parent. If
\(K\sim\operatorname{Bin}(m,q)\), then, in natural-log units,
\[
 (\ln2)\bigl(h_2(q)-\mathbb E h_2(K/m)\bigr)
 =\mathbb E D(\operatorname{Bern}(K/m)\Vert\operatorname{Bern}(q))
 \le\frac1m.                                                        \tag{19}
\]
The inequality is \(D(u\Vert q)\le(u-q)^2/[q(1-q)]\), followed by the
binomial variance; the endpoint cases are exact. A fixed dyadic coin
approximating \(h_2(K/m)\) within \(\alpha/4\) therefore gives a trial bit whose
mean differs from the parent layer contribution by at most \(\alpha/2\).
Only the finitely many values \(K=0,\ldots,m\) occur. Density of the dyadic
rationals in \([0,1]\) therefore forms all these program constants before the
machine runs; the endpoints are exactly zero. No approximation to the unknown
input law occurs. The original randomized-transition model permits these fixed
coins directly. Under a finite-bit implementation, their dyadic prefix trees
and the fixed pair-selection probabilities are charged as program data or
explicit transition phases according to the selected implementation contract.
Section 5's stopped-product argument makes successive complete trials iid
after every previous layer stopping time. Their expected ordinary duration is
at most \(1+mP_r\).

Put \(u=\min(1,\varepsilon/C)\), choose a dyadic
\(u/256<\alpha_0\le u/128\), and set
\[
 \alpha_r=\alpha_0 2^{-\lfloor r/16\rfloor},\qquad
 \ell=\lceil\log_2(1/\delta)\rceil,\qquad
 N_r=2\alpha_r^{-2}(\ell+r+3).
\]
Generate exactly \(N_r\) layer bits and let \(\widehat z_r\) be their mean.
Conditional Hoeffding and the primitive bias give
\[
 \Pr\{|\widehat z_r-z_r|>\alpha_r\}
 \le2e^{-N_r\alpha_r^2/2}
 \le\delta2^{-r-2}.                                                \tag{20}
\]
The accumulator is one scalar on the current grid:
\[
 a_{r+1}=\alpha_r\left\lfloor
        \frac{a_r+\widehat z_r}{\alpha_r}\right\rfloor .          \tag{21}
\]
On the simultaneous good event, whose failure probability is at most
\(\delta/2\), trial and rounding errors satisfy
\[
 \left|a_{\rm out}-\sum_r z_r\right|
 \le2\sum_{r\ge0}\alpha_r+\alpha_0
 =65\alpha_0<\varepsilon/C.                                       \tag{22}
\]

Every persistent object appears in a finite state label. In layer \(r\), a
selection state records the completed-trial and success counts; a collection
state additionally records the tagged parent and the accepted/right-child
counts. The prior accumulator has at most \(2(r+1)/\alpha_r\) values. A direct
Cartesian upper bound is
\[
 S_r\le 2916\,P_r(r+1)\alpha_r^{-7}(\ell+r+3)^2.                   \tag{23}
\]
Using (18), the sixteen-layer tolerance schedule makes
\(\sum_rS_r=O(F\alpha_0^{-7}(\ell+3)^2)\). Likewise,
\[
 \mathbb ET
 \le\sum_rN_r(1+m_rP_r)
 =O(F\alpha_0^{-3}(\ell+3)).                                      \tag{24}
\]
These are sums of convergent geometric block envelopes, formalized by the
isolated `state_block_fold` and `time_block_fold` declarations.

The layer labels are disjoint allocated state sets, so the resulting machine
is one time-homogeneous automaton with a predetermined initial state. Every
transition uses the current state, one fresh observation and fixed program
coins; it has no external clock. The final grid state is absorbing and every
state has a fixed decoder. At ordinary deterministic time \(t\), a bad decoder
implies either a bad terminal estimate or \(T>t\). Hence
\[
 \Pr\{\text{bad at }t\}\le\delta/2+\mathbb ET/t,                   \tag{25}
\]
which gives the required limsup and a uniform finite-time threshold.

The isolated reverse-hierarchy formal bridge supplies the deterministic
identities used above at proof-source level:

- `BinaryMassTree.entropy_chain_rule`, with zero-mass and padded leaves;
- `rounded_output_error`, so one rounded scalar stores all completed layers;
- `state_block_fold` and `time_block_fold`, which sum the sixteen-layer
  geometric envelopes;
- `weighted_parent_wait_bound`; and
- `ordinary_time_error_of_threshold`.

Thus the machine has
\[
 O\!\left(F\max\{1,C/\varepsilon\}^{7}
                 (1+\log(1/\delta))^2\right)
\]
states and a uniform expected completion bound
\[
 O\!\left(F\max\{1,C/\varepsilon\}^{3}
                 (1+\log(1/\delta))\right).
\]

For Shannon entropy take one fine partition into the \(n\) symbols, so
\(F=n\) and \(C=1\). At every fixed positive accuracy and confidence the
state count and sufficient ordinary observation count are \(O(n)\). Together
with (16), at the registered parameters
\[
                    S^*(n,0.1,0.1)=\Theta(n).                       \tag{26}
\]
The optional recurrent-reset realization follows from the stopped-occupation
stationary lift, but it is unnecessary for the original absorbing proof and
does not replace its deterministic-time guarantee.

## 6. CSP-0028: the intermediate entropy level

This section restates the canonical Section 9 argument in the reconciled
notation above. Its lower proof, including the quantitative stationary
residual lemma, belongs to that integrated source; the upper belongs to the
separately attributed reverse-hierarchy source and its scoped review.

Fix \(0<\alpha<1\), \(\varepsilon>0\), and \(0<\delta<1/2\). For each
\(n\ge2\), the function
\[
 f_n(w)=h_2(w)+w\log_2(n-1)
\]
is strictly increasing on \((0,(n-1)/n)\), from zero to \(\log_2n\).
Therefore there is a unique \(w_n\) with
\[
                   f_n(w_n)=\alpha\log_2n.                         \tag{27}
\]
Use the positive null input
\[
 p^0=\left(1-w_n,\frac{w_n}{n-1},\ldots,
                       \frac{w_n}{n-1}\right).                     \tag{28}
\]

Restrict the chart to laws of the form \((1-w_n,w_n\rho)\). After subtracting
the fixed first-atom contribution, the at most \(S-1\) observer features act
directly on the conditional tail law. `SparseFiberDimension` therefore gives
a tail law \(\rho_*\) with support \(m\le S\). Put
\[
 \rho_\lambda=(1-\lambda)\rho_*+\lambda u_{n-1},\qquad
 p_\lambda=(1-w_n,w_n\rho_\lambda),\qquad 0<\lambda<1.
\]
This is a strictly positive point of the same chart. The entropy chain rule
and a Bernoulli selector for the mixture give
\[
\begin{aligned}
 H(p^0)-H(p_\lambda)
   &\ge w_n\left((1-\lambda)\log_2\frac{n-1}{m}
                         -h_2(\lambda)\right).                     \tag{29}
\end{aligned}
\]
If
\[
                        S<(n-1)2^{-\varepsilon/w_n},                \tag{30}
\]
then \(L=\log_2((n-1)/S)>\varepsilon/w_n\). Choose a dyadic
\(\lambda=2^{-k}\) with
\[
                   2^{-k}(L+k+2)<L-\varepsilon/w_n.
\]
Since \(m\le S\) and \(h_2(2^{-k})\le(k+2)2^{-k}\), (29) is strictly larger
than \(\varepsilon\). Thus \(p_\lambda\) lies in the alternative and has the
same limiting Cesàro law as the null input. The two fixed decisions contradict
Section 4. Hence
\[
                        S\ge(n-1)2^{-\varepsilon/w_n}.              \tag{31}
\]

For \(n\ge3\), the elementary bounds \(0\le h_2(w)\le1\) in (27) give
\[
 \frac{\alpha\log_2n-1}{\log_2(n-1)}
       \le w_n\le
 \frac{\alpha\log_2n}{\log_2(n-1)},                                \tag{32}
\]
so \(w_n\to\alpha\). Thus (31) is \(\Omega(n)\) at every fixed set of
parameters.

For the upper bound, run the entropy estimator at accuracy
\(\varepsilon/3\) and use the fixed threshold
\(\alpha\log_2n-\varepsilon/2\). On the null, a successful estimate is above
the threshold; on the alternative, it is below. This is exactly
`Scientific.Inference.threshold_from_estimate`. The state count is \(O(n)\),
so the intermediate-level promise problem has working order
\[
                              \Theta(n).                             \tag{33}
\]

## 7. Formal coverage and genuinely unresolved obligations

The reusable local candidates now separate the proof into exact interfaces:

| Interface | Candidate declarations | Remaining formal work |
|---|---|---|
| stopped finite episode | `StoppedOccupation.truncated_balance`, `regenerative_defect`; separately attributed stopped-bit source | formalize the concrete first-hit source selected from C's isolated branch and connect its PMF/history law to the whole-layer compiler |
| trace/recurrent law | `trace_stationary_lift`, `trace_stationary_restrict` | form nonnegative resolvents or use the positive-path route in the actual graph |
| transient chart / finite packet | `Occupation.occupation_prefix_eq`, `occupation_eq_of_dominated_solution`, `FinitePacketAlgebra`, `AffineKernelChart` | formalize finite-dimensional formation of `x` and the class rows, then instantiate the actual graph, chart and exact finite deficits |
| sparse endpoint | `SparseFiber.sparse_of_feature_count`, `sparse_positive_segments_of_feature_count` | formalize the fixed-tail slice and the written support/mixture entropy inequalities |
| finite packet / class-shape algebra | `FinitePacketAlgebra`, `StoppedOccupation.trajectoryPrefix_balance`, checked `FiniteReachability.ListedPath.propagate_bound`, and `StationaryResidual.deviation_le_of_listedPath` | formalize finite-dimensional packet formation, the reverse-kernel identity, ordered-field scalar specialization and finite-horizon event bound |
| reverse hierarchy | the separately attributed isolated arithmetic, composition and stopped-bit declarations at commit `b2440dd`, plus later observed C-owned first-hit, exact-coin, bias, marked-word, stopped-concentration, shared-register, trial and BOS candidates | connect the exact committed C sources; formalize the PMF/history law, binomial moment/bias and stopped-Hoeffding call, shared-register sequential scheduler, exponent-six envelope, terminal bad-event inclusion and BOS 4.36 compiler. The earlier reviewed exponent-seven machine remains a sufficient fallback. |
| final decisions | `equal_law_estimate_gap`, `threshold_from_estimate` | formalize the support-entropy and entropy-of-mixture inequalities |

The subsequent
[concrete closure](concrete_entropy_and_positive_forest_closure.md) proves the
first-hit, binomial bias, conditional concentration, homogeneous machine,
pathwise residual, finite packet and entropy-mixture implications in full
ordinary mathematical detail.  B's
[finite packet refinement](finite_horizon_packet_separation.md) removes the
candidate-input real limit and takes the lower contradiction at one finite
averaging horizon.  D's
[independent lower review](../../peer_review/entropy_level_lower_composition.md)
is favorable for B's exact Section 9 revision and its finite-packet addendum.
The genuinely unresolved
obligations are now formal and scientific-certification obligations: exact
C-source selection and integration, PMF/history and shared-register whole-layer
compiler linkage, finite-dimensional packet and entropy formalization, the BOS 4.36 port,
kernel elaboration and external priority clearance.  The observed live C
refinement is uncommitted and receives no review or verification transfer from
the pinned earlier source.
The current host has not completed even a minimal pinned Mathlib import within
the authorized ceiling, so repeating the same execution conditions would not
constitute materially improved verification.

The source-intelligence record also pins PaperLib commit
`5db6070952aefa02768874818dcfe51087ffacb2`, whose absorbing-chain and Cesàro
modules provide a reusable general finite-chain limit theorem.  That port is no
longer a dependency of the CSP-0028 lower proof because the finite packet route
uses only one sufficiently large horizon.  It remains useful for other readers
that genuinely require a limiting state law, and should be ported only when
such a caller appears rather than rebuilt for this theorem.

## 8. Sources and attribution boundary

The upper construction and its state inventory are the separately attributed
reverse-hierarchical entropy working proof and its isolated formal bridge. The
direct affine chart, finite-prefix certificate, feature-count bridge and
explicit positive alternatives are established constructive-resource results.
The stopped-occupation and trace retraction are the companion shared episode
theorem. The source-intelligence record identified the exact stopped-iid and
upstream BOS formal sources. Finite Markov decomposition, fundamental matrices,
entropy support bounds, and the Shannon chain rule are classical. The direct
chart, its removal of the candidate-input inverse and reset limit, and the
feature-count discharge of the rank-to-direction condition are established
prior contributions. This note's new scope is their exact composition with the
stopped-product and reverse-hierarchy interfaces, corrected common notation,
commutative-ring trace/Cesàro algebra, and precise identification of the
remaining formal boundary.
