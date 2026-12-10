# Decision-certified marked quotients

## Scope

This note composes two exact interfaces that are often used separately:

1. a robust certificate that replaces a raw score vector by a protected decision mark; and
2. marked controlled lumpability, which characterizes when a state quotient preserves every finite public trace under adaptive policies.

The result is a precise criterion for omitting raw scores without weakening an adaptive downstream contract. It does not assert that a score model, neural network or external formalization has been executed. The historical Lean sources cited below were read as text; their source-reported kernel status was not replayed here.

## 1. Certified decisions from approximate scores

Let \(I\) be a finite decision set, let \(z\in\mathbb R^I\) be the exact score vector, and let \(\widehat z\) satisfy

\[
 \|\widehat z-z\|_\infty\le \varepsilon.
\]

Define the certified top-one mark

\[
 C_\varepsilon(\widehat z)=
 \begin{cases}
 i,&\widehat z_i>\widehat z_j+2\varepsilon\quad\text{for every }j\ne i,\\
 \bot,&\text{otherwise.}
 \end{cases}
\]

Here \(\bot\) means abstain or defer.

### Soundness

If \(C_\varepsilon(\widehat z)=i\), then \(i\) is the strict maximizer of the exact vector \(z\).

Indeed, for every \(j\ne i\),

\[
 z_i-z_j
 \ge (\widehat z_i-\varepsilon)-(\widehat z_j+\varepsilon)
 >0.
\]

### A sufficient completeness margin

If \(i\) is the exact winner and

\[
 z_i-z_j>4\varepsilon\qquad(j\ne i),
\]

then \(C_\varepsilon(\widehat z)=i\), since

\[
 \widehat z_i-\widehat z_j
 \ge z_i-z_j-2\varepsilon
 >2\varepsilon.
\]

The constants above separate soundness from completeness. A margin exactly \(2\varepsilon\) is not sufficient for strict preservation: opposite endpoint errors can create a tie.

The same construction applies to a top-\(k\) set by checking every member/nonmember contrast. More structured certificates may replace the sup-norm box. For example, a common additive component in all score rows cancels from every pairwise contrast, so it need not be bounded at all.

## 2. Pushforward of a marked controlled kernel

Let \(S\) be a state space, \(A\) an action space and \(Q\) a quotient state space with map

\[
 \phi:S\to Q.
\]

Suppose one controlled step emits a raw score record \(u\) together with the next state. Write

\[
 K_a(s;t,u)
\]

for the joint kernel from \(s\) to next state \(t\) and record \(u\) under action \(a\). The record includes whatever estimate and error certificate are needed to compute the decision mark

\[
 d=C(u)\in D\cup\{\bot\}.
\]

Define the pushed-forward certified kernel

\[
 \overline K^{C}_a(s;q',d)
 =\sum_{\phi(t)=q'}\ \sum_{C(u)=d}K_a(s;t,u).
\]

### Theorem — exact certified-trace quotient

The following are equivalent.

1. For every action \(a\), every two states \(s,s'\) with \(\phi(s)=\phi(s')\), every \(q'\in Q\) and every \(d\in D\cup\{\bot\}\),

   \[
   \overline K^C_a(s;q',d)=\overline K^C_a(s';q',d).
   \tag{1}
   \]

2. From any two representatives of the same quotient state, every finite trace of quotient states and certified decision marks has the same law under every policy adapted to the public quotient/decision history.

#### Proof

Condition (1) is precisely marked controlled lumpability for the pushed-forward mark \(C(u)\). Given a common public history, an adapted policy chooses the same distribution of actions in both systems. Condition (1) then gives the same joint law of the next quotient state and the next certified mark. Induction on the trace length proves sufficiency.

For necessity, choose a deterministic one-step policy that applies one fixed action \(a\). Equality of one-step public traces forces (1) for every \(q'\) and \(d\). \(\square\)

### Stopping-time consequence

Every bounded functional of the certified public trace at a bounded stopping time has the same law and expectation in the two systems. The stopping rule may depend on previous decisions and abstentions, because those marks are part of the preserved filtration.

## 3. What the theorem permits one to omit

The raw score law may differ inside a quotient fibre. It is enough that its pushforward through the exact protected mark \(C\) has the same actionwise joint law with the next quotient state. In particular:

- a common score shift may be discarded;
- score components invisible to all protected pairwise contrasts may be discarded;
- a low-precision base code may be used when the certificate accepts;
- refinement may be read only on ambiguous competitors;
- an abstention mark must be retained if later control depends on whether refinement was required.

This is a functional quotient, not raw-state restoration. If a later consumer uses probabilities, entropy, a sampled action, the full top-\(k\) ordering, a KL value, or a finer future refinement, that observable must be included in the mark before applying the theorem.

## 4. Two exact non-implications

### Small KL does not certify a decision

For every η>0 there exist two-class logits and a perturbation whose softmax KL divergence is below η while the top class flips. Consequently, KL can be useful as an average distributional control but cannot replace the pairwise decision certificate.

### A large Lipschitz bound does not imply local instability

A global product-of-norms bound is a sufficient upper bound on score motion. Its failure to fit below a margin is not evidence that the decision actually changes. A ReLU unit can have arbitrarily large weight norm while remaining locally constant on a whole neighbourhood. Certification and refutation therefore require opposite logical directions.

## 5. Feedback boundary

Terminal equality of a decision is insufficient when the decision controls the next action. The mark must be certified and published before any downstream branch reads it. Otherwise two systems can have the same terminal decision and different intermediate action histories.

This boundary is the decision-valued analogue of the distinction between terminal readers, fixed-policy traces and all-policy traces.

## 6. Portfolio transfer

- **CSP-0008.** If the stopped acquisition algorithm consumes only the accepted bit, completion state and accumulator update, raw scores may be replaced by certified marks only after checking actionwise equality of the joint next-quotient/mark law.
- **CSP-0028.** Its current finite occupation/Cesàro lower route does not need this stronger interface unless a transient certified decision becomes part of the contradiction.
- **CSP-0033.** A serial tester may quotient local likelihood vectors to a decision/abstention mark when the adaptive controller never reads the omitted score information. Duration and reward marks remain separate obligations.

No owner theorem is certified by this composition. It supplies a complete interface and a one-step falsifier for proposed instantiations.

## Source boundary

The exact contrast, common-mode, small-KL counterexample, margin and two-stage refinement statements were recovered from the historical `decision-quotient-bounds`, `lipschitz-decision-certificates` and `on-demand-precision-protocol` source bodies. Those sources report Lean 4 kernel checks at their pinned revisions. This note does not duplicate those declarations or claim a new kernel run; the new content is the composition with marked controlled lumpability and the resulting adaptive stopping interface.
