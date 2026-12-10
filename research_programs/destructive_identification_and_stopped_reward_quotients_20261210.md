# Destructive identification, stopped rewards, and closed-loop reader closure

**Evidence and authorship cut:** 10 December 2026 UTC. This is a mathematical working note derived from finite-state and linear-system contracts recovered in the historical NEXUS archives. It does not claim priority, kernel verification, or a certified resolution of CSP-0008, CSP-0028, CSP-0033, CSP-0044, CSP-0045, or any other portfolio problem.

## 1. Four different finite-state tasks

Let a deterministic controlled Moore system be

\[
\mathcal M=(S,A,T,h),
\]

where `S` is a finite state set, `A` is a finite action set, `T:S\times A\to S`, and `h:S\to O` is the protected observation. The following tasks are not equivalent.

1. **Current-state continuation:** retain enough information to generate the correct future protected observations from the current state.
2. **Current-state homing:** use future actions and observations to identify the current behavioral class.
3. **Initial-state identification:** determine which initial class generated the experiment.
4. **Synchronization:** find a word sending every possible current state to one state.

Merging states may help synchronization and current-state continuation while making initial-state identification impossible. Conversely, observations may identify a current state even when no word merges the states.

## 2. Information sets for destructive experiments

Let `I` be a finite set of initial labels. At some point in a no-copy experiment, let

\[
C\subseteq I\times S
\]

contain one current state for each still-possible initial label. For an action `a` and a next observation `o`, define

\[
C_{a,o}=\{(i,T(s,a)):(i,s)\in C,\ h(T(s,a))=o\}.
\]

Write `ID_d(C)` when there is an output-adaptive strategy that identifies the initial label using at most `d` further actions, without copying or returning to an earlier state.

### Theorem 1 — exact destructive-identification recursion

For every finite information set `C`:

\[
\operatorname{ID}_0(C)\iff |\{i:(i,s)\in C\}|\le 1,
\]

and for `d\ge 1`,

\[
\operatorname{ID}_d(C)
\iff
\exists a\in A\;\forall o\in O,
\quad C_{a,o}\ne\varnothing\Longrightarrow \operatorname{ID}_{d-1}(C_{a,o}).
\]

#### Proof

At depth zero, no further information can be obtained, so the initial label must already be unique. At positive depth, the first action of any valid strategy is some `a`. After observing `o`, the remaining possible initial labels and their current states are exactly `C_{a,o}`; the continuation must solve each nonempty branch in at most `d-1` actions. Conversely, choosing such an action and then the branch strategy gives a valid depth-`d` strategy. Induction on `d` completes the proof.

The theorem is a finite decision recursion. It does not assert that evaluating the recursion is inexpensive when `C`, `A`, or the observation alphabet is succinctly represented.

### Lemma 2 — collision is irreversible for initial labels

If `(i,s)` and `(j,s)` belong to the same information set with `i\ne j`, then no future output-adaptive experiment can distinguish the two initial labels.

#### Proof

The two labels have the same current state. For every next action they therefore have the same successor and next observation. Induction on the future history preserves equality of the current states on every branch.

### Corollary 3 — first-action image obstruction

Suppose all candidates in `C` have the same current observation. If for every legal first action `a`,

\[
|T_a(S_C)|<|I_C|,
\]

where `S_C` is the current-state set and `I_C` is the initial-label set, then exact no-copy identification of the initial label is impossible at every depth.

Indeed, every first action merges two initial labels by the pigeonhole principle, and Lemma 2 applies on the corresponding observation branch.

## 3. Historical 215-class intervention system

The recovered intervention archive has 215 behavioral classes partitioned by current output into groups of sizes 108, 13, and 94. For each group, every permitted first action has strictly fewer distinct successors than initial classes:

| Current output | Classes | write 0 | write 1 | write 2 | write 3 | autonomous |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 108 | 23 | 52 | 56 | 54 | 23 |
| 2 | 13 | 4 | 9 | 9 | 7 | 9 |
| 3 | 94 | 22 | 45 | 46 | 52 | 52 |

Corollary 3 proves initial-class recovery impossible without copies, independently of any tree search. The separate depth-seven result uses copies or resets to the same unknown initial state and observes only the terminal symbol. It solves a different experiment-design problem.

The same archive reports a depth-three homing procedure for the **current** class. This is compatible with the impossibility above: destructive actions can deliberately merge old classes and then identify the resulting current class.

## 4. Synchronization and identification are incomparable

### Proposition 4

Synchronization does not imply initial-state identification, and initial-state homing does not imply synchronization.

#### Reset without identification

Take two states `p,q` with the same observation and one action `a` satisfying

\[
T(p,a)=T(q,a)=r.
\]

The word `a` synchronizes in one step, but after applying it the initial label is irrecoverable.

#### Identification without reset

Take two self-loop states `p,q` with distinct observations. The current state is identified immediately, but no word merges them.

Therefore the reset-threshold and synchronizability-decision questions in CSP-0044 and CSP-0045 are not equivalent to the historical homing or initial-recovery tasks. A short reset word can destroy exactly the information an identification protocol is meant to preserve.

## 5. Eventual traces do not certify action-grammar minimality

LuminaBench's December 2026 refutation of Ho's subtraction-game conjecture gives a useful external warning. For every `k\ge2`, the move set

\[
\{3,6k-1,6k+3\}
\]

has an ultimately bipartite nim sequence, yet the move `9` can be added without changing any nim value. Thus an eventual output law under the old grammar need not certify that the grammar is non-expandable.

The transfer is structural, not an equivalence with a CSP card: observing every output generated by the current action set may still fail to identify all legal actions that are behaviorally redundant on that observation contract.

Primary record: [LuminaBench, expandable ultimately bipartite subtraction games](https://github.com/LuminaBench/solved-conjectures/tree/79a2c4e06e85a3e9cc5f7bfd053d4c39dd860c67/solves/ho-bipartite-expansion). The source's reported Lean verification was read as documentary evidence and was not replayed here.

## 6. Ordinary-time rewards require masses and numerators

An embedded transition chain does not determine ordinary-time occupation when different states or episodes have different durations.

Consider the deterministic alternating embedded chain

\[
0\longrightarrow 1\longrightarrow 0\longrightarrow\cdots.
\]

Give state `0` holding time `h_0` and state `1` holding time `h_1`. Over every complete two-state cycle, the ordinary-time fractions are exactly

\[
\frac{h_0}{h_0+h_1},\qquad
\frac{h_1}{h_0+h_1}.
\]

The embedded state sequence is identical for all positive `h_0,h_1`, while the ordinary-time law can be made arbitrarily close to either endpoint. In particular,

\[
(h_0,h_1)=(1,1)
\quad\text{gives}\quad
(1/2,1/2),
\]

whereas

\[
(h_0,h_1)=(1,M)
\quad\text{gives}\quad
(1/(1+M),M/(1+M)).
\]

### Proposition 5 — mass--numerator form for regenerative rewards

Suppose an episode type `i` has expected duration `H_i>0` and expected accumulated reward `G_i`, and the embedded episode chain has stationary weights `\rho_i`. Under the usual finite regenerative assumptions, the ordinary-time reward is

\[
\frac{\sum_i\rho_i G_i}{\sum_i\rho_i H_i}.
\]

The compositional object is therefore the pair

\[
(\text{duration mass},\text{reward numerator}),
\]

not the normalized reward alone and not the embedded transition law alone.

This is the stopped-process specialization of the mass--numerator principle in [Mass, numerator, and functional information](mass_numerator_and_functional_information_20261210.md).

## 7. Exact application to the finite-state portfolio

### CSP-0033

The serial likelihood construction uses an embedded decision chain together with endpoint-dependent durations. Equality of the embedded transition law is insufficient for the ordinary-time Cesàro decision. The proof must preserve both:

1. expected duration mass; and
2. expected decision-reward numerator.

The endpoint-duration equality in the existing construction is therefore load-bearing, not cosmetic.

### CSP-0008 and CSP-0028

The lower-bound occupation charts used in the working arguments preserve a limiting occupation packet. They do **not** by themselves provide a transient, all-policy, or rollback-capable quotient. That weaker interface can be sufficient for the stated Cesàro contradiction, but it must not be relabelled as full process equivalence.

The adaptive trace-quotient theorem from [Adaptive trace quotients and reader closure](adaptive_trace_quotients_and_reader_closure_20261210.md) applies instead to stopped acquisition episodes and to any proposed state compression that must preserve decisions at output-dependent stopping times.

## 8. Closed-loop linear reader closure

Let `V` be a finite-dimensional state space. For each legal mode `a`, let `A_a:V\to V` be linear. Let `R\subseteq V^*` be the protected output readers, and let `C\subseteq V^*` contain every linear statistic used by the controller to choose the next mode.

For a word `w`, write `A_w` for the corresponding product and define

\[
U(R,C)=\operatorname{span}\{\ell A_w:\ell\in R\cup C,\ w\in A^*\}.
\]

### Theorem 6 — least exact all-word linear controller interface

Require a quotient to expose every reader in `R\cup C` after every word in the declared legal action grammar, on every initial state in `V`. The least possible dimension of such a linear quotient is

\[
\dim U(R,C).
\]

#### Proof

Any valid quotient must recover every controller and output reader after every legal word; hence its dual image contains `U(R,C)` and its dimension is at least `dim U(R,C)`. Conversely, quotienting by the annihilator of `U(R,C)` preserves every reader in the closure. A controller whose decisions are functions of the preserved statistics therefore selects the same mode, and induction gives the same closed-loop trajectory.

### Boundaries

- With supplied exogenous controls, `C` may be omitted. This is a stronger concession than an autonomous realization receives.
- A controller that uses nonlinear state statistics is outside the theorem unless those statistics are separately represented.
- For one fixed controller, some words may be unreachable; closing only the actually reachable word set can give a smaller quotient. The theorem covers the full declared action grammar.
- Restricting the initial or reachable state set can reduce the dimension; the theorem is the all-state contract.
- Raw-state restoration is still stronger than closed-loop output equivalence.

This theorem explains the historical fixed-calendar rank results: they are lower bounds under supplied controls. An autonomous replacement must additionally preserve every statistic that generates those controls.

## 9. Discovery cost remains separate from realization size

The recovered hidden-word formalization gives an exact family whose Hankel rank is `L+1` while every deterministic adaptive value-query learner needs `2^L` queries in the worst case to identify the hidden word. A small supplied realization can therefore coexist with exponential black-box discovery cost.

This is not a resolution of CSP-0032, CSP-0058, CSP-0059, or CSP-0060. Those cards concern recursive prediction-process invariants, extremal causal distance, succinct equality complexity, or collision classification. The transfer is a negative boundary: low predictive rank alone does not imply inexpensive acquisition of a representation.

## 10. Decision consequences

The exact reusable distinctions are:

\[
\text{initial recovery}\ne\text{current homing}\ne\text{synchronization},
\]

\[
\text{embedded trace}\ne\text{ordinary-time reward law},
\]

and

\[
\text{small supplied realization}\ne\text{cheap discovery}.
\]

No canonical status follows from these distinctions. Their immediate use is to type every finite-state simplification by the exact history, timing, intervention, controller, and restoration contract it preserves.
