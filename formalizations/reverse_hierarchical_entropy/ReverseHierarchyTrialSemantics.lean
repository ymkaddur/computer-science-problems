import PaddedLayerTrial
import FirstHitProtocol
import Mathlib.Data.ENNReal.BigOperators

/-!
# Concrete first-hit semantics for a padded reverse-hierarchy layer

This module identifies the finite PMF sums used by the layer estimator with
the actual measures of its parent and child events.  It then instantiates the
already-proved first-hit geometric law and stopped-iid word factorization for
the exact parent/child sets selected by `hierarchyParent` and
`hierarchyChildOne`.

The statements in this file concern the accepted-symbol process conditional
on one retained positive-mass parent.  They do not yet identify that process
with every reachable state transition of `reverseHierarchyTransition`; that
simulation is a separate theorem in the principal composition.
-/

namespace ReverseHierarchicalEntropy

open MeasureTheory ProbabilityTheory
open scoped ENNReal

noncomputable section

theorem layerParentMass_eq_toMeasure_toReal {n r : Nat}
    (input : PMF (Fin n)) (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r)) :
    layerParentMass input hr parent =
      (input.toMeasure (layerParentSet hr parent)).toReal := by
  unfold layerParentMass
  rw [PMF.toMeasure_apply_fintype]
  rw [ENNReal.toReal_sum]
  · simp [layerParentSet, Set.indicator]
  · intro symbol _
    exact input.apply_ne_top symbol

theorem layerChildOneMass_eq_toMeasure_toReal {n r : Nat}
    (input : PMF (Fin n)) (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r)) :
    layerChildOneMass input hr parent =
      (input.toMeasure (layerChildSet hr parent true)).toReal := by
  unfold layerChildOneMass
  rw [PMF.toMeasure_apply_fintype]
  rw [ENNReal.toReal_sum]
  · simp [layerChildSet, Set.indicator]
  · intro symbol _
    exact input.apply_ne_top symbol

theorem layerParentMass_pos_of_positive_measure {n r : Nat}
    (input : PMF (Fin n)) (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r))
    (hpositive : input.toMeasure (layerParentSet hr parent) ≠ 0) :
    0 < layerParentMass input hr parent := by
  rw [layerParentMass_eq_toMeasure_toReal]
  exact ENNReal.toReal_pos hpositive (measure_ne_top input.toMeasure _)

theorem layerChildProbability_eq_firstHit_parameter {n r : Nat}
    (input : PMF (Fin n)) (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r))
    (hpositive : input.toMeasure (layerParentSet hr parent) ≠ 0) :
    layerChildProbability input hr parent =
      (input.toMeasure (layerChildSet hr parent true) /
        input.toMeasure (layerParentSet hr parent)).toReal := by
  have hparent : 0 < layerParentMass input hr parent :=
    layerParentMass_pos_of_positive_measure input hr parent hpositive
  unfold layerChildProbability
  rw [if_neg hparent.ne']
  rw [layerChildOneMass_eq_toMeasure_toReal,
    layerParentMass_eq_toMeasure_toReal]
  exact (ENNReal.toReal_div _ _).symm

theorem paddedLayerFirstHit_oneStepMass_bernoulli {n r : Nat}
    (input : PMF (Fin n)) (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r))
    (hpositive : input.toMeasure (layerParentSet hr parent) ≠ 0)
    (bit : Bool) :
    (paddedLayerFirstHitProtocol hr parent).oneStepMass
        input.toMeasure bit () =
      StoppedBitProtocol.bernoulliMass
        (input.toMeasure (layerChildSet hr parent true) /
          input.toMeasure (layerParentSet hr parent)) bit := by
  simpa [paddedLayerFirstHitProtocol, FirstHit.successMass,
    div_eq_mul_inv, mul_comm] using
    FirstHit.oneStepMass_bernoulli input.toMeasure
      (measurable_layerParentSet hr parent)
      (measurable_layerChildSet hr parent false)
      (measurable_layerChildSet hr parent true)
      (layerChildSet_subset_parent hr parent false)
      (layerChildSet_subset_parent hr parent true)
      (layerChildSets_disjoint hr parent)
      (layerChildSets_union hr parent) hpositive bit

theorem paddedLayerFirstHit_acceptedWord_measure {n r : Nat}
    (input : PMF (Fin n)) (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r))
    (hpositive : input.toMeasure (layerParentSet hr parent) ≠ 0)
    (bits : List Bool) :
    WalkRestart.law input.toMeasure
        ((paddedLayerFirstHitProtocol hr parent).acceptedWordEvent bits ()) =
      (input.toMeasure (layerChildSet hr parent true) /
        input.toMeasure (layerParentSet hr parent)) ^ bits.count true *
      (1 - (input.toMeasure (layerChildSet hr parent true) /
        input.toMeasure (layerParentSet hr parent))) ^ bits.count false := by
  simpa [FirstHit.successMass, div_eq_mul_inv, mul_comm] using
    FirstHit.acceptedWord_measure input.toMeasure
      (measurable_layerParentSet hr parent)
      (measurable_layerChildSet hr parent false)
      (measurable_layerChildSet hr parent true)
      (layerChildSet_subset_parent hr parent false)
      (layerChildSet_subset_parent hr parent true)
      (layerChildSets_disjoint hr parent)
      (layerChildSets_union hr parent) hpositive bits

theorem paddedLayerFirstHit_terminates_ae_of_positive_measure {n r : Nat}
    (input : PMF (Fin n)) (hr : r < hierarchyHeight n)
    (parent : Fin (layerParentCount n r))
    (hpositive : input.toMeasure (layerParentSet hr parent) ≠ 0) :
    ∀ᵐ path ∂WalkRestart.law input.toMeasure,
      path ∈ (paddedLayerFirstHitProtocol hr parent).terminationEvent () := by
  exact paddedLayerFirstHit_terminates_ae input hr parent hpositive

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.layerParentMass_eq_toMeasure_toReal
#print axioms ReverseHierarchicalEntropy.layerChildOneMass_eq_toMeasure_toReal
#print axioms ReverseHierarchicalEntropy.paddedLayerFirstHit_oneStepMass_bernoulli
#print axioms ReverseHierarchicalEntropy.paddedLayerFirstHit_acceptedWord_measure
