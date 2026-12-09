import Init

/-!
# Finite-precision normal forms

A contracting correction on a finite precision filtration admits a
constructive inverse after a bounded number of iterations. The theorem
does not require a finite-type enumeration, completeness, or choice.

In a finite DVR quotient, `close j` is congruence modulo pi^j. The last
theorem transfers every fiber of a nonlinear map to its normal form
whenever the stated factorization and contracting correction are proved.
Those algebraic premises must be instantiated separately.
-/

namespace FinitePrecision

universe u v

/-- Iterate a supplied correction, without any search over states. -/
def correctionIterate {A : Type u} (step : A → A) (seed : A) : Nat → A
  | 0 => seed
  | j + 1 => step (correctionIterate step seed j)

/-- A finite filtration with one-digit contraction gives an exact
fixed point in N steps, and the fixed point is unique. -/
theorem finite_contraction
    {A : Type u} (close : Nat → A → A → Prop) (N : Nat)
    (step : A → A) (seed : A)
    (hzero : ∀ a b, close 0 a b)
    (hsep : ∀ a b, close N a b → a = b)
    (hstep : ∀ j a b, close j a b → close (j + 1) (step a) (step b)) :
    step (correctionIterate step seed N) = correctionIterate step seed N ∧
      ∀ a, step a = a → a = correctionIterate step seed N := by
  have hconsecutive : ∀ j : Nat,
      close j (correctionIterate step seed j)
        (correctionIterate step seed (j + 1)) := by
    intro j
    induction j with
    | zero => exact hzero _ _
    | succ j ih => exact hstep j _ _ ih
  have hfix : step (correctionIterate step seed N) =
      correctionIterate step seed N :=
    (hsep _ _ (hconsecutive N)).symm
  refine ⟨hfix, ?_⟩
  intro a ha
  have hall : ∀ j : Nat, close j a (correctionIterate step seed N) := by
    intro j
    induction j with
    | zero => exact hzero _ _
    | succ j ih =>
      have hh := hstep j a (correctionIterate step seed N) ih
      rw [ha, hfix] at hh
      exact hh
  exact hsep _ _ (hall N)

/-- Explicit two-sided inverse for a finite-precision coordinate change.
The correction for target z is typically u ↦ z - g(u), where the
coordinate change is u ↦ u + g(u). -/
theorem finite_coordinate_inverse
    {A : Type u} (close : Nat → A → A → Prop) (N : Nat)
    (phi : A → A) (step : A → A → A)
    (hzero : ∀ a b, close 0 a b)
    (hsep : ∀ a b, close N a b → a = b)
    (hstep : ∀ z j a b,
      close j a b → close (j + 1) (step z a) (step z b))
    (hsolve : ∀ z a, phi a = z ↔ step z a = a) :
    (∀ z, phi (correctionIterate (step z) z N) = z) ∧
      (∀ a, correctionIterate (step (phi a)) (phi a) N = a) := by
  constructor
  · intro z
    have hc := finite_contraction close N (step z) z hzero hsep (hstep z)
    exact (hsolve z _).mpr hc.1
  · intro a
    have hc := finite_contraction close N (step (phi a)) (phi a)
      hzero hsep (hstep (phi a))
    exact (hc.2 a ((hsolve (phi a) a).mp rfl)).symm

/-- The same explicit inverse is an exact simultaneous fiber transport.
No output coordinate is optimized or inverted separately. The normal
form may itself contain a residual nonlinear system. -/
theorem finite_precision_normal_form
    {A : Type u} {B : Type v}
    (close : Nat → A → A → Prop) (N : Nat)
    (phi : A → A) (step : A → A → A)
    (original normal : A → B)
    (hzero : ∀ a b, close 0 a b)
    (hsep : ∀ a b, close N a b → a = b)
    (hstep : ∀ z j a b,
      close j a b → close (j + 1) (step z a) (step z b))
    (hsolve : ∀ z a, phi a = z ↔ step z a = a)
    (hform : ∀ a, original a = normal (phi a)) :
    ∃ inverse : A → A,
      (∀ a, inverse (phi a) = a) ∧
      (∀ z, phi (inverse z) = z) ∧
      (∀ z b, original (inverse z) = b ↔ normal z = b) := by
  have h := finite_coordinate_inverse close N phi step hzero hsep hstep hsolve
  let inverse : A → A := fun z => correctionIterate (step z) z N
  refine ⟨inverse, h.2, h.1, ?_⟩
  intro z b
  have hz : phi (inverse z) = z := h.1 z
  rw [hform (inverse z), hz]

end FinitePrecision

#print axioms FinitePrecision.finite_contraction
#print axioms FinitePrecision.finite_coordinate_inverse
#print axioms FinitePrecision.finite_precision_normal_form
