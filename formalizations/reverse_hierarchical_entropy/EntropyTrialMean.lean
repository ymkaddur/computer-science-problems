import BinaryEntropyPluginBias
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# Mean and bias of one selected-parent entropy trial

The selecting observation chooses parent `i` with mass `parentMass i`.  Given
that parent, the accepted child count has the BOS binomial law with parameter
`childProbability i`.  Averaging the endpoint-safe plug-in bias over the
parent masses loses no factor depending on rare cells.
-/

namespace ReverseHierarchicalEntropy

open scoped BigOperators
open Finset Papers.arxiv_2406_06312

noncomputable section

def parentEntropyTarget {ι : Type*} [Fintype ι]
    (parentMass childProbability : ι → Real) : Real :=
  ∑ i, parentMass i * binaryEntropyBits (childProbability i)

def parentTrialMean {ι : Type*} [Fintype ι] (m : Nat)
    (parentMass childProbability : ι → Real) : Real :=
  ∑ i, parentMass i *
    ∑ k : Fin (m + 1), samaniegoStationary (m + 1) (childProbability i) k *
      binaryEntropyBits (samaniegoEstimate (m + 1) k)

theorem parentEntropyTarget_sub_trialMean {ι : Type*} [Fintype ι]
    {m : Nat} (hm : 1 ≤ m) (parentMass childProbability : ι → Real)
    (hmass : ∀ i, 0 ≤ parentMass i)
    (hsum : ∑ i, parentMass i = 1)
    (hprob : ∀ i, childProbability i ∈ Set.Icc (0 : Real) 1) :
    0 ≤ parentEntropyTarget parentMass childProbability -
      parentTrialMean m parentMass childProbability ∧
    parentEntropyTarget parentMass childProbability -
      parentTrialMean m parentMass childProbability ≤
        1 / ((m : Real) * Real.log 2) := by
  classical
  have hbias (i : ι) := samaniego_binaryEntropyBits_bias_closed hm
    (hprob i).1 (hprob i).2
  have hgap :
      parentEntropyTarget parentMass childProbability -
          parentTrialMean m parentMass childProbability =
        ∑ i, parentMass i *
          (binaryEntropyBits (childProbability i) -
            ∑ k : Fin (m + 1),
              samaniegoStationary (m + 1) (childProbability i) k *
                binaryEntropyBits (samaniegoEstimate (m + 1) k)) := by
    unfold parentEntropyTarget parentTrialMean
    simp_rw [mul_sub]
    rw [Finset.sum_sub_distrib]
  rw [hgap]
  constructor
  · exact Finset.sum_nonneg fun i _ => mul_nonneg (hmass i) (hbias i).1
  · calc
      (∑ i, parentMass i *
          (binaryEntropyBits (childProbability i) -
            ∑ k : Fin (m + 1),
              samaniegoStationary (m + 1) (childProbability i) k *
                binaryEntropyBits (samaniegoEstimate (m + 1) k))) ≤
          ∑ i, parentMass i * (1 / ((m : Real) * Real.log 2)) := by
        apply Finset.sum_le_sum
        intro i _
        exact mul_le_mul_of_nonneg_left (hbias i).2 (hmass i)
      _ = 1 / ((m : Real) * Real.log 2) := by
        rw [← Finset.sum_mul, hsum, one_mul]

theorem half_lt_log_two : (1 : Real) / 2 < Real.log 2 := by
  linarith [Real.log_two_gt_d9]

/-- `m ≥ 4/α` makes the exact plug-in bias at most `α/2`. -/
theorem inv_mul_log_two_le_half {m : Nat} {α : Real}
    (hα : 0 < α) (hm : 4 / α ≤ (m : Real)) :
    1 / ((m : Real) * Real.log 2) ≤ α / 2 := by
  have hmpos : 0 < (m : Real) :=
    (div_pos (by norm_num : (0 : Real) < 4) hα).trans_le hm
  have hlog : 0 < Real.log 2 := Real.log_pos one_lt_two
  have hden : 0 < (m : Real) * Real.log 2 := mul_pos hmpos hlog
  have hmhalf : 2 / α ≤ (m : Real) / 2 := by
    have := mul_le_mul_of_nonneg_right hm (by norm_num : (0 : Real) ≤ 1 / 2)
    convert this using 1 <;> field_simp [hα.ne'] <;> ring
  have hlogmul : (m : Real) / 2 ≤ (m : Real) * Real.log 2 := by
    have := mul_le_mul_of_nonneg_left (half_lt_log_two.le) hmpos.le
    simpa [div_eq_mul_inv, mul_assoc] using this
  have hdenlower : 2 / α ≤ (m : Real) * Real.log 2 := hmhalf.trans hlogmul
  apply (div_le_iff₀ hden).2
  have hscaled := mul_le_mul_of_nonneg_left hdenlower (div_nonneg hα.le (by norm_num))
  calc
    (1 : Real) = (α / 2) * (2 / α) := by field_simp [hα.ne']; ring
    _ ≤ (α / 2) * ((m : Real) * Real.log 2) := hscaled

theorem parentTrialMean_bias_le_half {ι : Type*} [Fintype ι]
    {m : Nat} (hm : 1 ≤ m) {α : Real} (hα : 0 < α)
    (hmα : 4 / α ≤ (m : Real))
    (parentMass childProbability : ι → Real)
    (hmass : ∀ i, 0 ≤ parentMass i)
    (hsum : ∑ i, parentMass i = 1)
    (hprob : ∀ i, childProbability i ∈ Set.Icc (0 : Real) 1) :
    0 ≤ parentEntropyTarget parentMass childProbability -
      parentTrialMean m parentMass childProbability ∧
    parentEntropyTarget parentMass childProbability -
      parentTrialMean m parentMass childProbability ≤ α / 2 := by
  have h := parentEntropyTarget_sub_trialMean hm parentMass childProbability
    hmass hsum hprob
  exact ⟨h.1, h.2.trans (inv_mul_log_two_le_half hα hmα)⟩

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.parentEntropyTarget_sub_trialMean
#print axioms ReverseHierarchicalEntropy.inv_mul_log_two_le_half
#print axioms ReverseHierarchicalEntropy.parentTrialMean_bias_le_half
