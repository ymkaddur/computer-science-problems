import BOSMachineCompiler

/-!
# Deterministic ordinary time to the BOS minimax contract

The reverse hierarchy proves a uniform finite-time bound after an explicit
ordinary observation threshold.  The BOS formalization defines performance by
the supremum, over input laws, of the time-limsup error.  This file supplies the
exact bridge and then invokes their own minimax existence theorem.
-/

namespace ReverseHierarchicalEntropy

open Filter Papers.arxiv_2406_06312

noncomputable section

theorem worstCaseErrProb_le_of_eventually {S n : Nat}
    (estimator : EntropyEstimator S n) (ε δ : Real)
    (hδ : 0 ≤ δ)
    (herror : ∀ input : PMF (Fin n),
      ∀ᶠ time : Nat in Filter.atTop, estimator.errProb input ε time ≤ δ) :
    estimator.worstCaseErrProb ε ≤ δ := by
  rw [EntropyEstimator.worstCaseErrProb_def]
  rcases isEmpty_or_nonempty (PMF (Fin n)) with hEmpty | hNonempty
  · simpa using hδ
  · exact ciSup_le fun input =>
      Filter.limsup_le_of_le
        (Filter.isCoboundedUnder_le_of_eventually_le Filter.atTop (x := 0)
          (Eventually.of_forall (estimator.errProb_nonneg input ε)))
        (herror input)

theorem worstCaseErrProb_le_of_threshold {S n : Nat}
    (estimator : EntropyEstimator S n) (ε δ : Real) (threshold : Nat)
    (hδ : 0 ≤ δ)
    (herror : ∀ input : PMF (Fin n), ∀ time ≥ threshold,
      estimator.errProb input ε time ≤ δ) :
    estimator.worstCaseErrProb ε ≤ δ := by
  apply worstCaseErrProb_le_of_eventually estimator ε δ hδ
  intro input
  exact Filter.eventually_atTop.2 ⟨threshold, fun time htime =>
    herror input time htime⟩

theorem minimaxEntropyStates_le_of_threshold {S n : Nat} (hS : 0 < S)
    (estimator : EntropyEstimator S n) (ε δ : Real) (threshold : Nat)
    (hδ : 0 ≤ δ)
    (herror : ∀ input : PMF (Fin n), ∀ time ≥ threshold,
      estimator.errProb input ε time ≤ δ) :
    minimaxEntropyStates n ε δ ≤ S :=
  minimaxEntropyStates_le_of_exists hS
    ⟨estimator, worstCaseErrProb_le_of_threshold estimator ε δ threshold hδ herror⟩

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.worstCaseErrProb_le_of_threshold
#print axioms ReverseHierarchicalEntropy.minimaxEntropyStates_le_of_threshold
