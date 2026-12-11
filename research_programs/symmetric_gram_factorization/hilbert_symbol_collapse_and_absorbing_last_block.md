# Gram width over unramified Galois rings: an explicit unit Hilbert symbol, an absorbing last block, and an O(1)-symbol lift minimization

**Status.** WORKING_PROOF: a written proof, with no formal verification and no independent review. Sections 2, 3 and 6 are unconditional. Sections 4, 5 and 7 are conditional on Theorem A of [GW] and on the unimodular classification (U) that [GW] cites. No priority is claimed: the formula of Lemma H is presumably classical, and it is proved here only to keep the note self-contained.

## 0. Results

**Setting.** Let q = 2^f, W = W(F_q), K = Frac W, R = GR(2^s, f) = W/2^sW. For a symmetric matrix A over R, ν(A) is the least m such that A = CC^T for some C ∈ R^{n×m}.

Theorem A of [GW] states the following. [GW] is commit `ced814e`; it was recovered unchanged to `main` in pull request #71, and B7's recovery note says the recovery is not a full mathematical review.

  ν(A) = r + min_{L ∈ Λ(A)} ( t_rat(L) + π(L) ).

We use the notation of [GW] verbatim: Jordan blocks A_j, precisions p_j = s − j, active rank r, γ = Σ_{j odd} r_j mod 2, admissible lifts Λ(A), invariants (d, c), deep part L', piece types E/A/O, rigidity, and the parity bit π with clauses (π0)–(π2).

1. **Lemma H (unconditional).** For units u, v of W,

     (u, v)_K = (−1)^{Tr(ℓ(u)ℓ(v))},

   where ℓ(u) ∈ F_q is the residue of (u^{1−q} − 1)/2. Moreover (2, u)_K = (2, N_{K/Q_2}u)_{Q_2} and (2, 2)_K = 1. The proof uses a single Steinberg relation. Every Hilbert symbol of K therefore costs poly(f) bit operations.
2. **Theorem 1 (conditional).** Let s ≥ 2, and let the precision-one block A_{s−1} be nonzero and nonalternating of rank k. Then:
   - (a) ν(A) ≤ r + 2;
   - (b) if k ≥ 3, then ν(A) = r + γ.

   So a nonalternating last block of rank at least three absorbs every rational and parity obstruction except glue parity. Bound (a) is attained.
3. **An unconditional regression table over Z/4 (§6).** For k = 0, 1, 2, 3, 4, ν(H ⊥ 2I_k) = 5, 5, 5, 6, 6. Both bounds are proved by hand, with explicit factors. The excess ν − r runs 3, 2, 1, 1, 0, so it is not monotone under orthogonal sum, although ν is.
4. **Theorem 2 (conditional; answers Q5 of [GW]).** The minimization over Λ(A) is decided with O(1) Hilbert-symbol evaluations and square-class tests, uniformly in f. With Lemma H, this computes ν(A) in time polynomial in n, s and f. Enumerating the lift classes of the last block directly would take 2^{f+2} steps.

## 1. Notation and the residue map ℓ

**Notation.**
- F_q is the residue field, and τ: F_q → W is the Teichmüller lift. μ = τ(F_q^×) is the group of (q − 1)-th roots of unity.
- U = W^×/W^{×2}.
- (a, b) is the Hilbert symbol of K, and e = (−1, −1) = (−1)^f.
- δ = 1 − 4ρ, with Tr_{F_q/F_2}(ρ̄) = 1.
- Facts F1–F3 are from [LI, §3] and F4 is from [GW, §1].
  - F1: norm functoriality.
  - F2: K(√δ)/K is unramified, so (δ, u) = 1 for every unit u and (δ, 2) = −1.
  - F3: 1 + 4c ∈ W^{×2} iff Tr(c̄) = 0.
  - F4: (z, u) = 1 for every unit u iff z ∈ {1, δ}K^{×2}.
- The Hasse–Witt invariant is c = Π_{i<j}(a_i, a_j).

**Definition.** Every unit factors uniquely as u = ζ(1 + 2a), with ζ ∈ μ and a ∈ W. Put ℓ(u) := ā ∈ F_q.

**Lemma 1.1.** ℓ: W^× → F_q is a surjective homomorphism with kernel {1, δ}W^{×2}. Also u^q ≡ τ(ū) (mod 4), so ℓ(u) is the residue of (u^{1−q} − 1)/2.

*Proof.*
1. *Homomorphism.* (1 + 2a)(1 + 2b) ≡ 1 + 2(a + b) (mod 4).
2. *Kernel.*
   - First, μ ⊂ W^{×2}: q − 1 is odd, so ζ = (ζ^{q/2})².
   - Next, (1 + 2W)² ⊂ 1 + 4W. Conversely, 1 + 4W ⊂ {1, δ}W^{×2}. Indeed, if Tr(c̄) = 0, then 1 + 4c is a square by F3. If Tr(c̄) = 1, then (1 + 4c)/δ ≡ 1 + 4(c + ρ) (mod 8), and Tr(c̄ + ρ̄) = 0.
   - Hence ker ℓ = μ(1 + 4W) = {1, δ}W^{×2}.
3. *The second description.* (1 + 2a)^q ≡ 1 (mod 4) because q ≥ 2, so u^q ≡ ζ^q = ζ (mod 4). ∎

## 2. Lemma H: the unit Hilbert symbol

**Lemma H.**
- (i) For u, v ∈ W^×, (u, v) = (−1)^{Tr(ℓ(u)ℓ(v))}.
- (ii) (2, u) = (2, N_{K/Q_2}u)_{Q_2} = (−1)^{(N(u)² − 1)/8}, and (2, 2) = 1.

*Proof.* (ii) is F1, together with (2, 2) = (2, −1) = (−1, 2^f)_{Q_2} = 1. For (i):

1. **A bilinear form on F_q.** The symbol is bimultiplicative and symmetric. By F2, ker ℓ = {1, δ}W^{×2} pairs trivially with every unit. So B(ℓ(u), ℓ(v)) := (u, v) is a well-defined symmetric F_2-bilinear form B: F_q × F_q → {±1}.
2. **B is nondegenerate.** Suppose B(α, ·) ≡ 1, and pick u with ℓ(u) = α. Then (u, w) = 1 for every unit w. By F4, u ∈ {1, δ}K^{×2}. Since u is a unit, u ∈ {1, δ}W^{×2} = ker ℓ, so α = 0.
3. **One Steinberg relation.** Fix α ≠ 0 and put a = τ(α). Then a ∈ W^{×2}. For t ∈ W, put w = (1 + 2a)(1 + 2t)².
   - Then w ∉ {0, 1}, and 1 − w = −2a(1 + 2b) with b = (t + t²)(1 + 2a)/a. Hence b̄ = (t̄² + t̄)/α.
   - Since a and (1 + 2t)² are squares, (w, 1 − w) = 1 gives 1 = (1 + 2a, −2)·B(α, b̄).
   - At t = 0 we have b̄ = 0, so (1 + 2a, −2) = 1.
   - Therefore B(α, (t̄² + t̄)/α) = 1 for every t̄ ∈ F_q.
4. **Artin–Schreier.** {t̄² + t̄ : t̄ ∈ F_q} = ker Tr_{F_q/F_2}. So the hyperplane {β : Tr(αβ) = 0} lies in {β : B(α, β) = 1}. By step 2, the latter is also a hyperplane, so the two are equal. ∎

**Checks.**
- For f = 1, Lemma H is (u, v)_{Q_2} = (−1)^{ε(u)ε(v)}.
- For f = 2, write ω for a primitive cube root of unity in W.
  - (1 + 2ω, 1 + 2ω²) = (−1)^{Tr(1)} = 1, and (−1, −1) = (−1)^{Tr(1)} = 1 = e.
  - (2, 1 + 2ω) = (2, 3)_{Q_2} = −1, since N(1 + 2ω) = 3.

**Byproduct.** (1 + 2τ(α), −2) = 1 for every α ∈ F_q.

**Cost.** Computing ℓ(u) needs u^q mod 4 (f squarings in GR(4, f)), one product and one trace in F_q. Computing N(u) mod 8 is the determinant of an f × f multiplication matrix over Z/8. Then

  (2^a u, 2^b v) = (2, v)^a (2, u)^b (u, v),

and every Hilbert symbol of K costs poly(f) bit operations, given unit parts mod 8. The Hasse–Witt invariant of ⟨2^{j_1}u_1, …, 2^{j_n}u_n⟩ costs O(n) operations in F_q. Its unit part is (−1)^{Tr(e_2(ℓ_1, …, ℓ_n))}, and e_2 is updated incrementally by e_2 ← e_2 + ℓ_{i+1}e_1.

## 3. Lemma D: character systems on U

Put 𝒦 = K^×/⟨δ⟩K^{×2}.

**Lemma D.** The Hilbert symbol induces a perfect pairing U × 𝒦 → {±1}, and both groups have F_2-dimension f + 1.

Let z_1, …, z_m ∈ K^× and η_1, …, η_m ∈ {±1}. Then {u ∈ U : (z_i, u) = η_i for all i} is empty unless the η_i respect every multiplicative relation among the z_i in 𝒦. If they do, it is a coset of size 2^{f+1−ρ}, where ρ is the rank of ⟨z_1, …, z_m⟩ in 𝒦.

*Proof.* The Hilbert pairing on K^×/K^{×2} (dimension f + 2) is perfect. U is a hyperplane in it, and by F4 its annihilator is ⟨δ⟩. The rest is linear algebra over F_2. ∎

## 4. Lifts with a free precision-one block (conditional on (U))

By [GW, §5.2 (U3)], Λ(A) consists of the lattices L = F_τ ⊥ 2^{s−1}M, where:
- τ runs over at most two classes. This is the δ-twist of the precision-two block A_{s−2}, when that block is odd.
- M runs over all unimodular lattices of rank k = r_{s−1} with the parity of A_{s−1}.

**Realizable invariants of an odd last block.** By (U), an odd unimodular M is determined by (D, ε) = (d(M), c(M)) ∈ U × {±1}. The realizable pairs are:
- k = 1: {(D, 1)}.
- k = 2: {(D, ε) : ε = 1, or −D ∉ {1, δ}W^{×2}}. Indeed c(⟨u_1, D/u_1⟩) = (u_1, −D). By F4 this character of u_1 is nontrivial iff −D ∉ {1, δ}W^{×2}.
- k ≥ 3: all of U × {±1}.
  - Take M = ⟨u_1⟩ ⊥ ⟨u_2, u_3⟩ ⊥ I_{k−3} with D_2 := u_2u_3 = D/u_1. Then c(M) = (u_1, D_2)(u_2, −D_2).
  - Choose u_1 with ℓ(u_1) ≠ ℓ(−D). Then −D_2 ∉ ker ℓ, so u_2 ↦ (u_2, −D_2) is a nontrivial character, and both signs occur.

An even M is H^{k/2} or H^{k/2−1} ⊥ P_α [GW, (U2)].

**Invariants of L.** Put c' = 2^{s−1}, Δ_0 = d(F)c'^k, C_0 = c(F)(d(F), c'^k) and z_0 = d(F)c'^{k−1}. Use the scaling rule c(aV) = c(V)(a, d(V))^{dim V − 1}(a, a)^{C(dim V, 2)}, together with (c', c') = 1. This gives

  d(L) = Δ_0 D,  c(L) = C_0 · ε · (z_0, D).

With the definition of t_rat in [GW, §2], this yields:
- t_rat(L) = 0 ⟺ Δ_0D ∈ K^{×2} and ε = C_0(z_0, D);
- t_rat(L) ≤ 1 ⟺ ε = C_0(Δ_0, −1)(−z_0, D);
- t_rat(L) = 3 ⟺ Δ_0D ≡ −1 and ε = −e·C_0(z_0, D).

## 5. Theorem 1: an absorbing last block (conditional on Theorem A)

**Theorem 1.** Let s ≥ 2, and let A_{s−1} ≠ 0 be nonalternating of rank k.

- (a) ν(A) ≤ r + 2.
- (b) If k ≥ 3, then ν(A) = r + γ.

*Proof of (a).*
1. Fix a branch τ. If γ = 1, then v(d(L)) is odd, so d(L) ≠ −1 and t_rat(L) ≤ 2.
2. If γ = 0 and d(L) ≡ −1, replace D by Dw for a nonsquare unit w. This is still realizable: use ⟨Dw⟩ for k = 1, or multiply one diagonal entry by w. Then d(L) ≢ −1, and again t_rat(L) ≤ 2.
3. For such an L:
   - if t_rat(L) ≤ 1, then t_rat + π ≤ 2;
   - if t_rat(L) = 2, then π(L) = 1 would need (π2), which requires L' = 0. But L' contains 2^{s−1}M ≠ 0, because s − 1 ≥ 1.

*Proof of (b).*
1. **Lower bound.** If γ = 1, every lift has v(d(L)) odd, so d ≠ 1 and t_rat ≥ 1. This is also the glue-parity law [GW, Cor. 5.2].
2. **Upper bound.** By §4, (D, ε) ranges over U × {±1}.
   - If γ = 0, then v(Δ_0) is even. Take the unit class D with Δ_0D ∈ K^{×2}, then the sign with ε = C_0(z_0, D). This gives t_rat = 0.
   - If γ = 1, take any D, and ε = C_0(Δ_0, −1)(−z_0, D). This gives t_rat = 1.
3. **The parity bit vanishes.** The piece list of L' contains the k ≥ 3 rank-one pieces of 2^{s−1}M. They have type E if s − 1 is even, and type O(·, s−1) if s − 1 is odd.
   - A rigid list has at most two pieces and no E-piece, so L' is not rigid, and (π0) fails. [GW] shows the verdict does not depend on the splitting.
   - L' is not a single piece, so (π1) fails.
   - t_rat ≠ 2, so (π2) fails.

   Hence π(L) = 0, and ν(A) ≤ r + γ. ∎

**Remarks.**
- Bound (a) is sharp. Over GR(4, 2), ν(H ⊥ ⟨2⟩) = 5 = r + 2 ([GW] Falsifier II). Over Z/4 the value is also 5 = r + 2 (§6).
- For A = 2^{s−1}B with B nonalternating of rank k ≥ 3, (b) gives ν = k + ((s − 1)k mod 2). Over Z/4, for example:
  - ν(2I_3) = 4, using the rows (1,1,0,0), (1,−1,0,0), (0,0,1,1); three columns are excluded by determinant parity;
  - ν(2I_4) = 4, using in addition (0,0,1,−1).

## 6. Unconditional regression over Z/4

Each value below is proved directly, without Theorem A.

**Rows with five columns (k = 1, 2).**

  x = (1,1,1,1,0),  y = (1,1,−1,0,1),  a = (1,−1,0,0,0),  b = (1,1,0,2,2).

Their Gram matrix mod 4 is H ⊥ ⟨2⟩ for {x, y, a}, and H ⊥ ⟨2, 2⟩ for {x, y, a, b}. The products are:
- x·x = 4, y·y = 4, x·y = 1;
- a·a = 2, b·b = 10;
- a·x = 0, a·y = 0, b·x = 4, b·y = 4, a·b = 0.

**Rows with six columns (k = 3, 4).**

  x = (1,1,1,1,0,0),  y = (1,1,−1,0,1,0),  a = (1,−1,0,0,0,0),
  b = (1,1,1,1,−1,1),  c = (1,1,0,2,2,2),  d = (1,1,1,1,−1,−1).

All 21 products were checked by hand:
- x·x = 4, y·y = 4, x·y = 1;
- a·a = 2, b·b = 6, c·c = 14, d·d = 6;
- every product between {x, y} and {a, b, c, d}, and every product between distinct members of {a, b, c, d}, is 0 or 4.

So {x, y, a, b, c} realizes H ⊥ 2I_3, and all six rows realize H ⊥ 2I_4.

**Lower bounds.**
- **ν(H) ≥ 5.** Odd squares are 1 mod 4 and even squares are 0 mod 4. So x·x ≡ #odd(x) (mod 4), and x·x ≡ 0 forces #odd(x) ≡ 0 (mod 4). The same holds for y. Since x·y is odd, x and y share an odd number of odd coordinates. With at most four columns, both would be entirely odd with four coordinates, and they would share four, which is even.
- **Monotonicity.** Restricting rows gives ν(A ⊥ B) ≥ ν(A).
- **k = 3.** Suppose a 5 × 5 matrix C has CC^T ≡ H ⊥ 2I_3. The Smith invariants of a lift G = C̃C̃^T are those of H ⊥ 2I_3 below 4, namely 1, 1, 2, 2, 2. So v_2(det G) = 3, while det G = (det C̃)².
- **k = 4.** The rank gives ν ≥ 6.

| k | r | ν(H ⊥ 2I_k) over Z/4 | ν − r |
|---|---|---|---|
| 0 | 2 | 5 | 3 |
| 1 | 3 | 5 | 2 |
| 2 | 4 | 5 | 1 |
| 3 | 5 | 6 | 1 = γ |
| 4 | 6 | 6 | 0 = γ |

Theorem A gives the same five values. The k = 2 entry was first predicted from Theorem A, with the minimum at the lift M = ⟨1, 3⟩, and only then checked by hand.

## 7. Theorem 2: the lift minimization costs O(1) symbols (conditional on Theorem A)

**Theorem 2.** Fix the Jordan data of A. Then min_{L∈Λ(A)} (t_rat(L) + π(L)) is decided by at most C_abs Hilbert-symbol evaluations and square-class tests, where C_abs is an absolute constant independent of f. Consequently ν(A) is computable in time polynomial in (n, s, f).

*Proof.*

1. **Branches.** There are at most 2 × 2 branches: the twist τ, and, for an alternating last block, the type of M. In an alternating branch the lift is fixed, and the predicates are evaluated directly.
2. **Odd last block: the predicates.** In an odd last-block branch the free datum is (D, ε) in the realizable set of §4.
   - The t_rat predicates of §4 are conjunctions of point conditions on D (D ≡ Δ_0^{−1}, or D ≡ −Δ_0^{−1}) with sign equations of the form ε = η·(w, D), where w ∈ {z_0, −z_0} and η is explicit.
   - π vanishes if L is odd [GW, Cor. B].
   - If L is even and either k ≥ 3 or s − 1 is even, π vanishes as in the proof of Theorem 1.
   - If L is even, s − 1 is odd and k ∈ {1, 2}, the last block contributes pieces O(u_i, s−1) with Π u_i = D. Rigidity and (π1) then reduce to two things: structural conditions that do not involve (D, ε) (the shape of the deep list of F, and d(U_0)), and membership of D, or of D·u' for the single fixed deep O-piece u' of F, in the explicit classes −δW^{×2} and −W^{×2}.
   - The realizability constraint for k = 2 is again a point condition: −D ∈ {1, δ}W^{×2}.
3. **The resulting Boolean combination.** Each predicate [t_rat + π ≤ T], for T ∈ {0, 1, 2}, is a Boolean combination of:
   - O(1) point conditions D ∈ P, where P is an explicit set of square classes;
   - O(1) character conditions (w_i, D) = η_i.
4. **Deciding existence of (D, ε).**
   - Test each explicit point directly.
   - Off P, Lemma D shows that the character conditions cut out either the empty set or a coset of size 2^{f+1−ρ}, with ρ ≤ 2. This coset avoids P iff its size exceeds the number of points of P that it contains. That number is found by testing the |P| = O(1) points.
5. **Costs.**
   - Jordan splitting: O(n³) operations in R, by symmetric pivoting [AKLL, Prop. 3.3].
   - Invariants of the fixed blocks: O(n) operations, by §2.
   - The minimization: O(1) symbols, each poly(f) by Lemma H. ∎

**Remarks.**
- This answers Q5 of [GW] affirmatively, in the conditional sense stated.
- The algorithm returns the value ν(A) and not a factor C. An explicit C needs an explicit isometry with I_m, and the cost of that isometry is not analyzed here, just as in [GW, §9].

## 8. The ramified case (Q1/Q4): scoped facts only

1. **What transfers.** Lemma 5.1 and Corollary 5.2 of [GW] hold over every finite chain ring of characteristic 2^s, as [GW] notes. Hence ν ≥ r + γ_π there.
2. **A feasibility constraint.** Let O = Z_2[√2] and π = √2.
   - Since (a + b√2)² = a² + 2b² + 2ab√2, the additive group generated by squares is Z_2 + 2√2·Z_2.
   - So every diagonal entry of CC^T lies in Z_2 + 2√2·Z_2 + π^N O.
   - In particular, ⟨π⟩ has no factorization over O/π^N for any N ≥ 2: the element π − a − 2√2b has π-valuation at most 1.
3. **A regression for Q4.** ν(⟨π³⟩) = 2 over O/π⁴. The factor C = (1 + π, 1) works, since (1 + π)² + 1 = 4 + 2π ≡ π³. One column fails, because squares have even valuation.
4. **What is missing.** No ramified closed form is claimed. The upper-bound half of Theorem A needs the classification of ramified dyadic unimodular lattices, with norm and weight invariants [O'Meara, §93]. That classification was not consulted here.

## References

- **[GW]** [*Exact Gram width over unramified Galois rings: rational invariants plus one parity bit*](exact_gram_width_unramified_parity_bit.md): §§1–2, 5.1–5.3, 6, 9 (Q1, Q4, Q5). The file is identical to its source commit [`ced814e`](https://github.com/ymkaddur/computer-science-problems/blob/ced814e111f37dbc414e6549b11f611efb063d3e/research_programs/symmetric_gram_factorization/exact_gram_width_unramified_parity_bit.md).
- **[LI]** *Last-ideal Gram width over all Galois rings*, commit [`090b26e`](https://github.com/ymkaddur/computer-science-problems/blob/090b26e84a2434693fa2b243347d38945d6c9da6/research_programs/symmetric_gram_factorization/last_ideal_gram_width_all_galois_rings.md): §3, facts F1–F3.
- **[AKLL]** J. An, J.-L. Kim, H. Liu, J. Luo, *Minimal factorization of symmetric matrices over finite chain rings*, arXiv:2612.11326v1, Prop. 3.3.
- O. T. O'Meara, *Introduction to Quadratic Forms*, §63 and §93. Theorem 93:16 is cited as recalled in [GW].
  - Secondary corroboration consulted: Hsia, Pacific J. Math. 31(1) (1969), [article p05](https://msp.org/pjm/1969/31-1/pjm-v31-n1-p05-p.pdf), which invokes 93:16 for unimodular lattices when 2 is prime, and [arXiv:2510.26652](https://arxiv.org/pdf/2510.26652), which restates it.
  - The book text itself was not consulted.
- J.-P. Serre, *A Course in Arithmetic*, Ch. III: Hilbert symbol, Steinberg relation.
