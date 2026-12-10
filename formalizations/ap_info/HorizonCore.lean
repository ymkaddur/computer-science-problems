import Mathlib.Data.Set.Basic
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Lean.Elab.Tactic.Omega

/-! Exact arithmetic core for the two-anchor construction. -/
namespace APPrefixRank

def AP3Free (A : Set ℤ) : Prop :=
  ∀ a b c : ℤ, a ∈ A → b ∈ A → c ∈ A →
    a < b → b < c → a + c ≠ 2 * b

def joinedAt (b : ℤ) (A T : Set ℤ) : Set ℤ :=
  {z | z ∈ A ∨ z = b ∨ ∃ t, t ∈ T ∧ z = 2*b-t}

def Blocked (b : ℤ) (A : Set ℤ) : Prop :=
  ∃ x y : ℤ, x ∈ A ∧ y ∈ A ∧ x < y ∧ 2*y-x = b

theorem anchor_exact {m b : ℤ} (hm : 1 ≤ m)
    (hB : 2*m ≤ b ∨ (2 ≤ m ∧ b = 2*m-1))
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

theorem safe_anchor_exact {m b : ℤ} (hm : 1 ≤ m) (hB : 2*m ≤ b)
    {A T : Set ℤ}
    (hA : ∀ a ∈ A, 1 ≤ a ∧ a ≤ m)
    (hT : ∀ t ∈ T, 1 ≤ t ∧ t ≤ m)
    (hAf : AP3Free A) (hTf : AP3Free T) :
    AP3Free (joinedAt b A T) ↔ ∀ x ∈ A, x ∉ T := by
  rw [anchor_exact hm (Or.inl hB) hA hT hAf hTf]
  have noA : ¬ Blocked b A := by
    rintro ⟨x,y,hx,hy,hxy,he⟩
    have hxI := hA x hx
    have hyI := hA y hy
    omega
  have noT : ¬ Blocked b T := by
    rintro ⟨x,y,hx,hy,hxy,he⟩
    have hxI := hT x hx
    have hyI := hT y hy
    omega
  simp [noA,noT]

theorem fixed_midpoint_three {m : ℤ} (hm : 1 ≤ m)
    {A T : Set ℤ}
    (hA : ∀ a ∈ A, 1 ≤ a ∧ a ≤ m)
    (hT : ∀ t ∈ T, 1 ≤ t ∧ t ≤ m)
    (hAf : AP3Free A) (hTf : AP3Free T) :
    AP3Free (joinedAt (m+(4*m-3)) A T) ↔ ∀ x ∈ A, x ∉ T :=
  safe_anchor_exact hm (by omega) hA hT hAf hTf

theorem last_blocked_pair {m : ℤ} (hm : 2 ≤ m)
    {A : Set ℤ} (hA : ∀ a ∈ A, 1 ≤ a ∧ a ≤ m) :
    Blocked (2*m-1) A ↔ 1 ∈ A ∧ m ∈ A := by
  constructor
  · rintro ⟨x,y,hx,hy,hxy,he⟩
    have hxI := hA x hx
    have hyI := hA y hy
    have hx' : x = 1 := by omega
    have hy' : y = m := by omega
    exact ⟨hx' ▸ hx,hy' ▸ hy⟩
  · rintro ⟨h1,hm'⟩
    exact ⟨1,m,h1,hm',by omega,by omega⟩

/-- A nonzero integer multiple of a positive base cannot have small modulus. -/
theorem no_carry {L r q : ℤ} (hL : 0 < L)
    (hl : -L < r) (hu : r < L) (he : r = L*q) : q = 0 := by
  by_contra h
  rcases lt_or_gt_of_ne h with hneg | hpos
  · have hh := mul_le_mul_of_nonneg_left (show q ≤ -1 by omega) (le_of_lt hL)
    rw [mul_neg,mul_one] at hh
    omega
  · have hh := mul_le_mul_of_nonneg_left (show 1 ≤ q by omega) (le_of_lt hL)
    rw [mul_one] at hh
    omega

/-- No-carry rigidity for the affine-pattern relation at an intermediate site. -/
theorem affine_no_carry {s p U L i j k u v w : ℤ}
    (hs : 0 ≤ s) (hp : 0 ≤ p) (hps : p ≤ s) (hU : 0 ≤ U)
    (hu : 0 ≤ u ∧ u ≤ U) (hv : 0 ≤ v ∧ v ≤ U)
    (hw : 0 ≤ w ∧ w ≤ U) (hL : s*U < L)
    (h : p*((L*k+w)-(L*i+u)) = s*((L*j+v)-(L*i+u))) :
    p*(k-i) = s*(j-i) ∧ p*(w-u) = s*(v-u) := by
  let r := s*(v-u)-p*(w-u)
  let q := p*(k-i)-s*(j-i)
  have he : r = L*q := by
    dsimp [r,q]
    linear_combination -h
  have hLpos : 0 < L := lt_of_le_of_lt (mul_nonneg hs hU) hL
  have hvL := mul_le_mul_of_nonneg_left hv.2 hs
  have hwL := mul_le_mul_of_nonneg_left hw.2 hp
  have huL := mul_le_mul_of_nonneg_left hu.2 (sub_nonneg.mpr hps)
  have hv0 := mul_nonneg hs hv.1
  have hw0 := mul_nonneg hp hw.1
  have hu0 := mul_nonneg (sub_nonneg.mpr hps) hu.1
  have hrL : -L < r := by dsimp [r]; nlinarith
  have hrU : r < L := by dsimp [r]; nlinarith
  have hq := no_carry hLpos hrL hrU he
  have hr : r = 0 := by rw [he,hq,mul_zero]
  dsimp [r] at hr
  dsimp [q] at hq
  exact ⟨sub_eq_zero.mp hq, (sub_eq_zero.mp hr).symm⟩

def seedC : List Nat := [0,1,3,4,10,11,13,14,36,37,39,40,45,46,48,49]
def seedT : List Nat := [0,1,3,4,9,12,13,16,33,34,43,44,47,48]

def freeTest (l : List Nat) : Bool :=
  l.all fun a => l.all fun b => !(decide (a < b) && l.contains (2*b-a))

def coverTest (C T : List Nat) : Bool :=
  (List.range 99).all fun y => C.any fun b => T.any fun a => decide (2*b = y+a)

theorem freeTest_sound {l : List Nat} (h : freeTest l = true) :
    ∀ a ∈ l, ∀ b ∈ l, a < b → 2*b-a ∉ l := by
  unfold freeTest at h
  intro a ha b hb hab hbad
  have h1 := (List.all_eq_true.mp h) a ha
  have h2 := (List.all_eq_true.mp h1) b hb
  simp [hab,hbad] at h2

theorem coverTest_sound {C T : List Nat} (h : coverTest C T = true) :
    ∀ y < 99, ∃ a ∈ T, ∃ b ∈ C, 2*b = y+a := by
  unfold coverTest at h
  intro y hy
  have h1 := (List.all_eq_true.mp h) y (List.mem_range.mpr hy)
  obtain ⟨b,hb,h2⟩ := List.any_eq_true.mp h1
  obtain ⟨a,ha,h3⟩ := List.any_eq_true.mp h2
  exact ⟨a,ha,b,hb,of_decide_eq_true h3⟩

theorem seedC_free : ∀ a ∈ seedC, ∀ b ∈ seedC, a < b → 2*b-a ∉ seedC :=
  freeTest_sound (by decide)

theorem seedTx_free :
    ∀ a ∈ (27::seedT), ∀ b ∈ (27::seedT), a < b → 2*b-a ∉ (27::seedT) :=
  freeTest_sound (by decide)

theorem seedCC_cover : ∀ y < 99, ∃ a ∈ seedC, ∃ b ∈ seedC, 2*b = y+a :=
  coverTest_sound (by decide)

theorem seedCT_cover : ∀ y < 99, ∃ a ∈ seedT, ∃ b ∈ seedC, 2*b = y+a :=
  coverTest_sound (by decide)

#print axioms anchor_exact
#print axioms safe_anchor_exact
#print axioms fixed_midpoint_three
#print axioms last_blocked_pair
#print axioms affine_no_carry
#print axioms seedC_free
#print axioms seedTx_free
#print axioms seedCC_cover
#print axioms seedCT_cover

end APPrefixRank
