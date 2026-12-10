# Owner-level instantiations of marked episode quotients

## Scope

This note instantiates the marked semi-Markov interface in the three finite-state programmes where it is most relevant. The result is deliberately asymmetric:

- CSP-0008 uses stopped acquisition episodes and needs marks tied to accepted bits and ordinary completion time;
- CSP-0033 admits an episode-level reduction because its deterministic extractor equalizes endpoint holding laws;
- CSP-0028 uses an affine/harmonic packet rather than an episode trace, so marked lumpability is not the appropriate proof contract.

No owner theorem is certified here. The purpose is to identify exactly which hypotheses are satisfied, which data may be forgotten, and which obligations remain.

## 1. A fixed-length extractor factorization

Let `(G,B)` be one execution of a deterministic von Neumann extractor on an iid input stream. Assume

\[
\Pr\{G=g,B=b\}=\frac12\Pr\{G=g\}
\qquad(g\ge1,\ b\in\{0,1\}).
\tag{1}

Here `G` is its duration and `B` its fair output bit.

Run `m` successive extractions on disjoint fresh segments, obtaining `(G_r,B_r)`. Stopped-product freshness makes these pairs independent copies.

### Proposition 1.1

The bit vector

\[
(B_1,\ldots,B_m)
\]

is uniform on `\{0,1\}^m` and independent of the duration vector `(G_1,\ldots,G_m)`, hence independent of the total extraction duration

\[
T_m=\sum_{r=1}^mG_r.
\]

#### Proof

For every bit word `b` and duration vector `g`, independence of the copies and (1) give

\[
\Pr\{G_r=g_r,B_r=b_r\ \forall r\}
=2^{-m}\prod_r\Pr\{G_r=g_r\}.
\]

This factorizes into the uniform bit law and the duration law. Summing over all duration vectors with fixed total proves the last assertion. `\square`

### Corollary 1.2

If a macro-transition is a deterministic function of the extracted bit word, then its outcome is independent of the total extraction duration. Adding a fixed number of ordinary input reads preserves this independence.

The statement fails if the protocol stops extracting as soon as a gate fails or uses a data-dependent number of bits. Fixed phase length is a load-bearing hypothesis.

## 2. CSP-0033: serial likelihood checkpoints

The serial construction has embedded checkpoints `0,\ldots,m`. At an interior checkpoint it extracts one fair direction bit and consumes a fixed word of length `2K`. At both endpoints it extracts exactly the same total number of fair bits, ignores unused bits, and then consumes the same fixed word length.

Let one macro episode begin at a checkpoint and end at the next checkpoint decision epoch. Use the mark

\[
M=(Q',T,R),
\tag{2}

where `Q'` is the next checkpoint, `T` is ordinary duration, and

\[
R=d(Q)T
\]

is the occupation reward under the pre-update checkpoint decision `d(Q)`.

### Proposition 2.1

At the two endpoints:

1. the duration laws are identical;
2. duration is independent of the embedded transition outcome; and
3. the ordinary-time relative endpoint weights equal their embedded stationary weights.

#### Proof

Both endpoints execute the same number of extractor calls and the same number of fixed ordinary reads. Proposition 1.1 gives equality of duration laws and independence from every gate value computed from the extracted bits. The renewal-reward formula therefore multiplies both embedded endpoint weights by the same holding factor, which cancels in their ratio. `\square`

This proves more than equality of expected holding times. It justifies the exact endpoint cancellation used by the serial likelihood proof.

Interior checkpoints have a different holding law. They cannot be silently merged with endpoints. Their reject reward remains part of the denominator in the ordinary-time rate.

### Marked quotient contract

Microstates inside one checkpoint episode may be hidden at episode boundaries provided the actionwise joint law of `(Q',T,R)` is preserved. If later control observes only `Q'`, and the proof uses only the expected ordinary reward rate, preserving the embedded kernel together with

\[
h(q)=\mathbb E[T\mid q],
\qquad
g(q)=\mathbb E[R\mid q]
\]

is sufficient. Full marked-law equality is required again if a later policy branches on realized duration, extraction failure phase, or any intermediate mark.

## 3. CSP-0008: stopped conditional acquisition

At a completed trial boundary, the persistent macrostate records the layer, completed-trial count, success count, rounded accumulator and any remaining fixed schedule data. A trial selects a parent, waits for accepted observations, counts right-child observations and emits one trial bit.

The minimal public mark for the stochastic argument is

\[
M=(S',B,C),
\tag{3}

where

- `S'` is the next macrostate after the accumulator/counter update;
- `B` is the accepted trial bit; and
- `C` is the completion indicator when the episode can terminate the machine.

The rejected ordinary samples and the internal parent-wait path may be summed out because no later transition reads them. Stopped-product freshness proves that the next accepted observations have the required conditional iid law.

However, the original ordinary-time guarantee also uses completion time. For a transfer between machines, one must additionally preserve either:

1. the full duration mark `T`; or
2. exactly the weaker estimates actually consumed by the proof, namely the expected completion bound and the terminal bad-event probability.

Preserving only `(S',B,C)` proves the trial distribution, not the deterministic-time inequality

\[
\Pr\{\text{bad at time }t\}
\le \beta+\mathbb ET/t.
\]

### Proposition 3.1 — weakest certificate for the published deterministic-time bound

Suppose an absorbing implementation has completion time `T` and terminal bad event `E`, and for every deterministic time `t`

\[
\{\text{bad decoder at time }t\}
\subseteq
E\cup\{T>t\}.
\tag{4}
\]

Then the bound

\[
\Pr\{\text{bad at time }t\}
\le
\Pr(E)+\frac{\mathbb ET}{t}
\tag{5}
\]

depends only on the terminal bad probability and the first moment of `T`.

#### Proof

Take probabilities in (4), use the union bound, and then Markov's inequality

\[
\Pr\{T>t\}\le\frac{\mathbb ET}{t}.
\]

No higher moment or full duration law enters. \(\square\)

Thus a quotient or alternate realization need not preserve the complete duration distribution merely to inherit this particular sufficient finite-time guarantee. It is enough to preserve the terminal success law and an upper bound on the same expected completion time. Full duration-law equality is required only for a stronger claim such as exact finite-time risk, tail-optimality, or downstream control that observes realized duration.

### Owner-level falsifier

Two trial implementations can emit the same iid bit sequence and the same next macrostate while having different heavy-tailed completion times. They are equivalent for the embedded estimator and inequivalent for the stated ordinary-time finite-threshold bound.

## 4. CSP-0028: why marked traces are not the lower-proof object

The lower route fixes two positive input laws and constructs a common affine packet:

- transient occupation rows;
- terminal-class masses and stationary rows; or, in the sharpened proof,
- one common harmonic reader value and a finite Poisson boundary certificate.

It then compares Cesàro reader values at a sufficiently large deterministic horizon. No adaptive policy consumes realized episode marks. The correct contract is therefore

\[
\texttt{AFFINE/HARMONIC CESARO PACKET},
\]

not all-policy marked trace equivalence.

Promoting the proof to marked lumpability would add unnecessary hypotheses and could obscure its strongest feature: it works with a reader-specific scalar packet even when the complete transient laws differ.

## 5. Forward subspaces and backward readers

The current terminal-contraction source adds a horizon-independent primal certificate. Its relation to the reader-closure theorem is exact.

Let `F_{j+1}:V_j\to V_{j+1}` be linear and let `U_j\subseteq V_j` be subspaces. Write `U_j^\circ\subseteq V_j^*` for their annihilators.

### Theorem 5.1 — primal/dual closure

In finite dimension,

\[
F_{j+1}(U_j)\subseteq U_{j+1}
\quad\Longleftrightarrow\quad
F_{j+1}^*(U_{j+1}^\circ)\subseteq U_j^\circ.
\tag{6}

#### Proof

If the left side holds, `q\in U_{j+1}^\circ` and `x\in U_j`, then

\[
(F_{j+1}^*q)(x)=q(F_{j+1}x)=0,
\]

so `F_{j+1}^*q\in U_j^\circ`.

Conversely, if every annihilating reader pulls back to an annihilating reader, then every `F_{j+1}x`, `x\in U_j`, is annihilated by `U_{j+1}^\circ`. Finite-dimensional double-annihilator duality gives `F_{j+1}x\in U_{j+1}`. `\square`

Thus a forward-closed error subspace and a backward-closed invisible-reader family are two descriptions of the same quotient.

For logits, the pairwise contrast readers span the annihilator of the common-shift direction `\mathbb R\mathbf1`. Hence common-mode cancellation is the one-step instance of (6). A common shift may be discarded through time exactly when that direction is forward invariant, equivalently when the contrast reader space is backward invariant.

## 6. Transfer table

| Programme | Minimal protected object | What may be forgotten | What must remain explicit |
|---|---|---|---|
| CSP-0008 upper | next macrostate, trial bit/completion, freshness, terminal bad probability and expected-time certificate | rejected samples, internal wait path, and higher duration moments for the current Markov bound | full duration law only for stronger finite-time or duration-aware claims |
| CSP-0028 lower | affine/harmonic Cesàro packet and reader boundary | transient trace details and adaptive marks | feature rank, entropy separation, finite Poisson boundary |
| CSP-0033 serial upper | checkpoint kernel, endpoint holding factor, ordinary reward | extractor microstates and unused bits | unequal interior holding factors and boundary inputs |

The table gives proof interfaces, not canonical status changes.
