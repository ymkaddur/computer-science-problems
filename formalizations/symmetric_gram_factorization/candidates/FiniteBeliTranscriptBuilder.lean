import symmetric_gram_factorization.candidates.BeliIdentityTargetEvaluator
import symmetric_gram_factorization.candidates.FiniteSearchKernels

/-!
# Formation of the finite Beli transcript

`BeliIdentityTargetEvaluator` evaluates the endpoint-safe identity-target
conditions once the source values, brackets and rational prefix tests are
available.  This file constructs those quantities from a finite good-BONG norm
list and finite squareclass/defect/Hilbert tables.  Beli's representation theorem
remains an external mathematical theorem; no representation axiom is added here.

The candidate was not compiled because the shared compute lease was occupied by
another researcher.
-/

namespace Scientific.Algebra.FiniteBeliTranscriptBuilder

open Scientific.Algebra.BeliIdentityTargetEvaluator
open Scientific.Algebra.FiniteSearchKernels

universe u

structure QuadraticTables where
  Class : Type u
  classDecidable : DecidableEq Class
  classes : List Class
  one minusOne : Class
  mul : Class → Class → Class
  defect2 : Class → Bound
  hilbertPositive : Class → Class → Bool
  complete : ∀ value : Class, value ∈ classes

attribute [instance] QuadraticTables.classDecidable

structure NormDatum (tables : QuadraticTables) where
  value : Int
  squareclass : tables.Class

def nth? {α : Type u} : List α → Nat → Option α
  | [], _ => none
  | value :: _, 0 => some value
  | _ :: values, index + 1 => nth? values index

def nthOne? {α : Type u} (values : List α) (index : Nat) : Option α :=
  if index = 0 then none else nth? values (index - 1)

def valueOne (tables : QuadraticTables)
    (norms : List (NormDatum tables)) (index : Nat) : Int :=
  match nthOne? norms index with
  | none => 0
  | some datum => datum.value

def classOne (tables : QuadraticTables)
    (norms : List (NormDatum tables)) (index : Nat) : tables.Class :=
  match nthOne? norms index with
  | none => tables.one
  | some datum => datum.squareclass

def prefixClass (tables : QuadraticTables) :
    List (NormDatum tables) → tables.Class
  | [] => tables.one
  | datum :: norms => tables.mul datum.squareclass (prefixClass tables norms)

def signedPrefixClass (tables : QuadraticTables)
    (norms : List (NormDatum tables)) (length : Nat)
    (positive : Bool) : tables.Class :=
  let prefix := prefixClass tables (norms.take length)
  if positive then prefix else tables.mul tables.minusOne prefix

def adjacentNegativeClass (tables : QuadraticTables)
    (norms : List (NormDatum tables)) (index : Nat) : tables.Class :=
  tables.mul tables.minusOne
    (tables.mul (classOne tables norms index)
      (classOne tables norms (index + 1)))

def minBounds : List Bound → Bound
  | [] => .infinity
  | value :: values => Bound.min value (minBounds values)

/-- Twice Beli's source invariant `beta_i`. -/
def beta2 (tables : QuadraticTables) (ramification : Nat)
    (norms : List (NormDatum tables)) (index : Nat) : Bound :=
  let rank := norms.length
  if valid : 1 ≤ index ∧ index < rank then
    let first := Bound.finite
      (valueOne tables norms (index + 1) - valueOne tables norms index +
        2 * (ramification : Int))
    let lower := (List.range index).map (fun offset =>
      let j := offset + 1
      Bound.shift
        (2 * (valueOne tables norms (index + 1) - valueOne tables norms j))
        (tables.defect2 (adjacentNegativeClass tables norms j)))
    let upper := (List.range (rank - index)).map (fun offset =>
      let j := index + offset
      Bound.shift
        (2 * (valueOne tables norms (j + 1) - valueOne tables norms index))
        (tables.defect2 (adjacentNegativeClass tables norms j)))
    minBounds (first :: (lower ++ upper))
  else .infinity

def alpha2 (ramification targetRank index : Nat) : Bound :=
  if 1 ≤ index ∧ index < targetRank then
    .finite (2 * (ramification : Int))
  else .infinity

def bracket2 (tables : QuadraticTables) (ramification targetRank : Nat)
    (norms : List (NormDatum tables))
    (i j : Nat) (positive : Bool) : Bound :=
  Bound.min
    (tables.defect2 (signedPrefixClass tables norms j positive))
    (Bound.min (alpha2 ramification targetRank i)
      (beta2 tables ramification norms j))

def signMul (left right : Bool) : Bool :=
  if left then right else !right

def determinantClass (tables : QuadraticTables) :
    List tables.Class → tables.Class :=
  List.foldl tables.mul tables.one

def hilbertWith (tables : QuadraticTables)
    (head : tables.Class) (tail : List tables.Class) : Bool :=
  tail.foldl
    (fun sign value => signMul sign (tables.hilbertPositive head value)) true

def hassePositive (tables : QuadraticTables) :
    List tables.Class → Bool
  | [] => true
  | head :: tail => signMul (hilbertWith tables head tail)
      (hassePositive tables tail)

def tuples {α : Type u} (values : List α) : Nat → List (List α)
  | 0 => [[]]
  | length + 1 =>
      values.flatMap (fun value =>
        (tuples values length).map (fun tail => value :: tail))

theorem tuples_complete {α : Type u} (values : List α) :
    ∀ entries : List α,
      entries.Forall (fun value => value ∈ values) →
      entries ∈ tuples values entries.length
  | [], _ => by simp [tuples]
  | head :: tail, membership => by
      cases membership with
      | cons headMembership tailMembership =>
          simp [tuples, headMembership,
            tuples_complete values tail tailMembership]

def classList (tables : QuadraticTables)
    (norms : List (NormDatum tables)) : List tables.Class :=
  norms.map (fun datum => datum.squareclass)

def identitySpaceInvariants (tables : QuadraticTables)
    (diagonal : List tables.Class) : Bool :=
  decide (determinantClass tables diagonal = tables.one) &&
    hassePositive tables diagonal

/-- The first diagonal squareclass complement proving a rational embedding in
the identity space, if one exists. -/
def rationalComplement (tables : QuadraticTables)
    (source : List (NormDatum tables)) (targetRank : Nat) :
    Option (List tables.Class) :=
  if rankOK : source.length ≤ targetRank then
    let candidates := tuples tables.classes (targetRank - source.length)
    firstPassing
      (fun complement =>
        identitySpaceInvariants tables
          (classList tables source ++ complement) = true)
      candidates
  else none

theorem rationalComplement_sound (tables : QuadraticTables)
    (source : List (NormDatum tables)) (targetRank : Nat)
    (complement : List tables.Class)
    (result : rationalComplement tables source targetRank = some complement) :
    complement ∈ tuples tables.classes (targetRank - source.length) ∧
      identitySpaceInvariants tables
        (classList tables source ++ complement) = true := by
  unfold rationalComplement at result
  split at result
  · exact firstPassing_sound _ result
  · simp at result

def optionPresent {α : Type u} : Option α → Bool
  | none => false
  | some _ => true

def buildInput (tables : QuadraticTables) (ramification targetRank : Nat)
    (source : List (NormDatum tables)) : Input where
  sourceRank := source.length
  targetRank := targetRank
  ramification := ramification
  sourceValue := valueOne tables source
  bracket := bracket2 tables ramification targetRank source
  rationalFull := optionPresent (rationalComplement tables source targetRank)
  rationalPrefix := fun i =>
    optionPresent (rationalComplement tables (source.take (i - 1)) i)

structure Transcript (tables : QuadraticTables) where
  source : List (NormDatum tables)
  targetRank ramification : Nat
  fullComplement : Option (List tables.Class)
  prefixComplement : Nat → Option (List tables.Class)
  evaluator : Input

def buildTranscript (tables : QuadraticTables) (ramification targetRank : Nat)
    (source : List (NormDatum tables)) : Transcript tables where
  source := source
  targetRank := targetRank
  ramification := ramification
  fullComplement := rationalComplement tables source targetRank
  prefixComplement := fun i =>
    rationalComplement tables (source.take (i - 1)) i
  evaluator := buildInput tables ramification targetRank source

def transcriptPasses (tables : QuadraticTables)
    (transcript : Transcript tables) : Bool :=
  passes transcript.evaluator

end Scientific.Algebra.FiniteBeliTranscriptBuilder
