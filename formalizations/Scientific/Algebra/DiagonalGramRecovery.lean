import Init
import Scientific.Algebra.PrecisionBudget

/-!
# Diagonal Smith recovery of a Gram matrix

After unit basis changes, a lattice inclusion has diagonal Smith form with
exponents `h_i`.  The initial and current Gram matrices then satisfy

`G0_ij = pi^(h_i+h_j) G_ij`.

This file proves exact entrywise recovery and the fixed-precision approximation
statement used by the constructor.  Formation of Smith form and the DVR
division operation remain separate arithmetic algorithms.
-/

namespace Scientific.Algebra.DiagonalGramRecovery

universe u v

/-- Exact multiplication and division by a uniformizer power. -/
structure PowerDivision (Scalar : Type u) where
  scalePow : Nat → Scalar → Scalar
  dividePow : Nat → Scalar → Scalar
  divide_scale : ∀ exponent value,
    dividePow exponent (scalePow exponent value) = value

abbrev Matrix (Index : Type v) (Scalar : Type u) := Index → Index → Scalar

/-- Gram matrix after congruence by a diagonal inclusion. -/
def diagonalCongruence
    {Scalar : Type u} {Index : Type v}
    (system : PowerDivision Scalar) (exponent : Index → Nat)
    (current : Matrix Index Scalar) : Matrix Index Scalar :=
  fun i j => system.scalePow (exponent i + exponent j) (current i j)

/-- Entrywise Smith recovery. -/
def recover
    {Scalar : Type u} {Index : Type v}
    (system : PowerDivision Scalar) (exponent : Index → Nat)
    (initial : Matrix Index Scalar) : Matrix Index Scalar :=
  fun i j => system.dividePow (exponent i + exponent j) (initial i j)

/-- Exact diagonal recovery has no hidden coordinate ambiguity. -/
theorem recover_diagonalCongruence
    {Scalar : Type u} {Index : Type v}
    (system : PowerDivision Scalar) (exponent : Index → Nat)
    (current : Matrix Index Scalar) :
    recover system exponent (diagonalCongruence system exponent current) = current := by
  funext i
  funext j
  exact system.divide_scale (exponent i + exponent j) (current i j)

/-- Precision relation compatible with known exact division. -/
structure ApproximatePowerDivision (Scalar : Type u)
    extends PowerDivision Scalar where
  close : Nat → Scalar → Scalar → Prop
  divide_close : ∀ stored required loss left right,
    required + loss ≤ stored → close stored left right →
      close required (dividePow loss left) (dividePow loss right)

def MatrixClose
    {Scalar : Type u} {Index : Type v}
    (system : ApproximatePowerDivision Scalar)
    (precision : Nat) (left right : Matrix Index Scalar) : Prop :=
  ∀ i j, system.close precision (left i j) (right i j)

/-- The constructor's fixed input budget recovers every diagonal-Smith entry at
the full working precision, independently of the number of saturation rounds. -/
theorem recover_close_at_working
    {Scalar : Type u} {Index : Type v}
    (system : ApproximatePowerDivision Scalar)
    (output bound stabilization : Nat)
    (exponent : Index → Nat) (hexponent : ∀ i, exponent i ≤ bound)
    (exact approximate : Matrix Index Scalar)
    (hclose : MatrixClose system
      (Scientific.Algebra.PrecisionBudget.input output bound stabilization)
      exact approximate) :
    MatrixClose system
      (Scientific.Algebra.PrecisionBudget.working output bound stabilization)
      (recover system.toPowerDivision exponent exact)
      (recover system.toPowerDivision exponent approximate) := by
  intro i j
  apply system.divide_close
  · simpa [Nat.add_assoc] using
      Scientific.Algebra.PrecisionBudget.survives_two_divisions
        output bound stabilization (exponent i) (exponent j)
        (hexponent i) (hexponent j)
  · exact hclose i j

end Scientific.Algebra.DiagonalGramRecovery

#print axioms Scientific.Algebra.DiagonalGramRecovery.recover_diagonalCongruence
#print axioms Scientific.Algebra.DiagonalGramRecovery.recover_close_at_working
