import Mathlib.Data.Real.Basic
import Scientific.Inference.CSP0028FinitePrefixCut

/-!
NOT_RUN. The intended concrete-real specialization of the finite cut
candidate. Unlike the earlier RealOrderBridge, this finite statement
does not import Archimedean order, limsup, matrix, or probability theory.
Whether this import supplies all current Mathlib-to-Grind field instances
must still be checked in the pinned environment.
-/
namespace Scientific.Inference.CSP0028FinitePrefixCutReal
open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift
open CSP0028FinitePrefixCut
noncomputable section

local instance : ScalarOrder ℝ where
  zero_nonneg := le_rfl
  zero_lt_one := zero_lt_one
  add_nonneg := add_nonneg
  add_pos_left := add_pos_of_pos_of_nonneg
  add_pos_right := add_pos_of_nonneg_of_pos
  mul_nonneg := mul_nonneg
  mul_pos := mul_pos
  div_nonneg := div_nonneg
  div_pos := div_pos
  nonneg_of_pos := le_of_lt
  ne_zero_of_pos := ne_of_gt
  le_of_sub_nonneg := sub_nonneg.mp
  sub_nonneg := sub_nonneg.mpr
  sub_pos := sub_pos.mpr
  le_trans := le_trans
  add_le_add := add_le_add
  le_refl := le_refl
  le_total := le_total
  not_le_of_lt := fun h hn => (not_lt_of_ge hn) h

/-- An actual-real finite cut on a complete carrier. This is a candidate
    specialization, not an asserted checked theorem. The stationary
    comparator is to be formed over the rationals and cast to the reals;
    that construction and cast, the sorted chain, and the final entropy
    theorem are explicitly outside this declaration. -/
theorem real_padded_cut_certificate {s : Nat} (A B : List (Fin s))
    (hcover : ∀ i : Fin s, i ∈ A++B)
    (P Q : Fin s → Fin s → ℝ) (xi sigma : Fin s → ℝ)
    (z ell upper low high : ℝ) (H : Nat)
    (hz : 0 ≤ z) (hz1 : z ≤ 1) (hP : Stochastic (A++B) P)
    (hxi : Probability (A++B) xi)
    (hQ : Stochastic (A++B) Q) (hsigma : Probability (A++B) sigma)
    (hstat : ∀ i, i ∈ A++B → row (A++B) Q sigma i = sigma i)
    (hlo0 : 0 ≤ low) (hhi0 : 0 ≤ high) (hell : 0 ≤ ell) (hu : 0 ≤ upper)
    (hrelIn : ∀ i, i ∈ B → ∀ j, j ∈ A → ell * Q i j ≤ reset P xi z i j)
    (hrelOut : ∀ i, i ∈ A → ∀ j, j ∈ B → reset P xi z i j ≤ upper * Q i j)
    (hlo : ∀ i, i ∈ A → padded (A++B) P xi z H i ≤ low * sigma i)
    (hhi : ∀ i, i ∈ B → high * sigma i ≤ padded (A++B) P xi z H i) :
    (ell*high) * flow A B Q sigma ≤
      (upper*low) * flow A B Q sigma + decay (1-z) (H+1) := by
  exact padded_cut_certificate A B P Q xi sigma z ell upper low high H
    hz hz1 hP hxi (fun i => hxi.1 i (hcover i)) hQ hsigma hstat
    hlo0 hhi0 hell hu hrelIn hrelOut hlo hhi

#print axioms real_padded_cut_certificate

end
end Scientific.Inference.CSP0028FinitePrefixCutReal
