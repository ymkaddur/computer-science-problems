import Papers.arxiv_2411_01420.Preliminaries

/-!
# Concentration around a biased layer target

Formal Papers already provides Hoeffding's empirical-mean theorem for
independent `[0,1]` variables with a common mean.  A reverse-hierarchy trial has
mean within `α/2` of the desired layer target.  This file supplies the exact
triangle-inequality wrapper: concentration within `α/2` of the trial mean
implies concentration within `α` of the layer target.
-/

namespace ReverseHierarchicalEntropy

open MeasureTheory ProbabilityTheory
open Papers.arxiv_2411_01420

noncomputable section

theorem empiricalMean_close_target [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {n : Nat} (hn : 0 < n)
    {X : Fin n → Ω → Real} {mean target α δ : Real}
    (h_indep : iIndepFun X μ)
    (h_meas : ∀ i, AEMeasurable (X i) μ)
    (h_mem : ∀ i, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (0 : Real) 1)
    (h_mean : ∀ i, ∫ ω, X i ω ∂μ = mean)
    (h_bias : |mean - target| ≤ α / 2)
    (hα : 0 < α) (hδ : 0 < δ)
    (hn_bound : Real.log (2 / δ) / (2 * (α / 2) ^ 2) ≤ (n : Real)) :
    μ.real {ω | α ≤ |(∑ i : Fin n, X i ω) / (n : Real) - target|} ≤ δ := by
  let empirical : Ω → Real := fun ω => (∑ i : Fin n, X i ω) / (n : Real)
  have hsubset :
      {ω | α ≤ |empirical ω - target|} ⊆
        {ω | α / 2 ≤ |empirical ω - mean|} := by
    intro ω hω
    have htriangle :
        |empirical ω - target| ≤
          |empirical ω - mean| + |mean - target| := by
      calc
        |empirical ω - target| =
            |(empirical ω - mean) + (mean - target)| := by ring
        _ ≤ |empirical ω - mean| + |mean - target| := abs_add_le _ _
    change α ≤ |empirical ω - target| at hω
    change α / 2 ≤ |empirical ω - mean|
    linarith
  calc
    μ.real {ω | α ≤ |(∑ i : Fin n, X i ω) / (n : Real) - target|} =
        μ.real {ω | α ≤ |empirical ω - target|} := rfl
    _ ≤ μ.real {ω | α / 2 ≤ |empirical ω - mean|} :=
      measureReal_mono hsubset
    _ = μ.real {ω | α / 2 ≤
          |(∑ i : Fin n, X i ω) / (n : Real) - mean|} := rfl
    _ ≤ δ := hoeffding_empirical_mean hn h_indep h_meas h_mem h_mean
      (half_pos hα) hδ hn_bound

theorem empiricalMean_close_target_of_twice_log_bound
    [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
    {n : Nat} (hn : 0 < n) {X : Fin n → Ω → Real}
    {mean target α δ : Real}
    (h_indep : iIndepFun X μ)
    (h_meas : ∀ i, AEMeasurable (X i) μ)
    (h_mem : ∀ i, ∀ᵐ ω ∂μ, X i ω ∈ Set.Icc (0 : Real) 1)
    (h_mean : ∀ i, ∫ ω, X i ω ∂μ = mean)
    (h_bias : |mean - target| ≤ α / 2)
    (hα : 0 < α) (hδ : 0 < δ)
    (hn_bound : 2 * Real.log (2 / δ) / α ^ 2 ≤ (n : Real)) :
    μ.real {ω | α ≤ |(∑ i : Fin n, X i ω) / (n : Real) - target|} ≤ δ := by
  apply empiricalMean_close_target hn h_indep h_meas h_mem h_mean h_bias hα hδ
  convert hn_bound using 1
  field_simp [hα.ne'] <;> ring

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.empiricalMean_close_target
#print axioms ReverseHierarchicalEntropy.empiricalMean_close_target_of_twice_log_bound
