# Three-Exception Rank-Two Completion: Exact Quotient Formula and Repeated-Coordinate Obstruction

**Version:** 0.2 working paper, 9 December 2026.
**Linked problem:** CSP-0003.
**Byline:** UNKNOWN / BYLINE_PENDING.
**Proof:** WORKING_PROOF. **Lean:** NONE. **Independent review:** NONE. **Prior art:** PARTIAL. **PDF:** PDF_PENDING. **External status:** NOT_SUBMITTED.

The manuscript proves an exact arbitrary-overlap formula for the three-exception quotient in rank-two generic matrix completion. It first expresses the coupled intersection through three affine-circuit ranks and an affine-motion correction of dimension at most two, then absorbs that correction into a second glued circuit rank with two anchor pairs, giving `dim(S_A intersect S_B)=r_A+r_B-r_Delta`. For zero common neighbours, all three correction values 0, 1, 2 occur at the minimum `h=6`; for one common neighbour, both 0 and 1 occur at `h=6`.

The paper also gives an `h=7` minimum instance for a two-pair dependence pattern in the actual joint construction: its hypergraph is `(1,2)`-sparse but its repeated-coordinate circuit matrix has rank one below its generic rigidity rank. This disproves direct use of the generic sparsity theorem for the remaining rank oracle. The formula is a characterization: the repeated-coordinate ranks `r_G` and `r_Delta` still lack deterministic polynomial-bit algorithms. The general four-or-more-exception oracle is characterized by matroid intersection, but its exceptional quotient basis is not yet formed in polynomial bit time. The paper does not solve CSP-0003.

`main.pdf` is intentionally absent. E has no compute lease, so no TeX compiler, PDF build, Lean, script, solver, GPU or local test was run. The exact LaTeX source is `main.tex` and the bibliography is `references.bib`.
