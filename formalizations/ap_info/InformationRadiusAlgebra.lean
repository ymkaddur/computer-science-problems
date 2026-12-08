import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Algebraic certificate of the weighted ratio-constrained projection.
The ordered-field formulation separates the transcendental logarithm
from the exact first-order optimality inequality. -/
namespace InformationRadiusAlgebra
open Finset
open scoped BigOperators
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

noncomputable def candidate {ι : Type*} [DecidableEq ι]
    (p r : ι→K) (h : ι) (τ : K) (i : ι) : K :=
  if i=h then 1/τ else max (r i) (p i*τ)/τ

theorem candidate_positive {ι : Type*} [DecidableEq ι]
    (p r : ι→K) (h : ι) {τ : K} (ht : 0<τ) (hp : ∀ i,0<p i) :
    ∀ i, 0<candidate p r h τ i := by
  intro i
  unfold candidate
  split
  · exact div_pos zero_lt_one ht
  · exact div_pos (lt_of_lt_of_le (mul_pos (hp i) ht) (le_max_right _ _)) ht

theorem candidate_ratio {ι : Type*} [DecidableEq ι]
    (p r : ι→K) (h : ι) {τ : K} (ht : 0<τ) :
    ∀ i≠h, r i*candidate p r h τ h≤candidate p r h τ i := by
  intro i hi
  simp only [candidate,hi,↓reduceIte]
  rw [mul_one_div]
  exact div_le_div_of_nonneg_right (le_max_left _ _) ht.le

theorem max_decompose (a b : K) : max a b=b+max 0 (a-b) := by
  rcases le_total a b with h | h
  · rw [max_eq_right h,max_eq_left (sub_nonpos.mpr h),add_zero]
  · rw [max_eq_left h,max_eq_right (sub_nonneg.mpr h)]
    ring

theorem candidate_sum {ι : Type*} [Fintype ι] [DecidableEq ι]
    (p r : ι→K) (h : ι) {τ : K} (ht : 0<τ)
    (hp : ∑ i,p i=1)
    (hroot : p h*τ=1+∑ i∈univ.erase h,max 0 (r i-p i*τ)) :
    ∑ i,candidate p r h τ i=1 := by
  have he : ∑ i∈univ.erase h,p i=1-p h := by
    have hh := Finset.sum_erase_add (s:=univ) p (Finset.mem_univ h)
    linarith
  have hterm : ∀ i∈(univ.erase h : Finset ι),
      candidate p r h τ i=p i+max 0 (r i-p i*τ)/τ := by
    intro i hi
    have hn := (mem_erase.mp hi).1
    rw [candidate,if_neg hn,max_decompose,add_div]
    rw [mul_div_cancel_right₀ _ ht.ne']
  have hc := Finset.sum_erase_add (s:=univ) (candidate p r h τ) (Finset.mem_univ h)
  have hdiv : (∑ i∈univ.erase h, max 0 (r i-p i*τ)/τ) =
      (∑ i∈univ.erase h, max 0 (r i-p i*τ))/τ := by
    simp only [div_eq_mul_inv, Finset.sum_mul]
  rw [Finset.sum_congr rfl hterm,Finset.sum_add_distrib,he,hdiv] at hc
  simp only [candidate,↓reduceIte] at hc
  have hroot' := congrArg (fun x : K => x/τ) hroot
  rw [mul_div_cancel_right₀ _ ht.ne',add_div] at hroot'
  unfold candidate
  linarith


theorem ratio_projection_stationary {ι : Type*} [Fintype ι] [DecidableEq ι]
    (p r q : ι→K) (h : ι) {τ : K} (ht : 0<τ)
    (hp : ∀ i,0<p i) (hs : ∑ i,p i=1)
    (hroot : p h*τ=1+∑ i∈univ.erase h,max 0 (r i-p i*τ))
    (_hq : ∀ i,0<q i) (hqs : ∑ i,q i=1)
    (hfeas : ∀ i≠h,r i*q h≤q i) :
    (∑ i, (p i / candidate p r h τ i) * (q i - candidate p r h τ i)) ≤ 0 := by
  let z := candidate p r h τ
  let d : ι→K := fun i=>q i-z i
  let w : ι→K := fun i=>p i/z i
  let μ : ι→K := fun i=>1-w i
  have hz : ∀ i,0<z i := candidate_positive p r h ht hp
  have hzs : ∑ i,z i=1 := candidate_sum p r h ht hs hroot
  have hdh : ∑ i∈univ.erase h,d i= -d h := by
    have hd0 : ∑ i,d i=0 := by
      unfold d
      rw [Finset.sum_sub_distrib,hqs,hzs,sub_self]
    have he := Finset.sum_erase_add (s:=univ) d (mem_univ h)
    linarith
  have hzh : z h=1/τ := by simp [z,candidate]
  have hwh : w h=p h*τ := by
    unfold w
    rw [hzh]
    field_simp
  have hμr : ∀ i≠h, μ i*r i=max 0 (r i-p i*τ) := by
    intro i hi
    by_cases hri:r i≤p i*τ
    · have hzi : z i=p i := by
        simp only [z,candidate,hi,↓reduceIte,max_eq_right hri]
        rw [mul_div_cancel_right₀ _ ht.ne']
      simp [μ,w,hzi,(hp i).ne',max_eq_left (sub_nonpos.mpr hri)]
    · have hri' : p i*τ<r i := lt_of_not_ge hri
      have hrp : 0<r i := (mul_pos (hp i) ht).trans hri'
      have hzi : z i=r i/τ := by simp only [z,candidate,hi,↓reduceIte,max_eq_left hri'.le]
      unfold μ w
      rw [hzi,max_eq_right (sub_nonneg.mpr hri'.le)]
      field_simp
  have hterm : ∀ i∈(univ.erase h : Finset ι),
      w i*d i≤d i-μ i*r i*d h := by
    intro i hi
    have hne := (mem_erase.mp hi).1
    by_cases hri:r i≤p i*τ
    · have hzi : z i=p i := by
        simp only [z,candidate,hne,↓reduceIte,max_eq_right hri]
        rw [mul_div_cancel_right₀ _ ht.ne']
      simp [w,μ,hzi,(hp i).ne']
    · have hri' : p i*τ<r i := lt_of_not_ge hri
      have hzi : z i=r i/τ := by simp only [z,candidate,hne,↓reduceIte,max_eq_left hri'.le]
      have hmu : 0≤μ i := by
        unfold μ w
        have hle : p i≤z i := by rw [hzi]; exact (le_div_iff₀ ht).mpr hri'.le
        have hh := (div_le_one (hz i)).mpr hle
        linarith
      have hzrat : z i=r i*z h := by rw [hzi,hzh,mul_one_div]
      have hdr : r i*d h≤d i := by
        unfold d
        rw [hzrat]
        nlinarith only [hfeas i hne]
      have hh := mul_le_mul_of_nonneg_left hdr hmu
      unfold μ at hh ⊢
      nlinarith only [hh]
  have hsumμ : ∑ i∈univ.erase h, μ i*r i=p h*τ-1 := by
    rw [Finset.sum_congr rfl (fun i hi=>hμr i (mem_erase.mp hi).1)]
    linarith
  have hlin : ∑ i,w i*d i≤0 := by
    have he := Finset.sum_erase_add (s:=univ) (fun i=>w i*d i) (mem_univ h)
    have hle := Finset.sum_le_sum hterm
    rw [Finset.sum_sub_distrib,←Finset.sum_mul,hdh,hsumμ] at hle
    rw [hwh] at he
    nlinarith only [hle,he]
  exact hlin

/-- A tangent inequality suffices for optimality of the candidate. -/
theorem ratio_projection_utility {ι : Type*} [Fintype ι] [DecidableEq ι]
    (p r q : ι→K) (h : ι) {τ : K} (ht : 0<τ)
    (hp : ∀ i,0<p i) (hs : ∑ i,p i=1)
    (hroot : p h*τ=1+∑ i∈univ.erase h,max 0 (r i-p i*τ))
    (hq : ∀ i,0<q i) (hqs : ∑ i,q i=1)
    (hfeas : ∀ i≠h,r i*q h≤q i)
    (U : K → K)
    (htangent : ∀ x y, 0<x → 0<y → U x-U y≤(x-y)/y) :
    (∑ i,p i*U (q i)) ≤ ∑ i,p i*U (candidate p r h τ i) := by
  have hz := candidate_positive p r h ht hp
  have hlin := ratio_projection_stationary p r q h ht hp hs hroot hq hqs hfeas
  rw [← sub_nonpos, ← Finset.sum_sub_distrib]
  calc
    (∑ i, (p i * U (q i) - p i * U (candidate p r h τ i))) ≤
        ∑ i, (p i / candidate p r h τ i) * (q i - candidate p r h τ i) := by
      apply Finset.sum_le_sum
      intro i hi
      have hh := mul_le_mul_of_nonneg_left (htangent _ _ (hq i) (hz i)) (hp i).le
      calc
        _ = p i * (U (q i)-U (candidate p r h τ i)) := by ring
        _ ≤ _ := hh.trans (le_of_eq (by ring))
    _ ≤ 0 := hlin

#print axioms candidate_positive
#print axioms candidate_ratio
#print axioms candidate_sum
#print axioms ratio_projection_stationary
#print axioms ratio_projection_utility
end InformationRadiusAlgebra
