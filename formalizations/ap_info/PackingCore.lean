import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

/-! Arithmetic and finite-packing cores of the discrete deletion theorem. -/
namespace DiscreteDeletion

def band (r e : ℤ) : ℤ := (2*r-1)*e+r-1

theorem band_separated {r r' w e e' : ℤ}
    (hr : 1≤r) (hr' : 2*r≤r') (hw : 1≤w)
    (he : w≤e ∧ e<2*w) (he' : w≤e') :
    band r e < band r' e' := by
  have h1 := mul_le_mul_of_nonneg_left
    (show e≤2*w-1 by omega) (show 0≤2*r-1 by omega)
  have h2 := mul_le_mul_of_nonneg_left he' (show 0≤2*r'-1 by omega)
  have h3 := mul_nonneg (show 0≤r'-2*r by omega) (show 0≤2*w+1 by omega)
  unfold band
  nlinarith only [h1,h2,h3,hr,hw]

theorem band_injective {r e e' : ℤ} (hr : 1≤r)
    (he : band r e=band r e') : e=e' := by
  have h : (2*r-1)*(e-e')=0 := by
    unfold band at he
    calc
      (2*r-1)*(e-e')=(2*r-1)*e-(2*r-1)*e' := by ring
      _=0 := by omega
  rcases mul_eq_zero.mp h with h | h
  · have hpos : 0 < 2*r-1 := by linarith only [hr]
    exact False.elim ((ne_of_gt hpos) h)
  · omega

/-- Two points in different vertical bands cannot coincide, even when the
    horizontal coordinates have arbitrary parameter-independent offsets. -/
theorem point_injective {r r' w e e' a a' c c' : ℤ}
    (hr : 1≤r) (hr' : 1≤r')
    (hsep : r=r' ∨ 2*r≤r' ∨ 2*r'≤r) (hw : 1≤w)
    (he : w≤e ∧ e<2*w) (he' : w≤e' ∧ e'<2*w)
    (hc : r=r' → c=c')
    (hp : (a+c,band r e)=(a'+c',band r' e')) :
    r=r' ∧ e=e' ∧ a=a' := by
  have hb : band r e=band r' e' := congrArg Prod.snd hp
  rcases hsep with h | h | h
  · have heq : e=e' := band_injective hr (by simpa only [h] using hb)
    have ha : a+c=a'+c' := congrArg Prod.fst hp
    have hc' := hc h
    exact ⟨h,heq,by omega⟩
  · exact False.elim ((band_separated hr h hw he he'.1).ne hb)
  · exact False.elim ((band_separated hr' h hw he' he.1).ne hb.symm)

/-- Disjoint nonempty certificates require distinct removed witnesses.
    If the deletion budget is smaller than the number of certificates,
    at least one certificate survives completely. -/
theorem surviving_certificate {I P : Type*} [Fintype I] [DecidableEq I]
    [DecidableEq P] (C : I→Finset P) (D : Finset P)
    (hd : ∀ i j, i≠j → Disjoint (C i) (C j))
    (hsmall : D.card<Fintype.card I) :
    ∃ i, ∀ p∈C i, p∉D := by
  classical
  by_contra h
  have hhit : ∀ i, ∃ p, p∈C i ∧ p∈D := by
    intro i
    by_contra hi
    apply h
    exact ⟨i,fun p hp hpD => hi ⟨p,hp,hpD⟩⟩
  let p : I→P := fun i => Classical.choose (hhit i)
  have hp (i : I) : p i∈C i ∧ p i∈D := Classical.choose_spec (hhit i)
  have hinj : Function.Injective p := by
    intro i j he
    by_contra hne
    have hj : p i∈C j := by rw [he]; exact (hp j).1
    exact Finset.disjoint_left.mp (hd i j hne) (hp i).1 hj
  have hs : Finset.univ.image p⊆D := by
    intro z hz
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hz
    exact (hp i).2
  have hcard := Finset.card_le_card hs
  rw [Finset.card_image_of_injective _ hinj,Finset.card_univ] at hcard
  omega

#print axioms band_separated
#print axioms band_injective
#print axioms point_injective
#print axioms surviving_certificate
end DiscreteDeletion
