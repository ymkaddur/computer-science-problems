import Mathlib

/-! Algebraic core of a single step in a common-order span test.
This is not the full tree or bit-complexity theorem. -/

namespace TreeJointReader

variable {R : Type*} [Ring R]

theorem square_polarization (x y : R) :
    (x+y)*(x+y)-x*x-y*y = x*y+y*x := by
  noncomm_ring

theorem inverse_second_order (z h : R) (hh : (1+z)*h = 1) :
    h = 1-z+z*z*h := by
  have h₁ : h + z*h = 1 := by simpa [add_mul] using hh
  have h₂ : z*h + z*z*h = z := by
    calc
      z*h + z*z*h = z*(h+z*h) := by noncomm_ring
      _ = z := by rw [h₁, mul_one]
  have he : h = 1-z*h := by
    calc
      h = (h + z*h)-z*h := by noncomm_ring
      _ = 1-z*h := by rw [h₁]
  calc
    h = 1-z*h := he
    _ = 1-(z*h+z*z*h)+z*z*h := by noncomm_ring
    _ = 1-z+z*z*h := by rw [h₂]

section Linear
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- Closure test for the deviation span after one affine-linear stage. -/
theorem affine_stage_sound (S P : Submodule K V) (x₀ : V)
    (T : V →ₗ[K] V) (hS : S ≤ P) (h₀ : T x₀ ∈ P)
    (hT : ∀ v ∈ S, T v ∈ P) (x : V) (hx : x-x₀ ∈ S) :
    x + T x - x₀ ∈ P := by
  have hz : x-x₀ ∈ P := hS hx
  have ht := hT (x-x₀) hx
  rw [map_sub] at ht
  have htx : T x ∈ P := by
    have hh := P.add_mem ht h₀
    convert hh using 1
    abel
  have hh := P.add_mem hz htx
  convert hh using 1
  abel

/-- A functional annihilating the span of reachable deviations is
constant on the underlying reachable states, and conversely. -/
theorem span_reader_constancy (X : Set V) (x₀ : V) (f : V →ₗ[K] K) :
    (∀ x ∈ X, f x = f x₀) ↔
      Submodule.span K ((fun x => x-x₀) '' X) ≤ LinearMap.ker f := by
  constructor
  · intro h
    apply Submodule.span_le.mpr
    rintro y ⟨x,hx,rfl⟩
    change x-x₀ ∈ LinearMap.ker f
    rw [LinearMap.mem_ker, map_sub, h x hx, sub_self]
  · intro h x hx
    have hy := h (Submodule.subset_span (Set.mem_image_of_mem (fun x : V => x-x₀) hx))
    rw [LinearMap.mem_ker, map_sub, sub_eq_zero] at hy
    exact hy
end Linear

#print axioms square_polarization
#print axioms inverse_second_order
#print axioms affine_stage_sound
#print axioms span_reader_constancy
end TreeJointReader
