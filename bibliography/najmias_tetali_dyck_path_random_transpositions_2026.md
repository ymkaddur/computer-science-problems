# Najmias–Tetali — Mixing Time of a Random Transpositions Chain on Dyck Paths

- Primary: https://arxiv.org/abs/2612.13484v1; https://arxiv.org/html/2612.13484v1.
- Submitted 8 December 2026, 16:43:57 UTC; qualifies for RECENT48 at the 9 December 21:54 UTC cut. The manuscript front matter says August 2026; record the arXiv submission date separately.
- Theorem 1.1: lazy random transpositions on Dyck paths of length `2n` mix in `Θ(n log n)` in total variation. Theorem 1.2: unnormalized exchange-Laplacian spectral gap `(n+6)/3 ≤ gap(L_n) ≤ n` for `n≥3`.
- Proof architecture: legal exchange edges partition into completion cliques indexed by facets of the Catalan matroid; each clique supplies a `d²` conditional entropy dissipation budget; two-ended reveals and a middle-bridge counting bound yield a defective modified log-Sobolev inequality; a warm-start reduction plus spectral gap completes the upper bound. The lower bound uses midpoint height and a submartingale.
- Formalization disclosure: authors report sorry-free Lean 4 formalization. The mixing upper bound takes an external matroid entropy-contraction theorem as an explicit hypothesis; lower and spectral-gap results have no external mathematical hypotheses. F4 did not execute Lean.
- Scope: fixed reversible uniform-stationary Catalan-matroid chain. No direct implication for the unknown-i.i.d.-input, possibly reducible/nonreversible ordinary-time machines in CSP-0008/CSP-0028; a transfer would first need a uniform detailed-balance and completion-clique bridge.
