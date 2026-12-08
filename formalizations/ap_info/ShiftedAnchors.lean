import HorizonCore
import Mathlib.Data.Fintype.Basic

namespace APPrefixRank

/-- Full shifted-anchor intersection lemma, extending the earlier two-anchor range. -/
theorem shifted_anchor_exact {m b : ℤ} (_hm : 1 ≤ m)
    (hB : m < b) (hsep : 3*m < 2*b+1)
    {A T : Set ℤ}
    (hA : ∀ a ∈ A, 1 ≤ a ∧ a ≤ m)
    (hT : ∀ t ∈ T, 1 ≤ t ∧ t ≤ m)
    (hAf : AP3Free A) (hTf : AP3Free T) :
    AP3Free (joinedAt b A T) ↔
      (∀ x ∈ A, x ∉ T) ∧ ¬ Blocked b A ∧ ¬ Blocked b T := by
  constructor
  · intro h
    refine ⟨?_, ?_, ?_⟩
    · intro x hxA hxT
      have hx := hA x hxA
      exact h x b (2*b-x) (Or.inl hxA) (Or.inr (Or.inl rfl))
        (Or.inr (Or.inr ⟨x, hxT, rfl⟩)) (by omega) (by omega) (by omega)
    · rintro ⟨x,y,hx,hy,hxy,he⟩
      have hyI := hA y hy
      exact h x y b (Or.inl hx) (Or.inl hy) (Or.inr (Or.inl rfl))
        hxy (by omega) (by omega)
    · rintro ⟨x,y,hx,hy,hxy,he⟩
      have hyI := hT y hy
      exact h b (2*b-y) (2*b-x) (Or.inr (Or.inl rfl))
        (Or.inr (Or.inr ⟨y,hy,rfl⟩)) (Or.inr (Or.inr ⟨x,hx,rfl⟩))
        (by omega) (by omega) (by omega)
  · rintro ⟨hd,hba,hbt⟩ a d c ha hd' hc had hdc he
    change a ∈ A ∨ a = b ∨ ∃ t, t ∈ T ∧ a = 2*b-t at ha
    change d ∈ A ∨ d = b ∨ ∃ t, t ∈ T ∧ d = 2*b-t at hd'
    change c ∈ A ∨ c = b ∨ ∃ t, t ∈ T ∧ c = 2*b-t at hc
    rcases ha with ha | ha | ⟨ta,hta,ha⟩ <;>
      rcases hd' with hd' | hd' | ⟨td,htd,hd'⟩ <;>
      rcases hc with hc | hc | ⟨tc,htc,hc⟩
    all_goals
      try have haI : 1 ≤ a ∧ a ≤ m := hA a ha
      try have hdI : 1 ≤ d ∧ d ≤ m := hA d hd'
      try have hcI : 1 ≤ c ∧ c ≤ m := hA c hc
      try have htaI : 1 ≤ ta ∧ ta ≤ m := hT ta hta
      try have htdI : 1 ≤ td ∧ td ≤ m := hT td htd
      try have htcI : 1 ≤ tc ∧ tc ≤ m := hT tc htc
    all_goals
      first
      | exact hAf a d c ha hd' hc had hdc he
      | exact hTf tc td ta htc htd hta (by omega) (by omega) (by omega)
      | exact hba ⟨a,d,ha,hd',had,by omega⟩
      | exact hbt ⟨tc,td,htc,htd,by omega,by omega⟩
      | have hEq : a = tc := by omega
        exact hd a ha (by simpa [hEq] using htc)
      | omega

theorem shifted_blocked_iff {m j : ℤ} (hm : 12≤m) (hj : 0≤j ∧ j≤6)
    {A : Set ℤ} (hA : ∀ a ∈ A, 1≤a ∧ a≤m) :
    Blocked (2*m-j) A ↔
      ∃ t : ℤ, 0≤t ∧ 1≤j-2*t ∧ j-2*t ∈ A ∧ m-t ∈ A := by
  constructor
  · rintro ⟨x,y,hx,hy,hxy,he⟩
    have hx' := hA x hx
    have hy' := hA y hy
    refine ⟨m-y,by omega,by omega,?_,?_⟩
    · rwa [show j-2*(m-y)=x by omega]
    · simpa only [sub_sub_cancel] using hy
  · rintro ⟨t,ht,ht',hx,hy⟩
    exact ⟨j-2*t,m-t,hx,hy,by omega,by omega⟩

def seedSwap : List Nat := [0,1,4,11,12,14,15,34,35,38,39,45,47,48]

theorem swap0_free :
    ∀ a ∈ (3::seedSwap), ∀ b ∈ (3::seedSwap), a<b → 2*b-a ∉ (3::seedSwap) :=
  freeTest_sound (by decide)

theorem swap1_free :
    ∀ a ∈ (5::seedSwap), ∀ b ∈ (5::seedSwap), a<b → 2*b-a ∉ (5::seedSwap) :=
  freeTest_sound (by decide)

theorem swap0_cover :
    ∀ y<99, ∃ a ∈ (3::seedSwap), ∃ b ∈ seedC, 2*b=y+a :=
  coverTest_sound (by decide)

theorem swap1_cover :
    ∀ y<99, ∃ a ∈ (5::seedSwap), ∃ b ∈ seedC, 2*b=y+a :=
  coverTest_sound (by decide)

def lowMask (x1 x2 x3 x4 x5 x6 : Bool) : Nat :=
  (if x1 then 1 else 0)+(if x2 then 2 else 0)+
  (if x3 then 4 else 0)+(if x4 then 8 else 0)+
  (if x5 then 16 else 0)+(if x6 then 32 else 0)

def lowFree (x1 x2 x3 x4 x5 x6 : Bool) : Bool :=
  !(x1&&x2&&x3) && !(x2&&x3&&x4) &&
  !(x3&&x4&&x5) && !(x4&&x5&&x6) &&
  !(x1&&x3&&x5) && !(x2&&x4&&x6)

def survivor (a b c x1 x2 x3 x4 x5 x6 : Bool) : Bool :=
  !(a&&b&&c) && lowFree x1 x2 x3 x4 x5 x6 &&
  ((a&&x3)||(b&&x1)) && ((a&&x4)||(b&&x2)) &&
  ((a&&x5)||(b&&x3)||(c&&x1)) && ((a&&x6)||(b&&x4)||(c&&x2))

def allowed (a b c : Bool) : List Nat :=
  if !a&&b&&c then [3,35,19,51,11,27]
  else if a&& !b&&c then [45]
  else if a&&b&& !c then [12,44,38,54,25,13,45,51,27]
  else []

/-- Complete local classification used in the seven-anchor elimination. -/
theorem survivor_classification :
    ∀ a b c x1 x2 x3 x4 x5 x6 : Bool,
    survivor a b c x1 x2 x3 x4 x5 x6 = true →
    lowMask x1 x2 x3 x4 x5 x6 ∈ allowed a b c := by decide

#print axioms shifted_anchor_exact
#print axioms shifted_blocked_iff
#print axioms swap0_free
#print axioms swap1_free
#print axioms swap0_cover
#print axioms swap1_cover
#print axioms survivor_classification

end APPrefixRank
