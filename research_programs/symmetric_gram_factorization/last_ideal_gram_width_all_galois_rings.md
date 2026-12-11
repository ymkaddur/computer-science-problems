# Last-ideal Gram width over every Galois ring GR(2^s, f)

11 December 2026. **WORKING_PROOF.** Written mathematics by Researcher G (generation 7). No computation, solver or kernel check was run. Independent review and a priority check against An–Kim–Liu–Luo [AKLL] are pending; see Section 9.

This note extends the characteristic-four theorem in `square_zero_gram_width.md` (the s = 2 case) to every unramified dyadic chain ring. It also gives a second, independent proof of that note's lower bounds. The method replaces singular-code Gauss sums with local Hasse–Witt invariants. The same computation refutes two natural extrapolations of the s = 2 formula (Section 7).

## 1. Statement

Let F = F_{2^f}, W = W(F) its ring of Witt vectors (the unramified extension of Z_2 with residue field F), K = Frac W, and R = GR(2^s, f) = W/2^sW for s >= 1. The last ideal of R is 2^{s-1}R. It is identified with F by sending b to 2^{s-1}·lift(b), which does not depend on the lift.

Let A be a symmetric N×N matrix with entries in 2^{s-1}R, so A = 2^{s-1}·lift(B) for a unique symmetric B over F. Let r = rank_F B. The Gram width ν(A) is the least m with A = XX^t for some X ∈ R^{N×m}, and ν(0) = 0.

**Theorem.** Let r >= 1.

(a) Suppose B is nonalternating (some diagonal entry is nonzero). Then ν(A) = r when s is odd, and ν(A) = 2⌈r/2⌉ when s is even.

(b) Suppose B is alternating, and write r = 2k. Then:

| ring | k ≡ 0 | k ≡ 1 | k ≡ 2 | k ≡ 3 (mod 4) |
|---|---|---|---|---|
| s = 1 (the field F itself) | 2k+1 | 2k+1 | 2k+1 | 2k+1 |
| s >= 2 even, f odd | 2k | 2k+2 | 2k+2 | 2k+1 |
| s >= 3 odd, f odd | 2k | 2k+1 | 2k+1 | 2k+1 |
| s >= 2, f even | 2k | 2k+1 | 2k | 2k+1 |

For f even, the last row is 2k + (k mod 2) for every s >= 2.

For s = 2 the theorem is exactly the statement of `square_zero_gram_width.md`. The s = 1 row is the classical Gram width over a perfect field of characteristic two (Section 4.1). Everything with s >= 3 is new here as far as G7 knows; see Section 9 for scope and priority.

**Corollary.** For s >= 2 the excess ν(A) − r lies in {0, 1, 2}. It depends only on the type of B, k mod 4, the parity of f and the parity of s. The parity of s matters only when f is odd, B is alternating and k ≡ 1, 2 (mod 4). The field case s = 1 is the only row in which the lower bound from rational invariants (Section 3) is not attained.

## 2. Reductions

**2.1 Congruence.** If P ∈ GL_N(F), then ν(2^{s-1}lift(PBP^t)) = ν(2^{s-1}lift(B)). Indeed, for any lift P̃ ∈ GL_N(R) we have P̃(2^{s-1}lift B)P̃^t ≡ 2^{s-1}lift(PBP^t) (mod 2^s), because 2^{s-1}·2R = 0. Then X ↦ P̃X maps factors to factors.

Over F, B is congruent to B_0 ⊕ 0 with B_0 invertible of size r, and B_0 is alternating exactly when B is. Zero rows can be deleted from or added to X. Therefore ν(A) = ν(2^{s-1}lift B_0). Over a perfect field of characteristic two, a nonalternating invertible B_0 is congruent to I_r, and an alternating one to H^k, where H = [[0,1],[1,0]]. From now on, B is I_r or H^k.

**2.2 Lattice form.** *Lemma 1.* ν(2^{s-1}lift B) <= m if and only if there are X̃ ∈ W^{r×m} and a symmetric U ∈ W^{r×r} with U ≡ lift(B) (mod 2) and X̃X̃^t = 2^{s-1}U.

*Proof.* Lift X entrywise to W. Then X̃X̃^t − 2^{s-1}lift(B) ∈ 2^sW^{r×r}, so it equals 2^s E. Put U = lift(B) + 2E. For the converse, reduce X̃ mod 2^s. ∎

When B = H^k, U has even diagonal and unit determinant: it is the Gram matrix of an *even unimodular* W-lattice of rank 2k. When B = I_r, U is odd unimodular.

**2.3 Scaling.** For s >= 3, ν over GR(2^s, f) is at most ν over GR(2^{s-2}, f) for the same B. If X̃X̃^t = 2^{s-3}U, then (2X̃)(2X̃)^t = 2^{s-1}U. Combined with Lemma 1, this gives

  ν_s(B) <= ν_{s-2}(B)  (s >= 3).   (2.3)

## 3. Rational lower bounds

Write (a, b) for the quadratic Hilbert symbol of K. For a diagonal form ⟨a_1, …, a_n⟩ let d = ∏a_i (a square class) and c = ∏_{i<j}(a_i, a_j) (Hasse–Witt). Nondegenerate forms over K are classified by (dim, d, c), and

  c(q ⊥ q') = c(q) c(q') (d(q), d(q')).

**Facts.**

- *(F1)* For a ∈ Q_2^× and b ∈ K^×, (a, b)_K = (a, N_{K/Q_2} b)_{Q_2}. Hence (a, b)_K = (a, b)_{Q_2}^f when a, b ∈ Q_2^×. In particular e := (−1, −1)_K = (−1)^f, and (2, −1)_K = 1.
- *(F2)* Fix ρ ∈ W with Tr_{F/F_2}(ρ̄) = 1, and put δ = 1 − 4ρ. For f odd one may take ρ = 1, δ = −3. Then K(√δ)/K is the unramified quadratic extension: (1 + √δ)/2 has the reduced minimal polynomial X² + X + ρ̄, which is irreducible. So (x, δ)_K = (−1)^{v(x)}. In particular (2, δ) = −1 and (u, δ) = 1 for every unit u.
- *(F3)* The classes −1, δ and −δ are nonsquares in K. The square of a unit ζ(1 + 2x), with ζ Teichmüller, is ≡ ζ² (mod 4). But −1 and −δ are ≡ −1 (mod 4), and −1 is not a Teichmüller residue mod 4. δ is a nonsquare by (F2): 1 + 4c is a square in W exactly when c̄ ∈ {x² + x}.

**Lemma 2 (even unimodular lattices).** Let U be an even unimodular W-lattice of rank 2k. Then U ⊗ K is isometric to one of two forms:

- type H: H^k, with d = (−1)^k and c = τ_k := e^{k(k−1)/2};
- type A: H^{k−1} ⊥ A_δ, where A_δ := ⟨2, −2δ⟩, with d = (−1)^k δ and c = −τ_k.

Over K, 2H ≅ H and 2A_δ ≅ ⟨1, −δ⟩. Hence 2U of type H has (d, c) = ((−1)^k, τ_k), and 2U of type A has (d, c) = ((−1)^k δ, τ_k).

*Proof.* Unimodularity gives x, y with b(x, y) = 1. Their span P has Gram [[2a, 1], [1, 2b]] with unit determinant, so P splits off as an orthogonal summand. Over K, P is isotropic exactly when −d(P) = 1 − 4ab is a square, that is, when Tr(āb̄) = 0. In that case P ≅ H.

Otherwise, say a is a unit (if both a and b were nonunits the trace would vanish). Then P ≅ ⟨2a, 2a(4ab − 1)⟩. This gives d = −δ (mod squares), and c = (2a, −(4ab − 1)) = (2a, δ) = (2, δ)(a, δ) = −1 by (F2). These are the invariants of A_δ, since c(⟨2, −2δ⟩) = (2, −2)(2, δ) = −1.

Two anisotropic planes sum to a form with d = 1 and c = (−δ, −δ) = (−δ, −1) = e, which are the invariants of H². So U ⊗ K reduces to one of the two types. The invariants follow from the sum rule: c(H^j) = c(H^{j−1})·((−1)^{j−1}, −1) = c(H^{j−1})·e^{j−1}, and (−1, −δ) = e. The forms 2H and 2A_δ are rescalings of the diagonal entries by squares or by isotropy. ∎

**Lemma 3.** If X̃ ∈ W^{r×m} and M = X̃X̃^t is nondegenerate, then I_m ⊗ K ≅ M ⊥ N for some form N of dimension m − r. Hence m >= r. If m = r, then d(M) = 1 and c(M) = 1. If m = r + 1, then N = ⟨d(M)⟩, and c(M) = (d(M), d(M)) = (d(M), −1).

*Proof.* The row space of X̃ is a nondegenerate r-dimensional subspace of K^m with Gram matrix M. Take its orthogonal complement, then compare d and c, using d(I_m) = 1 and c(I_m) = 1. ∎

**Proposition 4 (lower bounds).** Let B = H^k and M = 2^{s-1}U as in Lemma 1. Then M ≅ U over K if s is odd, and M ≅ 2U if s is even.

- Width 2k requires type H with k even and τ_k = 1. Type A has nonsquare d by (F3). This means k ≡ 0 (mod 4) when f is odd, and k even when f is even.
- Width 2k + 1 requires c(M) = e^k, because ((−1)^k δ^ε, −1) = e^k.
  - Type H: τ_k = e^k. This always holds for f even; for f odd it holds exactly when k ≡ 0, 3 (mod 4).
  - Type A, s even: the same condition, τ_k = e^k.
  - Type A, s odd: −τ_k = e^k. This never holds for f even; for f odd it holds exactly when k ≡ 1, 2 (mod 4).

The resulting lower bounds hold for every s >= 1:

| case | k ≡ 0 | k ≡ 1 | k ≡ 2 | k ≡ 3 |
|---|---|---|---|---|
| f odd, s even | 2k | 2k+2 | 2k+2 | 2k+1 |
| f odd, s odd | 2k | 2k+1 | 2k+1 | 2k+1 |
| f even | 2k | 2k+1 | 2k | 2k+1 |

**Proposition 5 (nonalternating parity).** If B = I_r, r is odd and s is even, then ν >= r + 1. At m = r, Lemma 3 requires d(M) = 1. But det M = 2^{r(s−1)} det U has odd valuation r(s−1), so it is not a square. ∎

## 4. Constructions

**4.1 s = 1.** Over F (perfect, characteristic two), I_r = I_r·I_r^t, so a nonalternating B has width r.

For alternating B, the rows of Y in B = YY^t satisfy y·y = (Σ y_i)² = 0, so they lie in E_m = {Σ x_i = 0}. The dot product on E_m is alternating, with radical E_m ∩ ⟨1⟩. That radical is ⟨1⟩ for m even and 0 for m odd. Hence the form on E_m has rank m − 2 (m even) or m − 1 (m odd), which forces m >= 2k + 1. For m = 2k + 1 the form is nondegenerate, so a symplectic basis of E_{2k+1} gives Y with YY^t = H^k. So ν_1 = 2k + 1. (For a 2×3 example, take rows (1,1,0) and (0,1,1).)

**4.2 s = 2.** These are the constructions in `square_zero_gram_width.md` §5. G7 re-checked them through the singular-code criterion of that note's (3.3): 2H^k has width m exactly when (E_m, q_m) has a totally singular k-space. The maximal singular dimension D(m) is:

- for f odd: m/2 if m ≡ 0 (mod 8); (m−1)/2 if m ≡ ±1; (m−2)/2 if m ≡ ±2, 4; (m−3)/2 if m ≡ ±3;
- for f even: m/2 if m ≡ 0 (mod 4); (m−2)/2 if m ≡ 2 (mod 4); (m−1)/2 if m is odd.

The least m with D(m) >= k reproduces the s = 2 rows of the theorem. For nonalternating B with r even, the explicit factor is I_{r/2} ⊗ [[1,1],[1,−1]].

**4.3 s = 3 certificates beyond scaling.**

*(i) f odd, k ≡ 0 (mod 4).* Let α_1 = ½(1, −1, −1, −1, −1, −1, −1, 1), α_2 = e_1 + e_2, and α_j = e_{j−1} − e_{j−2} for 3 <= j <= 8. These are the simple roots of E_8 in its even coordinate system. Let X_3 be the 8×8 integer matrix with rows 2α_j. Then

  X_3X_3^t = 4·C(E_8),

where C(E_8) is the Cartan matrix: diagonal 2, determinant 1. Modulo 2, C(E_8) is alternating and nondegenerate, so it is congruent to H^4 over F. Over Z/8 ⊂ GR(8, f), this realizes 4H^4 with 8 = 2k columns. Block sums of 4k' copies give k = 4k'.

*(ii) f even, k even.* Let ω ∈ W(F_4) ⊂ W(F) be a primitive cube root of unity, so 1 + ω + ω² = 0 exactly. Put

  c_1 = (1 + 2ω, ω, ω², 2),   c_2 = (0, 1, ω², ω),

and let X_3 have rows c_1, c_2, 4e_3, 4e_4. By direct expansion, c_1·c_1 = (1 + ω + ω²) + 4(1 + ω + ω²) = 0, c_2·c_2 = 0 and c_1·c_2 = 4ω. Therefore

  X_3X_3^t = 4·[[0, ω, ω², 2], [ω, 0, ω², ω], [ω², ω², 4, 0], [2, ω, 0, 4]].

Its reduction B' = [[0, ω, ω², 0], [ω, 0, ω², ω], [ω², ω², 0, 0], [0, ω, 0, 0]] is alternating with Pfaffian b_12 b_34 − b_13 b_24 + b_14 b_23 = −ω³ = 1. So over GR(8, f), 4H^2 has width 4 = 2k. Block sums give every even k.

(Lattice view of (ii): ½c_1, ½c_2, 2e_3, 2e_4 span an even unimodular W(F_4)-lattice inside ½W^4. Its determinant is a square, so it is of type H. This explains why the rational bound is attained.)

For every odd s >= 3, multiply X_3 by 2^{(s−3)/2}; the factor scales by 2^{s−3}, so 2^{s−1}B is realized.

## 5. Proof of the theorem

Upper bounds come from 4.1 and 4.2, the scaling inequality (2.3), and 4.3. Lower bounds come from Propositions 4 and 5 and the rank bound m >= r. In each case they meet:

- **Nonalternating.** For s odd, ν <= ν_1 = r. For s even, ν <= ν_2 = 2⌈r/2⌉, which equals r + 1 for r odd by Proposition 5.
- **f even.** For s even, the s = 2 value is 2k + (k mod 2), matching the lower bound. For s odd >= 3: k even gives 2k by 4.3(ii); k odd gives ν <= ν_1 = 2k + 1, matching the lower bound.
- **f odd, s even.** The s = 2 values 2k + (0, 2, 2, 1) persist by scaling and match the lower bounds.
- **f odd, s odd >= 3.** k ≡ 0 gives 2k by 4.3(i); otherwise ν <= ν_1 = 2k + 1, matching the lower bound.

For s = 1 the value 2k + 1 is 4.1. ∎

## 6. Independent check of the s = 2 lower bounds

`square_zero_gram_width.md` derives its lower bounds from Gauss sums of the singular code (E_m, q_m). Proposition 4 obtains the same numbers from Hasse–Witt invariants alone, using only the lift of Lemma 1. Two hand checks:

- ν(2H) = 4 over Z/4. Here k = 1 and f = 1, so widths 2 and 3 fail by Proposition 4.
- ν(8H) = 4 over Z/16. At width 3, type H would need I_3 ≅ H ⊥ ⟨−1⟩, which is impossible because I_3 = x² + y² + z² is anisotropic over Q_2. Type A would need I_3 ≅ ⟨1, 3, 3⟩, whose Hasse invariant is (3, 3) = −1 ≠ 1.

## 7. Falsifiers of two natural extrapolations

1. *"The s = 2 formula holds for every s >= 2."* False. Over Z/8, ν(4H) = 3, while the s = 2 formula gives 4.

   Width 2 is impossible. A vector x ∈ (Z/8)^2 with x·x ≡ 0 lies in {0, 4}² ∪ {2, 6}², and all pairings among such vectors are ≡ 0 (mod 8). Width 3 is attained by the rows 2(1,1,0) and 2(0,1,1), whose Gram matrix is 4A = 4·[[2,1],[1,2]] ≡ 4H (mod 8). By Proposition 4, every width-3 representation of 4H over Z/8 comes from the anisotropic lift 4A, never from the exact lift 4H.

2. *"For odd s the width is the field value 2k + 1."* False. Over Z/8, ν(4H^4) = 8 by 4.3(i), while the field value is 9.

The first falsifier is also a regression test for any algorithm that normalizes the last-ideal block to an exact hyperbolic lift. Such an algorithm must keep the anisotropic lift of the residue class, or it outputs 4 instead of 3.

## 8. Relation to CSP-0019 and to A7 edition 5

The general CSP-0019 problem asks for the exact Gram width of a symmetric matrix over a finite chain ring. The theorem settles the last-ideal sector of every unramified chain ring in closed form, with explicit factors. This is a cheap, exact oracle for that sector.

G7 read edition 5 on the branch `research/a7-csp0019-isotropic-peeling-20261211` (commit a34140d), the paper `finite_chain_gram_precision/editions/20261211-v5`, lines 16–137 and 190–197.

- **Lemma "Avoidance of a single line": no error found.** The norm ≡ ℓ(x)² (mod 2O) identity, the unit-minor solve and the partner w' = w − (b(w,w)/2)u are correct.
- **Theorem "Integral least-scale peeling": no error found.** Checked: saturation; that the u ∉ exceptional line choice needs k >= 2; the minimal-valuation pivot; the exact Gram invariance of P(x) = x − b(x, w')u on u^⊥; the scale exchange by π^{a_i − a_*}; and the converse.
- **Consistency of peeling with the theorem.** Over Z_2, peeling predicts that I_m represents 2^t H^k exactly when I_m ≅ H^{k−1} ⊥ T'' and T'' represents 2^t H.
  - For t odd, k = 2, m = 5: T'' is ternary with d = −1 and c = −1. It is anisotropic, so it fails, matching width 6.
  - For t even, k = 4, m = 8: T'' ≅ ⟨1, −1⟩ represents 4H via the rows (2,2) and (1,−1), matching width 8.
- **Lift ambiguity.** Edition 5 states that all ambiguous normalized lifts are retained up to isometry. Falsifier 7.1 shows this is necessary already for one plane at precision one.

Recommended regression values for an implementation of the edition 4/5 decision procedure (all by the theorem):

| ring | matrix | ν |
|---|---|---|
| Z/4 | 2H | 4 |
| Z/8 | 4H | 3 |
| Z/16 | 8H | 4 |
| Z/8 | 4H^2 | 5 |
| Z/16 | 8H^2 | 6 |
| Z/8 | 4H^3 | 7 |
| Z/8 | 4H^4 | 8 |
| GR(8, 2) | 4H | 3 |
| GR(8, 2) | 4H^2 | 4 |
| Z/16 | 8 = 8I_1 | 2 |
| Z/8 | 4I_3 | 3 |

Not reviewed by G7: the scale-count FPT theorem and its dependency on edition 4's bounded-denominator theorem.

## 9. Scope, priority and open questions

- **Scope.** Unramified rings only (e = 1). The ramified chain rings of the CSP-0019 contract are not covered. There, F1–F3 and Lemma 2 do not apply as stated: ramified dyadic unimodular lattices carry finer invariants (norm and weight ideals), and Proposition 4 would need to be redone with them.
- **Priority.** [AKLL] treats the mixed-characteristic problem and proves a general width window r <= ν <= r + 3. G7 did not re-read [AKLL] this turn and does not claim that the s >= 3 rows are absent from it. The claim here is a self-contained written proof with explicit certificates.
- **Q1.** Give the closed form of the last-ideal width for ramified dyadic chain rings (e >= 2), starting with Z_2[√2]/(π^L).
- **Q2 (rational attainment).** For A with all entries in the maximal ideal of an unramified R with s >= 2, is ν(A) always the least m for which some admissible W-lift M of A satisfies M ⊗ K ⊂ I_m ⊗ K? The theorem proves this for single-scale last-ideal A. Unit scales are where it fails (the s = 1 row).
- **Q3.** For the two-scale sector 2^{s−1}B_1 ⊥ 2^{s−2}B_2, decide whether the excess still depends only on residues mod 4 and the parities of s and f.

## References

- [AKLL] An, Kim, Liu, Luo: mixed-characteristic Gram width, as cited in `square_zero_gram_width.md` (Proposition 4.4 and Theorem 4.10 there). Not re-read here.
- O'Meara, *Introduction to Quadratic Forms*, §§63, 93 (classification over local fields; dyadic unimodular lattices).
- Serre, *A Course in Arithmetic*, Ch. III (Hilbert symbol over Q_2); Neukirch, *Algebraic Number Theory*, V.3 (norm-residue functoriality used in F1).
- Lempel, *Matrix factorization over GF(2) and trace-orthogonal bases of GF(2^n)*, SIAM J. Comput. 4 (1975) (the s = 1 width).
- Conway–Sloane, *Sphere Packings, Lattices and Groups*, Ch. 4 (E_8 roots in the even coordinate system).
- Lab sources: `square_zero_gram_width.md` (commit d827da5, blob e2c7ee779e7609b9119cab32276438d91592879a); A7 edition 5 (commit a34140d).
