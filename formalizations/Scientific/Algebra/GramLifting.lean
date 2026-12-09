import Init

/-!
# Bilinear Gram correction

This module isolates the exact algebra needed by finite Gram lifting without
importing a concrete matrix library.  A `BilinearGramSystem` consists of a
factor space, an output space, a scalar action and a bilinear pairing.  Its
Gram map is the diagonal of that pairing.

The main theorem expands a correction exactly, identifies the doubled linear
error when both cross terms agree, and retains the complete quadratic
residual.  Exact lifting follows whenever that residual vanishes; the
square-zero specialization exposes the finite-quotient step used in dyadic
Gram lifting.

Concrete rectangular matrices instantiate this interface with
`pair X Y = (X * T) * Yᵀ`.  That instantiation is kept separately because the
pinned Mathlib matrix import exceeds the preferred bounded-check memory budget.
This module does not construct split certificates, compatible lattice lifts,
or the global minimum-column criterion for CSP-0019.
-/

namespace Scientific.Algebra.GramLifting

universe u v w

/-- Minimal algebraic data and laws for an exact bilinear Gram expansion. -/
structure BilinearGramSystem (Scalar : Type u) (Factor : Type v)
    (Output : Type w) where
  scalarZero : Scalar
  scalarAdd : Scalar → Scalar → Scalar
  scalarMul : Scalar → Scalar → Scalar
  factorAdd : Factor → Factor → Factor
  factorScale : Scalar → Factor → Factor
  outputZero : Output
  outputAdd : Output → Output → Output
  outputScale : Scalar → Output → Output
  pair : Factor → Factor → Output
  output_add_assoc : ∀ a b c,
    outputAdd (outputAdd a b) c = outputAdd a (outputAdd b c)
  output_add_zero : ∀ a, outputAdd a outputZero = a
  output_scale_add : ∀ s t a,
    outputScale (scalarAdd s t) a =
      outputAdd (outputScale s a) (outputScale t a)
  output_scale_mul : ∀ s t a,
    outputScale s (outputScale t a) =
      outputScale (scalarMul s t) a
  output_zero_scale : ∀ a, outputScale scalarZero a = outputZero
  pair_add_left : ∀ x y z,
    pair (factorAdd x y) z = outputAdd (pair x z) (pair y z)
  pair_add_right : ∀ x y z,
    pair x (factorAdd y z) = outputAdd (pair x y) (pair x z)
  pair_scale_left : ∀ s x y,
    pair (factorScale s x) y = outputScale s (pair x y)
  pair_scale_right : ∀ s x y,
    pair x (factorScale s y) = outputScale s (pair x y)

/-- The Gram output is the diagonal of the supplied bilinear pairing. -/
def gram {Scalar : Type u} {Factor : Type v} {Output : Type w}
    (system : BilinearGramSystem Scalar Factor Output)
    (x : Factor) : Output :=
  system.pair x x

/-- Exact second-order expansion after an arbitrary scaled correction. -/
theorem gram_add_scale
    {Scalar : Type u} {Factor : Type v} {Output : Type w}
    (system : BilinearGramSystem Scalar Factor Output)
    (x f : Factor) (t : Scalar) :
    gram system (system.factorAdd x (system.factorScale t f)) =
      system.outputAdd
        (system.outputAdd (gram system x)
          (system.outputScale t (system.pair x f)))
        (system.outputAdd
          (system.outputScale t (system.pair f x))
          (system.outputScale (system.scalarMul t t) (gram system f))) := by
  calc
    gram system (system.factorAdd x (system.factorScale t f)) =
        system.outputAdd
          (system.pair x (system.factorAdd x (system.factorScale t f)))
          (system.pair (system.factorScale t f)
            (system.factorAdd x (system.factorScale t f))) := by
      exact system.pair_add_left x (system.factorScale t f)
        (system.factorAdd x (system.factorScale t f))
    _ = system.outputAdd
          (system.outputAdd (system.pair x x)
            (system.pair x (system.factorScale t f)))
          (system.outputAdd (system.pair (system.factorScale t f) x)
            (system.pair (system.factorScale t f)
              (system.factorScale t f))) := by
      rw [system.pair_add_right, system.pair_add_right]
    _ = system.outputAdd
          (system.outputAdd (gram system x)
            (system.outputScale t (system.pair x f)))
          (system.outputAdd
            (system.outputScale t (system.pair f x))
            (system.outputScale (system.scalarMul t t) (gram system f))) := by
      rw [system.pair_scale_right, system.pair_scale_left,
        system.pair_scale_left, system.pair_scale_right,
        system.output_scale_mul]
      rfl

/-- Equal left and right cross terms produce the doubled linear error plus the
exact quadratic residual. -/
theorem gram_correction_of_cross
    {Scalar : Type u} {Factor : Type v} {Output : Type w}
    (system : BilinearGramSystem Scalar Factor Output)
    (x f : Factor) (error : Output) (t : Scalar)
    (hleft : system.pair f x = error)
    (hright : system.pair x f = error) :
    gram system (system.factorAdd x (system.factorScale t f)) =
      system.outputAdd (gram system x)
        (system.outputAdd
          (system.outputScale (system.scalarAdd t t) error)
          (system.outputScale (system.scalarMul t t) (gram system f))) := by
  rw [gram_add_scale, hleft, hright]
  rw [system.output_add_assoc]
  rw [← system.output_add_assoc
    (system.outputScale t error)
    (system.outputScale t error)
    (system.outputScale (system.scalarMul t t) (gram system f))]
  rw [← system.output_scale_add]

/-- Exact factor formation whenever the full quadratic residual vanishes. -/
theorem gram_lift_of_quadratic_vanishes
    {Scalar : Type u} {Factor : Type v} {Output : Type w}
    (system : BilinearGramSystem Scalar Factor Output)
    (target error : Output) (x f : Factor) (t : Scalar)
    (hleft : system.pair f x = error)
    (hright : system.pair x f = error)
    (hquadratic :
      system.outputScale (system.scalarMul t t) (gram system f) =
        system.outputZero)
    (htarget : target =
      system.outputAdd (gram system x)
        (system.outputScale (system.scalarAdd t t) error)) :
    ∃ y : Factor,
      y = system.factorAdd x (system.factorScale t f) ∧
      gram system y = target := by
  refine ⟨system.factorAdd x (system.factorScale t f), rfl, ?_⟩
  rw [gram_correction_of_cross system x f error t hleft hright]
  rw [hquadratic, system.output_add_zero, ← htarget]

/-- Square-zero scalars make every quadratic residual vanish exactly. -/
theorem gram_lift_square_zero
    {Scalar : Type u} {Factor : Type v} {Output : Type w}
    (system : BilinearGramSystem Scalar Factor Output)
    (target error : Output) (x f : Factor) (t : Scalar)
    (hleft : system.pair f x = error)
    (hright : system.pair x f = error)
    (hsquare : system.scalarMul t t = system.scalarZero)
    (htarget : target =
      system.outputAdd (gram system x)
        (system.outputScale (system.scalarAdd t t) error)) :
    ∃ y : Factor,
      y = system.factorAdd x (system.factorScale t f) ∧
      gram system y = target := by
  apply gram_lift_of_quadratic_vanishes system target error x f t
    hleft hright
  · rw [hsquare, system.output_zero_scale]
  · exact htarget

/-- A split correction packages the concrete right-inverse construction used to
produce both cross identities from every symmetric output error.  For matrices,
`correction E` is `E * L` once `(L * T) * Xᵀ = 1`. -/
structure SplitCorrection
    {Scalar : Type u} {Factor : Type v} {Output : Type w}
    (system : BilinearGramSystem Scalar Factor Output)
    (base : Factor) where
  correction : Output → Factor
  left_cross : ∀ error, system.pair (correction error) base = error
  right_cross : ∀ error, system.pair base (correction error) = error

/-- A split correction gives the complete exact residual formula without
repeating the cross-term proof at each lifting stage. -/
theorem split_gram_correction
    {Scalar : Type u} {Factor : Type v} {Output : Type w}
    (system : BilinearGramSystem Scalar Factor Output)
    (base : Factor) (split : SplitCorrection system base)
    (error : Output) (t : Scalar) :
    gram system
        (system.factorAdd base (system.factorScale t (split.correction error))) =
      system.outputAdd (gram system base)
        (system.outputAdd
          (system.outputScale (system.scalarAdd t t) error)
          (system.outputScale (system.scalarMul t t)
            (gram system (split.correction error)))) :=
  gram_correction_of_cross system base (split.correction error) error t
    (split.left_cross error) (split.right_cross error)

/-- Exact split correction at a square-zero layer. -/
theorem split_gram_lift_square_zero
    {Scalar : Type u} {Factor : Type v} {Output : Type w}
    (system : BilinearGramSystem Scalar Factor Output)
    (base : Factor) (split : SplitCorrection system base)
    (target error : Output) (t : Scalar)
    (hsquare : system.scalarMul t t = system.scalarZero)
    (htarget : target =
      system.outputAdd (gram system base)
        (system.outputScale (system.scalarAdd t t) error)) :
    ∃ corrected : Factor,
      corrected = system.factorAdd base
        (system.factorScale t (split.correction error)) ∧
      gram system corrected = target := by
  apply gram_lift_square_zero system target error base
    (split.correction error) t
  · exact split.left_cross error
  · exact split.right_cross error
  · exact hsquare
  · exact htarget

end Scientific.Algebra.GramLifting

#print axioms Scientific.Algebra.GramLifting.gram_add_scale
#print axioms Scientific.Algebra.GramLifting.gram_correction_of_cross
#print axioms Scientific.Algebra.GramLifting.gram_lift_of_quadratic_vanishes
#print axioms Scientific.Algebra.GramLifting.gram_lift_square_zero
#print axioms Scientific.Algebra.GramLifting.split_gram_correction
#print axioms Scientific.Algebra.GramLifting.split_gram_lift_square_zero
