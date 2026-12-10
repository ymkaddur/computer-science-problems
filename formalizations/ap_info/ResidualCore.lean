import HorizonCore

/-! Exact residual classification for separated integer prefixes.
No matrix or analysis imports are required. -/
namespace APPrefixRank

def FirstBlocked (A : Set ℤ) (b c : ℤ) : Prop := 2*b-c ∈ A

theorem crossing_exact {m : ℤ} {A B : Set ℤ}
    (hA : ∀ a ∈ A, a ≤ m) (hB : ∀ b ∈ B, m < b)
    (hAf : AP3Free A) (hBf : AP3Free B) :
    AP3Free (A ∪ B) ↔
      (∀ b ∈ B, ¬ Blocked b A) ∧
      (∀ b ∈ B, ∀ c ∈ B, b < c → ¬ FirstBlocked A b c) := by
  constructor
  · intro h
    constructor
    · intro b hb hbad
      obtain ⟨x,y,hx,hy,hxy,he⟩ := hbad
      exact h x y b (Or.inl hx) (Or.inl hy) (Or.inr hb) hxy
        ((hA y hy).trans_lt (hB b hb)) (by omega)
    · intro b hb c hc hbc hbad
      have hh := hA (2*b-c) hbad
      exact h (2*b-c) b c (Or.inl hbad) (Or.inr hb) (Or.inr hc)
        (by omega) hbc (by omega)
  · rintro ⟨hs,hp⟩ a b c ha hb hc hab hbc he
    rcases ha with ha | ha <;> rcases hb with hb | hb <;>
      rcases hc with hc | hc
    all_goals
      try have haI := hA a ha
      try have hbI := hA b hb
      try have hcI := hA c hc
      try have haJ := hB a ha
      try have hbJ := hB b hb
      try have hcJ := hB c hc
    all_goals
      first
      | exact hAf a b c ha hb hc hab hbc he
      | exact hBf a b c ha hb hc hab hbc he
      | exact hs c hc ⟨a,b,ha,hb,hab,by omega⟩
      | apply hp b hb c hc hbc
        unfold FirstBlocked
        rwa [show 2*b-c=a by omega]
      | omega

theorem singleton_free (b : ℤ) : AP3Free ({b} : Set ℤ) := by
  intro x y z hx hy hz hxy hyz he
  simp only [Set.mem_singleton_iff] at hx hy hz
  omega

theorem two_point_free (b c : ℤ) : AP3Free ({b,c} : Set ℤ) := by
  intro x y z hx hy hz hxy hyz he
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx hy hz
  rcases hx with hx | hx <;> rcases hy with hy | hy <;>
    rcases hz with hz | hz <;> omega

theorem singleton_test {m b : ℤ} {A : Set ℤ}
    (hA : ∀ a∈A,a≤m) (hb : m<b) (hAf : AP3Free A) :
    AP3Free (A ∪ ({b}:Set ℤ)) ↔ ¬ Blocked b A := by
  rw [crossing_exact hA (by
    intro x hx
    simpa using hb.trans_le (le_of_eq (Set.mem_singleton_iff.mp hx).symm)) hAf (singleton_free b)]
  simp [FirstBlocked]

theorem pair_test {m b c : ℤ} {A : Set ℤ}
    (hA : ∀ a∈A,a≤m) (hb : m<b) (hbc : b<c) (hAf : AP3Free A) :
    AP3Free (A ∪ ({b,c}:Set ℤ)) ↔
      ¬Blocked b A ∧ ¬Blocked c A ∧ 2*b-c∉A := by
  have hB : ∀ x∈({b,c}:Set ℤ), m<x := by
    intro x hx
    simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx
    rcases hx with rfl | rfl <;> omega
  rw [crossing_exact hA hB hAf (two_point_free b c)]
  constructor
  · rintro ⟨hs,hp⟩
    exact ⟨hs b (by simp),hs c (by simp),hp b (by simp) c (by simp) hbc⟩
  · rintro ⟨h1,h2,h3⟩
    constructor
    · intro x hx
      simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx
      rcases hx with rfl | rfl
      · exact h1
      · exact h2
    · intro x hx y hy hxy
      simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx hy
      rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
      all_goals first | exact h3 | omega

theorem blocked_upper_bound {m b : ℤ} {A : Set ℤ}
    (hA : ∀ a∈A,1≤a ∧ a≤m) (hb : Blocked b A) : b≤2*m-1 := by
  obtain ⟨x,y,hx,hy,_,he⟩ := hb
  have hx' := hA x hx
  have hy' := hA y hy
  omega

def SameResidual (m N : ℤ) (A C : Set ℤ) : Prop :=
  ∀ B : Set ℤ, (∀ b∈B,m<b ∧ b≤N) →
    (AP3Free (A ∪ B) ↔ AP3Free (C ∪ B))

theorem same_residual_iff_signature {m N : ℤ} {A C : Set ℤ}
    (hA : ∀ a∈A,a≤m) (hC : ∀ c∈C,c≤m)
    (hAf : AP3Free A) (hCf : AP3Free C) :
    SameResidual m N A C ↔
      (∀ b, m<b → b≤N → (Blocked b A ↔ Blocked b C)) ∧
      (∀ b c, m<b → b<c → c≤N →
        ¬Blocked b A → ¬Blocked c A →
        (2*b-c∈A ↔ 2*b-c∈C)) := by
  classical
  constructor
  · intro h
    have hs : ∀ b, m<b → b≤N → (Blocked b A ↔ Blocked b C) := by
      intro b hb hbN
      have he := h {b} (by
        intro x hx
        have hx' := Set.mem_singleton_iff.mp hx
        subst x
        exact ⟨hb,hbN⟩)
      rw [singleton_test hA hb hAf,singleton_test hC hb hCf] at he
      tauto
    refine ⟨hs,?_⟩
    intro b c hb hbc hcN hAb hAc
    have hCb : ¬Blocked b C := fun hbad => hAb ((hs b hb (by omega)).mpr hbad)
    have hCc : ¬Blocked c C := fun hbad => hAc ((hs c (by omega) hcN).mpr hbad)
    have he := h {b,c} (by
      intro x hx
      simp only [Set.mem_insert_iff,Set.mem_singleton_iff] at hx
      rcases hx with rfl | rfl <;> omega)
    rw [pair_test hA hb hbc hAf,pair_test hC hb hbc hCf] at he
    simp only [hAb,hAc,hCb,hCc,not_false_eq_true,true_and] at he
    tauto
  · rintro ⟨hs,hp⟩ B hB
    by_cases hBf : AP3Free B
    · have hB' : ∀ b∈B,m<b := fun b hb => (hB b hb).1
      rw [crossing_exact hA hB' hAf hBf,crossing_exact hC hB' hCf hBf]
      constructor
      · rintro ⟨h1,h2⟩
        have h1' : ∀ b∈B, ¬Blocked b C := fun b hb hc =>
          h1 b hb ((hs b (hB b hb).1 (hB b hb).2).mpr hc)
        refine ⟨h1',?_⟩
        intro b hb c hc hbc hbad
        exact h2 b hb c hc hbc ((hp b c (hB b hb).1 hbc (hB c hc).2
          (h1 b hb) (h1 c hc)).mpr hbad)
      · rintro ⟨h1,h2⟩
        have h1' : ∀ b∈B, ¬Blocked b A := fun b hb ha =>
          h1 b hb ((hs b (hB b hb).1 (hB b hb).2).mp ha)
        refine ⟨h1',?_⟩
        intro b hb c hc hbc hbad
        exact h2 b hb c hc hbc ((hp b c (hB b hb).1 hbc (hB c hc).2
          (h1' b hb) (h1' c hc)).mp hbad)
    · have hnotA : ¬ AP3Free (A ∪ B) := fun h =>
        hBf (fun a b c ha hb hc => h a b c (Or.inr ha) (Or.inr hb) (Or.inr hc))
      have hnotC : ¬ AP3Free (C ∪ B) := fun h =>
        hBf (fun a b c ha hb hc => h a b c (Or.inr ha) (Or.inr hb) (Or.inr hc))
      simp [hnotA,hnotC]

/-- End-to-end zero-row theorem for the 4/6 swap, with exactly the
stated endpoint and membership assumptions. No finite classifier is assumed. -/
theorem swap_residual_iff {m : ℤ} (hm : 14≤m) {A C : Set ℤ}
    (hA : ∀ a∈A,1≤a ∧ a≤m) (hC : ∀ c∈C,1≤c ∧ c≤m)
    (hAf : AP3Free A) (hCf : AP3Free C)
    (h1 : 1∈A) (hmA : m∈A)
    (h4A : 4∈A) (h4C : 4∉C) (_h6A : 6∉A) (_h6C : 6∈C)
    (hcommon : ∀ x, x≠4 → x≠6 → (x∈A ↔ x∈C)) :
    SameResidual m (4*m-7) A C ↔
      (∀ b, m<b → (Blocked b A ↔ Blocked b C)) ∧
      (∀ b, m+2≤b → b≤2*m-1 → Blocked b A) := by
  classical
  rw [same_residual_iff_signature (fun a ha => (hA a ha).2)
      (fun c hc => (hC c hc).2) hAf hCf]
  constructor
  · rintro ⟨hs,hp⟩
    have hs' : ∀ b, m<b → (Blocked b A ↔ Blocked b C) := by
      intro b hb
      by_cases hN : b≤4*m-7
      · exact hs b hb hN
      · constructor <;> intro hh
        · have hh' := blocked_upper_bound hA hh
          omega
        · have hh' := blocked_upper_bound hC hh
          omega
    refine ⟨hs',?_⟩
    intro b hb hB
    by_cases hlast : b=2*m-1
    · exact ⟨1,m,h1,hmA,by omega,by omega⟩
    · by_contra hn
      let c := 2*b-4
      have hnc : ¬Blocked c A := fun hc => by
        have he := blocked_upper_bound hA hc
        dsimp [c] at he
        omega
      have hh := hp b c (by omega) (by dsimp [c]; omega)
        (by dsimp [c]; omega) hn hnc
      have he : 2*b-c=4 := by dsimp [c]; omega
      rw [he] at hh
      exact h4C (hh.mp h4A)
  · rintro ⟨hs,hfill⟩
    refine ⟨fun b hb _ => hs b hb,?_⟩
    intro b c hb hbc hN hnb hnc
    have he4 : 2*b-c≠4 := by
      intro he
      by_cases hlow : b=m+1
      · exact hnc (hfill c (by omega) (by omega))
      · by_cases hhi : 2*m≤b
        · omega
        · exact hnb (hfill b (by omega) (by omega))
    have he6 : 2*b-c≠6 := by
      intro he
      by_cases hlow : b=m+1
      · exact hnc (hfill c (by omega) (by omega))
      · by_cases hhi : 2*m≤b
        · omega
        · exact hnb (hfill b (by omega) (by omega))
    exact hcommon _ he4 he6

#print axioms crossing_exact
#print axioms singleton_test
#print axioms pair_test
#print axioms same_residual_iff_signature
#print axioms swap_residual_iff

end APPrefixRank
