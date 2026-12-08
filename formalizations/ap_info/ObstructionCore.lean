import Mathlib.Data.Rat.Lemmas
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

/-! Independent rational-coordinate formalisation of the unthinned EBlock obstruction.
The definitions are aligned with TiltedTowerTheory.lean, commit 9cb3ee91.
No imports from the atlas are executed. -/
namespace EBlockObstruction

abbrev Point := ℚ × ℚ

def halfMod (u : ℚ) : ℚ := if u < 1/2 then u else u - 1/2

def EBlock (γ : ℚ) (p : Point) : Prop :=
  (0 ≤ p.1 ∧ p.1 < 1) ∧ (0 ≤ p.2 ∧ p.2 < 1) ∧ p.2 < 3/4 ∧
  if p.2 < 1/4 then halfMod p.1 < min (1/4) (p.2+1/2-γ)
  else max 0 (p.2-γ) ≤ p.1 ∧ p.1 < 1/2

def Cong1 (x y z : ℚ) : Prop :=
  x+z=2*y ∨ x+z=2*y+1 ∨ x+z+1=2*y

def Cong3 (x y z : Point) : Prop := Cong1 x.1 y.1 z.1 ∧ Cong1 x.2 y.2 z.2

def distSq (x z : Point) : ℚ := (x.1-z.1)^2+(x.2-z.2)^2

def HasPotential (γ M : ℚ) (f : Point → ℚ) : Prop :=
  (∀ x, EBlock γ x → 0 ≤ f x) ∧
  (∀ x, EBlock γ x → f x ≤ M) ∧
  (∀ x y z, EBlock γ x → EBlock γ y → EBlock γ z → Cong3 x y z →
    2*f y+distSq x z ≤ f x+f z)

def up (e : ℚ) (n : ℕ) : Point :=
  (if n%2=0 then 21/60 else 1/60, 1/4+((2:ℚ)^n-1)*e)

def down (e : ℚ) (n : ℕ) : Point :=
  (if n%2=0 then 41/60 else 1/60, 1/4-(2:ℚ)^n*e)

theorem high_mem {γ s u : ℚ} (hg : 1/4 ≤ γ) (hs : 1/4 ≤ s ∧ s ≤ 1/4+1/60)
    (hu : u=21/60 ∨ u=1/60) : EBlock γ (u,s) := by
  rcases hu with rfl | rfl <;>
    simp only [EBlock, not_lt.mpr hs.1, if_false, max_le_iff] <;>
    norm_num <;> constructor <;> try linarith
  all_goals
    repeat' constructor
    all_goals linarith

theorem low_mem {γ s u : ℚ} (hg : γ ≤ 1/2) (hs : 1/4-1/60 ≤ s ∧ s < 1/4)
    (hu : u=41/60 ∨ u=1/60) : EBlock γ (u,s) := by
  rcases hu with rfl | rfl <;>
    simp only [EBlock, hs.2, if_true, halfMod, lt_min_iff] <;>
    norm_num <;> constructor <;> try linarith
  all_goals
    repeat' constructor
    all_goals linarith

theorem up_mem {γ e : ℚ} {n : ℕ} (hg : 1/4 ≤ γ) (he : 0 < e)
    (hb : (2:ℚ)^n*e ≤ 1/60) : EBlock γ (up e n) := by
  have hp : (1:ℚ) ≤ (2:ℚ)^n := one_le_pow₀ (by norm_num)
  apply high_mem hg
  · constructor
    · have h := mul_nonneg (sub_nonneg.mpr hp) he.le
      linarith
    · nlinarith
  · split <;> simp

theorem down_mem {γ e : ℚ} {n : ℕ} (hg : γ ≤ 1/2) (he : 0 < e)
    (hb : (2:ℚ)^n*e ≤ 1/60) : EBlock γ (down e n) := by
  have hp : (0:ℚ) < (2:ℚ)^n := pow_pos (by norm_num) _
  apply low_mem hg
  · constructor
    · linarith
    · have h := mul_pos hp he
      linarith
  · split <;> simp

theorem up_mid (e : ℚ) (n : ℕ) :
    Cong3 (up e (n+1)) (up e n) (down e 0) := by
  constructor
  · by_cases h : n%2=0
    · have h' : (n+1)%2 ≠ 0 := by omega
      norm_num [Cong1,up,down,h,h']
    · have h' : (n+1)%2=0 := by omega
      norm_num [Cong1,up,down,h,h']
  · left
    simp only [up,down,pow_succ,pow_zero]
    ring

theorem down_mid (e : ℚ) (n : ℕ) :
    Cong3 (down e (n+1)) (down e n) (up e 0) := by
  constructor
  · by_cases h : n%2=0
    · have h' : (n+1)%2 ≠ 0 := by omega
      norm_num [Cong1,up,down,h,h']
    · have h' : (n+1)%2=0 := by omega
      norm_num [Cong1,up,down,h,h']
  · left
    simp only [up,down,pow_succ,pow_zero]
    ring

theorem up_sep (e : ℚ) (n : ℕ) :
    (1:ℚ)/9 ≤ distSq (up e (n+1)) (down e 0) := by
  have hv := sq_nonneg ((up e (n+1)).2-(down e 0).2)
  have hh : (1:ℚ)/9 ≤ ((up e (n+1)).1-(down e 0).1)^2 := by
    by_cases h : (n+1)%2=0 <;> norm_num [up,down,h]
  unfold distSq
  linarith

theorem down_sep (e : ℚ) (n : ℕ) :
    (1:ℚ)/9 ≤ distSq (down e (n+1)) (up e 0) := by
  have hv := sq_nonneg ((down e (n+1)).2-(up e 0).2)
  have hh : (1:ℚ)/9 ≤ ((down e (n+1)).1-(up e 0).1)^2 := by
    by_cases h : (n+1)%2=0 <;> norm_num [up,down,h]
  unfold distSq
  linarith

theorem sum_growth (g : ℕ → ℚ) (h : ℕ)
    (hs : ∀ i<h, 2*g i-g 0+2/9 ≤ g (i+1)) :
    g 0+((2:ℚ)^h-1)*(2/9) ≤ g h := by
  induction h with
  | zero => norm_num
  | succ h ih =>
    have h₁ := ih (fun i hi => hs i (by omega))
    have h₂ := hs h (by omega)
    rw [pow_succ]
    linarith

theorem finite_obstruction {γ M : ℚ} (hg : 1/4 ≤ γ ∧ γ ≤ 1/2)
    {f : Point → ℚ} (hf : HasPotential γ M f)
    (h : ℕ) {e : ℚ} (he : 0<e) (hb : (2:ℚ)^h*e ≤ 1/60) :
    ((2:ℚ)^h-1)/9 ≤ M := by
  have hbound : ∀ n≤h, (2:ℚ)^n*e ≤ 1/60 := by
    intro n hn
    exact (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) hn) he.le).trans hb
  have hp : ∀ n≤h, EBlock γ (up e n) := fun n hn => up_mem hg.1 he (hbound n hn)
  have hq : ∀ n≤h, EBlock γ (down e n) := fun n hn => down_mem hg.2 he (hbound n hn)
  let g : ℕ → ℚ := fun n => f (up e n)+f (down e n)
  have hs : ∀ i<h, 2*g i-g 0+2/9 ≤ g (i+1) := by
    intro i hi
    have hu := hf.2.2 _ _ _ (hp (i+1) (by omega)) (hp i (by omega)) (hq 0 (by omega)) (up_mid e i)
    have hd := hf.2.2 _ _ _ (hq (i+1) (by omega)) (hq i (by omega)) (hp 0 (by omega)) (down_mid e i)
    have u := up_sep e i
    have d := down_sep e i
    dsimp [g]
    linarith
  have hgrow := sum_growth g h hs
  have h₁ := hf.1 _ (hp 0 (by omega))
  have h₂ := hf.1 _ (hq 0 (by omega))
  have h₃ := hf.2.1 _ (hp h le_rfl)
  have h₄ := hf.2.1 _ (hq h le_rfl)
  dsimp [g] at hgrow
  linarith

theorem nat_succ_le_power (h : ℕ) : (h:ℚ)+1 ≤ (2:ℚ)^h := by
  induction h with
  | zero => norm_num
  | succ h ih =>
    push_cast
    rw [pow_succ]
    have hn : (0:ℚ) ≤ h := Nat.cast_nonneg _
    linarith

theorem no_bounded_potential {γ M : ℚ} (hg : 1/4 ≤ γ ∧ γ ≤ 1/2) (f : Point → ℚ) :
    ¬ HasPotential γ M f := by
  intro hf
  obtain ⟨h,hh⟩ := exists_nat_gt (9*M)
  have hp : (0:ℚ)<(2:ℚ)^h := pow_pos (by norm_num) _
  let e : ℚ := (60*(2:ℚ)^h)⁻¹
  have hden : 0<60*(2:ℚ)^h := mul_pos (by norm_num) hp
  have he : 0<e := inv_pos.mpr hden
  have hb : (2:ℚ)^h*e ≤ 1/60 := by
    dsimp [e]
    rw [mul_inv_le_iff₀ hden]
    ring_nf
    exact le_rfl
  have hfin := finite_obstruction hg hf h he hb
  have hn := nat_succ_le_power h
  linarith

#print axioms high_mem
#print axioms low_mem
#print axioms up_mid
#print axioms down_mid
#print axioms up_sep
#print axioms down_sep
#print axioms finite_obstruction
#print axioms no_bounded_potential

end EBlockObstruction
