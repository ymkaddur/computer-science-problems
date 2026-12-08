# Verified mathematical fragments for affine continuations

Lean 4.33.1; Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. These files were checked in an existing local installation on 8 December 2026. No new third-party dependencies are bundled.

For the imported modules, add the current directory and your existing Mathlib dependency paths to LEAN_PATH. Compile prerequisites in order with `lean -o Module.olean Module.lean`, then check the dependent files. The exact local verification used one thread and a 2048 MB ceiling with warnings treated as errors. Build products are excluded.

The files TwoProbeBound, IntervalEndpointBound, ReachabilityAndGram, IntervalHullAndBinomial, PositiveAffineCore, QuarticRiskCore and ContinuationPlateauCore contain earlier verified components. The quartic chain is QuarticRiskCore -> QuarticProbabilityAlgebraic -> QuarticPolynomialBound. TreeExponentRisk imports QuarticProbabilityAlgebraic. SevenStateAlgebraicLower imports TreeExponentRisk and QuarticPolynomialBound.

- quartic_polynomial_probability_bound: the entire static degree-four lower bound, including the normalization and unbiasedness constraints.
- eight_tree_dual_identity and eight_tree_probability_lower: exact rational finite root/exponent risk certificate for a symmetric quadratic tree denominator.
- seven_tree_dual_identity, seven_tree_probability_lower and seven_state_algebraic_lower: high-rank algebraic branch and combination with the degree-four branch, **conditional on the stated structural dichotomy and normalized coefficient-risk identity**.

The last five declarations were checked with exit code zero; the printed axiom dependencies were propext, Classical.choice and Quot.sound. These statements do not formalize the analytic polynomial rigidity, generator existence, class decomposition or Markov chain tree theorem. The general dynamic minimax theorem for seven states therefore remains a paper proof; the lower bound for eight states is also not a complete Lean theorem. The total checked declarations across this selected development is 41. Earlier failed exploratory Lean files are not included. No model or empirical benchmark is involved.
