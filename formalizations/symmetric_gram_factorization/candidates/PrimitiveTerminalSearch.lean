import symmetric_gram_factorization.candidates.FiniteSearchKernels

/-!
# Finite terminal enumeration and certified lifting

The primitive terminal stage enumerates bounded residue pairs `(T, X)`, tests
the Gram and Beli conditions, and lifts the first accepted pair to an actual
factor.  This candidate formalizes the finite search and the fact that the
returned factor is certified.  The concrete local-ring predicates and the
split Gram correction remain domain modules.

The file was not compiled because the inherited compute lease was absent.
-/

namespace Scientific.Algebra.PrimitiveTerminalSearch

open Scientific.Algebra.FiniteSearchKernels

universe u v

/-- Finite data for terminal enumeration at one fixed width. -/
structure TerminalSearchData where
  Candidate : Type u
  Factor : Type v
  candidates : List Candidate
  accepted : Candidate → Prop
  acceptedDecidable : DecidablePred accepted
  complete : ∃ candidate, candidate ∈ candidates ∧ accepted candidate
  lift : (candidate : Candidate) → accepted candidate → Factor
  valid : Factor → Prop
  lift_valid : ∀ candidate proof, valid (lift candidate proof)

/-- The first accepted residue pair is lifted to an actual terminal factor. -/
def constructTerminalFactor (data : TerminalSearchData) : data.Factor := by
  letI : DecidablePred data.accepted := data.acceptedDecidable
  let selected := choosePassing data.accepted data.candidates data.complete
  exact data.lift selected.1 selected.2.2

/-- The factor returned by terminal enumeration satisfies the concrete Gram
verification predicate supplied by the backend. -/
theorem constructTerminalFactor_valid (data : TerminalSearchData) :
    data.valid (constructTerminalFactor data) := by
  letI : DecidablePred data.accepted := data.acceptedDecidable
  let selected := choosePassing data.accepted data.candidates data.complete
  exact data.lift_valid selected.1 selected.2.2

end Scientific.Algebra.PrimitiveTerminalSearch

#print axioms Scientific.Algebra.PrimitiveTerminalSearch.constructTerminalFactor_valid
