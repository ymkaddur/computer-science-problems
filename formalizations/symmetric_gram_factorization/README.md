# Symmetric Gram factorization formalization

The checked target for this programme is split into fourteen lightweight interfaces:

- [`Scientific.Algebra.GramLifting`](../Scientific/Algebra/GramLifting.lean) abstracts a bilinear pairing and states the exact second-order Gram correction, residual-vanishing lift, square-zero lift and reusable split-correction package. It uses `Init` alone. Its bounded Lean 4.33.1 recheck succeeded with all six printed declarations axiom-free.
- [`Scientific.Algebra.FinitePrecision`](../Scientific/Algebra/FinitePrecision.lean) gives arbitrary-schedule finite contraction, an explicit two-sided coordinate inverse, simultaneous fiber transport and a precision-doubling specialization. Its bounded Lean 4.33.1 check succeeded with all printed declarations axiom-free.
- [`Scientific.Algebra.FiniteSaturation`](../Scientific/Algebra/FiniteSaturation.lean) implements strict representability-preserving descent, records an explicit trace, pulls a terminal witness back through it, and proves the trace-length defect bound. Its bounded check succeeded with all three printed declarations axiom-free.
- [`Scientific.Algebra.DefectCoset`](../Scientific/Algebra/DefectCoset.lean) proves that a multiplication-closed defect threshold in an exponent-two commutative squareclass group defines an equivalence relation and quotient. Its bounded check succeeded with all three printed declarations axiom-free.
- [`Scientific.Algebra.MinimumTransfer`](../Scientific/Algebra/MinimumTransfer.lean) transfers feasibility and least width between compatible lifts and factors. Its bounded check succeeded with both printed declarations axiom-free.
- [`Scientific.Algebra.MinimumSaturationConstructor`](../Scientific/Algebra/MinimumSaturationConstructor.lean) composes a least compatible lift with `FiniteSaturation`, terminal witness formation and pullback to produce a least-width factor. Its printed theorem is axiom-free.
- [`Scientific.Algebra.PrecisionBudget`](../Scientific/Algebra/PrecisionBudget.lean) checks that the fixed input precision survives two inclusion-denominator losses and one approximation loss. All four printed declarations passed; two use only standard `propext` through `max` simplification.
- [`Scientific.Algebra.SixCopyReflection`](../Scientific/Algebra/SixCopyReflection.lean) verifies the exact exponent-two residue action exchanging five copies of one pattern with one background copy and proves involutivity.
- [`Scientific.Algebra.SixCopyIntegralMatrix`](../Scientific/Algebra/SixCopyIntegralMatrix.lean) verifies concretely that the integer matrix `3I-J` has Gram matrix `9I`; scaling by the inverse of three gives the integral orthogonal reflection used in the dyadic orbit cover.
- [`Scientific.Algebra.OrbitMultiplicity`](../Scientific/Algebra/OrbitMultiplicity.lean) verifies the repeated four-copy transfer, residual bound and total multiplicity preservation.
- [`Scientific.Algebra.BongAlternation`](../Scientific/Algebra/BongAlternation.lean) verifies that adjacent alternating good-BONG invariants sum to at most `2e` when `alpha+u<=e`, eliminating the additional strict prefix condition at this numerical layer.
- [`Scientific.Algebra.ScaledOrthogonality`](../Scientific/Algebra/ScaledOrthogonality.lean) proves that a scalar-normalized transform with Gram scalar `n` forces `n` to be a unit.
- [`Scientific.Algebra.AdjoinTransport`](../Scientific/Algebra/AdjoinTransport.lean) proves that a base-preserving linear equivalence identifies two one-generator extensions once the forward and inverse generator decompositions are supplied. The manuscript derives those decompositions from an integral isometry carrying one residue line to the other.
- [`Scientific.Algebra.DiagonalGramRecovery`](../Scientific/Algebra/DiagonalGramRecovery.lean) proves exact recovery from the diagonal Smith equation and the fixed-working-precision approximation theorem using `PrecisionBudget`.

The [`MatrixGramLifting` candidate](candidates/MatrixGramLifting.lean) instantiates the algebra with rectangular matrices, proves congruence transport and derives both cross identities from a split-surjectivity certificate. The smaller [`MatrixSplitCross` candidate](candidates/MatrixSplitCross.lean) isolates only the split-certificate bridge. Neither is part of the checked target. Separate 28-second attempts at the charter ceiling of 1 GiB timed out without a theorem result, after earlier 768 MiB attempts failed or timed out at the import boundary. No theorem in either matrix candidate is counted as kernel-verified.

The [end-to-end formalization contract](END_TO_END_CONTRACT_20261210.md) now
specifies the concrete finite-chain, quotient, compatible-lift, BONG, Beli,
orbit, Smith, terminal and complexity interfaces required for the principal
theorem. The dependency-light
[`ConstructivePipelineContract` candidate](candidates/ConstructivePipelineContract.lean)
formalizes representative-preserving compression and the final verified-factor
composition over the already checked saturation/minimum interfaces. It was not
compiled because the inherited shared compute-lease path is absent, and it is
not counted as checked.

The latest constructor closure adds four further uncompiled candidates:

- [`OrbitProfileCompression`](candidates/OrbitProfileCompression.lean) gives a
  legal sequential six-copy trace for every same-type multiplicity profile and
  proves the residual bound and total preservation.
- [`SmithCertificateKernel`](candidates/SmithCertificateKernel.lean) records
  unit changes, ordered Smith exponents, inverse laws and the exact diagonal
  Gram-recovery certificate.
- [`PrimitiveTerminalSearch`](candidates/PrimitiveTerminalSearch.lean) scans
  the exhaustive bounded terminal list and lifts the first accepted residue
  pair to a directly verified factor.
- [`CSP0019ConstructorComposition`](candidates/CSP0019ConstructorComposition.lean)
  composes listed saturation, terminal witness pullback, direct factor
  verification and least-width transfer.

These files are source-level formalization progress only. None was compiled or
axiom-inspected; the shared lease is currently owned by another researcher.

Three further dependency-light candidates make the remaining finite logical
adapters explicit: [`FiniteSearchKernels`](candidates/FiniteSearchKernels.lean)
constructively selects a passing entry from a finite list and records the four
width cases; [`TracedRepresentativeCompression`](candidates/TracedRepresentativeCompression.lean)
retains an actual allowed block-choice trace for every signature; and
[`FiniteOrbitSaturation`](candidates/FiniteOrbitSaturation.lean) builds the
`FiniteSaturation.next` operation from a complete finite orbit list and a
decidable exact representation predicate. They are also uncompiled candidates
and are not counted as kernel-checked.

The latest transcript closure adds two more uncompiled candidates:

- [`JetElementAlgorithms`](candidates/JetElementAlgorithms.lean) turns the
  cokernel image solvers into element-level divisibility, promised quotient and
  finite valuation procedures.
- [`FiniteBeliTranscriptBuilder`](candidates/FiniteBeliTranscriptBuilder.lean)
  computes source `beta`, prefix squareclasses, bracketed defects and rational
  complement witnesses from the finite quadratic tables and good-BONG norm
  records.
- [`BeliWidthSearch`](candidates/BeliWidthSearch.lean) scans the retained actual
  compatible lifts at each of the four widths and records the first accepted
  representative and the failed earlier width Booleans.
- [`FiniteQuadraticTableBuilder`](candidates/FiniteQuadraticTableBuilder.lean)
  spells out finite unit-squareclass representative selection, defect
  maximization and primitive ternary Hilbert searches over a cokernel jet.
- [`ConcreteMinimumWidthSearch`](candidates/ConcreteMinimumWidthSearch.lean)
  isolates the factor-to-compatible-to-retained accepted-record implication
  used to prove minimality without assuming that retained lifts are preaccepted.

They are not kernel receipts.

The concrete backend completion adds four more uncompiled candidates:

- [`DVRJetCokernelBackend`](candidates/DVRJetCokernelBackend.lean) records the
  Smith-cokernel labels, image-membership valuation and promised division logic
  for `O/(pi^J)`.
- [`GraphTransferMatrices`](candidates/GraphTransferMatrices.lean) records the
  rectangular cross-block cancellation and Schur inverse certificate used by
  good-BONG transfers and distant-scale shears.
- [`BeliIdentityTargetEvaluator`](candidates/BeliIdentityTargetEvaluator.lean)
  defines the finite doubled-threshold evaluator and proves condition (iv)
  impossible for the identity target; it does not reprove Beli's theorem.
- [`ConcreteCSP0019Composition`](candidates/ConcreteCSP0019Composition.lean)
  connects the concrete backend transcript with the existing listed-saturation
  and minimum-factor composition.

These files are also source-level candidates only. In particular, the Beli
equivalence remains a correctly attributed external mathematical theorem until
it is imported from a formal library or formalized.

The checked modules now cover the concrete six-copy integer matrix identity, its residue action, legal multiplicity compression, conditional one-generator extension transport, exact diagonal Smith recovery and precision arithmetic used by the manuscript. They do not prove compatible integral lift enumeration, DVR valuation statements, good-BONG formation, Beli's integral representation theorem, Smith-form formation, distant-scale graph-matrix formation or the bounded-core searches. See the [complete theorem composition](../../research_programs/symmetric_gram_factorization/complete_minimum_factor_theorem.md), the [global criterion](../../research_programs/symmetric_gram_factorization/finite_chain_gram_representation_criterion.md), and the [constructive saturation companion](../../research_programs/symmetric_gram_factorization/constructive_dyadic_gram_embeddings.md).
