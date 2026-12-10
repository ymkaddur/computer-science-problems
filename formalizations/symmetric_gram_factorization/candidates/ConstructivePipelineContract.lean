import Scientific.Algebra.MinimumSaturationConstructor

/-!
# Candidate logical contract for the complete CSP-0019 constructor

This file contains only the dependency-light logic that the concrete finite
chain-ring backend must instantiate.  It formalizes two issues that are easy to
lose in a class-only implementation:

* merging candidates by a complete signature preserves representability of an
  actual retained representative; and
* the saturation constructor returns a verified factor, not only a witness of
  an abstract terminal state.

The concrete DVR, BONG, Beli, orbit, Smith and terminal structures remain
separate obligations.  This candidate was not compiled at creation time because
the inherited shared compute-lease path was absent.  It must not be counted as
checked until a bounded run and axiom inspection succeed.
-/

namespace Scientific.Algebra.ConstructivePipelineContract

open Scientific.Algebra.MinimumSaturationConstructor

universe u v

/-- Abstract representative compression by a complete isometry signature. -/
structure CompressionContract where
  Candidate : Type u
  Signature : Type v
  signature : Candidate → Signature
  representative : Signature → Candidate
  equivalent : Candidate → Candidate → Prop
  represented : Candidate → Prop
  representative_equivalent : ∀ candidate,
    equivalent candidate (representative (signature candidate))
  represented_congr : ∀ {left right},
    equivalent left right → (represented left ↔ represented right)

/-- Every represented candidate has a represented actual representative of its
signature.  This is the logical kernel used by compatible-lift compression. -/
theorem represented_representative
    (system : CompressionContract)
    (candidate : system.Candidate) :
    system.represented candidate ↔
      system.represented
        (system.representative (system.signature candidate)) :=
  system.represented_congr (system.representative_equivalent candidate)

/-- Add a direct factor verifier to the checked saturation/minimum interface. -/
structure VerifiedSaturatedWidthSystem extends SaturatedWidthSystem where
  validFactor : {width : Nat} → Factor width → Prop
  constructed_valid : {width : Nat} → (lift : Lift width) →
    validFactor
      (constructedFactor toSaturatedWidthSystem lift)

/-- A least represented compatible lift yields an explicitly verified
least-width factor. -/
theorem minimumVerifiedConstructedFactor
    (system : VerifiedSaturatedWidthSystem)
    (width : Nat) (selected : system.Lift width)
    (minimalLift : ∀ other, system.Lift other → width ≤ other) :
    ∃ factor : system.Factor width,
      system.validFactor factor ∧
      ∀ other, system.Factor other → width ≤ other := by
  let factor := constructedFactor system.toSaturatedWidthSystem selected
  refine ⟨factor, system.constructed_valid selected, ?_⟩
  intro other otherFactor
  exact minimalLift other
    (system.toSaturatedWidthSystem.factorToLift otherFactor)

end Scientific.Algebra.ConstructivePipelineContract

#print axioms Scientific.Algebra.ConstructivePipelineContract.represented_representative
#print axioms Scientific.Algebra.ConstructivePipelineContract.minimumVerifiedConstructedFactor
