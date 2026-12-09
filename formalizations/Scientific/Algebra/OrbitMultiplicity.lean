import Init

/-!
# Multiplicity compression for the six-copy reflection

In residue characteristic two, the six-copy reflection exchanges a tuple with
five occurrences of one pattern and one background occurrence with the tuple
having one occurrence of that pattern and five background occurrences.  Each
use therefore transfers four copies to the background. A transfer is legal only
while at least five exceptional copies remain. This file verifies the exact
reachable normal form: zero stays zero, and every positive multiplicity is
reduced to one, two, three or four copies while preserving the total.
-/

namespace Scientific.Algebra.OrbitMultiplicity

/-- Number of legal four-copy transfers.  One exceptional copy must remain to
participate in the last six-copy reflection. -/
def transfers : Nat → Nat
  | 0 => 0
  | multiplicity + 1 => multiplicity / 4

/-- Canonical reachable residual multiplicity. -/
def residual : Nat → Nat
  | 0 => 0
  | multiplicity + 1 => multiplicity % 4 + 1

theorem residual_le_four : ∀ multiplicity : Nat, residual multiplicity ≤ 4
  | 0 => Nat.zero_le _
  | multiplicity + 1 => by
      exact Nat.succ_le_of_lt (Nat.mod_lt multiplicity (by decide))

/-- Exact decomposition into transferred groups of four and the residual. -/
theorem residual_add_transferred : ∀ multiplicity : Nat,
    residual multiplicity + 4 * transfers multiplicity = multiplicity
  | 0 => rfl
  | multiplicity + 1 => by
      calc
        residual (multiplicity + 1) + 4 * transfers (multiplicity + 1) =
            (multiplicity % 4 + 4 * (multiplicity / 4)) + 1 := by
          simp [residual, transfers, Nat.add_assoc, Nat.add_comm]
        _ = multiplicity + 1 := by rw [Nat.mod_add_div]

/-- Moving every complete group of four into the background preserves the total
number of copies. -/
theorem background_total_preserved (background multiplicity : Nat) :
    background + multiplicity =
      (background + 4 * transfers multiplicity) + residual multiplicity := by
  calc
    background + multiplicity =
        background + (residual multiplicity + 4 * transfers multiplicity) :=
      congrArg (fun value => background + value)
        (residual_add_transferred multiplicity).symm
    _ = (background + 4 * transfers multiplicity) + residual multiplicity := by
      simp [Nat.add_comm, Nat.add_left_comm]

/-- Canonical orbit-count certificate for one pattern.  The hypothesis records
the background occurrence needed to realize each arithmetic transfer by the
six-copy reflection; the arithmetic normal form itself does not consume that
distinguished occurrence. -/
theorem exists_compressed_multiplicity (background multiplicity : Nat)
    (hbackground : 0 < background) :
    ∃ background' exceptional,
      0 < background' ∧ exceptional ≤ 4 ∧
      background + multiplicity = background' + exceptional := by
  refine ⟨background + 4 * transfers multiplicity,
    residual multiplicity, ?_, ?_, ?_⟩
  · exact Nat.lt_of_lt_of_le hbackground (Nat.le_add_right _ _)
  · exact residual_le_four multiplicity
  · exact background_total_preserved background multiplicity

/-- `ReachBy steps b n b' r` records exactly `steps` legal six-copy
reflections, each replacing four exceptional copies by four background copies.
The successor constructor is written in the forward direction: a legal current
multiplicity is `n+4`, where the tail still contains the positive multiplicity
`n`. -/
inductive ReachBy : Nat → Nat → Nat → Nat → Nat → Prop
  | zero (background multiplicity : Nat) :
      ReachBy 0 background multiplicity background multiplicity
  | succ {steps background multiplicity finalBackground finalResidual : Nat}
      (hbackground : 0 < background) (hmultiplicity : 0 < multiplicity)
      (tail : ReachBy steps (background + 4) multiplicity
        finalBackground finalResidual) :
      ReachBy (steps + 1) background (multiplicity + 4)
        finalBackground finalResidual

/-- A positive residual followed by `steps` groups of four is reachable by
exactly `steps` legal reflections. -/
theorem reachBy_blocks (background steps residualCount : Nat)
    (hbackground : 0 < background) (hresidual : 0 < residualCount) :
    ReachBy steps background (residualCount + 4 * steps)
      (background + 4 * steps) residualCount := by
  induction steps generalizing background with
  | zero =>
      exact ReachBy.zero _ _
  | succ steps ih =>
      have hnextBackground : 0 < background + 4 :=
        Nat.lt_of_lt_of_le hbackground (Nat.le_add_right _ _)
      have htail := ih (background := background + 4)
        hnextBackground
      have hpositive : 0 < residualCount + 4 * steps :=
        Nat.lt_of_lt_of_le hresidual (Nat.le_add_right _ _)
      simpa [Nat.mul_succ, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using
        ReachBy.succ hbackground hpositive htail

/-- The canonical arithmetic normal form is realized by legal six-copy
reflections, not merely by an equality of counts. -/
theorem canonical_reachable (background multiplicity : Nat)
    (hbackground : 0 < background) :
    ReachBy (transfers multiplicity) background multiplicity
      (background + 4 * transfers multiplicity) (residual multiplicity) := by
  cases multiplicity with
  | zero => exact ReachBy.zero _ _
  | succ multiplicity =>
      have hresidual : 0 < residual (multiplicity + 1) := by
        simp [residual]
      have hreach := reachBy_blocks background (transfers (multiplicity + 1))
        (residual (multiplicity + 1)) hbackground hresidual
      rw [residual_add_transferred (multiplicity + 1)] at hreach
      exact hreach

end Scientific.Algebra.OrbitMultiplicity

#print axioms Scientific.Algebra.OrbitMultiplicity.residual_le_four
#print axioms Scientific.Algebra.OrbitMultiplicity.residual_add_transferred
#print axioms Scientific.Algebra.OrbitMultiplicity.background_total_preserved
#print axioms Scientific.Algebra.OrbitMultiplicity.exists_compressed_multiplicity
#print axioms Scientific.Algebra.OrbitMultiplicity.reachBy_blocks
#print axioms Scientific.Algebra.OrbitMultiplicity.canonical_reachable
