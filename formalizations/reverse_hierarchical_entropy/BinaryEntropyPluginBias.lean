import ReverseHierarchicalComposition
import Papers.arxiv_2406_06312.BiasMachine
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

/-!
# Uniform binary plug-in entropy bias from the BOS binomial moments

The reverse-hierarchy trial needs only the law of `K/m` for
`K ~ Binomial(m,q)`.  The BOS formalization already proves the exact mean and
MSE of that law as `samaniegoStationary_mean` and
`samaniegoStationary_mse`.  This module supplies the remaining analytic
inequality and derives the uniform `1/(m log 2)` bit-entropy bias.
-/

namespace ReverseHierarchicalEntropy

open scoped BigOperators
open Finset Papers.arxiv_2406_06312

noncomputable section

/-- Bernoulli relative entropy in natural logarithm units, written without
ratios so the expression is total at `u = 0,1`. -/
def bernoulliDivergence (u q : Real) : Real :=
  u * Real.log u + (1 - u) * Real.log (1 - u) -
    u * Real.log q - (1 - u) * Real.log (1 - q)

def bernoulliChiSquare (u q : Real) : Real :=
  (u - q) ^ 2 / (q * (1 - q))

theorem binEntropy_sub_eq_divergence_add_linear {u q : Real}
    (hq0 : q ≠ 0) (hq1 : q ≠ 1) :
    Real.binEntropy q - Real.binEntropy u =
      bernoulliDivergence u q +
        (u - q) * (Real.log q - Real.log (1 - q)) := by
  rw [Real.binEntropy_eq_negMulLog_add_negMulLog_one_sub,
    Real.binEntropy_eq_negMulLog_add_negMulLog_one_sub]
  simp only [Real.negMulLog_def]
  unfold bernoulliDivergence
  ring

/-- The elementary `D(Bern(u)||Bern(q)) ≤ χ²` inequality. -/
theorem bernoulliDivergence_le_chiSquare {u q : Real}
    (hu0 : 0 ≤ u) (hu1 : u ≤ 1) (hq0 : 0 < q) (hq1 : q < 1) :
    bernoulliDivergence u q ≤ bernoulliChiSquare u q := by
  by_cases hu_zero : u = 0
  · subst u
    have hcomp : 0 < 1 - q := sub_pos.mpr hq1
    have hlog : -Real.log (1 - q) ≤ q / (1 - q) := by
      calc
        -Real.log (1 - q) = Real.log ((1 - q)⁻¹) := by
          rw [Real.log_inv]
        _ ≤ (1 - q)⁻¹ - 1 :=
          Real.log_le_sub_one_of_pos (inv_pos.mpr hcomp)
        _ = q / (1 - q) := by
          field_simp [hcomp.ne']
          ring
    simpa [bernoulliDivergence, bernoulliChiSquare, hq0.ne', hcomp.ne'] using hlog
  by_cases hu_one : u = 1
  · subst u
    have hlog : -Real.log q ≤ (1 - q) / q := by
      calc
        -Real.log q = Real.log q⁻¹ := by rw [Real.log_inv]
        _ ≤ q⁻¹ - 1 := Real.log_le_sub_one_of_pos (inv_pos.mpr hq0)
        _ = (1 - q) / q := by
          field_simp [hq0.ne']
          ring
    simpa [bernoulliDivergence, bernoulliChiSquare, hq0.ne',
      (sub_pos.mpr hq1).ne'] using hlog
  have hu_pos : 0 < u := lt_of_le_of_ne hu0 (Ne.symm hu_zero)
  have hu_lt : u < 1 := lt_of_le_of_ne hu1 hu_one
  have hcomp_u : 0 < 1 - u := sub_pos.mpr hu_lt
  have hcomp_q : 0 < 1 - q := sub_pos.mpr hq1
  have hleft := Real.log_le_sub_one_of_pos (div_pos hu_pos hq0)
  have hright := Real.log_le_sub_one_of_pos (div_pos hcomp_u hcomp_q)
  have hleft_mul := mul_le_mul_of_nonneg_left hleft hu0
  have hright_mul := mul_le_mul_of_nonneg_left hright (sub_nonneg.mpr hu1)
  calc
    bernoulliDivergence u q =
        u * Real.log (u / q) +
          (1 - u) * Real.log ((1 - u) / (1 - q)) := by
      unfold bernoulliDivergence
      rw [Real.log_div hu_pos.ne' hq0.ne',
        Real.log_div hcomp_u.ne' hcomp_q.ne']
      ring
    _ ≤ u * (u / q - 1) +
          (1 - u) * ((1 - u) / (1 - q) - 1) :=
      add_le_add hleft_mul hright_mul
    _ = bernoulliChiSquare u q := by
      unfold bernoulliChiSquare
      field_simp [hq0.ne', hcomp_q.ne']
      ring

/-- Bias bound for any finite law with the correct mean and MSE. -/
theorem binEntropy_bias_of_mean_mse {ι : Type*} [Fintype ι]
    (weight value : ι → Real) (q mse : Real)
    (hweight : ∀ i, 0 ≤ weight i)
    (hsum : ∑ i, weight i = 1)
    (hvalue : ∀ i, value i ∈ Set.Icc (0 : Real) 1)
    (hmean : ∑ i, weight i * value i = q)
    (hmse : ∑ i, weight i * (value i - q) ^ 2 = mse)
    (hq0 : 0 < q) (hq1 : q < 1) :
    0 ≤ Real.binEntropy q - ∑ i, weight i * Real.binEntropy (value i) ∧
    Real.binEntropy q - ∑ i, weight i * Real.binEntropy (value i) ≤
      mse / (q * (1 - q)) := by
  classical
  have hconcave := Real.strictConcave_binEntropy.concaveOn.le_map_sum
    (t := (Finset.univ : Finset ι)) (w := weight) (p := value)
    (fun i _ => hweight i) hsum (fun i _ => hvalue i)
  have hlower :
      ∑ i, weight i * Real.binEntropy (value i) ≤ Real.binEntropy q := by
    simpa only [smul_eq_mul, hmean] using hconcave
  have hcenter : ∑ i, weight i * (value i - q) = 0 := by
    simp_rw [mul_sub]
    rw [Finset.sum_sub_distrib, ← Finset.sum_mul, hmean, hsum, one_mul, sub_self]
  have hgap :
      Real.binEntropy q - ∑ i, weight i * Real.binEntropy (value i) =
        ∑ i, weight i * bernoulliDivergence (value i) q := by
    calc
      Real.binEntropy q - ∑ i, weight i * Real.binEntropy (value i) =
          ∑ i, weight i * (Real.binEntropy q - Real.binEntropy (value i)) := by
        simp_rw [mul_sub]
        rw [Finset.sum_sub_distrib, ← Finset.sum_mul, hsum, one_mul]
      _ = ∑ i, weight i *
          (bernoulliDivergence (value i) q +
            (value i - q) * (Real.log q - Real.log (1 - q))) := by
        apply Finset.sum_congr rfl
        intro i _
        rw [binEntropy_sub_eq_divergence_add_linear hq0.ne' hq1.ne]
      _ = ∑ i, weight i * bernoulliDivergence (value i) q +
          (Real.log q - Real.log (1 - q)) *
            ∑ i, weight i * (value i - q) := by
        simp_rw [mul_add]
        rw [Finset.sum_add_distrib]
        apply congrArg₂ (· + ·) rfl
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = ∑ i, weight i * bernoulliDivergence (value i) q := by
        rw [hcenter, mul_zero, add_zero]
  constructor
  · linarith
  · rw [hgap]
    calc
      (∑ i, weight i * bernoulliDivergence (value i) q) ≤
          ∑ i, weight i * bernoulliChiSquare (value i) q := by
        apply Finset.sum_le_sum
        intro i _
        exact mul_le_mul_of_nonneg_left
          (bernoulliDivergence_le_chiSquare (hvalue i).1 (hvalue i).2 hq0 hq1)
          (hweight i)
      _ = mse / (q * (1 - q)) := by
        simp_rw [bernoulliChiSquare, ← mul_div_assoc]
        rw [← Finset.sum_div, hmse]

/-- Exact uniform bias of the empirical binary entropy under the BOS binomial
law.  Entropy is measured in bits. -/
theorem samaniego_binaryEntropyBits_bias {m : Nat} (hm : 1 ≤ m)
    {q : Real} (hq0 : 0 < q) (hq1 : q < 1) :
    0 ≤ binaryEntropyBits q -
      ∑ k : Fin (m + 1), samaniegoStationary (m + 1) q k *
        binaryEntropyBits (samaniegoEstimate (m + 1) k) ∧
    binaryEntropyBits q -
      ∑ k : Fin (m + 1), samaniegoStationary (m + 1) q k *
        binaryEntropyBits (samaniegoEstimate (m + 1) k) ≤
      1 / ((m : Real) * Real.log 2) := by
  have hS : 2 ≤ m + 1 := by omega
  have hprob := samaniegoStationary_isProbDist
    (S := m + 1) (p := q) (by omega) hq0.le hq1.le
  rw [isProbDist_iff] at hprob
  have hvalue : ∀ k : Fin (m + 1),
      samaniegoEstimate (m + 1) k ∈ Set.Icc (0 : Real) 1 := by
    intro k
    constructor
    · exact div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)
    · rw [samaniegoEstimate_apply]
      apply (div_le_one (by positivity)).2
      exact_mod_cast Nat.le_sub_one_of_lt k.isLt
  have hbias := binEntropy_bias_of_mean_mse
    (samaniegoStationary (m + 1) q)
    (samaniegoEstimate (m + 1)) q (q * (1 - q) / (m : Real))
    hprob.1 hprob.2 hvalue (samaniegoStationary_mean hS q)
    (by simpa using samaniegoStationary_mse hS q) hq0 hq1
  have hlog : 0 < Real.log 2 := Real.log_pos one_lt_two
  have hden : 0 < q * (1 - q) := mul_pos hq0 (sub_pos.mpr hq1)
  have hupper :
      (q * (1 - q) / (m : Real)) / (q * (1 - q)) = 1 / (m : Real) := by
    field_simp [hden.ne', Nat.cast_ne_zero.mpr (by omega : m ≠ 0)]
  have hgapBits :
      binaryEntropyBits q -
          ∑ k : Fin (m + 1), samaniegoStationary (m + 1) q k *
            binaryEntropyBits (samaniegoEstimate (m + 1) k) =
        (Real.binEntropy q -
          ∑ k : Fin (m + 1), samaniegoStationary (m + 1) q k *
            Real.binEntropy (samaniegoEstimate (m + 1) k)) / Real.log 2 := by
    rw [binaryEntropyBits_eq_binEntropy]
    simp_rw [binaryEntropyBits_eq_binEntropy, ← mul_div_assoc]
    rw [← Finset.sum_div]
    ring
  rw [hgapBits]
  constructor
  · exact (div_nonneg hbias.1 hlog.le)
  · have hnat :
        Real.binEntropy q -
            ∑ k : Fin (m + 1), samaniegoStationary (m + 1) q k *
              Real.binEntropy (samaniegoEstimate (m + 1) k) ≤
          1 / (m : Real) := hbias.2.trans_eq hupper
    calc
      (Real.binEntropy q -
          ∑ k : Fin (m + 1), samaniegoStationary (m + 1) q k *
            Real.binEntropy (samaniegoEstimate (m + 1) k)) / Real.log 2 ≤
          (1 / (m : Real)) / Real.log 2 :=
        div_le_div_of_nonneg_right hnat hlog.le
      _ = 1 / ((m : Real) * Real.log 2) := by
        field_simp [hlog.ne', Nat.cast_ne_zero.mpr (by omega : m ≠ 0)]

/-- Endpoint-safe version used by the estimator.  At `q=0` or `q=1` the
binomial law is supported where the binary entropy is exactly zero. -/
theorem samaniego_binaryEntropyBits_bias_closed {m : Nat} (hm : 1 ≤ m)
    {q : Real} (hq0 : 0 ≤ q) (hq1 : q ≤ 1) :
    0 ≤ binaryEntropyBits q -
      ∑ k : Fin (m + 1), samaniegoStationary (m + 1) q k *
        binaryEntropyBits (samaniegoEstimate (m + 1) k) ∧
    binaryEntropyBits q -
      ∑ k : Fin (m + 1), samaniegoStationary (m + 1) q k *
        binaryEntropyBits (samaniegoEstimate (m + 1) k) ≤
      1 / ((m : Real) * Real.log 2) := by
  by_cases hq_zero : q = 0
  · subst q
    have hsum :
        (∑ k : Fin (m + 1), samaniegoStationary (m + 1) 0 k *
          binaryEntropyBits (samaniegoEstimate (m + 1) k)) = 0 := by
      apply Finset.sum_eq_zero
      intro k hk
      by_cases hk0 : k.val = 0
      · have hk_eq : k = ⟨0, Nat.succ_pos m⟩ := Fin.ext hk0
        subst k
        simp [samaniegoStationary_apply, samaniegoEstimate_apply,
          binaryEntropyBits]
      · have hkpos : 0 < k.val := Nat.pos_of_ne_zero hk0
        simp [samaniegoStationary_apply, zero_pow hkpos]
    rw [hsum]
    simp [binaryEntropyBits]
    positivity
  by_cases hq_one : q = 1
  · subst q
    have hsum :
        (∑ k : Fin (m + 1), samaniegoStationary (m + 1) 1 k *
          binaryEntropyBits (samaniegoEstimate (m + 1) k)) = 0 := by
      apply Finset.sum_eq_zero
      intro k hk
      by_cases hkm : k.val = m
      · have hestimate : samaniegoEstimate (m + 1) k = 1 := by
          rw [samaniegoEstimate_apply]
          norm_num
          exact_mod_cast hkm
        rw [hestimate]
        simp [binaryEntropyBits]
      · have hpos : 0 < m - k.val := by omega
        simp [samaniegoStationary_apply, hpos, zero_pow hpos]
    rw [hsum]
    simp [binaryEntropyBits]
    positivity
  exact samaniego_binaryEntropyBits_bias hm
    (lt_of_le_of_ne hq0 (Ne.symm hq_zero))
    (lt_of_le_of_ne hq1 hq_one)

end
end ReverseHierarchicalEntropy

#print axioms ReverseHierarchicalEntropy.bernoulliDivergence_le_chiSquare
#print axioms ReverseHierarchicalEntropy.samaniego_binaryEntropyBits_bias
#print axioms ReverseHierarchicalEntropy.samaniego_binaryEntropyBits_bias_closed
