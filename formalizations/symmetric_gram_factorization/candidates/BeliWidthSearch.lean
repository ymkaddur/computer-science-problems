import symmetric_gram_factorization.candidates.FiniteBeliTranscriptBuilder

/-!
# Actual-lift search for the four CSP-0019 widths

The retained compatible-lift list is common to all four target widths.  This
candidate scans that actual list with the formed Beli transcript, then feeds the
four resulting Booleans to the already defined width selector.  It removes the
last hidden choice of an accepted representative.

The file is uncompiled because the shared compute lease is owned by another
researcher.
-/

namespace Scientific.Algebra.BeliWidthSearch

open Scientific.Algebra.BeliIdentityTargetEvaluator
open Scientific.Algebra.FiniteBeliTranscriptBuilder
open Scientific.Algebra.FiniteSearchKernels

universe u v

structure LiftRecord (tables : QuadraticTables) (Lift : Type v) where
  lift : Lift
  norms : List (NormDatum tables)

def recordAccepted (tables : QuadraticTables) (ramification width : Nat)
    {Lift : Type v} (record : LiftRecord tables Lift) : Prop :=
  passes (buildInput tables ramification width record.norms) = true

def firstAcceptedLift (tables : QuadraticTables) (ramification width : Nat)
    {Lift : Type v} (records : List (LiftRecord tables Lift)) :
    Option (LiftRecord tables Lift) :=
  firstPassing (recordAccepted tables ramification width) records

theorem firstAcceptedLift_sound (tables : QuadraticTables)
    (ramification width : Nat) {Lift : Type v}
    (records : List (LiftRecord tables Lift))
    (record : LiftRecord tables Lift)
    (result : firstAcceptedLift tables ramification width records = some record) :
    record ∈ records ∧ recordAccepted tables ramification width record :=
  firstPassing_sound _ result

def widthAccepted (tables : QuadraticTables) (ramification width : Nat)
    {Lift : Type v} (records : List (LiftRecord tables Lift)) : Bool :=
  optionPresent (firstAcceptedLift tables ramification width records)

def firstAcceptedWidth (tables : QuadraticTables) (ramification rank : Nat)
    {Lift : Type v} (records : List (LiftRecord tables Lift)) : Option Nat :=
  firstAccepted4
    (fun width => widthAccepted tables ramification width records) rank

/-- Return the first accepted width together with the actual retained lift
record that passed at that width. -/
def firstWidthLift (tables : QuadraticTables) (ramification rank : Nat)
    {Lift : Type v} (records : List (LiftRecord tables Lift)) :
    Option (Nat × LiftRecord tables Lift) :=
  match firstAcceptedLift tables ramification rank records with
  | some record => some (rank, record)
  | none =>
      match firstAcceptedLift tables ramification (rank + 1) records with
      | some record => some (rank + 1, record)
      | none =>
          match firstAcceptedLift tables ramification (rank + 2) records with
          | some record => some (rank + 2, record)
          | none =>
              match firstAcceptedLift tables ramification (rank + 3) records with
              | some record => some (rank + 3, record)
              | none => none

theorem firstAcceptedWidth_cases (tables : QuadraticTables)
    (ramification rank width : Nat) {Lift : Type v}
    (records : List (LiftRecord tables Lift))
    (result : firstAcceptedWidth tables ramification rank records = some width) :
    (width = rank ∧ widthAccepted tables ramification rank records = true) ∨
    (width = rank + 1 ∧ widthAccepted tables ramification rank records = false ∧
      widthAccepted tables ramification (rank + 1) records = true) ∨
    (width = rank + 2 ∧ widthAccepted tables ramification rank records = false ∧
      widthAccepted tables ramification (rank + 1) records = false ∧
      widthAccepted tables ramification (rank + 2) records = true) ∨
    (width = rank + 3 ∧ widthAccepted tables ramification rank records = false ∧
      widthAccepted tables ramification (rank + 1) records = false ∧
      widthAccepted tables ramification (rank + 2) records = false ∧
      widthAccepted tables ramification (rank + 3) records = true) :=
  firstAccepted4_cases _ rank width result

end Scientific.Algebra.BeliWidthSearch
