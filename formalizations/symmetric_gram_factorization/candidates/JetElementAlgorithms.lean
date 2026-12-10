import symmetric_gram_factorization.candidates.DVRJetCokernelBackend

/-!
# Executable element algorithms for the cokernel jet

The matrix-cokernel backend already contains the ambient multiplication matrices
and their exact image solvers.  This file turns those data into the concrete
element-level divisibility and promised-division procedures consumed by Jordan,
Smith and Gram correction.  It deliberately avoids any p-adic import.

This candidate was written while the shared compute lease was owned by another
researcher.  It is uncompiled source and must not be reported as checked.
-/

namespace Scientific.Algebra.JetElementAlgorithms

open Scientific.Algebra.DVRJetCokernelBackend

/-- Divisibility of the canonical ambient lift by `pi^t`.  Independence of the
chosen lift is the theorem `image_membership_lift_independent` in the backend. -/
def elementDivisible (jet : CokernelJet) (t : Nat)
    (ht : t ≤ jet.precision) (x : jet.Element) : Bool :=
  jet.image_mem_decidable t ht (jet.lift x)

theorem elementDivisible_correct (jet : CokernelJet) (t : Nat)
    (ht : t ≤ jet.precision) (x : jet.Element) :
    elementDivisible jet t ht x = true ↔
      ∃ y, jet.mulPiPow t y = jet.lift x :=
  jet.image_mem_correct t ht (jet.lift x)

/-- The ambient quotient returned by the Smith solver when divisibility has
been decided positively. -/
def divideAmbientOfDecision (jet : CokernelJet) (t : Nat)
    (ht : t ≤ jet.precision) (x : jet.Element)
    (passing : elementDivisible jet t ht x = true) : jet.Ambient :=
  jet.dividePromised t ht (jet.lift x)
    ((elementDivisible_correct jet t ht x).mp passing)

theorem divideAmbientOfDecision_sound (jet : CokernelJet) (t : Nat)
    (ht : t ≤ jet.precision) (x : jet.Element)
    (passing : elementDivisible jet t ht x = true) :
    jet.mulPiPow t (divideAmbientOfDecision jet t ht x passing) = jet.lift x :=
  jet.dividePromised_sound t ht (jet.lift x)
    ((elementDivisible_correct jet t ht x).mp passing)

/-- Project the exact ambient quotient back to the finite jet. -/
def divideElementOfDecision (jet : CokernelJet) (t : Nat)
    (ht : t ≤ jet.precision) (x : jet.Element)
    (passing : elementDivisible jet t ht x = true) : jet.Element :=
  jet.project (divideAmbientOfDecision jet t ht x passing)

/-- Scan the finite interval `0,...,J` and retain the greatest exponent whose
canonical lift lies in the image of multiplication by `pi^t`.  The mathematical
backend proves that this is the truncated valuation. -/
def truncatedValue (jet : CokernelJet) (x : jet.Element) : Nat :=
  (List.range (jet.precision + 1)).foldl
    (fun best t =>
      if ht : t ≤ jet.precision then
        if elementDivisible jet t ht x = true then t else best
      else best)
    0

end Scientific.Algebra.JetElementAlgorithms
