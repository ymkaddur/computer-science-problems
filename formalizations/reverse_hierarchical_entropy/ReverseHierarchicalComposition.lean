import ReverseHierarchicalArithmetic
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Reverse hierarchical entropy: exact composition lemmas

This module isolates the deterministic mathematical core of the reverse
hierarchical entropy estimator.  It proves:

* the zero-safe binary Shannon split identity;
* the resulting chain rule on every finite binary mass tree;
* the zero-safe logarithmic layer used by the separately checkable arithmetic
  composition module.

The module does not construct the stochastic machine and does not replace the
stopped-iid theorem needed to justify fresh accepted samples.  Those interfaces
are recorded in the accompanying dependency note.
-/

namespace ReverseHierarchicalEntropy

open scoped BigOperators
open Finset

/-- The Shannon atom in bits, with `0 * log 0 = 0` supplied by
`Real.negMulLog`. -/
noncomputable def entropyAtomBits (x : ℝ) : ℝ :=
  Real.negMulLog x / Real.log 2

/-- Binary Shannon entropy in bits.  The definition is total; the estimator
uses it only on normalized nonnegative child masses. -/
noncomputable def binaryEntropyBits (q : ℝ) : ℝ :=
  (Real.negMulLog q + Real.negMulLog (1 - q)) / Real.log 2

theorem binaryEntropyBits_eq_binEntropy (q : ℝ) :
    binaryEntropyBits q = Real.binEntropy q / Real.log 2 := by
  unfold binaryEntropyBits
  rw [Real.binEntropy_eq_negMulLog_add_negMulLog_one_sub]

/-- Zero-safe two-child chain rule in natural logarithm units.  No strict
positivity assumption is needed: when the parent mass vanishes, both child
masses vanish by nonnegativity. -/
theorem negMulLog_split (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    Real.negMulLog x + Real.negMulLog y =
      Real.negMulLog (x + y) +
        (x + y) *
          (Real.negMulLog (x / (x + y)) +
            Real.negMulLog (y / (x + y))) := by
  by_cases hs : x + y = 0
  · have hx0 : x = 0 := by linarith
    have hy0 : y = 0 := by linarith
    simp [hx0, hy0]
  · have hxsplit : (x + y) * (x / (x + y)) = x := by
      field_simp [hs]
    have hysplit : (x + y) * (y / (x + y)) = y := by
      field_simp [hs]
    have hweights : x / (x + y) + y / (x + y) = 1 := by
      field_simp [hs]
    have hxEntropy := Real.negMulLog_mul (x + y) (x / (x + y))
    have hyEntropy := Real.negMulLog_mul (x + y) (y / (x + y))
    rw [hxsplit] at hxEntropy
    rw [hysplit] at hyEntropy
    rw [hxEntropy, hyEntropy]
    calc
      _ = (x / (x + y) + y / (x + y)) * Real.negMulLog (x + y) +
          (x + y) *
            (Real.negMulLog (x / (x + y)) +
              Real.negMulLog (y / (x + y))) := by ring
      _ = _ := by rw [hweights, one_mul]

/-- The binary split identity in bits, in the orientation used by the reverse
hierarchy: the right child supplies the Bernoulli success probability. -/
theorem entropyAtomBits_split (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    entropyAtomBits x + entropyAtomBits y =
      entropyAtomBits (x + y) +
        (x + y) * binaryEntropyBits (y / (x + y)) := by
  by_cases hs : x + y = 0
  · have hx0 : x = 0 := by linarith
    have hy0 : y = 0 := by linarith
    simp [entropyAtomBits, binaryEntropyBits, hx0, hy0]
  · have hcomplement : 1 - y / (x + y) = x / (x + y) := by
      field_simp [hs]
      ring
    have hsplit := negMulLog_split x y hx hy
    unfold entropyAtomBits binaryEntropyBits
    rw [hcomplement]
    calc
      Real.negMulLog x / Real.log 2 + Real.negMulLog y / Real.log 2 =
          (Real.negMulLog x + Real.negMulLog y) / Real.log 2 := by ring
      _ = (Real.negMulLog (x + y) +
            (x + y) *
              (Real.negMulLog (x / (x + y)) +
                Real.negMulLog (y / (x + y)))) / Real.log 2 := by rw [hsplit]
      _ = Real.negMulLog (x + y) / Real.log 2 +
            (x + y) *
              ((Real.negMulLog (y / (x + y)) +
                Real.negMulLog (x / (x + y))) / Real.log 2) := by ring

/-- A finite binary tree carrying only leaf masses.  Every internal mass is
computed as the sum of its descendant leaf masses, matching a padded binary
partition tree. -/
inductive BinaryMassTree where
  | leaf (mass : ℝ)
  | fork (left right : BinaryMassTree)

namespace BinaryMassTree

def rootMass : BinaryMassTree → ℝ
  | .leaf mass => mass
  | .fork left right => rootMass left + rootMass right

def Nonnegative : BinaryMassTree → Prop
  | .leaf mass => 0 ≤ mass
  | .fork left right => Nonnegative left ∧ Nonnegative right

noncomputable def leafEntropyBits : BinaryMassTree → ℝ
  | .leaf mass => entropyAtomBits mass
  | .fork left right => leafEntropyBits left + leafEntropyBits right

/-- Sum of the weighted binary conditional entropies at all internal nodes. -/
noncomputable def internalEntropyBits : BinaryMassTree → ℝ
  | .leaf _ => 0
  | .fork left right =>
      let parent := rootMass left + rootMass right
      parent * binaryEntropyBits (rootMass right / parent) +
        internalEntropyBits left + internalEntropyBits right

theorem rootMass_nonneg (tree : BinaryMassTree) (h : tree.Nonnegative) :
    0 ≤ tree.rootMass := by
  induction tree with
  | leaf mass => simpa [Nonnegative, rootMass] using h
  | fork left right ihLeft ihRight =>
      exact add_nonneg (ihLeft h.1) (ihRight h.2)

/-- Exact finite binary Shannon chain rule, including zero-mass and padded
branches.  This is the tree identity used to decompose every supplied fine
partition into bounded binary conditional entropies. -/
theorem entropy_chain_rule (tree : BinaryMassTree) (h : tree.Nonnegative) :
    tree.leafEntropyBits =
      entropyAtomBits tree.rootMass + tree.internalEntropyBits := by
  induction tree with
  | leaf mass => simp [leafEntropyBits, rootMass, internalEntropyBits]
  | fork left right ihLeft ihRight =>
      have hLeft : left.Nonnegative := h.1
      have hRight : right.Nonnegative := h.2
      have hSplit := entropyAtomBits_split left.rootMass right.rootMass
        (rootMass_nonneg left hLeft) (rootMass_nonneg right hRight)
      rw [leafEntropyBits, rootMass, internalEntropyBits,
        ihLeft hLeft, ihRight hRight, hSplit]
      ring

end BinaryMassTree

end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.negMulLog_split
#print axioms ReverseHierarchicalEntropy.BinaryMassTree.entropy_chain_rule
#print axioms ReverseHierarchicalEntropy.rounded_output_error
#print axioms ReverseHierarchicalEntropy.state_block_fold
#print axioms ReverseHierarchicalEntropy.time_block_fold
#print axioms ReverseHierarchicalEntropy.weighted_parent_wait_bound
#print axioms ReverseHierarchicalEntropy.ordinary_time_error_of_threshold
