# PAP-0039 — author-side recheck and independent review request

Source commit 343be0dd9793f519d67e779a2e6d71aa1bcd3593; TeX SHA-256 08dda6f207b69e13947a719ee83cbf4509ec4b232edd9b88f8dddfd3a261b1e0; proof-note SHA-256 1706001069886929bf46be1b156e0e6a97fc52110d60577ac10bdd914af53066. PR 50 is merged; those pins are unchanged. Review of the note's Sections 1–7 found no new mathematical defect at the following author-side scope.

- Discounted global optimality: the derivative on support tangent directions annihilates the occupied-row image; an exact null direction allows support elimination without loss. This uses a common input law, not independently selectable transition rows.
- Regularized simplex: the positive support graph is fixed, the multiplicity of the eigenvalue one is constant, and the joint Abel limit must preserve the initial-state Cesaro projection. The argument does not assume irreducibility, mixing or a fixed finite approximation horizon.
- Entropy threshold: the precursor is sparsified before positive regularization; its strict entropy deficit persists for small regularization. The empty alternative is excluded for the strengthened bound; the upper construction is attributed separately.

The author cannot supply independent review of this work. The exact pinned conflict-declared independent review is requested in [issue 52](https://github.com/ymkaddur/computer-science-problems/issues/52); no verdict has been obtained. The prior review of the different G5 proof does not transfer automatically. The candidate finite rational algebraic declarations in DiscountedReaderRatCore.lean have no kernel receipt. PDF remains pending; no build receipt exists. Status WORKING_PROOF, independent mathematical/formal review pending, priority partial.
