import Scientific.Inference.StoppedOccupation

/-!
# Finite Cesàro balance

The limiting-law arguments for finite observers use only one exact identity
before compactness and real convergence enter: the stationarity defect of a
finite trajectory prefix is its final row minus its initial row.  This module
records that algebra without assuming convergence, irreducibility, or
aperiodicity.
-/

namespace Scientific.Inference.StoppedOccupation

open scoped BigOperators

variable {K : Type*} [CommRing K]

noncomputable def trajectory {X : Type*} [Fintype X]
    (μ₀ : X → K) (P : X → X → K) : ℕ → X → K
  | 0 => μ₀
  | n + 1 => push (trajectory μ₀ P n) P

noncomputable def trajectoryPrefix {X : Type*} [Fintype X]
    (N : ℕ) (μ₀ : X → K) (P : X → X → K) : X → K :=
  fun x => ∑ n ∈ Finset.range N, trajectory μ₀ P n x

theorem trajectory_step {X : Type*} [Fintype X]
    (μ₀ : X → K) (P : X → X → K) (n : ℕ) :
    push (trajectory μ₀ P n) P = trajectory μ₀ P (n + 1) := by
  rfl

/-- Unnormalized finite Cesàro balance:
`(∑_{n<N} μ₀Pⁿ)P - ∑_{n<N} μ₀Pⁿ = μ₀Pᴺ - μ₀`. -/
theorem trajectoryPrefix_balance {X : Type*} [Fintype X]
    (N : ℕ) (μ₀ : X → K) (P : X → X → K) :
    ∀ x, push (trajectoryPrefix N μ₀ P) P x -
      trajectoryPrefix N μ₀ P x =
        trajectory μ₀ P N x - μ₀ x := by
  classical
  intro x
  change push (occupationPrefix N (trajectory μ₀ P)) P x -
      occupationPrefix N (trajectory μ₀ P) x =
        trajectory μ₀ P N x - μ₀ x
  have h := truncated_balance N (trajectory μ₀ P)
    (fun _ _ => 0) P (fun n y _ => by
      have hs := congrFun (trajectory_step μ₀ P n) y
      simpa using hs) x
  have hzero : exitPrefix N (fun _ _ => (0 : K)) x = 0 := by
    simp [exitPrefix]
  have hstart : trajectory μ₀ P 0 x = μ₀ x := rfl
  rw [hzero, add_zero, hstart] at h
  rw [h]
  ring

end Scientific.Inference.StoppedOccupation

#print axioms Scientific.Inference.StoppedOccupation.trajectoryPrefix_balance
