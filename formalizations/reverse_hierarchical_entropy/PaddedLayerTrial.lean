import PaddedHierarchyGeometry
import EntropyTrialPMF
import ExactEntropyCoin
import FirstHitProtocol
import Mathlib.Probability.ProbabilityMassFunction.Basic

/-!
# Concrete entropy-trial program for one padded reverse layer

For `r < R`, a parent is a consecutive block of `2^(r+1)` padded leaves.
Only the first `n` leaves carry symbols.  The selecting symbol determines the
parent block; later observations are accepted exactly when they lie in that
same block, and their upper half-bit is the Bernoulli child value.
-/

namespace ReverseHierarchicalEntropy

open scoped BigOperators ENNReal
open Finset MeasureTheory

noncomputable section

theorem layerBlockSize_pos (r : Nat) : 0 < layerBlockSize r := by
  exact pow_pos (by decide : 0 < 2) _

def hierarchyParent {n r : Nat} (hr : r < hierarchyHeight n)
    (symbol : Fin n) : Fin (layerParentCount n r) :=
  ⟨symbol.val / layerBlockSize r, by
    apply (Nat.div_lt_iff_lt_mul (layerBlockSize_pos r)).2
    calc
      symbol.val < n := symbol.isLt
      _ ≤ paddedAlphabetSize n := alphabet_le_padded n
      _ = layerParentCount n r * layerBlockSize r :=
        (layer_partition_exact hr).symm⟩

/-- Upper half of the parent block. -/
def hierarchyChildOne (r : Nat) (symbol : Nat) : Bool :=
  decide (2 ^ r ≤ symbol % layerBlockSize r)

def layerParentSet {n r : Nat} (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r)) : Set (Fin n) :=
  {symbol | hierarchyParent hr symbol = parent}

def layerChildSet {n r : Nat} (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r)) (bit : Bool) : Set (Fin n) :=
  {symbol | hierarchyParent hr symbol = parent ∧
    hierarchyChildOne r symbol.val = bit}

theorem measurable_layerParentSet {n r : Nat} (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r)) :
    MeasurableSet (layerParentSet hr parent) :=
  MeasurableSet.of_discrete _

theorem measurable_layerChildSet {n r : Nat} (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r)) (bit : Bool) :
    MeasurableSet (layerChildSet hr parent bit) :=
  MeasurableSet.of_discrete _

theorem layerChildSet_subset_parent {n r : Nat} (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r)) (bit : Bool) :
    layerChildSet hr parent bit ⊆ layerParentSet hr parent := by
  intro symbol hsymbol
  exact hsymbol.1

theorem layerChildSets_disjoint {n r : Nat} (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r)) :
    Disjoint (layerChildSet hr parent false) (layerChildSet hr parent true) := by
  rw [Set.disjoint_left]
  intro symbol hfalse htrue
  simp_all [layerChildSet]

theorem layerChildSets_union {n r : Nat} (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r)) :
    layerChildSet hr parent false ∪ layerChildSet hr parent true =
      layerParentSet hr parent := by
  ext symbol
  constructor
  · intro h
    rcases h with h | h <;> exact h.1
  · intro h
    cases hbit : hierarchyChildOne r symbol.val
    · exact Or.inl ⟨h, hbit⟩
    · exact Or.inr ⟨h, hbit⟩

def layerParentMass {n r : Nat} (input : PMF (Fin n))
    (hr : r < hierarchyHeight n) (parent : Fin (layerParentCount n r)) : Real :=
  ∑ symbol : Fin n,
    if hierarchyParent hr symbol = parent then (input symbol).toReal else 0

def layerChildOneMass {n r : Nat} (input : PMF (Fin n))
    (hr : r < hierarchyHeight n) (parent : Fin (layerParentCount n r)) : Real :=
  ∑ symbol : Fin n,
    if hierarchyParent hr symbol = parent ∧ hierarchyChildOne r symbol.val = true
    then (input symbol).toReal else 0

theorem layerParentMass_nonneg {n r : Nat} (input : PMF (Fin n))
    (hr : r < hierarchyHeight n) (parent : Fin (layerParentCount n r)) :
    0 ≤ layerParentMass input hr parent := by
  exact Finset.sum_nonneg fun symbol _ => by
    split <;> positivity

theorem layerParentMass_sum {n r : Nat} (input : PMF (Fin n))
    (hr : r < hierarchyHeight n) :
    ∑ parent : Fin (layerParentCount n r), layerParentMass input hr parent = 1 := by
  unfold layerParentMass
  rw [Finset.sum_comm]
  simpa using PMF.sum_toReal_eq_one input

theorem layerChildOneMass_nonneg {n r : Nat} (input : PMF (Fin n))
    (hr : r < hierarchyHeight n) (parent : Fin (layerParentCount n r)) :
    0 ≤ layerChildOneMass input hr parent := by
  exact Finset.sum_nonneg fun symbol _ => by
    split <;> positivity

theorem layerChildOneMass_le_parentMass {n r : Nat} (input : PMF (Fin n))
    (hr : r < hierarchyHeight n) (parent : Fin (layerParentCount n r)) :
    layerChildOneMass input hr parent ≤ layerParentMass input hr parent := by
  unfold layerChildOneMass layerParentMass
  apply Finset.sum_le_sum
  intro symbol _
  split_ifs with hchild hparent
  · exact le_rfl
  · exact False.elim (hparent hchild.1)
  · exact ENNReal.toReal_nonneg
  · exact le_rfl

def layerChildProbability {n r : Nat} (input : PMF (Fin n))
    (hr : r < hierarchyHeight n) (parent : Fin (layerParentCount n r)) : Real :=
  if hzero : layerParentMass input hr parent = 0 then 0
  else layerChildOneMass input hr parent / layerParentMass input hr parent

theorem layerChildProbability_mem_Icc {n r : Nat} (input : PMF (Fin n))
    (hr : r < hierarchyHeight n) (parent : Fin (layerParentCount n r)) :
    layerChildProbability input hr parent ∈ Set.Icc (0 : Real) 1 := by
  unfold layerChildProbability
  split_ifs with hzero
  · simp
  · have hparent_pos : 0 < layerParentMass input hr parent :=
      lt_of_le_of_ne (layerParentMass_nonneg input hr parent) (Ne.symm hzero)
    exact ⟨div_nonneg (layerChildOneMass_nonneg input hr parent) hparent_pos.le,
      (div_le_one hparent_pos).2 (layerChildOneMass_le_parentMass input hr parent)⟩

def paddedLayerTrialSpec {n r m : Nat} (hr : r < hierarchyHeight n)
    (hm : 0 < m) : PMFTrialSpec (Fin n) (Fin (layerParentCount n r)) m where
  parentOf := fun symbol => some (hierarchyParent hr symbol)
  accepts := fun parent symbol => decide (hierarchyParent hr symbol = parent)
  childOne := fun _ symbol => hierarchyChildOne r symbol.val
  terminalCoin := exactEntropyCoinTable m hm

def paddedLayerFirstHitProtocol {n r : Nat} (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r)) :
    StoppedBitProtocol (Fin n) Unit Nat :=
  FirstHit.protocol (layerParentSet hr parent)
    (layerChildSet hr parent false) (layerChildSet hr parent true)
    (measurable_layerParentSet hr parent)
    (measurable_layerChildSet hr parent false)
    (measurable_layerChildSet hr parent true)
    (layerChildSet_subset_parent hr parent false)
    (layerChildSet_subset_parent hr parent true)
    (layerChildSets_disjoint hr parent)

theorem paddedLayerFirstHit_terminates_ae {n r : Nat}
    (input : PMF (Fin n)) (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r))
    (hpositive : input.toMeasure (layerParentSet hr parent) ≠ 0) :
    ∀ᵐ path ∂WalkRestart.law input.toMeasure,
      path ∈ (paddedLayerFirstHitProtocol hr parent).terminationEvent () := by
  exact FirstHit.terminates_ae input.toMeasure
    (measurable_layerParentSet hr parent)
    (measurable_layerChildSet hr parent false)
    (measurable_layerChildSet hr parent true)
    (layerChildSet_subset_parent hr parent false)
    (layerChildSet_subset_parent hr parent true)
    (layerChildSets_disjoint hr parent)
    (layerChildSets_union hr parent) hpositive

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.layerParentMass_sum
#print axioms ReverseHierarchicalEntropy.layerChildProbability_mem_Icc
#print axioms ReverseHierarchicalEntropy.paddedLayerFirstHit_terminates_ae
