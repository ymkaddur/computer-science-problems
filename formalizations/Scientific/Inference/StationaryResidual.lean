import Scientific.Inference.FiniteReachability
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring

/-!
# Ordered-field specialization of quantitative path propagation

`FiniteReachability.ListedPath.propagate_bound` is the checked, `Init`-only
graph theorem.  This file supplies only the scalar specialization used by the
stationary-residual argument.  It therefore does not duplicate loop erasure,
path-length control, or graph propagation.

If `d` is nonnegative, vanishes at a target, and satisfies

`sum_i W j i * d i <= d j + eta`,

then an edge from `i` to `j` whose reverse weight `W j i` is at least
`gamma > 0` gives

`d i <= (d j + eta) / gamma`.

The checked graph theorem propagates this local inequality along a listed
path.  The remaining algebra identifies the resulting iterate with

`(gamma⁻¹ + ... + gamma⁻ˡ) * eta`.

Working formalization candidate.  No local kernel completion is claimed for
this ordered-field specialization.
-/

namespace Scientific.Inference.StationaryResidual

open scoped BigOperators
open Scientific.Inference.FiniteReachability

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {X : Type*} [Fintype X]

def residualStep (eta gamma x : K) : K :=
  (x + eta) / gamma

/-- Exact common-weight amplification after `n` reverse edges. -/
def amplification (gamma : K) : ℕ → K
  | 0 => 0
  | n + 1 => (amplification gamma n + 1) / gamma

theorem amplification_nonneg (gamma : K) (hgamma : 0 < gamma) :
    ∀ n, 0 ≤ amplification gamma n := by
  intro n
  induction n with
  | zero => simp [amplification]
  | succ n ih =>
      rw [amplification]
      exact div_nonneg (add_nonneg ih zero_le_one) hgamma.le

theorem propagate_residualStep_zero (eta gamma : K) :
    ∀ n, propagate (residualStep eta gamma) n 0 =
      amplification gamma n * eta := by
  intro n
  induction n with
  | zero => simp [propagate, amplification]
  | succ n ih =>
      rw [propagate, ih, amplification]
      unfold residualStep
      ring

/-- The finite residual inequality gives the local scalar edge bound consumed
by the checked graph propagation theorem. -/
theorem local_deviation_bound
    (W : X → X → K) (d : X → K) (eta gamma : K)
    (hd : ∀ i, 0 ≤ d i) (hW : ∀ j i, 0 ≤ W j i)
    (hgamma : 0 < gamma)
    (hresidual : ∀ j, (∑ i, W j i * d i) ≤ d j + eta)
    {i j : X} (hedge : gamma ≤ W j i) :
    d i ≤ residualStep eta gamma (d j) := by
  classical
  have hterm : W j i * d i ≤ ∑ k, W j k * d k :=
    Finset.single_le_sum
      (fun k _ => mul_nonneg (hW j k) (hd k)) (Finset.mem_univ i)
  have hgammaTerm : gamma * d i ≤ W j i * d i :=
    mul_le_mul_of_nonneg_right hedge (hd i)
  have hchain : gamma * d i ≤ d j + eta :=
    hgammaTerm.trans (hterm.trans (hresidual j))
  unfold residualStep
  exact (le_div_iff₀ hgamma).2 (by simpa [mul_comm] using hchain)

/-- Quantitative residual propagation along the checked listed-path interface.
No row-sum, inverse, spectral, compactness, or aperiodicity hypothesis is used. -/
theorem deviation_le_of_listedPath
    (W : X → X → K) (d : X → K) (eta gamma : K)
    (hd : ∀ i, 0 ≤ d i) (hW : ∀ j i, 0 ≤ W j i)
    (heta : 0 ≤ eta) (hgamma : 0 < gamma)
    (hresidual : ∀ j, (∑ i, W j i * d i) ≤ d j + eta)
    {i root : X} {xs : List X}
    (path : ListedPath (fun a b => gamma ≤ W b a) i xs root)
    (hroot : d root = 0) :
    d i ≤ amplification gamma xs.length * eta := by
  have hmono : ∀ {x y : K}, x ≤ y →
      residualStep eta gamma x ≤ residualStep eta gamma y := by
    intro x y hxy
    unfold residualStep
    exact div_le_div_of_nonneg_right (add_le_add_right hxy eta) hgamma.le
  have hpath := path.propagate_bound d (residualStep eta gamma)
    (fun h₁ h₂ => h₁.trans h₂) hmono
    (fun a b h => local_deviation_bound W d eta gamma hd hW hgamma
      hresidual h) 0 (by simpa [hroot])
  rw [propagate_residualStep_zero] at hpath
  exact hpath

/-- Caller-supplied scalar envelopes, such as
`sum_{k=1}^L gamma^(-k) <= L * gamma^(-L)`, can be applied without changing
the graph theorem. -/
theorem deviation_le_of_listedPath_coarse
    (W : X → X → K) (d : X → K) (eta gamma coarse : K)
    (hd : ∀ i, 0 ≤ d i) (hW : ∀ j i, 0 ≤ W j i)
    (heta : 0 ≤ eta) (hgamma : 0 < gamma)
    (hresidual : ∀ j, (∑ i, W j i * d i) ≤ d j + eta)
    {i root : X} {xs : List X}
    (path : ListedPath (fun a b => gamma ≤ W b a) i xs root)
    (hroot : d root = 0)
    (hcoarse : amplification gamma xs.length ≤ coarse) :
    d i ≤ coarse * eta := by
  calc
    d i ≤ amplification gamma xs.length * eta :=
      deviation_le_of_listedPath W d eta gamma hd hW heta hgamma
        hresidual path hroot
    _ ≤ coarse * eta := mul_le_mul_of_nonneg_right hcoarse heta

end Scientific.Inference.StationaryResidual

#print axioms Scientific.Inference.StationaryResidual.local_deviation_bound
#print axioms Scientific.Inference.StationaryResidual.deviation_le_of_listedPath
#print axioms Scientific.Inference.StationaryResidual.deviation_le_of_listedPath_coarse
