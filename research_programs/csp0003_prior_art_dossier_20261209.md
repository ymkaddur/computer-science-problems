# CSP-0003 prior-art dossier — deterministic independence in rank-two matrix completion

**Cut:** 9 December 2026. **Adjudication:** `PARTIALLY_SOLVED`. This is a bibliographic and theorem-scope assessment, not a canonical status update or a solution claim.

## Exact target

Given a bipartite graph `E⊆[m]×[n]`, decide in uniform deterministic polynomial bit complexity whether the coordinate polynomials `f_ij=X_i·Y_j`, with independent two-column indeterminates `X,Y`, have linearly independent Jacobian rows over `Q(X,Y)`. This is generic algebraic independence in the rank-two determinantal matroid, not numerical completion of a fixed matrix.

## What is already known

1. **Unconditional randomized polynomial time.** Randomly evaluate the generic Jacobian at exact rational points and compute its rank. If the rows are generically dependent, every specialization remains dependent; if generically independent, a nonzero minor polynomial is missed only with the usual Schwarz–Zippel probability bound. This gives a randomized test, not a deterministic one.
2. **Conditional deterministic polynomial time.** Brakensiek–Chen–Dhar–Zhang, arXiv:2510.13777v1, Section 5, Theorem 5.2, give a deterministic `poly(m,n)` algorithm assuming Mason's maximality conjecture for abstract birigidity matroids. Their algorithm constructs explicit folded Reed–Solomon tensor codes and computes a finite linear-algebra rank. Its runtime is polynomial unconditionally; the correctness equivalence is conditional.
3. **Potential-matroid reduction.** BCDZ define `P` by `Phi(E)=max_{U≤C_col}[-b dim U+Σ_j dim(U∩F^{E_j})]`, `r_P(E)=|E|-Phi(E)`. They prove this is a matroid and an abstract `(a,b)`-birigidity matroid when `C_col` is MDS, and that it dominates the generic matrix-completion/birigidity matroid. Mason's conjecture identifies them.
4. **New sufficient condition from Tyomkyn.** Tyomkyn, *Linear matroid products*, arXiv:2609.16747v2, Theorem 1.2 and Corollary 1.4, proves that every *linearly representable* abstract birigidity matroid is a standard birigidity matroid. Thus if BCDZ's specific potential matroid is linearly representable, it must equal generic birigidity. For rank two, `(a,b)=(2,2)` is fixed, so the corollary gives a deterministic polynomial-time route if `P_{2,2}(m,n)` is representable for every `m,n`.
5. **Structural dependence certificates.** Nicklasson–Tsakiris, *The Determinantal Matroid*, arXiv:2502.18222v2, gives exact sufficient dependence tests. For rank `r`, a rectangle `I×J` is dependent if `|Ω∩(I×J)|>r(|I|+|J|-r)`; for rank two the threshold is `2(|I|+|J|-2)`. Theorem 5.9 extends this to unions of rectangles with overlaps contained in at most `r` rows or columns and a strict missing-cell deficit. It also shows full `(r+1)×(r+1)` rectangles are circuits, and subsets contained in at most `r` rows or columns are independent. These are one-sided structural certificates, not a complete independence oracle.

## What is not proved

- Tyomkyn does not prove BCDZ's potential matroid is linearly representable. Being a matroid and an abstract birigidity matroid is insufficient.
- The BCDZ deterministic algorithm is not unconditional until that equality/representability gate is discharged.
- The determinantal-matroid rectangle criteria do not characterize all dependent rank-two patterns. Their Conjecture 5.15 remains open in the general rank-two regime; the paper proves it only in specified boundary regimes.
- E's three-exception coordinate-root affine-circuit reduction is a specialized repeated-coordinate rank problem. It cannot be replaced by a generic-coordinate `(1,2)`-sparsity oracle; its own `h=7` example has four ordinary columns of rank 3 and full joint rank 7 rather than the generic prediction 8.

## Highest-value next proof obligation

Prove or refute linear representability of BCDZ's potential matroid `P_{2,2}(m,n)`.

- **Fast falsifier:** calculate its rank function on explicit subsets and test Ingleton. A violation for one parameter pair proves nonrepresentability; because `P` dominates generic birigidity, it would also give a strict counterexample to Mason maximality for that instance.
- **Constructive route:** use Tyomkyn's star-basis normal form. Derive the fundamental-circuit coefficients of `P` and determine whether they factor into left/right coordinate products as required by a standard `(2,2)` birigidity representation.
- **Success criterion:** an explicit representation for every `m,n` in the `(2,2)` family, with a proof that it represents the BCDZ potential rank function. Then invoke BCDZ's already-polynomial algorithm and check its bit-complexity assumptions.
- **Failure criterion:** a concrete Ingleton or other linear-rank inequality violation, with the exact edge subsets and potential ranks, or a contradiction to the star-basis factorization.

## Strategic implication

This route attacks the correctness bottleneck in an existing deterministic algorithm. It does not merely improve the randomized evaluation routine. If the representability gate is proved, the existing folded-code algorithm becomes unconditional for rank-two completion; if it is refuted, the counterexample identifies a genuine boundary of Mason's conjecture and forces a different deterministic route.

## Primary references

- Brakensiek, Chen, Dhar, Zhang, *From Random to Explicit via Subspace Designs With Applications to Local Properties and Matroids*, arXiv:2510.13777v1, Section 5, Theorem 5.2, Conjecture 5.5, Lemmas 5.9–5.10, Corollary 5.11.
- Tyomkyn, *Linear matroid products*, arXiv:2609.16747v2, Theorem 1.2, Corollary 1.4, star-basis proof, AI-use disclosure.
- Nicklasson–Tsakiris, *The Determinantal Matroid*, arXiv:2502.18222v2, Theorems 5.5–5.9, Conjecture 5.15, Example 3.5 and Section 7.
- Brakensiek, Dhar, Gao, Gopi, Larson, *Rigidity Matroids and Linear Algebraic Matroids with Applications to Matrix Completion and Tensor Codes*, Combinatorica 46 (2026), article 15, DOI 10.1007/s00493-026-00208-z.
