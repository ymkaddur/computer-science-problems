import Mathlib

/-! Finite signed-sum part of the circuit-radius bound and the
two-by-two minor obstruction in the TU sharpness construction.
The circuit decomposition and graph hardness remain prose proofs. -/

namespace CircuitJung

open Finset

theorem signed_sum_upper {ι : Type*} [Fintype ι] [DecidableEq ι]
    (c x b : ι → ℝ) (j : ι) (D : ℝ)
    (hzero : ∑ i, c i * x i = 0)
    (hj : b j = c j * x j)
    (h : ∀ i, b i - c i * x i ≤ |c i| * D) :
    (∑ i, b i) ≤ D * ((∑ i, |c i|) - |c j|) := by
  have hh : ∀ i : ι, b i - c i * x i ≤
      if i = j then 0 else |c i| * D := by
    intro i
    by_cases hij : i = j
    · subst i
      simp [hj]
    · simpa [hij] using h i
  have hs := Finset.sum_le_sum (s := Finset.univ) (fun i _ => hh i)
  rw [Finset.sum_sub_distrib,hzero,sub_zero] at hs
  have he : ∑ i, (if i = j then (0 : ℝ) else |c i| * D) =
      (∑ i, |c i| * D) - |c j| * D := by
    have hsplit : ∀ i : ι, (if i = j then 0 else |c i| * D) =
        |c i| * D - (if i = j then |c j| * D else 0) := by
      intro i
      by_cases hij : i = j
      · subst i
        simp
      · simp [hij]
    simp_rw [hsplit]
    rw [Finset.sum_sub_distrib]
    simp
  rw [he, ← Finset.sum_mul] at hs
  linarith

theorem unit_circuit_upper {ι : Type*} [Fintype ι] [DecidableEq ι]
    (c x b : ι → ℝ) (j : ι) (D : ℝ)
    (hnorm : ∑ i, |c i| = 1)
    (hzero : ∑ i, c i * x i = 0)
    (hj : b j = c j * x j)
    (h : ∀ i, b i - c i * x i ≤ |c i| * D) :
    (∑ i, b i) ≤ D * (1 - |c j|) := by
  rw [← hnorm]
  exact signed_sum_upper c x b j D hzero hj h

/-- Two rows with constant -1 in the circuit column cannot have
opposing unit signs in a different column if its 2x2 minor is bounded. -/
theorem minor_excludes_opposing_sign (u v : ℝ)
    (hminor : |(-1 : ℝ)*v-u*(-1)| ≤ 1) :
    |u-v| ≤ 1 := by
  have he : (-1 : ℝ)*v-u*(-1) = u-v := by ring
  rwa [he] at hminor

theorem rectangular_gap (n m : ℝ) (hn : 1 ≤ n) (hm : 2 ≤ m)
    : (1 + 2*(n-1)*(m-1)/(n*m)) - (2-1/n) =
       (1-1/n)*(1-2/m) := by
  have hn0 : n ≠ 0 := by linarith
  have hm0 : m ≠ 0 := by linarith
  field_simp [hn0,hm0]
  ring

#print axioms signed_sum_upper
#print axioms unit_circuit_upper
#print axioms minor_excludes_opposing_sign
#print axioms rectangular_gap

end CircuitJung
