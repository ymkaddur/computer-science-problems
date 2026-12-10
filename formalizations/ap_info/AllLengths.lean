import HorizonCore
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Ring

/-! All-length exact intersection detection, including the signed/positive
progression equivalence and the integer no-carry argument. -/
namespace APPrefixRank

def APFreeK (k : ℕ) (A : Set ℤ) : Prop :=
  ∀ a d : ℤ, d ≠ 0 → (∀ i : ℕ, i<k → a+(i:ℤ)*d∈A) → False

def APFreePositive (k : ℕ) (A : Set ℤ) : Prop :=
  ∀ a d : ℤ, 0<d → (∀ i : ℕ, i<k → a+(i:ℤ)*d∈A) → False

theorem signed_iff_positive {k : ℕ} (hk : 1≤k) (A : Set ℤ) :
    APFreeK k A ↔ APFreePositive k A := by
  constructor
  · intro h a d hd hi
    exact h a d (ne_of_gt hd) hi
  · intro h a d hd hi
    rcases lt_or_gt_of_ne hd with hd' | hd'
    · apply h (a+((k-1:ℕ):ℤ)*d) (-d) (by omega)
      intro i h_i
      have hh := hi (k-1-i) (by omega)
      have hc : ((k-1-i:ℕ):ℤ)=((k-1:ℕ):ℤ)-(i:ℤ) := by omega
      rw [hc] at hh
      convert hh using 1; ring
    · exact h a d hd' hi

def DigitFiber (m : ℤ) (A T : Set ℤ) (j u : ℤ) : Prop :=
  (j=0 ∧ u∈A) ∨ (j=1 ∧ u=m) ∨
    (2≤j ∧ ∃ t∈T, u=m+(j-1)*(m-t))

def joinedK (k : ℕ) (m L : ℤ) (A T : Set ℤ) : Set ℤ :=
  {z | ∃ j u : ℤ, 0≤j ∧ j<(k:ℤ) ∧ DigitFiber m A T j u ∧ z=L*j+u}

theorem fiber_bounds {k : ℕ} {m M j u : ℤ}
    (hk : 3≤k) (hm : 1≤m)
    (hM : m+((k:ℤ)-2)*(m-1)≤M)
    {A T : Set ℤ}
    (hA : ∀ a∈A, 1≤a ∧ a≤m) (hT : ∀ t∈T, 1≤t ∧ t≤m)
    (hj : j<(k:ℤ)) (hf : DigitFiber m A T j u) :
    1≤u ∧ u≤M := by
  have hk' : (3:ℤ)≤(k:ℤ) := by omega
  have hMm : m≤M := by
    have hh := mul_nonneg (show 0≤(k:ℤ)-2 by omega) (show 0≤m-1 by omega)
    linarith
  rcases hf with ⟨_,ha⟩ | ⟨_,rfl⟩ | ⟨hj',t,ht,he⟩
  · exact ⟨(hA u ha).1,(hA u ha).2.trans hMm⟩
  · exact ⟨hm,hMm⟩
  · have ht' := hT t ht
    have hp := mul_nonneg (show 0≤j-1 by omega) (show 0≤m-t by omega)
    have hq := mul_le_mul_of_nonneg_left (show m-t≤m-1 by omega)
      (show 0≤j-1 by omega)
    have hr := mul_le_mul_of_nonneg_right (show j-1≤(k:ℤ)-2 by omega)
      (show 0≤m-1 by omega)
    rw [he]
    constructor <;> linarith

theorem digit_second {k : ℕ} {a d L M : ℤ}
    (_hM : 1≤M) (hL : 2*(M-1)<L)
    (j u : ℕ→ℤ)
    (hu : ∀ i<k, 1≤u i ∧ u i≤M)
    (he : ∀ i<k, L*j i+u i=a+(i:ℤ)*d) {i : ℕ}
    (hi : i+2<k) :
    j (i+2)+j i=2*j (i+1) ∧ u (i+2)+u i=2*u (i+1) := by
  have h0 := he i (by omega)
  have h1 := he (i+1) (by omega)
  have h2 := he (i+2) hi
  simp only [Nat.cast_add,Nat.cast_one,Nat.cast_ofNat] at h1 h2
  have hq : -(u (i+2)+u i-2*u (i+1)) =
      L*(j (i+2)+j i-2*j (i+1)) := by
    linear_combination -h2-h0+2*h1
  have hu0 := hu i (by omega)
  have hu1 := hu (i+1) (by omega)
  have hu2 := hu (i+2) hi
  have hLp : 0<L := by omega
  have hjz := no_carry hLp
    (show -L< -(u (i+2)+u i-2*u (i+1)) by omega)
    (show -(u (i+2)+u i-2*u (i+1))<L by omega) hq
  have huz : -(u (i+2)+u i-2*u (i+1))=0 := by rw [hq,hjz,mul_zero]
  exact ⟨by omega,by omega⟩

theorem seq_affine {k : ℕ} (f : ℕ→ℤ)
    (h : ∀ i, i+2<k → f (i+2)+f i=2*f (i+1)) :
    ∀ i<k, f i=f 0+(i:ℤ)*(f 1-f 0) := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hi
    rcases i with _|i
    · simp
    rcases i with _|i
    · simp
    have h0 := ih i (by omega) (by omega)
    have h1 := ih (i+1) (by omega) (by omega)
    have h2 := h i (by omega)
    have he : i+1+1=i+2 := by omega
    rw [he]
    simp only [Nat.cast_add,Nat.cast_one,Nat.cast_ofNat] at h1 ⊢
    linear_combination h2-h0+2*h1

theorem label_shape {k : ℕ} (hk : 3≤k) {a d L M : ℤ}
    (hd : 0<d) (hM : 1≤M) (hL : 2*(M-1)<L)
    (j u : ℕ→ℤ)
    (hj : ∀ i<k, 0≤j i ∧ j i<(k:ℤ))
    (hu : ∀ i<k, 1≤u i ∧ u i≤M)
    (he : ∀ i<k, L*j i+u i=a+(i:ℤ)*d) :
    (∀ i<k, j i=j 0) ∨ (∀ i<k, j i=(i:ℤ)) := by
  have hf := seq_affine j (fun i hi => (digit_second hM hL j u hu he hi).1)
  have h0 := he 0 (by omega)
  have h1 := he 1 (by omega)
  norm_num at h0 h1
  have hD : d=L*(j 1-j 0)+(u 1-u 0) := by linear_combination h0-h1
  have hnonneg : 0≤j 1-j 0 := by
    by_contra hh
    have hmul := mul_le_mul_of_nonneg_left (show j 1-j 0≤ -1 by omega) (show 0≤L by omega)
    have hb0 := hu 0 (by omega)
    have hb1 := hu 1 (by omega)
    nlinarith only [hmul,hD,hb0.1,hb1.2,hL,hM,hd]
  by_cases hz : j 1-j 0=0
  · left
    intro i hi
    rw [hf i hi,hz,mul_zero,add_zero]
  · right
    have hr : 1≤j 1-j 0 := by omega
    have hj0 := (hj 0 (by omega)).1
    have hn : (1:ℤ)≤((k-1:ℕ):ℤ) := by omega
    have hl := hf (k-1) (by omega)
    have hlb := (hj (k-1) (by omega)).2
    have hcast : (k:ℤ)=((k-1:ℕ):ℤ)+1 := by omega
    rw [hcast] at hlb
    have hh := mul_le_mul_of_nonneg_left hr (show 0≤((k-1:ℕ):ℤ) by omega)
    have hjz : j 0=0 := by
      have hlt : j 0<1 := by nlinarith only [hh,hl,hlb]
      omega
    have hr1 : j 1-j 0=1 := by
      by_contra hne
      have hr2 : 2≤j 1-j 0 := by omega
      have hmul := mul_le_mul_of_nonneg_left hr2 (show 0≤((k-1:ℕ):ℤ) by omega)
      nlinarith only [hmul,hn,hl,hlb,hjz]
    intro i hi
    rw [hf i hi,hr1,hjz,mul_one,zero_add]

theorem joinedK_exact {k : ℕ} (hk : 3≤k) {m M L : ℤ}
    (hm : 1≤m) (hM : m+((k:ℤ)-2)*(m-1)≤M)
    (hL : 2*(M-1)<L)
    {A T : Set ℤ}
    (hA : ∀ a∈A, 1≤a ∧ a≤m) (hT : ∀ t∈T, 1≤t ∧ t≤m)
    (hAf : APFreeK k A) (hTf : APFreeK k T) :
    APFreeK k (joinedK k m L A T) ↔ ∀ t∈A, t∉T := by
  have hMm : m≤M := by
    have h := mul_nonneg (show 0≤(k:ℤ)-2 by omega) (show 0≤m-1 by omega)
    linarith
  have hM1 : 1≤M := by omega
  have hLpos : 0<L := by omega
  constructor
  · intro hf t htA htT
    have ht := hA t htA
    apply hf t (L+m-t) (by omega)
    intro i hi
    change ∃ j u : ℤ, 0≤j ∧ j<(k:ℤ) ∧ DigitFiber m A T j u ∧
        t+(i:ℤ)*(L+m-t)=L*j+u
    refine ⟨(i:ℤ),t+(i:ℤ)*(m-t),by omega,by omega,?_,by ring⟩
    rcases i with _|i
    · left
      simpa using And.intro (show (0:ℤ)=0 from rfl) htA
    rcases i with _|i
    · right; left
      norm_num
    · right; right
      refine ⟨by omega,t,htT,?_⟩
      ring
  · intro hd
    apply (signed_iff_positive (by omega : 1≤k) _).mpr
    intro a d hdpos hmem
    have hex : ∀ i : ℕ, ∃ j u : ℤ, i<k →
        0≤j ∧ j<(k:ℤ) ∧ DigitFiber m A T j u ∧ a+(i:ℤ)*d=L*j+u := by
      intro i
      by_cases hi:i<k
      · obtain ⟨j,u,hj0,hjk,hf,he⟩ := hmem i hi
        exact ⟨j,u,fun _ => ⟨hj0,hjk,hf,he⟩⟩
      · exact ⟨0,0,fun h => (hi h).elim⟩
    choose j u hju using hex
    have hj : ∀ i<k, 0≤j i ∧ j i<(k:ℤ) :=
      fun i hi => ⟨(hju i hi).1,(hju i hi).2.1⟩
    have hF : ∀ i<k, DigitFiber m A T (j i) (u i) :=
      fun i hi => (hju i hi).2.2.1
    have he : ∀ i<k, L*j i+u i=a+(i:ℤ)*d :=
      fun i hi => (hju i hi).2.2.2.symm
    have hu : ∀ i<k, 1≤u i ∧ u i≤M :=
      fun i hi => fiber_bounds hk hm hM hA hT (hj i hi).2 (hF i hi)
    have hU := seq_affine u (fun i hi => (digit_second hM1 hL j u hu he hi).2)
    rcases label_shape hk hdpos hM1 hL j u hj hu he with hc | hc
    · have h0 := he 0 (by omega)
      have h1 := he 1 (by omega)
      rw [hc 1 (by omega)] at h1
      norm_num at h0 h1
      have hstep : u 1-u 0=d := by linear_combination h1-h0
      by_cases hJ0 : j 0=0
      · apply hAf (u 0) d (ne_of_gt hdpos)
        intro i hi
        rw [← hstep,← hU i hi]
        have hf := hF i hi
        rw [hc i hi,hJ0] at hf
        rcases hf with ⟨_,ha⟩ | ⟨h,_⟩ | ⟨h,_⟩
        · exact ha
        · omega
        · omega
      · by_cases hJ1 : j 0=1
        · have allm : ∀ i<k, u i=m := by
            intro i hi
            have hf := hF i hi
            rw [hc i hi,hJ1] at hf
            rcases hf with ⟨h,_⟩ | ⟨_,hm'⟩ | ⟨h,_⟩
            · omega
            · exact hm'
            · omega
          have hm0 := allm 0 (by omega)
          have hm1 := allm 1 (by omega)
          omega
        · have hj2 : 2≤j 0 := by have := (hj 0 (by omega)).1; omega
          have ht : ∀ i : ℕ, ∃ t : ℤ, i<k →
              t∈T ∧ u i=m+(j 0-1)*(m-t) := by
            intro i
            by_cases hi:i<k
            · have hf := hF i hi
              rw [hc i hi] at hf
              rcases hf with ⟨h,_⟩ | ⟨h,_⟩ | ⟨_,t,hT',he'⟩
              · exact (hJ0 h).elim
              · exact (hJ1 h).elim
              · exact ⟨t,fun _ => ⟨hT',he'⟩⟩
            · exact ⟨0,fun h => (hi h).elim⟩
          choose t ht' using ht
          have ht0 := (ht' 0 (by omega)).2
          have ht1 := (ht' 1 (by omega)).2
          have htd : t 1-t 0≠0 := by
            intro hh
            have heq : t 1=t 0 := by omega
            rw [heq] at ht1
            omega
          apply hTf (t 0) (t 1-t 0) htd
          intro i hi
          have hti := (ht' i hi).2
          have hui := hU i hi
          rw [ht0,ht1,hti] at hui
          have hh : (j 0-1)*(t i-(t 0+(i:ℤ)*(t 1-t 0)))=0 := by
            linear_combination -hui
          rcases mul_eq_zero.mp hh with hh | hh
          · omega
          · rw [← sub_eq_zero.mp hh]
            exact (ht' i hi).1
    · have hF0 := hF 0 (by omega)
      have hF1 := hF 1 (by omega)
      have hF2 := hF 2 (by omega)
      rw [hc 0 (by omega)] at hF0
      rw [hc 1 (by omega)] at hF1
      rw [hc 2 (by omega)] at hF2
      norm_num [DigitFiber] at hF0 hF1 hF2
      obtain ⟨t,ht,hte⟩ := hF2
      have hU2 := hU 2 (by omega)
      norm_num at hU2
      have hEq : u 0=t := by omega
      exact hd (u 0) hF0 (by rwa [hEq])

/-- Exact stage-1 horizon parameters, with the original integer residues. -/
theorem fixed_midpoint_all_lengths {k : ℕ} (hk : 3≤k) {m : ℤ}
    (hm : 1≤m) {A T : Set ℤ}
    (hA : ∀ a∈A, 1≤a ∧ a≤m) (hT : ∀ t∈T, 1≤t ∧ t≤m)
    (hAf : APFreeK k A) (hTf : APFreeK k T) :
    APFreeK k (joinedK k m (2*(1+((k:ℤ)-1)*(m-1))-1) A T) ↔
      ∀ t∈A, t∉T := by
  apply joinedK_exact hk hm (M:=1+((k:ℤ)-1)*(m-1)) _ _ hA hT hAf hTf
  · ring_nf
    rfl
  · omega

#print axioms signed_iff_positive
#print axioms digit_second
#print axioms seq_affine
#print axioms label_shape
#print axioms joinedK_exact
#print axioms fixed_midpoint_all_lengths

end APPrefixRank
