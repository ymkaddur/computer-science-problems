# Marked semi-Markov quotients and stopping-normalization bias

**Evidence cut:** 10 December 2026 UTC. This is a mathematical working note. It refines finite-state interfaces used in CSP-0008, CSP-0028 and CSP-0033, but it does not certify any of those working claims or change a canonical problem status.

## 1. Marked controlled transitions

Let `S` be a finite state set, `A` a finite action set, `M` a finite mark set and

\[
K_a(s,t,m)\ge 0,
\qquad
\sum_{t,m}K_a(s,t,m)=1
\]

the probability of moving from `s` to `t` while emitting mark `m` under action `a`. A mark may contain the protected output, an episode duration, a reward, an acceptance bit, or any finite tuple of these objects.

Let `phi:S -> Q` be a proposed quotient. Define the marked quotient block law

\[
\overline K_a(s;q',m)
=
\sum_{t:\phi(t)=q'}K_a(s,t,m).
\tag{1}
\]

The public history at time `r` is the sequence of quotient states, actions and emitted marks through time `r`. A policy may randomize its next action as an arbitrary function of this public history.

## 2. Exact marked lumpability

### Theorem 1 — necessary and sufficient fibre criterion

The following statements are equivalent.

1. For every action `a`, every two states `s,s'` with `phi(s)=phi(s')`, every quotient block `q'` and every mark `m`,
   \[
   \overline K_a(s;q',m)=\overline K_a(s';q',m).
   \tag{2}
   \]
2. From any two states in the same fibre, every finite marked quotient trace has the same law under every public-history-adaptive policy.

#### Proof

Assume (2). The common value in (1) defines a marked transition kernel on `Q`. Suppose two executions have generated the same public history. The policy therefore chooses the same distribution of next actions. Conditional on each action, (2) gives the same joint law of the next quotient state and mark. Induction on the trace length proves statement 2.

Conversely, fix an action and use the deterministic one-step policy that chooses it. Equality of the one-step marked quotient trace laws gives (2) for every block and mark. Thus statement 2 implies statement 1.

### Corollary 2 — bounded stopping-time transfer

Let `tau<=T` be a stopping time for the public marked history. Under (2), every bounded function of the stopped history has the same law and expectation from states in the same fibre.

Indeed, its event `tau=r` and its stopped value are functions of one of finitely many protected trace cylinders. Theorem 1 gives equality on each cylinder.

### One-step falsifier

If two reachable representatives of one fibre assign different mass to one pair `(q',m)` under an action, that action distinguishes the representatives in one step. No limiting, stationary or Cesaro agreement can repair failure of the marked one-step condition when the protected contract includes that mark.

## 3. Fixed-policy semi-Markov reward needs less information

Full marked lumpability is stronger than necessary for one fixed stationary policy and one long-run expected reward.

Let the embedded quotient chain under a fixed stationary policy be finite and irreducible, with stationary row `pi`. At a visit to quotient state `q`, let an episode have integrable duration `H_q>0` and accumulated reward `G_q`. Put

\[
h(q)=\mathbb E H_q,
\qquad
g(q)=\mathbb E G_q.
\]

Under the ordinary finite Markov-renewal assumptions, the long-run reward per unit ordinary time is

\[
\boxed{
\frac{\sum_q\pi(q)g(q)}
     {\sum_q\pi(q)h(q)}
}.
\tag{3}
\]

The formula follows by applying the renewal-reward identity to returns to any embedded reference state, or by summing stationary expected episode rewards and durations over a long embedded trajectory and taking their ratio.

Consequently, a fixed-policy expected-rate proof can be transferred by preserving:

- the embedded quotient transition matrix;
- the expected duration vector `h`; and
- the expected reward vector `g`.

It need not preserve the complete duration/reward distribution. The complete marked law becomes necessary again when the next action, stopping rule, decoder or protected output depends on the realized duration or reward.

## 4. Same embedded chain, different ordinary-time law

Consider the deterministic embedded chain

\[
0\to1\to0\to1\to\cdots.
\]

Let its holding times be positive constants `h_0,h_1`. Its embedded path never changes, while its ordinary-time occupation law is

\[
\left(
\frac{h_0}{h_0+h_1},
\frac{h_1}{h_0+h_1}
\right).
\tag{4}
\]

Choosing `(h_0,h_1)=(1,1)` gives `(1/2,1/2)`, whereas `(1,M)` approaches `(0,1)` as `M` grows. Thus an embedded-state quotient alone cannot preserve ordinary-time Cesaro decisions.

## 5. Exact stopping-normalization identity

Let `N>0` be integrable, let `H` be integrable with `NH` integrable, and put

\[
G=NH,
\qquad
g=\frac{\mathbb E G}{\mathbb E N}.
\]

### Theorem 3 — ratio-of-expectations bias

\[
\boxed{
\mathbb E H-g
=-
\frac{\operatorname{Cov}(N,H)}{\mathbb E N}
}.
\tag{5}
\]

#### Proof

Since `G=NH`,

\[
g
=\frac{\mathbb E[NH]}{\mathbb E N}
=\mathbb E H+
\frac{\operatorname{Cov}(N,H)}{\mathbb E N}.
\]

Rearranging gives (5).

The identity states exactly when the two normalizations agree: they agree if and only if duration and normalized output are uncorrelated. Independence is sufficient but not necessary.

### Minimal falsifier

With probability one half take `(N,H)=(1,0)` and with probability one half take `(N,H)=(2,1)`. Then

\[
\mathbb E H=\frac12,
\qquad
\frac{\mathbb E[NH]}{\mathbb E N}=\frac23.
\]

Thus unbiased numerator and denominator estimates do not imply an unbiased normalized estimate.

## 6. Applications to the finite-state portfolio

### CSP-0033

The serial likelihood construction uses an embedded nearest-neighbour chain whose micro-episodes have state-dependent durations. Its ordinary-time decision proof must preserve the duration mass and decision-reward numerator in (3). Equality of endpoint duration factors is load-bearing. A quotient preserving only the embedded checkpoint chain is insufficient.

### CSP-0008

The reverse-hierarchy estimator uses stopped rejection episodes. For the absorbing ordinary-time guarantee, the estimator-specific proof must establish the correct stopped mark law, expected completion time and terminal error. If a proposed state quotient changes the distribution of accepted bits or completion marks, Theorem 1 gives a one-step or finite-trace falsifier even when the eventual output range is unchanged.

### CSP-0028

The working lower route uses a finite occupation/absorption packet and a common limiting Cesaro law. That argument does not require full marked trace equivalence. It must therefore be described as a Cesaro-packet construction, not as a transient all-policy quotient. A future upper construction with output-dependent stopping would require the stronger interface in Theorem 1.

## 7. Transfer boundary

The exact hierarchy is:

\[
\text{marked all-policy trace equality}
\Longrightarrow
\text{fixed-policy marked trace equality}
\Longrightarrow
\text{fixed-policy rate equality},
\]

provided the required integrability and finite-chain hypotheses hold. Neither converse is valid without additional assumptions.

This hierarchy is the reusable contribution. It does not supply the missing estimator construction, unrestricted lower bound, source-to-formalization port or independent certification for any CSP card.
