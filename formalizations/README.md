# Formal mathematical library

The library is the primary entry point for reusable formal results. Existing historically checked mathematical sources are referenced in place, retaining their original declaration names and dependency paths. The root [Lake configuration](../lakefile.toml) and [toolchain pin](../lean-toolchain) introduce thematic targets without copying declarations. The consolidated package wiring is **not yet build-verified**.

## Theorem families

| Library target | Mathematical content | Evidence |
|---|---|---|
| `ExactCubicSDP` | [Exact two-block epigraph](exact_cubic_sdp_relaxation/Epigraph.lean) and [gap certificates](exact_cubic_sdp_relaxation/GapCore.lean) | Historically kernel-checked declarations, including the complete displayed epigraph equality. |
| `GeometricCertificates` | Minimax decoding, mass and moment inequalities, circuit bounds, relative sketches, robust acquisition, interval widths | Historically checked components; the full optimization algorithms and complexity claims remain separately scoped. |
| `AlgebraicCertificates` | Graph-supported quadratic representations, boundary stresses, correlated hulls, joint tree readers | Historically checked components; no generic rank-formation theorem is implied. |
| `ContinuationCertificates` | Finite code and observation capacity, exact kernel invariance, carry periods and spectra, product metrics, Hamming recovery | Historically checked components and exact displayed scalar period equivalence. |
| `AffineContinuation` | Affine realization and risk, quartic and tree-exponent probability bounds | Historically checked components, including the static quartic bound. The seven-state result is conditional on its displayed structural premise. |
| `MomentCertificates` | [Exact series-parallel routing](Scientific/Moments/SeriesParallel.lean): capacity interval, individual maximum attainment, greatest routing and local compatibility | **Working formalization, not kernel-checked.** |
| `InferenceCertificates` | [Finite-law decision certificates](Scientific/Inference/FiniteLaw.lean) and [occupation charts](Scientific/Inference/OccupationChart.lean): disjoint success, observable probability gap, threshold transfer, transient exit conservation and redundant stationarity equations | **Working formalization, not kernel-checked.** |
| `GramCertificates` | [Bilinear Gram correction](Scientific/Algebra/GramLifting.lean) and [finite-precision inversion](Scientific/Algebra/FinitePrecision.lean): exact second-order residual, square-zero lifting, schedule-parametric contraction, explicit coordinate equivalence and simultaneous fiber transport | **Both lightweight modules bounded-check verified; all eight representative axiom prints are empty. Concrete matrix instantiation remains an unverified candidate.** |

Each target lists its actual module roots in the configuration. The affine-continuation development retains its existing short local imports and separate source root; no checked source was rewritten to make a new import facade. New reusable modules live under the `Scientific` namespace, grouped by the protected mathematical interface.

## Verification coverage

The [historical verification record](verification_history.md) preserves the earlier checked declaration lists and exact Lean and Mathlib pins. The [affine-continuation verification record](affine_continuation_c/README.md) records that separate source family's scope. Those receipts report 108 checked declarations in the earlier core and 41 in the imported affine development, not new checks of the consolidated targets. Their counts are historical record counts, not a claim that the current package or every associated paper has been checked together.

The new series-parallel module formalizes the fixed-capacity tree problem, not the parametric convex-order formation or its binary complexity. The finite-law module isolates the final probability-gap and threshold arguments used by [CSP-0008](../problems/CSP-0008.md) and [CSP-0028](../problems/CSP-0028.md); it does not yet verify the full stochastic estimator, sparse stationary-law formation or entropy inequalities. Their mathematical proofs remain in the [research programme](../research_programs/constructive_resource_elimination/README.md).

The occupation-chart candidate isolates finite rational conservation and the redundancy of one class-exit and one stationary coordinate equation. The associated direct affine construction avoids an auxiliary reset. Graph decomposition, transient inverse existence, Cesàro convergence, stationary uniqueness and sparse endpoint formation remain outside this candidate's formal scope.

The Gram modules isolate two exact reusable layers of the CSP-0019 programme. The [programme formalization index](symmetric_gram_factorization/README.md) separates the lightweight bilinear theorem from the heavier matrix candidate and records their distinct verification states. They do not formalize the dyadic valuation estimates, good-BONG classification, integral representation theorem, compatible-lift compression or saturation constructor. The [mathematical note](../research_programs/symmetric_gram_factorization/bilinear_correction_and_finite_precision_equivalence.md) explains the logarithmic precision schedule and the remaining instantiation obligations.

The [finite-state dependency map](finite_state_dependencies.md) identifies reusable upstream BOS declarations and the new proof obligations for entropy estimation, threshold testing, and uniformity. Upstream verification is not local verification, and the newer upstream toolchain has not been merged with the present pin.

Reproduction requires the pinned Lean and matching prebuilt Mathlib/dependency environment. Use the actual target/module names, select a single relevant source, inspect its exact statement and axiom dependencies, and record a successful bounded check before changing its status. The configuration has a small selected default target rather than an all-repository build. No package build or dependency download has been run for this reorganization; Lake may fetch missing dependencies when invoked. Do not execute a broad dependency or target build on a restricted research host merely to test these declarations.

See the [publication standard](../PUBLICATION_STANDARD.md) and [central attribution record](../PROVENANCE.md).
