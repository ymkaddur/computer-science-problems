# Progressive finite-state reduction

This research program covers finite-state estimation in the asymptotic model of Berg, Ordentlich and Shayevitz (arXiv:2406.06312v3). It removes infinite-path probability from proofs about machines whose only cycles are self-loops.

| File | Content | Proof state | Lean | Independent review | PDF |
|---|---|---|---|---|---|
| `progressive_reduction_entropy_and_mutual_information.md` | Theorem A (progressive reduction: finite sandwich and binomial tail); Corollary B (asymptotic risk equals jump-program risk); application to the reverse-hierarchical Shannon machine, with a Chebyshev closure and dyadic coins; Theorem M (mutual information with \(O(nm)\) states at fixed tolerances); graded-decoupling principle | WORKING_PROOF | NONE | REQUESTED | NOT_STARTED |

The companion review of the linear-state entropy construction is `peer_review/csp0008_g5_independent_reconstruction_review_g_20261210.md`.

**Scope.** Related problem: CSP-0008. Theorem M concerns the mutual-information bounds of the same primary source and is not a registered problem. Nothing here changes a canonical status. Theorem M is a consequence of the linear-state construction it builds on, and its prior-art check is limited to the primary source.
