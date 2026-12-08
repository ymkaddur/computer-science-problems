import Mathlib

/-! Working component declarations: exact Hamming distance along
an affine line and unique intersection with a radius-one ball.
No optimal-coloring or perfect-code existence theorem is formalized. -/

namespace HammingSideInformation
open Finset

def hd {ι F : Type*} [Fintype ι] [DecidableEq F] (x y : ι → F) : ℕ :=
  (univ.filter fun i => x i ≠ y i).card

theorem hd_triangle {ι F : Type*} [Fintype ι] [DecidableEq F]
    (x y z : ι → F) : hd x z ≤ hd x y + hd y z := by
  classical
  unfold hd
  calc
    (univ.filter fun i => x i ≠ z i).card ≤
        ((univ.filter fun i => x i ≠ y i) ∪
          (univ.filter fun i => y i ≠ z i)).card := by
      apply card_le_card
      intro i hi
      simp only [mem_filter, mem_univ, true_and] at hi
      simp only [mem_union, mem_filter, mem_univ, true_and]
      by_cases h : x i = y i
      · right
        intro h'
        exact hi (h.trans h')
      · exact Or.inl h
    _ ≤ _ := card_union_le _ _

theorem hd_symm {ι F : Type*} [Fintype ι] [DecidableEq F]
    (x y : ι → F) : hd x y = hd y x := by
  classical
  unfold hd
  apply congrArg Finset.card
  ext i
  simp [ne_comm]

theorem affine_line_distance {ι F : Type*} [Fintype ι]
    [Field F] [DecidableEq F] (a v : ι → F) (s t : F) (hst : s ≠ t) :
    hd (fun i => a i + s*v i) (fun i => a i + t*v i) =
      hd v (fun _ => 0) := by
  classical
  unfold hd
  apply congrArg Finset.card
  ext i
  simp only [mem_filter, mem_univ, true_and]
  constructor
  · intro hn hv
    exact hn (by simp [hv])
  · intro hv he
    have hz : (s-t)*v i = 0 := by
      calc
        (s-t)*v i = (a i+s*v i)-(a i+t*v i) := by ring
        _ = 0 := sub_eq_zero.mpr he
    exact (mul_ne_zero (sub_ne_zero.mpr hst) hv) hz

theorem ball_line_unique {ι F : Type*} [Fintype ι]
    [Field F] [DecidableEq F] (a v c : ι → F) (s t : F) (r : ℕ)
    (hv : 2*r < hd v (fun _ => 0))
    (hs : hd (fun i => a i+s*v i) c ≤ r)
    (ht : hd (fun i => a i+t*v i) c ≤ r) : s = t := by
  by_contra hn
  have hdline := affine_line_distance a v s t hn
  have htri := hd_triangle (fun i => a i+s*v i) c (fun i => a i+t*v i)
  rw [hdline, hd_symm c (fun i => a i+t*v i)] at htri
  omega

#print axioms hd_triangle
#print axioms hd_symm
#print axioms affine_line_distance
#print axioms ball_line_unique
end HammingSideInformation
