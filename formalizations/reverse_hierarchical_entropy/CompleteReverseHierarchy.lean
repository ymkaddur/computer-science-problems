import ReverseHierarchicalComposition

/-!
# Complete binary mass trees in reverse layer order

The padded entropy hierarchy is a complete binary tree.  This module defines
that tree over natural intervals and groups its internal split contributions
by reverse depth: deepest splits first and the root split last.  The sum of the
layer vector is exactly the tree's internal conditional entropy.
-/

namespace ReverseHierarchicalEntropy

open BinaryMassTree

noncomputable section

def intervalSum (value : Nat → Real) (count start : Nat) : Real :=
  ∑ index ∈ Finset.range count, value (start + index)

theorem intervalSum_add (value : Nat → Real) (left right start : Nat) :
    intervalSum value (left + right) start =
      intervalSum value left start + intervalSum value right (start + left) := by
  unfold intervalSum
  rw [Finset.sum_range_add]
  apply congrArg₂ (· + ·) rfl
  apply Finset.sum_congr rfl
  intro index hindex
  congr 1
  omega

/-- Complete height-`height` tree on the interval beginning at `start`. -/
def completeMassTree (mass : Nat → Real) : Nat → Nat → BinaryMassTree
  | 0, start => .leaf (mass start)
  | height + 1, start =>
      .fork (completeMassTree mass height start)
        (completeMassTree mass height (start + 2 ^ height))

theorem rootMass_completeMassTree (mass : Nat → Real) (height start : Nat) :
    (completeMassTree mass height start).rootMass =
      intervalSum mass (2 ^ height) start := by
  induction height generalizing start with
  | zero => simp [completeMassTree, BinaryMassTree.rootMass, intervalSum]
  | succ height ih =>
      rw [completeMassTree, BinaryMassTree.rootMass, ih start,
        ih (start + 2 ^ height)]
      rw [pow_succ]
      have htwo : 2 ^ height * 2 = 2 ^ height + 2 ^ height := by omega
      rw [htwo, intervalSum_add]

theorem leafEntropyBits_completeMassTree (mass : Nat → Real)
    (height start : Nat) :
    (completeMassTree mass height start).leafEntropyBits =
      intervalSum (fun index => entropyAtomBits (mass index)) (2 ^ height) start := by
  induction height generalizing start with
  | zero => simp [completeMassTree, BinaryMassTree.leafEntropyBits, intervalSum]
  | succ height ih =>
      rw [completeMassTree, BinaryMassTree.leafEntropyBits, ih start,
        ih (start + 2 ^ height)]
      rw [pow_succ]
      have htwo : 2 ^ height * 2 = 2 ^ height + 2 ^ height := by omega
      rw [htwo, intervalSum_add]

/-- Contribution of one internal node. -/
def splitContribution (left right : BinaryMassTree) : Real :=
  let parent := left.rootMass + right.rootMass
  parent * binaryEntropyBits (right.rootMass / parent)

/-- Add two equal-length real vectors componentwise. -/
def addVectors : List Real → List Real → List Real
  | [], _ => []
  | _, [] => []
  | x :: xs, y :: ys => (x + y) :: addVectors xs ys

theorem length_addVectors (left right : List Real) :
    (addVectors left right).length = Nat.min left.length right.length := by
  induction left generalizing right with
  | nil => simp [addVectors]
  | cons x xs ih =>
      cases right with
      | nil => simp [addVectors]
      | cons y ys => simp [addVectors, ih]

theorem sum_addVectors {left right : List Real}
    (hlength : left.length = right.length) :
    (addVectors left right).sum = left.sum + right.sum := by
  induction left generalizing right with
  | nil =>
      have : right = [] := by simpa using hlength.symm
      subst right
      simp [addVectors]
  | cons x xs ih =>
      cases right with
      | nil => simp at hlength
      | cons y ys =>
          have htail : xs.length = ys.length := by simpa using hlength
          simp [addVectors, ih htail, add_assoc, add_left_comm, add_comm]

/-- Aggregate split contributions by reverse depth.  Both subtrees have the
same height, so their layer vectors have the same length and can be added. -/
def reverseLayerTargets (mass : Nat → Real) : Nat → Nat → List Real
  | 0, _ => []
  | height + 1, start =>
      let left := completeMassTree mass height start
      let right := completeMassTree mass height (start + 2 ^ height)
      addVectors (reverseLayerTargets mass height start)
          (reverseLayerTargets mass height (start + 2 ^ height)) ++
        [splitContribution left right]

theorem length_reverseLayerTargets (mass : Nat → Real) (height start : Nat) :
    (reverseLayerTargets mass height start).length = height := by
  induction height generalizing start with
  | zero => rfl
  | succ height ih =>
      simp [reverseLayerTargets, length_addVectors, ih]

theorem splitContribution_eq (left right : BinaryMassTree) :
    splitContribution left right =
      let parent := left.rootMass + right.rootMass
      parent * binaryEntropyBits (right.rootMass / parent) := rfl

/-- Exact reverse-layer decomposition of the complete tree's internal entropy. -/
theorem sum_reverseLayerTargets (mass : Nat → Real) (height start : Nat) :
    (reverseLayerTargets mass height start).sum =
      (completeMassTree mass height start).internalEntropyBits := by
  induction height generalizing start with
  | zero => simp [reverseLayerTargets, completeMassTree, internalEntropyBits]
  | succ height ih =>
      let left := completeMassTree mass height start
      let right := completeMassTree mass height (start + 2 ^ height)
      have hlength :
          (reverseLayerTargets mass height start).length =
            (reverseLayerTargets mass height (start + 2 ^ height)).length := by
        rw [length_reverseLayerTargets, length_reverseLayerTargets]
      rw [reverseLayerTargets, List.sum_append,
        sum_addVectors hlength, ih start, ih (start + 2 ^ height)]
      simp only [List.sum_singleton, completeMassTree, internalEntropyBits,
        splitContribution, left, right]
      ring

/-- The complete tree is nonnegative when every leaf mass is nonnegative. -/
theorem completeMassTree_nonnegative (mass : Nat → Real)
    (hmass : ∀ index, 0 ≤ mass index) (height start : Nat) :
    (completeMassTree mass height start).Nonnegative := by
  induction height generalizing start with
  | zero => simpa [completeMassTree, BinaryMassTree.Nonnegative] using hmass start
  | succ height ih =>
      exact ⟨ih start, ih (start + 2 ^ height)⟩

/-- Leaf entropy equals the root atom plus the sum of reverse-layer targets. -/
theorem complete_entropy_chain_rule (mass : Nat → Real)
    (hmass : ∀ index, 0 ≤ mass index) (height start : Nat) :
    (completeMassTree mass height start).leafEntropyBits =
      entropyAtomBits (completeMassTree mass height start).rootMass +
        (reverseLayerTargets mass height start).sum := by
  rw [sum_reverseLayerTargets]
  exact BinaryMassTree.entropy_chain_rule _
    (completeMassTree_nonnegative mass hmass height start)

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.sum_reverseLayerTargets
#print axioms ReverseHierarchicalEntropy.complete_entropy_chain_rule
