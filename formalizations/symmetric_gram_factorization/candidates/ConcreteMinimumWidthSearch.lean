import symmetric_gram_factorization.candidates.BeliWidthSearch

/-!
# Factor-to-retained-record transfer for minimum width

This candidate isolates the concrete implication needed for minimality without
pretending that every compatible lift has already been accepted.  A finite
factor first gives a compatible integral lift; traced compression gives an
actual retained record integrally isometric to it; Beli's theorem then makes
that retained record pass the finite transcript at the same width.

The domain-specific instantiation supplies those three proved maps.  The theorem
below only composes them and returns an actual accepted record from the retained
finite list.  It was not compiled because the shared compute lease was occupied.
-/

namespace Scientific.Algebra.ConcreteMinimumWidthSearch

open Scientific.Algebra.BeliWidthSearch
open Scientific.Algebra.FiniteBeliTranscriptBuilder

universe u v w

structure FactorRetainedTransfer where
  tables : QuadraticTables
  ramification : Nat
  Compatible : Nat → Type u
  Factor : Nat → Type v
  Retained : Type w
  records : List (LiftRecord tables Retained)
  factorToCompatible : {width : Nat} → Factor width → Compatible width
  represented : {width : Nat} → Compatible width → Prop
  factorRepresented : {width : Nat} → (factor : Factor width) →
    represented (factorToCompatible factor)
  retainedOf : {width : Nat} → Compatible width → LiftRecord tables Retained
  retained_member : ∀ {width} (lift : Compatible width),
    retainedOf lift ∈ records
  retainedAccepted_iff : ∀ {width} (lift : Compatible width),
    recordAccepted tables ramification width (retainedOf lift) ↔ represented lift

/-- Every finite factor yields an actual retained record that passes the Beli
transcript at exactly the same width. -/
theorem factor_has_accepted_record (data : FactorRetainedTransfer)
    {width : Nat} (factor : data.Factor width) :
    ∃ record, record ∈ data.records ∧
      recordAccepted data.tables data.ramification width record := by
  let lift := data.factorToCompatible factor
  let record := data.retainedOf lift
  refine ⟨record, data.retained_member lift, ?_⟩
  exact (data.retainedAccepted_iff lift).2 (data.factorRepresented factor)

end Scientific.Algebra.ConcreteMinimumWidthSearch
