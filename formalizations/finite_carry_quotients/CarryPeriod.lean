import Mathlib

/-! Exact Euclidean carry factorization and finite-group
residual equivalence. The abstract future-output theorem
uses all reachable translations as its tests; the connection
to the explicit finite alphabet is proved in the manuscript. -/

namespace FiniteCarry

open Finset

theorem carry_from_residue (y v m : ℤ) (hm : 0 < m) :
    (y+v)/m - y/m = (y%m+v)/m := by
  have hd : y % m + m*(y/m) = y :=
    ((Int.ediv_emod_unique hm).mp ⟨rfl,rfl⟩).1
  have he : y+v = (y%m+v)+m*(y/m) := by linarith
  rw [he, Int.add_mul_ediv_left _ _ (ne_of_gt hm)]
  ring

theorem carry_coboundary (y v m : ℤ) (hm : 0 < m) :
    m*((y+v)/m-y/m) = v + y%m - (y+v)%m := by
  have hd : y % m + m*(y/m) = y :=
    ((Int.ediv_emod_unique hm).mp ⟨rfl,rfl⟩).1
  have he : (y+v)%m + m*((y+v)/m) = y+v :=
    ((Int.ediv_emod_unique hm).mp ⟨rfl,rfl⟩).1
  linarith

section Periods
variable {H : Type*} [AddCommGroup H] [Fintype H]

/-- A constant finite translation difference must be zero. -/
theorem constant_difference_zero (f : H → ℚ) (d : H) (c : ℚ)
    (h : ∀ x : H, f (x+d)-f x = c) : c = 0 := by
  have hs : (∑ x : H, f (x+d)) = ∑ x : H, f x := by
    exact Equiv.sum_comp (Equiv.addRight d) f
  have hsum : (∑ x : H, (f (x+d)-f x)) = ∑ _x : H, c :=
    Finset.sum_congr rfl fun x _ => h x
  rw [Finset.sum_sub_distrib,hs,sub_self,Finset.sum_const,
      Finset.card_univ,nsmul_eq_mul] at hsum
  have hp : (0 : ℚ) < Fintype.card H := by
    exact_mod_cast Fintype.card_pos
  exact (mul_eq_zero.mp hsum.symm).resolve_left (ne_of_gt hp)

/-- Equality of every translated future cumulative emission
is equivalent to a period of the protected sawtooth function. -/
theorem residual_equiv_iff_period (f : H → ℚ) (a b : H) :
    (∀ h : H, f a - f (a+h) = f b - f (b+h)) ↔
      (∀ x : H, f (x+(b-a)) = f x) := by
  constructor
  · intro he
    have hc : ∀ x : H, f (x+(b-a))-f x = f b-f a := by
      intro x
      have hh := he (x-a)
      have ha : a+(x-a) = x := by abel
      have hb : b+(x-a) = x+(b-a) := by abel
      rw [ha,hb] at hh
      linarith
    have hz := constant_difference_zero f (b-a) (f b-f a) hc
    intro x
    have hh := hc x
    linarith
  · intro hp h
    have h1 := hp a
    have h2 := hp (a+h)
    have ha : a+(b-a) = b := by abel
    have hb : a+h+(b-a) = b+h := by abel
    rw [ha] at h1
    rw [hb] at h2
    rw [h1,h2]
end Periods

#print axioms carry_from_residue
#print axioms carry_coboundary
#print axioms constant_difference_zero
#print axioms residual_equiv_iff_period
end FiniteCarry
