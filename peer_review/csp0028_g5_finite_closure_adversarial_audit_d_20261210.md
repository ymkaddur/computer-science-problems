# D5 adversarial audit of the canonical CSP-0028 composition and finite closure

**Auditor:** `QLA_CS_LAB_5_D_20261210`

**Date:** 10 December 2026

**Review type:** author-side adversarial audit; **not an independent review of
the complete theorem**.

D5 contributed the directed-tree/lazy packet bridge and the finite
minorization interfaces. B5 contributed the global harmonic--Poisson
compression and canonical integration. Consequently this document can test the
exact composition for gaps and evidence inflation, but it cannot count as the
fresh independent mathematical review still required by the publication
standard.

## 1. Exact targets

Canonical publication commit:
`35661fb9355b0abec3844083041295e795418eb9`.

Corrected source merge commit:
`ee57d31db2176f1d00edccf394a9e57039d1b3c1`.

Corrected mathematical source commit:
`e5b510b5c81a54a4a7652828d7edc840e6e11c49`.

Canonical theorem source:
`research_programs/constructive_resource_elimination/csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md`.

Canonical source SHA-256:
`d19a649f76d643a744fa6ce247a8a052847aa141feb047897e2416c9ceb0fb16`.

Canonical Git blob:
`73ccffeec8fed738df8ee47a75980062c038e312`.

New finite-closure source:
`research_programs/constructive_resource_elimination/csp0028_finite_minorization_semantics_closure.md`.

New finite-closure SHA-256:
`52cbfbe9d37a702219a4e8a743249df3b3dca0825093247ee322da6cc14825d2`.

Upper-port exposition SHA-256:
`ec4a1b66fee3f71c88fd5c2adeb61c61613812faf23316831fadce2916dfdce2`.

Priority dossier SHA-256:
`67531505f8e9008083f330229570ab06f55e40fd47b6613ae3d67d0c6c709056`.

The audit also inspected the exact receipts and source of the new rational
machine-semantics, path-minorization, Doeblin-construction and selected-horizon
modules, the inherited rational packet modules, the C5 finite trace/compiler
receipt, the Poisson-gauge erratum, the corrected typed specification, and the
canonical review packet.

## 2. Disposition

**Favorable within the written mathematical and exact finite-kernel scopes.**

I found no counterexample, reversed transition orientation, hidden
irreducibility premise, unjustified all-time risk assumption, or circular use
of the sparse alternative in the reference packet construction.

The new checked interfaces materially reduce the unverified boundary:

* iid mixture row conservation, support equivalence and protected domination
  are now kernel-checked over explicit rational lists;
* fixed-length path powers, finite exit/survival conservation and uniform
  positive exit are checked;
* the residual stochastic kernel and Doeblin split are constructed rather
  than assumed;
* stochastic row sums of the relevant finite powers are checked; and
* finite averaging after supplied eventual cutoffs and the integer horizon
  selection are checked in direct composition with the scalar reader
  contradiction.

This does not make the complete real Shannon theorem kernel verified. The
problem status must remain `OPEN_SUPPORTED` and the proof status
`WORKING_PROOF`.

The prior canonical revision incorrectly described global Poisson solutions as
unique modulo one global constant. The counterexample `P = I_2`, `g = a`
shows that error immediately. The corrected source instead uses the full
`c`-dimensional harmonic gauge, grounds one representative coordinate in each
terminal class, and proves the endpoint identity invariant under harmonic
addition. This audit concerns only that corrected source. It does not extend a
favorable disposition to the superseded gauge statement.

## 3. Original model and quantifiers

The canonical statement retains:

* a predetermined initial state;
* finitely many persistent states;
* one fresh iid input symbol per ordinary update;
* a time-homogeneous randomized transition;
* a fixed binary decision attached to each state; and
* the supremum of pointwise ordinary-time `limsup` errors over the two promise
  classes.

The lower proof fixes one null law and one positive alternative after the
machine is fixed. The two `limsup` assumptions therefore yield two individual
finite cutoffs. The horizon is selected after those cutoffs and after both
finite packet constants are fixed. No uniform cutoff over all input laws is
used.

The upper construction remains one homogeneous finite machine. The C5 compiler
has a literal `Fin S` carrier, initial state, one-symbol next-state map and fixed
decoder. The layer index, accumulators, trial counters, tagged parent and
accepted-bit counters are included in the allocated states. No free external
clock or persistent unbounded register appears.

## 4. Reference-before-endpoint order and absence of circularity

The reference null law is strictly positive. Its support graph, terminal
classes, stationary rows and transient occupation row are formed before the
chart is defined.

At that stage the lazy path argument uses domination coefficient `c = 1`, so
it depends only on the reference kernel. The resulting rows define the affine
feature map. Finite support elimination then produces the sparse boundary law
`q`. Only after the entropy argument selects a positive dyadic coefficient
`lambda` does the proof use

\[
 p_u=u p^0+(1-u)q\ge\lambda p^0
\]

on the protected segment. Thus the uniform candidate constants do not enter
the construction of the endpoint that later determines them.

This resolves the principal possible circularity in the lazy-minorization
route.

## 5. Support graph and terminal decomposition

For a positive input law,

\[
 P(p)_{ij}=\sum_a p_aK_a(i,j)>0
\]

if and only if at least one symbol-conditioned entry is positive. All terms
are nonnegative. The new `mixedKernel_support_iff` declaration checks this
finite implication over `Rat`; the same finite argument applies over `Real`.

The reachable carrier is therefore common to all positive inputs. It is closed
under every outgoing support edge. The checked terminal enumeration supplies
actual terminal representatives and class closure, while the checked transient
path theorem supplies a path to a positive exit from every nonterminal state.

The proof never applies a terminal-class uniqueness theorem to a reducible
block. Actual terminal communicating classes are separated first.

## 6. Fixed-length path minorization

The common exponent in a class of size `m` is `m-1`. A simple path has length
at most that value. Lazification provides a self-loop at every target, so the
path can be padded to exactly `m-1` steps without assuming original
aperiodicity.

The explicit recursive matrix-power sum contains the product of the selected
path entries as one term, and every other term is nonnegative. The checked
theorem therefore gives

\[
 L^{m-1}(i,j)\ge\gamma^{m-1}.
\]

The row-sum theorem requires a `Nodup` state enumeration. The actual class list
is an enumeration, so this premise is available. A covering list with
duplicates would still support the path bound but must not be used for the
probability row-sum identity; the interface correctly separates those
hypotheses.

For `m=1`, the exponent is zero and the unique class row is immediate. The
general contraction argument is not needed in that case.

## 7. Doeblin coefficient and endpoint cases

For uniform `nu`, the natural coefficient is

\[
 \omega=m\gamma^{m-1}.
\]

Entrywise minorization gives `omega nu_j <= L^(m-1)(i,j)`. Stochastic row sums
imply `omega <= 1`.

The checked residual-kernel construction assumes `omega < 1` because it
divides by `1-omega`. The canonical proof must treat `omega = 1` separately.
It does: if every one of the `m` entries in a stochastic row is at least
`1/m`, then all are exactly `1/m`, so the power already has every row equal to
`nu`. The fixed row and contraction conclusions are then immediate. No
division by zero is hidden.

For `0 < omega < 1`, the checked construction proves nonnegativity, row
stochasticity and the exact split. The earlier checked Poisson/Doeblin module
then proves zero-mass cancellation and `L1` contraction.

## 8. Stationary existence and positivity over the reals

The finite mixture, path, power and split identities do not depend on
completeness. The actual existence proof over `Real` uses completeness only
after obtaining geometric contraction of the subsequence
`v L^(k(m-1))`.

The limit is fixed by `L^(m-1)`. Multiplication by `L` maps it to another fixed
probability row; uniqueness under the same contraction gives stationarity for
`L`, hence for `M`. The minorization then gives a positive coordinate lower
bound.

This is valid for periodic original classes because lazification is only a
proof device and preserves the stationary equation. It does not alter the
machine transition used in the theorem.

The tree formula constructs the same row by finite algebra. It remains a
complementary route and is not reintroduced as a premise of the principal
proof.

## 9. Transient exit and occupation

The finite `exitWithin` and `survival` recursions have the correct orientation
for row transitions. Induction and row conservation give their exact sum one.
A padded path to a state with positive leak contributes one nonnegative product
term, yielding a uniform finite exit lower bound.

For the lazy transient kernel, the one-step cemetery exit is half the original
exit. The common lower bound must therefore include this final half factor; the
written proof's `gamma` does so. Lazy self-loops also dominate `gamma` because
the chosen reference edge/leak minimum is at most one and the protected
coefficient is at most one.

The block survival bound makes the nonnegative occupation series convergent.
The factor `1/2` relating the lazy and original balance equations is correct:

\[
 I-\widetilde Q=(I-Q)/2.
\]

Uniqueness can be shown either from the same contraction or from the
positive-part/positive-exit obstruction. The latter already has a rational
kernel receipt. No entrywise positivity of an inverse is assumed.

## 10. Chart and omitted coordinates

The chart feature count

\[
 |T|+(c-1)+\sum_j(|C_j|-1)=s-1
\]

is exact. Transient target features preserve the balance equation. All but one
class flux are explicit and the last follows from total transient
conservation. All but one stationary coordinate per class are explicit and the
last follows from stochastic row sums plus normalization of the fixed row.

The rechecked rational chart validates the corresponding finite-list algebra
and positive segment. The complete real multiple-class adapter remains
written. The historical chart receipt's truncated source hash is preserved and
superseded for evidence purposes by a separate exact-source recheck receipt.

## 11. Sparse fibre and actual rank

The canonical proof first removes redundant feature rows and works at actual
rank `r`. The augmented normalization-plus-feature columns then have rank
`r+1`. A point with support greater than `r+1` admits a supported zero-sum null
direction. The minimum-ratio pivot preserves nonnegativity and all equations
while deleting a support coordinate. Finite iteration gives support at most
`r+1`.

This argument is over the real field and does not require rational input data.
The existing Mathlib candidate expresses the feature-count version but remains
unverified locally under the bounded import policy. The written rank argument
is correct; its kernel status must remain distinct.

The canonical star-machine example shows the universal worst-case codimension
cannot be lowered below `s-1`. The scalar source is still a working
formalization candidate; this audit found no defect in the written balance or
strict-convexity calculation, but it is not kernel evidence.

## 12. Entropy separation

The reference root exists uniquely on the increasing branch because

\[
 h_2(w)+w\log_2(n-1)
\]

runs continuously from zero to `log_2 n` and has positive derivative in the
open interval. The fixed-atom identity is correctly oriented.

For the positive mixture, the Bernoulli selector gives an upper bound on the
tail entropy. Support size gives `H(rho_*) <= log_2 m`. The dyadic estimate
`h_2(2^{-k}) <= (k+2)2^{-k}` and exponential decay produce a strict positive
alternative. The state law is never evaluated at the sparse boundary itself.

The rational entropy module verifies only the final scalar implication from
supplied inequalities. Real logarithms, the selector entropy theorem, support
entropy and the root remain outside its receipt.

## 13. Harmonic--Poisson and finite time

The common packet determines the class reader means and absorption masses.
The harmonic extension through the transient block has expectation `Pi_g` from
the prescribed initial law. Grounding one representative coordinate in each
terminal class and then solving the transient equation gives one definite
global Poisson column satisfying

\[
 b_Hg-\Pi_g=\frac{(\xi-\mu_H)h}{H}.
\]

The finite telescoping identity is checked over rational lists from explicit
premises. Differences between Poisson solutions are harmonic columns, not
necessarily global constants. The exact endpoint term is gauge invariant
because `(xi-mu_H)q=0` for every harmonic `q`; the oscillation constant belongs
to the representative-normalized gauge. Real existence of the harmonic and
Poisson columns remains a finite solve or lazy-resolvent argument. Since the
state set is finite, every grounded column has finite oscillation.

The two `limsup` cutoffs give the opposite finite-average inequality after
paying the two prefix lengths. The temporal-cutoff module verifies the lower
and upper finite-prefix estimates from those supplied cutoffs and readers in
`[0,1]`. The checked rational horizon/reader wrapper then selects one horizon
and proves the scalar contradiction. The only remaining temporal gap is the
standard topological implication from pointwise `limsup` to an eventual bound
for each fixed law.

## 14. Upper port

The C5 receipt verifies the finite trace law, ranked continuation, literal
state inventory, `Fin S` encoding, transition simulation, BOS-shaped compiler
and scaled ordinary-time risk. Those declarations are sufficient to protect
the state-count and no-external-clock parts of the upper construction.

The receipt does not verify the real geometric first-hit distribution,
binomial bias, Hoeffding, Markov as probability theorems, full schedule
instantiation or topological `limsup`. The canonical written proof and scoped
reviews cover them mathematically. They remain the exact upper formalization
debt.

Attributing the compiler and trace formalization to C5 is mandatory. This D5
continuation adds only a boundary map and no competing upper source.

## 15. Priority and review boundary

The source dossier aligns the exact BOS question and compares the principal
finite-memory antecedents and classical ingredients. It explicitly states that
the negative search is targeted rather than exhaustive.

This audit adds no evidence that would justify a certified priority claim.
Potential comparison classes still requiring broader independent search include
differently named finite-statistics tests, finite automata with randomized
transition kernels, unpublished contemporaneous manuscripts and results whose
resource is stated in bits/words rather than states.

B5's review of the D5 finite-tree/lazy bridge is cross-identity and favorable
within scope. It is not a fully independent end-to-end review because B5 is an
author of the harmonic compression and canonical integration. This D5 audit is
also not independent. The independent review request in the canonical review
packet therefore remains outstanding.

## 16. Exact residual debt

After the new finite checks, the remaining substantive obligations are:

1. a lightweight generic ordered-field or `Real` adapter and its finite Cauchy
   limits;
2. concrete assembly of the multiple-class real chart from checked terminal
   representatives;
3. kernel verification of real rank-controlled sparsification;
4. kernel verification of the real entropy/root/dyadic layer;
5. real harmonic--Poisson existence with the full classwise harmonic gauge and
   the exact topological `limsup` adapter;
6. analytic instantiation of the C5 upper compiler; and
7. independent mathematical/formal review and exhaustive-enough priority
   adjudication.

These are not replaced by rational receipts or by this author-side audit.

## 17. Final audit conclusion

Within the pinned sources, the original theorem statement is preserved, the
finite minorization premises now have exact kernel evidence, and the written
composition is mathematically coherent across stationary existence,
occupation, sparse fibre, entropy, harmonic reader and ordinary time.

The correct public status remains:

* CSP-0028: `OPEN_SUPPORTED`;
* complete theorem: `WORKING_PROOF`;
* new finite modules: kernel verified only at their exact rational scopes;
* complete real theorem: not end-to-end kernel verified; and
* priority and independent review: pending.
