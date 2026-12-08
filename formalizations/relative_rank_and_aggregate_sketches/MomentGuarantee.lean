import Mathlib

/-! Constructive half of the relative-approximate-rank reader theorem:
finite mass histograms, explicit approximating row, and a midpoint decoder.
The distance duality and the optimal common dimension are not formalized here. -/

namespace RelativeRankSketches
open Finset
open scoped BigOperators

def massEval {ι : Type*} [Fintype ι] (k u : ι → ℝ) : ℝ :=
  ∑ i, k i * u i

noncomputable def midpointReader (d A B : ℝ) : ℝ :=
  (((1-d)*A)/((1-d)*A+(1+d)*B) +
    ((1+d)*A)/((1+d)*A+(1-d)*B))/2

theorem scalar_midpoint_guarantee (d P Q A B : ℝ)
    (hd : 0 ≤ d) (hd1 : d < 1)
    (hP : 0 ≤ P) (hQ : 0 ≤ Q) (hden : 0 < P+Q)
    (hAl : (1-d)*P ≤ A) (hAu : A ≤ (1+d)*P)
    (hBl : (1-d)*Q ≤ B) (hBu : B ≤ (1+d)*Q) :
    |midpointReader d A B - P/(P+Q)| ≤ d/2 := by
  have hm : 0 < 1-d := by linarith
  have hp : 0 < 1+d := by linarith
  have hA : 0 ≤ A := (mul_nonneg (le_of_lt hm) hP).trans hAl
  have hB : 0 ≤ B := (mul_nonneg (le_of_lt hm) hQ).trans hBl
  have hAB : 0 < A+B := by
    have hh := mul_pos hm hden
    linarith [hAl, hBl]
  have hdl : 0 < (1-d)*A+(1+d)*B := by
    have hh := mul_pos hm hAB
    nlinarith [mul_nonneg hd hB]
  have hdu : 0 < (1+d)*A+(1-d)*B := by
    have hh := mul_pos hm hAB
    nlinarith [mul_nonneg hd hA]
  have hlo : (1-d)*A/((1-d)*A+(1+d)*B) ≤ P/(P+Q) := by
    apply (div_le_div_iff₀ hdl hden).2
    have h1 := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left hAu (le_of_lt hm)) hQ
    have h2 := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left hBl (le_of_lt hp)) hP
    nlinarith
  have hhi : P/(P+Q) ≤ (1+d)*A/((1+d)*A+(1-d)*B) := by
    apply (div_le_div_iff₀ hden hdu).2
    have h1 := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left hBu (le_of_lt hm)) hP
    have h2 := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left hAl (le_of_lt hp)) hQ
    nlinarith
  have hwidth : (1+d)*A/((1+d)*A+(1-d)*B) -
      (1-d)*A/((1-d)*A+(1+d)*B) ≤ d := by
    rw [div_sub_div _ _ (ne_of_gt hdu) (ne_of_gt hdl)]
    apply (div_le_iff₀ (mul_pos hdu hdl)).2
    have hsq : 0 ≤ d*(1-d^2)*(A-B)^2 := by
      have hh : 0 ≤ 1-d^2 := by
        nlinarith [mul_nonneg (le_of_lt hm) (le_of_lt hp)]
      exact mul_nonneg (mul_nonneg hd hh) (sq_nonneg _)
    have hid :
        d*(((1+d)*A+(1-d)*B)*((1-d)*A+(1+d)*B)) -
        ((1+d)*A*((1-d)*A+(1+d)*B) -
          (1-d)*A*((1+d)*A+(1-d)*B)) =
        d*(1-d^2)*(A-B)^2 := by ring
    linarith
  unfold midpointReader
  rw [abs_le]
  constructor <;> linarith

theorem mass_sandwich {ι : Type*} [Fintype ι]
    (k h u : ι → ℝ) (d : ℝ)
    (hu : ∀ i, 0 ≤ u i)
    (hl : ∀ i, (1-d)*k i ≤ h i)
    (hr : ∀ i, h i ≤ (1+d)*k i) :
    (1-d)*massEval k u ≤ massEval h u ∧
      massEval h u ≤ (1+d)*massEval k u := by
  unfold massEval
  constructor
  · rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (hl i) (hu i)
  · rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (hr i) (hu i)

/-- Full finite-histogram reader guarantee for a certified relative row
approximation, independent of how the two moments were accumulated. -/
theorem finite_histogram_reader {ι : Type*} [Fintype ι]
    (k h u v : ι → ℝ) (d : ℝ)
    (hd : 0 ≤ d) (hd1 : d < 1)
    (hk : ∀ i, 0 ≤ k i) (hu : ∀ i, 0 ≤ u i) (hv : ∀ i, 0 ≤ v i)
    (hden : 0 < massEval k u+massEval k v)
    (hl : ∀ i, (1-d)*k i ≤ h i)
    (hr : ∀ i, h i ≤ (1+d)*k i) :
    |midpointReader d (massEval h u) (massEval h v) -
      massEval k u/(massEval k u+massEval k v)| ≤ d/2 := by
  have hP : 0 ≤ massEval k u := Finset.sum_nonneg fun i _ =>
    mul_nonneg (hk i) (hu i)
  have hQ : 0 ≤ massEval k v := Finset.sum_nonneg fun i _ =>
    mul_nonneg (hk i) (hv i)
  obtain ⟨hAl,hAu⟩ := mass_sandwich k h u d hu hl hr
  obtain ⟨hBl,hBu⟩ := mass_sandwich k h v d hv hl hr
  exact scalar_midpoint_guarantee d (massEval k u) (massEval k v)
    (massEval h u) (massEval h v) hd hd1 hP hQ hden hAl hAu hBl hBu

theorem massEval_add {ι : Type*} [Fintype ι]
    (k u v : ι → ℝ) :
    massEval k (fun i => u i+v i) = massEval k u+massEval k v := by
  simp [massEval, mul_add, Finset.sum_add_distrib]

#print axioms scalar_midpoint_guarantee
#print axioms mass_sandwich
#print axioms finite_histogram_reader
#print axioms massEval_add
end RelativeRankSketches
