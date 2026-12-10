# Finite minorization, machine semantics, and the remaining real interface for CSP-0028

10 December 2026.

Status: **WORKING_PROOF WITH NEW KERNEL-VERIFIED FINITE INTERFACES**.

This note closes the finite combinatorial and algebraic premises that remained
explicit in the canonical G5 proof of CSP-0028. It does not replace the
canonical theorem source
[`csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md`](csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md).
Instead it supplies a narrow verified bridge from the actual iid machine
description to the path minorants, transient escape bounds and Doeblin splits
used there.

The original problem statement is unchanged. The machine has a predetermined
initial state, finitely many persistent states, one fresh iid input symbol per
ordinary update, a time-homogeneous possibly randomized transition, and one
fixed binary decision attached to every state. Its risk is the pointwise
ordinary-time `limsup` risk from the BOS source. No irreducibility,
aperiodicity, rational transition, uniform cutoff, stopping output or mixing
time is added.

The directed-tree route remains available as a complementary finite
certificate. The principal real proof can use lazification and minorization and
therefore does not require the matrix--tree theorem or a real rank--nullity
adapter.

## 1. Exact place in the canonical proof

The canonical lower theorem fixes

\[
 n\ge2,\qquad 0<\alpha<1,\qquad \varepsilon>0,
 \qquad 0<\delta<\frac12,
\]

and constructs the unique

\[
 w\in\left(0,\frac{n-1}{n}\right)
\]

satisfying

\[
 h_2(w)+w\log_2(n-1)=\alpha\log_2n.
\]

For a machine with `S` allocated states, it proves

\[
 S\ge(n-1)2^{-\varepsilon/w}.
\]

The proof has the following chain.

1. Average the symbol-conditioned kernels under a positive input law.
2. Restrict to the common reachable support graph and split it into transient
   vertices and terminal communicating classes.
3. Form a positive stationary row in every terminal class and a nonnegative
   transient occupation row.
4. Use these rows to define at most `s - 1` affine packet features on the input
   alphabet.
5. Reduce support in the fixed-atom tail fibre.
6. Mix the sparse endpoint back into the positive simplex and prove a strict
   real entropy gap.
7. Preserve one common harmonic reader packet and apply the finite
   harmonic--Poisson boundary identity.
8. Convert the two pointwise `limsup` assumptions into two individual cutoffs
   and contradict them at one sufficiently large ordinary horizon.

Before this continuation, steps 1--3 used correct written finite arguments but
the following implications were still only supplied premises to checked
declarations:

* iid mixture row conservation and support equivalence;
* entrywise domination on the protected positive segment;
* padding positive paths to a common lazy horizon;
* a lower bound for the corresponding matrix power;
* finite exit/survival conservation and uniform positive exit;
* construction of the residual stochastic kernel in a Doeblin split; and
* composition of the large-horizon selection with the scalar reader
  contradiction.

Those finite interfaces are now checked over the kernel rational field with
explicit lists and no Mathlib imports. The real proof below uses exactly the
same finite identities and then invokes only finite-dimensional completeness
where an actual limit is required.

## 2. Actual iid machine mixture

Let `A` be the finite input alphabet and `U` the finite allocated state set.
For each symbol `a`, let

\[
 K_a(i,j)\ge0,
 \qquad
 \sum_jK_a(i,j)=1.
\]

The private program randomization is already included in these rows. For an
input law `p`, define

\[
 P(p)_{ij}=\sum_{a\in A}p_aK_a(i,j).                 \tag{2.1}
\]

Finite distributivity gives

\[
 \sum_jP(p)_{ij}
 =\sum_a p_a\sum_jK_a(i,j)
 =\sum_ap_a=1.                                       \tag{2.2}
\]

Thus (2.1) is precisely the one-step ordinary-state transition matrix of the
iid machine. The checked theorem is
`FinitePacketRatMachineSemantics.mixedKernel_row_sum`.

If every `p_a` is strictly positive, then

\[
 P(p)_{ij}>0
 \quad\Longleftrightarrow\quad
 K_a(i,j)>0\text{ for some }a.                       \tag{2.3}
\]

The reverse implication follows from one positive summand. For the forward
implication, all summands are nonnegative, so a positive finite sum contains a
positive summand. This is checked as
`mixedKernel_support_iff`. Consequently every positive input has the same
support graph, and its reachable restriction from the prescribed initial
state is common and closed.

Let `p^0` be the positive reference and suppose a candidate law satisfies

\[
 p_a\ge c\,p_a^0\qquad(a\in A)                       \tag{2.4}
\]

for some `c >= 0`. Then termwise multiplication by the nonnegative
symbol-conditioned entry gives

\[
 P(p)_{ij}\ge cP(p^0)_{ij}.                           \tag{2.5}
\]

This is `mixedKernel_dominance`. On the protected segment

\[
 p_u=u p^0+(1-u)q,
 \qquad u\in[\lambda,1],
\]

equation (2.4) holds with `c = lambda`. This domination is a conclusion of the
constructed positive alternative, not an additional theorem hypothesis.

## 3. Fixed-length paths and a common matrix power

Let `states` be an explicit covering list of one terminal class and let `K` be
a nonnegative kernel on it. Suppose every relevant edge has weight at least
`gamma >= 0`.

The checked graph theorem first erases loops from any path and produces a
listed path of length strictly less than `states.length`. If the kernel has a
self-loop of weight at least `gamma` at the target, append copies of that loop
until the path length is exactly

\[
 r=|\text{states}|-1.                                 \tag{3.1}
\]

For a listed path

\[
 a=s_0\to s_1\to\cdots\to s_r=b,
\]

one term in the finite expansion of the matrix power is

\[
 \prod_{k=0}^{r-1}K(s_k,s_{k+1})\ge\gamma^r.          \tag{3.2}
\]

All other terms are nonnegative. Hence

\[
 K^r(a,b)\ge\gamma^r.                                 \tag{3.3}
\]

The module
[`FinitePacketRatPathMinorization.lean`](../../formalizations/Scientific/Inference/FinitePacketRatPathMinorization.lean)
proves this without matrices or `Finset`: `kernelPow` is an explicit recursive
list sum, and `uniform_kernelPow_minorization` is exactly (3.3). The same module
proves by double-sum interchange that a stochastic kernel has stochastic finite
powers:

\[
 \sum_bK^r(a,b)=1.                                    \tag{3.4}
\]

This removes a previously implicit premise from the Doeblin argument.

For the actual recurrent class, lazify

\[
 L(p)=\frac{I+M(p)}2.                                 \tag{3.5}
\]

The stationary equations of `L(p)` and `M(p)` are equivalent. Every lazy
self-loop is at least `1/2`. If the positive reference class edge is at least
`rho`, equations (2.5) and (3.5) give the candidate lazy lower bound

\[
 \gamma=\frac{c\rho}{2}.                              \tag{3.6}
\]

The checked `path_to_lazy_minorization` transports every reference support path
to a path satisfying (3.6). No aperiodicity of the original class is used.

## 4. Constructing the Doeblin split

Suppose a stochastic kernel `B` and probability row `nu` satisfy

\[
 B(i,j)\ge\omega\nu_j,
 \qquad 0\le\omega<1.                                 \tag{4.1}
\]

Define

\[
 D(i,j)=\frac{B(i,j)-\omega\nu_j}{1-\omega}.           \tag{4.2}
\]

The numerator is nonnegative. Finite row summation gives

\[
 \sum_jD(i,j)
 =\frac{1-\omega}{1-\omega}=1,                        \tag{4.3}
\]

and rearrangement gives the exact split

\[
 B=\omega\mathbf1\nu+(1-\omega)D.                    \tag{4.4}
\]

These implications are checked by
[`FinitePacketRatDoeblinConstruction.lean`](../../formalizations/Scientific/Inference/FinitePacketRatDoeblinConstruction.lean).
Its theorem `exists_kernelPow_doeblin_split` composes (3.3)--(3.4) with
(4.1)--(4.4). For the uniform row on a class of size `m`, take

\[
 \nu_j=\frac1m,
 \qquad
 \omega=m\gamma^{m-1}.                                \tag{4.5}
\]

Because every row of `L^{m-1}` sums to one and every entry is at least
`gamma^(m-1)`, one automatically has `0 < omega <= 1`. If equality holds, the
power already has every row equal to `nu`; otherwise the checked split applies
directly. The endpoint `omega = 1` is therefore simpler, not an omitted case.

For every signed zero-mass row `z`, the verified supplied-split theorem in
`FinitePacketRatPoissonDoeblin` now applies to the constructed split:

\[
 zB=(1-\omega)zD,
 \qquad
 \lVert zB\rVert_1\le(1-\omega)\lVert z\rVert_1.       \tag{4.6}
\]

Thus the new module discharges the earlier abstract `hsplit` and `hRrows`
premises from actual finite paths and stochastic rows.

## 5. Real stationary existence and positivity

Fix one actual real terminal class. The finite support graph is strongly
connected. Equations (2.5), (3.3) and (4.4) apply verbatim over `Real`: they use
only finite sums, multiplication, order and division by the positive scalar
`1 - omega`. The checked rational declarations are exact audits of these
finite steps; no density or rational approximation transfers the theorem.

Choose any probability row `v`. From (4.6),

\[
 \lVert vL^{(k+1)r}-vL^{kr}\rVert_1
 \le(1-\omega)^k
      \lVert vL^r-v\rVert_1.                          \tag{5.1}
\]

The geometric series is summable, so `vL^{kr}` is Cauchy in the finite real
simplex. Let its limit be `sigma`. Finite multiplication is continuous, hence

\[
 \sigma L^r=\sigma.                                   \tag{5.2}
\]

The row `sigma L` is another probability row fixed by `L^r`. Applying (4.6) to
the difference of any two fixed probability rows proves uniqueness, so

\[
 \sigma L=\sigma.                                     \tag{5.3}
\]

Equation (3.5) then gives `sigma M = sigma`. From the minorization,

\[
 \sigma=\sigma L^r\ge\omega\nu,                       \tag{5.4}
\]

so every coordinate is strictly positive. Singleton classes use their unique
probability row. This proves existence, normalization, stationarity,
positivity and uniqueness without Perron--Frobenius, compact subsequences,
aperiodicity or a directed cofactor.

The directed-tree formula remains a complementary certificate. It constructs
the same row by finite polynomial weights over every linearly ordered field.
Uniqueness identifies the lazy and tree rows whenever both are available.

## 6. Finite exit and transient occupation

Let `Q` be the transient block and

\[
 \ell_i=1-\sum_jQ_{ij}\ge0                            \tag{6.1}
\]

its one-step exit probability. Define recursively the probability of exit
within `n` steps and the survival mass after `n` steps. The new path module
proves the exact finite identity

\[
 \operatorname{exitWithin}_n(i)
 +\operatorname{survival}_n(i)=1.                     \tag{6.2}
\]

Suppose every transient state has a path of entries at least `gamma` to a
state whose leak is at least `gamma`, and every target used for padding has a
self-loop at least `gamma`. The same one-path term argument gives

\[
 \operatorname{exitWithin}_{|T|}(i)
 \ge\gamma^{|T|}.                                     \tag{6.3}
\]

Combining (6.2)--(6.3),

\[
 \gamma^{|T|}+\operatorname{survival}_{|T|}(i)\le1.    \tag{6.4}
\]

The checked declarations are `uniform_exit_minorization` and
`uniform_survival_boundary`.

For the actual machine, use the lazy transient kernel

\[
 \widetilde Q=\frac{I+Q}{2}.                           \tag{6.5}
\]

Every transient state has a simple path to positive leak by the checked
terminal graph decomposition. Domination by the positive reference gives a
common positive `gamma` on the protected segment. Equation (6.4) therefore
gives, for `t = |T|`,

\[
 \widetilde Q^t\mathbf1
 \le(1-\eta)\mathbf1,
 \qquad \eta=\gamma^t>0.                              \tag{6.6}
\]

Over `Real`, (6.6) makes

\[
 y=\sum_{k\ge0}\xi_T\widetilde Q^k                    \tag{6.7}
\]

absolutely convergent. It satisfies

\[
 y=\xi_T+y\widetilde Q.                               \tag{6.8}
\]

Since `I - widetilde Q = (I - Q)/2`, the row

\[
 x=\frac12y                                             \tag{6.9}
\]

satisfies

\[
 x=\xi_T+xQ.                                          \tag{6.10}
\]

If `z=zQ`, then also `z=z widetilde Q`. Iterating (6.6) forces `z=0`; hence
the signed solution is unique. Nonnegativity follows directly from (6.7).
This gives occupation existence, nonnegativity and uniqueness over the actual
real kernel without a candidate-point inverse.

The cemetery-tree cofactor remains a finite alternative proving
`det(I-Q)>0`. The rational module `FinitePacketRatOccupation` separately
checks nonnegativity and uniqueness from a supplied solution and positive exit
paths. Neither route is discarded.

## 7. Carta, fibra y entropía

The canonical chart uses the reference occupation row, all but one terminal
class flux, and all but one stationary coordinate per terminal class. Its
displayed feature count is

\[
 |T|+(c-1)+\sum_j(|C_j|-1)=s-1.                       \tag{7.1}
\]

The new results discharge the numerical premises used at every positive point
of this fibre:

* support and block decomposition are common by (2.3);
* the preserved balance row is the actual occupation row by uniqueness from
  Section 6;
* the preserved positive stationary row is the actual normalized class row by
  uniqueness from Section 5; and
* the path and Doeblin constants may depend on the protected segment but add no
  affine equation.

The inherited checked rational chart verifies, for explicit finite lists, the
affine feature identity, positivity of the interior segment, preservation of
normalization and recovery of the omitted stationary coordinate. Its historical
receipt had a truncated source hash; the exact unchanged source has therefore
been checked once under a new unambiguous receipt. The real multiple-class
assembly remains the written specialization described above.

On the fixed-atom slice, ordinary affine elimination gives endpoint support at
most the actual affine rank plus one. The positive mixture with the uniform
tail stays inside the same fibre. Shannon's selector inequality and support
entropy then give

\[
 H(p^0)-H(p^\lambda)
 \ge w\left((1-\lambda)\log_2\frac Nm-h_2(\lambda)\right).            \tag{7.2}
\]

The inherited checked rational entropy module verifies the final strict scalar
gap conditional on the displayed entropy and dyadic premises. The logarithm,
selector inequality, real reference root and strict dyadic choice remain real
analytic obligations, not consequences of the rational receipt.

## 8. Residues, harmonic packet and ordinary time

The complete-law residual route remains available: bounded simple paths in the
time-reversed class kernel give an explicit `L1` estimate. The binary decision
contradiction needs less. The canonical global harmonic--Poisson construction
forms `a,h` satisfying

\[
 Pa=a,
 \qquad
 (I-P)h=g-a,
 \qquad
 \xi a=\Pi_g.                                         \tag{8.1}
\]

For the ordinary-time laws `mu_t = xi P^t` and the finite average `b_H`, finite
telescoping gives

\[
 b_Hg-\Pi_g=\frac{(\xi-\mu_H)h}{H}.                   \tag{8.2}
\]

The rational explicit-list theorem
`global_harmonic_poisson_boundary_scaled` checks the algebraic implication from
the supplied harmonic/Poisson and finite-boundary premises. The real existence
of `a,h` follows from Sections 5--6 or from the complementary tree/invertibility
route.

When there are `c` terminal classes, Poisson solutions are not unique merely
up to one global constant. Their differences form the `c`-dimensional harmonic
kernel of `I-P`: arbitrary constants on the terminal classes extend uniquely
through the transient block. Ground one representative coordinate in each
terminal class to select a definite column `h^r`; its oscillation is finite
because the state set is finite. A different gauge adds a harmonic column `q`,
and

\[
 (\xi-\mu_H)q=\xi q-\xi P^Hq=0.                       \tag{8.3}
\]

Thus the exact boundary identity is gauge invariant, while any displayed
oscillation constant belongs to the stated representative-normalized gauge.
This is the corrected canonical interface; no global-constant uniqueness is
used by the finite contradiction.

The original `limsup` contract is used only as follows. After fixing the null
and alternative laws, choose `zeta=(1-2 delta)/4`. The two pointwise limsups
give individual finite cutoffs `T0,T1`. Averaging from time zero pays exactly
the finite-prefix penalty `(T0+T1)/H`. No common cutoff over all input laws is
assumed.

The new module
[`FinitePacketRatTemporalCutoff.lean`](../../formalizations/Scientific/Inference/FinitePacketRatTemporalCutoff.lean)
checks the finite arithmetic after those cutoffs are supplied. Its lower theorem
shows that `n` eventual terms each at least `c` contribute at least `n • c`
despite an arbitrary nonnegative early prefix. Its upper theorem charges at
most one per early term and at most `d` per eventual term. Thus the prefix
penalty used by the canonical proof is no longer an informal averaging step.
Only the topological implication from a pointwise `limsup` bound to an eventual
bound for each fixed law remains outside the checked scope.

The inherited rational horizon and reader declarations check the scalar
Archimedean selection and final contradiction. The recovered wrapper
`selected_horizon_reader_contradiction`, now checked under its own receipt,
composes them. Its mean lower and upper bounds are explicit premises; it does
not silently strengthen `limsup` to an all-time risk assertion.

## 9. Matching upper construction

The upper construction is not reimplemented here. The exact C5 sources

* `formalizations/reverse_hierarchical_entropy/FiniteTraceKernel.lean`; and
* `formalizations/reverse_hierarchical_entropy/LiteralStateBOS.lean`

already verify, in their receipt's exact scope:

* finite complete-trial normalization and path masses;
* ranked concatenation of finite traces;
* literal finite-state coding and cardinality;
* simulation of the trace by the compiled state machine;
* scaled ordinary-time risk transfer; and
* a BOS-shaped compiler with an initial state, one-symbol transition and fixed
  decoder.

Those sources are attributed to C5 and are reused by reference. The remaining
upper obligations are analytic and instantiational: the real geometric
first-hit law, binomial entropy bias, conditional concentration, exact schedule
premises, Markov tail bound and connection of those probabilities to the
finite trace weights. The canonical written source supplies these arguments;
the C5 receipt does not claim them as kernel verified.

The threshold transfer itself is finite: running the estimator at accuracy
`epsilon/3` and thresholding at
`alpha log_2 n - epsilon/2` gives strict margins on both promises without
adding states.

## 10. Formal evidence added by this continuation

Five exact-source checks were performed under Lean 4.33.1, one thread, no swap,
`warningAsError`, 805306368 bytes of cgroup memory and a 28-second process
limit. Exact previously verified dependency objects were reused; inherited
sources were not rebuilt or recounted.

| Module | Checked declarations | Source SHA-256 |
|---|---:|---|
| `FinitePacketRatMachineSemantics` | 4 | `da94d79efd5a59bd759c5ee998fefeca46f55818b37d70ce5424da9ab95000cd` |
| `FinitePacketRatPathMinorization` | 5 | `76cfe538dff8d862ba88c7e66030b7d35f9bda0e2f3e978b31228ead8be17118` |
| `FinitePacketRatDoeblinConstruction` | 2 | `1514b507d7cf51873ec1fb555b3d385857fca48c688a0ae110421dc6f19a43cc` |
| `FinitePacketRatFiniteReader` | 1 | `2062148c5caece94831a7395db2c9fd9d56b80181501c10bb79aa49472f0d536` |
| `FinitePacketRatTemporalCutoff` | 2 | `096be9a60b14a29282cafffc0bb5d21319c9dac679d2f87f02af3bd3afc75599` |

The exact rational chart source was also rechecked once to repair an ambiguous
historical receipt field; seven declarations passed. Every printed declaration
above reports only `propext`, `Classical.choice` and `Quot.sound`; no `sorryAx`
occurs.

Seven earlier rational modules are published byte-for-byte with their original
successful logs and receipts:

* `FinitePacketRatStationary`;
* `FinitePacketRatOccupation`;
* `FinitePacketRatResidual`;
* `FinitePacketRatChart`;
* `FinitePacketRatHorizon`;
* `FinitePacketRatEntropy`; and
* `FinitePacketRatReader`.

Their scopes remain narrow. In particular, rational checks do not transfer a
theorem to `Real` by density, and a checked chart with supplied packet data
does not construct the real reference rows or the sparse endpoint.

## 11. Remaining formal debt after the closure

The finite path, mixture, exit, split, Poisson pairing and selected-horizon
premises are no longer open. The remaining kernel work is now concentrated in
the following adapters.

1. **Generic ordered-field/real adapter.** Re-express the finite list theorems
   over a lightweight supplied ordered-field law, or instantiate their finite
   proofs over `Real`, then add the Cauchy-limit arguments of Sections 5--6.
   A matrix library is unnecessary.
2. **Concrete multiple-class chart assembly.** Connect the checked terminal
   enumeration to the explicit feature list and compose the one-class rational
   chart pattern over all actual classes.
3. **Real affine sparsification.** Port the supported pivot and rank-to-direction
   interface without importing the blocked broad Mathlib graph, or use an
   approved compatible external theorem with exact provenance.
4. **Real entropy layer.** Formalize the reference root, fixed-atom entropy,
   selector inequality, support entropy and strict dyadic choice.
5. **Harmonic--Poisson existence.** Instantiate the real finite solve or build
   it by the same lazy contraction; the boundary identity itself is already
   checked.
6. **Topological `limsup` adapter.** Formalize only the standard implication
   from a pointwise `limsup` bound to an eventual bound for each fixed law. The
   finite prefix averaging, scaled risk arithmetic and horizon contradiction
   are already isolated and checked in their respective finite interfaces.
7. **Upper analytic port.** Instantiate the verified C5 finite compiler with
   the real trial probabilities, concentration and schedule.

The directed cofactor is no longer on the critical path. It remains a useful
finite algebraic certificate and a potential route to an ordered-field theorem
without completeness.

## 12. Adversarial checks and hypothesis economy

The new interfaces expose the hypotheses that cannot be removed.

* Without a path to positive leak, `Q=[1]` has nonunique occupation solutions.
* Without splitting into actual terminal classes, `M=I_2` has nonunique
  stationary probability rows.
* Without positive mixing back from the reference, the sparse boundary may
  lose support and every uniform path constant may vanish.
* Without lazification, an irreducible periodic class need not admit the common
  padded self-loop horizon used by the contraction proof.
* Without paying the two finite prefixes, a pointwise `limsup` premise does not
  imply an all-horizon decision bound.

Each of these is already forced or handled by the actual construction. No new
assumption is added to the principal theorem.

## 13. Source and priority boundary

The targeted source dossier accompanying the canonical theorem compares the
original BOS problem, the finite-memory uniformity and bias-estimation papers,
constant-word entropy estimators, and the classical finite Markov, tree,
Doeblin, Poisson, Caratheodory and Shannon ingredients. This continuation adds
no new priority claim. Its scoped contribution is formal closure of the finite
minorization and machine-semantics interfaces and a sharper statement of the
remaining real boundary.

The negative literature search is not exhaustive. A certified novelty or
resolution claim still requires an independent review of the exact full
composition and broader comparison with differently named finite-statistics,
finite-memory testing and contemporaneous unpublished work.

Accordingly, CSP-0028 remains `OPEN_SUPPORTED`; the theorem remains a
`WORKING_PROOF`; and the new sources are kernel-verified only in the exact
finite rational scopes recorded by their receipts.
