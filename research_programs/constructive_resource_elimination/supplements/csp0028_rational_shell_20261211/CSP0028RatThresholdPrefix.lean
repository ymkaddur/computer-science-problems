import Init.GrindInstances.Ring.Rat
import Scientific.Inference.CSP0028FinitePrefixCut
import Scientific.Inference.CSP0028FiniteThresholdGrowth

/-!
NOT_RUN. Rational specialization of the preceding real threshold proof,
using only Lean core Rat and the same finite cut/residual and cover-growth
modules. Scalar API names inspected in the exact pinned Lean source
819816b2e0a3bf405af45ae5c7af2491d8f5bee6. This is not a kernel receipt.
The reference formation and finite real trajectory shell are independent
obligations; no correctness of a rationalized null is assumed.
-/
namespace Scientific.Inference.CSP0028RatThresholdPrefix
open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift
open CSP0028FinitePrefixCut CSP0028FiniteThresholdGrowth

noncomputable section
universe u
variable {V : Type u}

private theorem zero_le_one : (0 : Rat) ≤ 1 := by decide
private theorem le_trans {a b c : Rat} (h : a ≤ b) (k : b ≤ c) : a ≤ c :=
  Rat.le_trans h k
private theorem le_of_lt {a b : Rat} (h : a < b) : a ≤ b := Rat.le_of_lt h
private theorem not_lt_of_ge {a b : Rat} (h : b ≤ a) : ¬ a < b := Rat.not_lt.mpr h
private theorem lt_of_lt_of_le {a b c : Rat} (h : a < b) (k : b ≤ c) : a < c :=
  Rat.not_le.mp (fun hca => Rat.not_le.mpr h (Rat.le_trans k hca))
private theorem add_le_add_left {a b : Rat} (h : a ≤ b) (c : Rat) : c+a ≤ c+b :=
  Rat.add_le_add_left.mpr h
private theorem add_le_add_right {a b : Rat} (h : a ≤ b) (c : Rat) : a+c ≤ b+c :=
  Rat.add_le_add_right.mpr h
private theorem add_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a+b :=
  Rat.add_nonneg ha hb
private theorem mul_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b :=
  Rat.mul_nonneg ha hb
private theorem mul_le_mul_of_nonneg_left {a b c : Rat} (h : a ≤ b) (hc : 0 ≤ c) :
    c*a ≤ c*b := Rat.mul_le_mul_of_nonneg_left h hc
private theorem mul_le_mul_of_nonneg_right {a b c : Rat} (h : a ≤ b) (hc : 0 ≤ c) :
    a*c ≤ b*c := Rat.mul_le_mul_of_nonneg_right h hc
private theorem le_add_of_nonneg_right {a b : Rat} (hb : 0 ≤ b) : a ≤ a+b := by
  have hh := add_le_add_left hb a
  simpa only [Rat.add_zero] using hh
private theorem le_add_of_nonneg_left {a b : Rat} (ha : 0 ≤ a) : b ≤ a+b := by
  have hh := add_le_add_right ha b
  simpa only [Rat.zero_add] using hh
private theorem add_pos_of_pos_of_nonneg {a b : Rat} (ha : 0 < a) (hb : 0 ≤ b) :
    0 < a+b := lt_of_lt_of_le ha (le_add_of_nonneg_right hb)
private theorem add_pos_of_nonneg_of_pos {a b : Rat} (ha : 0 ≤ a) (hb : 0 < b) :
    0 < a+b := lt_of_lt_of_le hb (le_add_of_nonneg_left ha)
private theorem sub_le_sub_left {a b : Rat} (hab : a ≤ b) (c : Rat) : c-b ≤ c-a := by
  have h := add_le_add_left (Rat.neg_le_neg hab) c
  simpa only [Rat.sub_eq_add_neg] using h
private theorem sub_le_self (a : Rat) {b : Rat} (hb : 0 ≤ b) : a-b ≤ a :=
  Rat.sub_right_le_iff_le_add.mpr (le_add_of_nonneg_right hb)
private theorem inv_nonneg {a : Rat} (h : 0 ≤ a) : 0 ≤ a⁻¹ := by
  rcases Rat.le_iff_eq_or_lt.mp h with he | hp
  · rw [← he, Rat.inv_zero]
    exact Rat.le_refl
  · exact Rat.le_of_lt (Rat.inv_pos.mpr hp)

def ratOrder : ScalarOrder Rat where
  zero_nonneg := Rat.le_refl
  zero_lt_one := by decide
  add_nonneg := Rat.add_nonneg
  add_pos_left := add_pos_of_pos_of_nonneg
  add_pos_right := add_pos_of_nonneg_of_pos
  mul_nonneg := Rat.mul_nonneg
  mul_pos := Rat.mul_pos
  div_nonneg := by
    intro a b ha hb
    rw [Rat.div_def]
    exact Rat.mul_nonneg ha (inv_nonneg hb)
  div_pos := by
    intro a b ha hb
    rw [Rat.div_def]
    exact Rat.mul_pos ha (Rat.inv_pos.mpr hb)
  nonneg_of_pos := Rat.le_of_lt
  ne_zero_of_pos := by
    intro a ha he
    rw [he] at ha
    exact Rat.lt_irrefl ha
  le_of_sub_nonneg := fun {a b} h => (Rat.le_iff_sub_nonneg a b).mpr h
  sub_nonneg := fun {a b} h => (Rat.le_iff_sub_nonneg a b).mp h
  sub_pos := fun {a b} h => (Rat.lt_iff_sub_pos a b).mp h
  le_trans := Rat.le_trans
  add_le_add := fun h k => Rat.le_trans (add_le_add_right h _) (add_le_add_left k _)
  le_refl := fun _ => Rat.le_refl
  le_total := fun _ _ => Rat.le_total
  not_le_of_lt := Rat.not_le.mpr

local instance : ScalarOrder Rat := ratOrder

private theorem split_sum_filter (xs : List V) (p : V → Bool) (f : V → Rat) :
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
    (P : V → V → Rat) (x : V → Rat) (i : V) :
    row (xs.filter p ++ xs.filter (fun i => !p i)) P x i = row xs P x i :=
  split_sum_filter xs p (fun j => x j * P j i)

private theorem split_padded_filter (xs : List V) (p : V → Bool)
    (P : V → V → Rat) (xi : V → Rat) (z : Rat) (H : Nat) :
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
    (P : V → V → Rat) (hP : Stochastic xs P) :
    Stochastic (xs.filter p ++ xs.filter (fun i => !p i)) P := by
  refine ⟨hP.1, ?_⟩
  intro i hi
  rw [split_sum_filter]
  exact hP.2 i ((split_mem_filter xs p i).mp hi)

private theorem split_probability_filter (xs : List V) (p : V → Bool)
    (x : V → Rat) (hx : Probability xs x) :
    Probability (xs.filter p ++ xs.filter (fun i => !p i)) x := by
  refine ⟨?_, ?_⟩
  · intro i hi
    exact hx.1 i ((split_mem_filter xs p i).mp hi)
  · rw [split_sum_filter]
    exact hx.2

inductive PositivePath (xs : List V) (Q : V → V → Rat) : V → V → Prop
  | here (i : V) (hi : i ∈ xs) : PositivePath xs Q i i
  | step {i j k : V} (hi : i ∈ xs) (hj : j ∈ xs)
      (hp : 0 < Q i j) (tail : PositivePath xs Q j k) :
      PositivePath xs Q i k

private theorem cross_path (xs : List V) (Q : V → V → Rat)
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

private theorem sum_ge_member (xs : List V) (f : V → Rat)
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
    (Q : V → V → Rat) (sigma : V → Rat) (f : Rat)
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

def level (tau : Rat) (j : Nat) : Rat := 1 + (j : Rat) * tau
private noncomputable def flag (b sigma : V → Rat) (tau : Rat) (j : Nat) (i : V) : Bool :=
  decide (b i ≤ level tau j * sigma i)

private theorem flag_true (b sigma : V → Rat) (tau : Rat) (j : Nat) (i : V) :
    flag b sigma tau j i = true ↔ b i ≤ level tau j * sigma i := by
  simp [flag]

private theorem flag_false (b sigma : V → Rat) (tau : Rat) (j : Nat) (i : V) :
    flag b sigma tau j i = false ↔ level tau j * sigma i < b i := by
  simp [flag, Rat.not_le]

private theorem level_succ (tau : Rat) (j : Nat) :
    level tau (j+1) = level tau j + tau := by
  unfold level
  rw [Rat.natCast_add]
  grind only

/-- Principal finite rational threshold certificate on an actual padded law.
    hmargin and hmargin0 are elementary *scalar* slack conditions; they do
    not assume the comparison or the desired reader inequality. -/
theorem rat_padded_coordinate_bound (xs : List V)
    (hc : ∀ i : V, i ∈ xs)
    (P Q : V → V → Rat) (xi sigma : V → Rat)
    (z ell upper tau f : Rat) (H : Nat)
    (hz : 0 ≤ z) (hz1 : z ≤ 1) (hP : Stochastic xs P)
    (hxi : Probability xs xi) (hQ : Stochastic xs Q)
    (hsigma : Stationary xs Q sigma)
    (hpath : ∀ i, i ∈ xs → ∀ j, j ∈ xs → PositivePath xs Q i j)
    (hf : 0 < f)
    (hfloor : ∀ i j, i ∈ xs → j ∈ xs → 0 < Q i j → f ≤ sigma i * Q i j)
    (hell : 0 < ell) (hu : ell ≤ upper) (htau : 0 < tau)
    (hsize : ((xs.length-1 : Nat) : Rat) * tau ≤ 1)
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
    change (0 : Rat) = 1 at hmass
    exact (show (0 : Rat) ≠ 1 by decide) hmass
  have hstart : ∃ i, i ∈ xs ∧ p 0 i = true := by
    by_cases hnone : ∃ i, i ∈ xs ∧ p 0 i = true
    · exact hnone
    · exfalso
      have hstrict : ∀ i, i ∈ xs → sigma i < b i := by
        intro i hi
        have hp : p 0 i = false := by
          cases hh : p 0 i with
          | false => rfl
          | true => exact False.elim (hnone ⟨i,hi,hh⟩)
        have hh := (flag_false b sigma tau 0 i).mp hp
        simpa [level, Rat.add_zero, Rat.zero_mul, Rat.one_mul] using hh
      have hnonneg : ∀ i, i ∈ xs → 0 ≤ b i - sigma i :=
        fun i hi => (Rat.le_iff_sub_nonneg _ _).mp (le_of_lt (hstrict i hi))
      have hpos : 0 < ssum xs (fun i => b i - sigma i) := by
        cases xs with
        | nil => exact False.elim (hx rfl)
        | cons i ys =>
          change 0 < (b i - sigma i) + ssum ys (fun j => b j - sigma j)
          exact add_pos_of_pos_of_nonneg ((Rat.lt_iff_sub_pos _ _).mp (hstrict i (by simp)))
            (ssum_nonneg ys _ (fun j hj => hnonneg j (by simp [hj])))
      rw [ssum_sub, hb.2, hsigma.1.2, Rat.sub_self] at hpos
      exact Rat.lt_irrefl hpos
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
    by_cases hnxt : ∃ i, i ∈ xs ∧ p j i = false ∧ p (j+1) i = true
    · exact hnxt
    · exfalso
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
        exact add_nonneg zero_le_one (mul_nonneg (Rat.natCast_nonneg (a := j)) (le_of_lt htau))
      have hhj : 0 ≤ h := by
        unfold h level
        exact add_nonneg zero_le_one (mul_nonneg Rat.natCast_nonneg (le_of_lt htau))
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
      have hjcast : (j : Rat) ≤ ((xs.length-1 : Nat) : Rat) :=
        Rat.natCast_le_natCast.mpr (Nat.le_of_lt hj)
      have hl2 : l ≤ 2 := by
        unfold l level
        have hh := le_trans (mul_le_mul_of_nonneg_right hjcast (le_of_lt htau)) hsize
        calc
          1 + (j : Rat) * tau ≤ 1 + 1 := add_le_add_left hh 1
          _ = 2 := by grind only
      have hcoef : ell*tau-2*(upper-ell) ≤ ell*h-upper*l := by
        have hh := mul_le_mul_of_nonneg_right hl2 ((Rat.le_iff_sub_nonneg _ _).mp hu)
        have hsucc : h = l + tau := level_succ tau j
        calc
          ell*tau-2*(upper-ell) ≤ ell*tau-l*(upper-ell) := sub_le_sub_left hh _
          _ = ell*h-upper*l := by rw [hsucc]; grind only
      have hle : (ell*tau-2*(upper-ell))*F ≤ rho := by
        calc
          _ ≤ (ell*h-upper*l)*F := mul_le_mul_of_nonneg_right hcoef hFn
          _ = (ell*h)*F-(upper*l)*F := by grind only
          _ ≤ rho := (Rat.sub_right_le_iff_le_add).mpr (by simpa [Rat.add_comm] using hcut)
      have hlt : rho < (ell*tau-2*(upper-ell))*F :=
        lt_of_lt_of_le hmargin (mul_le_mul_of_nonneg_left hF hmargin0)
      exact (not_lt_of_ge hle) hlt
  intro i hi
  exact (flag_true b sigma tau (xs.length-1) i).mp
    (cover_after xs p hstart hmono hstep i hi)

/- The reader transfer is a separate, purely linear step. It uses both the
   reader and its complement and therefore gives both signs without a TV or
   absolute-value import. -/
theorem coordinate_to_reader (xs : List V) (b sigma g : V → Rat) (a : Rat)
    (hb : Probability xs b) (hs : Probability xs sigma)
    (ha : 0 ≤ a)
    (hg : ∀ i, i ∈ xs → 0 ≤ g i ∧ g i ≤ 1)
    (hcoord : ∀ i, i ∈ xs → b i ≤ (1+a)*sigma i) :
    dot xs b g ≤ dot xs sigma g + a ∧ dot xs sigma g ≤ dot xs b g + a := by
  have forward (k : V → Rat) (hk : ∀ i, i ∈ xs → 0 ≤ k i ∧ k i ≤ 1) :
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
  have hcomp (x : V → Rat) (hx : Probability xs x) :
      dot xs x (fun i => 1-g i) = 1-dot xs x g := by
    rw [dot_sub]
    unfold dot
    have he : ssum xs (fun i => x i * 1) = 1 := by
      rw [ssum_mul_right, hx.2]
      grind only
    rw [he]
  refine ⟨forward g hg, ?_⟩
  have he := forward (fun i => 1-g i) (fun i hi =>
    ⟨(Rat.le_iff_sub_nonneg _ _).mp (hg i hi).2, sub_le_self 1 (hg i hi).1⟩)
  rw [hcomp b hb, hcomp sigma hs] at he
  have hdiff := add_le_add_right he (dot xs b g + dot xs sigma g - 1)
  have hleft : 1 - dot xs b g + (dot xs b g + dot xs sigma g - 1) =
      dot xs sigma g := by grind only
  have hright : 1 - dot xs sigma g + a +
      (dot xs b g + dot xs sigma g - 1) = dot xs b g + a := by grind only
  simpa only [hleft, hright] using hdiff

/-- Actual padded reader comparison with the combinatorial growth step,
    positive-path crossing and finite residual all inside the conclusion.
    No stationary row for P is supplied. -/
theorem rat_padded_reader_bound (xs : List V)
    (hc : ∀ i : V, i ∈ xs)
    (P Q : V → V → Rat) (xi sigma g : V → Rat)
    (z ell upper tau f : Rat) (H : Nat)
    (hz : 0 ≤ z) (hz1 : z ≤ 1) (hP : Stochastic xs P)
    (hxi : Probability xs xi) (hQ : Stochastic xs Q)
    (hsigma : Stationary xs Q sigma)
    (hpath : ∀ i, i ∈ xs → ∀ j, j ∈ xs → PositivePath xs Q i j)
    (hf : 0 < f)
    (hfloor : ∀ i j, i ∈ xs → j ∈ xs → 0 < Q i j → f ≤ sigma i * Q i j)
    (hell : 0 < ell) (hu : ell ≤ upper) (htau : 0 < tau)
    (hsize : ((xs.length-1 : Nat) : Rat) * tau ≤ 1)
    (hmargin0 : 0 ≤ ell*tau-2*(upper-ell))
    (hmargin : decay (1-z) (H+1) < (ell*tau-2*(upper-ell))*f)
    (hin : ∀ i j, ell * Q i j ≤ reset P xi z i j)
    (hout : ∀ i j, reset P xi z i j ≤ upper * Q i j)
    (hg : ∀ i, i ∈ xs → 0 ≤ g i ∧ g i ≤ 1) :
    dot xs (padded xs P xi z H) g ≤
      dot xs sigma g + ((xs.length-1 : Nat) : Rat)*tau ∧
    dot xs sigma g ≤
      dot xs (padded xs P xi z H) g + ((xs.length-1 : Nat) : Rat)*tau := by
  have hcoord := rat_padded_coordinate_bound xs hc P Q xi sigma z ell upper tau f H
    hz hz1 hP hxi hQ hsigma hpath hf hfloor hell hu htau hsize
    hmargin0 hmargin hin hout
  exact coordinate_to_reader xs (padded xs P xi z H) sigma g
    (((xs.length-1 : Nat) : Rat)*tau)
    (padded_probability xs P xi z hz hz1 hP hxi H) hsigma.1
    (mul_nonneg Rat.natCast_nonneg (le_of_lt htau)) hg
    (by simpa only [level] using hcoord)

private theorem all_positive_escape (xs : List V) (leak : V → Prop)
    (edge : V → V → Prop) (h : ∀ i, leak i) : EscapeOrder leak edge xs := by
  induction xs generalizing leak with
  | nil => trivial
  | cons i ys ih =>
    exact ⟨h i, ih (fun j => leak j ∨ edge j i) (fun j => Or.inl (h j))⟩

private theorem path_preserve (xs : List V) (P Q : V → V → Rat)
    (hPQ : ∀ i j, 0 < P i j → 0 < Q i j)
    {i j : V} (h : PositivePath xs P i j) : PositivePath xs Q i j := by
  induction h with
  | here i hi => exact PositivePath.here i hi
  | @step i j k hi hj he tail ih =>
    exact PositivePath.step hi hj (hPQ i j he) ih

private theorem stationary_path_positive (xs : List V) (Q : V → V → Rat)
    (sigma : V → Rat) (hQ : Stochastic xs Q) (hs : Stationary xs Q sigma)
    {i j : V} (hp : PositivePath xs Q i j) :
    0 < sigma i → 0 < sigma j := by
  induction hp with
  | here i hi => exact fun h => h
  | @step i j k hi hj he tail ih =>
    intro hsi
    have hterm : 0 < sigma i * Q i j := Rat.mul_pos hsi he
    have hsum : sigma i * Q i j ≤ sigma j := by
      rw [← hs.2 j hj]
      exact sum_ge_member xs (fun x => sigma x * Q x j)
        (fun x hx => Rat.mul_nonneg (hs.1.1 x hx) (hQ.1 x j)) hi
    exact ih (lt_of_lt_of_le hterm hsum)

private theorem positive_floor (xs : List V) (w : V → Rat) :
    ∃ f : Rat, 0 < f ∧ ∀ i, i ∈ xs → 0 < w i → f ≤ w i := by
  induction xs with
  | nil =>
    refine ⟨1, by decide, ?_⟩
    intro i hi
    simp at hi
  | cons k ys ih =>
    obtain ⟨f,hf,hh⟩ := ih
    by_cases hk : 0 < w k
    · rcases Rat.le_total (a:=f) (b:=w k) with h | h
      · refine ⟨f,hf,?_⟩
        intro i hi hp
        rcases List.mem_cons.mp hi with he | he
        · subst i
          exact h
        · exact hh i he hp
      · refine ⟨w k,hk,?_⟩
        intro i hi hp
        rcases List.mem_cons.mp hi with he | he
        · subst i
          exact Rat.le_refl
        · exact Rat.le_trans h (hh i he hp)
    · refine ⟨f,hf,?_⟩
      intro i hi hp
      rcases List.mem_cons.mp hi with he | he
      · subst i
        exact False.elim (hk hp)
      · exact hh i he hp

private theorem positive_pair_floor (as bs : List V) (F : V → V → Rat) :
    ∃ f : Rat, 0 < f ∧
      ∀ i j, i ∈ as → j ∈ bs → 0 < F i j → f ≤ F i j := by
  induction as with
  | nil =>
    refine ⟨1, by decide, ?_⟩
    intro i j hi
    simp at hi
  | cons k ys ih =>
    obtain ⟨f,hf,hh⟩ := ih
    obtain ⟨d,hd,hk⟩ := positive_floor bs (F k)
    rcases Rat.le_total (a:=f) (b:=d) with h | h
    · refine ⟨f,hf,?_⟩
      intro i j hi hj hp
      rcases List.mem_cons.mp hi with he | he
      · subst i
        exact Rat.le_trans h (hk j hj hp)
      · exact hh i j he hj hp
    · refine ⟨d,hd,?_⟩
      intro i j hi hj hp
      rcases List.mem_cons.mp hi with he | he
      · subst i
        exact hk j hj hp
      · exact Rat.le_trans h (hh i j he hj hp)

/-- Form the actual rational reset reference and its positive edge-flow floor.
    No stationary solution is an input. Every listed state must be reachable
    by a positive path from some state of positive initial mass. -/
theorem rat_reset_reference (xs : List V) (hn : xs.Nodup)
    (hc : ∀ i : V, i ∈ xs)
    (P : V → V → Rat) (xi : V → Rat) (z : Rat)
    (hz : 0 < z) (hz1 : z < 1)
    (hP : Stochastic xs P) (hxi : Probability xs xi)
    (hreach : ∀ j, j ∈ xs → ∃ i, i ∈ xs ∧ 0 < xi i ∧ PositivePath xs P i j) :
    ∃ sigma : V → Rat, ∃ f : Rat,
      Stationary xs (reset P xi z) sigma ∧
      (∀ i, i ∈ xs → 0 < sigma i) ∧ 0 < f ∧
      (∀ i j, i ∈ xs → j ∈ xs → 0 < reset P xi z i j →
        f ≤ sigma i * reset P xi z i j) ∧
      (∀ i, i ∈ xs → ∀ j, j ∈ xs → PositivePath xs (reset P xi z) i j) := by
  let c : Rat := 1-z
  let K : V → V → Rat := fun i j => c * P i j
  let b : V → Rat := fun i => z * xi i
  have hcp : 0 < c := (Rat.lt_iff_sub_pos _ _).mp hz1
  have hcn : 0 ≤ c := Rat.le_of_lt hcp
  have hzn : 0 ≤ z := Rat.le_of_lt hz
  have hk : Killed xs K (fun _ => z) := by
    refine ⟨?_,fun _ => hzn,?_⟩
    · intro i j
      exact Rat.mul_nonneg hcn (hP.1 i j)
    · intro i hi
      change ssum xs (fun j => c * P i j) + z = 1
      rw [ssum_scale, hP.2 i hi]
      unfold c
      grind only
  have hescape : EscapeOrder (fun _ : V => 0 < z)
      (fun i j => 0 < K i j) xs :=
    all_positive_escape xs _ _ (fun _ => hz)
  obtain ⟨sigma,hsolve,_,hpos⟩ :=
    finite_solver xs true K (fun _ => z) b hn hk hescape
  have hnonneg : ∀ i, i ∈ xs → 0 ≤ sigma i :=
    hpos (fun i => Rat.mul_nonneg hzn (hxi.1 i (hc i)))
  have heq : ∀ i, i ∈ xs →
      sigma i = z*xi i + c*row xs P sigma i := by
    intro i hi
    have h := hsolve i hi
    change sigma i = z*xi i + ssum xs (fun j => (c*P j i)*sigma j) at h
    have hrow : ssum xs (fun j => (c*P j i)*sigma j) =
        c*row xs P sigma i := by
      unfold row
      calc
        _ = ssum xs (fun j => c*(sigma j*P j i)) :=
          ssum_congr xs _ _ (by intro j _; grind only)
        _ = _ := ssum_scale xs c _
    rw [hrow] at h
    exact h
  have hmass0 : ssum xs sigma = z*1 + c*ssum xs sigma := by
    calc
      _ = ssum xs (fun i => z*xi i + c*row xs P sigma i) :=
        ssum_congr xs _ _ heq
      _ = _ := by
        rw [ssum_add, ssum_scale, ssum_scale, hxi.2, row_mass xs P sigma hP]
  have hprod : z*(ssum xs sigma-1)=0 := by
    unfold c at hmass0
    grind only
  have hz0 : z ≠ 0 := ScalarOrder.ne_zero_of_pos hz
  have hinv := Rat.inv_mul_cancel z hz0
  have hmass : ssum xs sigma = 1 := by
    have hh := congrArg (fun x : Rat => z⁻¹*x) hprod
    have hh2 : ssum xs sigma - 1 = 0 := by
      calc
        _ = (z⁻¹*z)*(ssum xs sigma-1) := by rw [hinv, Rat.one_mul]
        _ = z⁻¹*(z*(ssum xs sigma-1)) := Rat.mul_assoc _ _ _
        _ = 0 := by simpa only [Rat.mul_zero] using hh
    grind only
  let Q := reset P xi z
  have hQ : Stochastic xs Q :=
    reset_stochastic xs P xi z hzn (Rat.le_of_lt hz1) hP hxi
      (fun i => hxi.1 i (hc i))
  have hs : Stationary xs Q sigma := by
    refine ⟨⟨hnonneg,hmass⟩,?_⟩
    intro i hi
    rw [show Q = reset P xi z by rfl, reset_row xs P xi sigma z ⟨hnonneg,hmass⟩ i]
    exact (heq i hi).symm
  have hEdge : ∀ i j, 0 < P i j → 0 < Q i j := by
    intro i j he
    change 0 < c*P i j + z*xi j
    exact add_pos_of_pos_of_nonneg (Rat.mul_pos hcp he)
      (Rat.mul_nonneg hzn (hxi.1 j (hc j)))
  have hStart : ∀ i, i ∈ xs → 0 < xi i → 0 < sigma i := by
    intro i hi hxiP
    rw [heq i hi]
    have hr : 0 ≤ row xs P sigma i :=
      ssum_nonneg xs _ (fun j hj => Rat.mul_nonneg (hnonneg j hj) (hP.1 j i))
    exact add_pos_of_pos_of_nonneg (Rat.mul_pos hz hxiP) (Rat.mul_nonneg hcn hr)
  have hSigmaPos : ∀ j, j ∈ xs → 0 < sigma j := by
    intro j hj
    obtain ⟨i,hi,hxiP,hpath⟩ := hreach j hj
    exact stationary_path_positive xs Q sigma hQ hs
      (path_preserve xs P Q hEdge hpath) (hStart i hi hxiP)
  have hPaths : ∀ i, i ∈ xs → ∀ j, j ∈ xs → PositivePath xs Q i j := by
    intro i hi j hj
    obtain ⟨k,hk,hxiP,hpath⟩ := hreach j hj
    have hReset : 0 < Q i k := by
      change 0 < c*P i k + z*xi k
      exact add_pos_of_nonneg_of_pos (Rat.mul_nonneg hcn (hP.1 i k))
        (Rat.mul_pos hz hxiP)
    exact PositivePath.step hi hk hReset (path_preserve xs P Q hEdge hpath)
  obtain ⟨f,hf,hfloor⟩ := positive_pair_floor xs xs (fun i j => sigma i * Q i j)
  refine ⟨sigma,f,hs,hSigmaPos,hf,?_,hPaths⟩
  intro i j hi hj hp
  exact hfloor i j hi hj (Rat.mul_pos (hSigmaPos i hi) hp)

/-- The formed reference, rather than a supplied stationary oracle, enters
    the concrete rational padded comparison. The scalar horizon budget is
    explicit and can be selected after formation of the positive floor. -/
theorem rat_formed_padded_reader_bound (xs : List V) (hn : xs.Nodup)
    (hc : ∀ i : V, i ∈ xs)
    (P P0 : V → V → Rat) (xi g : V → Rat)
    (z ell upper tau : Rat)
    (hz : 0 < z) (hz1 : z < 1)
    (hP : Stochastic xs P) (hP0 : Stochastic xs P0)
    (hxi : Probability xs xi)
    (hreach : ∀ j, j ∈ xs →
      ∃ i, i ∈ xs ∧ 0 < xi i ∧ PositivePath xs P0 i j)
    (hell : 0 < ell) (hu : ell ≤ upper) (htau : 0 < tau)
    (hsize : ((xs.length-1 : Nat) : Rat)*tau ≤ 1)
    (hmargin0 : 0 ≤ ell*tau-2*(upper-ell))
    (hin : ∀ i j, ell * reset P0 xi z i j ≤ reset P xi z i j)
    (hout : ∀ i j, reset P xi z i j ≤ upper * reset P0 xi z i j)
    (hg : ∀ i, i ∈ xs → 0 ≤ g i ∧ g i ≤ 1) :
    ∃ sigma : V → Rat, ∃ f : Rat,
      Stationary xs (reset P0 xi z) sigma ∧ 0 < f ∧
      ∀ H : Nat, decay (1-z) (H+1) < (ell*tau-2*(upper-ell))*f →
        dot xs (padded xs P xi z H) g ≤
          dot xs sigma g + ((xs.length-1 : Nat) : Rat)*tau ∧
        dot xs sigma g ≤
          dot xs (padded xs P xi z H) g + ((xs.length-1 : Nat) : Rat)*tau := by
  obtain ⟨sigma,f,hs,_,hf,hfloor,hpaths⟩ :=
    rat_reset_reference xs hn hc P0 xi z hz hz1 hP0 hxi hreach
  have hQ := reset_stochastic xs P0 xi z (Rat.le_of_lt hz) (Rat.le_of_lt hz1)
    hP0 hxi (fun i => hxi.1 i (hc i))
  refine ⟨sigma,f,hs,hf,?_⟩
  intro H hH
  exact rat_padded_reader_bound xs hc P (reset P0 xi z) xi sigma g z ell upper tau f H
    (Rat.le_of_lt hz) (Rat.le_of_lt hz1) hP hxi hQ hs hpaths hf hfloor
    hell hu htau hsize hmargin0 hH hin hout hg

#print axioms rat_formed_padded_reader_bound

end
end Scientific.Inference.CSP0028RatThresholdPrefix
