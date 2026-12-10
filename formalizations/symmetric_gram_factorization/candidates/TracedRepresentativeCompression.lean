import Init

/-!
# Actual-witness compression for compatible lifts

The compatible-lift dynamic programme may merge two states only after an
integral isometry theorem proves that their complete signatures agree.  The
constructor must nevertheless retain an actual sequence of allowed block
choices, because a signature alone cannot be pulled back to a factor.

This dependency-light candidate packages that distinction.  It is not a
formalization of Beli's theorem; the completeness of the signature remains the
external/domain theorem supplied by the CSP-0019 manuscript.  The file was not
compiled because the shared compute lease was absent.
-/

namespace Scientific.Algebra.TracedRepresentativeCompression

universe u v w

/-- A finite family of integral-isometry classes represented by actual allowed
choice traces. -/
structure TracedCompressionContract where
  Choice : Type u
  Candidate : Type v
  Signature : Type w
  allowed : List Choice → Prop
  replay : List Choice → Candidate
  traceOf : Candidate → List Choice
  traceOf_allowed : ∀ candidate, allowed (traceOf candidate)
  replay_traceOf : ∀ candidate, replay (traceOf candidate) = candidate
  signature : Candidate → Signature
  equivalent : Candidate → Candidate → Prop
  represented : Candidate → Prop
  signature_complete : ∀ {left right},
    signature left = signature right → equivalent left right
  represented_congr : ∀ {left right},
    equivalent left right → (represented left ↔ represented right)
  retainedTrace : Candidate → List Choice
  retained_allowed : ∀ candidate, allowed (retainedTrace candidate)
  retained_signature : ∀ candidate,
    signature (replay (retainedTrace candidate)) = signature candidate

/-- The representative selected by a signature is a genuine replay of allowed
block choices, not an abstract class label. -/
def retainedCandidate (system : TracedCompressionContract)
    (candidate : system.Candidate) : system.Candidate :=
  system.replay (system.retainedTrace candidate)

theorem retainedCandidate_allowed (system : TracedCompressionContract)
    (candidate : system.Candidate) :
    system.allowed (system.retainedTrace candidate) :=
  system.retained_allowed candidate

/-- Every candidate is integrally equivalent to the actual retained candidate
of its signature. -/
theorem candidate_equivalent_retained (system : TracedCompressionContract)
    (candidate : system.Candidate) :
    system.equivalent candidate (retainedCandidate system candidate) := by
  apply system.signature_complete
  symm
  exact system.retained_signature candidate

/-- Compression preserves the exact representation predicate while retaining
an allowed witness trace. -/
theorem represented_retained_iff (system : TracedCompressionContract)
    (candidate : system.Candidate) :
    system.represented candidate ↔
      system.represented (retainedCandidate system candidate) :=
  system.represented_congr (candidate_equivalent_retained system candidate)

end Scientific.Algebra.TracedRepresentativeCompression

#print axioms Scientific.Algebra.TracedRepresentativeCompression.represented_retained_iff
