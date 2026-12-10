import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Affine-feature sharpness for a finite-state reader

Working formalization candidate. This file isolates the exact scalar algebra
behind the hub--leaf obstruction in
`csp0028_harmonic_tree_end_to_end_and_affine_sharpness.md`.

It has not been kernel-checked in this G5 continuation. In particular, the
finite-dimensional rank-nullity step, the open-simplex segment construction,
the stochastic stationary-row adapter, and the final universal feature lower
bound remain explicit downstream obligations. No `#print axioms` output or
successful receipt is claimed for this source.
-/

namespace Scientific.Inference.AffineFeatureSharpness

open scoped BigOperators

/-- Exact midpoint gap for the reciprocal function. This identity is the
finite algebraic core of strict convexity; positivity is a separate ordered
field step. -/
theorem reciprocal_midpoint_gap (x y : ℝ)
    (hx : x ≠ 0) (hy : y ≠ 0) (hxy : x + y ≠ 0) :
    (1 / 2 : ℝ) * (1 / x + 1 / y) - 2 / (x + y) =
      (x - y) ^ 2 / (2 * x * y * (x + y)) := by
  field_simp [hx, hy, hxy]
  ring

variable {I : Type*} [Fintype I]

/-- Reciprocal potential of the hub--leaf machine. -/
noncomputable def starPotential (c p : I → ℝ) : ℝ :=
  ∑ i, c i / p i

/-- Stationary probability of the hub, once the leaf balance equations have
been solved. -/
noncomputable def starPacket (c p : I → ℝ) : ℝ :=
  1 / (1 + starPotential c p)

/-- The stationary hub formula as a finite algebraic interface. The hypotheses
are exactly the leaf balance equations and total normalization; no Markov-chain
limit theorem is hidden in this declaration. -/
theorem starPacket_eq_of_balance
    (c p leaf : I → ℝ) (hub : ℝ)
    (hp : ∀ i, p i ≠ 0)
    (hbalance : ∀ i, leaf i * p i = hub * c i)
    (hnorm : hub + ∑ i, leaf i = 1) :
    hub * (1 + starPotential c p) = 1 := by
  have hleaf : ∀ i, leaf i = hub * (c i / p i) := by
    intro i
    have h := hbalance i
    field_simp [hp i] at h ⊢
    simpa [mul_assoc, mul_left_comm, mul_comm] using h
  calc
    hub * (1 + starPotential c p)
        = hub + ∑ i, leaf i := by
            simp only [starPotential, mul_add, mul_one, Finset.mul_sum]
            apply congrArg (fun z : ℝ => hub + z)
            apply Finset.sum_congr rfl
            intro i _
            rw [hleaf i]
            ring
    _ = 1 := hnorm

/-- If the normalizing denominator is nonzero, the balance equations identify
the hub packet with the closed formula. -/
theorem hub_eq_starPacket
    (c p leaf : I → ℝ) (hub : ℝ)
    (hp : ∀ i, p i ≠ 0)
    (hden : 1 + starPotential c p ≠ 0)
    (hbalance : ∀ i, leaf i * p i = hub * c i)
    (hnorm : hub + ∑ i, leaf i = 1) :
    hub = starPacket c p := by
  have h := starPacket_eq_of_balance c p leaf hub hp hbalance hnorm
  rw [starPacket]
  apply (eq_div_iff hden).2
  simpa [mul_comm] using h

end Scientific.Inference.AffineFeatureSharpness

#print axioms Scientific.Inference.AffineFeatureSharpness.reciprocal_midpoint_gap
#print axioms Scientific.Inference.AffineFeatureSharpness.starPacket_eq_of_balance
#print axioms Scientific.Inference.AffineFeatureSharpness.hub_eq_starPacket
