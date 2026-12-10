import Init
import Scientific.Inference.FinitePacketBoundary
import Scientific.Inference.FinitePacketRatStationary
import Scientific.Inference.FiniteReachability

/-!
# Rational finite-matrix occupation and leakage instantiation

This module instantiates the previously kernel-verified abstract finite-packet
boundary identities on an explicit finite list and a concrete rational matrix.
The exit term is the actual row leak, not a freely chosen defect. It does not
claim existence of the infinite-horizon occupation solution or an `ℝ`
instantiation.
-/

namespace Scientific.Inference.FinitePacketRatOccupation

open Scientific.Inference.FinitePacketRatStationary
open Scientific.Inference.FinitePacketBoundary
open Scientific.Inference.FiniteReachability

def ratAdditiveLaw : AdditiveLaw Rat where
  add := Rat.add
  zero := 0
  assoc := Rat.add_assoc
  comm := Rat.add_comm
  zero_left := Rat.zero_add
  zero_right := Rat.add_zero
  right_cancel := by
    intro a b c h
    change a + b = c + b at h
    apply Rat.le_antisymm
    · apply (Rat.add_le_add_right (c := b)).mp
      have hab : a + b ≤ c + b := by rw [h]; exact Rat.le_refl
      exact hab
    · apply (Rat.add_le_add_right (c := b)).mp
      have hba : c + b ≤ a + b := by rw [← h]; exact Rat.le_refl
      exact hba

def ratNonnegativeAdditiveLaw : NonnegativeAdditiveLaw Rat where
  toAdditiveLaw := ratAdditiveLaw
  nonnegative := fun x => 0 ≤ x
  zero_nonnegative := Rat.le_refl
  add_nonnegative := by
    intro a b ha hb
    exact Rat.add_nonneg ha hb

def matrixStep {α : Type} (xs : List α) (Q : α → α → Rat)
    (y : α → Rat) : α → Rat := fun j => rowStep xs Q y j

def matrixLeak {α : Type} (xs : List α) (exit : α → Rat)
    (y : α → Rat) : Rat := sumRat xs (fun i => y i * exit i)

def totalMass {α : Type} (xs : List α) (y : α → Rat) : Rat := sumRat xs y

theorem matrixStep_add {α : Type} (xs : List α) (Q : α → α → Rat)
    (a b : α → Rat) (j : α) :
    matrixStep xs Q (addVector ratAdditiveLaw a b) j =
      ratAdditiveLaw.add (matrixStep xs Q a j) (matrixStep xs Q b j) := by
  change sumRat xs (fun i => (a i + b i) * Q i j) =
    sumRat xs (fun i => a i * Q i j) + sumRat xs (fun i => b i * Q i j)
  calc
    sumRat xs (fun i => (a i + b i) * Q i j) =
        sumRat xs (fun i => a i * Q i j + b i * Q i j) := by
      apply sumRat_congr
      intro i hi
      exact Rat.add_mul _ _ _
    _ = sumRat xs (fun i => a i * Q i j) + sumRat xs (fun i => b i * Q i j) :=
      sumRat_add xs (fun i => a i * Q i j) (fun i => b i * Q i j)

theorem totalMass_add {α : Type} (xs : List α) (a b : α → Rat) :
    totalMass xs (addVector ratAdditiveLaw a b) =
      ratAdditiveLaw.add (totalMass xs a) (totalMass xs b) := by
  exact sumRat_add xs a b

/-- The row leak is exactly the mass lost by the rational transient matrix.
This is derived from the matrix entries and the row conservation identity. -/
theorem matrix_mass_step_leak {α : Type} (xs : List α)
    (Q : α → α → Rat) (exit : α → Rat) (y : α → Rat)
    (hrows : ∀ i, sumRat xs (Q i) + exit i = 1) :
    ratAdditiveLaw.add (totalMass xs (matrixStep xs Q y))
      (matrixLeak xs exit y) = totalMass xs y := by
  calc
    ratAdditiveLaw.add (totalMass xs (matrixStep xs Q y))
        (matrixLeak xs exit y) =
      sumRat xs (fun i => y i * sumRat xs (Q i)) +
        sumRat xs (fun i => y i * exit i) := by
          change sumRat xs (fun j => rowStep xs Q y j) +
            sumRat xs (fun i => y i * exit i) = _
          rw [rowStep_total]
    _ = sumRat xs (fun i =>
        y i * sumRat xs (Q i) + y i * exit i) :=
      (sumRat_add xs (fun i => y i * sumRat xs (Q i))
        (fun i => y i * exit i)).symm
    _ = sumRat xs (fun i => y i * (sumRat xs (Q i) + exit i)) := by
      apply sumRat_congr
      intro i hi
      exact (Rat.mul_add _ _ _).symm
    _ = totalMass xs y := by
      apply sumRat_congr
      intro i hi
      rw [hrows i, Rat.mul_one]

/-- Finite-horizon occupation mass equals the accumulated mass of the actual
matrix exit flux. All terms are concrete rational matrix expressions. -/
theorem finite_horizon_matrix_occupation_equals_leak
    {α : Type} (xs : List α) (Q : α → α → Rat) (exit : α → Rat)
    (seed x : α → Rat)
    (hrows : ∀ i, sumRat xs (Q i) + exit i = 1)
    (hbalance : ∀ j, x j = seed j + matrixStep xs Q x j) :
    ∀ n, totalMass xs
        (FinitePacketBoundary.occupationPrefix ratAdditiveLaw
          (matrixStep xs Q) seed n) =
      FinitePacketBoundary.leakPrefix ratAdditiveLaw
        (matrixLeak xs exit) (matrixStep xs Q) x n := by
  apply FinitePacketBoundary.finite_horizon_occupation_equals_leak
    ratAdditiveLaw (totalMass xs) (matrixLeak xs exit) (matrixStep xs Q)
    seed x ?_ hbalance ?_ ?_
  · intro a b j
    exact matrixStep_add xs Q a b j
  · intro a b
    exact totalMass_add xs a b
  · intro y
    exact matrix_mass_step_leak xs Q exit y hrows

/-- The finite rational occupation prefix is coordinatewise nonnegative when
the seed and every matrix entry are nonnegative. -/
theorem rational_occupation_prefix_nonnegative
    {α : Type} (xs : List α) (Q : α → α → Rat) (seed : α → Rat)
    (hseed : ∀ i, 0 ≤ seed i) (hQ : ∀ i j, 0 ≤ Q i j) :
    ∀ n i, 0 ≤ FinitePacketBoundary.occupationPrefix ratAdditiveLaw
      (matrixStep xs Q) seed n i := by
  apply FinitePacketBoundary.occupationPrefix_nonnegative
    ratNonnegativeAdditiveLaw (matrixStep xs Q) seed hseed
  intro y hy i
  exact rowStep_nonneg xs Q y hy hQ i

/-- A nonnegative subinvariant row on a transient block with a positive-exit
path from every state must vanish. This is the finite-list rational form of
the obstruction used in the occupation and uniqueness arguments. -/
theorem rational_subinvariant_zero_of_paths_to_exit
    {α : Type} (xs : List α) (cover : ∀ i, i ∈ xs)
    (Q : α → α → Rat) (exit : α → Rat) (d : α → Rat)
    (hQ : ∀ i j, 0 ≤ Q i j) (hexit : ∀ i, 0 ≤ exit i)
    (hrows : ∀ i, sumRat xs (Q i) + exit i = 1)
    (hd : ∀ i, 0 ≤ d i)
    (hsub : ∀ j, d j ≤ rowStep xs Q d j)
    (hpath : ∀ i, ∃ j, FiniteReachability.Path (fun a b => 0 < Q a b) i j ∧ 0 < exit j) :
    ∀ i, d i = 0 := by
  have hmass := matrix_mass_step_leak xs Q exit d hrows
  have hstep_le : totalMass xs (matrixStep xs Q d) ≤ totalMass xs d := by
    calc
      totalMass xs (matrixStep xs Q d) ≤
          totalMass xs (matrixStep xs Q d) + matrixLeak xs exit d :=
            le_add_of_nonneg_right _ _
              (sumRat_nonneg xs (fun i => d i * exit i)
                (fun i hi => Rat.mul_nonneg (hd i) (hexit i)))
      _ = totalMass xs d := hmass
  have hstep_ge : totalMass xs d ≤ totalMass xs (matrixStep xs Q d) :=
    sumRat_le xs d (matrixStep xs Q d) (fun j hj => hsub j)
  have hmass_eq : totalMass xs (matrixStep xs Q d) = totalMass xs d :=
    Rat.le_antisymm hstep_le hstep_ge
  have hleak_zero : matrixLeak xs exit d = 0 := by
    have hcancel : totalMass xs d + matrixLeak xs exit d = totalMass xs d + 0 := by
      calc
        totalMass xs d + matrixLeak xs exit d =
            totalMass xs (matrixStep xs Q d) + matrixLeak xs exit d := by
              rw [hmass_eq]
        _ = totalMass xs d := hmass
        _ = totalMass xs d + 0 := (Rat.add_zero _).symm
    exact Rat.add_left_cancel (totalMass xs d) hcancel
  have hfixed : ∀ j, rowStep xs Q d j = d j := by
    intro j
    exact sumRat_gap_eq_zero xs (fun k => rowStep xs Q d k) d
      (fun k hk => hsub k) hmass_eq j (cover j)
  have hedge : ∀ i j, 0 < d i → 0 < Q i j → 0 < d j := by
    intro i j hi hij
    have hterm : d i * Q i j ≤ rowStep xs Q d j :=
      sumRat_member_le xs (fun k => d k * Q k j)
        (fun k hk => Rat.mul_nonneg (hd k) (hQ k j)) (cover i)
    have htermPos : 0 < d i * Q i j := Rat.mul_pos hi hij
    have htermLe : d i * Q i j ≤ d j := hfixed j ▸ hterm
    have hne : d j ≠ 0 := by
      intro hz
      rw [hz] at htermLe
      exact (Rat.not_le.mpr htermPos) htermLe
    exact Rat.lt_of_le_of_ne (hd j) (Ne.symm hne)
  have hpath_pos : ∀ {i j}, Path (fun a b => 0 < Q a b) i j →
      0 < d i → 0 < d j := by
    intro i j hp
    induction hp with
    | refl i => exact fun hi => hi
    | @cons a b c hab hbc ih => exact fun ha => ih (hedge a b ha hab)
  intro i
  by_cases hzero : d i = 0
  · exact hzero
  · have hi : 0 < d i := Rat.lt_of_le_of_ne (hd i) (Ne.symm hzero)
    obtain ⟨j, hp, hjexit⟩ := hpath i
    have hpositive : 0 < d j * exit j := Rat.mul_pos (hpath_pos hp hi) hjexit
    have hsingle : d j * exit j ≤ matrixLeak xs exit d :=
      sumRat_member_le xs (fun k => d k * exit k)
        (fun k hk => Rat.mul_nonneg (hd k) (hexit k)) (cover j)
    rw [hleak_zero] at hsingle
    exact False.elim ((Rat.not_le.mpr hpositive) hsingle)

/-- Any supplied rational solution of the transient occupation equation is
coordinatewise nonnegative. Existence of a solution is a separate finite
linear-algebra obligation. -/
theorem rational_occupation_solution_nonnegative
    {α : Type} (xs : List α) (cover : ∀ i, i ∈ xs)
    (Q : α → α → Rat) (exit seed x : α → Rat)
    (hQ : ∀ i j, 0 ≤ Q i j) (hexit : ∀ i, 0 ≤ exit i)
    (hrows : ∀ i, sumRat xs (Q i) + exit i = 1)
    (hseed : ∀ i, 0 ≤ seed i)
    (hbalance : ∀ j, x j = seed j + rowStep xs Q x j)
    (hpath : ∀ i, ∃ j, FiniteReachability.Path (fun a b => 0 < Q a b) i j ∧ 0 < exit j) :
    ∀ i, 0 ≤ x i := by
  let d : α → Rat := fun i => positivePart (-x i)
  have hd : ∀ i, 0 ≤ d i := fun i => positivePart_nonneg (-x i)
  have hstep_nonneg : ∀ j, 0 ≤ rowStep xs Q d j :=
    fun j => rowStep_nonneg xs Q d hd hQ j
  have hneg_step : ∀ j, -x j ≤ rowStep xs Q d j := by
    intro j
    have hstep_le : rowStep xs Q x j ≤ x j := by
      rw [hbalance j]
      exact le_add_of_nonneg_left _ _ (hseed j)
    have hneg_le : -x j ≤ -rowStep xs Q x j :=
      (Rat.neg_le_neg_iff).2 hstep_le
    have hdom : rowStep xs Q (fun i => -x i) j ≤ rowStep xs Q d j := by
      apply sumRat_le
      intro i hi
      exact Rat.mul_le_mul_of_nonneg_right
        (le_positivePart (-x i)) (hQ i j)
    have hnegEq : rowStep xs Q (fun i => -x i) j = -rowStep xs Q x j :=
      rowStep_neg xs Q x j
    exact Rat.le_trans hneg_le (hnegEq ▸ hdom)
  have hsub : ∀ j, d j ≤ rowStep xs Q d j := by
    intro j
    by_cases hj : 0 ≤ -x j
    · simpa [d, positivePart, hj] using hneg_step j
    · simpa [d, positivePart, hj] using hstep_nonneg j
  have hzero := rational_subinvariant_zero_of_paths_to_exit
    xs cover Q exit d hQ hexit hrows hd hsub hpath
  intro i
  have hle : -x i ≤ d i := le_positivePart (-x i)
  rw [hzero i] at hle
  exact (Rat.neg_le_neg_iff).mp (by simpa using hle)

/-- Uniqueness of a rational transient occupation solution follows from the
same positive-exit path obstruction. It does not construct the solution. -/
theorem rational_occupation_solution_unique
    {α : Type} (xs : List α) (cover : ∀ i, i ∈ xs)
    (Q : α → α → Rat) (exit seed x y : α → Rat)
    (hQ : ∀ i j, 0 ≤ Q i j) (hexit : ∀ i, 0 ≤ exit i)
    (hrows : ∀ i, sumRat xs (Q i) + exit i = 1)
    (hbalanceX : ∀ j, x j = seed j + rowStep xs Q x j)
    (hbalanceY : ∀ j, y j = seed j + rowStep xs Q y j)
    (hpath : ∀ i, ∃ j, FiniteReachability.Path (fun a b => 0 < Q a b) i j ∧ 0 < exit j) :
    x = y := by
  let z : α → Rat := fun i => x i + -y i
  have hfixedZ : ∀ j, rowStep xs Q z j = z j := by
    intro j
    have hcancelX : seed j + rowStep xs Q x j = seed j + (x j - seed j) := by
      calc
        seed j + rowStep xs Q x j = x j := (hbalanceX j).symm
        _ = seed j + (x j - seed j) := by
          calc
            x j = (x j - seed j) + seed j := (Rat.sub_add_cancel).symm
            _ = seed j + (x j - seed j) := Rat.add_comm _ _
    have hcancelY : seed j + rowStep xs Q y j = seed j + (y j - seed j) := by
      calc
        seed j + rowStep xs Q y j = y j := (hbalanceY j).symm
        _ = seed j + (y j - seed j) := by
          calc
            y j = (y j - seed j) + seed j := (Rat.sub_add_cancel).symm
            _ = seed j + (y j - seed j) := Rat.add_comm _ _
    have hx : rowStep xs Q x j = x j - seed j := Rat.add_left_cancel (seed j) hcancelX
    have hy : rowStep xs Q y j = y j - seed j := Rat.add_left_cancel (seed j) hcancelY
    calc
      rowStep xs Q z j = rowStep xs Q x j + -rowStep xs Q y j := by
        change sumRat xs (fun i => (x i + -y i) * Q i j) = _
        calc
          sumRat xs (fun i => (x i + -y i) * Q i j) =
              sumRat xs (fun i => x i * Q i j + -(y i * Q i j)) := by
            apply sumRat_congr
            intro i hi
            rw [Rat.add_mul, Rat.neg_mul]
          _ = sumRat xs (fun i => x i * Q i j) +
              -sumRat xs (fun i => y i * Q i j) := by
            rw [sumRat_add, sumRat_neg]
      _ = z j := by
        rw [hx, hy]
        dsimp [z]
        rw [Rat.sub_eq_add_neg, Rat.neg_sub]
        calc
          (x j + -seed j) + (seed j - y j) =
              (x j + -seed j) + (seed j + -y j) := by rw [Rat.sub_eq_add_neg]
          _ =
              x j + (-seed j + (seed j + -y j)) := Rat.add_assoc _ _ _
          _ = x j + ((-seed j + seed j) + -y j) := by
            exact congrArg (fun t => x j + t) (Rat.add_assoc _ _ _).symm
          _ = x j + (0 + -y j) := by
            exact congrArg (fun t => x j + (t + -y j)) (Rat.neg_add_cancel (seed j))
          _ = x j + -y j := by rw [Rat.zero_add]
  let u : α → Rat := fun i => positivePart (z i)
  let v : α → Rat := fun i => positivePart (-z i)
  have hu_nonneg : ∀ i, 0 ≤ u i := fun i => positivePart_nonneg (z i)
  have hv_nonneg : ∀ i, 0 ≤ v i := fun i => positivePart_nonneg (-z i)
  have hu_sub : ∀ j, u j ≤ rowStep xs Q u j := by
    intro j
    have hdom : z j ≤ rowStep xs Q u j := by
      calc
        z j = rowStep xs Q z j := (hfixedZ j).symm
        _ ≤ rowStep xs Q u j := rowStep_mono xs Q z u
          (fun i => le_positivePart (z i)) hQ j
    have hnonneg : 0 ≤ rowStep xs Q u j := rowStep_nonneg xs Q u hu_nonneg hQ j
    by_cases hj : 0 ≤ z j
    · simpa [u, positivePart, hj] using hdom
    · simpa [u, positivePart, hj] using hnonneg
  have hv_sub : ∀ j, v j ≤ rowStep xs Q v j := by
    intro j
    have hnegFixed : ∀ k, rowStep xs Q (fun i => -z i) k = -z k := by
      intro k
      rw [rowStep_neg, hfixedZ]
    have hdom : -z j ≤ rowStep xs Q v j := by
      calc
        -z j = rowStep xs Q (fun i => -z i) j := (hnegFixed j).symm
        _ ≤ rowStep xs Q v j := rowStep_mono xs Q (fun i => -z i) v
          (fun i => le_positivePart (-z i)) hQ j
    have hnonneg : 0 ≤ rowStep xs Q v j := rowStep_nonneg xs Q v hv_nonneg hQ j
    by_cases hj : 0 ≤ -z j
    · simpa [v, positivePart, hj] using hdom
    · simpa [v, positivePart, hj] using hnonneg
  have hu_zero := rational_subinvariant_zero_of_paths_to_exit
    xs cover Q exit u hQ hexit hrows hu_nonneg hu_sub hpath
  have hv_zero := rational_subinvariant_zero_of_paths_to_exit
    xs cover Q exit v hQ hexit hrows hv_nonneg hv_sub hpath
  funext i
  have hzi : z i = 0 := by
    have hpos : z i ≤ u i := le_positivePart (z i)
    have hneg : -z i ≤ v i := le_positivePart (-z i)
    rw [hu_zero i] at hpos
    rw [hv_zero i] at hneg
    have hnonneg : 0 ≤ z i := (Rat.neg_le_neg_iff).mp (by simpa using hneg)
    exact Rat.le_antisymm hpos hnonneg
  dsimp [z] at hzi
  have hEq : x i + -y i = y i + -y i := by
    rw [hzi, Rat.add_neg_cancel]
  exact Rat.add_right_cancel (-y i) hEq

end Scientific.Inference.FinitePacketRatOccupation

#print axioms Scientific.Inference.FinitePacketRatOccupation.matrix_mass_step_leak
#print axioms Scientific.Inference.FinitePacketRatOccupation.finite_horizon_matrix_occupation_equals_leak
#print axioms Scientific.Inference.FinitePacketRatOccupation.rational_occupation_prefix_nonnegative
#print axioms Scientific.Inference.FinitePacketRatOccupation.rational_subinvariant_zero_of_paths_to_exit
#print axioms Scientific.Inference.FinitePacketRatOccupation.rational_occupation_solution_nonnegative
#print axioms Scientific.Inference.FinitePacketRatOccupation.rational_occupation_solution_unique
