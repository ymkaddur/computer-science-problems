import Init
import Scientific.Inference.FinitePacketRatStationary

/-!
# Rational quantitative residual propagation

This module specializes the checked finite-path propagation interface to the
ordered rational field. It derives the local reverse-edge estimate from a
finite weighted residual sum and obtains the explicit amplification bound
along a finite path. It is not the real-valued residual/chart theorem.
-/

namespace Scientific.Inference.FinitePacketRatResidual

open Scientific.Inference.FinitePacketRatStationary
open Scientific.Inference.FiniteReachability

def residualStep (eta gamma x : Rat) : Rat := (x + eta) / gamma

def amplification (gamma : Rat) : Nat → Rat
  | 0 => 0
  | n + 1 => (amplification gamma n + 1) / gamma

theorem amplification_nonneg (gamma : Rat) (hgamma : 0 < gamma) :
    ∀ n, 0 ≤ amplification gamma n := by
  intro n
  induction n with
  | zero => simp [amplification]
  | succ n ih =>
      change 0 ≤ (amplification gamma n + 1) * gamma⁻¹
      exact Rat.mul_nonneg (Rat.add_nonneg ih (Rat.le_of_lt (by decide : (0 : Rat) < 1)))
        (Rat.le_of_lt (Rat.inv_pos.mpr hgamma))

theorem amplification_mono (gamma : Rat) (hgamma : 0 < gamma)
    (hgamma_le_one : gamma ≤ 1) :
    ∀ n, amplification gamma n ≤ amplification gamma (n + 1) := by
  intro n
  have ha := amplification_nonneg gamma hgamma n
  have h01 : 0 ≤ (1 : Rat) := Rat.le_of_lt (by decide : (0 : Rat) < 1)
  have hscale : amplification gamma n * gamma ≤ amplification gamma n := by
    calc
      amplification gamma n * gamma = gamma * amplification gamma n :=
        Rat.mul_comm _ _
      _ ≤ 1 * amplification gamma n :=
        Rat.mul_le_mul_of_nonneg_right hgamma_le_one ha
      _ = amplification gamma n := Rat.one_mul _
  have hprod : amplification gamma n * gamma ≤ amplification gamma n + 1 :=
    Rat.le_trans hscale (le_add_of_nonneg_right _ _ h01)
  have hinv : 0 ≤ gamma⁻¹ := Rat.le_of_lt (Rat.inv_pos.mpr hgamma)
  have hmul := Rat.mul_le_mul_of_nonneg_right hprod hinv
  have hgamma_ne : gamma ≠ 0 := by
    intro hz
    subst gamma
    exact (Rat.lt_irrefl : ¬ (0 : Rat) < 0) hgamma
  have hleft : (amplification gamma n * gamma) * gamma⁻¹ = amplification gamma n := by
    calc
      (amplification gamma n * gamma) * gamma⁻¹ =
          amplification gamma n * (gamma * gamma⁻¹) := Rat.mul_assoc _ _ _
      _ = amplification gamma n * 1 := by
        exact congrArg (fun x => amplification gamma n * x)
          (Rat.mul_inv_cancel gamma hgamma_ne)
      _ = amplification gamma n := Rat.mul_one _
  have hstep : amplification gamma n ≤
      (amplification gamma n + 1) / gamma := by
    calc
      amplification gamma n =
          (amplification gamma n * gamma) * gamma⁻¹ := hleft.symm
      _ ≤ (amplification gamma n + 1) * gamma⁻¹ := hmul
      _ = (amplification gamma n + 1) / gamma := rfl
  simpa [amplification] using hstep

theorem propagate_residualStep_zero (eta gamma : Rat) :
    ∀ n, FiniteReachability.propagate (residualStep eta gamma) n 0 =
      amplification gamma n * eta := by
  intro n
  induction n with
  | zero => simp [FiniteReachability.propagate, amplification]
  | succ n ih =>
      simp only [FiniteReachability.propagate, amplification]
      rw [ih]
      change (amplification gamma n * eta + eta) * gamma⁻¹ =
        ((amplification gamma n + 1) * gamma⁻¹) * eta
      calc
        (amplification gamma n * eta + eta) * gamma⁻¹ =
            ((amplification gamma n + 1) * eta) * gamma⁻¹ := by
          congr 1
          calc
            amplification gamma n * eta + eta =
                amplification gamma n * eta + 1 * eta := by rw [Rat.one_mul]
            _ = (amplification gamma n + 1) * eta := (Rat.add_mul _ _ _).symm
        _ = (amplification gamma n + 1) * (eta * gamma⁻¹) := Rat.mul_assoc _ _ _
        _ = (amplification gamma n + 1) * (gamma⁻¹ * eta) := by
          exact congrArg (fun x => (amplification gamma n + 1) * x) (Rat.mul_comm _ _)
        _ = ((amplification gamma n + 1) * gamma⁻¹) * eta :=
          (Rat.mul_assoc _ _ _).symm

theorem residualStep_mono (eta gamma : Rat) (hgamma : 0 < gamma) :
    ∀ {x y : Rat}, x ≤ y → residualStep eta gamma x ≤ residualStep eta gamma y := by
  intro x y hxy
  change (x + eta) * gamma⁻¹ ≤ (y + eta) * gamma⁻¹
  exact Rat.mul_le_mul_of_nonneg_right
    ((Rat.add_le_add_right (c := eta)).2 hxy)
    (Rat.le_of_lt (Rat.inv_pos.mpr hgamma))

/-- A weighted residual sum and a reverse-edge lower bound imply the local
scalar estimate consumed by finite path propagation. -/
theorem local_deviation_bound {α : Type} (xs : List α) (cover : ∀ i, i ∈ xs)
    (W : α → α → Rat) (d : α → Rat) (eta gamma : Rat)
    (hd : ∀ i, 0 ≤ d i) (hW : ∀ j i, 0 ≤ W j i)
    (hgamma : 0 < gamma)
    (hresidual : ∀ j, sumRat xs (fun i => W j i * d i) ≤ d j + eta)
    {i j : α} (hedge : gamma ≤ W j i) :
    d i ≤ residualStep eta gamma (d j) := by
  have hterm : W j i * d i ≤ sumRat xs (fun k => W j k * d k) :=
    sumRat_member_le xs (fun k => W j k * d k)
      (fun k hk => Rat.mul_nonneg (hW j k) (hd k)) (cover i)
  have hgammaTerm : gamma * d i ≤ W j i * d i :=
    Rat.mul_le_mul_of_nonneg_right hedge (hd i)
  have hchain : gamma * d i ≤ d j + eta :=
    Rat.le_trans hgammaTerm (Rat.le_trans hterm (hresidual j))
  have hmul := Rat.mul_le_mul_of_nonneg_right hchain
    (Rat.le_of_lt (Rat.inv_pos.mpr hgamma))
  have hgamma_ne : gamma ≠ 0 := by
    intro hz
    subst gamma
    exact (Rat.lt_irrefl : ¬ (0 : Rat) < 0) hgamma
  have hleft : (gamma * d i) * gamma⁻¹ = d i := by
    calc
      (gamma * d i) * gamma⁻¹ = d i * (gamma * gamma⁻¹) := by
        calc
          (gamma * d i) * gamma⁻¹ = (d i * gamma) * gamma⁻¹ :=
            congrArg (fun x => x * gamma⁻¹) (Rat.mul_comm _ _)
          _ = d i * (gamma * gamma⁻¹) := Rat.mul_assoc _ _ _
      _ = d i * 1 := by
        exact congrArg (fun x => d i * x) (Rat.mul_inv_cancel gamma hgamma_ne)
      _ = d i := Rat.mul_one _
  calc
    d i = (gamma * d i) * gamma⁻¹ := hleft.symm
    _ ≤ (d j + eta) * gamma⁻¹ := hmul
    _ = residualStep eta gamma (d j) := rfl

/-- Explicit rational residual amplification from every vertex to a target
reachable by reverse edges of weight at least `gamma`. -/
theorem deviation_le_of_paths_to_target {α : Type} (xs : List α)
    (cover : ∀ i, i ∈ xs) (W : α → α → Rat) (d : α → Rat)
    (eta gamma : Rat) (hgamma : 0 < gamma) (hgamma_le_one : gamma ≤ 1)
    (heta : 0 ≤ eta) (hd : ∀ i, 0 ≤ d i)
    (hW : ∀ j i, 0 ≤ W j i)
    (hresidual : ∀ j, sumRat xs (fun i => W j i * d i) ≤ d j + eta)
    (target : α) (reach : ∀ i, Path (fun a b => gamma ≤ W b a) i target)
    (hroot : d target = 0) :
    ∀ i, d i ≤ amplification gamma (xs.length - 1) * eta := by
  have htarget : d target ≤ 0 := by
    simp [hroot]
  have hinc : ∀ n, FiniteReachability.propagate (residualStep eta gamma) n 0 ≤
      FiniteReachability.propagate (residualStep eta gamma) (n + 1) 0 := by
    intro n
    rw [propagate_residualStep_zero, propagate_residualStep_zero]
    exact Rat.mul_le_mul_of_nonneg_right
      (amplification_mono gamma hgamma hgamma_le_one n) heta
  have hprop := FiniteReachability.uniform_propagation_to_target
    (fun a b => gamma ≤ W b a) xs cover target reach d
    (residualStep eta gamma)
    (fun _ => Rat.le_refl)
    (fun h₁ h₂ => Rat.le_trans h₁ h₂)
    (residualStep_mono eta gamma hgamma)
    (fun a b hab => local_deviation_bound xs cover W d eta gamma
      hd hW hgamma hresidual hab)
    0 htarget hinc
  intro i
  calc
    d i ≤ FiniteReachability.propagate (residualStep eta gamma)
        (xs.length - 1) 0 := hprop i
    _ = amplification gamma (xs.length - 1) * eta :=
      propagate_residualStep_zero eta gamma (xs.length - 1)

end Scientific.Inference.FinitePacketRatResidual

#print axioms Scientific.Inference.FinitePacketRatResidual.local_deviation_bound
#print axioms Scientific.Inference.FinitePacketRatResidual.deviation_le_of_paths_to_target
