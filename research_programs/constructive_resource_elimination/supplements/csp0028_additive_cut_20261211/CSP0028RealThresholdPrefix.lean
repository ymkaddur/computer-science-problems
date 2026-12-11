import Mathlib.Data.Real.Basic
import Scientific.Inference.CSP0028FinitePrefixCut
import Scientific.Inference.CSP0028FiniteThresholdGrowth

/-!
NOT_RUN. Concrete real candidate integrating the previous padded residual
with threshold growth. The list carrier is exhaustive and without duplicates.
Positive paths instantiate the cross-cut condition; the floor is a scalar
certificate on the reference edge flows. No sorting or real stationary row for
the actual matrix is supplied. The reference stationary row, its rational
formation/cast, and the final entropy/risk proof remain separate obligations.
-/
namespace Scientific.Inference.CSP0028RealThresholdPrefix
open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift
open CSP0028FinitePrefixCut CSP0028FiniteThresholdGrowth

noncomputable section
universe u
variable {V : Type u}

local instance : ScalarOrder ℝ where
  zero_nonneg := le_rfl
  zero_lt_one := zero_lt_one
  add_nonneg := add_nonneg
  add_pos_left := add_pos_of_pos_of_nonneg
  add_pos_right := add_pos_of_nonneg_of_pos
  mul_nonneg := mul_nonneg
  mul_pos := mul_pos
  div_nonneg := div_nonneg
  div_pos := div_pos
  nonneg_of_pos := le_of_lt
  ne_zero_of_pos := ne_of_gt
  le_of_sub_nonneg := sub_nonneg.mp
  sub_nonneg := sub_nonneg.mpr
  sub_pos := sub_pos.mpr
  le_trans := le_trans
  add_le_add := add_le_add
  le_refl := le_refl
  le_total := le_total
  not_le_of_lt := fun h hn => (not_lt_of_ge hn) h

private theorem split_sum_filter (xs : List V) (p : V → Bool) (f : V → ℝ) :
    ssum (xs.filter p ++ xs.filter (fun i => !p i)) f = ssum xs f := by
  rw [ssum_append]
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    cases h : p i <;> simp [List.filter, h, ssum] at * <;> grind only

private theorem split_mem_filter (xs : List V) (p : V → Bool) (i : V) :
    i ∈ xs.filter p ++ xs.filter (fun i => !p i) ↔ i ∈ xs := by
  cases h : p i <;> simp [h]

private theorem split_row_filter (xs : List V) (p : V → Bool)
    (P : V → V → ℝ) (x : V → ℝ) (i : V) :
    row (xs.filter p ++ xs.filter (fun i => !p i)) P x i = row xs P x i :=
  split_sum_filter xs p (fun j => x j * P j i)

private theorem split_padded_filter (xs : List V) (p : V → Bool)
    (P : V → V → ℝ) (xi : V → ℝ) (z : ℝ) (H : Nat) :
    padded (xs.filter p ++ xs.filter (fun i => !p i)) P xi z H =
      padded xs P xi z H := by
  induction H with
  | zero => rfl
  | succ H ih =>
    funext i
    change z * xi i + (1-z) *
      row (xs.filter p ++ xs.filter (fun i => !p i)) P
        (padded (xs.filter p ++ xs.filter (fun i => !p i)) P xi z H) i =
      z * xi i + (1-z) * row xs P (padded xs P xi z H) i
    rw [ih, split_row_filter]

private theorem split_stochastic_filter (xs : List V) (p : V → Bool)
    (P : V → V → ℝ) (hP : Stochastic xs P) :
    Stochastic (xs.filter p ++ xs.filter (fun i => !p i)) P := by
  refine ⟨hP.1, ?_⟩
  intro i hi
  rw [split_sum_filter]
  exact hP.2 i ((split_mem_filter xs p i).mp hi)

private theorem split_probability_filter (xs : List V) (p : V → Bool)
    (x : V → ℝ) (hx : Probability xs x) :
    Probability (xs.filter p ++ xs.filter (fun i => !p i)) x := by
  refine ⟨?_, ?_⟩
  · intro i hi
    exact hx.1 i ((split_mem_filter xs p i).mp hi)
  · rw [split_sum_filter]
    exact hx.2

inductive PositivePath (xs : List V) (Q : V → V → ℝ) : V → V → Prop
  | here (i : V) (hi : i ∈ xs) : PositivePath xs Q i i
  | step {i j k : V} (hi : i ∈ xs) (hj : j ∈ xs)
      (hp : 0 < Q i j) (tail : PositivePath xs Q j k) :
      PositivePath xs Q i k

private theorem cross_path (xs : List V) (Q : V → V → ℝ)
    (p : V → Bool) {i j : V} (h : PositivePath xs Q i j) :
    p i = true → p j = false →
    ∃ a b, a ∈ xs ∧ b ∈ xs ∧ p a = true ∧ p b = false ∧ 0 < Q a b := by
  induction h with
  | here i hi =>
    intro h₁ h₂
    rw [h₁] at h₂
    contradiction
  | @step i j k hi hj hp tail ih =>
    intro h₁ h₂
    cases he : p j with
    | false => exact ⟨i,j,hi,hj,h₁,he,hp⟩
    | true => exact ih he h₂

private theorem sum_ge_member (xs : List V) (f : V → ℝ)
    (h : ∀ i, i ∈ xs → 0 ≤ f i) {i : V} (hi : i ∈ xs) : f i ≤ ssum xs f := by
  induction xs with
  | nil => simp at hi
  | cons a xs ih =>
    change f i ≤ f a + ssum xs f
    have htail : ∀ j, j ∈ xs → 0 ≤ f j := fun j hj => h j (by simp [hj])
    rcases List.mem_cons.mp hi with he | ht
    · subst i
      exact le_add_of_nonneg_right (ssum_nonneg xs f htail)
    · exact le_trans (ih htail ht) (le_add_of_nonneg_left (h a (by simp)))

private theorem cut_flow_floor (xs : List V) (p : V → Bool)
    (Q : V → V → ℝ) (sigma : V → ℝ) (f : ℝ)
    (hQ : Stochastic xs Q) (hsigma : Probability xs sigma)
    (hpath : ∀ i, i ∈ xs → ∀ j, j ∈ xs → PositivePath xs Q i j)
    (hfloor : ∀ i j, i ∈ xs → j ∈ xs → 0 < Q i j → f ≤ sigma i * Q i j)
    (hA : ∃ i, i ∈ xs ∧ p i = true)
    (hB : ∃ i, i ∈ xs ∧ p i = false) :
    f ≤ flow (xs.filter p) (xs.filter (fun i => !p i)) Q sigma := by
  obtain ⟨i,hi,hiP⟩ := hA
  obtain ⟨j,hj,hjP⟩ := hB
  obtain ⟨a,b,ha,hb,hap,hbp,hq⟩ := cross_path xs Q p (hpath i hi j hj) hiP hjP
  let A := xs.filter p
  let B := xs.filter (fun i => !p i)
  have haA : a ∈ A := by simp [A, ha, hap]
  have hbB : b ∈ B := by simp [B, hb, hbp]
  have hn : ∀ i, i ∈ A → ∀ j, j ∈ B → 0 ≤ sigma i * Q i j := by
    intro i hi j _
    have hix : i ∈ xs := (List.mem_filter.mp hi).1
    exact mul_nonneg (hsigma.1 i hix) (hQ.1 i j)
  calc
    f ≤ sigma a * Q a b := hfloor a b ha hb hq
    _ ≤ ssum B (fun j => sigma a * Q a j) := sum_ge_member B _ (hn a haA) hbB
    _ ≤ flow A B Q sigma := by
      unfold flow
      apply sum_ge_member A _ _ haA
      intro i hi
      exact ssum_nonneg B _ (hn i hi)

def level (tau : ℝ) (j : Nat) : ℝ := 1 + (j : ℝ) * tau
private noncomputable def flag (b sigma : V → ℝ) (tau : ℝ) (j : Nat) (i : V) : Bool :=
  decide (b i ≤ level tau j * sigma i)

private theorem flag_true (b sigma : V → ℝ) (tau : ℝ) (j : Nat) (i : V) :
    flag b sigma tau j i = true ↔ b i ≤ level tau j * sigma i := by
  simp [flag]

private theorem flag_false (b sigma : V → ℝ) (tau : ℝ) (j : Nat) (i : V) :
    flag b sigma tau j i = false ↔ level tau j * sigma i < b i := by
  simp [flag, not_le]

private theorem level_succ (tau : ℝ) (j : Nat) :
    level tau (j+1) = level tau j + tau := by
  unfold level
  rw [Nat.cast_succ]
  grind only

/-- Principal finite real threshold certificate on an actual padded law.
    hmargin and hmargin0 are elementary *scalar* slack conditions; they do
    not assume the comparison or the desired reader inequality. -/
theorem real_padded_coordinate_bound (xs : List V)
    (hn : xs.Nodup) (hc : ∀ i : V, i ∈ xs)
    (P Q : V → V → ℝ) (xi sigma : V → ℝ)
    (z ell upper tau f : ℝ) (H : Nat)
    (hz : 0 ≤ z) (hz1 : z ≤ 1) (hP : Stochastic xs P)
    (hxi : Probability xs xi) (hQ : Stochastic xs Q)
    (hsigma : Stationary xs Q sigma)
    (hpath : ∀ i, i ∈ xs → ∀ j, j ∈ xs → PositivePath xs Q i j)
    (hf : 0 < f)
    (hfloor : ∀ i j, i ∈ xs → j ∈ xs → 0 < Q i j → f ≤ sigma i * Q i j)
    (hell : 0 < ell) (hu : ell ≤ upper) (htau : 0 < tau)
    (hsize : ((xs.length-1 : Nat) : ℝ) * tau ≤ 1)
    (hmargin0 : 0 ≤ ell*tau-2*(upper-ell))
    (hmargin : decay (1-z) (H+1) < (ell*tau-2*(upper-ell))*f)
    (hin : ∀ i j, ell * Q i j ≤ reset P xi z i j)
    (hout : ∀ i j, reset P xi z i j ≤ upper * Q i j) :
    ∀ i, i ∈ xs → padded xs P xi z H i ≤ level tau (xs.length-1) * sigma i := by
  classical
  let b := padded xs P xi z H
  let p := flag b sigma tau
  have hb : Probability xs b := padded_probability xs P xi z hz hz1 hP hxi H
  have hx : xs ≠ [] := by
    intro h
    have hmass := hb.2
    rw [h] at hmass
    change (0 : ℝ) = 1 at hmass
    exact zero_ne_one hmass
  have hstart : ∃ i, i ∈ xs ∧ p 0 i = true := by
    by_contra hnone
    have hstrict : ∀ i, i ∈ xs → sigma i < b i := by
      intro i hi
      have hp : p 0 i = false := by
        cases hh : p 0 i with
        | false => rfl
        | true => exact False.elim (hnone ⟨i,hi,hh⟩)
      have hh := (flag_false b sigma tau 0 i).mp hp
      simpa [level] using hh
    have hnonneg : ∀ i, i ∈ xs → 0 ≤ b i - sigma i :=
      fun i hi => sub_nonneg.mpr (le_of_lt (hstrict i hi))
    have hpos : 0 < ssum xs (fun i => b i - sigma i) := by
      cases xs with
      | nil => exact False.elim (hx rfl)
      | cons i ys =>
        change 0 < (b i - sigma i) + ssum ys (fun j => b j - sigma j)
        exact add_pos_of_pos_of_nonneg (sub_pos.mpr (hstrict i (by simp)))
          (ssum_nonneg ys _ (fun j hj => hnonneg j (by simp [hj])))
    rw [ssum_sub, hb.2, hsigma.1.2, sub_self] at hpos
    exact (lt_irrefl (0 : ℝ)) hpos
  have hmono : ∀ j i, i ∈ xs → p j i = true → p (j+1) i = true := by
    intro j i hi hp
    apply (flag_true b sigma tau (j+1) i).mpr
    have hle : level tau j ≤ level tau (j+1) := by
      rw [level_succ]
      exact le_add_of_nonneg_right (le_of_lt htau)
    exact le_trans ((flag_true b sigma tau j i).mp hp)
      (mul_le_mul_of_nonneg_right hle (hsigma.1.1 i hi))
  have hnonempty : ∀ j, ∃ i, i ∈ xs ∧ p j i = true := by
    intro j
    induction j with
    | zero => exact hstart
    | succ j ih =>
      obtain ⟨i,hi,hh⟩ := ih
      exact ⟨i,hi,hmono j i hi hh⟩
  have hstep : ∀ j, j < xs.length-1 →
      (∃ i, i ∈ xs ∧ p j i = false) →
      ∃ i, i ∈ xs ∧ p j i = false ∧ p (j+1) i = true := by
    intro j hj hB
    by_contra hnxt
    let A := xs.filter (p j)
    let B := xs.filter (fun i => !p j i)
    let l := level tau j
    let h := level tau (j+1)
    let F := flow A B Q sigma
    let rho := decay (1-z) (H+1)
    have hF : f ≤ F := cut_flow_floor xs (p j) Q sigma f hQ
      hsigma.1 hpath hfloor (hnonempty j) hB
    have hFn : 0 ≤ F := le_trans (le_of_lt hf) hF
    have hlj : 0 ≤ l := by
      unfold l level
      exact add_nonneg zero_le_one (mul_nonneg (Nat.cast_nonneg j) (le_of_lt htau))
    have hhj : 0 ≤ h := by
      unfold h level
      exact add_nonneg zero_le_one (mul_nonneg (Nat.cast_nonneg _) (le_of_lt htau))
    have hlow : ∀ i, i ∈ A → b i ≤ l * sigma i := by
      intro i hi
      exact (flag_true b sigma tau j i).mp (List.mem_filter.mp hi).2
    have hhigh : ∀ i, i ∈ B → h * sigma i ≤ b i := by
      intro i hi
      have hxmem : i ∈ xs := (List.mem_filter.mp hi).1
      have hfalse : p j i = false := by simpa using (List.mem_filter.mp hi).2
      have hf2 : p (j+1) i = false := by
        cases he : p (j+1) i with
        | false => rfl
        | true => exact False.elim (hnxt ⟨i,hxmem,hfalse,he⟩)
      exact le_of_lt ((flag_false b sigma tau (j+1) i).mp hf2)
    have hpSplit : Stochastic (A++B) P := split_stochastic_filter xs (p j) P hP
    have hqSplit : Stochastic (A++B) Q := split_stochastic_filter xs (p j) Q hQ
    have hxiSplit : Probability (A++B) xi := split_probability_filter xs (p j) xi hxi
    have hsSplit : Probability (A++B) sigma := split_probability_filter xs (p j) sigma hsigma.1
    have hbSplit : Probability (A++B) b := split_probability_filter xs (p j) b hb
    have hstSplit : ∀ i, i ∈ A++B → row (A++B) Q sigma i = sigma i := by
      intro i hi
      change row (xs.filter (p j) ++ xs.filter (fun i => !p j i)) Q sigma i = sigma i
      rw [split_row_filter]
      exact hsigma.2 i (hc i)
    have hdefect := padded_defect_upper A B P xi z hz hz1 hpSplit hxiSplit H
    have hbEq : padded (A++B) P xi z H = b := split_padded_filter xs (p j) P xi z H
    rw [hbEq] at hdefect
    have hcut : (ell*h)*F ≤ (upper*l)*F + rho := by
      exact cut_step A B (reset P xi z) Q b sigma ell upper l h rho
        (reset_stochastic (A++B) P xi z hz hz1 hpSplit hxiSplit (fun i => hxi.1 i (hc i)))
        hqSplit hbSplit hsSplit hstSplit hlj hhj (le_of_lt hell)
        (le_trans (le_of_lt hell) hu)
        (fun i _ j _ => hin i j) (fun i _ j _ => hout i j)
        hlow hhigh hdefect
    have hjcast : (j : ℝ) ≤ ((xs.length-1 : Nat) : ℝ) :=
      Nat.cast_le.mpr (Nat.le_of_lt hj)
    have hl2 : l ≤ 2 := by
      unfold l level
      have hh := le_trans (mul_le_mul_of_nonneg_right hjcast (le_of_lt htau)) hsize
      calc
        1 + (j : ℝ) * tau ≤ 1 + 1 := add_le_add_left hh 1
        _ = 2 := by grind only
    have hcoef : ell*tau-2*(upper-ell) ≤ ell*h-upper*l := by
      have hh := mul_le_mul_of_nonneg_right hl2 (sub_nonneg.mpr hu)
      have hsucc : h = l + tau := level_succ tau j
      calc
        ell*tau-2*(upper-ell) ≤ ell*tau-l*(upper-ell) := sub_le_sub_left hh _
        _ = ell*h-upper*l := by rw [hsucc]; grind only
    have hle : (ell*tau-2*(upper-ell))*F ≤ rho := by
      calc
        _ ≤ (ell*h-upper*l)*F := mul_le_mul_of_nonneg_right hcoef hFn
        _ = (ell*h)*F-(upper*l)*F := by grind only
        _ ≤ rho := (sub_le_iff_le_add).mpr (by simpa [add_comm] using hcut)
    have hlt : rho < (ell*tau-2*(upper-ell))*F :=
      lt_of_lt_of_le hmargin (mul_le_mul_of_nonneg_left hF hmargin0)
    exact (not_lt_of_ge hle) hlt
  intro i hi
  exact (flag_true b sigma tau (xs.length-1) i).mp
    (cover_after xs p hstart hmono hstep i hi)

/- The reader transfer is a separate, purely linear step. It uses both the
   reader and its complement and therefore gives both signs without a TV or
   absolute-value import. -/
theorem coordinate_to_reader (xs : List V) (b sigma g : V → ℝ) (a : ℝ)
    (hb : Probability xs b) (hs : Probability xs sigma)
    (ha : 0 ≤ a)
    (hg : ∀ i, i ∈ xs → 0 ≤ g i ∧ g i ≤ 1)
    (hcoord : ∀ i, i ∈ xs → b i ≤ (1+a)*sigma i) :
    dot xs b g ≤ dot xs sigma g + a ∧ dot xs sigma g ≤ dot xs b g + a := by
  have forward (k : V → ℝ) (hk : ∀ i, i ∈ xs → 0 ≤ k i ∧ k i ≤ 1) :
      dot xs b k ≤ dot xs sigma k + a := by
    have hpair : dot xs b k ≤ (1+a)*dot xs sigma k := by
      unfold dot
      rw [← ssum_scale]
      apply ssum_mono
      intro i hi
      calc
        b i * k i ≤ ((1+a)*sigma i)*k i :=
          mul_le_mul_of_nonneg_right (hcoord i hi) (hk i hi).1
        _ = (1+a)*(sigma i*k i) := by grind only
    have hmean := (dot_interval xs sigma k 0 1 hs
      (fun i hi => (hk i hi).1) (fun i hi => (hk i hi).2)).2
    calc
      dot xs b k ≤ (1+a)*dot xs sigma k := hpair
      _ = dot xs sigma k + a*dot xs sigma k := by grind only
      _ ≤ dot xs sigma k + a := by
        apply add_le_add_left
        simpa using (mul_le_mul_of_nonneg_left hmean ha)
  have hcomp (x : V → ℝ) (hx : Probability xs x) :
      dot xs x (fun i => 1-g i) = 1-dot xs x g := by
    rw [dot_sub]
    unfold dot
    have he : ssum xs (fun i => x i * 1) = 1 := by
      rw [ssum_mul_right, hx.2]
      simp
    rw [he]
  refine ⟨forward g hg, ?_⟩
  have he := forward (fun i => 1-g i) (fun i hi =>
    ⟨sub_nonneg.mpr (hg i hi).2, sub_le_self 1 (hg i hi).1⟩)
  rw [hcomp b hb, hcomp sigma hs] at he
  have hdiff := add_le_add_right he (dot xs b g + dot xs sigma g - 1)
  have hleft : 1 - dot xs b g + (dot xs b g + dot xs sigma g - 1) =
      dot xs sigma g := by grind only
  have hright : 1 - dot xs sigma g + a +
      (dot xs b g + dot xs sigma g - 1) = dot xs b g + a := by grind only
  simpa only [hleft, hright] using hdiff

/-- Actual padded reader comparison with the combinatorial growth step,
    positive-path crossing and finite residual all inside the conclusion.
    No stationary real row for P is supplied. -/
theorem real_padded_reader_bound (xs : List V)
    (hn : xs.Nodup) (hc : ∀ i : V, i ∈ xs)
    (P Q : V → V → ℝ) (xi sigma g : V → ℝ)
    (z ell upper tau f : ℝ) (H : Nat)
    (hz : 0 ≤ z) (hz1 : z ≤ 1) (hP : Stochastic xs P)
    (hxi : Probability xs xi) (hQ : Stochastic xs Q)
    (hsigma : Stationary xs Q sigma)
    (hpath : ∀ i, i ∈ xs → ∀ j, j ∈ xs → PositivePath xs Q i j)
    (hf : 0 < f)
    (hfloor : ∀ i j, i ∈ xs → j ∈ xs → 0 < Q i j → f ≤ sigma i * Q i j)
    (hell : 0 < ell) (hu : ell ≤ upper) (htau : 0 < tau)
    (hsize : ((xs.length-1 : Nat) : ℝ) * tau ≤ 1)
    (hmargin0 : 0 ≤ ell*tau-2*(upper-ell))
    (hmargin : decay (1-z) (H+1) < (ell*tau-2*(upper-ell))*f)
    (hin : ∀ i j, ell * Q i j ≤ reset P xi z i j)
    (hout : ∀ i j, reset P xi z i j ≤ upper * Q i j)
    (hg : ∀ i, i ∈ xs → 0 ≤ g i ∧ g i ≤ 1) :
    dot xs (padded xs P xi z H) g ≤
      dot xs sigma g + ((xs.length-1 : Nat) : ℝ)*tau ∧
    dot xs sigma g ≤
      dot xs (padded xs P xi z H) g + ((xs.length-1 : Nat) : ℝ)*tau := by
  have hcoord := real_padded_coordinate_bound xs hn hc P Q xi sigma z ell upper tau f H
    hz hz1 hP hxi hQ hsigma hpath hf hfloor hell hu htau hsize
    hmargin0 hmargin hin hout
  exact coordinate_to_reader xs (padded xs P xi z H) sigma g
    (((xs.length-1 : Nat) : ℝ)*tau)
    (padded_probability xs P xi z hz hz1 hP hxi H) hsigma.1
    (mul_nonneg (Nat.cast_nonneg _) (le_of_lt htau)) hg
    (by simpa only [level] using hcoord)

#print axioms real_padded_reader_bound

end
end Scientific.Inference.CSP0028RealThresholdPrefix
