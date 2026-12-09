import CompleteReverseHierarchy

/-!
# Structural block enumeration of reverse hierarchy layers

Each internal node of the complete tree is represented by its natural interval
`[start, start + 2^height)`.  Reverse layers are built recursively: merge the
equal-depth layer lists of the left and right subtrees, then append the root
block.  Mapping split contributions over these block lists recovers exactly
`reverseLayerTargets`.
-/

namespace ReverseHierarchicalEntropy

noncomputable section

structure HierarchyBlock where
  start : Nat
  height : Nat

def HierarchyBlock.tree (mass : Nat → Real) (block : HierarchyBlock) :
    BinaryMassTree :=
  completeMassTree mass block.height block.start

def HierarchyBlock.contribution (mass : Nat → Real)
    (block : HierarchyBlock) : Real :=
  match block.height with
  | 0 => 0
  | height + 1 =>
      let left := completeMassTree mass height block.start
      let right := completeMassTree mass height (block.start + 2 ^ height)
      splitContribution left right

def mergeBlockLayers : List (List HierarchyBlock) → List (List HierarchyBlock) →
    List (List HierarchyBlock)
  | [], _ => []
  | _, [] => []
  | left :: lefts, right :: rights =>
      (left ++ right) :: mergeBlockLayers lefts rights

def reverseLayerBlocks : Nat → Nat → List (List HierarchyBlock)
  | 0, _ => []
  | height + 1, start =>
      mergeBlockLayers (reverseLayerBlocks height start)
          (reverseLayerBlocks height (start + 2 ^ height)) ++
        [[⟨start, height + 1⟩]]

theorem length_reverseLayerBlocks (height start : Nat) :
    (reverseLayerBlocks height start).length = height := by
  induction height generalizing start with
  | zero => rfl
  | succ height ih =>
      simp [reverseLayerBlocks, mergeBlockLayers, ih]

def blockLayerTarget (mass : Nat → Real) (blocks : List HierarchyBlock) : Real :=
  (blocks.map (HierarchyBlock.contribution mass)).sum

def blockLayerTargets (mass : Nat → Real) (height start : Nat) : List Real :=
  (reverseLayerBlocks height start).map (blockLayerTarget mass)

theorem blockLayerTarget_append (mass : Nat → Real)
    (left right : List HierarchyBlock) :
    blockLayerTarget mass (left ++ right) =
      blockLayerTarget mass left + blockLayerTarget mass right := by
  simp [blockLayerTarget, List.map_append]

theorem blockLayerTargets_merge (mass : Nat → Real)
    (left right : List (List HierarchyBlock)) :
    (mergeBlockLayers left right).map (blockLayerTarget mass) =
      addVectors (left.map (blockLayerTarget mass))
        (right.map (blockLayerTarget mass)) := by
  induction left generalizing right with
  | nil => simp [mergeBlockLayers, addVectors]
  | cons blocks layers ih =>
      cases right with
      | nil => simp [mergeBlockLayers, addVectors]
      | cons blocks' layers' =>
          simp [mergeBlockLayers, addVectors, blockLayerTarget_append,
            ih layers']

theorem blockLayerTargets_eq_reverseLayerTargets
    (mass : Nat → Real) (height start : Nat) :
    blockLayerTargets mass height start =
      reverseLayerTargets mass height start := by
  induction height generalizing start with
  | zero => rfl
  | succ height ih =>
      rw [blockLayerTargets, reverseLayerBlocks, reverseLayerTargets,
        List.map_append, blockLayerTargets_merge]
      rw [show (reverseLayerBlocks height start).map (blockLayerTarget mass) =
          blockLayerTargets mass height start by rfl,
        show (reverseLayerBlocks height (start + 2 ^ height)).map
            (blockLayerTarget mass) =
          blockLayerTargets mass height (start + 2 ^ height) by rfl,
        ih start, ih (start + 2 ^ height)]
      simp [blockLayerTarget, HierarchyBlock.contribution]

theorem sum_blockLayerTargets (mass : Nat → Real) (height start : Nat) :
    (blockLayerTargets mass height start).sum =
      (completeMassTree mass height start).internalEntropyBits := by
  rw [blockLayerTargets_eq_reverseLayerTargets, sum_reverseLayerTargets]

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.blockLayerTargets_eq_reverseLayerTargets
#print axioms ReverseHierarchicalEntropy.sum_blockLayerTargets
