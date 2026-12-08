import ObstructionCore
import Mathlib.Tactic.FieldSimp

/-! The exact rational arithmetic behind the uniform grid upper bound.
The midpoint conventions are those of ObstructionCore. -/
namespace EBlockObstruction

def folded (p : Point) : ℚ := if p.2 < 1/4 then halfMod p.1 else p.1
def base (p : Point) : ℚ := 2*((folded p)^2+p.2^2)
def ramp (σ s : ℚ) : ℚ := 2*max 0 (σ-s)
def ZoneGap (σ d s : ℚ) : Prop :=
  if s < 1/4 then s+d ≤ σ else σ+d ≤ s

theorem low_bounds {γ : ℚ} {p : Point} (hp : EBlock γ p)
    (h : p.2 < 1/4) : 0 ≤ halfMod p.1 ∧ halfMod p.1 < 1/4 := by
  have hp0 := hp.1.1
  have hp1 := hp.1.2
  have ht := hp.2.2.2
  rw [if_pos h] at ht
  refine ⟨?_,lt_of_lt_of_le ht (min_le_left _ _)⟩
  unfold halfMod
  split <;> linarith

theorem high_bounds {γ : ℚ} {p : Point} (hp : EBlock γ p)
    (h : ¬ p.2 < 1/4) : 0 ≤ p.1 ∧ p.1 < 1/2 := by
  have ht := hp.2.2.2
  rw [if_neg h] at ht
  exact ⟨hp.1.1,ht.2⟩

theorem folded_bounds {γ : ℚ} {p : Point} (hp : EBlock γ p) :
    0 ≤ folded p ∧ folded p < 1/2 := by
  by_cases h : p.2 < 1/4
  · have hb := low_bounds hp h
    unfold folded
    rw [if_pos h]
    constructor <;> first | rfl | linarith
  · unfold folded
    rw [if_neg h]
    exact high_bounds hp h

theorem base_bounds {γ : ℚ} {p : Point} (hp : EBlock γ p) :
    0 ≤ base p ∧ base p ≤ 2 := by
  have hf := folded_bounds hp
  have hs0 := hp.2.1.1
  have hs1 := hp.2.2.1
  have h1 : (folded p)^2 ≤ 1/4 := by
    nlinarith only [mul_nonneg (show 0 ≤ 1/2-folded p by linarith [hf.2])
      (show 0 ≤ 1/2+folded p by linarith [hf.1])]
  have h2 : p.2^2 ≤ 9/16 := by
    nlinarith only [mul_nonneg (show 0 ≤ 3/4-p.2 by linarith)
      (show 0 ≤ 3/4+p.2 by linarith)]
  unfold base
  constructor
  · nlinarith only [sq_nonneg (folded p),sq_nonneg p.2]
  · linarith

theorem distance_bound {γ : ℚ} {x z : Point} (hx : EBlock γ x)
    (hz : EBlock γ z) : distSq x z ≤ 2 := by
  have hu : (x.1-z.1)^2 ≤ 1 := by
    nlinarith only [mul_nonneg (show 0 ≤ 1-(x.1-z.1) by linarith [hx.1.2,hz.1.1])
      (show 0 ≤ 1+(x.1-z.1) by linarith [hx.1.1,hz.1.2])]
  have hs : (x.2-z.2)^2 ≤ 1 := by
    nlinarith only [mul_nonneg (show 0 ≤ 1-(x.2-z.2) by linarith [hx.2.1.2,hz.2.1.1])
      (show 0 ≤ 1+(x.2-z.2) by linarith [hx.2.1.1,hz.2.1.2])]
  unfold distSq
  linarith

theorem no_positive_wrap {γ : ℚ} {x y z : Point}
    (hx : EBlock γ x) (hy : EBlock γ y) (hz : EBlock γ z)
    (hc : Cong1 x.1 y.1 z.1) : x.2+z.2 ≠ 2*y.2+1 := by
  intro he
  have hyl : y.2 < 1/4 := by linarith [hx.2.2.1,hz.2.2.1]
  have hxh : ¬ x.2 < 1/4 := by
    intro h
    linarith [hz.2.2.1,hy.2.1.1]
  have hzh : ¬ z.2 < 1/4 := by
    intro h
    linarith [hx.2.2.1,hy.2.1.1]
  have hxc := hx.2.2.2
  have hzc := hz.2.2.2
  have hyc := hy.2.2.2
  rw [if_neg hxh] at hxc
  rw [if_neg hzh] at hzc
  rw [if_pos hyl] at hyc
  have hux : x.2-γ ≤ x.1 := (le_max_right _ _).trans hxc.1
  have huz : z.2-γ ≤ z.1 := (le_max_right _ _).trans hzc.1
  have huy : halfMod y.1 < y.2+1/2-γ := lt_of_lt_of_le hyc (min_le_right _ _)
  have hyb := low_bounds hy hyl
  have hxb := high_bounds hx hxh
  have hzb := high_bounds hz hzh
  rcases hc with h | h | h <;>
    by_cases hhalf : y.1 < 1/2 <;>
    simp only [halfMod,hhalf,↓reduceIte] at huy hyb <;> linarith

theorem low_midpoint {γ : ℚ} {x y z : Point}
    (hx : EBlock γ x) (hy : EBlock γ y) (hz : EBlock γ z)
    (hxl : x.2<1/4) (hyl : y.2<1/4) (hzl : z.2<1/4)
    (hc : Cong1 x.1 y.1 z.1) :
    halfMod x.1+halfMod z.1=2*halfMod y.1 ∧
      x.1-z.1=halfMod x.1-halfMod z.1 := by
  have hxb := low_bounds hx hxl
  have hyb := low_bounds hy hyl
  have hzb := low_bounds hz hzl
  rcases hc with h | h | h <;>
    by_cases hX : x.1<1/2 <;>
    by_cases hY : y.1<1/2 <;>
    by_cases hZ : z.1<1/2 <;>
    simp only [halfMod,hX,hY,hZ,↓reduceIte] at hxb hyb hzb ⊢ <;>
    constructor <;> first | trivial | rfl | linarith

theorem square_midpoint {x y z : ℚ} (h : x+z=2*y) :
    2*x^2+2*z^2-4*y^2=(x-z)^2 := by
  rw [show y=(x+z)/2 by linarith]
  ring

theorem same_zone_base {γ : ℚ} {x y z : Point}
    (hx : EBlock γ x) (hy : EBlock γ y) (hz : EBlock γ z)
    (hc : Cong1 x.1 y.1 z.1) (hs : x.2+z.2=2*y.2)
    (hzone : (x.2<1/4 ∧ y.2<1/4 ∧ z.2<1/4) ∨
      (¬ x.2<1/4 ∧ ¬ y.2<1/4 ∧ ¬ z.2<1/4)) :
    base x+base z-2*base y=distSq x z := by
  have hv := square_midpoint hs
  rcases hzone with ⟨hxl,hyl,hzl⟩ | ⟨hxh,hyh,hzh⟩
  · obtain ⟨hu,hd⟩ := low_midpoint hx hy hz hxl hyl hzl hc
    have hh := square_midpoint hu
    have hd2 := congrArg (fun u : ℚ => u^2) hd
    simp only [base,folded,hxl,hyl,hzl,↓reduceIte,distSq]
    nlinarith only [hh,hv,hd2]
  · have hxb := high_bounds hx hxh
    have hyb := high_bounds hy hyh
    have hzb := high_bounds hz hzh
    have hu : x.1+z.1=2*y.1 := by
      rcases hc with h | h | h <;> linarith
    have hh := square_midpoint hu
    simp only [base,folded,hxh,hyh,hzh,↓reduceIte,distSq]
    nlinarith only [hh,hv]

theorem ramp_of_gap {σ d s : ℚ} (hd : 0<d) (hg : ZoneGap σ d s) :
    ramp σ s = if s<1/4 then 2*(σ-s) else 0 := by
  by_cases h : s<1/4
  · unfold ZoneGap at hg
    rw [if_pos h] at hg
    rw [if_pos h]
    unfold ramp
    rw [max_eq_right (show 0≤σ-s by linarith)]
  · unfold ZoneGap at hg
    rw [if_neg h] at hg
    rw [if_neg h]
    unfold ramp
    rw [max_eq_left (show σ-s≤0 by linarith),mul_zero]

theorem interface_gap {σ d x y z : ℚ}
    (hd : 0<d) (hx : ZoneGap σ d x) (hy : ZoneGap σ d y)
    (hz : ZoneGap σ d z) (_hY : 0≤y) (hY' : y<3/4)
    (hX : 0≤x) (hZ : 0≤z)
    (hw : x+z=2*y ∨ x+z+1=2*y) :
    (((x<1/4 ∧ y<1/4 ∧ z<1/4) ∨
        (¬x<1/4 ∧ ¬y<1/4 ∧ ¬z<1/4)) ∧ x+z=2*y ∧
        ramp σ x+ramp σ z-2*ramp σ y=0) ∨
      2*d≤ramp σ x+ramp σ z-2*ramp σ y := by
  rw [ramp_of_gap hd hx,ramp_of_gap hd hy,ramp_of_gap hd hz]
  unfold ZoneGap at hx hy hz
  rcases hw with he | he <;>
    by_cases xl : x<1/4 <;> by_cases yl : y<1/4 <;> by_cases zl : z<1/4 <;>
    simp only [xl,↓reduceIte] at hx <;>
    simp only [yl,↓reduceIte] at hy <;>
    simp only [zl,↓reduceIte] at hz <;>
    simp only [xl,yl,zl,↓reduceIte] <;> simp
  all_goals
    first
    | linarith
    | exact Or.inl he
    | exact Or.inl (by linarith)
    | exact Or.inl ⟨by linarith, by linarith⟩

theorem gapped_potential {γ σ d K : ℚ} {x y z : Point}
    (hd : 0<d) (hK : 0≤K) (hbudget : 6≤K*(2*d))
    (hx : EBlock γ x) (hy : EBlock γ y) (hz : EBlock γ z)
    (gx : ZoneGap σ d x.2) (gy : ZoneGap σ d y.2) (gz : ZoneGap σ d z.2)
    (hc : Cong3 x y z) :
    2*(K*ramp σ y.2+base y)+distSq x z ≤
      (K*ramp σ x.2+base x)+(K*ramp σ z.2+base z) := by
  have hv : x.2+z.2=2*y.2 ∨ x.2+z.2+1=2*y.2 := by
    rcases hc.2 with he | he | he
    · exact Or.inl he
    · exact False.elim (no_positive_wrap hx hy hz hc.1 he)
    · exact Or.inr he
  have h := interface_gap hd gx gy gz hy.2.1.1 hy.2.2.1 hx.2.1.1 hz.2.1.1 hv
  rcases h with ⟨hzone,he,hr⟩ | hr
  · have hb := same_zone_base hx hy hz hc.1 he hzone
    have hr' := congrArg (fun v : ℚ => K*v) hr
    nlinarith only [hb,hr']
  · have hr' := mul_le_mul_of_nonneg_left hr hK
    have bx := (base_bounds hx).1
    have bz := (base_bounds hz).1
    have by' := (base_bounds hy).2
    have hdist := distance_bound hx hz
    nlinarith only [hr',hbudget,bx,bz,by',hdist]

theorem potential_bounds {γ σ K : ℚ} {p : Point}
    (hσ : 0≤σ) (hK : 0≤K) (hp : EBlock γ p) :
    0≤K*ramp σ p.2+base p ∧ K*ramp σ p.2+base p≤2*K*σ+2 := by
  have hr0 : 0≤ramp σ p.2 := by
    unfold ramp
    exact mul_nonneg (by norm_num) (le_max_left _ _)
  have hr1 : ramp σ p.2≤2*σ := by
    unfold ramp
    have h := max_le hσ (show σ-p.2≤σ by linarith [hp.2.1.1])
    linarith
  have hm0 := mul_nonneg hK hr0
  have hm1 := mul_le_mul_of_nonneg_left hr1 hK
  have hb := base_bounds hp
  constructor <;> nlinarith only [hm0,hm1,hb.1,hb.2]

theorem perturbation_bound {R e d r : ℚ}
    (hR : 1≤R) (he : 0≤e)
    (hd : -e≤d ∧ d≤0) (hr : -e≤r ∧ r≤0) :
    -R*e≤R*d-(R-1)*r ∧ R*d-(R-1)*r≤R*e := by
  have hRn : 0≤R := by linarith
  have hR1 : 0≤R-1 := by linarith
  have h1 := mul_le_mul_of_nonneg_left hd.1 hRn
  have h2 := mul_le_mul_of_nonneg_left hd.2 hRn
  have h3 := mul_le_mul_of_nonneg_left hr.1 hR1
  have h4 := mul_le_mul_of_nonneg_left hr.2 hR1
  constructor <;> nlinarith only [h1,h2,h3,h4,he]

theorem reset_range (g : ℕ → ℚ) (h : ℕ) {d M : ℚ}
    (hs : ∀ i<h, 2*g i-g 0+2*d≤g (i+1))
    (hb : g h-g 0≤2*M) : ((2:ℚ)^h-1)*d≤M := by
  have hg : ∀ n≤h, g 0+((2:ℚ)^n-1)*(2*d)≤g n := by
    intro n
    induction n with
    | zero => intro hn; norm_num
    | succ n ih =>
      intro hn
      have h₁ := ih (by omega)
      have h₂ := hs n (by omega)
      rw [pow_succ]
      nlinarith only [h₁,h₂]
  nlinarith only [hg h le_rfl,hb]

/-- The gap condition is automatic on every integer grid, using the
    integer ceiling r of q/4. -/
theorem grid_zone_gap {q r j : ℤ} (hq : 0 < q)
    (hr : q ≤ 4*r ∧ 4*r < q+4) :
    ZoneGap (((r:ℚ)-1/2)/(q:ℚ)) (1/(2*(q:ℚ))) ((j:ℚ)/(q:ℚ)) := by
  have hq' : 0 < (q:ℚ) := by exact_mod_cast hq
  have he : (1:ℚ)/(2*(q:ℚ)) = (1/2)/(q:ℚ) := by
    field_simp [hq'.ne']
  unfold ZoneGap
  by_cases hj : (j:ℚ)/(q:ℚ) < 1/4
  · rw [if_pos hj,he,← add_div]
    have h := (div_lt_iff₀ hq').mp hj
    have hi : 4*j < q := by
      exact_mod_cast (show 4*(j:ℚ) < (q:ℚ) by linarith)
    have hle : j+1 ≤ r := by omega
    have hle' : (j:ℚ)+1 ≤ (r:ℚ) := by exact_mod_cast hle
    exact div_le_div_of_nonneg_right (by linarith) hq'.le
  · rw [if_neg hj,he,← add_div]
    have h := (le_div_iff₀ hq').mp (le_of_not_gt hj)
    have hi : q ≤ 4*j := by
      exact_mod_cast (show (q:ℚ) ≤ 4*(j:ℚ) by linarith)
    have hle : r ≤ j := by omega
    have hle' : (r:ℚ) ≤ (j:ℚ) := by exact_mod_cast hle
    exact div_le_div_of_nonneg_right (by linarith) hq'.le

#print axioms grid_zone_gap
#print axioms no_positive_wrap
#print axioms low_midpoint
#print axioms same_zone_base
#print axioms interface_gap
#print axioms gapped_potential
#print axioms potential_bounds
#print axioms perturbation_bound
#print axioms reset_range

end EBlockObstruction
