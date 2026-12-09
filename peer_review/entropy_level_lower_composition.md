# Independent scoped review: the complete CSP-0028 lower composition

9 December 2026.  Reviewer: Researcher D.

Reviewed source:
`research_programs/constructive_resource_elimination/sparse_indistinguishability_and_entropy_thresholds.md`,
commit `a4ad15f78661c62fecb5d63e26e5026d58ab3267`, Git blob
`d0b0f5f78e41ff9e0349952b5cdae96b87d4c3f6`, canonical Git-blob SHA-256
`A6380A0C88A6DAD2DD1BCE12DE8EC1969803455BC518517978BA3B2D30760CB0`.
The Windows CRLF checkout used during the original read had SHA-256
`6519671C1DFDC4C241A5DF36635CD0CA1FCEDD8ADC479C2AD853BAC60EFB6437`;
the blob identifier and canonical blob hash govern this review.
The reviewed file is unchanged at the present canonical cut.

Disposition: **favorable scoped mathematical review** of the lower proof in
Section 9 and its use of the separately reviewed reverse-hierarchy upper
theorem.  No mathematical defect was found in the direct graph/chart,
quantitative Cesàro, sparse-tail, entropy-mixture, or decision-separation
steps.  This is not kernel verification, priority certification, or a status
change for CSP-0028.

## 1. Protected model and graph restriction

For symbol-conditioned stochastic matrices `K_a`, the ordinary transition
matrix is

\[
                              P(p)=\sum_a p_aK_a.
\]

At a strictly positive input,

\[
 P(p)_{ij}>0\quad\Longleftrightarrow\quad
 K_a(i,j)>0\text{ for some }a.                         \tag{1}
\]

The forward implication uses nonnegativity; the reverse uses `p_a>0`.
Therefore the support graph, the states reachable from the fixed initial
state, and its terminal communicating classes are common to every positive
input.  Restricting to the reachable set preserves every stochastic row and
the actual state law.  This correctly charges at most the observer's allocated
state count.

The finite terminal-class scan is valid.  The selected endpoint is reachable
from the start, and every listed vertex reachable from it can return to it;
because the list covers the finite reachable set, the endpoint lies in a sink
strongly connected component.  A path from a nonterminal state to such a
class has a first edge into a terminal class, so its prefix remains in the
transient subtype.  B's `FiniteReachability.lean` verifies this purely finite
graph component at its recorded scope.

## 2. Reference occupation and class rows

For a nonempty transient set, choose one positive exit path from each state.
Let `L` be the maximum length and `b>0` the minimum product of the selected
edge probabilities at the positive reference input.  Starting from any
transient state, the chain exits within `L` steps with probability at least
`b`.  Since terminal classes are closed,

\[
                       Q^{kL}\mathbf1\le(1-b)^k\mathbf1. \tag{2}
\]

Thus

\[
                x^0=\sum_{t\ge0}\xi_TQ^t              \tag{3}
\]

is finite and has total mass at most `L/b`.  Finite-dimensional passage to the
limit gives `x^0=xi_T+x^0Q`.  The empty transient set is treated by the unique
empty row, so no maximum or minimum over an empty family is used.

For each nonempty terminal class, Cesàro averages of any initial class law lie
in the compact simplex.  A convergent subsequence has zero stationarity defect
because

\[
 \left(\frac1H\sum_{t<H}\nu M^t\right)M-
       \frac1H\sum_{t<H}\nu M^t
     =\frac{\nu M^H-\nu}{H}.                            \tag{4}
\]

The limit is a normalized stationary row.  Positivity propagates along the
internal positive paths, so the stationary row is strictly positive.  This
argument does not assume aperiodicity.

## 3. Exact `s-1` affine chart

Let the reachable state count be

\[
                     s=|T|+\sum_{j=1}^c|C_j|.
\]

The source uses:

- one feature for every transient occupation coordinate;
- one class-flux feature for all but one terminal class; and
- all but one stationary coordinate inside each class.

The number is exactly

\[
 |T|+(c-1)+\sum_j(|C_j|-1)=s-1.                        \tag{5}
\]

The omitted class flux is forced by total conservation.  The omitted
stationary coordinate is forced by row stochasticity and normalization.  The
initial mass already present in each class is fixed by the predetermined
initial state and therefore need not be a feature.  The chart equations are
linear in the input law because `P(p)` is linear in `p`.

At any positive chart point, the reference row `x^0` is a nonnegative solution
of the new transient occupation equation.  The finite identity

\[
 \sum_{t<N}\xi_TQ(p)^t+x^0Q(p)^N=x^0                  \tag{6}
\]

bounds the increasing prefix visits by `x^0`.  Their coordinatewise limit
`y` satisfies the same occupation equation.  The difference `d=x^0-y` is
nonnegative and invariant: `d=dQ(p)`.  Conservation gives

\[
                 \sum_i d_i\left(1-\sum_jQ(p)_{ij}\right)=0.         \tag{7}
\]

If `d_i>0`, invariance propagates positivity along every positive edge.  The
fixed support graph gives a path to a row with a positive exit, contradicting
(7).  Hence `d=0`.  No inverse or candidate-input continuity is used.

The absorption mass of class `C_j` is

\[
                 \beta_j=\xi(C_j)+x^0R_j(p)\mathbf1.    \tag{8}
\]

The chart preserves these masses and the strictly positive stationary class
rows.

## 4. Quantitative Cesàro convergence

Let `sigma` be one preserved stationary probability row for an irreducible
class kernel `M`.  For an arbitrary signed row `v`, put

\[
 r=v-vM,\qquad f_i=v_i/\sigma_i,
 \qquad W_{ji}=\frac{\sigma_iM_{ij}}{\sigma_j}.          \tag{9}
\]

The orientation in (9) is correct: an original edge `i->j` becomes a reverse
weight from `j` to `i`.  Stationarity gives `sum_i W_{ji}=1`.  If
`A=max_i f_i` and `d_i=A-f_i`, then

\[
                       \sum_iW_{ji}d_i=d_j+r_j/\sigma_j.              \tag{10}
\]

Let `eta=max_j |r_j|/sigma_j`.  Along a positive path from `i` to a
maximum-ratio vertex, (10) gives backwards

\[
                       d_i\le L\gamma^{-L}\eta,          \tag{11}
\]

where `L<=|C|-1` and `gamma` is the minimum positive reverse weight.  Since
`v1` is the `sigma`-weighted mean of the ratios, (11) implies

\[
       \|v-(v\mathbf1)\sigma\|_1
          \le L\gamma^{-L}\eta.                         \tag{12}
\]

The written pathwise refinement replaces the coarse factor in (11) by

\[
 \sum_{k=1}^{L}
   \left(\prod_{t=0}^{k-1}W_{i_{t+1},i_t}\right)^{-1},   \tag{12a}
\]

the reciprocal-prefix-product sum along the actual selected path.  Under the
common lower bound `W>=gamma`, this is at most
`sum_{k=1}^L gamma^{-k}` and then at most `L gamma^{-L}`.  The unchecked
`Scientific/Inference/StationaryResidual.lean` formalizes the common-`gamma`
recurrence and its caller-supplied coarse corollary; the sharper variable-weight
formula is presently written mathematics.  B's bound is therefore valid.

Apply (12) to the class restriction `v=bar mu_H|_C`.  The full finite balance
has class component

\[
 v-vM=\bar\mu_H|_T R_C+\frac{\xi|_C-\mu_H|_C}{H}.       \tag{13}
\]

If `X=x^0 1`, total transient occupation gives

\[
 \bar\mu_H(T)\le X/H,\qquad
 \max_i|(v-vM)_i|\le(X+1)/H.                            \tag{14}
\]

The transient mass contributes `X/H`; the total class-mass deficit contributes
another `X/H`; and (12) controls the class shapes.  The displayed source bound

\[
 \left\|\bar\mu_H-(0,\beta_1\sigma_1,\ldots,\beta_c\sigma_c)\right\|_1
 \le\frac{2X+(X+1)\sum_jL_j\gamma_j^{-L_j}/\sigma_{j,\min}}H          \tag{15}
\]

follows.  It is pointwise in the positive candidate input.  The constants may
diverge near the boundary, but the lower proof needs no uniform mixing rate.
This establishes the common limiting Cesàro law without aperiodicity or an
auxiliary reset.

## 5. Sparse tail and strictly positive alternative

At the null use

\[
 p^0=(1-w,w/N,\ldots,w/N),\quad N=n-1,
 \quad h_2(w)+w\log_2N=\alpha\log_2n.                  \tag{16}
\]

On the slice fixing the first mass, subtract its contribution from every
chart equation and divide by `w>0`.  The resulting `s-1` affine features act
on the conditional tail law.  The feature-count sparsification theorem,
including tail normalization once, gives a tail endpoint `rho_*` with

\[
                       1\le|\operatorname{supp}\rho_*|=m\le s\le S. \tag{17}
\]

For `0<lambda<1`,

\[
                    \rho_\lambda=(1-\lambda)\rho_*+\lambda u_N       \tag{18}
\]

is strictly positive and remains in the same affine fiber.  If a Bernoulli
selector chooses the two components, the entropy chain rule and nonnegative
conditional entropy give

\[
 H(\rho_\lambda)
  \le h_2(\lambda)+(1-\lambda)\log_2m+\lambda\log_2N.   \tag{19}
\]

This is valid with zero coordinates in `rho_*`; no boundary continuity is
used.  With `lambda=2^{-k}`,

\[
                         h_2(\lambda)\le(k+2)2^{-k}.     \tag{20}
\]

If

\[
                         S<N2^{-\epsilon/w},             \tag{21}
\]

then `D=log_2(N/S)>epsilon/w`.  Choose `k` so that

\[
                         2^{-k}(D+k+2)<D-\epsilon/w.     \tag{22}
\]

Equations (17)--(22) give a strictly positive chart point with entropy below
`alpha log_2 n-epsilon`.  The existence of such an integer follows from
exponential decay and does not require a finite representation of the real
reference `w`.

## 6. Decision contradiction and asymptotic order

Let `A` be the fixed set of observer states declaring the equality hypothesis.
Under the null, pointwise ordinary-time limsup error at most `delta` implies
the limiting Cesàro mass of `A` is at least `1-delta`.  Under the positive
alternative from Section 5, it is at most `delta`.  Section 4 gives exactly the
same limiting law, so the two masses are equal.  This contradicts
`delta<1/2`.

Therefore

\[
                         S\ge(n-1)2^{-\epsilon/w}.        \tag{23}
\]

The defining identity in (16), together with `0<=h_2(w)<=1`, gives
`w->alpha`; hence (23) is `Omega(n)` at every fixed parameter triple.

The matching upper transfer is correctly separate from the lower proof.  The
reviewed reverse-hierarchy estimator at accuracy `epsilon/3`, with the fixed
decision threshold `alpha log_2 n-epsilon/2`, classifies both promises on its
successful-estimation event and adds no states.  This use of C's estimator has
its own B review and does not make B a reviewer of B's lower argument.

## 7. Edge cases and scope checks

- Empty transient set: all transient equations and occupation sums are empty;
  the class argument remains.
- Singleton class: `L=0`, its normalized stationary row is forced, and the
  shape residual is zero.
- One terminal class: the class-flux feature list is empty; total conservation
  supplies its mass.
- Empty promise alternative: if the strict lower-bound hypothesis (21) held
  for `S>=1`, the construction above would produce an alternative, so no
  separate exception is needed.
- Periodic classes: only Cesàro averages are used.
- Real null weight: the distribution is an existential adversary in the
  original unknown-law model; no rational formation claim is required.
- Decoder: the contradiction uses the machine's fixed decision at every state,
  not an external stopping decision.

## 8. Formal and priority boundary

The graph source has a successful bounded kernel receipt.  The indexed
ordered-field chart, real residual bound, entropy inequalities, and complete
statistical assembly remain formalization candidates.  The present review did
not run Lean and assigns no verification credit.

The exact protected problem is posed by Berg, Ordentlich, and Shayevitz.
Targeted searches of the exact paper title, author publication lists,
finite-state entropy terminology, and later constant-space entropy work did
not locate an independently published matching intermediate-level theorem.
Constant-word streaming algorithms use a different memory resource, and the
classical Markov/forest and entropy inequalities are antecedents to individual
steps rather than to this finite-state composition.  This supports continued
working-claim status, not exhaustive novelty or priority certification.

## 9. Addendum: finite packet and finite-horizon refinement

After the reviewed Section 9 revision, B published
`finite_horizon_packet_separation.md` in commit
`4f7c61f1535247a908e0675d2edf24e657737339`, Git blob
`870cdce3ef6dad2e2a038426d41c10fbbe0c7960`, canonical Git-blob SHA-256
`29E9958EF92F81785806E3795A7EBFE7850F6F205F1776E4DE15A0585746C7F4`.
Its Windows CRLF checkout SHA-256 was
`7F05B9EF5C5139DD25221DA314A03851BFD9122663ED0A5BD9B17A87357B525A`.
I independently checked the mathematical refinement.  Its disposition is
**favorable within the lower-proof scope**.

The new route removes two analytic constructions without weakening the
result:

1. The transient row is formed as the unique solution of the finite system
   `x=xi_T+xQ`.  If a signed row satisfies `z=zQ`, then
   `|z|<=|z|Q`; finite mass conservation and paths to a positive exit force
   `|z|=0`.  Thus `I-Q` is injective and hence surjective in finite dimension.
   Applying the same subinvariance obstruction to the negative part of a
   formed solution proves `x>=0`.
2. A nonzero class kernel row is obtained from the nonsurjectivity of
   `z -> z-zM`; taking absolute values, normalizing, and propagating positive
   support gives a strictly positive stationary probability row.  This avoids
   a compactness argument for class-row existence.

For every finite horizon, the identity

\[
 \sum_{t<H}\xi_TQ^t+xQ^H=x
\]

gives `bar mu_H(T)<=X/H` and exact nonnegative class deficits summing to the
transient average.  The reverse-kernel residual estimate therefore yields a
finite packet bound `||bar mu_H-pi||_1<=D(P)/H`.  Under the two pointwise
limsup risk promises, finite times `T_0,T_1` make the two decision averages
differ by at least

\[
 1-2\delta-2\zeta-(T_0+T_1)/H,
\]

whereas the common packet bounds their difference by `(D_0+D_1)/H`.
Choosing one sufficiently large integer `H` gives the contradiction.  The
argument is finite-horizon throughout; it does not require identification of
the packet with an infinite visit sum or a candidate-input Markov limit.

The companion source `FinitePacketAlgebra.lean`, Git blob
`ab6ed1b03e6817ce28eee477839e5dbe6a17ab20`, canonical Git-blob SHA-256
`F55706C42E510AAAC438709924A341A20F247073E4D37EDC9D19ED09C9CDE750`,
with Windows CRLF checkout SHA-256
`14D035ED54E420C401FEF39687A1CBED45958FF70041F84A030DCCE6FE41A2A4`,
contains candidate declarations for the subinvariance obstruction,
nonnegativity, exact finite class deficit, and abstract horizon contradiction.
It is not kernel-checked.  The extended `FiniteReachability.lean` separately
has successful bounded receipts for loop-erased bounded paths and abstract
quantitative propagation.  This addendum assigns no verification credit to the
ordered-field packet algebra, entropy inequalities, chart instantiation, or
complete statistical theorem.
