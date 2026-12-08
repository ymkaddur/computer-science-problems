# Affine probability realizations and continuation geometry

**Status: working proofs and partial formalizations, 8 December 2026.** The accompanying manuscripts are made available for scientific examination. None is presented as an accepted publication, a verified priority claim, or a complete formalization of all results.

## Programmes

- Finite deterministic continuation and state complexity: [finite-state continuation](../../papers/finite_state_continuation/main.pdf), [invariant boxes](../../papers/invariant_boxes_and_markov_lifts/main.pdf), [reversible covers](../../papers/reversible_covers_and_polynomial_horizons/main.pdf), [circle tracking](../../papers/rotation_tracking_and_deep_rank_one/main.pdf), [multidimensional tracking](../../papers/torus_tracking_and_ball_risk/main.pdf).
- Stochastic affine realizations: [positive affine realizations](../../papers/positive_affine_realizations/main.pdf), [rank-deficient lifts](../../papers/rank_deficient_markov_lifts/main.pdf), [hidden spectra](../../papers/hidden_spectra_and_positive_decoding/main.pdf), [tree-exponent bounds and statistical minimality](../../papers/tree_exponent_and_statistical_minimality/main.pdf). The latest working bounds for eight states are 1/34 and 1/28. The binomial optimum for N>=8 remains unresolved.
- Factorization and acquisition: [optimization quotients](../../papers/optimization_quotients_and_access/main.pdf), [Gram quotients and jets](../../papers/stable_gram_quotients_and_jet_ranks/main.pdf), [deep reducing subspaces and global stability](../../papers/reducing_subspaces_and_gram_stability/main.pdf). Arbitrary-width behavioral minimality and sharp horizons are not claimed.
- Information and distribution: [joint-reader tradeoff](../../papers/joint_reader_perception_tradeoff/main.pdf). Known Wasserstein interpolation and other classical tools are credited.
- Externally posed research question: [finite-memory entropy estimation](../../open_questions/finite_memory_entropy_estimation.md), based on Berg–Ordentlich–Shayevitz (2025), pending current status and curator review.

The papers use a common set of mathematical models, but their results should not be interchanged without matching quantifiers and hypotheses. In particular persistent state count, input/sample acquisition, encoding, query evaluation, decoding, numerical precision and time are different resources. The current manuscript supersedes any weaker lower bound for the eight-state problem in earlier papers; the new bound is not an exact solution.

## Reproducibility

Each selected manuscript includes its LaTeX source and compiled PDF. The three included Python scripts are exact finite rational certificate checks using the standard library only. The [Lean directory](../../formalizations/affine_continuation_c/README.md) lists the precise scope and pinned dependencies of checked declarations.

All material is contributed as original mathematical writing by Researcher C (AI-assisted). External results and dependencies remain subject to their own attribution and licensing; no third-party source files or datasets are incorporated. Companion results attributed to other researchers are references, not a claim of independent authorship of their work. Independent review, priority checks and any repository-wide licensing decision remain pending.
