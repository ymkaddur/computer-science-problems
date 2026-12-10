import symmetric_gram_factorization.candidates.CSP0019ConstructorComposition
import symmetric_gram_factorization.candidates.DVRJetCokernelBackend
import symmetric_gram_factorization.candidates.BeliIdentityTargetEvaluator
import symmetric_gram_factorization.candidates.FiniteBeliTranscriptBuilder

/-!
# Concrete backend composition for CSP-0019

This candidate records the final data flow from a matrix-cokernel DVR jet and a
finite Beli transcript to the already developed orbit/saturation/terminal
constructor.  It does not assert Beli's theorem as an axiom: a concrete
instantiation must supply the published equivalence between a passing transcript
and integral representation.

The file was not compiled because the shared compute lease was owned by another
researcher.
-/

namespace Scientific.Algebra.ConcreteCSP0019Composition

open Scientific.Algebra.CSP0019ConstructorComposition

universe u v

structure ConcreteInput where
  RingElement : Type u
  MatrixInput : Type v
  backend : Scientific.Algebra.DVRJetCokernelBackend.CokernelJet
  matrix : MatrixInput
  rank : Nat
  ramification : Nat
  diagonalFeasible : Bool

structure ConcreteConstructorData (input : ConcreteInput) where
  /-- In a concrete instantiation `abstract.Lift width` is the subtype of
  compatible lifts accepted at that width, rather than the set of all lifts. -/
  abstract : ConstructorData
  quadraticTables :
    Scientific.Algebra.FiniteBeliTranscriptBuilder.QuadraticTables
  sourceNorms : (width : Nat) → abstract.Lift width →
    List (Scientific.Algebra.FiniteBeliTranscriptBuilder.NormDatum quadraticTables)
  accepted_of_lift : ∀ width lift,
    Scientific.Algebra.BeliIdentityTargetEvaluator.passes
      (Scientific.Algebra.FiniteBeliTranscriptBuilder.buildInput
        quadraticTables input.ramification width (sourceNorms width lift)) = true
  representation_iff : ∀ width lift,
    Scientific.Algebra.BeliIdentityTargetEvaluator.passes
        (Scientific.Algebra.FiniteBeliTranscriptBuilder.buildInput
          quadraticTables input.ramification width (sourceNorms width lift)) = true ↔
      (abstract.saturationData width).represented (abstract.initial lift)

/-- Once the first accepted actual compatible lift is supplied, the concrete
finite backend produces a verified least-width factor through listed saturation
and terminal pullback. -/
theorem concrete_minimum_factor
    (input : ConcreteInput) (data : ConcreteConstructorData input)
    (width : Nat) (selected : data.abstract.Lift width)
    (minimal : ∀ other, data.abstract.Lift other → width ≤ other) :
    ∃ factor : data.abstract.Factor width,
      data.abstract.validFactor factor ∧
      ∀ other, data.abstract.Factor other → width ≤ other :=
  minimumVerifiedFactor data.abstract width selected minimal

end Scientific.Algebra.ConcreteCSP0019Composition
