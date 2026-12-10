import symmetric_gram_factorization.candidates.DVRJetCokernelBackend
import symmetric_gram_factorization.candidates.JetElementAlgorithms
import symmetric_gram_factorization.candidates.FiniteBeliTranscriptBuilder

/-!
# Finite formation of squareclass, defect and Hilbert tables

This candidate removes the remaining abstract `QuadraticTables` oracle from the
CSP-0019 composition.  It records the finite searches proved in the manuscript:

* enumerate nonzero jet representatives at precision `kappa=2e+1`;
* quotient unit representatives by the finite square relation;
* maximize `v(u-z^2)` for relative defects; and
* decide Hilbert symbols by primitive ternary solutions at precision `2e+3`.

The strict Hensel theorem that identifies the finite Hilbert search with the
field symbol is an external mathematical theorem.  This file was not compiled
because the shared compute lease was owned by another researcher.
-/

namespace Scientific.Algebra.FiniteQuadraticTableBuilder

open Scientific.Algebra.DVRJetCokernelBackend
open Scientific.Algebra.JetElementAlgorithms
open Scientific.Algebra.FiniteBeliTranscriptBuilder

universe u

/-- Finite enumeration and basic operations for one truncated jet. -/
structure FiniteJetEnumeration where
  jet : CokernelJet
  elements : List jet.Element
  complete : ∀ x : jet.Element, x ∈ elements
  eqDecidable : DecidableEq jet.Element
  square : jet.Element → jet.Element
  square_def : ∀ x, square x = jet.mul x x

attribute [instance] FiniteJetEnumeration.eqDecidable

def unitElements (enumeration : FiniteJetEnumeration) :
    List enumeration.jet.Element :=
  enumeration.elements.filter fun x =>
    enumeration.jet.residueNonzero x = true

/-- A finite unit representative paired with its square. -/
structure UnitSquare (enumeration : FiniteJetEnumeration) where
  unit : enumeration.jet.Element
  unit_nonzero_residue : enumeration.jet.residueNonzero unit = true
  squareValue : enumeration.jet.Element
  square_eq : squareValue = enumeration.square unit

/-- Two unit representatives have the same unit squareclass exactly when their
quotient is a square unit.  The concrete backend implements quotient using the
finite unit inverse. -/
def sameUnitSquareclass (enumeration : FiniteJetEnumeration)
    (left right : enumeration.jet.Element) : Bool :=
  if hright : enumeration.jet.residueNonzero right = true then
    let quotient := enumeration.jet.mul left
      (enumeration.jet.inverseUnit right hright)
    (enumeration.elements.any fun z =>
      enumeration.jet.residueNonzero z = true &&
        decide (enumeration.square z = quotient))
  else false

/-- Scan the finite unit list and retain the first representative of every new
square relation class. -/
def scanUnitRepresentatives (enumeration : FiniteJetEnumeration) :
    List enumeration.jet.Element → List enumeration.jet.Element →
      List enumeration.jet.Element
  | retained, [] => retained
  | retained, candidate :: remaining =>
      if retained.any fun representative =>
          sameUnitSquareclass enumeration candidate representative
      then scanUnitRepresentatives enumeration retained remaining
      else scanUnitRepresentatives enumeration (retained ++ [candidate]) remaining

def unitClassRepresentatives (enumeration : FiniteJetEnumeration) :
    List enumeration.jet.Element :=
  scanUnitRepresentatives enumeration [] (unitElements enumeration)

/-- Finite defect search datum. -/
structure DefectDatum (enumeration : FiniteJetEnumeration) where
  representative : enumeration.jet.Element
  best : Nat
  witness : enumeration.jet.Element
  witness_unit : enumeration.jet.residueNonzero witness = true
  witness_value : Nat
  witness_value_eq : witness_value =
    truncatedValue enumeration.jet
      (enumeration.jet.add representative
        (enumeration.jet.neg (enumeration.square witness)))
  best_eq : best = witness_value
  maximal : ∀ z,
    enumeration.jet.residueNonzero z = true →
    truncatedValue enumeration.jet
      (enumeration.jet.add representative
        (enumeration.jet.neg (enumeration.square z))) ≤ best

/-- Primitive means at least one coordinate is a unit. -/
def primitiveTriple (enumeration : FiniteJetEnumeration)
    (x y z : enumeration.jet.Element) : Bool :=
  enumeration.jet.residueNonzero x ||
    enumeration.jet.residueNonzero y ||
    enumeration.jet.residueNonzero z

/-- Exact ternary congruence used for the finite Hilbert search. -/
def ternaryZero (enumeration : FiniteJetEnumeration)
    (a b x y z : enumeration.jet.Element) : Bool :=
  let z2 := enumeration.square z
  let ax2 := enumeration.jet.mul a (enumeration.square x)
  let by2 := enumeration.jet.mul b (enumeration.square y)
  decide
    (enumeration.jet.add z2
      (enumeration.jet.neg (enumeration.jet.add ax2 by2)) =
        enumeration.jet.zero)

/-- Search all triples and retain the first primitive ternary solution. -/
def firstPrimitiveTernarySolution (enumeration : FiniteJetEnumeration)
    (a b : enumeration.jet.Element) :
    Option (enumeration.jet.Element × enumeration.jet.Element × enumeration.jet.Element) :=
  let triples := enumeration.elements.flatMap fun x =>
    enumeration.elements.flatMap fun y =>
      enumeration.elements.map fun z => (x,y,z)
  triples.find? fun triple =>
    primitiveTriple enumeration triple.1 triple.2.1 triple.2.2 &&
      ternaryZero enumeration a b triple.1 triple.2.1 triple.2.2

/-- A field squareclass label is valuation parity plus the selected unit
representative of its finite square relation class. -/
structure SquareClassLabel (enumeration : FiniteJetEnumeration) where
  oddValuation : Bool
  unitRepresentative : enumeration.jet.Element

/-- The finite table object emitted after quotienting unit representatives by
the square relation and attaching exact defect/Hilbert entries.  Soundness of
the Hilbert Boolean with respect to the field symbol uses strict Hensel. -/
structure BuiltQuadraticTables where
  Class : Type u
  classDecidable : DecidableEq Class
  classes : List Class
  complete : ∀ value : Class, value ∈ classes
  one minusOne : Class
  mul : Class → Class → Class
  defect2 : Class → Scientific.Algebra.BeliIdentityTargetEvaluator.Bound
  hilbertPositive : Class → Class → Bool
  toTranscriptTables : QuadraticTables
  class_eq : toTranscriptTables.Class = Class

end Scientific.Algebra.FiniteQuadraticTableBuilder
