import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-!
# Occupation and absorption certificates

Finite algebraic interface for the direct affine indistinguishability
chart. The transient occupation equation and row conservation determine
the total exit flux. One class-exit equation and one coordinate of each
normalized stationary equation are redundant. No reset parameter occurs.

Working formalization; not kernel-checked. Graph decomposition,
transient inverse existence, Cesàro convergence, and sparse formation
are separate mathematical obligations.
-/

namespace Scientific.Inference.Occupation

open scoped BigOperators

variable {T C : Type*} [Fintype T] [Fintype C]

def occupation (ξ x : T → ℚ) (Q : T → T → ℚ) : Prop :=
  ∀ j, x j = ξ j + ∑ i, x i * Q i j

def exitFlux (x : T → ℚ) (R : T → C → ℚ) (c : C) : ℚ :=
  ∑ i, x i * R i c

/-- Finite conservation: the sum of exit fluxes equals the initial
transient mass, using the exact occupation equation. -/
theorem total_exit (ξ x : T → ℚ) (Q : T → T → ℚ) (R : T → C → ℚ)
    (hocc : occupation ξ x Q)
    (hrows : ∀ i, (∑ j, Q i j) + (∑ c, R i c) = 1) :
    (∑ c, exitFlux x R c) = ∑ i, ξ i := by
  classical
  have hQ : (∑ j, ∑ i, x i * Q i j) =
      ∑ i, x i * (∑ j, Q i j) := by
    rw [Finset.sum_comm]
    simp only [Finset.mul_sum]
  have hR : (∑ c, exitFlux x R c) =
      ∑ i, x i * (∑ c, R i c) := by
    unfold exitFlux
    rw [Finset.sum_comm]
    simp only [Finset.mul_sum]
  have ho : (∑ i, x i) = (∑ i, ξ i) +
      ∑ i, x i * (∑ j, Q i j) := by
    calc
      (∑ j, x j) = ∑ j, (ξ j + ∑ i, x i * Q i j) :=
        Finset.sum_congr rfl (fun j _ => hocc j)
      _ = _ := by rw [Finset.sum_add_distrib, hQ]
  have hc : (∑ i, x i * (∑ j, Q i j)) +
      (∑ i, x i * (∑ c, R i c)) = ∑ i, x i := by
    calc
      _ = ∑ i, x i * ((∑ j, Q i j) + (∑ c, R i c)) := by
        simp only [mul_add, Finset.sum_add_distrib]
      _ = _ := Finset.sum_congr rfl (fun i _ => by rw [hrows i, mul_one])
  rw [hR]
  linarith

/-- Equal totals and equality away from one index determine that index. -/
theorem equal_of_sum_and_except {I : Type*} [Fintype I] (last : I)
    (f g : I → ℚ)
    (hs : (∑ i, f i) = ∑ i, g i)
    (he : ∀ i, i ≠ last → f i = g i) :
    f = g := by
  classical
  have hzero : (∑ i, (f i - g i)) = 0 := by
    rw [Finset.sum_sub_distrib, hs, sub_self]
  have hone : (∑ i, (f i - g i)) = f last - g last := by
    apply Finset.sum_eq_single last
    · intro i _ hi
      rw [he i hi, sub_self]
    · simp
  funext i
  by_cases hi : i = last
  · subst i
    linarith
  · exact he i hi

/-- An occupation chart can omit one exit-flux equation. -/
theorem exit_chart_complete (last : C) (ξ x : T → ℚ)
    (Q₁ Q₂ : T → T → ℚ) (R₁ R₂ : T → C → ℚ)
    (ho₁ : occupation ξ x Q₁) (ho₂ : occupation ξ x Q₂)
    (hr₁ : ∀ i, (∑ j, Q₁ i j) + (∑ c, R₁ i c) = 1)
    (hr₂ : ∀ i, (∑ j, Q₂ i j) + (∑ c, R₂ i c) = 1)
    (he : ∀ c, c ≠ last → exitFlux x R₁ c = exitFlux x R₂ c) :
    exitFlux x R₁ = exitFlux x R₂ := by
  apply equal_of_sum_and_except last
  · exact (total_exit ξ x Q₁ R₁ ho₁ hr₁).trans
      (total_exit ξ x Q₂ R₂ ho₂ hr₂).symm
  · exact he

/-- A normalized closed-class stationarity test likewise needs only
all but one coordinate of the stationary equation. -/
theorem stationary_chart_complete {I : Type*} [Fintype I]
    (last : I) (σ : I → ℚ) (P : I → I → ℚ)
    (hrows : ∀ i, (∑ j, P i j) = 1)
    (he : ∀ j, j ≠ last → (∑ i, σ i * P i j) = σ j) :
    ∀ j, (∑ i, σ i * P i j) = σ j := by
  classical
  have hs : (∑ j, ∑ i, σ i * P i j) = ∑ i, σ i := by
    calc
      _ = ∑ i, ∑ j, σ i * P i j := by rw [Finset.sum_comm]
      _ = ∑ i, σ i * (∑ j, P i j) := by simp only [Finset.mul_sum]
      _ = _ := Finset.sum_congr rfl (fun i _ => by rw [hrows i, mul_one])
  have h := equal_of_sum_and_except last (fun j => ∑ i, σ i * P i j) σ hs he
  intro j
  exact congrFun h j

end Scientific.Inference.Occupation

#print axioms Scientific.Inference.Occupation.exit_chart_complete
#print axioms Scientific.Inference.Occupation.stationary_chart_complete
