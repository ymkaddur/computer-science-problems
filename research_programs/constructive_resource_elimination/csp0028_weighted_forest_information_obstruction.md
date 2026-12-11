# CSP-0028 — coefficient-sensitive forest information and a dependency obstruction (B6, 2026-12-11)

**Status:** new written working proof, no independent review, formal kernel check, or certified resolution. Companion to the head-tilt and pairwise/row-gauge notes of PR 54. The factored positive polynomial representation comes from the earlier class-sensitive analysis (D's harmonic-fibre result and B6's reader difference and factorization), with the classical Markov-chain tree theorem. This supplement uses the actual coefficient probabilities, not merely the monomial supports.

## 1. A common probability space for accepting and rejecting coefficients

Use the positive input simplex and fixed reachable graph, with t transient states, mixed terminal classes C_j of size at least 2, costs d_j=|C_j|−1 and d=t+sum d_j. Let E be a tuple indexed by the eligible rows: one outgoing non-self edge for each transient row (collapse each terminal class to a destination), and one outgoing non-self edge or the missing-root mark ⊥ for each row in every mixed class. Its number m of coordinates satisfies d≤m≤2d when d>0. Constant-reader classes need no tree factor.

An admissible transient choice has no directed cycle in T, hence gives a forest rooted at terminal classes. The terminal reached from the fixed initial state identifies a class j (if the initial state is already in a terminal class, j is fixed). Each mixed-class choice is a directed spanning tree with exactly one missing-root mark. The weight of an admissible tuple is the product of its ordinary edge probabilities P_e under p; the absent-root weights are 1. Every such tuple has exactly d ordinary edge factors. The sums over tuples for which the identified terminal has accepting root, or has constant accepting reader, and its complement are exactly the A(p),Z(p) of the factored representation in the head-tilt note. The transient identity also follows by deleting the c−1 reset edges of each minimal-reset tree: all other absorbing classes have reset edges to the initial state, and the initial component must terminate in the root absorbing class. Conversely each such forest uniquely gives that reset tree. Thus there is no hidden multiplicity or root-dependent factor.

Normalize the positive weight sums by A+Z to get a probability law μ_p on E. Write Y=1 if the tuple contributes to A and 0 if it contributes to Z. Then Pr(Y=1)=R(p), the ordinary Cesaro reader. Conditional on E, label each occupied edge independently with law
    θ_{e,a}(p)=p_a K_a(e)/P_e.
At an aggregate transient edge use the aggregate K_a(e); at ⊥ use zero count contribution. This is exactly the expansion of products into the nonnegative homogeneous monomials. Consequently all expectations of label counts conditional on Y use the actual normalized polynomial coefficients.

For a head tilt i, write τ=ln t_* and p(τ) proportional to p_a exp(τ 1_{a=i}). Let R=R(p(τ)) and O=ln(A/Z). The d common normalization terms cancel. Differentiating the finite positive sums gives
    O'(τ)=Σ_v [ E(θ_{E_v,i}|Y=1)−E(θ_{E_v,i}|Y=0) ].       (1)
The sign is fixed by increasing head mass; it is the negative of the derivative in the previous note's tail-logit parameter. More generally a differentiable logarithmic tilt has row score Σ_a θ_{E_v,a} d(ln p_a)/dτ with the common normalization terms canceled across Y. This applies to pair and multi-head transfers.

For each eligible row let μ_v^+,μ_v^- be its marginal laws conditional on Y, and define the row-score span b_{v,i} as the maximum minus the minimum of θ_{e,i} over the union of their supports (including ⊥ with value zero where admissible). Let G_i(p)=Σ_v b_{v,i}². Then 0≤G_i≤m. Exact row-score cancellation applies if b=0. Zero-mass/oscillation duality (earlier harmonic-Poisson dual certificate at 85529fd9, blob 5e0db6b2eca2857d96110225f5696b1b5981df05, Theorem 2.1) yields directly
    |O'| ≤ Σ_v b_{v,i} TV(μ_v^+,μ_v^-).                     (2)

## 2. Information-theoretic bound: dependence, not raw incidence

All information quantities are in nats. Put
    TC(E)=Σ_v H(E_v)−H(E)=D_KL(μ_p || product_v μ_{p,v}).
For 0<R<1, Pinsker applied separately to μ_v^+ and μ_v^- relative to their mixture μ_{p,v} gives
    I(Y;E_v) ≥ 2 R(1−R) TV(μ_v^+,μ_v^-)².
Indeed TV(μ_v^+,μ_{p,v})=(1−R)TV(μ_v^+,μ_v^-) and the analogous factor for μ_v^- is R. Moreover
    Σ_v I(Y;E_v)=I(Y;E)+TC(E)−E_Y TC(E|Y)
                ≤ h(R)+TC(E).
Here Y is determined by E; no independence assumption on the forest law was made. Combining with Cauchy–Schwarz in (2) proves the new exact coefficient-sensitive derivative bound
    |O'(τ)|² ≤ G_i(p) [h(R(p))+TC(E_p)]/[2R(p)(1−R(p))].     (3)

This is a finite inequality valid for reducible and periodic machines on the positive graph. Its assumptions are explicit. It does not assert that a one-bit reader forces Σ_v I(Y;E_v)≤ln 2: that would drop the total-correlation term. For instance, if all m row variables equal the same fair bit Y, the left side is m ln 2, and TC=(m−1)ln 2. Thus repetition/correlation can carry the same reader information on many rows.

If on a tilt path the reader goes from ≥1−δ to ≤δ, let τ_1 be its first hitting of δ, and τ_0 its last hitting of 1−δ on [0,τ_1]. By continuity R∈[δ,1−δ] on that interval and O drops by 2 ln C, C=(1−δ)/δ. In particular
    2 ln C ≤ ∫_{τ_0}^{τ_1} sqrt{ G_i(p(τ))[h(R)+TC(E)]/[2R(1−R)] } dτ. (4)
This handles near-endpoint degeneracies of R correctly: only the interval bounded away from 0 and 1 is used.

A uniform bound G_i(h(R)+TC)≤2δ(1−δ)K²(ln n)² on the relevant compressed positive slices and head tilts, restricted to δ≤R≤1−δ, permits the head tilt τ=2 ln C/(K ln n) by the same strict-before-limit argument as PR 54. It yields the conditional multiplicative lower bound liminf d/B ≥ exp(2(1−α)ln C/K). It is enough to have this bound for one head on the required compressed paths. This criterion accounts jointly for actual edge-label scores and actual conditional forest choices, and can be much sharper than the raw degree d. No such bound has been proved universal.

## 3. Product-proposal interpretation: exact graph-conditioned cost

Construct an independent row proposal ν. In T choose each non-self edge with probability proportional to P_e (the positive outgoing off-diagonal total is nonzero). In each mixed class choose non-self edges with weights P_e and the absent-root option with a fixed common weight q_j>0, normalized separately in each row. Let V be the event that the transient choices form the forest and each mixed class has exactly one absent-root mark and a spanning tree. On V each class contributes exactly one q_j, and all per-row normalizers are constant. Consequently μ_p=ν(.|V) for every choice of the positive q_j. In particular
    D_KL(μ_p||ν)=−ln ν(V).
For any product ν, exact KL decomposition gives
    D_KL(μ_p||ν)=TC(E_p)+Σ_v D_KL(μ_{p,v}||ν_v).
Hence
    TC(E_p)≤−ln ν(V).                                      (5)
This is not an efficient enumeration claim or a guarantee of ν(V)>constant. The validity probability may be exponentially small, and tiny transition probabilities are allowed by the protected model. In an absorbing machine with constant-reader terminal classes and an acyclic transient graph (self-loops ignored), every choice is valid, so TC=0, independently of holding rates.

## 4. A quantitative near-minimal obstruction for **each** symbol

Fix α∈(0,1), ε>0, δ∈(0,1/2), E_0=ε ln 2, w=w_1 and B=(n−1)exp(−E_0/w) as in PR 54. Suppose a sequence of correct testers satisfies d=B+O(ln n). Write b=exp(−E_0/α)>0, so d/n→b. Then:

For **every head symbol i**, at some positive input on a head-tilt path of logarithmic length O(1/n) starting at a sparse compressed dominating witness, the reader is in [δ,1−δ] and the forest law satisfies
    TC(E_p) ≥ c n                                         (6)
for a constant c>0 independent of i and n sufficiently large. In particular every product proposal from §3 at that point has ν(V)≤exp(−c n). The point p and the witness may depend on i; no common input across all i is claimed.

Proof. Choose a constant M with 0≤d−B≤M ln n eventually. Tail compression at the uniform-tail null, separately for each i and a sufficiently small floor λ>0, yields R≥1−δ and entropy at most h(w)+w ln d+o(ln n/n), uniformly over these compressed witnesses by the mixture-entropy bound. The latter equals H_0^e−E_0+w ln(d/B)+o(ln n/n). Tilt increasing the head by τ=L/n, where L is a sufficiently large fixed constant depending on α,b,M. The new tail mass is v=w/[w+(1−w)e^τ], so w−v=(α(1−α)+o(1))L/n, and the entropy upper bound decreases by (α(1−α)+o(1))L ln n/n. Since w ln(d/B)≤(α M/b+o(1))ln n/n, take L>M/[b(1−α)] with strict slack, then choose the fixed positive floor for this n small enough. The tilted input is a strict entropy alternative, hence R≤δ. The MVT on the crossing interval of §2 gives a point p with |O'|≥2 ln C n/L and δ≤R≤1−δ. By (3), G_i≤m≤2d=O(n), and R(1−R)≥δ(1−δ), this implies (6) after subtracting h(R)≤ln 2. QED.

Thus near-optimality to additive logarithmic accuracy forces a **linear dependence budget** in the actual forest distribution on an input associated with every symbol. Maximal width or a large raw row-incidence count does not suffice. The doubly stochastic construction in the pairwise note has exact reader R=1/2; its O' vanishes even with full monomial support. The new necessary condition does not give sufficiency, and it does not bound d uniformly away from B.

## 5. Stronger additive improvement under a bounded dependence budget

Suppose for each n a correct tester admits a head i such that TC(E_p)≤Q for a fixed finite Q on all positive head-tilt paths of its relevant compressed tail witnesses, whenever δ≤R(p)≤1−δ. (A stronger, easier-to-state condition is this bound on the entire positive simplex.) In particular this holds with Q=0 for acyclic transient absorbing machines with constant terminal readers. Define
    W_n=sqrt{d_n (ln 2+Q)/(δ(1−δ))}.
By (3), m≤2d, and h(R)≤ln 2, |O'|≤W_n throughout each crossing interval. Thus a compressed dominating witness cannot drop to δ before head tilt τ*=2 ln C/W_n. Precisely as in PR 54, fixed τ<τ*, fixed sufficiently small floor, then the scalar limit τ↑τ* give
    h(v*)+v* ln min(d,n−1) ≥ h(w)+w ln B,
    v*=w/[w+(1−w)e^{τ*}].
At fixed parameters this implies
    liminf (d_n−B_n)/(sqrt(n) ln n)
      ≥ 2(1−α)ln C sqrt{ b δ(1−δ)/(ln 2+Q) }.             (7)
To check the expansion it suffices to take subsequences with d−B=O(sqrt(n)ln n); otherwise the claimed lower limit holds on the diverging subsequences. Then d/B→1, τ*=O(n^−1/2) and w−v*=w(1−w)τ*+O(n^−1). Subtracting the reference inequality and multiplying by B/w gives
    d−B+o(sqrt(n)ln n) ≥ B(1−w)τ* ln n+o(sqrt(n)ln n).
Substitute B/n→b and W_n/sqrt(n)→sqrt{b(ln 2+Q)/[δ(1−δ)]}. This proves (7). It is an architecture-sensitive additive gain of order sqrt(n)ln n, not a universal multiplicative gain.

The next quantitative problem is to convert (5)–(6) to a restriction on state count or to a smaller effective reader on all such graphs. Conditioning on rare global validity can itself induce linear dependence; without a new argument about the graph or exact coefficient weights one cannot discard this possibility. No claim is made that arbitrary Markov-chain trees have small TC. No model or computation was invoked; these are finite mathematical deductions relying on exact weighted sums, Pinsker, entropy identities and the previously proved class-sensitive compression. Formal DAG: forest/reset bijection → conditional coefficient expansion → finite log-derivative → oscillation duality → Pinsker and total correlation → strict crossing → entropy asymptotic. Every Lean and independent-review gate remains open for this supplement.
