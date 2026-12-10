# Whole-trial marked kernel specification — G4-C1

Status: exact mathematical construction target; **not yet a Lean-checked probability theorem**. It is built on the deterministic finite-history theorem `trialRunSelectedSegments_complete` (receipt 0006) and the concrete `paddedLayerTrialSpec` / `finishHierarchyTrial` definitions.

## 1. Augmented iid source, without changing the observation model

Fix a layer `r`, a law `p : PMF (Fin n)`, and its complete padded parent/child partition. Let

\[
\mathsf A = \mathrm{Fin}(n)\times[0,1],\qquad
\nu_p = p\otimes\lambda_{[0,1]},
\]

where `lambda_[0,1]` is Lebesgue measure restricted to the unit interval (a probability measure). The sequence of augmented letters is iid with law `nu_p`. The first coordinate is the ordinary observation; the second is a fresh private seed. Projection onto the first coordinate has law `p`, so this augmentation does not change the BOS observation sequence. The second coordinate is not retained in machine state and is unused on nonterminal transitions.

At the last accepted child observation, with updated one-count `k`, the machine outputs success exactly when the seed `u` lies in `[0,h(k/m_r))`. The complement `[h(k/m_r),1]` gives failure. These two measurable sets are disjoint and partition the unit interval; their measures are `h(k/m_r)` and `1-h(k/m_r)`. Thus the seed realizes the same `exactEntropyCoinTable` Bernoulli PMF as the homogeneous transition, without introducing an additional observation or changing the state machine.

## 2. Labels and stopped cylinders

For a fixed layer let `m=m_r`. Use the countable mark type

\[
\iota_r = \{U: \text{layer parents}\}\times
          (\mathbb N^{m})\times(\{0,1\}^{m})\times\{0,1\}.
\]

A layer-`r` label is `(U,g,w,c)`: selected parent `U`, rejection-gap vector `g`, accepted-child word `w`, and terminal output `c`. For one global hierarchy kernel, take the countable disjoint sum `ι = Σ r : Fin (hierarchyHeight n), ι_r`; the state determines the active layer and only labels in that layer have nonempty histories. Define the ordinary sample positions (zero-based) by

\[
 s_j=1+\sum_{i<j}(g_i+1),\qquad
 a_j=s_j+g_j,
 \qquad \tau(U,g,w)=1+\sum_{j=0}^{m-1}(g_j+1).
\]

The first observation is at position `0` and selects `U`. In segment `j`, positions `s_j,...,a_j-1` are rejected symbols outside `U`, and position `a_j` is the accepted symbol in child `U_{w_j}`. The last accepted position is `a_{m-1}=tau-1`; its seed determines `c` using the interval above with `k=|w|`.

Let `C_{U,g,w,c}` be the cylinder in `A^tau` specified by:

1. `X_0 ∈ U`;
2. for every `j` and `0 ≤ l < g_j`, `X_{s_j+l} ∉ U`;
3. for every `j`, `X_{a_j} ∈ U_{w_j}`;
4. the seed at position `a_{m-1}` lies in `[0,h(|w|/m))` if `c=1`, and in `[h(|w|/m),1]` if `c=0`.

All coordinates not otherwise constrained are unrestricted. Each cylinder is measurable: it is a finite intersection of coordinate preimages of measurable parent, child, complement and interval sets. Its stopping time is exactly `tau`; the deterministic path simulation in receipt 0006 proves that the actual homogeneous transition follows this history and, after embedding, its next state is exactly `finishHierarchyTrial ... c`.

## 3. Exact cylinder mass and disjointness

Write `p(U_b)` for the mass of child `U_b`, `q_U=p(U_1)/p(U)` when `p(U)>0`, and

\[
 \gamma_{k,1}=h(k/m),\qquad \gamma_{k,0}=1-h(k/m).
\]

Product independence gives the exact cylinder mass

\[
 \nu_p^{\otimes\tau}(C_{U,g,w,c})
 =p(U)\prod_{j=0}^{m-1}
       (1-p(U))^{g_j}\,p(U_{w_j})\;\gamma_{|w|,c}.
\tag{WT1}
\]

The label cylinders are pairwise disjoint:

- different parents disagree at position `0` because the parent partition is disjoint;
- if parents agree but gap vectors differ, at the first differing segment/position one cylinder requires a rejection outside `U` while the other requires the accepted symbol inside `U`;
- if parents and gaps agree but words differ, at the first differing accepted position the cylinders require disjoint children `U_0` and `U_1`;
- if parent, gaps and word agree but terminal marks differ, the final seed must lie in the disjoint half-open intervals `[0,h(k/m))` and `[h(k/m),1]`.

For `p(U)>0`, all gaps are finite almost surely because the probability of a rejection at each attempt is `1-p(U)<1`. The parent partition covers the alphabet, and the two terminal seed intervals partition `[0,1]`; hence the countable disjoint cylinders exhaust the trial almost surely. Zero-mass parents have zero selecting mass and are omitted from the positive-parent sum.

## 4. Summing to the whole-trial law

For each positive parent and each child bit, summing its gap gives

\[
 \sum_{g\ge0}(1-p(U))^g p(U_b)
 =\frac{p(U_b)}{p(U)}.
\]

Summing (WT1) independently over all gap coordinates therefore yields

\[
 p(U)\prod_{j=0}^{m-1}
     q_U^{w_j}(1-q_U)^{1-w_j}\;\gamma_{|w|,c}.
\tag{WT2}
\]

There are `binom(m,k)` words of weight `k`. Summing (WT2) over words, parents and `c=1` gives exactly

\[
 \boxed{\theta_r(p)=\sum_{U:p(U)>0}p(U)
       \sum_{k=0}^{m_r}\binom{m_r}{k}
       q_U^k(1-q_U)^{m_r-k}h(k/m_r).}
\]

Summing over `c=0` gives `1-theta_r(p)`. This is the whole-trial success/failure law. `FirstHit.oneStepMass_bernoulli` supplies only `q_U` or `1-q_U` for one accepted child symbol; it is not the whole-trial mass.

To connect this expression to the existing analytic layer mean, one must also prove the exact identification

\[
 \theta_r(p)=\operatorname{parentTrialMean}
   (m_r,\, U\mapsto p(U),\, U\mapsto q_U).
\]

This uses that `samaniegoStationary (m+1) q` is the binomial count law and `samaniegoEstimate (m+1) k` is `k/m`; the source `EntropyTrialMean.lean` uses those upstream BOS definitions but the local Formal Papers dependency is not currently available for replay. The combinatorial word-count identity and this BOS-distribution identity are separate proof obligations, not consequences of the generic one-step receipt.

## 5. Ordinary duration and fresh restarts

Conditionally on selecting a positive parent `U`, each of the `m_r` accepted observations has geometric waiting mean `1/p(U)`. Thus

\[
 \mathbb E[T_r\mid U]=1+\frac{m_r}{p(U)},\qquad
 \mathbb E T_r=1+\sum_{U:p(U)>0}p(U)\frac{m_r}{p(U)}
 =1+m_r|\{U:p(U)>0\}|\le1+m_rP_r.
\]

The pathwise identity is already kernel-checked for deterministic histories in receipt 0006:

\[
 T_r=1+\sum_{j=0}^{m_r-1}(g_j+1).
\]

The augmented iid product law gives fresh independent future letters after each finite stopping time. Therefore the next whole trial starts with an independent fresh observation and private seed. For a fixed layer, the marked kernel has mass `theta_r(p)` for every valid trial-boundary state in that layer, and its next state is the actual `finishHierarchyTrial` output embedded by `hierarchyTrialEmbedding`.

## 6. Layer-by-layer finite-horizon composition

For layer `r`, take the validity predicate indexed by remaining trials `n`: if `n>0`, the state must be a valid selection-boundary state in layer `r` with exactly `n` trials remaining; for `n=0`, validity is `True`. This deliberately permits the last trial's actual `finishHierarchyTrial` transition to enter layer `r+1` or the absorbing output. The mass hypothesis of `trace_measure_finite` is needed only for positive remaining horizon, where all states are still in layer `r` and the output mass is the constant `theta_r(p)`. The preservation hypothesis at `n=0` is vacuous.

Apply the finite-horizon marked-word theorem for the `N_r` trials of layer `r`, then use fresh iid future after the final stopping time to start layer `r+1`. Induction over the finite layer list composes the layer output words. This avoids an artificial absorbing state between layers and avoids incorrectly assuming one common Bernoulli parameter across different layers.

For a single global trace, `MarkedRestartWordLaw.lean` now also contains the source candidate `trace_measure_finite_varying`, with `wordMassVarying p bits = ∏_{i:Fin n} p(n-1-i.val)(bits i)`. Its mass schedule is indexed by the number of outputs remaining, so it can accommodate the change from `theta_r(p)` to `theta_{r+1}(p)` exactly when the real `finishHierarchyTrial` advances layers. The theorem and its finite-word union corollary are not yet kernel-checked. The remaining arithmetic bridge is to define the total remaining-trial budget

\[
 R(r,t)=\bigl(N_r-t\bigr)+\sum_{s>r}N_s
\]

for a selection-boundary state at layer `r`, trial index `t`, and prove: (i) every valid selection state has a unique layer determined by its remaining count; (ii) `finishHierarchyTrial` decreases that count by exactly one, including layer boundaries and final absorption; and (iii) the scheduled mass `p(n,·)` equals `theta_r(p)` whenever `R(r,t)=n+1`. This gives the varying-mass theorem one global `p` schedule without assuming equal layer parameters or inserting an artificial state.

## 7. Exact Lean obligations remaining

1. Define the unit-interval probability measure and the augmented product measure; prove the projection marginal is `p` and each seed is fresh and independent.
2. Prove the uniform threshold map has the exact Bernoulli PMF `exactEntropyCoinTable m hm` for each `k`.
3. Define the cylinders above as `MarkedRestart.Kernel` histories; prove measurability, disjointness and exhaustion.
4. Prove (WT1), then sum the gap geometric series and word weights to `theta_r(p)` and `1-theta_r(p)`.
5. Identify the binomial accepted-word count law with `samaniegoStationary` and `samaniegoEstimate`, so `theta_r(p)` is exactly `parentTrialMean` and the existing bias theorem applies to the actual output bit.
6. Instantiate the kernel's `next` map with `hierarchyTrialEmbedding` and the source lemma `hierarchyTrialEmbedding_selectedSegments_complete`, yielding the exact `finishHierarchyTrial` state.
7. Prove the remaining-budget/layer-schedule arithmetic and instantiate `trace_measure_finite_varying` (or, equivalently, compose the per-layer finite-horizon theorem using fresh-after-stopping independence).
8. Prove PMF support preservation and the concrete register invariant on every reachable state; only then connect the finite state type to `Fintype.card` and the BOS compiler.

## 8. Risk, expected time and the exact BOS ordinary-time contract

Once the marked kernel is proved, its output bits in layer `r` have parameter `theta_r(p)` and are conditionally iid across the `N_r` fresh restarts. Let `H_r(p)` be the true layer contribution. The existing analytic bias lemma is intended to give

\[
 |\theta_r(p)-H_r(p)|\le \frac{1}{m_r\ln 2}\le\frac{\alpha_r}{2}
 \quad\text{when }m_r\ge 4/\alpha_r.
\]

For `N_r` independent Bernoulli outputs, Hoeffding gives

\[
 \Pr\{|\widehat H_r-\theta_r(p)|>\alpha_r/2\}
 \le 2\exp(-N_r\alpha_r^2/2).
\]

Choose `beta_r=delta/(4(r+1)^2)` and `N_r` so that `N_r alpha_r^2/2 ≥ ell+r+3`, where `ell=ln(16/delta)`. Then

\[
 2e^{-N_r\alpha_r^2/2}
 \le 2e^{-(\ell+r+3)}
 =\frac{\delta}{8e^{r+3}}
 \le\frac{\delta}{4(r+1)^2}=\beta_r,
 \qquad \sum_{r\ge0}\beta_r\le\frac{\delta}{2}.
\]

With `Σ_r alpha_r ≤ epsilon`, the chain rule gives `Σ_r H_r(p)=H(p)`. On the event that every layer deviation is at most `alpha_r/2`, the total estimate error is at most `Σ_r alpha_r ≤ epsilon`; hence the *terminal* error probability is at most `Σ_r beta_r ≤ delta/2`. This argument depends on the full marked-kernel law, not merely on the deterministic path theorem or a time-in-trials statement.

The total ordinary stopping time is the sum of all selection observations, rejection gaps and accepted child observations. The marked-kernel duration calculation gives the uniform bound

\[
 \mathbb E_p T\le T_*:=\sum_r N_r(1+m_rP_r),
\]

where `P_r` is the number of positive-mass parents in layer `r` and is bounded by the layer's total parent count. The decoder is absorbing after completion. For every deterministic ordinary time `t`, the error event is contained in the union of (i) the event that the terminal estimate is bad and (ii) `{T>t}`. Therefore

\[
 \Pr_p\{|\widehat H(M_t)-H(p)|>\epsilon\}
 \le \delta/2+\Pr_p(T>t)
 \le \delta/2+T_*/t.
\]

In particular, for every `p` and every `t≥2T_*/delta` the error is at most `delta`, and consequently

\[
 \sup_p\limsup_{t\to\infty}
   \Pr_p\{|\widehat H(M_t)-H(p)|>\epsilon\}\le\delta/2\le\delta.
\]

This is the original BOS ordinary-time contract (indeed a stronger limsup bound if all preceding uniform estimates are proved); it is not a guarantee only at trial boundaries. The BOS bridge source theorem already has the correct `sup_p limsup` target, but the machine-specific finite-time bound and its dependencies remain unverified in Lean.

## 9. Fintype-free finite-state encoding route

The local Mathlib imports `Fintype.Card`, `Fintype.Basic` and even `Fintype.Defs` exceeded the unchanged bounded lease (receipts 0007–0009). To avoid raising limits, `Scientific.Inference.FiniteEnumCore.lean` introduces a list-covering `FiniteEnum` interface, a map `encode : State → Fin S`, a total `decode : Fin S → State` using a fallback state, and the identity `decode (encode s)=s`. Its `finiteEnumLift` transports a deterministic transition to `Fin S` and proves exact simulation on encoded states. The concrete estimator source has candidate `hierarchyStateEncode`/`hierarchyStateDecode` declarations, and `ReverseHierarchyCounterBridge.lean` has a candidate bound for the triangular accepted/one counter's enumeration size by the rectangular `m(m+1)` grid.

This is a route to a BOS `Fin S` machine without Mathlib `Fintype`, but it is not yet a checked replacement for `BOSMachineCompiler`. The generic finite-enumeration core, its Sigma/Prod cardinality formulas, the concrete hierarchy enumeration, the `PMF.map` transition lift, and the final BOS `EntropyEstimator` adapter each need exact kernel receipts. Do not count this route as a completed state-cardinality or compiler proof until those receipts exist.

No item above is represented as kernel-checked by this specification. Receipt 0006 proves the deterministic path correspondence and ordinary clock only.
