import Init

/-!
# Residue action of the six-copy reflection

Over residue characteristic two, the matrix `I - (1/3)J` acts as
`x_i ↦ x_i + Σ_j x_j`.  On five copies of one pattern and one copy of a
background pattern it exchanges the two multiplicities.  The integral matrix
identity and coefficient normalization are separate hypotheses in the lattice
manuscript; this file verifies the exact residue action without importing a
matrix library.
-/

namespace Scientific.Algebra.SixCopyReflection

universe u

/-- Minimal additive exponent-two interface for a residue vector space. -/
structure XorSystem (S : Type u) where
  zero : S
  add : S → S → S
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  add_zero : ∀ a, add a zero = a
  add_self : ∀ a, add a a = zero

/-- Adding the same residue twice cancels. -/
theorem add_self_left {S : Type u} (system : XorSystem S) (a b : S) :
    system.add a (system.add a b) = b := by
  rw [← system.add_assoc, system.add_self, system.zero_add]

/-- A grouped sum of five copies of `v` and one copy of `w`. -/
def fiveOneTotal {S : Type u} (system : XorSystem S) (v w : S) : S :=
  system.add
    (system.add (system.add v v) (system.add v v))
    (system.add v w)

theorem fiveOneTotal_eq {S : Type u} (system : XorSystem S) (v w : S) :
    fiveOneTotal system v w = system.add v w := by
  simp only [fiveOneTotal, system.add_self, system.zero_add]

/-- Residue action of one coordinate of `I + J`. -/
def reflect {S : Type u} (system : XorSystem S) (total coordinate : S) : S :=
  system.add coordinate total

/-- Every former `v` coordinate becomes `w`. -/
theorem reflect_repeated {S : Type u} (system : XorSystem S) (v w : S) :
    reflect system (fiveOneTotal system v w) v = w := by
  rw [reflect, fiveOneTotal_eq]
  exact add_self_left system v w

/-- The unique former `w` coordinate becomes `v`. -/
theorem reflect_background {S : Type u} (system : XorSystem S) (v w : S) :
    reflect system (fiveOneTotal system v w) w = v := by
  rw [reflect, fiveOneTotal_eq, system.add_comm v w]
  exact add_self_left system w v

/-- Applying the same residue reflection twice is the identity. -/
theorem reflect_involutive {S : Type u} (system : XorSystem S)
    (total coordinate : S) :
    reflect system total (reflect system total coordinate) = coordinate := by
  rw [reflect, reflect]
  calc
    system.add (system.add coordinate total) total =
        system.add total (system.add coordinate total) := system.add_comm _ _
    _ = system.add total (system.add total coordinate) := by
      rw [system.add_comm coordinate total]
    _ = coordinate := add_self_left system total coordinate

end Scientific.Algebra.SixCopyReflection

#print axioms Scientific.Algebra.SixCopyReflection.fiveOneTotal_eq
#print axioms Scientific.Algebra.SixCopyReflection.reflect_repeated
#print axioms Scientific.Algebra.SixCopyReflection.reflect_background
#print axioms Scientific.Algebra.SixCopyReflection.reflect_involutive
