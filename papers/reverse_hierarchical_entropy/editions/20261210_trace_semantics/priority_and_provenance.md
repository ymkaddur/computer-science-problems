# Priority and provenance note — finite-trace Shannon supplement

**Assessment date:** 10 December 2026

**Disposition:** targeted comparison completed; exhaustive priority certification remains open.

## Exact external problem and inherited lower bound

The protected problem is the finite-state Shannon entropy model in Tomer Berg, Or Ordentlich and Ofer Shayevitz, [*Memory Complexity of Estimating Entropy and Mutual Information*, arXiv:2406.06312v3](https://arxiv.org/abs/2406.06312), published in *IEEE Transactions on Information Theory* 71(5), 3334--3349 (2025). Its machine has a predetermined initial state, a randomized time-invariant update driven by one iid observation, and a fixed estimate on every state. The trace supplement uses its Theorem 2, equation (7), only for the linear lower-bound leg. The reverse-hierarchy upper construction, finite-time guarantee and state inventory are separate contributions and are not attributed to that source.

The lower-bound route in the BOS paper rests on the finite-memory uniformity-testing model developed in Berg, Ordentlich and Shayevitz, [*On the Memory Complexity of Uniformity Testing*](https://proceedings.mlr.press/v178/berg22a.html), COLT 2022. The earlier finite-memory Bernoulli estimator is Berg, Ordentlich and Shayevitz, [*Deterministic Finite-Memory Bias Estimation*](https://proceedings.mlr.press/v134/berg21a.html), COLT 2021. Neither paper contains the reverse hierarchical entropy estimator proved in the present supplement.

## Closest streaming comparators

Jayadev Acharya, Sourbh Bhadane, Piotr Indyk and Ziteng Sun, [*Estimating Entropy of Distributions in Constant Space*](https://arxiv.org/abs/1911.07976), give a constant-number-of-words streaming estimator with sample complexity linear in the alphabet size at fixed accuracy. Maryam Aliakbarpour, Andrew McGregor, Jelani Nelson and Erik Waingarten, [*Estimation of Entropy in Constant Space with Improved Sample Complexity*](https://arxiv.org/abs/2205.09804), improve that sample dependence. These works are essential comparators, but their stated resource is a constant number of machine words whose bit length can grow with the alphabet and accuracy parameters. They do not by their abstracts establish an `O(n)` count of persistent finite states under the BOS asymptotic state-machine contract. Consequently, linear sample dependence by itself is not claimed as new here.

## Targeted current-status check

The 10 December 2026 check covered:

1. the current arXiv record and journal metadata for arXiv:2406.06312;
2. exact-phrase and subject searches for later finite-state entropy-estimation state bounds;
3. the current publication lists of Tomer Berg, Or Ordentlich and Ofer Shayevitz, including their listed 2026 publications; and
4. the two constant-space entropy-estimation comparators above.

No later primary item was found in those channels that states a linear-state Shannon entropy estimator under the exact BOS contract or otherwise claims the fixed-tolerance `Theta(n)` conclusion proved in the supplement. This negative search result is evidence for continued priority review, not proof of novelty. Citation-index coverage, unpublished manuscripts, differently titled equivalent constructions and all non-English literature were not exhausted.

## Candidate contribution boundary

The candidate mathematical contribution is the combination of:

- one complete padded binary tree ordered from many cheap parents to few expensive parents;
- selection-weighted rejection sampling whose rare-parent waiting cost cancels after averaging over the selecting observation;
- one shared rounded accumulator whose precision changes with the layer;
- a literal state allocation with triangular accepted/one counters;
- a uniform expected ordinary-time bound; and
- the deterministic-time inequality `terminal risk + E[T]/t`, directly inside the original finite-state contract.

The `Omega(n)` lower bound, entropy chain rule, binomial plug-in bias inequality, Hoeffding inequality, geometric waiting identities and Markov inequality are established antecedents. The supplement's priority claim must therefore concern the particular finite-state construction and complete composition, not those ingredients separately.

## Internal provenance of this edition

The trace supplement preserves the earlier reverse-hierarchy manuscript and its historical editions. It adds a different proof interface for the previously open complete-trial, cardinality and BOS-composition links:

- the complete written finite-trace proof is `../../finite_trace_semantics_and_bos_bridge.md`;
- the `Init`-only kernel sources are `../../../../formalizations/reverse_hierarchical_entropy/FiniteTraceKernel.lean`, `../../../../formalizations/reverse_hierarchical_entropy/LiteralStateBOS.lean`, `../../../../formalizations/reverse_hierarchical_entropy/ConcreteScheduleRisk.lean`, and the integrated padded-machine continuation `../../../../formalizations/reverse_hierarchical_entropy/ShannonIntegratedBridge.lean`;
- the exact bounded verification receipts are `../../verification_receipts/G5_C5/formalization_check_0001_finite_trace_bos_success.json`, `../../verification_receipts/G5_C5/formalization_check_0002_concrete_schedule_risk_success.json`, `../../verification_receipts/G5_C5/formalization_check_0003_integrated_shannon_bridge_success.json`, and `../../verification_receipts/G5_C5/formalization_check_0004_actual_machine_analytic_adapter_success.json`; and
- the formal/written boundary is recorded in `formalization_scope.md`.

Section 10 of the written source now audits the full dependency chain against the inherited BOS contract. The conclusion uses the same fixed initial state, finite state count, one-iid-symbol homogeneous randomized update, fixed decoder and `sup_p limsup_t` order as equations (1)--(3). The upper proof is independent of the BOS lower bound; the lower bound is invoked only after the machine has met that contract. No stationarity, irreducibility, reset, free-clock or positive-mass lower-bound hypothesis is added.

This edition does not transfer review, PDF provenance or verification status from an older source. It does not claim the broader signed-partition-family upper theorem, external peer review, arXiv submission, journal acceptance or certified priority.
