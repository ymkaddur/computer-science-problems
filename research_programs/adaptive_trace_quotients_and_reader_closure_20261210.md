# Adaptive trace quotients, stopping times, and minimal reader closure

**Evidence and authorship cut:** 10 December 2026 UTC. This note gives elementary finite-state and linear-algebraic consequences of the exact contracts recovered in the historical NEXUS archives. It is a mathematical working contribution, not a claim of priority, formal verification, or canonical resolution of CSP-0008, CSP-0028, CSP-0033, or any other portfolio problem.

## 1. Controlled quotient theorem

Let `S`, `A`, `O`, and `Q` be finite sets. A controlled Markov system has transition kernels

`K_a(s,t) = P(S_(j+1)=t | S_j=s, A_j=a)`

for `a in A`, a quotient map `phi:S->Q`, and an observed output `h:S->O`. Assume first that `h` factors through `phi`.

For `s in S`, define the joint next observation/quotient mass

`J_a(s;o,q') = sum_(t: h(t)=o, phi(t)=q') K_a(s,t)`.

### Theorem 1 — adaptive trace preservation

Suppose that, for every action `a`, every two states `s,s'` with `phi(s)=phi(s')`, every `o in O`, and every `q' in Q`,

`J_a(s;o,q') = J_a(s';o,q')`.                                      (1)

Then the common value defines a quotient kernel `Jbar_a(q;o,q')`. For every randomized policy whose action at time `j` is a function only of the previously observed quotient/output/action history, and for every two initial states in the same quotient fibre, the complete finite history

`(phi(S_0),h(S_0),A_0,phi(S_1),h(S_1),...,A_(T-1),phi(S_T),h(S_T))`

has the same law at every finite horizon `T`.

#### Proof

The assertion is true at time zero because `h` factors through `phi`. Assume the two history laws agree through time `j`. Conditional on any common history, the policy assigns the same distribution to `A_j`. Conditional further on an action `a`, equation (1) assigns the same probability to every next pair `(o,q')`, independently of the representative of the current fibre. Multiplication by the common history probability and summation over histories and actions proves equality at time `j+1`. Induction proves the claim. `square`

The theorem also covers an output emitted during a transition rather than from the next state: replace `J_a` by the supplied joint kernel on `(output,next quotient)`. Merely matching the quotient transition while ignoring a correlated emitted symbol is insufficient.

### Corollary 2 — bounded stopping-time transfer

Under Theorem 1, let `tau<=T` be a stopping time measurable with respect to the protected history, and let `F` be any function of the stopped history. Then `F(H_tau)` has the same distribution, and hence the same expectation whenever finite, for initial states in the same quotient fibre.

#### Proof

For every value `j<=T`, the event `{tau=j}` and the value of `F(H_j)` are functions of the finite protected history. Theorem 1 equates their joint law. Sum over `j`. `square`

This corollary is the exact bridge needed when a finite-state estimator or tester reads at a data-dependent accepted time. A theorem only about a deterministic terminal time does not imply it.

### Proposition 3 — one-step falsifier and the fixed-initial caveat

If (1) fails for a reachable pair of representatives that can occur after the same protected history, then a policy choosing the offending action at that history distinguishes the next protected observation/quotient event in one step. Thus no statewise quotient preserving all such policies exists.

Failure of (1) at unreachable representatives is not, by itself, a falsifier of a weaker equivalence from one fixed initial distribution. Exact claims must therefore specify whether they are statewise, reachable-state, or fixed-initial.

## 2. A strict hierarchy of protected contracts

The following implications hold:

`state restoration => all-policy trace equivalence => fixed-policy trace equivalence => one terminal-reader equality`.

None of the converses is valid without extra hypotheses.

1. **Terminal versus trace.** Two deterministic runs may have outputs `(1,0)` and `(0,0)`. Their final output agrees, while their length-two trace does not.
2. **Fixed policy versus interventions.** Let hidden bit `b` be the state. A passive action emits `0` and preserves `b`; a reveal action emits `b`. The always-passive traces agree for `b=0,1`, but an allowed intervention distinguishes them immediately.
3. **Trace versus restoration.** Two raw states may induce exactly the same observation kernel under every allowed action while remaining distinct raw objects. Their protected traces agree under every adaptive policy, but no decoder of that trace can identify which raw state was present. If copying, rollback, or a new hidden-state reader later becomes part of the contract, the old quotient need not remain legal.

Consequently, a terminal-adjoint certificate, a Cesaro-law identity, a passive trace quotient, an intervention-stable quotient, and a rollback-capable representation are different mathematical obligations.

## 3. Minimal linear reader closure

Let `V` be a finite-dimensional vector space over a field `F`. Each action `a` applies a linear transition `A_a:V->V`. Let `R<=V*` be the row space of protected linear readers. For an action word `w=a_1...a_t`, write

`A_w = A_(a_t)...A_(a_1)`

and define the backward reader closure

`U(R) = span{ r A_w : r in R, w in A* } <= V*`.                 (2)

### Theorem 4 — least exact linear realization

The space `U(R)` is the least row subspace containing `R` and closed under right multiplication by every `A_a`. Its annihilator

`N = Ann(U(R)) = {x in V : u(x)=0 for every u in U(R)}`

is invariant under every transition. Hence all transitions and readers descend to `V/N`, and this quotient preserves every protected reader after every finite action word.

Moreover, among linear quotients with that property, `V/N` has minimum dimension, namely

`dim(V/N) = dim U(R)`.

#### Proof

Closure follows because `(r A_w)A_a` is another word reader, and minimality follows by induction from any invariant row space containing `R`. If `x in N` and `u in U(R)`, then `u(A_a x)=(uA_a)(x)=0`, so `A_a x in N`; the quotient transitions are well defined. Every word reader vanishes on `N` and therefore factors through the quotient.

Now let `P:V->W` be any linear representation preserving every word reader. If `x in ker P`, two states differing by `x` have the same representation, so every `rA_w` must vanish on `x`. Thus `ker P<=N`, and

`rank P >= codim N = dim U(R)`.

The quotient map `V->V/N` attains equality. `square`

### Corollary 5 — monotonicity and equality test

If `R_1<=R_2`, then `U(R_1)<=U(R_2)` and the minimum exact realization dimension cannot decrease when readers are added. Equality holds exactly when every new reader in `R_2` already belongs to `U(R_1)`.

This is the precise form of the historical warning that a small current reader family may admit a compact quotient while future readers reopen hidden directions.

## 4. Adaptive policies in deterministic linear systems

Suppose the observed outputs are exactly the protected linear readers. Equality modulo `Ann(U(R))` implies equality of the output after every fixed action word. Therefore an output-adaptive policy chooses the same next action in the two runs, and induction gives equality of the complete adaptive trace. The conclusion does not identify the original vector inside its annihilator coset and does not provide rollback.

For affine transitions `x |-> A_a x+b_a`, append a constant coordinate and apply Theorem 4 to the lifted linear system. The additional coordinate and the formation cost of the lifted operators remain part of the representation contract.

## 5. Portfolio consequences

- **CSP-0008.** An estimator quotient intended to preserve the ordinary-time risk uniformly over an unknown iid law must satisfy a law-preserving condition for every input symbol, or an equivalent reachable-state theorem. Preserving one terminal estimate is weaker.
- **CSP-0028.** A Cesaro-limit identity can suffice for the asymptotic decision contract, but the finite-packet refinement requires finite-time trace preservation or a quantitative approximation theorem. Theorem 1 supplies an exact sufficient interface, not the lower bound itself.
- **CSP-0033.** A deterministic tester compressed by a state quotient must preserve every symbol-conditioned transition relevant to the unknown distribution. Matching only one stationary law does not give a uniform tester.
- **Intervention and rollback problems.** Theorem 4 computes the exact linear closure for a declared action/reader grammar. Adding copy, restoration, hidden-state reads, or new actions changes that grammar and can strictly enlarge the quotient.

No implication here changes a canonical problem status. The remaining scientific work is to verify the exact interface used by each owner proof, including reachability, stopping-time measurability, approximation error, and representation-formation cost.

## Historical basis

The controlled quotient, response-law, intervention, Hankel-rank, reader-closure, terminal-adjoint, and restoration distinctions were reconstructed from the original NEXUS master and its exact embedded archives. Those archives contain numerical and finite-instance evidence in addition to general algebra. This note uses only the stated abstract contracts and the proofs above; it does not reclassify an archive experiment as a theorem about an unrestricted portfolio problem.
