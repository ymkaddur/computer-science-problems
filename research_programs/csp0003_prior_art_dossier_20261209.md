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

## 2026-12-09 addendum — Ingleton gate and exact parameter boundary

### Primary theorem chain and hypotheses

**BDCZ, arXiv:2510.13777v1, Section 5.** Theorem 5.1 restates the unconditional equality `MR(m,n,a,b)=BR(m,n,a,b)` for `m≥a,n≥b`. Theorem 5.2 gives deterministic polynomial-time independence testing assuming Conjecture 5.5 (Mason maximality of the generic birigidity matroid among all abstract `(a,b)`-birigidity matroids). Remark 5.6 records known cases `a=1` or `m−a≤3`; transposition gives the corresponding `b=1` or `n−b≤3` cases. In the target `(2,2)` family this covers `m≤5` or `n≤5`; the first square outside these known cases is `(6,6)`. BCDZ explicitly say Algorithm 1 does not need the full maximality conjecture; it suffices to prove equality of the generic matroid with the particular potential matroid P.

Section 5.2 defines, for a fixed `[m,m−a]` code `C_col`,

`Φ(E)=max_{U≤C_col}[-b dim U+Σ_j dim(U∩F^{E_j})]`, `r_P(E)=|E|−Φ(E)`.

Lemma 5.8 proves that r_P is a matroid rank function. Lemma 5.9 proves `MR=BR⪯P`. Lemma 5.10 proves that when `C_col` is MDS, P has rank `bm+an−ab` and every `(a+1)×(b+1)` rectangle is a circuit, hence P is an abstract birigidity matroid. Corollary 5.11 specializes to a generic MDS `C_col` and invokes Mason's conjecture. **Source-text correction:** Section 5.2 defines `C_col` as `[m,m−a]`; the displayed statement of Lemma 5.10 prints `[m,m−b]`, while its proof uses dimension `m−a` and supports of size `a+1`. This apparent typo is immaterial for `a=b=2` but must be flagged for general parameters.

**Tyomkyn, arXiv:2609.16747v2.** Theorem 1.2 assumes `a,b≥2`, `m≥a+1`, `n≥b+1`; over any field, every *linearly representable* abstract `(a,b)`-birigidity matroid on `[m]×[n]` has a standard birigidity-matrix representation over that same field. Here “abstract” means rank `an+bm−ab` and every complete `(a+1)×(b+1)` rectangle is a circuit. The proof normalizes the star basis and uses fundamental-circuit coefficient relations to force the left/right product form. Corollary 1.4 says that if the BCDZ potential matroid associated with the generic `BR_{a,b}(m,n)` is linearly representable for all `a,b,m,n` in this range, then for every fixed `a,b≥2` the corresponding independence problem is deterministic polynomial time. This is a sufficient route, not a proof that P is representable.

### Ingleton's exact necessary condition

For every four subsets `A,B,C,D` of a linearly representable matroid, its rank function must satisfy

`I(A,B,C,D) := r(A∪B)+r(A∪C)+r(A∪D)+r(B∪C)+r(B∪D) − r(A)−r(B)−r(A∪B∪C)−r(A∪B∪D)−r(C∪D) ≥ 0`.

A single exact negative slack proves nonrepresentability over every field. Nelson–van der Pol, *Doubly Exponentially Many Ingleton Matroids*, SIAM J. Discrete Math. 32(2) (2018), DOI 10.1137/17M1160094, show that Ingleton is not sufficient: almost all Ingleton matroids are nonrepresentable. Therefore passing Ingleton is only a necessary-condition screen; it cannot prove the desired representation.

### Additional prior-art boundary: no finite universal linear-rank inequality list

Hua Sun, *Linear Rank Cones Are Not Polyhedral*, arXiv:2612.07556v1 (4 Dec 2026), Theorem 1 and Corollary 3, proves that for every `N≥20` the closed conic hull of rank vectors of N-subspace arrangements is neither polyhedral nor semialgebraic, over every fixed field and every nonempty collection of fields. Its proof encodes a matrix/subspace configuration `(T,M;S,P)` into 20 subspaces; a zero-violation condition forces Krylov spans to double indefinitely and hence `S=0`, while cycle permutations give `V=1` with unbounded S. A 20-subspace sum/intersection-gate encoding and a penalty/rounding argument transfer the approximate dimension bound to the full rank cone. The quantitative boundary is `σ(ε)=ε log₂(1/ε)+O(ε)`.

**Precise relevance:** the BCDZ potential on `[6]×[6]` has 36 ground elements, so Sun's theorem warns that no finite *universal* list of linear rank inequalities characterizes all rank vectors of 36 subspaces. It does not show that the particular matroid `P_{2,2}(6,6)` violates Ingleton or any other inequality, does not rule out a finite tailored certificate for that one rank function, and does not prove P nonrepresentable. It reinforces the distinction between a finite necessary-condition screen and a representation theorem. The exact next step for P remains either a specified Ingleton quadruple with ten certified ranks or a direct star-basis representation construction.

### Exact rank certificate protocol and caveat

For the target `(2,2)`, `r_P(E)=|E|−max_{U≤C_col}[-2dim U+Σ_j dim(U∩F^{E_j})]`. The maximization is over **all** subspaces U of the chosen MDS code, not just coordinate-supported subspaces. To prove an Ingleton violation, certify upper bounds for the five LHS ranks (witness subspaces give lower bounds on Φ) and lower bounds for the five RHS ranks (global upper bounds on Φ); an interval certificate suffices if the final slack is strictly negative. The first square candidate outside the BCDZ known cases is `(6,6)`, with a generic `[6,4]` MDS column code.

At `(m,n,a,b)=(6,6,2,2)`, the primary hypotheses give the following exact seed facts without any search over arbitrary subspaces: the ground-set rank is `bm+an−ab=20`; each complete `3×3` rectangle is a circuit of rank 8; and every edge set supported on at most two columns is independent. These are useful calibration checks for a future full potential-rank certificate, but they are not ten ranks for an Ingleton quadruple and do not identify the generic potential on arbitrary edge sets.

There is a specialization issue: a concrete rational `[6,4]` MDS code is a legitimate input to Lemma 5.10 and defines an abstract potential matroid; a violation for that concrete P refutes Mason maximality at that parameter. It does not automatically identify the rank function of the *generic* potential used in Corollary 5.11/Algorithm 1. For a generic-potential certificate, use algebraically independent code parameters over a rational-function field or prove that the ten candidate ranks are unchanged between the specialization and the generic code. No Ingleton quadruple or rank computation has yet been established by F4; no script or solver was run.

Three exact seed ranks are available at `(6,6,2,2)` without a search: the whole ground set has rank `2·6+2·6−4=20`; each 3×3 rectangle is a circuit of rank 8; and every set supported on at most two columns is independent. For the last fact, every U contributes at most `2 dim U` to the intersection sum, so `Φ(E)≤0`, while U=0 attains zero; hence `Φ(E)=0` and `r_P(E)=|E|`. These facts are useful seed constraints but do not determine ranks of overlapping rectangle unions and do not supply an Ingleton witness.

### Strongest rival and next step

The strongest rival to the representability route is a direct proof of the weaker equality `P_{2,2}(m,n)=BR_{2,2}(m,n)` without proving P representable, or a different deterministic derandomization bypassing P. The next concrete task is a hand-checkable `(6,6)` search over structured quadruples built from 3×3 rectangles, stars, row/column unions and complements, with ten exact potential ranks and a strict integer slack. If all tested candidates pass, record only “no Ingleton witness found”; then try stronger linear-rank inequalities or a direct star-basis representation. A failure of representability blocks this sufficient route and refutes Mason maximality at that parameter, but does not rule out every deterministic algorithm.
