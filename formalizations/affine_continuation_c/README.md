# Verified mathematical fragments for affine continuations

Lean 4.33.1; Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. These files were checked in an existing local installation on 8 December 2026. No new third-party dependencies are bundled.

For the imported modules, add the current directory and your existing Mathlib dependency paths to LEAN_PATH. Compile prerequisites in order with `lean -o Module.olean Module.lean`, then check the dependent files. The exact local verification used one thread and a 2048 MB ceiling with warnings treated as errors. Build products are excluded.

The files TwoProbeBound, IntervalEndpointBound, ReachabilityAndGram, IntervalHullAndBinomial, PositiveAffineCore, QuarticRiskCore and ContinuationPlateauCore contain earlier verified components. The quartic chain is QuarticRiskCore -> QuarticProbabilityAlgebraic -> QuarticPolynomialBound. TreeExponentRisk imports QuarticProbabilityAlgebraic. SevenStateAlgebraicLower imports TreeExponentRisk and QuarticPolynomialBound.

- quartic_polynomial_probability_bound: the entire static degree-four lower bound, including the normalization and unbiasedness constraints.
- eight_tree_dual_identity and eight_tree_probability_lower: exact rational finite root/exponent risk certificate for a symmetric quadratic tree denominator.
- seven_tree_dual_identity, seven_tree_probability_lower and seven_state_algebraic_lower: high-rank algebraic branch and combination with the degree-four branch, **conditional on the stated structural dichotomy and normalized coefficient-risk identity**.

- QuinticRisk imports QuarticRiskCore: four declarations certify the exact positive quadratic forms, dual inequality, and risk at least 31287/1000000 for the explicit interval-square factorization. The general cubic factorization and dynamic rank reduction are paper proofs.
- StochasticReduction imports QuarticRiskCore: seven declarations including the exact two-way law reduction and bounded conditional-mean decoder with no greater squared risk.
- ApproximateStochasticReduction and StatisticalMinimality import StochasticReduction: five and two declarations respectively, including total-variation continuation error and geometric recurrence, plus the exact irredundant-state-count lower bound for distinct likelihood profiles.
- QuantitativeMinimality imports StochasticReduction: four checked declarations give the exact signed profile-energy defect identity, the stochastic factorization trace bound, the quantitative profile-separation inequality and its uniform-profile L1 version. The sharper oscillation version and fixed-affine-channel minimax theorem remain paper proofs.

The latest five modules were checked with exit code zero; the printed principal axiom dependencies were propext, Classical.choice and Quot.sound. These statements do not formalize the analytic polynomial rigidity, generator existence, class decomposition or Markov chain tree theorem. The general dynamic minimax theorem for seven states therefore remains a paper proof; the lower bound for eight states is also not a complete Lean theorem. There are 63 checked theorem declarations in this selected development, including auxiliary lemmas (22 newly checked in the seventh phase and continuation supplement). Earlier failed exploratory Lean files are not included. No model or empirical benchmark is involved.
