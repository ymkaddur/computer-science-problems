import Init
import Scientific.Inference.FinitePacketListSumCore
import Scientific.Inference.FinitePacketRatCore

namespace Scientific.Inference.FinitePacketRatAbsCore

open Scientific.Inference.FinitePacketListSumCore

universe u

def ratAbs (x : Rat) : Rat := if 0 ≤ x then x else -x

theorem rat_add_le_add_right {a b c : Rat} (h : a ≤ b) : a + c ≤ b + c := by
  exact (Rat.add_le_add_right (a := a) (b := b) (c := c)).2 h

theorem rat_add_le_add_left {a b c : Rat} (h : a ≤ b) : c + a ≤ c + b := by
  exact (Rat.add_le_add_left (a := a) (b := b) (c := c)).2 h

theorem ratAbs_nonneg (x : Rat) : 0 ≤ ratAbs x := by
  by_cases h : 0 ≤ x
  · simp [ratAbs, h]
  · have hneg : 0 ≤ -x := (Rat.nonneg_total x).resolve_left h
    simp [ratAbs, h, hneg]

theorem ratAbs_pos {x : Rat} (hx : x ≠ 0) : 0 < ratAbs x := by
  by_cases h : 0 ≤ x
  · have hp : 0 < x := (Rat.lt_iff_le_and_ne).2 ⟨h, Ne.symm hx⟩
    simpa [ratAbs, h] using hp
  · have hneg : 0 ≤ -x := (Rat.nonneg_total x).resolve_left h
    have hne : 0 ≠ -x := by
      intro he
      have h : 0 = x := by
        have h' := congrArg (fun y : Rat => -y) he
        simpa using h'
      exact hx h.symm
    have hp : 0 < -x := (Rat.lt_iff_le_and_ne).2 ⟨hneg, hne⟩
    simpa [ratAbs, h] using hp

theorem ratAbs_bounds (x : Rat) : x ≤ ratAbs x ∧ -x ≤ ratAbs x := by
  by_cases h : 0 ≤ x
  · unfold ratAbs
    rw [if_pos h]
    constructor
    · exact Rat.le_refl
    · have hle : -x ≤ x := (Rat.le_iff_sub_nonneg (-x) x).2 (by
          have hsum : 0 ≤ x + x := Rat.add_nonneg h h
          simpa [Rat.sub_eq_add_neg, Rat.add_assoc, Rat.add_comm, Rat.add_left_comm] using hsum)
      exact hle
  · have hneg : 0 ≤ -x := (Rat.nonneg_total x).resolve_left h
    unfold ratAbs
    rw [if_neg h]
    constructor
    · have hle : x ≤ -x := (Rat.le_iff_sub_nonneg x (-x)).2 (by
          have hsum : 0 ≤ -x + -x := Rat.add_nonneg hneg hneg
          simpa [Rat.sub_eq_add_neg, Rat.add_assoc, Rat.add_comm, Rat.add_left_comm] using hsum)
      exact hle
    · exact Rat.le_refl

theorem ratAbs_add_le (a b : Rat) : ratAbs (a + b) ≤ ratAbs a + ratAbs b := by
  have ha := ratAbs_bounds a
  have hb := ratAbs_bounds b
  by_cases h : 0 ≤ a + b
  · unfold ratAbs
    rw [if_pos h]
    exact by
      have h1 : a + b ≤ ratAbs a + b := rat_add_le_add_right ha.1
      have h2 : ratAbs a + b ≤ ratAbs a + ratAbs b := rat_add_le_add_left hb.1
      exact Rat.le_trans h1 h2
  · have hneg : 0 ≤ -(a + b) := (Rat.nonneg_total (a + b)).resolve_left h
    unfold ratAbs
    rw [if_neg h]
    have h1 : -a + -b ≤ ratAbs a + -b := rat_add_le_add_right ha.2
    have h2 : ratAbs a + -b ≤ ratAbs a + ratAbs b := rat_add_le_add_left hb.2
    have hsum : -(a + b) = -a + -b := Rat.neg_add
    have hle : -(a + b) ≤ ratAbs a + ratAbs b := by rw [hsum]; exact Rat.le_trans h1 h2
    exact hle

theorem ratAbs_mul_of_nonneg (a b : Rat) (hb : 0 ≤ b) :
    ratAbs (a * b) = ratAbs a * b := by
  by_cases ha : 0 ≤ a
  · have hab : 0 ≤ a * b := Rat.mul_nonneg ha hb
    unfold ratAbs
    rw [if_pos hab, if_pos ha]
  · have hnega : 0 ≤ -a := (Rat.nonneg_total a).resolve_left ha
    by_cases hb0 : b = 0
    · subst b
      simp [ratAbs]
    · have hbpos : 0 < b := (Rat.lt_iff_le_and_ne).2 ⟨hb, Ne.symm hb0⟩
      have hnega0 : 0 ≠ -a := by
        intro he
        have hzero : a = 0 := by
          have h' := congrArg (fun y : Rat => -y) he
          have h'' : 0 = a := by simpa using h'
          exact h''.symm
        exact ha (by rw [hzero]; exact Rat.le_refl)
      have hnegapos : 0 < -a := (Rat.lt_iff_le_and_ne).2 ⟨hnega, hnega0⟩
      have hprodpos : 0 < (-a) * b := Rat.mul_pos hnegapos hbpos
      have hnegprod : 0 < -(a * b) := by
        rw [← Rat.neg_mul]
        exact hprodpos
      have hnegprodParts := (Rat.lt_iff_le_and_ne).1 hnegprod
      have hnot : ¬ 0 ≤ a * b := by
        intro hnonneg
        have hle : a * b ≤ 0 := by
          rw [Rat.le_iff_sub_nonneg]
          rw [Rat.sub_eq_add_neg, Rat.zero_add]
          exact hnegprodParts.1
        have heq : a * b = 0 := Rat.le_antisymm hle hnonneg
        have hzero : 0 = -(a * b) := by rw [heq]; simp
        exact hnegprodParts.2 hzero
      unfold ratAbs
      rw [if_neg hnot, if_neg ha]
      exact (Rat.neg_mul a b).symm

theorem sumList_nonneg {α : Type u} (xs : List α) (f : α → Rat)
    (hf : ∀ i, i ∈ xs → 0 ≤ f i) : 0 ≤ sumList xs f := by
  induction xs with
  | nil => exact Rat.le_refl
  | cons a xs ih =>
      apply Rat.add_nonneg
      · exact hf a (by simp)
      · apply ih
        intro i hi
        exact hf i (by simp [hi])

theorem rat_le_add_right (a b : Rat) (hb : 0 ≤ b) : a ≤ a + b := by
  have h : 0 + a ≤ b + a := rat_add_le_add_right hb
  rw [Rat.zero_add, Rat.add_comm b a] at h
  exact h

theorem rat_le_add_left (a b : Rat) (ha : 0 ≤ a) : b ≤ a + b := by
  rw [Rat.add_comm]
  exact rat_le_add_right b a ha

theorem sumList_single_le {α : Type u} (xs : List α) (f : α → Rat)
    {a : α} (ha : a ∈ xs) (hf : ∀ i, i ∈ xs → 0 ≤ f i) :
    f a ≤ sumList xs f := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
      rcases List.mem_cons.mp ha with h | h
      · subst b
        exact rat_le_add_right (f a) (sumList xs f)
          (sumList_nonneg xs f (fun i hi => hf i (by simp [hi])))
      · have hle := ih h (fun i hi => hf i (by simp [hi]))
        exact Rat.le_trans hle (rat_le_add_left (f b) (sumList xs f) (hf b (by simp)))

theorem sumList_mul_left {α : Type u} (xs : List α) (c : Rat) (f : α → Rat) :
    sumList xs (fun i => c * f i) = c * sumList xs f := by
  induction xs with
  | nil => simp [sumList, Rat.mul_zero]
  | cons a xs ih =>
      simp only [sumList]
      rw [ih, Rat.mul_add]

theorem sumList_abs_le {α : Type u} (xs : List α) (f : α → Rat) :
    ratAbs (sumList xs f) ≤ sumList xs (fun i => ratAbs (f i)) := by
  induction xs with
  | nil => simp [sumList, ratAbs]
  | cons a xs ih =>
      change ratAbs (f a + sumList xs f) ≤ ratAbs (f a) + sumList xs (fun i => ratAbs (f i))
      exact Rat.le_trans (ratAbs_add_le (f a) (sumList xs f))
        (rat_add_le_add_left ih)

#print axioms Scientific.Inference.FinitePacketRatAbsCore.ratAbs_add_le
#print axioms Scientific.Inference.FinitePacketRatAbsCore.ratAbs_nonneg
#print axioms Scientific.Inference.FinitePacketRatAbsCore.ratAbs_pos
#print axioms Scientific.Inference.FinitePacketRatAbsCore.ratAbs_bounds
#print axioms Scientific.Inference.FinitePacketRatAbsCore.ratAbs_mul_of_nonneg
#print axioms Scientific.Inference.FinitePacketRatAbsCore.sumList_nonneg
#print axioms Scientific.Inference.FinitePacketRatAbsCore.sumList_single_le
#print axioms Scientific.Inference.FinitePacketRatAbsCore.sumList_mul_left
#print axioms Scientific.Inference.FinitePacketRatAbsCore.sumList_abs_le

end Scientific.Inference.FinitePacketRatAbsCore
