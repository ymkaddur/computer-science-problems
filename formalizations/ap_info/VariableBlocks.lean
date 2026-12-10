import HorizonCore
import Mathlib.Tactic.Ring

namespace APPrefixRank

def BlockJoin (L : ℤ) (A B : Set ℤ) : Set ℤ :=
  {z | z ∈ A ∨ ∃ b ∈ B, z=L+b}

def DiffCovers (C T : Set ℤ) (lo hi : ℤ) : Prop :=
  ∀ z, lo≤z → z≤hi → ∃ x∈T, ∃ y∈C, 2*y-x=z

theorem two_block_free {H L : ℤ} (hL : 2*H<L)
    {A B : Set ℤ}
    (hA : ∀ a∈A, 0≤a ∧ a≤H) (hB : ∀ b∈B, 0≤b ∧ b≤H)
    (hAf : AP3Free A) (hBf : AP3Free B) :
    AP3Free (BlockJoin L A B) := by
  intro a b c ha hb hc hab hbc he
  change a∈A ∨ ∃ t∈B, a=L+t at ha
  change b∈A ∨ ∃ t∈B, b=L+t at hb
  change c∈A ∨ ∃ t∈B, c=L+t at hc
  rcases ha with ha | ⟨ta,hta,ha⟩ <;>
    rcases hb with hb | ⟨tb,htb,hb⟩ <;>
    rcases hc with hc | ⟨tc,htc,hc⟩
  all_goals
    try have h1 := hA a ha
    try have h2 := hA b hb
    try have h3 := hA c hc
    try have h4 := hB ta hta
    try have h5 := hB tb htb
    try have h6 := hB tc htc
  all_goals
    first
    | exact hAf a b c ha hb hc hab hbc he
    | exact hBf ta tb tc hta htb htc (by omega) (by omega) (by omega)
    | omega

theorem extend_cover {H s L : ℤ} (_hs : 0≤s) (hsH : s≤H)
    (_hL : 2*H+1≤L) (hU : L≤2*H+s+1)
    {C T : Set ℤ}
    (hC : DiffCovers C C (-H) (2*H))
    (hT : DiffCovers C T (-s) (2*H)) :
    DiffCovers (BlockJoin L C C) (BlockJoin L T C) (-(H+L)) (2*(H+L)) := by
  intro z hlo hhi
  by_cases h1 : z < -s
  · obtain ⟨x,hx,y,hy,he⟩ := hC (z+L) (by omega) (by omega)
    exact ⟨L+x,Or.inr ⟨x,hx,rfl⟩,y,Or.inl hy,by omega⟩
  · by_cases h2 : z≤2*H
    · obtain ⟨x,hx,y,hy,he⟩ := hT z (by omega) h2
      exact ⟨x,Or.inl hx,y,Or.inl hy,he⟩
    · by_cases h3 : z≤L+2*H
      · obtain ⟨x,hx,y,hy,he⟩ := hC (z-L) (by omega) (by omega)
        exact ⟨L+x,Or.inr ⟨x,hx,rfl⟩,L+y,Or.inr ⟨y,hy,rfl⟩,by omega⟩
      · obtain ⟨x,hx,y,hy,he⟩ := hT (z-2*L) (by omega) (by omega)
        exact ⟨x,Or.inl hx,L+y,Or.inr ⟨y,hy,rfl⟩,by omega⟩

theorem extend_saturated {H s L : ℤ} (_hs : 0≤s) (_hsH : s≤H)
    (hU : L≤2*H+s+1)
    {C T : Set ℤ}
    (hC : DiffCovers C C (-H) (2*H))
    (hT : DiffCovers C T (-s) (2*H)) :
    DiffCovers (BlockJoin L T C) (BlockJoin L T C) (H+L+1) (2*(H+L)) := by
  intro z hlo hhi
  by_cases hz : z≤L+2*H
  · obtain ⟨x,hx,y,hy,he⟩ := hC (z-L) (by omega) (by omega)
    exact ⟨L+x,Or.inr ⟨x,hx,rfl⟩,L+y,Or.inr ⟨y,hy,rfl⟩,by omega⟩
  · obtain ⟨x,hx,y,hy,he⟩ := hT (z-2*L) (by omega) (by omega)
    exact ⟨x,Or.inl hx,L+y,Or.inr ⟨y,hy,rfl⟩,by omega⟩

theorem block_difference {H L : ℤ} (hL : H<L)
    {A B C : Set ℤ} (hA : ∀ a∈A,a≤H) (_hB : ∀ b∈B,b≤H)
    (hC : ∀ c∈C,0≤c) :
    ∀ z, (z∈BlockJoin L A C ∧ z∉BlockJoin L B C) ↔
      z∈A ∧ z∉B := by
  intro z
  constructor
  · rintro ⟨h,n⟩
    rcases h with ha | hc
    · exact ⟨ha,fun hb=>n (Or.inl hb)⟩
    · exact False.elim (n (Or.inr hc))
  · rintro ⟨ha,hn⟩
    refine ⟨Or.inl ha,?_⟩
    rintro (hb | ⟨c,hc,he⟩)
    · exact hn hb
    · have h1 := hA z ha
      have h2 := hC c hc
      omega

/-- A new finite computation only for the negative part of the old seed covers. -/
def negativeCoverTest (C T : List Nat) (s : Nat) : Bool :=
  (List.range s).all fun j => C.any fun b => T.any fun a => decide (2*b+j+1=a)

theorem negativeCover_sound {C T : List Nat} {s : Nat}
    (h : negativeCoverTest C T s=true) :
    ∀ j<s, ∃ a∈T, ∃ b∈C, 2*b+j+1=a := by
  intro j hj
  unfold negativeCoverTest at h
  have hh := (List.all_eq_true.mp h) j (List.mem_range.mpr hj)
  obtain ⟨b,hb,hb'⟩ := List.any_eq_true.mp hh
  obtain ⟨a,ha,ha'⟩ := List.any_eq_true.mp hb'
  exact ⟨a,ha,b,hb,of_decide_eq_true ha'⟩

def swapSeedV5 : List Nat := [0,1,4,11,12,14,15,34,35,38,39,45,47,48]

theorem seed_negative_self :
    ∀ j<49, ∃ a∈seedC, ∃ b∈seedC, 2*b+j+1=a :=
  negativeCover_sound (by decide)
theorem seed_negative_swap0 :
    ∀ j<23, ∃ a∈(3::swapSeedV5), ∃ b∈seedC, 2*b+j+1=a :=
  negativeCover_sound (by decide)
theorem seed_negative_swap1 :
    ∀ j<23, ∃ a∈(5::swapSeedV5), ∃ b∈seedC, 2*b+j+1=a :=
  negativeCover_sound (by decide)

#print axioms two_block_free
#print axioms extend_cover
#print axioms extend_saturated
#print axioms block_difference
#print axioms seed_negative_self
#print axioms seed_negative_swap0
#print axioms seed_negative_swap1
end APPrefixRank
