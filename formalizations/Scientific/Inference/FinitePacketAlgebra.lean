import Scientific.Inference.OccupationChart

/-!
# Algebraic formation and finite packet separation

Working candidate, not kernel-checked. In particular this source does
not assert the finite-dimensional injective/surjective linkage, entropy
inequalities, or the end-to-end statistical theorem as checked.
-/

namespace Scientific.Inference.Occupation

open scoped BigOperators

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {T C : Type*} [Fintype T] [Fintype C]

/-- Subinvariance becomes equality by the finite mass balance. -/
theorem subinvariant_zero_of_paths_to_exit
    (d : T → K) (Q : T → T → K) (leak : T → K)
    (hd : ∀ i, 0 ≤ d i) (hQ : ∀ i j, 0 ≤ Q i j)
    (hl : ∀ i, 0 ≤ leak i)
    (hrows : ∀ i, (∑ j, Q i j) + leak i = 1)
    (hs : ∀ j, d j ≤ rowStep Q d j)
    (hpath : ∀ i, ∃ j, PositivePath Q i j ∧ 0 < leak j) :
    ∀ i, d i = 0 := by
  classical
  have hmass : (∑ j, rowStep Q d j) = ∑ i, d i * (∑ j, Q i j) := by
    unfold rowStep
    rw [Finset.sum_comm]
    simp only [Finset.mul_sum]
  have hrow_le : ∀ i, (∑ j, Q i j) ≤ 1 := by
    intro i
    linarith [hrows i, hl i]
  have hu : (∑ j, rowStep Q d j) ≤ ∑ j, d j := by
    rw [hmass]
    calc
      _ ≤ ∑ i, d i * 1 := Finset.sum_le_sum
        (fun i _ => mul_le_mul_of_nonneg_left (hrow_le i) (hd i))
      _ = _ := by simp
  have hdiff : ∀ j, 0 ≤ rowStep Q d j - d j :=
    fun j => sub_nonneg.mpr (hs j)
  have hsum : (∑ j, rowStep Q d j - d j) ≤ 0 := by
    rw [Finset.sum_sub_distrib]
    linarith
  have he : ∀ j, d j = rowStep Q d j := by
    intro j
    have hsingle : rowStep Q d j - d j ≤ ∑ k, rowStep Q d k - d k :=
      Finset.single_le_sum (fun k _ => hdiff k) (Finset.mem_univ j)
    linarith [hs j]
  exact invariant_zero_of_paths_to_exit d Q leak hd hQ hl hrows he hpath

/-- Positivity of any formed solution of the reference linear system.
Finite-dimensional existence is a separate linear-algebra step. -/
theorem occupation_solution_nonnegative
    (ξ x : T → K) (Q : T → T → K) (leak : T → K)
    (hξ : ∀ i, 0 ≤ ξ i) (hQ : ∀ i j, 0 ≤ Q i j)
    (hl : ∀ i, 0 ≤ leak i)
    (hrows : ∀ i, (∑ j, Q i j) + leak i = 1)
    (ho : occupation ξ x Q)
    (hpath : ∀ i, ∃ j, PositivePath Q i j ∧ 0 < leak j) :
    ∀ i, 0 ≤ x i := by
  let d : T → K := fun i => max 0 (-x i)
  have hd : ∀ i, 0 ≤ d i := fun i => le_max_left _ _
  have hs : ∀ j, d j ≤ rowStep Q d j := by
    intro j
    have hnonneg : 0 ≤ rowStep Q d j :=
      Finset.sum_nonneg (fun i _ => mul_nonneg (hd i) (hQ i j))
    have hle : (∑ i, (-x i) * Q i j) ≤ rowStep Q d j :=
      Finset.sum_le_sum (fun i _ =>
        mul_le_mul_of_nonneg_right (le_max_right 0 (-x i)) (hQ i j))
    simp only [neg_mul, Finset.sum_neg_distrib] at hle
    have hneg : -x j ≤ rowStep Q d j := by
      linarith [ho j, hξ j]
    exact max_le hnonneg hneg
  have hz := subinvariant_zero_of_paths_to_exit d Q leak hd hQ hl hrows hs hpath
  intro i
  have hle : -x i ≤ d i := le_max_right _ _
  linarith [hz i]

/-- Exact class deficit identity at a finite horizon. No limit of the
occupation prefix is a hypothesis. -/
theorem finite_class_deficit
    (β m : C → K) (transient : K)
    (hβ : ∑ j, β j = 1) (hm : (∑ j, m j) + transient = 1)
    (hle : ∀ j, m j ≤ β j) :
    (∑ j, |β j - m j|) = transient := by
  calc
    _ = ∑ j, (β j - m j) :=
      Finset.sum_congr rfl (fun j _ => abs_of_nonneg (sub_nonneg.mpr (hle j)))
    _ = transient := by
      rw [Finset.sum_sub_distrib, hβ]
      linarith

/-- Finite-horizon contradiction once the two event averages and their
common-packet discrepancy have been bounded. -/
theorem finite_horizon_contradiction
    (a b δ ζ prefix residual H : K)
    (hH : 0 < H)
    (hlower : 1 - 2 * δ - 2 * ζ - prefix / H ≤ a - b)
    (hupper : a - b ≤ residual / H)
    (hlarge : prefix + residual < H * (1 - 2 * δ - 2 * ζ)) :
    False := by
  have hle : 1 - 2 * δ - 2 * ζ ≤ (prefix + residual) / H := by
    rw [add_div]
    linarith
  have hh := (le_div_iff₀ hH).mp hle
  rw [mul_comm] at hh
  exact (not_lt_of_ge hh) hlarge

end Scientific.Inference.Occupation
