import AllLengths
import DisjointInjective

namespace APPrefixRank
open Finset
open scoped BigOperators

noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p

def suffixK (k : ℕ) (m L : ℤ) (T : Set ℤ) : Set ℤ :=
  {z | ∃ j u : ℤ, 1≤j ∧ j<(k:ℤ) ∧ DigitFiber m ∅ T j u ∧ z=L*j+u}

theorem joinedK_union {k : ℕ} (hk : 3≤k) (m L : ℤ) (A T : Set ℤ) :
    joinedK k m L A T = A ∪ suffixK k m L T := by
  ext z
  change (∃ j u : ℤ, 0≤j ∧ j<(k:ℤ) ∧ DigitFiber m A T j u ∧ z=L*j+u) ↔
    z∈A ∨ (∃ j u : ℤ, 1≤j ∧ j<(k:ℤ) ∧ DigitFiber m ∅ T j u ∧ z=L*j+u)
  constructor
  · rintro ⟨j,u,hj,hjk,hf,he⟩
    by_cases hz : j=0
    · left
      subst j
      have hh : u∈A := by
        rcases hf with ⟨_,ha⟩ | ⟨hc,_⟩ | ⟨hc,_⟩
        · exact ha
        · omega
        · omega
      have hzu : z=u := by simpa using he
      rwa [hzu]
    · right
      refine ⟨j,u,by omega,hjk,?_,he⟩
      rcases hf with ⟨h,_⟩ | h | h
      · exact (hz h).elim
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h)
  · rintro (ha | ⟨j,u,hj,hjk,hf,he⟩)
    · exact ⟨0,z,by omega,by omega,Or.inl ⟨rfl,ha⟩,by ring⟩
    · refine ⟨j,u,by omega,hjk,?_,he⟩
      rcases hf with ⟨h,_⟩ | h | h
      · omega
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr h)

theorem suffixK_bounds {k : ℕ} (hk : 3≤k) {m L M : ℤ}
    (hm : 1≤m) (hM : m+((k:ℤ)-2)*(m-1)≤M) (hL : 2*(M-1)<L)
    {T : Set ℤ} (hT : ∀ t∈T, 1≤t ∧ t≤m) :
    ∀ z∈suffixK k m L T, m<z ∧ z≤L*((k:ℤ)-1)+M := by
  have hMm : m≤M := by
    have h := mul_nonneg (show 0≤(k:ℤ)-2 by omega) (show 0≤m-1 by omega)
    linarith
  have hLp : 0≤L := by omega
  intro z hz
  obtain ⟨j,u,hj,hjk,hf,he⟩ := hz
  have hu := fiber_bounds hk hm hM (A := (∅ : Set ℤ))
    (by simp) hT hjk hf
  have h1 := mul_le_mul_of_nonneg_left hj hLp
  have h2 := mul_le_mul_of_nonneg_left (show j≤(k:ℤ)-1 by omega) hLp
  constructor <;> nlinarith only [h1,h2,hu.1,hu.2,he,hL,hMm,hm]

/-- End-to-end finite recognition theorem: no nonzero coefficient family
on an arbitrary finite down-set of k-AP-free prefixes can vanish on
every admissible bounded suffix. This is full row independence, in
the original explicit horizon, over any commutative coefficient ring. -/
theorem full_horizon_coefficients {K : Type*} [CommRing K] {k : ℕ} (hk : 3≤k)
    {m : ℤ} (hm : 1≤m) (G : Finset (Finset ℤ))
    (hG : ∀ A∈G, ∀ T⊆A, T∈G)
    (hbox : ∀ A∈G, ∀ a∈A, 1≤a ∧ a≤m)
    (hfree : ∀ A∈G, APFreeK k (A : Set ℤ))
    (f : Finset ℤ→K)
    (h : ∀ B : Set ℤ,
      (∀ z∈B, m<z ∧ z≤
        (2*(1+((k:ℤ)-1)*(m-1))-1)*((k:ℤ)-1)+1+((k:ℤ)-1)*(m-1)) →
      (∑ A∈G, f A*(if APFreeK k ((A : Set ℤ) ∪ B) then 1 else 0))=0) :
    ∀ A∈G, f A=0 := by
  classical
  let M := 1+((k:ℤ)-1)*(m-1)
  let L := 2*M-1
  have hM : m+((k:ℤ)-2)*(m-1)≤M := by unfold M; ring_nf; exact le_rfl
  have hL : 2*(M-1)<L := by unfold L; omega
  apply disjoint_operator_injective G hG f
  intro T hT
  have hb : ∀ t∈(T : Set ℤ), 1≤t ∧ t≤m := fun t ht => hbox T hT t ht
  have hB := suffixK_bounds hk hm hM hL hb
  have hbound : ∀ z∈suffixK k m L (T : Set ℤ), m<z ∧ z≤
      (2*(1+((k:ℤ)-1)*(m-1))-1)*((k:ℤ)-1)+1+((k:ℤ)-1)*(m-1) := by
    intro z hz
    have hh := hB z hz
    constructor
    · exact hh.1
    · dsimp [L,M] at hh
      linarith only [hh.2]
  have hs := h (suffixK k m L (T : Set ℤ)) hbound
  have hterms : ∀ A∈G,
      (if APFreeK k ((A : Set ℤ) ∪ suffixK k m L (T : Set ℤ)) then (1:K) else 0) =
        if A ∩ T=∅ then 1 else 0 := by
    intro A hA
    have hboxA : ∀ a∈(A : Set ℤ), 1≤a ∧ a≤m := fun a ha => hbox A hA a ha
    rw [← joinedK_union hk]
    have he := joinedK_exact hk hm hM hL hboxA hb (hfree A hA) (hfree T hT)
    have hdis : (∀ t∈(A : Set ℤ), t∉(T : Set ℤ)) ↔ A ∩ T=∅ := by
      simp [Finset.eq_empty_iff_forall_notMem]
    simp only [he,hdis]
  rw [Finset.sum_congr rfl (fun A hA => congrArg (fun z : K => f A*z)
    (hterms A hA))] at hs
  exact hs

#print axioms joinedK_union
#print axioms suffixK_bounds
#print axioms full_horizon_coefficients

end
end APPrefixRank
