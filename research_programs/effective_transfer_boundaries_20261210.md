# Effective transfer boundaries for four portfolio dependencies

**Evidence cut:** 10 December 2026 UTC. These are source-aligned deductions and scope guards. They do not change canonical problem status or certify the underlying owner proofs.

## 1. CSP-0003: representability is a proof premise, not an algorithm input

Let `P_(a,b)(m,n)` be the potential matroid of Brakensiek–Chen–Dhar–Zhang and `BR_(a,b)(m,n)` the generic birigidity matroid. The two primary sources give

`BR_(a,b)(m,n) <= P_(a,b)(m,n)`

and, whenever `P_(a,b)(m,n)` is linearly representable,

`P_(a,b)(m,n) <= BR_(a,b)(m,n)`.

The second implication is Tyomkyn's freest-linearly-representable theorem. Hence representability, even proved existentially, gives equality of the two matroids.

Brakensiek et al.'s Algorithm 1 is already explicit: it constructs folded Reed–Solomon tensor-code matrices and computes exact ranks of polynomial-bit integer matrices. It does not require a representation of `P_(a,b)(m,n)` as input. Therefore

`existential representability of P_(2,2)  =>  matroid equality  =>  the existing deterministic algorithm is correct`.

The formation and coefficient height of a representation are not additional algorithmic debts on this particular implication chain. They would matter only for a different algorithm that consumes the representation itself.

### Falsifiers and remaining work

- A violated linear-rank inequality on a restriction of `P_(2,2)(m,n)` refutes representability and this route.
- Passing Ingleton, or any finite list of necessary inequalities, does not prove representability.
- The relevant target is the whole parameter family needed by the algorithm; isolated small instances do not establish the uniform result.
- The abstract maximality conjecture over nonrepresentable matroids has counterexamples and is stronger than the premise used here.

## 2. CSP-0019: the unresolved algorithmic frontier depends on the ring encoding

The public finite-chain-ring source assumes commutative rings and gives a complete-DVR quotient presentation. The internal minimum-factor theorem assumes such a presentation is supplied effectively. The phrase “recover it from an arbitrary encoding” is therefore incomplete until the encoding is fixed.

For an explicit addition/multiplication-table encoding of a promised finite commutative chain ring `R`, the following basic structure is polynomial-time recoverable in the table length:

1. `u` is a unit iff a table scan finds `v` with `uv=1`; the nonunits form the unique maximal ideal.
2. Because the maximal ideal is principal, test each nonunit `x` by forming `(x)={rx:r in R}` and select a generator `pi` whose ideal is the full maximal ideal.
3. Repeated table multiplication gives the ideal chain `(pi^k)` and the nilpotency index.
4. Additive cosets form the residue field `R/(pi)`; its finite tables and a set-theoretic section are explicit.
5. Repeated addition of `1` gives the characteristic. Table search also gives a noncanonical digit expansion by solving successive equations `a=d+pi b`.

All loops are polynomial in `|R|`, hence polynomial in an input already containing `Theta(|R|^2)` table entries. This does not construct the mixed-characteristic DVR, a canonical Teichmüller system, good-BONG data or the local-field invariants used by the exact minimum theorem.

The genuine table-input frontier is narrower:

> Construct the required DVR/lift and representation invariants effectively from the recovered chain-ring structure, or compute the exact four-way width invariant directly in `R`.

For succinct encodings, polynomial in the table length says nothing about polynomial in `log |R|`. Canonical complexity claims must therefore state the encoding.

## 3. CSP-0008 and CSP-0028: a symbolwise stochastic quotient theorem

Let a finite randomized homogeneous machine have state set `S`, input alphabet `X`, transition kernels `K_x(s,t)` for each symbol `x`, fixed initial state `s_0`, and output `h:S->O`. Let `phi:S->Q` be a proposed quotient.

Assume:

1. `h` factors through `phi`;
2. for every symbol `x`, states `s,s'` in the same fibre of `phi`, and quotient block `B`,

   `sum_(t:phi(t)=B) K_x(s,t) = sum_(t:phi(t)=B) K_x(s',t)`.

Then the block sums define quotient kernels `Kbar_x`. For every input law `p`, the one-step kernel is

`K_p=sum_x p(x) K_x`,

and the same block identity holds. Induction on time gives

`phi_*(Law(M_t)) = Law(Q_t)`

for every `t` and every `p`, starting at `phi(s_0)`. Since the decoder factors, the complete output law agrees at every time. Consequently the ordinary-time limsup error used in CSP-0008 and every Cesàro-average decision risk agree exactly.

This is the finite strong-lumpability condition imposed separately on every input symbol. Its value here is the uniformity in the unknown iid law.

### Converse boundary

If the block identity fails for reachable states `s,s'`, a symbol `x` and a block `B`, then a single update on symbol `x` distinguishes the two representatives at quotient level. No statewise quotient preserving every representative and every input law exists.

This does not rule out a weaker fixed-initial trace equivalence: unreachable representatives or cancellations under one initial distribution can still produce the same observed process. It also does not imply a smaller machine can be formed cheaply.

### Portfolio consequences

- For a CSP-0008 upper construction, quotienting states while retaining the original ordinary-time risk is justified by the symbolwise condition. Matching only a stationary estimate or one terminal reader is insufficient without an additional convergence argument.
- For CSP-0028, equality of the limiting Cesàro output law is sufficient for the asymptotic testing contract, but it does not automatically preserve the finite-packet refinement. The finite-horizon contradiction requires the stronger time-indexed law or a quantitative approximation bound.
- The lower-bound proof for CSP-0028 does not need a quotient theorem merely because quotient language is available. The theorem is an admissible simplification interface, not the source of the lower bound.

## 4. Terminal-reader certificates do not imply state reduction

For a linear error recursion `E_t=F_t E_(t-1)+D_t` and terminal reader `q_t`, the adjoint recursion `w_(j-1)=F_j^T w_j` gives

`q_t^T E_t = w_b^T E_b + sum_(j=b+1)^t w_j^T D_j`.

This can yield an exact support bound for a declared independent-defect uncertainty set while storing less than a dense uncertainty matrix. It preserves one terminal obligation. It neither resets the hidden-state debt after the read nor proves equivalence for future readers.

The historical source also exhibits a regime in which a long directional certificate exceeds the dense-state byte count. Thus an exact certificate can be mathematically useful and physically or algorithmically uneconomic. Any transfer to finite-state estimation must specify the protected reader family, horizon, dependence among defects and formation cost.

## 5. Unified lesson

The four dependencies require different evidence:

| Problem | Missing bridge |
|---|---|
| CSP-0003 | A proof that the concrete potential matroid is representable, or a representability obstruction. |
| CSP-0019 | Effective lift/invariant formation under a specified ring encoding, after the commutative mathematical-domain bridge. |
| CSP-0008 | End-to-end construction under the exact ordinary-time estimator contract; a quotient is valid only with a law-preserving interface. |
| CSP-0028 | Independent review of the unknown-iid lower proof and exact connection to the original asymptotic risk; fixed-machine quotients are auxiliary. |

Calling all four “formalization debt” erases the mathematical distinction between existence, effective formation, stochastic law preservation and independent proof certification.

## Sources

- Brakensiek, Chen, Dhar and Zhang, arXiv:2510.13777v1, Section 5 and Theorem 5.2.
- Tyomkyn, arXiv:2609.16747v2, Theorem 1.2 and Corollary 1.4.
- An, Kim, Liu and Luo, arXiv:2612.11326v1, Lemma 2.4, Remark 1, Proposition 4.4 and Theorem 4.10.
- Berg, Ordentlich and Shayevitz, arXiv:2406.06312v3, exact finite-state risk model and Section VII.
- The attributed finite-state and finite-chain-ring working manuscripts and review records preserved in this repository.
