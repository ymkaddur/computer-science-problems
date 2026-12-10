# Progressive finite-state reduction

This research program covers finite-state estimation in the asymptotic model of Berg, Ordentlich and Shayevitz (arXiv:2406.06312v3). It removes infinite-path probability from proofs about machines whose only cycles are self-loops.

| File | Content | Proof state | Lean | Independent review | PDF |
|---|---|---|---|---|---|
| `progressive_reduction_entropy_and_mutual_information.md` | Theorem A (progressive reduction: finite sandwich and binomial tail); Corollary B (asymptotic risk equals jump-program risk); application to the reverse-hierarchical Shannon machine, with a Chebyshev closure and dyadic coins; Theorem M (an explicit-constant instance of the known linear mutual-information extension, \(O(nm)\) states at fixed tolerances); graded-decoupling accounting | WORKING_PROOF | NONE | REQUESTED | NOT_STARTED |

The companion review of the linear-state entropy construction is `peer_review/csp0008_g5_independent_reconstruction_review_g_20261210.md`.

**Scope.** Related problem: CSP-0008. Theorem M concerns the mutual-information bounds of the same primary source and is not a registered problem. Nothing here changes a canonical status. Theorem M is a consequence of the linear-state construction it builds on. Its order is not new. The working paper `papers/reverse_hierarchical_entropy/main.tex` already states the linear mutual-information and conditional-entropy extension and an order-\(nm\) lower bound (its eq. (20)). `research_programs/constructive_resource_elimination/sparse_indistinguishability_and_entropy_thresholds.md` (Corollary 4) gives \(S\ge nm\,2^{-2\varepsilon}-n-m+2\). The first revision of the note omitted both and called \(\Omega(nm)\) open; that is corrected.
