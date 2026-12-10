import Init
import Scientific.Inference.FinitePacketListSumCore
import Scientific.Inference.FiniteReachability

/-!
# Init-only rational stationary-row core

This module deliberately uses Lean's kernel-provided `Rat` arithmetic and
explicit finite lists. It avoids Mathlib's ordered-field and `Finset` import
graphs, which exceed the current bounded interpreter budget. It is an exact
rational theorem, not an `ℝ` instantiation.
-/

namespace Scientific.Inference.FinitePacketRatStationary

open Scientific.Inference.FinitePacketListSumCore
open Scientific.Inference.FiniteReachability

instance : ListAddCommMonoid Rat where
  add_assoc := Rat.add_assoc
  zero_add := Rat.zero_add
  add_zero := Rat.add_zero
  add_comm := Rat.add_comm

def sumRat {α : Type} (xs : List α) (f : α → Rat) : Rat := sumList xs f

theorem sumRat_congr {α : Type} (xs : List α) (f g : α → Rat)
    (h : ∀ a, a ∈ xs → f a = g a) : sumRat xs f = sumRat xs g := by
  induction xs with
  | nil => simp [sumRat, sumList]
  | cons a xs ih =>
      simp only [sumRat, sumList, List.mem_cons] at *
      rw [h a (Or.inl rfl), ih (fun b hb => h b (Or.inr hb))]

theorem sumRat_nonneg {α : Type} (xs : List α) (f : α → Rat)
    (hf : ∀ a, a ∈ xs → 0 ≤ f a) : 0 ≤ sumRat xs f := by
  induction xs with
  | nil => simp [sumRat, sumList]
  | cons a xs ih =>
      simp only [sumRat, sumList, List.mem_cons] at *
      exact Rat.add_nonneg (hf a (Or.inl rfl)) (ih (fun b hb => hf b (Or.inr hb)))

theorem sumRat_le {α : Type} (xs : List α) (f g : α → Rat)
    (hfg : ∀ a, a ∈ xs → f a ≤ g a) : sumRat xs f ≤ sumRat xs g := by
  induction xs with
  | nil => simp [sumRat, sumList]
  | cons a xs ih =>
      simp only [sumRat, sumList, List.mem_cons] at *
      calc
        f a + sumList xs f ≤ g a + sumList xs f :=
          (Rat.add_le_add_right (c := sumList xs f)).2 (hfg a (Or.inl rfl))
        _ ≤ g a + sumList xs g :=
          (Rat.add_le_add_left (c := g a)).2 (ih (fun b hb => hfg b (Or.inr hb)))

theorem le_add_of_nonneg_right (a b : Rat) (hb : 0 ≤ b) : a ≤ a + b := by
  have h := (Rat.add_le_add_left (a := 0) (b := b) (c := a)).2 hb
  simpa [Rat.add_zero] using h

theorem le_add_of_nonneg_left (a b : Rat) (ha : 0 ≤ a) : b ≤ a + b := by
  have h := (Rat.add_le_add_left (a := 0) (b := a) (c := b)).2 ha
  simpa [Rat.add_zero, Rat.add_comm] using h

theorem sumRat_member_le {α : Type} (xs : List α) (f : α → Rat)
    (hf : ∀ a, a ∈ xs → 0 ≤ f a) {a : α} (ha : a ∈ xs) :
    f a ≤ sumRat xs f := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
      simp only [sumRat, sumList, List.mem_cons] at *
      rcases ha with rfl | ha
      · exact le_add_of_nonneg_right _ _ (sumRat_nonneg xs f
          (fun c hc => hf c (Or.inr hc)))
      · exact Rat.le_trans (ih (fun c hc => hf c (Or.inr hc)) ha)
          (le_add_of_nonneg_left _ _ (hf b (Or.inl rfl)))

theorem sumRat_neg {α : Type} (xs : List α) (f : α → Rat) :
    sumRat xs (fun a => -f a) = -sumRat xs f := by
  induction xs with
  | nil => simp [sumRat, sumList, Rat.neg_zero]
  | cons a xs ih =>
      simp only [sumRat, sumList] at *
      rw [ih, Rat.neg_add]

theorem sumRat_add {α : Type} (xs : List α) (f g : α → Rat) :
    sumRat xs (fun a => f a + g a) = sumRat xs f + sumRat xs g :=
  sumList_add xs f g

theorem sumRat_mul_right {α : Type} (xs : List α) (f : α → Rat) (c : Rat) :
    sumRat xs (fun a => f a * c) = sumRat xs f * c := by
  induction xs with
  | nil => simp [sumRat, sumList, Rat.zero_mul]
  | cons a xs ih =>
      simp only [sumRat, sumList] at *
      rw [Rat.add_mul, ih]

theorem sumRat_mul_left {α : Type} (xs : List α) (f : α → Rat) (c : Rat) :
    sumRat xs (fun a => c * f a) = c * sumRat xs f := by
  induction xs with
  | nil => simp [sumRat, sumList, Rat.mul_zero]
  | cons a xs ih =>
      simp only [sumRat, sumList] at *
      rw [Rat.mul_add, ih]

theorem sumRat_double_commute {α β : Type} (xs : List α) (ys : List β)
    (f : α → β → Rat) :
    sumRat ys (fun b => sumRat xs (fun a => f a b)) =
      sumRat xs (fun a => sumRat ys (fun b => f a b)) := by
  exact (finite_double_sum_commute xs ys f).symm

def rowStep {α : Type} (xs : List α) (M : α → α → Rat)
    (x : α → Rat) (j : α) : Rat :=
  sumRat xs (fun i => x i * M i j)

theorem rowStep_total {α : Type} (xs : List α) (M : α → α → Rat)
    (x : α → Rat) :
    sumRat xs (fun j => rowStep xs M x j) =
      sumRat xs (fun i => x i * sumRat xs (M i)) := by
  calc
    sumRat xs (fun j => rowStep xs M x j) =
        sumRat xs (fun i => sumRat xs (fun j => x i * M i j)) := by
      exact sumRat_double_commute xs xs (fun i j => x i * M i j)
    _ = sumRat xs (fun i => x i * sumRat xs (M i)) := by
      apply sumRat_congr
      intro i hi
      exact sumRat_mul_left xs (M i) (x i)

theorem rowStep_mass {α : Type} (xs : List α) (M : α → α → Rat)
    (x : α → Rat) (hrows : ∀ i, sumRat xs (M i) = 1) :
    sumRat xs (fun j => rowStep xs M x j) = sumRat xs x := by
  calc
    sumRat xs (fun j => rowStep xs M x j) =
        sumRat xs (fun i => x i * sumRat xs (M i)) :=
      rowStep_total xs M x
    _ = sumRat xs x := by
      apply sumRat_congr
      intro i hi
      rw [hrows i, Rat.mul_one]

theorem rowStep_nonneg {α : Type} (xs : List α) (M : α → α → Rat)
    (x : α → Rat) (hx : ∀ i, 0 ≤ x i) (hM : ∀ i j, 0 ≤ M i j)
    (j : α) : 0 ≤ rowStep xs M x j := by
  apply sumRat_nonneg
  intro i hi
  exact Rat.mul_nonneg (hx i) (hM i j)

theorem rowStep_mono {α : Type} (xs : List α) (M : α → α → Rat)
    (x y : α → Rat) (hxy : ∀ i, x i ≤ y i)
    (hM : ∀ i j, 0 ≤ M i j) (j : α) :
    rowStep xs M x j ≤ rowStep xs M y j := by
  apply sumRat_le
  intro i hi
  exact Rat.mul_le_mul_of_nonneg_right (hxy i) (hM i j)

theorem rowStep_neg {α : Type} (xs : List α) (M : α → α → Rat)
    (z : α → Rat) (j : α) :
    rowStep xs M (fun i => -z i) j = -rowStep xs M z j := by
  calc
    rowStep xs M (fun i => -z i) j =
        sumRat xs (fun i => -(z i * M i j)) := by
      apply sumRat_congr
      intro i hi
      exact Rat.neg_mul _ _
    _ = -rowStep xs M z j := sumRat_neg xs (fun i => z i * M i j)

def positivePart (x : Rat) : Rat := if 0 ≤ x then x else 0

theorem positivePart_nonneg (x : Rat) : 0 ≤ positivePart x := by
  unfold positivePart
  split
  · assumption
  · exact Rat.le_refl

theorem le_positivePart (x : Rat) : x ≤ positivePart x := by
  unfold positivePart
  split
  · exact Rat.le_refl
  · exact Rat.le_of_lt (Rat.not_le.mp ‹¬ 0 ≤ x›)

theorem sumRat_gap_eq_zero {α : Type} (xs : List α) (f g : α → Rat)
    (hfg : ∀ a, a ∈ xs → g a ≤ f a)
    (hmass : sumRat xs f = sumRat xs g) :
    ∀ a, a ∈ xs → f a = g a := by
  let gap : α → Rat := fun a => f a + -g a
  have hgap : ∀ a, a ∈ xs → 0 ≤ gap a := by
    intro a ha
    have h := (Rat.add_le_add_right (c := -g a)).2 (hfg a ha)
    simpa [gap, Rat.add_neg_cancel] using h
  have hsum : sumRat xs gap = 0 := by
    dsimp [gap]
    rw [sumRat_add, sumRat_neg, hmass]
    exact Rat.add_neg_cancel _
  intro a ha
  have hsingle := sumRat_member_le xs gap hgap ha
  rw [hsum] at hsingle
  have hz : gap a = 0 := Rat.le_antisymm hsingle (hgap a ha)
  dsimp [gap] at hz
  have hcalc : f a + -g a + g a = 0 + g a := congrArg (fun t => t + g a) hz
  calc
    f a = (f a + -g a) + g a := by
      calc
        f a = f a + 0 := (Rat.add_zero _).symm
        _ = f a + (-g a + g a) :=
          congrArg (fun t => f a + t) (Rat.neg_add_cancel _).symm
        _ = (f a + -g a) + g a := (Rat.add_assoc _ _ _).symm
    _ = 0 + g a := hcalc
    _ = g a := Rat.zero_add _

/-- Positive-part construction of a nonnegative nonzero fixed row over the
kernel-provided rational ordered field. No absolute-value operation or
Mathlib import is used. The finite carrier is an explicit covering list. -/
theorem exists_nonnegative_nonzero_fixed_row
    {α : Type} (xs : List α) (cover : ∀ i, i ∈ xs)
    (M : α → α → Rat) (z : α → Rat)
    (hM : ∀ i j, 0 ≤ M i j)
    (hrows : ∀ i, sumRat xs (M i) = 1)
    (hfixed : ∀ j, rowStep xs M z j = z j)
    (hne : z ≠ (fun _ => (0 : Rat))) :
    ∃ u : α → Rat, (∀ i, 0 ≤ u i) ∧ u ≠ (fun _ => (0 : Rat)) ∧
      ∀ j, rowStep xs M u j = u j := by
  let u : α → Rat := fun i => positivePart (z i)
  have hu_nonneg : ∀ i, 0 ≤ u i := fun i => positivePart_nonneg (z i)
  have hzu : ∀ i, z i ≤ u i := fun i => le_positivePart (z i)
  have hsub : ∀ j, u j ≤ rowStep xs M u j := by
    intro j
    have hdom : z j ≤ rowStep xs M u j := by
      calc
        z j = rowStep xs M z j := (hfixed j).symm
        _ ≤ rowStep xs M u j := rowStep_mono xs M z u hzu hM j
    have hnonneg : 0 ≤ rowStep xs M u j := rowStep_nonneg xs M u hu_nonneg hM j
    by_cases hj : 0 ≤ z j
    · simpa [u, positivePart, hj] using hdom
    · simpa [u, positivePart, hj] using hnonneg
  have hmass := rowStep_mass xs M u hrows
  have hfixed_u : ∀ j, rowStep xs M u j = u j := by
    intro j
    exact sumRat_gap_eq_zero xs (fun j => rowStep xs M u j) u
      (fun a ha => hsub a) hmass j (cover j)
  by_cases hu_ne : u ≠ (fun _ => (0 : Rat))
  · exact ⟨u, hu_nonneg, hu_ne, hfixed_u⟩
  · have hu_zero : ∀ i, u i = 0 := by
      intro i
      have hu_eq : u = (fun _ => (0 : Rat)) := Classical.not_not.mp hu_ne
      exact congrFun hu_eq i
    let v : α → Rat := fun i => -z i
    have hz_nonpos : ∀ i, z i ≤ 0 := by
      intro i
      rcases (Rat.le_total (a := z i) (b := (0 : Rat))) with h | h
      · exact h
      · have hu : u i = z i := by simp [u, positivePart, h]
        rw [hu_zero i] at hu
        have hz : z i = 0 := hu.symm
        simp [hz]
    have hv_nonneg : ∀ i, 0 ≤ v i := by
      intro i
      have h := Rat.neg_le_neg (hz_nonpos i)
      simpa using h
    have hv_ne : v ≠ (fun _ => (0 : Rat)) := by
      intro hv
      apply hne
      funext i
      have hi := congrFun hv i
      have : -z i = 0 := hi
      have hzero : z i = 0 := by
        have := congrArg (fun t : Rat => -t) this
        simpa using this
      exact hzero
    have hneg : ∀ j, rowStep xs M v j = v j := by
      intro j
      change rowStep xs M (fun i => -z i) j = -z j
      rw [rowStep_neg, hfixed j]
    exact ⟨v, hv_nonneg, hv_ne, hneg⟩

/-- Positive-path propagation and normalization of the rational fixed row.
The irreducibility premise is the directed positive-entry path relation on
the same finite carrier list. -/
theorem exists_positive_normalized_stationary_row
    {α : Type} (xs : List α) (cover : ∀ i, i ∈ xs)
    (M : α → α → Rat) (z : α → Rat)
    (hM : ∀ i j, 0 ≤ M i j)
    (hrows : ∀ i, sumRat xs (M i) = 1)
    (hfixed_z : ∀ j, rowStep xs M z j = z j)
    (hne_z : z ≠ (fun _ => (0 : Rat)))
    (hirr : ∀ i j, Path (fun a b => 0 < M a b) i j) :
    ∃ sigma : α → Rat,
      (∀ i, 0 < sigma i) ∧
      sumRat xs sigma = 1 ∧
      ∀ j, rowStep xs M sigma j = sigma j := by
  classical
  obtain ⟨u, hu_nonneg, hu_ne, hfixed⟩ :=
    exists_nonnegative_nonzero_fixed_row xs cover M z hM hrows hfixed_z hne_z
  have hroot : ∃ root, u root ≠ 0 := by
    by_cases h : ∃ root, u root ≠ 0
    · exact h
    · have hzero : ∀ i, u i = 0 := by
        intro i
        exact Classical.not_not.mp (fun hi => h ⟨i, hi⟩)
      exact False.elim (hu_ne (funext hzero))
  obtain ⟨root, hroot_ne⟩ := hroot
  have hroot_pos : 0 < u root :=
    Rat.lt_of_le_of_ne (hu_nonneg root) (Ne.symm hroot_ne)
  have hedge : ∀ i j, 0 < u i → 0 < M i j → 0 < u j := by
    intro i j hi hij
    have hterm : u i * M i j ≤ rowStep xs M u j := by
      exact sumRat_member_le xs (fun k => u k * M k j)
        (fun k hk => Rat.mul_nonneg (hu_nonneg k) (hM k j)) (cover i)
    have hterm_pos : 0 < u i * M i j := Rat.mul_pos hi hij
    have hne : u j ≠ 0 := by
      intro hz
      apply (Rat.not_le.mpr hterm_pos)
      simpa [hfixed j, hz] using hterm
    exact Rat.lt_of_le_of_ne (hu_nonneg j) (Ne.symm hne)
  have hpath : ∀ {i j}, Path (fun a b => 0 < M a b) i j →
      0 < u i → 0 < u j := by
    intro i j hp
    induction hp with
    | refl => intro hi; exact hi
    | @cons i k j hik hkj ih =>
        intro hi
        exact ih (hedge i k hi hik)
  have hpositive : ∀ i, 0 < u i := by
    intro i
    exact hpath (hirr root i) hroot_pos
  let mass : Rat := sumRat xs u
  have hroot_le : u root ≤ mass :=
    sumRat_member_le xs u (fun i hi => hu_nonneg i) (cover root)
  have hmass_nonneg : 0 ≤ mass := sumRat_nonneg xs u (fun i hi => hu_nonneg i)
  have hmass_ne : mass ≠ 0 := by
    intro hz
    apply (Rat.not_le.mpr hroot_pos)
    simpa [mass, hz] using hroot_le
  have hmass_pos : 0 < mass := Rat.lt_of_le_of_ne hmass_nonneg (Ne.symm hmass_ne)
  let sigma : α → Rat := fun i => u i * mass⁻¹
  have hsum : sumRat xs sigma = 1 := by
    calc
      sumRat xs sigma = mass * mass⁻¹ := by
        dsimp [sigma, mass]
        exact sumRat_mul_right xs u mass⁻¹
      _ = 1 := Rat.mul_inv_cancel mass hmass_ne
  have hstat : ∀ j, rowStep xs M sigma j = sigma j := by
    intro j
    change sumRat xs (fun i => (u i * mass⁻¹) * M i j) = u j * mass⁻¹
    calc
      sumRat xs (fun i => (u i * mass⁻¹) * M i j) =
          sumRat xs (fun i => (u i * M i j) * mass⁻¹) := by
        apply sumRat_congr
        intro i hi
        calc
          (u i * mass⁻¹) * M i j = u i * (mass⁻¹ * M i j) := Rat.mul_assoc _ _ _
          _ = u i * (M i j * mass⁻¹) :=
            congrArg (fun t => u i * t) (Rat.mul_comm (mass⁻¹) (M i j))
          _ = (u i * M i j) * mass⁻¹ := (Rat.mul_assoc _ _ _).symm
      _ = rowStep xs M u j * mass⁻¹ := sumRat_mul_right xs
        (fun i => u i * M i j) mass⁻¹
      _ = u j * mass⁻¹ := by rw [hfixed j]
  refine ⟨sigma, ?_, hsum, hstat⟩
  intro i
  exact Rat.mul_pos (hpositive i) (Rat.inv_pos.mpr hmass_pos)

end Scientific.Inference.FinitePacketRatStationary

#print axioms Scientific.Inference.FinitePacketRatStationary.exists_nonnegative_nonzero_fixed_row
#print axioms Scientific.Inference.FinitePacketRatStationary.exists_positive_normalized_stationary_row
