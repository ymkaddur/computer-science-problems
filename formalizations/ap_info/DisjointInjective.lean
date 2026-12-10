import RankCore
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Lean.Elab.Tactic.Omega

/-! Complete injectivity of the disjointness operator on every finite down-set.
This proof does not assume a field characteristic or rely on determinant tactics. -/
namespace APPrefixRank
open Finset
open scoped BigOperators

theorem lower_zeta_zero {α K : Type*} [DecidableEq α] [CommRing K]
    (G : Finset (Finset α)) (f : Finset α → K)
    (h : ∀ A ∈ G, (∑ S ∈ G, if S ⊆ A then f S else 0)=0) :
    ∀ A ∈ G, f A=0 := by
  classical
  have H : ∀ n : ℕ, ∀ A ∈ G, A.card=n → f A=0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro A hA hcard
      have he : (∑ S ∈ G, if S ⊆ A then f S else 0)=f A := by
        rw [Finset.sum_eq_single A]
        · simp
        · intro S hS hne
          split
          · rename_i hsub
            have hlt : S.card<A.card := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub,hne⟩)
            exact ih S.card (by omega) S hS rfl
          · rfl
        · intro hn
          exact (hn hA).elim
      exact he.symm.trans (h A hA)
  exact fun A hA => H A.card A hA rfl

theorem upper_zeta_zero {α K : Type*} [DecidableEq α] [CommRing K]
    (G : Finset (Finset α)) (f : Finset α → K)
    (h : ∀ A ∈ G, (∑ S ∈ G, if A ⊆ S then f S else 0)=0) :
    ∀ A ∈ G, f A=0 := by
  classical
  intro A hA
  by_contra hn
  let E := G.filter (fun S => f S ≠ 0)
  have he : E.Nonempty := ⟨A,Finset.mem_filter.mpr ⟨hA,hn⟩⟩
  obtain ⟨B,hB,hmax⟩ := Finset.exists_max_image E (fun S => S.card) he
  have hb : B ∈ G ∧ f B ≠ 0 := Finset.mem_filter.mp hB
  have hs : (∑ S ∈ G, if B ⊆ S then f S else 0)=f B := by
    rw [Finset.sum_eq_single B]
    · simp
    · intro S hS hne
      split
      · rename_i hsub
        by_contra hnonzero
        have hE : S ∈ E := Finset.mem_filter.mpr ⟨hS,hnonzero⟩
        have hh := hmax S hE
        have hlt := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub,Ne.symm hne⟩)
        omega
      · rfl
    · intro hh
      exact (hh hb.1).elim
  exact hb.2 (hs.symm.trans (h B hb.1))

theorem disjoint_operator_injective {α K : Type*} [DecidableEq α] [CommRing K]
    (G : Finset (Finset α)) (hG : ∀ A ∈ G, ∀ S ⊆ A, S ∈ G)
    (f : Finset α → K)
    (h : ∀ T ∈ G, (∑ A ∈ G, f A*(if A∩T=∅ then 1 else 0))=0) :
    ∀ A ∈ G, f A=0 := by
  classical
  let g : Finset α → K := fun S => ∑ A ∈ G, if S ⊆ A then f A else 0
  have hz : ∀ T ∈ G, (∑ S ∈ G, if S⊆T then (-1:K)^S.card*g S else 0)=0 := by
    intro T hT
    have he : (∑ A ∈ G, f A*(if A∩T=∅ then 1 else 0)) =
        ∑ S ∈ G, if S⊆T then (-1:K)^S.card*g S else 0 := by
      calc
        _ = ∑ A ∈ G, ∑ S ∈ G,
              f A*(if S⊆A ∧ S⊆T then (-1:K)^S.card else 0) := by
          apply Finset.sum_congr rfl
          intro A hA
          rw [← disjoint_factor_entry G hG hA,Finset.mul_sum]
        _ = ∑ S ∈ G, ∑ A ∈ G,
              f A*(if S⊆A ∧ S⊆T then (-1:K)^S.card else 0) :=
          Finset.sum_comm
        _ = _ := by
          apply Finset.sum_congr rfl
          intro S hS
          by_cases hST : S⊆T
          · rw [if_pos hST]
            unfold g
            rw [Finset.mul_sum]
            apply Finset.sum_congr rfl
            intro A hA
            by_cases hSA : S⊆A <;> simp [hSA,hST,mul_comm]
          · simp [hST]
    exact he.symm.trans (h T hT)
  have hzero := lower_zeta_zero G (fun S => (-1:K)^S.card*g S) hz
  have hg : ∀ S∈G, g S=0 := by
    intro S hS
    have hh := hzero S hS
    have hm := congrArg (fun z : K => (-1:K)^S.card*z) hh
    have hunit : (-1:K)^S.card*(-1:K)^S.card=1 := by
      rw [← mul_pow]
      simp
    simpa [← mul_assoc,hunit] using hm
  exact upper_zeta_zero G f hg

/-- Two coefficient functions with equal disjointness observations agree on G. -/
theorem disjoint_observations_unique {α K : Type*} [DecidableEq α] [CommRing K]
    (G : Finset (Finset α)) (hG : ∀ A ∈ G, ∀ S ⊆ A, S ∈ G)
    (f g : Finset α → K)
    (h : ∀ T ∈ G, (∑ A ∈ G, f A*(if A∩T=∅ then 1 else 0)) =
        ∑ A ∈ G, g A*(if A∩T=∅ then 1 else 0)) :
    ∀ A ∈ G, f A=g A := by
  have hz : ∀ T ∈ G, (∑ A ∈ G, (f A-g A)*(if A∩T=∅ then 1 else 0))=0 := by
    intro T hT
    simp_rw [sub_mul]
    rw [Finset.sum_sub_distrib,h T hT,sub_self]
  intro A hA
  exact sub_eq_zero.mp (disjoint_operator_injective G hG _ hz A hA)

#print axioms disjoint_operator_injective
#print axioms disjoint_observations_unique
end APPrefixRank
