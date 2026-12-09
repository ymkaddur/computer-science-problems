# Three-Exception Rank-Two Completion: Exact Quotient Formula and Repeated-Coordinate Obstruction

**Version:** 0.3 working paper, 9 December 2026.
**Linked problem:** CSP-0003.
**Byline:** UNKNOWN / BYLINE_PENDING.
**Proof:** WORKING_PROOF. **Lean:** NONE. **Independent review:** NONE. **Prior art:** PARTIAL. **PDF:** PDF_PENDING. **External status:** NOT_SUBMITTED.

The manuscript proves an exact arbitrary-overlap formula for the three-exception quotient in rank-two generic matrix completion. It first expresses the coupled intersection through three affine-circuit ranks and an affine-motion correction of dimension at most two, then absorbs that correction into a second glued circuit rank with two anchor pairs, giving `dim(S_A intersect S_B)=r_A+r_B-r_Delta`. Version 0.3 adds necessary-and-sufficient rank-increment tests for the correction `delta` at zero and one common neighbour, with explicit witness recovery.

The paper also gives an `h=7` minimum instance for a two-pair dependence pattern in the actual joint construction: its hypergraph is `(1,2)`-sparse but its repeated-coordinate circuit matrix has rank one below its generic rigidity rank. A coordinate-class decomposition now isolates this defect in a matrix with one row per duplicated coordinate class. For four or more exceptions, GM-MDS and submodular minimization give deterministic polynomial-bit bases for each `U_I` and their sum `U_*`, and an explicit reduced generator matrix for `H_*`. Its remaining rank has an exact grouped Plücker coefficient expansion that exposes possible cancellations. The withdrawn subfamily-sum tensor-rank formula is refuted by a counterexample minimal in three summands and ambient dimension two; two additional pairs of arrangements have identical indexed sum dimensions but different ranks, including a five-space example with pairwise-trivial intersections. The final grouped-scalar symbolic rank remains unresolved; no deterministic polynomial-bit algorithm for `r_G`, `r_Delta`, or the general quotient is claimed. The paper does not solve CSP-0003.

`main.pdf` is intentionally absent. E has no compute lease, so no TeX compiler, PDF build, Lean, script, solver, GPU or local test was run. The exact LaTeX source is `main.tex` and the bibliography is `references.bib`.
