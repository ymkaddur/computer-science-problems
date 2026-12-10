import Init

/-!
# Matrix-cokernel backend for a truncated DVR jet

The accompanying manuscript constructs `O/(pi^J)` as the cokernel of the
matrix of multiplication by `pi^J` on the finite free algebra
`O/2^ceil(J/e)`.  This dependency-light candidate records the executable data
emitted by that construction and proves the quotient-level soundness statements
used by the CSP-0019 constructor.

It does not assume a mysterious quotient oracle: a concrete instantiation must
provide the polynomial multiplication table, the matrices `M_t`, their Smith
solves, and the canonical label/lift maps described in the manuscript.  The
file was not compiled because the inherited shared compute lease was absent.
-/

namespace Scientific.Algebra.DVRJetCokernelBackend

universe u v

/-- Finite ambient algebra and canonical cokernel operations produced by the
Eisenstein polynomial and the Smith form of multiplication by `pi^J`. -/
structure CokernelJet where
  Ambient : Type u
  Element : Type v
  precision : Nat
  zeroA oneA : Ambient
  addA mulA : Ambient → Ambient → Ambient
  negA : Ambient → Ambient
  zero one : Element
  add mul : Element → Element → Element
  neg : Element → Element
  project : Ambient → Element
  lift : Element → Ambient
  mulPiPow : Nat → Ambient → Ambient
  project_lift : ∀ x, project (lift x) = x
  project_zero : project zeroA = zero
  project_one : project oneA = one
  project_add : ∀ x y, project (addA x y) = add (project x) (project y)
  project_mul : ∀ x y, project (mulA x y) = mul (project x) (project y)
  project_neg : ∀ x, project (negA x) = neg (project x)
  kernel_rearrange : ∀ x y error,
    x = addA y error → y = addA x (negA error)
  kernel_iff : ∀ x y,
    project x = project y ↔
      ∃ z, x = addA y (mulPiPow precision z)
  pow_comp : ∀ i j x,
    i + j ≤ precision →
    mulPiPow i (mulPiPow j x) = mulPiPow (i + j) x
  mulPiPow_add : ∀ t x y,
    mulPiPow t (addA x y) = addA (mulPiPow t x) (mulPiPow t y)
  mulPiPow_neg : ∀ t x,
    mulPiPow t (negA x) = negA (mulPiPow t x)
  image_mem_decidable : (t : Nat) → t ≤ precision → Ambient → Bool
  image_mem_correct : ∀ t ht x,
    image_mem_decidable t ht x = true ↔ ∃ y, mulPiPow t y = x
  dividePromised : (t : Nat) → t ≤ precision →
    (x : Ambient) → (∃ y, mulPiPow t y = x) → Ambient
  dividePromised_sound : ∀ t ht x proof,
    mulPiPow t (dividePromised t ht x proof) = x
  residueNonzero : Element → Bool
  inverseUnit : (x : Element) → residueNonzero x = true → Element
  inverseUnit_sound : ∀ x hx,
    mul x (inverseUnit x hx) = one ∧
      mul (inverseUnit x hx) x = one

/-- Membership in the `pi^t` image is independent of the chosen ambient lift.
The concrete reason is `im M_J ⊆ im M_t`. -/
theorem image_membership_lift_independent
    (jet : CokernelJet) (t : Nat) (ht : t ≤ jet.precision)
    (left right : jet.Ambient)
    (same : jet.project left = jet.project right)
    (leftDivisible : ∃ value, jet.mulPiPow t value = left) :
    ∃ value, jet.mulPiPow t value = right := by
  have kernel := (jet.kernel_iff left right).mp same
  rcases kernel with ⟨error, herror⟩
  rcases leftDivisible with ⟨quotient, hquotient⟩
  have hsum : t + (jet.precision - t) = jet.precision :=
    Nat.add_sub_of_le ht
  have hright := jet.kernel_rearrange left right
    (jet.mulPiPow jet.precision error) herror
  have hcomp := jet.pow_comp t (jet.precision - t) error (by
    rw [hsum])
  let correction := jet.mulPiPow (jet.precision - t) error
  refine ⟨jet.addA quotient (jet.negA correction), ?_⟩
  rw [jet.mulPiPow_add, jet.mulPiPow_neg]
  rw [hcomp]
  rw [hsum, hquotient]
  exact hright.symm

/-- Promised quotient witnesses descend to the cokernel and are directly
checkable by multiplying back. -/
def divideElement
    (jet : CokernelJet) (t : Nat) (ht : t ≤ jet.precision)
    (x : jet.Element)
    (divisible : ∃ y, jet.mulPiPow t y = jet.lift x) : jet.Element :=
  jet.project (jet.dividePromised t ht (jet.lift x) divisible)

theorem divideElement_sound
    (jet : CokernelJet) (t : Nat) (ht : t ≤ jet.precision)
    (x : jet.Element)
    (divisible : ∃ y, jet.mulPiPow t y = jet.lift x) :
    jet.project
        (jet.mulPiPow t
          (jet.dividePromised t ht (jet.lift x) divisible)) = x := by
  rw [jet.dividePromised_sound]
  exact jet.project_lift x

end Scientific.Algebra.DVRJetCokernelBackend

