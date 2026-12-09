# Principal entropy transition theorem and realizability constraints

9 December 2026. **WORKING_PROOF / PARAMETERIZED_INTERFACE**.

This D-scoped note advances the finite-state entropy package at
`ba1b4ac4a557adb5794f7610fda4d10c51f548f7`. It does not import, copy, or
select C's uncommitted source tree. It supplies (i) a complete mathematical
composition theorem with the constants used by the reverse hierarchy, (ii) a
subprobability version of the parent-mixture bias lemma needed for general
nested partitions, (iii) a finite-dimensional packet-formation proof for
CSP-0028, and (iv) a combinatorial restriction on realizable forest-polynomial
supports for CSP-0033. None of these written arguments is represented as a
whole-machine Lean check.

## 1. The parameterized reverse-hierarchy principal theorem

Let a finite collection of disjoint layer-parent events at layer `r` have
cardinality at most `P_r`. For each active parent `U`, write

\[
w_U=p(U),\qquad q_U=p(U_1)/p(U)\quad(w_U>0),
\]

and define the contribution to be zero when `w_U=0`. The layer target is

\[
z_r=\sum_U w_U h_2(q_U)\in[0,1].
\]

For one fixed pair and layer, the first observation selects a parent or
produces an immediate zero bit. If `U` is selected, subsequent observations
outside `U` are rejected; the first `m_r` accepted observations provide a
binomial count `K_U`. The final output coin has success probability
`h_2(K_U/m_r)`. For a signed sum, the pair tag is sampled independently first,
and the fixed-pair construction is then used. The terminal transition applies
the coin and returns directly to the next selection state; the coin outcome is
not a persistent state.

Conditional on the selected parent `U`, the exact first-hit history probability
for `g` rejected observations followed by accepted child `U_b` is

\[
\Pr\{G=g,\,B=b\mid U\}=(1-w_U)^g p(U_b),\qquad g\ge0.
\tag{0}
\]

Summing over `g` gives `p(U_b)/w_U`. Repeating the factorization after each
acceptance proves that every finite accepted child word has the iid Bernoulli
law with parameter `q_U`. The selecting observation has distribution
`Pr{U}=p(U)` because the parent sets are disjoint; with a signed pair tag `j`,
`Pr{j,U}=(|c_j|/C)p(U)`. This is the exact selected-parent distribution, not
an approximation based on uniform parent selection.

**Subprobability parent-mixture lemma.** If `e_r` is the output-bit mean, then

\[
0\le z_r-e_r\le {1\over m_r\ln2}\sum_Uw_U
\le {1\over m_r\ln2}.
\tag{1}
\]

For each positive-mass parent, the accepted observations are iid Bernoulli
with parameter `q_U`. The endpoint-safe binomial plug-in inequality gives
`0 ≤ h_2(q_U)-E h_2(K_U/m_r) ≤ 1/(m_r ln 2)`. Multiply by `w_U` and sum.
The disjointness of the parents gives `Σ_U w_U≤1`; zero-mass parents contribute
zero. This is strictly more general than the probability-mixture version
requiring `Σ_Uw_U=1`. For a signed pair `j`, choose it with probability
`|c_j|/C`, complement the output for negative `c_j`, and output zero outside
its active parents. The mixture weights sum to one, so the signed mixture
satisfies the absolute bias bound
`|z_r-e_r|≤1/(m_r ln 2)`, with `z_r=(G_r+C_-)/C` and
`C=Σ_j|c_j|`. The one-sided sign in (1) is asserted only for an unsigned
fixed-pair trial; complementing a negative pair reverses that sign.

The current C candidate `EntropyTrialMean.parentEntropyTarget_sub_trialMean`
uses `Σ_Uw_U=1`. That is valid for a complete padded partition (in particular
the single-alphabet Shannon hierarchy), but it does not by itself discharge
the variable-height nested-partition case in which inactive coarse cells have
no parent at a given layer. The exact repair is either (a) replace equality by
`Σ_Uw_U≤1` in the lemma above, or (b) adjoin a null-parent atom of mass
`1-Σ_Uw_U` with target and output identically zero. The former is the smaller
formal interface.

**Stopping and return.** Conditional on selecting `U`, the number of rejected
symbols before one acceptance is geometric with mean `(1-w_U)/w_U`; the
waiting time to collect `m_r` accepted observations has mean `m_r/w_U`.
Weighted over selection, the expected duration is

\[
1+\sum_{U:w_U>0}w_U{m_r\over w_U}
=1+m_r\#\{U:w_U>0\}\le1+m_rP_r.
\tag{2}
\]

This calculation is for one fixed pair; for a signed pair mixture, average
these bounds with weights `|c_j|/C`. Since each pair's active parent count is
at most the total allocation `P_r`, the same `1+m_rP_r` bound holds. This
cancellation, not a uniform conditional waiting bound, handles rare parents.
Since the selected parent has positive mass almost surely, every finite
collection of required acceptances occurs almost surely. At the final
accepted observation, the exact coin is applied in the same transition that
updates the shared register. The resulting state is exactly the selection
phase with incremented trial counter and updated register, or the next layer's
selection phase with its new register. No parent, accepted-count, or coin
state survives the transition.

For a complete layer with `N_r` trials, choose

\[
\alpha_r=\alpha_0 2^{-\lfloor r/16\rfloor},\quad
\ell=\lceil\log_2(1/\delta)\rceil,\quad
m_r=4/\alpha_r,\quad
N_r=2\alpha_r^{-2}(\ell+r+3),\quad
\beta_r=\delta2^{-r-2}.
\tag{3}
\]

Equation (1) gives bias at most `α_r/2`. The layer outputs are independent
Bernoulli variables of common mean `e_r` after each stopped trial; the
stopped-iid property supplies freshness after the complete prior history.
Hoeffding therefore gives

\[
\Pr\{|\widehat z_r-z_r|>\alpha_r\}
\le2\exp(-N_r\alpha_r^2/2)
\le\delta2^{-r-2}.
\tag{4}
\]

The union of layer failures has probability at most
`Σ_{r≥0}δ2^{-r-2}=δ/2`.

Let `a_r` be the incoming accumulator on the previous layer's grid
`α_{r-1}` (with `a_0=0`), and `s_r` the number of successes in the completed
trials. The trial count `N_r` is divisible by the previous grid denominator,
so the incoming value is represented exactly. Store only

\[
A_r=N_ra_r+s_r.
\]

After the final bit, `A_r=N_r(a_r+\widehat z_r)`. The next grid conversion is

\[
a_{r+1}=\alpha_r\left\lfloor {A_r\over N_r\alpha_r}\right\rfloor,
\tag{5}
\]

so its downward error is strictly less than `α_r`. The output is rounded once
more to the fixed `α_0` grid. On the simultaneous good event,

\[
\left|a_{out}-\sum_{r<R}z_r\right|
\le2\sum_{r<R}\alpha_r+\alpha_0
\le65\alpha_0,
\tag{6}
\]

because `Σ_{r≥0}α_r=16α_0Σ_{k≥0}2^{-k}=32α_0`. Choose dyadic `α_0` with
`u/256<α_0≤u/128`, where `u=min(1,ε/C)`. Then `65Cα_0<ε`.

**Finite-state inventory.** Let `R` be the number of layers and assume the
geometric parent bound `P_r≤F2^{-r}` and `R≤F`. The literal layer allocation
is

\[
S_r\le N_r((r+1)N_r+1)
\left(1+P_r{m_r(m_r+1)\over2}\right).
\tag{7}
\]

The factors are, respectively, trial index, shared-register values, and the
selection/collection phase with its triangular child-count states. The
absorbing decoder grid is separate and has at most `1+F/α_0` states. Using
`m_r=4/α_r`, `N_r=2α_r^{-2}(ℓ+r+3)`,
`(r+1)N_r+1≤2(r+1)N_r`, and
`1+P_rm_r(m_r+1)/2≤11P_rα_r^{-2}`, gives

\[
S_r\le88P_r(r+1)\alpha_r^{-6}(\ell+r+3)^2.
\tag{8}
\]

Consequently

\[
S\le88F\alpha_0^{-6}(\ell+3)^2
\cdot\sum_{r\ge0}(r+1)^3 2^{-r+6\lfloor r/16\rfloor}
+1+F/\alpha_0.
\tag{9}
\]

Writing `r=16k+j`, `0≤j<16`, bounds the series by
`2·16^3 Σ_{k≥0}2^{-7k}<16384`. Thus an explicit bound is
`88·16384 F α_0^{-6}(ℓ+3)^2+1+F/α_0`.
For the displayed constant, write `r=16k+j`; then
`(r+1)^3≤16^3(k+1)^3≤16^3·8^k`, and summing `2^{-j}` over the block gives
the factor `2·16^3 Σ_k2^{-7k}<16384`.

**Expected time and ordinary time.** Equation (2) gives

\[
E_pT\le\sum_{r<R}N_r(1+m_rP_r)
\le640F\alpha_0^{-3}(\ell+3)=:T_*,
\tag{10}
\]

uniformly over all input laws, including zero-mass parents. The terminal bad
event has probability at most `δ/2`. At deterministic time `t`, bad output is
contained in the terminal bad event or `{T>t}`. Markov's inequality yields

\[
\Pr_p\{\text{bad at }t\}\le\delta/2+T_*/t\le\delta
\quad(t\ge2T_*/\delta).
\tag{11}
\]

For (10), `1+m_rP_r≤5P_r/α_r`, so each summand is at most
`10P_r α_r^{-3}(ℓ+r+3)`. With `P_r≤F2^{-r}` and
`ℓ+r+3≤(ℓ+3)(r+1)`, the remaining series is
`Σ_r(r+1)2^{-r+3⌊r/16⌋}`. Writing `r=16k+j` bounds its `k`th block by
`32(k+1)2^{-13k}`; the total is less than `64`, giving the stated constant
`640`.

This is the required ordinary-time BOS guarantee, not merely a guarantee at
trial boundaries.

**Principal theorem (parameterized form).** Under the explicit hypotheses:
(i) a finite complete reverse binary decomposition with `R≥1`, `P_r≥1`,
`P_r≤F2^{-r}` and `R≤F`; (ii) the stopped first-hit accepted-word law for each positive selected
parent; (iii) a fresh iid future after every finite stopping time; (iv) the
endpoint-safe plug-in bias inequality; (v) exact fixed transition coins;
(vi) the reverse-layer target identity `Σ_{r<R} z_r=H(p)` (or the corresponding
declared entropy functional); (vii) the exact register update (5) with the
divisibility needed to represent it in the next `Fin` allocation; and (viii) a
one-symbol transition compiler whose actual states are exactly those counted
in (7) plus the output grid,
there exists a predetermined-initial-state, homogeneous, one-observation
finite-state estimator satisfying the original ordinary-time risk contract,
with state bound (9) and expected absorption time (10). The proof is the
composition (1)--(11). It is parameterized in the finite transition system and
does not assume a particular external BOS implementation version.

The theorem is mathematically complete conditional on (i)--(viii). The current
owner source set supplies source candidates for each interface, but no
committed C revision yet supplies the complete `ReverseHierarchyPrincipalTheorem`
or a single compatible BOS/Mathlib package check. Therefore this is not a
kernel-verified CSP-0008 resolution.

The exact C source candidates for the layer identity are
`ReverseLayerBlocks.lean` (SHA-256
`6C7542DB33B89277DB25844FD8D525EA34E47C5ABCB2B90BD3DF2A3128AF0FB4`) and
`PaddedEntropyLaw.lean` (SHA-256
`D4E6CB06A2AE77D931A330CF3A79D339BFA87010BADF765F401A6B58C0568A70`).
`PaddedLayerTrial.lean` (SHA-256
`F7D3FBE35B24CBFAFFDCE182218C4F3B494B005EE3B251A8CBD786EAFBD7C90C`)
supplies the actual padded parent/child probabilities and trial specification.
These are source pins from the observed C working-tree cut, not committed
kernel receipts. The exact Fintype state count remains an unchecked candidate
at SHA `7921171F82F0E45989E48C63D7264FC793FD7DF7882BC91A41B3B8B4AA5F5EB8`.

## 2. CSP-0028: finite-dimensional reference-packet formation

Let `K` be a linearly ordered field, `Q≥0` a finite substochastic transient
matrix, and `ℓ=1-Q1≥0`. Assume every transient state has a positive `Q` path to
a state with positive exit. If `d≥0` and `d≤dQ`, then

\[
d1\le dQ1=d1-d\ell\le d1.
\]

All inequalities are equalities. Thus `d=dQ` and `dℓ=0`. If `d_i>0`,
nonnegativity propagates positivity along every positive edge; the path
hypothesis reaches a positive exit, contradicting `dℓ=0`. Hence `d=0`.

For any signed row `z=zQ`, `|z|≤|z|Q`, so the same result gives `z=0`.
Therefore the finite-dimensional endomorphism

\[
L_T:K^T\to K^T,\qquad x\mapsto x-xQ
\]

is injective and hence surjective. There is a unique `x` solving
`x=ξ_T+xQ`. If `x` had a negative coordinate, set `d_i=max(0,-x_i)`.
The equation and `ξ_T≥0` imply `d≤dQ`; the preceding lemma gives `d=0`, so
`x≥0`. This is a finite-dimensional argument over the selected field; no
Neumann series, completeness, Archimedean property, compactness or candidate
matrix inverse is needed.

For each nonempty closed irreducible stochastic class `M`, the map
`L_C(z)=z-zM` has image in the sum-zero hyperplane. The hyperplane is proper,
since a coordinate unit row has sum one. Finite-dimensional rank-nullity
therefore gives a nonzero `z` in `ker L_C`. From `z=zM` and `M≥0`,
`|z|≤|z|M`; stochasticity forces equality coordinatewise. Normalize `|z|`
by its positive total mass to obtain a stationary probability row `σ`. Its
support is nonempty and closed under every positive edge; irreducibility makes
every coordinate strictly positive. Uniqueness follows from the pathwise
stationary-residual theorem.

The reference packet is then formed by finite operations:

\[
\beta_j=\xi(C_j)+xR_j1,\qquad
\pi=(0,\beta_1\sigma_1,\ldots,\beta_c\sigma_c).
\]

The occupation equation and row stochasticity give `Σ_j β_j=1`. Let
`μ_t=ξP^t`, `\bar μ_H=H^{-1}Σ_{t<H}μ_t`, and
`v_H=Σ_{t<H}ξ_TQ^t`. The exact finite identity
`v_H+xQ^H=x` gives `v_H≤x`, hence the transient mass of `\bar μ_H` is at most
`X/H`. The finite class-mass deficits
`β_j-\bar μ_H(C_j)` are nonnegative and sum exactly to that transient mass.
Let `σ_{j,min}` be the smallest coordinate of `σ_j`, and `κ_j` a common
upper bound on the pathwise reverse-kernel residual amplification within
class `j` (as defined by the path residual theorem in the preceding D closure).
The reverse-kernel identity and positive-path residual estimate bound each
class shape by `κ_j(X+1)/(H σ_{j,min})`; hence

\[
\|\bar μ_H-\pi\|_1\le
{2X+(X+1)\sum_j κ_j/σ_{j,min}\over H}.
\tag{12}
\]

This is a finite-horizon packet estimate. It is the required quantitative
input to the already written one-horizon event contradiction. Formal closure
now has a reusable candidate interface in
`Scientific/Inference/FinitePacketFormation.lean`: a finite-dimensional map
whose image lies in a proper subspace has nontrivial kernel, and a
mass-preserving endomorphism therefore has a nonzero fixed vector. This source
is Mathlib-dependent and unchecked. Formal closure still requires the exact
`I-Q` injectivity instance, the absolute-value positivity and normalization
steps, the actual BOS block/chart instantiation, ordered-field residual
specialization, entropy inequalities and event linkage; no Mathlib kernel
receipt is claimed here.

**Finite-horizon event contradiction.** Let `A` be the fixed set of states
declaring the null promise. Choose `ζ=(1-2δ)/4>0`. The pointwise ordinary-time
limsup risk bounds give finite burn-in times `T_0,T_1` such that, for all
`t≥T_i`, the null/alternative error probability is at most `δ+ζ`.
Consequently, for every `H`,

\[
\bar μ_H^0(A)\ge1-\delta-\zeta-T_0/H,
\qquad
\bar μ_H^1(A)\le\delta+\zeta+T_1/H.
\tag{13}
\]

Both inputs have the same finite packet `π`, so (12) also gives

\[
|\bar μ_H^0(A)-\bar μ_H^1(A)|
\le(D_0+D_1)/H.
\tag{14}
\]

Combining (13)--(14) forces
`1-2δ-2ζ ≤ (T_0+T_1+D_0+D_1)/H`. Since
`1-2δ-2ζ=(1-2δ)/2>0`, any integer

\[
H>{2(T_0+T_1+D_0+D_1)\over1-2\delta}
\tag{15}
\]

is a contradiction. This uses one finite horizon and the original pointwise
limsup promise; it does not exchange a supremum and a limit or assume uniform
mixing near the sparse endpoint.

## 3. CSP-0033: realizable maximum-forest supports

The positive-forest representation has more structure than arbitrary
nonnegative homogeneous polynomials. Write each symbol-conditioned transition
entry as `P_a(i,j)=c_{ij,a}`, with `c_{ij,a}≥0` and
`Σ_j c_{ij,a}=1` for every source state `i` and symbol `a`. Then

\[
P(p)_{ij}=\sum_a c_{ij,a}p_a.
\]

For a fixed maximum in-forest `F`, its weight expands as

\[
\prod_{(i,j)\in F}\left(\sum_a c_{ij,a}p_a\right)
=\sum_{\phi:F\to[n]}
\left(\prod_{e\in F}c_{e,\phi(e)}\right)
\prod_a p_a^{|\phi^{-1}(a)|}.
\tag{16}
\]

Thus a monomial exponent vector is the symbol-count vector of a labeling of
the edges of an actual maximum in-forest. Its support is not arbitrary: it is
the union, over maximum in-forests, of the edge-labeling supports, with each
edge's allowed symbol set
`A_e={a:c_{e,a}>0}`. Equivalently, its Newton support is the convex hull of
vectors `Σ_{e∈F} e_{φ(e)}` over feasible forests and labelings. The numerator
uses only those forests whose initial-state tree is rooted in the decision set;
the denominator uses all maximum forests. Coefficients are products of the
same transition-row parameters, and the row stochastic constraints couple
different outgoing edges. This supplies three extra realization constraints:

1. **branching support:** each monomial is an edge-labeling of a maximum
   directed forest with exactly `s-c` edges;
2. **edge locality:** the label on an edge belongs to its fixed set `A_e`;
3. **row coupling:** coefficients on outgoing edges from a state sum to one
   separately for each input symbol.

For two reachable states in one terminal class, every maximum forest has one
edge, so `D(p)=w_{12}(p)+w_{21}(p)` and a nonconstant decision probability is
one of `w_{12}/D` or `w_{21}/D`, where each `w_{ij}` is a nonnegative linear
form with coefficients inherited from one transition row. This is a concrete
low-state counterexample to treating arbitrary degree-`d` positive polynomial
quotients as the realizable class: the abstract degree-`d` separator is not
available at `s=2` unless its numerator and complement are linear.

The next unrestricted lower-bound route is therefore a constrained support
problem on maximum branching forests, not a polynomial-degree argument. A
candidate theorem must quantify how a TV perturbation changes the root-marked
forest labeling distribution under the row-coupling constraints. The strongest
falsifier is a family of row-stochastic transition arrays whose forest supports
approximate the abstract separator despite these constraints. No stronger
unrestricted asymptotic lower bound is claimed yet.

## 4. Exact source and verification boundary

C's relevant working tree is currently uncommitted at branch head
`b2440dd7f07dfc59755724841416f3a0921d41a3`; the exact source hashes frozen in
the preceding D closure remain the source pins. In particular, the candidate
`ReverseHierarchyStateCount.lean` is not kernel-checked, and no
`ReverseHierarchyPrincipalTheorem.lean` exists in the observed C source list.
The C-owned Lean-4.36 BOS compiler and risk bridge cannot be treated as
compatible with the repository's Lean-4.33.1/Mathlib-0df444 package without an
actual compatible import/replay.

Kernel-checked interfaces reused, without reattribution:

- B's `FiniteReachability.Path.exists_bounded_list`,
  `ListedPath.propagate_bound`, and `uniform_propagation_to_target` at the
  exact B receipt hash;
- D's four `SharedRegisterInvariant` declarations at SHA
  `A06E551634CA005BA4F1147156108AF2D9A6DBC22812ADD34AB450A97A15052A`;
- D's three finite dyadic risk-allocation declarations at SHA
  `03B427D7760FA1F502C5E7940DD881FB4E6C8D5723F36B66534F551148DD6AC7`;
- C's generic one-trial operational declarations and shared-layer register
  identities at their separate recorded hashes.

B's `FiniteReachability.lean` is reused at its exact checked source SHA
`F90C45744D630845764FBFAE2D9ED63FE1287CE903B5D64F275F480BEF939CF5` for
`ListedPath.propagate_bound` and `uniform_propagation_to_target`; no new path
search or propagation theorem is introduced here.

Unchecked: the actual C transition/PMF bridge, selected-parent stopped law,
target identity, exact Fintype state count, concrete accumulator reachability,
full layer-risk composition, state/time summations in Lean, BOS compiler and
principal theorem; CSP-0028's finite-dimensional Mathlib instance, reverse
kernel, entropy and event linkage; and CSP-0033's forest expansion formalization.

The mathematical composition above is a parameterized theorem and a precise
source-integration contract. It is not a claim that C's missing owner-selected
source has been received, that any unchecked module passed the kernel, or that
CSP-0008, CSP-0028 or CSP-0033 is resolved.
