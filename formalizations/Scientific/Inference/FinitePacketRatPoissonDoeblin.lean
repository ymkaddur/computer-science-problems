import Init
import Scientific.Inference.FinitePacketOccupationRatCore

/-!
# Rational Poisson and Doeblin interfaces for finite packets

This module isolates three finite algebraic interfaces used by the
reader-specific CSP-0028 argument:

* pairing a row residual with a finite Poisson certificate;
* `L¹` nonexpansiveness of a nonnegative row-stochastic kernel; and
* the exact zero-mass factorization, and hence contraction, supplied by a
  Doeblin splitting.

It uses explicit lists and Lean's kernel rational field.  It does not construct
the real stationary rows, prove a path minorization, define real entropy, or
claim the principal CSP-0028 theorem.
-/

namespace Scientific.Inference.FinitePacketRatPoissonDoeblin

open Scientific.Inference.FinitePacketListSumCore
open Scientific.Inference.FinitePacketRatCore
open Scientific.Inference.FinitePacketRatAbsCore
open Scientific.Inference.FinitePacketOccupationRatCore

universe u

def dot {S : Type u} (states : List S) (x y : S → Rat) : Rat :=
  sumList states (fun i => x i * y i)

def colStep {S : Type u} (states : List S)
    (M : S → S → Rat) (h : S → Rat) (i : S) : Rat :=
  sumList states (fun j => M i j * h j)

theorem sumList_mul_right {S : Type u} (states : List S)
    (f : S → Rat) (c : Rat) :
    sumList states (fun i => f i * c) = sumList states f * c := by
  induction states with
  | nil => simp [sumList, Rat.zero_mul]
  | cons a states ih =>
      simp only [sumList]
      rw [ih, Rat.add_mul]

theorem transition_pairing {S : Type u} (states : List S)
    (M : S → S → Rat) (v h : S → Rat) :
    dot states v (colStep states M h) =
      dot states (rowStep states M v) h := by
  calc
    dot states v (colStep states M h) =
        sumList states (fun i =>
          sumList states (fun j => v i * (M i j * h j))) := by
      unfold dot colStep
      apply sumList_congr
      intro i hi
      exact (sumList_mul_left states (v i) (fun j => M i j * h j)).symm
    _ = sumList states (fun j =>
          sumList states (fun i => v i * (M i j * h j))) :=
      finite_double_sum_commute states states
        (fun i j => v i * (M i j * h j))
    _ = sumList states (fun j =>
          sumList states (fun i => v i * M i j) * h j) := by
      apply sumList_congr
      intro j hj
      calc
        sumList states (fun i => v i * (M i j * h j)) =
            sumList states (fun i => (v i * M i j) * h j) := by
          apply sumList_congr
          intro i hi
          exact (Rat.mul_assoc _ _ _).symm
        _ = sumList states (fun i => v i * M i j) * h j :=
          sumList_mul_right states (fun i => v i * M i j) (h j)
    _ = dot states (rowStep states M v) h := rfl

/-- Exact finite Poisson pairing.  No inverse or stationary theorem is hidden:
the supplied column `h` is the certificate. -/
theorem poisson_pairing_identity {S : Type u} (states : List S)
    (M : S → S → Rat) (v h f : S → Rat)
    (hpoisson : ∀ i, i ∈ states → h i - colStep states M h i = f i) :
    dot states v f =
      dot states (fun j => v j - rowStep states M v j) h := by
  calc
    dot states v f =
        sumList states (fun i => v i * (h i - colStep states M h i)) := by
      unfold dot
      apply sumList_congr
      intro i hi
      exact congrArg (fun z => v i * z) (hpoisson i hi).symm
    _ = sumList states (fun i =>
          v i * h i - v i * colStep states M h i) := by
      apply sumList_congr
      intro i hi
      rw [Rat.sub_eq_add_neg, Rat.mul_add, Rat.sub_eq_add_neg]
      have hneg :
          v i * -(colStep states M h i) =
            -(v i * colStep states M h i) := by
        calc
          v i * -(colStep states M h i) =
              (-(colStep states M h i)) * v i := Rat.mul_comm _ _
          _ = -(colStep states M h i * v i) :=
            Rat.neg_mul _ _
          _ = -(v i * colStep states M h i) := by
            exact congrArg (fun z : Rat => -z)
              (Rat.mul_comm (colStep states M h i) (v i))
      rw [hneg]
    _ = dot states v h - dot states v (colStep states M h) := by
      unfold dot
      exact sumList_sub states
        (fun i => v i * h i)
        (fun i => v i * colStep states M h i)
    _ = dot states v h - dot states (rowStep states M v) h := by
      rw [transition_pairing]
    _ = sumList states (fun j =>
          v j * h j - rowStep states M v j * h j) := by
      unfold dot
      exact (sumList_sub states
        (fun j => v j * h j)
        (fun j => rowStep states M v j * h j)).symm
    _ = dot states (fun j => v j - rowStep states M v j) h := by
      unfold dot
      apply sumList_congr
      intro j hj
      change v j * h j - rowStep states M v j * h j =
        (v j - rowStep states M v j) * h j
      rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.add_mul, Rat.neg_mul]

theorem dot_sub_right {S : Type u} (states : List S)
    (x f g : S → Rat) :
    dot states x (fun i => f i - g i) =
      dot states x f - dot states x g := by
  unfold dot
  calc
    sumList states (fun i => x i * (f i - g i)) =
        sumList states (fun i => x i * f i - x i * g i) := by
      apply sumList_congr
      intro i hi
      rw [Rat.sub_eq_add_neg, Rat.mul_add, Rat.sub_eq_add_neg]
      have hneg : x i * -g i = -(x i * g i) := by
        calc
          x i * -g i = (-g i) * x i := Rat.mul_comm _ _
          _ = -(g i * x i) := Rat.neg_mul _ _
          _ = -(x i * g i) := by
            exact congrArg (fun z : Rat => -z) (Rat.mul_comm (g i) (x i))
      rw [hneg]
    _ = sumList states (fun i => x i * f i) -
        sumList states (fun i => x i * g i) :=
      sumList_sub states (fun i => x i * f i) (fun i => x i * g i)

/-- Exact scaled global harmonic--Poisson boundary interface.  The packet
identity and finite Cesàro boundary are explicit premises, so this theorem
contains no stationary-existence, inversion, limit, or division dependency. -/
theorem global_harmonic_poisson_boundary_scaled {S : Type u}
    (states : List S) (P : S → S → Rat)
    (xi mu b a h g : S → Rat) (H : Rat)
    (hpacket : dot states b a = dot states xi a)
    (hpoisson : ∀ i, i ∈ states →
      h i - colStep states P h i = g i - a i)
    (hboundary :
      H * dot states (fun i => b i - rowStep states P b i) h =
        dot states xi h - dot states mu h) :
    H * (dot states b g - dot states xi a) =
      dot states xi h - dot states mu h := by
  have hpair := poisson_pairing_identity states P b h
    (fun i => g i - a i) hpoisson
  have hreader :
      dot states b g - dot states xi a =
        dot states (fun i => b i - rowStep states P b i) h := by
    calc
      dot states b g - dot states xi a =
          dot states b g - dot states b a := by
        exact (congrArg (fun z : Rat => dot states b g - z) hpacket).symm
      _ = dot states b (fun i => g i - a i) :=
        (dot_sub_right states b g a).symm
      _ = dot states (fun i => b i - rowStep states P b i) h := hpair
  rw [hreader]
  exact hboundary

theorem rowStep_abs_pointwise {S : Type u} (states : List S)
    (M : S → S → Rat) (z : S → Rat)
    (hM : ∀ i j, 0 ≤ M i j) (j : S) :
    ratAbs (rowStep states M z j) ≤
      rowStep states M (fun i => ratAbs (z i)) j := by
  calc
    ratAbs (rowStep states M z j) ≤
        sumList states (fun i => ratAbs (z i * M i j)) := by
      exact sumList_abs_le states (fun i => z i * M i j)
    _ = sumList states (fun i => ratAbs (z i) * M i j) := by
      apply sumList_congr
      intro i hi
      exact ratAbs_mul_of_nonneg (z i) (M i j) (hM i j)
    _ = rowStep states M (fun i => ratAbs (z i)) j := rfl

/-- A nonnegative row-stochastic finite kernel is `L¹` nonexpansive on signed
rows. -/
theorem rowStep_l1_nonexpansive {S : Type u} (states : List S)
    (M : S → S → Rat) (z : S → Rat)
    (hM : ∀ i j, 0 ≤ M i j)
    (hrows : ∀ i, sumList states (M i) = 1) :
    sumList states (fun j => ratAbs (rowStep states M z j)) ≤
      sumList states (fun i => ratAbs (z i)) := by
  have hpoint :
      sumList states (fun j => ratAbs (rowStep states M z j)) ≤
        sumList states (fun j =>
          rowStep states M (fun i => ratAbs (z i)) j) := by
    apply sumList_mono
    intro j hj
    exact rowStep_abs_pointwise states M z hM j
  have hmass := rowStep_mass_identity states M (fun i => ratAbs (z i))
  have htotal :
      sumList states (fun j =>
          rowStep states M (fun i => ratAbs (z i)) j) =
        sumList states (fun i => ratAbs (z i)) := by
    calc
      sumList states (fun j =>
          rowStep states M (fun i => ratAbs (z i)) j) =
          sumList states (fun i =>
            ratAbs (z i) * sumList states (fun j => M i j)) := hmass
      _ = sumList states (fun i => ratAbs (z i)) := by
        apply sumList_congr
        intro i hi
        rw [hrows i, Rat.mul_one]
  rw [htotal] at hpoint
  exact hpoint

/-- Algebraic factorization behind a Doeblin splitting.  The zero-mass row
kills the common minorizing component exactly. -/
theorem doeblin_zero_mass_factor {S : Type u} (states : List S)
    (K R : S → S → Rat) (nu z : S → Rat) (alpha : Rat)
    (hsplit : ∀ i j,
      K i j = alpha * nu j + (1 - alpha) * R i j)
    (hzero : sumList states z = 0) :
    ∀ j, rowStep states K z j =
      (1 - alpha) * rowStep states R z j := by
  intro j
  calc
    rowStep states K z j =
        sumList states (fun i =>
          z i * (alpha * nu j + (1 - alpha) * R i j)) := by
      unfold rowStep
      apply sumList_congr
      intro i hi
      exact congrArg (fun t => z i * t) (hsplit i j)
    _ = sumList states (fun i =>
          z i * (alpha * nu j) + z i * ((1 - alpha) * R i j)) := by
      apply sumList_congr
      intro i hi
      exact Rat.mul_add _ _ _
    _ = sumList states (fun i => z i * (alpha * nu j)) +
          sumList states (fun i => z i * ((1 - alpha) * R i j)) :=
      sumList_add states
        (fun i => z i * (alpha * nu j))
        (fun i => z i * ((1 - alpha) * R i j))
    _ = sumList states z * (alpha * nu j) +
          (1 - alpha) * sumList states (fun i => z i * R i j) := by
      congr 1
      · exact sumList_mul_right states z (alpha * nu j)
      · calc
          sumList states (fun i => z i * ((1 - alpha) * R i j)) =
              sumList states (fun i => (1 - alpha) * (z i * R i j)) := by
            apply sumList_congr
            intro i hi
            calc
              z i * ((1 - alpha) * R i j) =
                  (z i * (1 - alpha)) * R i j :=
                (Rat.mul_assoc _ _ _).symm
              _ = ((1 - alpha) * z i) * R i j := by
                exact congrArg (fun t => t * R i j)
                  (Rat.mul_comm (z i) (1 - alpha))
              _ = (1 - alpha) * (z i * R i j) :=
                Rat.mul_assoc _ _ _
          _ = (1 - alpha) * sumList states (fun i => z i * R i j) :=
            sumList_mul_left states (1 - alpha)
              (fun i => z i * R i j)
    _ = (1 - alpha) * rowStep states R z j := by
      rw [hzero, Rat.zero_mul, Rat.zero_add]
      rfl

/-- `L¹` contraction supplied by an explicit Doeblin split. -/
theorem doeblin_l1_contraction {S : Type u} (states : List S)
    (K R : S → S → Rat) (nu z : S → Rat) (alpha : Rat)
    (hsplit : ∀ i j,
      K i j = alpha * nu j + (1 - alpha) * R i j)
    (hzero : sumList states z = 0)
    (hR : ∀ i j, 0 ≤ R i j)
    (hrowsR : ∀ i, sumList states (R i) = 1)
    (halpha : 0 ≤ 1 - alpha) :
    sumList states (fun j => ratAbs (rowStep states K z j)) ≤
      (1 - alpha) * sumList states (fun i => ratAbs (z i)) := by
  have hfactor := doeblin_zero_mass_factor
    states K R nu z alpha hsplit hzero
  have hnonexp := rowStep_l1_nonexpansive states R z hR hrowsR
  calc
    sumList states (fun j => ratAbs (rowStep states K z j)) =
        sumList states (fun j =>
          (1 - alpha) * ratAbs (rowStep states R z j)) := by
      apply sumList_congr
      intro j hj
      rw [hfactor j]
      have habs := ratAbs_mul_of_nonneg
        (rowStep states R z j) (1 - alpha) halpha
      calc
        ratAbs ((1 - alpha) * rowStep states R z j) =
            ratAbs (rowStep states R z j * (1 - alpha)) := by
          exact congrArg ratAbs (Rat.mul_comm _ _)
        _ = ratAbs (rowStep states R z j) * (1 - alpha) := habs
        _ = (1 - alpha) * ratAbs (rowStep states R z j) := Rat.mul_comm _ _
    _ = (1 - alpha) *
        sumList states (fun j => ratAbs (rowStep states R z j)) :=
      sumList_mul_left states (1 - alpha)
        (fun j => ratAbs (rowStep states R z j))
    _ ≤ (1 - alpha) * sumList states (fun i => ratAbs (z i)) := by
      have h := Rat.mul_le_mul_of_nonneg_left hnonexp halpha
      exact h

#print axioms Scientific.Inference.FinitePacketRatPoissonDoeblin.transition_pairing
#print axioms Scientific.Inference.FinitePacketRatPoissonDoeblin.poisson_pairing_identity
#print axioms Scientific.Inference.FinitePacketRatPoissonDoeblin.global_harmonic_poisson_boundary_scaled
#print axioms Scientific.Inference.FinitePacketRatPoissonDoeblin.rowStep_l1_nonexpansive
#print axioms Scientific.Inference.FinitePacketRatPoissonDoeblin.doeblin_zero_mass_factor
#print axioms Scientific.Inference.FinitePacketRatPoissonDoeblin.doeblin_l1_contraction

end Scientific.Inference.FinitePacketRatPoissonDoeblin
