import Mathlib

namespace CorrelatedHull

theorem square_zero_inverse {R : Type*} [Ring R] (z : R) (h : z*z = 0) :
    (1+z)*(1-z) = 1 ∧ (1-z)*(1+z) = 1 := by
  constructor <;> noncomm_ring [h]

section
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

theorem joint_functional_iff (L W : Submodule K V) (α β : V →ₗ[K] K) :
    (∀ z ∈ L, ∀ y ∈ W, α z + β (-z+y) = 0) ↔
      (∀ z ∈ L, α z = β z) ∧ (∀ y ∈ W, β y = 0) := by
  constructor
  · intro h
    constructor
    · intro z hz
      have hh := h z hz 0 W.zero_mem
      simpa [map_neg, add_eq_zero_iff_eq_neg] using hh
    · intro y hy
      simpa using h 0 L.zero_mem y hy
  · rintro ⟨h₁,h₂⟩ z hz y hy
    simp [map_add, map_neg, h₁ z hz, h₂ y hy]

def joint (L W : Submodule K V) : Set (V × V) :=
  {p | p.1 ∈ L ∧ p.2+p.1 ∈ W}

theorem product_iff (L W : Submodule K V) :
    joint L W = (L : Set V) ×ˢ ((L ⊔ W : Submodule K V) : Set V) ↔ L ≤ W := by
  constructor
  · intro h z hz
    have hh : (0,z) ∈ (L : Set V) ×ˢ ((L ⊔ W : Submodule K V) : Set V) :=
      ⟨L.zero_mem, (le_sup_left : L ≤ L ⊔ W) hz⟩
    rw [← h] at hh
    exact (by simpa [joint] using hh : z ∈ W)
  · intro h
    rw [sup_eq_right.mpr h]
    ext p
    change (p.1 ∈ L ∧ p.2+p.1 ∈ W) ↔ (p.1 ∈ L ∧ p.2 ∈ W)
    constructor
    · rintro ⟨hz, hy⟩
      refine ⟨hz, ?_⟩
      have hh := W.sub_mem hy (h hz)
      simpa using hh
    · rintro ⟨hz,hy⟩
      exact ⟨hz,W.add_mem hy (h hz)⟩
end

#print axioms square_zero_inverse
#print axioms joint_functional_iff
#print axioms product_iff
end CorrelatedHull
