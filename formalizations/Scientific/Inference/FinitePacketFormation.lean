import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Finite-dimensional packet formation interfaces

The finite transient and recurrent packet uses two different linear-algebra
facts.  An injective endomorphism of a finite-dimensional space is surjective;
conversely, a mass-preserving endomorphism has a nonzero fixed vector because
its defect has image in the proper sum-zero hyperplane.  This file isolates
the second, reusable rank-nullity interface.  It does not yet instantiate the
stochastic matrix, positivity, normalization, or BOS chart.

This is a Mathlib-dependent working candidate.  No kernel receipt is claimed.
-/

namespace Scientific.Inference.FinitePacketFormation

open Module

variable {K : Type*} [DivisionRing K]
variable {V W : Type*} [AddCommGroup V] [Module K V]
  [AddCommGroup W] [Module K W]

/-- If a square finite-dimensional linear map has image in a proper subspace,
its kernel is nontrivial.  This is the exact rank-nullity step used for the
stationary row of a finite stochastic class. -/
theorem ker_ne_bot_of_range_le_proper
    [FiniteDimensional K V] [FiniteDimensional K W]
    (f : V →ₗ[K] W) (U : Submodule K W)
    (hdim : finrank K V = finrank K W)
    (hproper : U ≠ ⊤)
    (hrange : LinearMap.range f ≤ U) :
    LinearMap.ker f ≠ ⊥ := by
  have hUlt : U < ⊤ := lt_of_le_of_ne le_top hproper
  have hUrank : finrank K U < finrank K W :=
    Submodule.finrank_lt_finrank_of_lt hUlt
  have hrank : finrank K (LinearMap.range f) < finrank K V := by
    calc
      finrank K (LinearMap.range f) ≤ finrank K U :=
        Submodule.finrank_mono hrange
      _ < finrank K W := hUrank
      _ = finrank K V := hdim.symm
  exact LinearMap.ker_ne_bot_of_finrank_lt hrank

/-- A finite-dimensional endomorphism preserving a nonzero total-mass
functional has a nonzero fixed vector.  The stochastic-class application uses
`total` as coordinate summation and `M` as right multiplication by the class
kernel. -/
theorem fixedVector_ne_zero_of_preserves_total
    [FiniteDimensional K V]
    (M : V →ₗ[K] V) (total : V →ₗ[K] K)
    (hproper : LinearMap.ker total ≠ ⊤)
    (hpreserve : total.comp M = total) :
    LinearMap.ker (LinearMap.id - M) ≠ ⊥ := by
  apply ker_ne_bot_of_range_le_proper
    (f := LinearMap.id - M) (U := LinearMap.ker total) rfl hproper
  intro y hy
  rcases hy with ⟨x, rfl⟩
  change total (x - M x) = 0
  rw [map_sub]
  have hMx : total (M x) = total x := congrFun hpreserve x
  rw [hMx]
  exact sub_self _

end Scientific.Inference.FinitePacketFormation

#print axioms Scientific.Inference.FinitePacketFormation.ker_ne_bot_of_range_le_proper
#print axioms Scientific.Inference.FinitePacketFormation.fixedVector_ne_zero_of_preserves_total
