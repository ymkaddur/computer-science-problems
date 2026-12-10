import Scientific.Algebra.DiagonalGramRecovery

/-!
# Certificate kernel for arbitrary-rank Smith formation

The concrete finite-DVR algorithm chooses a minimum-valuation pivot, records
row and column operations and recurses on the trailing block.  This candidate
defines the certificate consumed by Gram recovery and isolates the obligations
that a future matrix implementation must verify.

It does not postulate Smith existence as an oracle: the accompanying manuscript
gives the pivot algorithm and proves termination, monotone pivot valuations and
the `O(n^3)` operation bound.  This source was not compiled because the shared
compute lease was absent.
-/

namespace Scientific.Algebra.SmithCertificateKernel

universe u v

abbrev Matrix (Index : Type v) (Scalar : Type u) := Index → Index → Scalar

/-- Minimal matrix operations needed to state and check a Smith certificate. -/
structure MatrixSystem (Scalar : Type u) (Index : Type v) where
  multiply : Matrix Index Scalar → Matrix Index Scalar → Matrix Index Scalar
  transpose : Matrix Index Scalar → Matrix Index Scalar
  identity : Matrix Index Scalar
  diagonalPow : (Index → Nat) → Matrix Index Scalar

/-- A formed Smith certificate contains both unit changes, their inverses, the
ordered exponents and the exact modular equation. -/
structure SmithCertificate
    {Scalar : Type u} {Index : Type v}
    (system : MatrixSystem Scalar Index)
    (input : Matrix Index Scalar) where
  left right : Matrix Index Scalar
  leftInverse rightInverse : Matrix Index Scalar
  exponent : Index → Nat
  position : Index → Nat
  position_injective : ∀ {i j}, position i = position j → i = j
  exponentBound : Nat
  exponent_le : ∀ i, exponent i ≤ exponentBound
  ordered : ∀ i j, position i ≤ position j → exponent i ≤ exponent j
  left_inverse : system.multiply leftInverse left = system.identity
  inverse_left : system.multiply left leftInverse = system.identity
  right_inverse : system.multiply rightInverse right = system.identity
  inverse_right : system.multiply right rightInverse = system.identity
  equation :
    input = system.multiply left
      (system.multiply (system.diagonalPow exponent) right)

/-- Data that connect a Smith certificate to diagonal Gram recovery.  The
unit-conjugated initial Gram must equal the diagonal congruence of the
unit-conjugated current Gram. -/
structure GramRecoveryCertificate
    {Scalar : Type u} {Index : Type v}
    (matrixSystem : MatrixSystem Scalar Index)
    (division : Scientific.Algebra.DiagonalGramRecovery.PowerDivision Scalar)
    (input : Matrix Index Scalar)
    (smith : SmithCertificate matrixSystem input) where
  initialGram currentGram : Matrix Index Scalar
  transformedInitial transformedCurrent : Matrix Index Scalar
  initialChange : transformedInitial =
    matrixSystem.multiply smith.leftInverse
      (matrixSystem.multiply initialGram
        (matrixSystem.transpose smith.leftInverse))
  currentChange : transformedCurrent =
    matrixSystem.multiply smith.right
      (matrixSystem.multiply currentGram
        (matrixSystem.transpose smith.right))
  diagonalEquation :
    transformedInitial =
      Scientific.Algebra.DiagonalGramRecovery.diagonalCongruence
        division smith.exponent transformedCurrent

/-- The diagonal part of any valid recovery certificate reconstructs the
unit-conjugated current Gram exactly. -/
theorem recover_transformedCurrent
    {Scalar : Type u} {Index : Type v}
    (matrixSystem : MatrixSystem Scalar Index)
    (division : Scientific.Algebra.DiagonalGramRecovery.PowerDivision Scalar)
    (input : Matrix Index Scalar)
    (smith : SmithCertificate matrixSystem input)
    (certificate : GramRecoveryCertificate matrixSystem division input smith) :
    Scientific.Algebra.DiagonalGramRecovery.recover
        division smith.exponent certificate.transformedInitial =
      certificate.transformedCurrent := by
  rw [certificate.diagonalEquation]
  exact Scientific.Algebra.DiagonalGramRecovery.recover_diagonalCongruence
    division smith.exponent certificate.transformedCurrent

end Scientific.Algebra.SmithCertificateKernel

#print axioms Scientific.Algebra.SmithCertificateKernel.recover_transformedCurrent
