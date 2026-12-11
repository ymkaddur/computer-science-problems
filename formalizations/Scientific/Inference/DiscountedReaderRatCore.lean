import Scientific.Inference.FinitePacketRatPoissonDoeblin

/-!
A finite rational algebraic fragment of PAP-0039. The discounted kernel
is supplied as M; the column equation v-Mv=f and both occupation
equations with a common injection c are explicit premises.
No global optimization, real extension, rank, Abel limit, or entropy
theorem is asserted here.
-/
namespace Scientific.Inference.DiscountedReaderRatCore

open Scientific.Inference.FinitePacketListSumCore
open Scientific.Inference.FinitePacketRatCore
open Scientific.Inference.FinitePacketRatAbsCore
open Scientific.Inference.FinitePacketOccupationRatCore
open Scientific.Inference.FinitePacketRatPoissonDoeblin

universe u

theorem dot_sub_left {S : Type u} (states : List S)
    (x y v : S → Rat) :
    dot states (fun i => x i - y i) v =
      dot states x v - dot states y v := by
  unfold dot
  calc
    sumList states (fun i => (x i - y i) * v i) =
        sumList states (fun i => x i * v i - y i * v i) := by
      apply sumList_congr
      intro i hi
      rw [Rat.sub_eq_add_neg, Rat.add_mul, Rat.neg_mul, Rat.sub_eq_add_neg]
    _ = sumList states (fun i => x i * v i) -
          sumList states (fun i => y i * v i) :=
      sumList_sub states (fun i => x i * v i) (fun i => y i * v i)

/-- The scaled exact performance difference, with no division by 1-gamma. -/
theorem discounted_performance_difference {S : Type u} (states : List S)
    (M M' : S → S → Rat) (d d' c v f : S → Rat)
    (hv : ∀ i, i ∈ states → v i - colStep states M v i = f i)
    (hd : ∀ i, i ∈ states → d i - rowStep states M d i = c i)
    (hd' : ∀ i, i ∈ states → d' i - rowStep states M' d' i = c i) :
    dot states d' f - dot states d f =
      dot states (fun j => rowStep states M' d' j - rowStep states M d' j) v := by
  rw [poisson_pairing_identity states M d' v f hv,
      poisson_pairing_identity states M d v f hv, ← dot_sub_left]
  unfold dot
  apply sumList_congr
  intro j hj
  apply congrArg (fun z : Rat => z * v j)
  rw [hd j hj, ← hd' j hj]
  simp [Rat.sub_eq_add_neg, Rat.neg_add, Rat.add_assoc, Rat.add_comm, Rat.add_left_comm]

theorem rowStep_affine {S : Type u} (states : List S)
    (M D : S → S → Rat) (d : S → Rat) (t : Rat) (j : S) :
    rowStep states (fun i k => M i k + t * D i k) d j =
      rowStep states M d j + t * rowStep states D d j := by
  unfold rowStep
  calc
    sumList states (fun i => d i * (M i j + t * D i j)) =
        sumList states (fun i => d i * M i j + t * (d i * D i j)) := by
      apply sumList_congr
      intro i hi
      rw [Rat.mul_add, ← Rat.mul_assoc (d i) t, Rat.mul_comm (d i) t,
        Rat.mul_assoc t (d i)]
    _ = sumList states (fun i => d i * M i j) +
          sumList states (fun i => t * (d i * D i j)) :=
      sumList_add states _ _
    _ = sumList states (fun i => d i * M i j) +
          t * sumList states (fun i => d i * D i j) := by
      rw [sumList_mul_left]

/-- A null row perturbation preserves the entire occupation equation. -/
theorem exact_occupation_pivot {S : Type u} (states : List S)
    (M D : S → S → Rat) (d c : S → Rat) (t : Rat)
    (hd : ∀ j, j ∈ states → d j - rowStep states M d j = c j)
    (hnull : ∀ j, j ∈ states → rowStep states D d j = 0) :
    ∀ j, j ∈ states →
      d j - rowStep states (fun i k => M i k + t * D i k) d j = c j := by
  intro j hj
  rw [rowStep_affine, hnull j hj, Rat.mul_zero, Rat.add_zero]
  exact hd j hj

#print axioms discounted_performance_difference
#print axioms exact_occupation_pivot

end Scientific.Inference.DiscountedReaderRatCore
