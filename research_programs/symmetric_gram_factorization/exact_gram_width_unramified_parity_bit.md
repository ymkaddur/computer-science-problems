# Exact Gram width over unramified Galois rings: rational invariants plus one parity bit

G7 (QLA_CS_LAB_7_G_20261211), 11 December 2026.
Status: **WORKING_PROOF**. This is written mathematics with G7 self-review and hand regressions only. No kernel, no computation, no independent human review yet.
It continues `last_ideal_gram_width_all_galois_rings.md` (commit 090b26e) and answers questions Q2 and Q3 of §9 there. Q1 (ramified rings) stays open; §5.1 and §9 give the parts that do carry over.

## 0. Result in brief

Let R = GR(2^s, f) and let A be a symmetric matrix over R with r nonzero invariant factors (the "active rank" of CSP-0019). Then ν(A) = r + t with t ∈ {0, 1, 2, 3}, and t is the minimum over the 2-adic lifts L of A of

  t(L) = t_rat(L) + π(L),

where:

- **t_rat** depends only on the determinant class d(L) and the Hasse–Witt invariant c(L) of L ⊗ K;
- **π(L) ∈ {0, 1}** is a parity bit. It can be 1 only when the unit-scale Jordan block of A is nonzero and alternating modulo 2. It then depends only on a rank ≤ 2 inspection of the deeper blocks.

Corollaries:

- **Rational attainment.** ν(A) equals its rational lower bound whenever A ≡ 0 (mod 2) or the unit block of A is nonalternating (Corollary B).
- **Refined window.** If the total rank of the odd-scale blocks is odd, then ν ∈ {r+1, r+2} (Corollary C).
- **Closed forms.** The unimodular sector has a closed form (Corollary D), and the last-ideal theorem of 090b26e follows as a special case (Corollary E).

The multiset of scales enters only through four things: the rational invariants (d, c) of the lift; one bit γ (the parity of the odd-scale rank); the lift freedom, which lives in the two least precise blocks; and a rigidity test on at most two pieces. The answer needs no Beli/BONG theory, no orbit or profile enumeration and no search over factors.

Falsifier I (§2) shows that some inspection beyond (r, γ, d, c, scale parities) is unavoidable. Over GR(2^s, 2) with s >= 4, ν(H ⊥ ⟨2, −2⟩) = 5 but ν(H ⊥ ⟨8, −8⟩) = 4, and these two matrices agree in every one of those invariants. Both values are proved by elementary arguments with explicit certificates, independently of the main theorem.

## 1. Setting and notation

- F = F_q, q = 2^f; W = W(F); K = Frac W; R_p = W/2^pW, so R = R_s.
- (a, b) is the Hilbert symbol of K, and e := (−1, −1) = (−1)^f.
- δ = 1 − 4ρ with Tr_{F/F_2}(ρ̄) = 1. For f odd we may take δ = −3.
- Facts F1–F3 are taken from 090b26e §3. We add one more:
  - **(F4)** For z ∈ K^×, (z, u) = 1 for every unit u if and only if z ∈ {1, δ}K^{×2}. Indeed, all units are norms from K(√z) iff K(√z)/K is trivial or unramified (local class field theory), iff z ∈ {1, δ}K^{×2}. In particular, if v(z) is odd then u ↦ (u, z) is a nontrivial character of W^×.

Lattice conventions:

- A **lattice** is a free W-module with a nondegenerate symmetric W-valued form x·y. Its invariants d(L), c(L) are those of L ⊗ K.
- L is **odd** if some x·x is a unit, and **even** otherwise. I_m is the standard lattice and H = [[0,1],[1,0]].
- P_α = [[2, 1], [1, 2α]] with Tr(ᾱ) = 1 is the even anisotropic plane. Over K it is the type-A plane A_δ of 090b26e Lemma 2, with invariants (d, c) = (−δ, −1).

**Jordan data.**

- A ≅ ⊥_{0<=j<s} 2^j A_j ⊥ 0 over R, where each A_j is unimodular over R_{s−j} [AKLL, Prop. 3.3].
- r_j = rank A_j, and r = Σ r_j is the active rank. The block A_j has *precision* p_j = s − j.
- The type of A_j (alternating or not modulo 2) is that of its residue form.

**Admissible lifts.** Λ(A) is the set of lattices L = ⊥_j 2^j U_j, where each U_j is a unimodular lattice whose Gram matrix reduces mod 2^{p_j} to a matrix congruent to A_j over R_{p_j}. For L ∈ Λ(A) write:

- **γ** = Σ_{j odd} r_j mod 2. It is the same for all lifts.
- **(d, c)** = (d(L), c(L)).
- L = U_0 ⊥ L', where U_0 is the unit-scale component (possibly 0) and L' = ⊥_{j>=1} 2^j U_j is the **deep part**.
- L is odd iff U_0 is odd, iff A_0 ≠ 0 is nonalternating mod 2. This too is the same for all lifts.

## 2. Statements

**Definition (rational defect).**

  t_rat(L) = 0 if (d, c) = (1, 1); else 1 if c = (d, −1); else 2 if (d, c·(d, −1)) ≠ (−1, −1); else 3.

**Definition (pieces, rigidity).** Split the deep part L' into pieces:

- each odd U_j (j >= 1) is split into rank-one pieces ⟨u⟩ by diagonalization (§5.2);
- each even U_j is split into planes H and P_α, using the normal form H^k or H^{k−1} ⊥ P_α.

A piece at scale 2^j has one of three types:

- **E**: H at any j; P_α at odd j; ⟨u⟩ at even j.
- **A**: P_α at even j.
- **O(u, j)**: ⟨u⟩ at odd j.

The deep part is **rigid** when its piece list is one of:

- ∅;
- {A};
- {O};
- {O(u_1, j_1), O(u_2, j_2)} with u_1u_2 ∈ −δW^{×2}, or with u_1u_2 ∈ −W^{×2} and min(j_1, j_2) = 1.

**Definition (parity bit).** π(L) = 1 iff L is even and one of the following holds:

- **(π0)** t_rat(L) = 0 and L' is rigid;
- **(π1)** t_rat(L) = 1, γ = 1, L' is a single piece O(u, j), and either d(U_0) ∈ −δW^{×2}, or d(U_0) ∈ −W^{×2} and j = 1;
- **(π2)** t_rat(L) = 2, γ = 0, L' = 0, and (d, c·(d, −1)) = (−δ, −1).

Otherwise π(L) = 0.

**Theorem A.** For s >= 1 and every nonzero symmetric A over GR(2^s, f) with active rank r >= 1,

  ν(A) = r + min_{L ∈ Λ(A)} ( t_rat(L) + π(L) ).

(For A = 0, ν = 0. The case r = 0 must be excluded: the formula would give 1, because the empty lattice I_0 is not odd. G7's self-review found this edge case.)

The verdicts "rigid" and (π1) do not depend on the splitting used. Each one is shown in §6 to be equivalent to an intrinsic property of L.

**Corollary B (rational attainment; answers 090b26e Q2).** Suppose A ≡ 0 (mod 2R), or the unit block A_0 is nonalternating mod 2. Then π ≡ 0 on Λ(A), and

  ν(A) = min{ m : some L ∈ Λ(A) has L ⊗ K ⊂ K^m }.

Every failure of rational attainment therefore comes from an alternating unit block, and costs exactly one column.

**Corollary C (refined AKLL window).** r + γ <= ν(A) <= r + 3 − γ. In particular, an odd total rank on the odd scales forces ν ∈ {r+1, r+2}. The value r + 3 can occur only when γ = 0.

**Corollary D (unimodular sector, closed form).** Suppose A is invertible mod 2, of rank r, and s >= 2.

- *(odd type, s >= 3)* (d, c) = (d(A), c(A)) is read from a diagonalization of A mod 8. Then ν = r if (d, c) = (1, 1); r+1 if c = (d, −1); r+3 if (d, c) = (−1, −e); r+2 otherwise.
- *(odd type, s = 2)* Take (d_0, c_0) for any lift. Then ν = r if c_0 = 1 and d_0 ∈ {1, δ}; r+1 if c_0 = (d_0, −1); r+2 otherwise. The value r + 3 never occurs.
- *(alternating, r = 2k)* The type is fixed by the Arf invariant of A mod 4:

| type | f odd, k ≡ 0 | f odd, k ≡ 1 | f odd, k ≡ 2 | f odd, k ≡ 3 (mod 4) | f even |
|---|---|---|---|---|---|
| H^k (Arf 0) | 2k+1 | 2k+3 | 2k+2 | 2k+1 | 2k+1 |
| H^{k−1} ⊥ P_α (Arf 1) | 2k+2 | 2k+1 | 2k+1 | 2k+3 | 2k+2 (k even), 2k+3 (k odd) |

  For s = 1, ν is r (nonalternating) or r + 1 (alternating); this is classical.

**Corollary E.** Theorem A with A = 2^{s−1}B reproduces every row of the last-ideal theorem of 090b26e. This is a second proof of the upper bounds: it uses gluing (§6) and the citation (U), and is independent of the E_8 and F_4 certificates.

**Corollary F (two-scale sector; answers 090b26e Q3).** Let s >= 3 and A = 2^{s−1}B_1 ⊥ 2^{s−2}B_2. Then ν(A) = r + min t_rat. It depends only on:

- the rank and type of B_1 mod 2;
- the class of B_2 mod 4 (which, for odd B_2, fixes the lift up to δ-twists of its diagonal pieces);
- the parity of s;
- Hilbert symbols over K.

For s = 2, a parity correction can occur only if B_2, the unit block, is alternating.

**Corollary G (shortest self-orthogonal extension).** Let G be a k×n matrix over R. The least ℓ for which some [G | Y] with ℓ extra columns satisfies [G|Y][G|Y]^t = 0 is ν(−GG^t). Theorem A evaluates it.

**Corollary H (no search).** Computing ν(A) needs:

- a Jordan splitting;
- the classes (d, c) of the blocks whose lift class is fixed;
- a minimization over the free blocks.

The free blocks are the last block, which has at most 2 classes if alternating and at most 2·|W^×/W^{×2}| = 2^{f+2} classes if not, and the δ-twist bit of an odd penultimate block. Each candidate costs O(1) Hilbert symbols and a test on at most two pieces. No matrices, profiles, orbits or BONGs are enumerated.

A finer claim is plausible: character arguments should reduce the minimization to O(1) symbol evaluations, uniformly in f. This is **not** written out here and is not claimed. Producing an explicit factor X is not covered: that needs an explicit isometry N ≅ I_m (§9).

**Falsifier I (scale depth matters).** Let f be even and s >= 4. Then

- ν(H ⊥ ⟨2, −2⟩) = 5, and
- ν(H ⊥ ⟨8, −8⟩) = 4.

Both matrices have r = 4, γ = 0, the same scale parities and (d, c) = (1, 1). So no formula in (r, γ, d, c, scale parities) alone is correct. Proof in §8.3.

**Falsifier II (rational attainment fails for an alternating unit block).** Let f be even and s >= 2. Then ν(H ⊥ ⟨2⟩) = 5, although the rational bound is 4. This is case (π1); see §8.3.

## 3. Lift reduction

For a lattice L, let μ(L) = min{ m : L embeds isometrically in I_m }.

**Lemma 3.1.** ν(A) = min_{L ∈ Λ(A)} μ(L).

*Proof.* Congruence and zero rows do not change ν, so take A = ⊥_j 2^j A_j and drop the zero block.

(>=) Let XX^t = A with X ∈ R^{r×m}. Lift X to X̃ over W, so G := X̃X̃^t = Ã + 2^s E, where Ã = ⊥ 2^j Ã_j and E is symmetric. Split off the scale-0 block G_00 = Ã_0 + 2^s E_00, which is unimodular. The off-diagonal part is 2^s E_01, so

  G ≅ G_00 ⊥ (G_11 − 2^{2s} E_10 G_00^{−1} E_01).

The remainder again has the form ⊥_{j>=1} 2^j Ã_j + 2^s E'. At the block of least remaining scale 2^{j_1}, the diagonal is 2^{j_1}(Ã_{j_1} + 2^{s−j_1} E'), and elimination changes the rest by terms in 2^{2s−j_1}W ⊂ 2^{s+1}W.

By induction G ≅ ⊥ 2^j U_j with U_j ≡ Ã_j (mod 2^{s−j}). So det G ≠ 0, the rows of X̃ are independent, and they span some L ∈ Λ(A) inside I_m.

(<=) Let L = ⊥ 2^j U_j ∈ Λ(A) embed in I_m. Choose bases of the U_j with Gram matrices G_j ≡ Q_j A_j Q_j^t (mod 2^{s−j}), and lift Q = ⊥ Q_j to GL(R). The coordinate matrix X̃ of the embedding satisfies X̃X̃^t = ⊥ 2^j G_j ≡ Q A Q^t (mod 2^s), so Q^{−1}X̃ mod 2^s factors A with m columns. ∎

## 4. Rational layer

**Lemma 4.1 (complements).** L ⊗ K embeds in K^{r+t} iff there is a t-dimensional space V' with d(V') = d and c(V') = c·(d, −1). Such a V' is then the orthogonal complement. It exists iff:

- t = 0 and (d, c) = (1, 1); or
- t = 1 and c = (d, −1); or
- t = 2 and (d, c(d, −1)) ≠ (−1, −1); or
- t >= 3.

So t_rat(L) is the least such t, and t_rat(L) <= 2 when γ = 1, because then v(d) is odd.

*Proof.* Spaces over K are classified by (dim, d, c), and c(V ⊥ V') = c(V)c(V')(d(V), d(V')). The existence conditions in dimensions 1, 2 and >= 3 are standard [O'Meara 63:23]. A binary space with d = −1 is hyperbolic, so it has c = 1. ∎

**Lemma 4.2 (unimodular lattices realizing a rational class).**

(a) A unary lattice ⟨u⟩ is odd, with invariants (u, 1).

(b) Odd binary lattices realize (d, 1) for every unit class d, and realize (d, −1) iff d ∉ −{1, δ}.

(c) Among even binary lattices, H gives (−1, 1) and P_α gives (−δ, −1). Every unimodular lattice on a binary space with invariants (−δ, −1) is even.

(d) Odd ternary lattices realize every (d, c) with d a unit class.

*Proof.* An odd unimodular lattice contains a vector of unit norm, which splits off. The orthogonal complement of a unimodular piece is unimodular. If that complement is even and nonzero, it contains a plane with Gram [[2a, 1], [1, 2b]]. In ⟨u⟩ ⊥ (that plane), with basis x, e, f:

- y = x + e has norm u + 2a, a unit;
- x − uf ∈ y^⊥ has norm u + 2bu², a unit.

So y^⊥ is odd, and odd unimodular lattices are diagonalizable. We record this for use in §5.

(b) c(⟨u, du⟩) = (u, −d). By (F4) the character u ↦ (u, −d) is nontrivial iff −d ∉ {1, δ}.

(c) The invariants are those of 090b26e Lemma 2. An odd binary lattice on a space with d = −δ is ⟨u, −δu⟩, which has c = (u, δ) = 1.

(d) c(⟨1, u, ud⟩) = (u, −d), which takes both values if −d ∉ {1, δ}. Otherwise use ⟨u, v, uvd⟩, which has c = (u, v)(uv, −d) = (u, v). Both values of (u, v) occur, for instance (u, −1) = −1 for a suitable unit u by (F4), since −1 ∉ {1, δ} by F3. ∎

## 5. Integral layer

### 5.1 Discriminant forms and the glue-parity law

**Definitions.**

- L^# is the dual lattice, D(L) = L^#/L, and b(x, y) = x·y mod W.
- If L is even, it has the quadratic refinement q(x) = x·x mod 2W.

**Standard facts.**

- Integral overlattices M ⊇ L correspond to totally isotropic subgroups H = M/L (b|_H = 0), and D(M) ≅ H^⊥/H.
- M is unimodular iff H = H^⊥.
- For L even, q(H) ⊂ W/2W, and M is even iff q|_H ≡ 0.
- A Lagrangian of D(M_1) ⊕ D(M_2) gives a unimodular lattice on KM_1 ⊥ KM_2 containing M_1 ⊥ M_2. The graph of an anti-isometry D(M_1) → D(M_2) is one such Lagrangian.

**Lemma 5.1 (anisotropic kernel).** Let O be any complete DVR with uniformizer π and finite residue field F of characteristic 2. Let D be a finite O-module with a nondegenerate symmetric form b to K/O, and suppose no x ≠ 0 has b(x, x) = 0. Then D = 0 or D ≅ O/π.

*Proof.*

1. If x has order π^a with a >= 2, put y = π^{a−1}x ≠ 0. Then b(y, y) = π^{2a−2}b(x, x) ∈ π^{a−2}O/O = 0. So D has exponent π, and D ≅ F^n with b = β/π for some F-bilinear β.
2. Since char F = 2, the map x ↦ β(x, x) is additive and Frobenius-semilinear. As F is perfect, x ↦ √β(x, x) is F-linear.
3. Its kernel consists of the isotropic vectors, so it is 0. Hence n <= 1. ∎

**Corollary 5.2 (glue parity).** Let H be a maximal totally isotropic subgroup of D(L). Then H^⊥/H is anisotropic. Its order is |D(L)|/|H|², and |D(L)| = q^{Σ j r_j}. So H^⊥/H has order q^γ, with γ = Σ_{j odd} r_j mod 2.

Hence L has a unimodular overlattice iff γ = 0. Otherwise every maximal overlattice is ≅ U' ⊥ ⟨2v⟩ with U' unimodular. This holds verbatim for ramified O with π-adic scales. It also gives, for every finite chain ring of characteristic 2^s with residue characteristic 2,

  ν(A) >= r + γ_π.

Indeed, if ν = r, then L ⊗ K ≅ K^r, so det L is a square and Σ j r_j is even.

### 5.2 The one classification input

**(U) [O'Meara §93].** Over unramified W, two unimodular lattices on the same quadratic space are isometric iff both are odd or both are even. (G7 recalls this as Theorem 93:16 there: when 2 is prime, unimodular lattices on one space are classified by their norm ideal. The theorem number is from memory and must be checked against the book.) For f = 1 this agrees with the 2-adic symbols of Conway–Sloane, ch. 15.

Consequences:

- (U1) Every odd unimodular lattice on a space ≅ K^m is ≅ I_m.
- (U2) Every even unimodular lattice is ≅ H^k or H^{k−1} ⊥ P_α.
- (U3) Lift classes of a block A_j, by precision p = p_j:
  - p = 1: all unimodular lattices of rank r_j and the same parity.
  - p = 2 and A_j odd ≅ diag(a_i) mod 4: exactly the lattices ⟨a_1ε_1, …, a_ρε_ρ⟩ with ε_i ∈ {1, δ}. A lift ≡ diag(a_i) mod 4 diagonalizes to ⟨a_i'⟩ with a_i' ≡ a_i mod 4, and 1 + 4W = {1, δ}W^{×2} by F2 and F3.
  - p = 2 and A_j even (the Arf invariant is read mod 4), or p >= 3: a single class. When p >= 3 and A_j is odd, the diagonal entries are fixed mod 8, and 1 + 8W ⊂ W^{×2}.

These are the only places where a local classification theorem is used. That theorem is the unimodular one, much weaker than Beli's representation theory.

### 5.3 Odd hulls and rigidity

**Lemma 5.3.** Let L be even with γ = 0. Then L has an odd unimodular overlattice iff D(L) contains an *odd isotropic element*: the class of some x ∈ L^# with x·x ∈ W^×. (Then q(x) is a nonzero element of W/2W.)

*Proof.* (⇐) Wx is totally isotropic. Extend it to a maximal totally isotropic H; by Corollary 5.2, H is Lagrangian. Then q|_H ≢ 0, so the overlattice is odd. (⇒) The overlattice is odd iff q|_H ≢ 0. ∎

**Discriminant forms of the pieces** (j >= 1):

- ⟨u⟩ at scale 2^j: q(x) = x²/(2^j u).
- H at scale 2^j: q(x) = 2^{1−j} x_1x_2.
- P_α at scale 2^j: q(x) = 2^{1−j}(4α−1)^{−1}N(x), where N(x) = αx_1² − x_1x_2 + x_2².

N is the norm form of the unramified quadratic extension. It maps primitive vectors onto W^×, and v(N(x)) = 2 min v(x_i).

**Lemma 5.4 (rigidity).** Let L' have all scales >= 1. D(L') contains an odd isotropic element iff its piece list is not rigid. The verdict is the same for every piece decomposition, because the property is intrinsic.

*Proof of existence.* q is additive on orthogonal summands, so it suffices to exhibit an element in one piece or a pair of pieces.

- **E1.** H at scale j: take x = (1, 2^{j−1}). Then q = 1.
- **E2.** P_α at odd j: take x = 2^{(j−1)/2}(1, 0). Then q = α/(4α−1), a unit.
- **E3.** ⟨u⟩ at even j: take x = 2^{j/2}. Then q = 1/u.
- **E4.** P_α at even j together with O(u', j'): take x = (2^{(j−2)/2}y, 2^{(j'−1)/2}). Then q = [(4α−1)^{−1}N(y) + 1/u']/2. Choose y primitive with N(y) = (4α−1)(2 − 1/u'), a unit; this gives q = 1. For two A-pieces, take N(y) = 4α−1 and N'(y') = 4α'−1 in the same way.
- **E5.** O(u_1, j_1) and O(u_2, j_2) with u_1u_2 ∉ −{1, δ}: take x = (2^{(j_1−1)/2}, 2^{(j_2−1)/2}y_2) with ȳ_2² = ū_2/ū_1. Then q = (1/u_1 + y_2²/u_2)/2 = (u_2 + y_2²u_1)/(2u_1u_2), and u_2 + y_2²u_1 ∈ 2W. If it were in 4W, then −u_2/u_1 ≡ y_2² (mod 4), so −u_1u_2 ∈ (1 + 4W)W^{×2} = {1, δ}W^{×2}, which is excluded. So q is a unit.
- **E6.** Three O-pieces always contain a good pair for E5. The product of the three pairwise products is a square, while a product of three classes from −{1, δ} lies in −{1, δ}, which contains no square.
- **E7.** O(u_1, j_1) and O(u_2, j_2) with u_2 = −u_1t² and min(j_1, j_2) >= 3: take x = (2^{(j_1−3)/2}, 2^{(j_2−3)/2}t(1 − 4h)) with h a unit. Then

    q = u_1^{−1}(1 − (1−4h)²)/8 = u_1^{−1}h(1 − 2h) ∈ W^×.

Exhaustion: any E-piece gives an element. An A-piece together with any other A- or O-piece gives E4. Only O-pieces: three or more give E6; two give E5, E7 or a rigid pair.

*Proof of non-existence for rigid lists.*

- ∅: trivial.
- {A} at even j: v(q(x)) = 1 − j + 2 min v(x_i) is odd, so q(x) is never a unit.
- {O}: a single term has odd valuation.
- Rigid pair. Each term x_i²/(2^{j_i}u_i) has odd valuation, so a unit sum needs equal valuations −(2m+1) and cancellation. Writing x_i = 2^{(j_i−2m−1)/2}y_i, this means y_1²/u_1 + y_2²/u_2 ∈ 2^{2m+1}W^×.
  - If u_1u_2 ∈ −δW^{×2}, the left side is u_1^{−1} times a norm from K(√δ), so it has even valuation.
  - If u_2 = −u_1t² and min(j_1, j_2) = 1, then m = 0, and the left side equals u_1^{−1}(y_1 − y_2/t)(y_1 + y_2/t). The two factors are congruent mod 2, so the product has valuation 0 or >= 2, never 1. ∎

## 6. Proof of Theorem A

By Lemma 3.1 and (U1), ν(A) = r + min_L τ(L). Here τ(L) is the least t such that some odd unimodular lattice N, on a space ≅ K^{r+t}, contains an isometric copy of L. By Lemma 4.1, τ(L) >= t_rat(L). Let M denote a unimodular overlattice of L when γ = 0, and a maximal overlattice U' ⊥ ⟨2v⟩ when γ = 1 (Corollary 5.2). We show feasibility at t_rat when π = 0, feasibility at t_rat + 1 when π = 1, and infeasibility at t_rat when π = 1.

**(C0) t_rat = 0.** Here γ = 0, since d = 1 has even valuation, and L ⊗ K ≅ K^r.

- If L is odd, M is odd; take N = M.
- If L is even and not (π0), then L' is not rigid. Since D(L) = D(L') with the same q, Lemmas 5.4 and 5.3 give an odd M. Take N = M.

**(C1) t_rat = 1.**

- **γ = 0.** Take N = M ⊥ ⟨d⟩. It is odd and lies on KL ⊥ ⟨d⟩ ≅ K^{r+1}.
- **γ = 1, L odd.** Write d = 2w. Every nondegenerate form on W/2 is isomorphic to ⟨1/2⟩: F is perfect, and −1 ≡ 1 here. So D(⟨2v⟩) is anti-isometric to D(⟨2w⟩). Their glue P is unimodular, and N = U' ⊥ P is odd because U' is.
- **γ = 1, L even, not (π1).** Put L'' = L' ⊥ ⟨2^b w⟩ with b odd. Then γ(L'') = 0 and L'' is not rigid:
  - if L' has at least 2 pieces, L'' has at least 3;
  - if L' = {O(u, j)}, then uw ∈ d(U_0)W^{×2}, because d = d(U_0)2^j u. Take b = 3 when d(U_0) ∈ −W^{×2} (then j >= 3, since (π1) fails) and b = 1 otherwise;
  - L' = ∅, or L' a single piece of type E or A, would contradict γ = 1. Such a piece has even rank at odd scales: H and P_α have rank 2, and an E-piece ⟨u⟩ sits at an even scale.

  An odd unimodular N'' ⊇ L'' exists, and N = U_0 ⊥ N'' lies on KL ⊥ ⟨d⟩.

**(C2) t_rat = 2.** Let V' be the binary space with invariants (d, c(d, −1)).

- **γ = 1.** Write d = 2w. Then V' ≅ ⟨u, 2wu⟩, which has c = (u, −2w). By (F4) this is a nontrivial character of u, so some unit u fits. Take N = U' ⊥ ⟨u⟩ ⊥ P, where P glues ⟨2v⟩ with ⟨2wu⟩. N is odd because of ⟨u⟩.
- **γ = 0, (d, c(d, −1)) ≠ (−δ, −1).** Lemma 4.2(b) gives an odd binary B on V'. Take N = M ⊥ B.
- **γ = 0, the class is (−δ, −1), L odd.** Take N = M ⊥ P_α.
- **γ = 0, the class is (−δ, −1), L even, L' ≠ 0.** Then L' ⊥ ⟨2, −2δ⟩ has at least 3 pieces, so it is not rigid, and it has an odd unimodular hull N''. Take N = U_0 ⊥ N''. Note that ⟨2, −2δ⟩ has invariants (−δ, −1).

**(C3) t_rat = 3.** Then γ = 0. Lemma 4.2(d) gives an odd ternary T on V'; take N = M ⊥ T.

**(C+) The next value is always feasible when π = 1.**

- Under (π0) we have (d, c) = (1, 1), so c = (d, −1) and (C1) with γ = 0 applies.
- Under (π1), (C2) with γ = 1 applies.
- Under (π2), (C3) applies; dimension 3 has no rational condition.

**Obstructions (π = 1 implies t_rat is infeasible).**

- **(π0).** N would be an odd unimodular overlattice of L. By Lemma 5.3, D(L') would then contain an odd isotropic element, which contradicts Lemma 5.4.
- **(π1).** Suppose N ⊇ L, with N odd unimodular of rank r + 1.
  1. U_0 splits off: N = U_0 ⊥ N_1, with N_1 unimodular of rank 2.
  2. Let Wf = N ∩ (KL)^⊥. Then f·f = 2^b w' with b odd and uw' ∈ d(U_0)W^{×2}.
  3. N_1 is a unimodular overlattice of ⟨2^j u⟩ ⊥ Wf. By (π1), the pair is rigid for every b: either uw' ∈ −δ, or uw' ∈ −1 with j = 1.
  4. So N_1 is even, U_0 is even, and N is even. Contradiction.
- **(π2).** L = U_0 is unimodular, so N = U_0 ⊥ B with B unimodular on V'. By Lemma 4.2(c), B is even, so N is even. Contradiction.

So τ(L) = t_rat(L) + π(L). Each π-condition has been shown equivalent to the intrinsic statement that τ(L) ≠ t_rat(L), so the condition does not depend on the splitting. ∎

## 7. Proofs of the corollaries

**B.**

- If L is odd, π = 0 by definition.
- If U_0 = 0 and L ≠ 0, then L = L' ≠ 0.
  - (π1) fails: it needs d(U_0) ∈ −{1, δ}, but d(U_0) = 1 and −1, −δ are nonsquares.
  - (π2) fails: it needs L' = 0.
  - (π0) fails: it needs t_rat = 0, i.e. d = 1. But a nonempty rigid list has d ≡ −δ (type {A}), odd valuation (type {O}), or d ≡ u_1u_2 ∈ −{1, δ} (rigid pair). None of these is a square.
- The minimum of t_rat is the rational bound, by Lemma 4.1.

**C.** γ = 1 gives t_rat ∈ {1, 2}, and π = 1 only under (π1), where t = 2. When γ = 0, t <= 3.

**D.**

- *Odd type.* L is odd, so π = 0. By (U3) the lift is fixed when s >= 3. When s = 2 it varies over d ∈ {d_0, δd_0} with c fixed, since (δ, unit) = 1. The value t_rat = 3 needs (d, c) = (−1, −e), and the δ-twist avoids that.
- *Alternating.* Here L' = ∅, which is rigid. So π = 1 exactly when t_rat = 0, or when t_rat = 2 with class (−δ, −1).
  - H^k has (d, c) = ((−1)^k, τ_k), with τ_k = e^{k(k−1)/2}.
  - Type A has ((−1)^k δ, −τ_k).
  - Example: type A with f odd and k ≡ 3 has (−δ, 1). Then t_rat = 2 with class (−δ, −1), and (π2) gives 2k + 3.

**E.** For s >= 2 the matrix A = 2^{s−1}B has U_0 = 0, so Corollary B applies. The rational minima are exactly the lower bounds of 090b26e Proposition 4. For s = 1, (π0) applies to the alternating type with t_rat = 0, which gives 2k + 1. This is the classical width.

**F.**

- For s >= 3, U_0 = 0, so Corollary B applies. By (U3), the lift data are B_1's type (p = 1) and B_2 mod 4 (p = 2).
- For s = 2, B_2 is the unit block, and (π0)–(π2) need it to be alternating.

**G.** The condition is GG^t + YY^t = 0, which says exactly that YY^t = −GG^t.

## 8. Hostile checks and regressions (4E protocol)

### 8.1 First error found and corrected

The first draft of Corollary D allowed the complement M at t = 2 to be any unimodular binary lattice on V'. It predicted ν(H² ⊥ P_α) = 8 over Z/4.

AKLL Example 4.2 proves ν = 9 for A_U ≅ H ⊕ H ⊕ [[2, 1], [1, 2]]. The error came from ignoring the requirement that N be odd. When L is even unimodular, M on the (−δ, −1) plane must be P_α, which is even.

The fix is clause (π2). It changed one case only: type A with f odd, k ≡ 3, or with f even, k odd. All other rows were re-checked after the fix.

Second and third corrections during drafting:

- P_α at an even scale gives no odd glue, because v(N) is always even. This became the rigid type {A}.
- Depth matters for rigid pairs. ⟨8, −8⟩ has an odd hull (E7), while ⟨2, −2⟩ has none. This became the clause min(j_1, j_2) = 1.

Fourth and fifth corrections, found in the self-review before publication:

- The first written certificate in §8.3 took y = (1, ω², ω)/(−3). That gives x·y = −1, not 1. It is now y = (1, ω², ω)/3.
- The edge case r = 0 (A = 0) was not excluded from Theorem A; see the remark after its statement.

Neither of these affected any other row.

### 8.2 Regression table

Each row gives ν from Theorem A and an independent check.

| ring | A | r | γ | ν | independent check |
|---|---|---|---|---|---|
| Z/4 | I_4 ⊥ 2I_2 (AKLL A_L) | 6 | 0 | 6 | AKLL Ex. 4.2 |
| Z/4 | H² ⊥ [[2,1],[1,2]] (AKLL A_U) | 6 | 0 | 9 | AKLL Ex. 4.2 |
| Z/4 | H | 2 | 0 | 5 | mod-4 weight count (x·x ≡ 0 forces 0 or 4 odd coordinates) |
| Z/4 | [[2,1],[1,2]] | 2 | 0 | 3 | rows (1,1,0), (0,1,1) |
| Z/4 | ⟨1⟩ ⊥ H | 3 | 0 | 5 | the H part already needs 5 |
| Z/4 | ⟨1⟩ ⊥ 2H | 3 | 0 | 5 | 4-column case analysis by parity of supports |
| Z/4 | ⟨1, 2⟩ | 2 | 1 | 3 | exhaustive mod 4 |
| Z/4 | ⟨3⟩ | 1 | 0 | 3 | squares mod 4 |
| Z/8 | ⟨7⟩ | 1 | 0 | 4 | squares mod 8 |
| Z/8 | ⟨2, −2⟩ | 2 | 0 | 3 | rows (1,1,0), (1,−1,2); two columns impossible |
| Z/16 | ⟨2, −2⟩ | 2 | 0 | 5 | hyperbolic plane; I_m isotropic only for m >= 5 |
| Z/8 | 4H, 4H², 4H⁴ | 2, 4, 8 | 0 | 3, 5, 8 | 090b26e (E_8 certificate) |
| Z/16 | 8H, 8I_1 | 2, 1 | 0, 1 | 4, 2 | 090b26e; 8 = 2² + 2² |
| Z/8 | 4I_3 | 3 | 0 | 3 | 090b26e |
| Z/4 | H ⊥ ⟨2⟩ | 3 | 1 | 5 | explicit rows below; 4 columns impossible mod 4 |
| GR(4,2) | H | 2 | 0 | 3 | explicit, §8.3 |

For H ⊥ ⟨2⟩ over Z/4 the explicit rows are x = (1,1,1,1,0), y = (1,1,−1,0,1) and z = (1,1,0,2,2). Their norms are 4, 4 and 10, and the cross products are x·y = 1, x·z = 4 and y·z = 4. So the Gram matrix is H ⊥ ⟨2⟩ mod 4.

### 8.3 Falsifiers I and II: elementary proofs

Work over W(F_4) = Z_2[ω], with ω² + ω + 1 = 0.

**Certificate: H ⊂ I_3.** Take x = (1, ω, ω²) and y = (1, ω², ω)/3.

- x·x = 1 + ω² + ω⁴ = 1 + ω² + ω = 0, and likewise y·y = 0.
- x·y = (1 + ω³ + ω³)/3 = 1.
- n = (1, 1, 1)/(1 + 2ω) is integral, because N(1 + 2ω) = 3 is a unit. It is orthogonal to x and y, and n·n = 3/(1 + 2ω)² = 3/(−3) = −1.

The span of x, y, n has determinant 1 inside the unimodular W³, so I_3 = H ⊥ ⟨−1⟩.

**Explicit embeddings.**

- In ⟨−1⟩ ⊥ ⟨1⟩ = span(n, e_4), the vectors n + 3e_4 and 3n + e_4 have norms 8 and −8 and are orthogonal. So H ⊥ ⟨8, −8⟩ ⊂ I_4.
- ⟨2, −2⟩ = span(e + f, e − f) ⊂ H. So H ⊥ ⟨2, −2⟩ ⊂ H ⊥ H.
- ⟨1⟩ ⊥ H ≅ ⟨1, 1, −1⟩. With g the generator of ⟨1⟩, the vectors g + e, g − f and g + e − f have Gram matrix diag(1, 1, −1). Hence

    H ⊥ H ⊥ ⟨1⟩ ≅ (H ⊥ ⟨−1⟩) ⊥ ⟨1, 1⟩ ≅ I_5.

These hold exactly over W, hence over every GR(2^s, 2).

**Lower bound (radical argument).** Suppose rows x, y, z ∈ R^4 have x·x ≡ y·y ≡ 0, x·y ≡ 1, z ⊥ x, y and z·z ≡ 2 (mod 4).

1. Mod 2, v·v = (Σ v_i)², so all of x̄, ȳ, z̄ lie in E = 𝟙^⊥, where 𝟙 = (1, 1, 1, 1).
2. E has radical ⟨𝟙⟩, since 𝟙·𝟙 = 0 in F. The plane span(x̄, ȳ) is nondegenerate, so its complement in E is ⟨𝟙⟩.
3. Hence z ≡ λ𝟙 (mod 2), and then z·z ≡ 0 (mod 4), a contradiction.

So ν(H ⊥ ⟨2⟩) >= 5 and ν(H ⊥ ⟨2, −2⟩) >= 5, for every f and s >= 2. The upper bounds are explicit when f is even: H ⊥ ⟨2⟩ ⊂ H ⊥ ⟨2, −2⟩ ⊂ H ⊥ H ⊂ I_5. For ⟨8, −8⟩ the same argument only forces z ≡ λ𝟙, which is consistent, and the certificate gives 4.

## 9. Scope, priority and open problems

- **Scope.** Unramified rings, all s >= 1, all symmetric A. The decision of the value is complete. Reconstruction is not: an explicit factor needs an explicit isometry N ≅ I_m. That isometry is constructive by diagonalization (U), but its cost is not analyzed. The certificates in §8.3 are fully explicit.
- **Dependencies.** One unimodular classification theorem, (U) [O'Meara §93], cited and not re-proved. The lower bounds do not use it: they are the obstructions (π0)–(π2) of §6 and the rational conditions. Everything else is proved here or in 090b26e: the Hilbert symbol facts F1–F4 and the space classification [O'Meara 63:20–23].
- **Priority.** AKLL (arXiv:2612.11326v1, whose HTML version G7 read on 11 December) prove only the window r <= ν <= r + 3. Their Lemma 2.6 is Icaza's bound on sums of squares of integral linear forms (their [20]: Acta Arith. 74 (1996) 231–240). They give the two Z/4 extremes and no exact classification.
  - Whether a given W-lattice is a sum of m squares is, in principle, decided by O'Meara's 1958 representation theorem for unramified dyadic fields.
  - The g-invariant literature (Icaza 1996; Beli–Chan–Icaza–Liu) studies the worst case over all lattices.
  - G7 has not read the bodies of these works. So G7 claims **no** priority for the local representation question as such.
  - The claim is narrower: the explicit criterion of §6 for embedding in I_m, the lift minimization, the resulting closed form for CSP-0019 over GR(2^s, f), and a self-contained written proof. This is pending that literature check.
- **Relation to lab work.**
  - A7 v6 (commit 8d2e4a5) gives a fixed-parameter decision algorithm over all finite chain rings, with constants of order q^κ and 15^τ, and no closed form.
  - Theorem A is a closed form in the unramified case only. It neither uses nor checks A7's algorithm.
  - Regressions requested from A7 are in G7G-XFER-0002.
  - Conflict declaration: none. This extends G7's own 090b26e. G6's char-4 note is a lineage source (s = 2 rows).
- **Q1 (ramified), still open.** Lemma 5.1 and Corollary 5.2 hold verbatim, so ν >= r + γ_π over every finite chain ring of characteristic 2^s. (U) is not available in this form for ramified rings: there, the classification of unimodular lattices involves further invariants (norm groups and weights, O'Meara §93). So the upper-bound half of Theorem A does not transfer as stated. Feasibility is also a real constraint there: over Z_2[√2]/(π³), the squares mod 2R are 0 and 1, so ⟨1 + π⟩ has no factorization at all.
- **Q4 (new).** Is there a ramified analogue in which π takes values in {0, 1, 2}, indexed by the norm and weight ideals of the unit block?
- **Q5 (new).** Do the free-block minimizations collapse to O(1) Hilbert symbols, uniformly in f? This is the remaining step toward a bit-polynomial algorithm in (n, s, f).

## References

- [AKLL] J. An, J.-L. Kim, H. Liu, J. Luo, *Minimal factorization of symmetric matrices over finite chain rings*, arXiv:2612.11326v1 (7 Dec 2026): Prop. 3.3, Prop. 4.4, Lemma 2.6, Thm. 4.10, Ex. 4.2.
- O. T. O'Meara, *Introduction to Quadratic Forms*: 63:20–23 (spaces over local fields) and §93 (unimodular lattices over dyadic fields; recalled as 93:16). Theorem numbers are as recalled.
- O. T. O'Meara, *The integral representations of quadratic forms over local fields*, Amer. J. Math. 80 (1958). Cited for priority only; not read.
- M. I. Icaza, *Sums of squares of integral linear forms*, Acta Arith. 74 (1996) 231–240 (AKLL [20]). Cited for priority only; not read.
- J. H. Conway, N. J. A. Sloane, *Sphere Packings, Lattices and Groups*, ch. 15 (2-adic symbols).
- V. V. Nikulin, *Integral symmetric bilinear forms and some of their applications* (1979), for the gluing formalism of §5.1.
- Lab sources: `last_ideal_gram_width_all_galois_rings.md` (090b26e); `square_zero_gram_width.md` (d827da5); A7 editions v5 (a34140d) and v6 (8d2e4a5).
