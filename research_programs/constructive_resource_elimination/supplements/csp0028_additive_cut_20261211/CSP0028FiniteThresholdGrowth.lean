import Init

/-!
NOT_RUN candidate. A finite cover-growth proof that avoids sorting,
cardinality libraries and real-field imports. It is the combinatorial
induction used by the additive cut comparison; the next module supplies
the actual threshold/cut argument.
-/
namespace Scientific.Inference.CSP0028FiniteThresholdGrowth

universe u
variable {V : Type u}

def marked (p : V → Bool) : List V → Nat
  | [] => 0
  | x :: xs => (if p x = true then 1 else 0) + marked p xs

theorem marked_full (xs : List V) (p : V → Bool)
    (h : ∀ i, i ∈ xs → p i = true) :
    marked p xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp [marked, hx, ht] <;> omega

theorem marked_mono (xs : List V) (p q : V → Bool)
    (h : ∀ i, i ∈ xs → p i = true → q i = true) :
    marked p xs ≤ marked q xs := by
  induction xs with
  | nil => exact Nat.le_refl 0
  | cons x xs ih =>
    have ht := ih (fun i hi hp => h i (by simp [hi]) hp)
    cases hp : p x with
    | false =>
      cases hq : q x <;> simp [marked, hp, hq] <;> omega
    | true =>
      have hq := h x (by simp) hp
      simp [marked, hp, hq] <;> omega

theorem marked_strict (xs : List V) (p q : V → Bool)
    (h : ∀ i, i ∈ xs → p i = true → q i = true)
    (hnew : ∃ i, i ∈ xs ∧ p i = false ∧ q i = true) :
    marked p xs < marked q xs := by
  induction xs with
  | nil =>
    obtain ⟨i, hi, _, _⟩ := hnew
    simp at hi
  | cons x xs ih =>
    have hmono := fun i hi hp => h i (List.mem_cons_of_mem x hi) hp
    have ht := marked_mono xs p q hmono
    obtain ⟨i, hi, hp, hq⟩ := hnew
    rcases List.mem_cons.mp hi with he | hi
    · subst i
      simp [marked, hp, hq] <;> omega
    · have hs := ih hmono ⟨i, hi, hp, hq⟩
      cases hx : p x with
      | false =>
        cases hy : q x <;> simp [marked, hx, hy] <;> omega
      | true =>
        have hy := h x (by simp) hx
        simp [marked, hx, hy] <;> omega

theorem marked_pos (xs : List V) (p : V → Bool)
    (h : ∃ i, i ∈ xs ∧ p i = true) :
    0 < marked p xs := by
  induction xs with
  | nil =>
    obtain ⟨i, hi, _⟩ := h
    simp at hi
  | cons x xs ih =>
    obtain ⟨i, hi, hp⟩ := h
    rcases List.mem_cons.mp hi with he | hi
    · subst i
      simp [marked, hp] <;> omega
    · have hs := ih ⟨i, hi, hp⟩
      cases hx : p x <;> simp [marked, hx] <;> omega

/-- A nonempty nested Boolean cover that adds a member at each proper
    step covers a finite list after at most length-1 steps. No sorted
    permutation, equality decision on V, or cardinality import is used.
    Duplicates in xs only weaken the length bound. -/
theorem cover_after (xs : List V) (p : Nat → V → Bool)
    (hstart : ∃ i, i ∈ xs ∧ p 0 i = true)
    (hmono : ∀ j i, i ∈ xs → p j i = true → p (j+1) i = true)
    (hstep : ∀ j, j < xs.length - 1 →
      (∃ i, i ∈ xs ∧ p j i = false) →
      ∃ i, i ∈ xs ∧ p j i = false ∧ p (j+1) i = true) :
    ∀ i, i ∈ xs → p (xs.length-1) i = true := by
  have hn : 0 < xs.length := by
    obtain ⟨i, hi, _⟩ := hstart
    cases xs with
    | nil => simp at hi
    | cons x xs => simp
  have hcount : ∀ j, j ≤ xs.length-1 → j+1 ≤ marked (p j) xs := by
    intro j
    induction j with
    | zero =>
      intro _
      have hpos := marked_pos xs (p 0) hstart
      omega
    | succ j ih =>
      intro hj
      have hp := ih (by omega)
      by_cases h : ∃ i, i ∈ xs ∧ p j i = false
      · have hnew := hstep j (by omega) h
        have hinc := marked_strict xs (p j) (p (j+1))
          (hmono j) hnew
        omega
      · have hf : ∀ i, i ∈ xs → p (j+1) i = true := by
          intro i hi
          apply hmono j i hi
          cases he : p j i with
          | false => exact False.elim (h ⟨i, hi, he⟩)
          | true => rfl
        rw [marked_full xs (p (j+1)) hf]
        omega
  intro i hi
  cases he : p (xs.length-1) i with
  | true => rfl
  | false =>
    have hlt := marked_strict xs (p (xs.length-1)) (fun _ => true)
      (fun _ _ _ => rfl) ⟨i, hi, he, rfl⟩
    rw [marked_full xs (fun _ => true) (fun _ _ => rfl)] at hlt
    have hc := hcount (xs.length-1) (Nat.le_refl _)
    omega

#print axioms cover_after

end Scientific.Inference.CSP0028FiniteThresholdGrowth
