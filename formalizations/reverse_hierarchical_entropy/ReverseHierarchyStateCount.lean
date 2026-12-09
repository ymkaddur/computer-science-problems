import ReverseHierarchyEstimator
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Fintype.BigOperators

/-!
# Exact cardinality of the concrete reverse-hierarchy estimator

The dependent child counter contributes the triangular number
`m(m+1)/2`.  Summing the dependent active-state fibers and adding the final
decoder grid gives the exact allocated state count used by the sharpened
`ε⁻⁶` analysis.
-/

namespace ReverseHierarchicalEntropy

open scoped BigOperators

noncomputable section

theorem card_AcceptedChildCount (m : Nat) :
    Fintype.card (AcceptedChildCount m) = m * (m + 1) / 2 := by
  rw [Fintype.card_sigma]
  simp only [Fintype.card_fin, Fin.sum_univ_eq_sum_range]
  rw [show (∑ index ∈ Finset.range m, index + 1) =
      (∑ index ∈ Finset.range m, index) + m by
    rw [Finset.sum_add_distrib]
    simp]
  rw [Finset.sum_range_id]
  omega

theorem card_LayerPhase (n base : Nat)
    (layer : Fin (hierarchyHeight n)) :
    Fintype.card (LayerPhase n base layer) =
      1 + layerParentCount n layer.val *
        (layerAcceptedCount base layer.val *
          (layerAcceptedCount base layer.val + 1) / 2) := by
  simp [LayerPhase, card_AcceptedChildCount, Nat.mul_assoc]

theorem card_ActiveHierarchyState (n base confidence : Nat) :
    Fintype.card (ActiveHierarchyState n base confidence) =
      ∑ layer : Fin (hierarchyHeight n),
        layerTrialCount base confidence layer.val *
          layerRegisterBound base confidence layer.val *
            (1 + layerParentCount n layer.val *
              (layerAcceptedCount base layer.val *
                (layerAcceptedCount base layer.val + 1) / 2)) := by
  rw [Fintype.card_sigma]
  apply Finset.sum_congr rfl
  intro layer hlayer
  simp [ActiveHierarchyState, card_LayerPhase, Nat.mul_assoc]

theorem card_ReverseHierarchyState (n base confidence : Nat) :
    Fintype.card (ReverseHierarchyState n base confidence) =
      (∑ layer : Fin (hierarchyHeight n),
        layerTrialCount base confidence layer.val *
          layerRegisterBound base confidence layer.val *
            (1 + layerParentCount n layer.val *
              (layerAcceptedCount base layer.val *
                (layerAcceptedCount base layer.val + 1) / 2))) +
        outputGridBound n base := by
  rw [show Fintype.card (ReverseHierarchyState n base confidence) =
      Fintype.card (ActiveHierarchyState n base confidence) +
        Fintype.card (Fin (outputGridBound n base)) by simp [ReverseHierarchyState]]
  rw [card_ActiveHierarchyState]
  simp

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.card_AcceptedChildCount
#print axioms ReverseHierarchicalEntropy.card_ReverseHierarchyState
