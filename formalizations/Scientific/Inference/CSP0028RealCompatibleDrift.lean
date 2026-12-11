import Scientific.Inference.CSP0028GroundedPacket

/-!
Ordinary-time drift on actual recursively evolved rows. The only unbounded
time principle is the scalar Archimedean law stated explicitly below.
No transition-law limit, mixing bound, or supplied occupation packet is
assumed in the main grounded composition.
-/

namespace Scientific.Inference.CSP0028RealCompatibleDrift

open CSP0028OrderedElimination CSP0028GroundedPacket
universe u v
variable {V : Type u} {R : Type v} [Lean.Grind.Field R]

def trajectory (xs : List V) (P : V → V → R) (xi : V → R) : Nat → V → R
  | 0 => xi
  | t+1 => row xs P (trajectory xs P xi t)

def accumulated (gamma : R) : Nat → R
  | 0 => 0
  | n+1 => accumulated gamma n + gamma

variable [LE R] [LT R] [ScalarOrder R]

class ArchOrder (R : Type v) [Lean.Grind.Field R] [LT R] : Prop where
  escape : ∀ (gamma lo hi : R), 0 < gamma → ∃ n : Nat, hi < lo + accumulated gamma n

theorem row_probability (xs : List V) (P : V → V → R) (x : V → R)
    (hp : Stochastic xs P) (hx : Probability xs x) :
    Probability xs (row xs P x) := by
  refine ⟨?_, ?_⟩
  · intro j hj
    exact ssum_nonneg xs _ (fun i hi => ScalarOrder.mul_nonneg (hx.1 i hi) (hp.1 i j))
  · rw [row_mass xs P x hp, hx.2]

theorem trajectory_probability (xs : List V) (P : V → V → R) (xi : V → R)
    (hp : Stochastic xs P) (hx : Probability xs xi) (t : Nat) :
    Probability xs (trajectory xs P xi t) := by
  induction t with
  | zero => exact hx
  | succ t ih => exact row_probability xs P _ hp ih

omit [LE R] [LT R] [ScalarOrder R] in
theorem harmonic_conserved (xs : List V) (P : V → V → R) (xi a : V → R)
    (ha : ∀ i, i ∈ xs → a i = col xs P a i) (t : Nat) :
    dot xs (trajectory xs P xi t) a = dot xs xi a := by
  induction t with
  | zero => rfl
  | succ t ih =>
    change dot xs (row xs P (trajectory xs P xi t)) a = dot xs xi a
    rw [← pairing]
    calc
      _ = dot xs (trajectory xs P xi t) a := by
        unfold dot
        apply ssum_congr
        intro i hi
        rw [← ha i hi]
      _ = _ := ih

omit [LE R] [LT R] [ScalarOrder R] in
theorem poisson_step (xs : List V) (P : V → V → R) (xi g a h : V → R)
    (ha : ∀ i, i ∈ xs → a i = col xs P a i)
    (hh : ∀ i, i ∈ xs → h i = (g i - a i) + col xs P h i) (t : Nat) :
    dot xs (trajectory xs P xi t) g - dot xs xi a =
    dot xs (trajectory xs P xi t) h - dot xs (trajectory xs P xi (t+1)) h := by
  let mu := trajectory xs P xi t
  have he : dot xs mu (fun i => g i - a i) =
      dot xs mu (fun i => h i - col xs P h i) := by
    unfold dot
    apply ssum_congr
    intro i hi
    have e := hh i hi
    grind only
  rw [dot_sub, dot_sub, pairing] at he
  change dot xs mu g - dot xs xi a = dot xs mu h - dot xs (row xs P mu) h
  have hc : dot xs mu a = dot xs xi a := harmonic_conserved xs P xi a ha t
  rw [hc] at he
  exact he

theorem ssum_mono (xs : List V) (f g : V → R)
    (h : ∀ i, i ∈ xs → f i ≤ g i) : ssum xs f ≤ ssum xs g := by
  induction xs with
  | nil => exact ScalarOrder.le_refl _
  | cons k xs ih =>
    exact ScalarOrder.add_le_add (h k (by simp)) (ih (fun i hi => h i (by simp [hi])))

theorem dot_mono (xs : List V) (x f g : V → R)
    (hx : ∀ i, i ∈ xs → 0 ≤ x i)
    (hf : ∀ i, i ∈ xs → f i ≤ g i) :
    dot xs x f ≤ dot xs x g := by
  apply ScalarOrder.le_of_sub_nonneg
  rw [← dot_sub]
  exact ssum_nonneg xs _ (fun i hi => ScalarOrder.mul_nonneg (hx i hi) (ScalarOrder.sub_nonneg (hf i hi)))

theorem dot_interval (xs : List V) (x f : V → R) (lo hi : R)
    (hx : Probability xs x)
    (hl : ∀ i, i ∈ xs → lo ≤ f i) (hu : ∀ i, i ∈ xs → f i ≤ hi) :
    lo ≤ dot xs x f ∧ dot xs x f ≤ hi := by
  have hconst (c : R) : dot xs x (fun _ => c) = c := by
    unfold dot
    rw [ssum_mul_right, hx.2]
    grind only
  have hlow := dot_mono xs x (fun _ => lo) f hx.1 hl
  have hhigh := dot_mono xs x f (fun _ => hi) hx.1 hu
  rw [hconst] at hlow hhigh
  exact ⟨hlow, hhigh⟩

theorem exists_box (xs : List V) (f : V → R) :
    ∃ lo hi : R, ∀ i, i ∈ xs → lo ≤ f i ∧ f i ≤ hi := by
  induction xs with
  | nil =>
    refine ⟨0, 0, ?_⟩
    intro i h
    simp at h
  | cons k xs ih =>
    obtain ⟨lo, hi, hbox⟩ := ih
    obtain hlo | hlo := ScalarOrder.le_total lo (f k)
    · obtain hhi | hhi := ScalarOrder.le_total (f k) hi
      · exact ⟨lo, hi, fun i h => (List.mem_cons.mp h).elim
          (fun e => e.symm ▸ ⟨hlo, hhi⟩) (hbox i)⟩
      · refine ⟨lo, f k, ?_⟩
        intro i h
        rcases List.mem_cons.mp h with e | h
        · subst i
          exact ⟨hlo, ScalarOrder.le_refl _⟩
        · exact ⟨(hbox i h).1, ScalarOrder.le_trans (hbox i h).2 hhi⟩
    · obtain hhi | hhi := ScalarOrder.le_total (f k) hi
      · refine ⟨f k, hi, ?_⟩
        intro i h
        rcases List.mem_cons.mp h with e | h
        · subst i
          exact ⟨ScalarOrder.le_refl _, hhi⟩
        · exact ⟨ScalarOrder.le_trans hlo (hbox i h).1, (hbox i h).2⟩
      · refine ⟨f k, f k, ?_⟩
        intro i h
        rcases List.mem_cons.mp h with e | h
        · subst i
          exact ⟨ScalarOrder.le_refl _, ScalarOrder.le_refl _⟩
        · exact ⟨ScalarOrder.le_trans hlo (hbox i h).1, ScalarOrder.le_trans (hbox i h).2 hhi⟩

/-- Bounded descent over a finite window, without casts or convergence. -/
theorem descent_window (F : Nat → R) (T : Nat) (gamma : R)
    (hd : ∀ t, T ≤ t → F (t+1) + gamma ≤ F t) (n : Nat) :
    F (T+n) + accumulated gamma n ≤ F T := by
  induction n with
  | zero =>
    change F T + 0 ≤ F T
    have h : F T + 0 = F T := by grind only
    rw [h]
    exact ScalarOrder.le_refl _
  | succ n ih =>
    have hstep := hd (T+n) (by omega)
    have hsum := ScalarOrder.add_le_add hstep (ScalarOrder.le_refl (accumulated gamma n))
    have he : F (T+(n+1)) + accumulated gamma (n+1) =
        (F (T+n+1) + gamma) + accumulated gamma n := by
      change F (T+(n+1)) + (accumulated gamma n + gamma) =
        (F (T+n+1) + gamma) + accumulated gamma n
      have hnat : T+(n+1) = T+n+1 := by omega
      rw [hnat]
      grind only
    rw [he]
    exact ScalarOrder.le_trans hsum ih

theorem bounded_descent_false [ArchOrder R] (F : Nat → R) (T : Nat)
    (gamma lo hi : R) (hg : 0 < gamma)
    (hd : ∀ t, T ≤ t → F (t+1) + gamma ≤ F t)
    (hb : ∀ t, lo ≤ F t ∧ F t ≤ hi) : False := by
  obtain ⟨n, hn⟩ := ArchOrder.escape gamma lo hi hg
  have h1 := ScalarOrder.add_le_add (hb (T+n)).1 (ScalarOrder.le_refl (accumulated gamma n))
  have h2 := descent_window F T gamma hd n
  exact ScalarOrder.not_le_of_lt hn (ScalarOrder.le_trans h1 (ScalarOrder.le_trans h2 (hb T).2))

/-- The gap is measured along the actual ordinary-time iterates. Packet
    domination and the Poisson equations imply unbounded descent, in
    conflict with finite coordinate bounds. -/
theorem ordinary_gap_false [ArchOrder R] (xs : List V)
    (P0 P1 : V → V → R) (xi g a0 a1 h0 h1 : V → R)
    (hp0 : Stochastic xs P0) (hp1 : Stochastic xs P1) (hx : Probability xs xi)
    (ha0 : ∀ i, i ∈ xs → a0 i = col xs P0 a0 i)
    (ha1 : ∀ i, i ∈ xs → a1 i = col xs P1 a1 i)
    (hh0 : ∀ i, i ∈ xs → h0 i = (g i - a0 i) + col xs P0 h0 i)
    (hh1 : ∀ i, i ∈ xs → h1 i = (g i - a1 i) + col xs P1 h1 i)
    (hdom : dot xs xi a0 ≤ dot xs xi a1)
    (T : Nat) (gamma : R) (hg : 0 < gamma)
    (hgap : ∀ t, T ≤ t → gamma ≤ dot xs (trajectory xs P0 xi t) g -
       dot xs (trajectory xs P1 xi t) g) : False := by
  let F := fun t => dot xs (trajectory xs P0 xi t) h0 -
                    dot xs (trajectory xs P1 xi t) h1
  obtain ⟨l0, u0, b0⟩ := exists_box xs h0
  obtain ⟨l1, u1, b1⟩ := exists_box xs h1
  apply bounded_descent_false F T gamma (l0-u1) (u0-l1) hg
  · intro t ht
    have e0 := poisson_step xs P0 xi g a0 h0 ha0 hh0 t
    have e1 := poisson_step xs P1 xi g a1 h1 ha1 hh1 t
    have e : F t - (F (t+1) + gamma) =
        (dot xs (trajectory xs P0 xi t) g - dot xs (trajectory xs P1 xi t) g - gamma)
        + (dot xs xi a1 - dot xs xi a0) := by
      unfold F
      grind only
    apply ScalarOrder.le_of_sub_nonneg
    rw [e]
    exact ScalarOrder.add_nonneg (ScalarOrder.sub_nonneg (hgap t ht)) (ScalarOrder.sub_nonneg hdom)
  · intro t
    have h0b := dot_interval xs (trajectory xs P0 xi t) h0 l0 u0
      (trajectory_probability xs P0 xi hp0 hx t) (fun i hi => (b0 i hi).1) (fun i hi => (b0 i hi).2)
    have h1b := dot_interval xs (trajectory xs P1 xi t) h1 l1 u1
      (trajectory_probability xs P1 xi hp1 hx t) (fun i hi => (b1 i hi).1) (fun i hi => (b1 i hi).2)
    constructor
    · apply ScalarOrder.le_of_sub_nonneg
      have e : F t - (l0-u1) =
          (dot xs (trajectory xs P0 xi t) h0 - l0) +
          (u1 - dot xs (trajectory xs P1 xi t) h1) := by unfold F; grind only
      rw [e]
      exact ScalarOrder.add_nonneg (ScalarOrder.sub_nonneg h0b.1) (ScalarOrder.sub_nonneg h1b.2)
    · apply ScalarOrder.le_of_sub_nonneg
      have e : u0-l1 - F t =
          (u0 - dot xs (trajectory xs P0 xi t) h0) +
          (dot xs (trajectory xs P1 xi t) h1 - l1) := by unfold F; grind only
      rw [e]
      exact ScalarOrder.add_nonneg (ScalarOrder.sub_nonneg h0b.2) (ScalarOrder.sub_nonneg h1b.1)

/-- The packet itself is formed from graph certificates. The only
    problem-specific comparison premise is the ordering of the actual
    harmonic readers; it is not assumed to be a drift or risk identity. -/
theorem grounded_reader_gap_false [ArchOrder R] (xs anchors D : List V)
    (P0 P1 : V → V → R) (block : V → V → Prop)
    (G0 : Grounding xs anchors D P0 block) (G1 : Grounding xs anchors D P1 block)
    (xi g : V → R) (hx : Probability xs xi)
    (hdom : ∀ a0 a1 : V → R,
      (∀ i, i ∈ xs → a0 i = col xs P0 a0 i) →
      (∀ i, i ∈ xs → a1 i = col xs P1 a1 i) →
      (∀ r, r ∈ anchors → ∀ sigma, AnchoredStationary xs P0 block r sigma →
        a0 r = dot xs sigma g) →
      (∀ r, r ∈ anchors → ∀ sigma, AnchoredStationary xs P1 block r sigma →
        a1 r = dot xs sigma g) →
      dot xs xi a0 ≤ dot xs xi a1)
    (T : Nat) (gamma : R) (hg : 0 < gamma)
    (hgap : ∀ t, T ≤ t → gamma ≤ dot xs (trajectory xs P0 xi t) g -
       dot xs (trajectory xs P1 xi t) g) : False := by
  obtain ⟨sigma0, a0, h0, hs0, ha0, hh0, hc0, _⟩ := form_actual_reader G0 g
  obtain ⟨sigma1, a1, h1, hs1, ha1, hh1, hc1, _⟩ := form_actual_reader G1 g
  -- Boundary comparison is applied to the specific stationary rows formed by the solver.
  -- Uniqueness of the class mean follows by pairing any stationary row with the Poisson solution.
  have hb (P : V → V → R) (a h : V → R)
      (G : Grounding xs anchors D P block)
      (hh : ∀ i, i ∈ xs → h i = (g i - a i) + col xs P h i)
      (hc : ∀ r, r ∈ anchors → ∀ i, i ∈ xs → block r i → a i = a r)
      (r : V) (hr : r ∈ anchors) (sigma : V → R)
      (hs : AnchoredStationary xs P block r sigma) : a r = dot xs sigma g := by
    have he : dot xs sigma (fun i => g i - a i) =
        dot xs sigma (fun i => h i - col xs P h i) := by
      unfold dot
      apply ssum_congr
      intro i hi
      have e := hh i hi
      grind only
    rw [dot_sub, dot_sub, pairing] at he
    have heq : dot xs (row xs P sigma) h = dot xs sigma h := by
      unfold dot
      apply ssum_congr
      intro i hi
      rw [hs.1.2 i hi]
    rw [heq] at he
    have hm : dot xs sigma a = a r := by
      unfold dot
      calc
        _ = ssum xs (fun i => sigma i * a r) := by
          apply ssum_congr
          intro i hi
          classical
          by_cases hbi : block r i
          · rw [hc r hr i hi hbi]
          · rw [hs.2.2 i hi hbi]
            grind only
        _ = ssum xs sigma * a r := ssum_mul_right xs sigma (a r)
        _ = a r := by rw [hs.1.1.2]; grind only
    rw [hm] at he
    grind only
  have hb0 := hb P0 a0 h0 G0 hh0 (fun r hr i hi hbi =>
    (hc0 r hr i hi hbi).trans (hc0 r hr r (memA G0 hr) (G0.own r hr)).symm)
  have hb1 := hb P1 a1 h1 G1 hh1 (fun r hr i hi hbi =>
    (hc1 r hr i hi hbi).trans (hc1 r hr r (memA G1 hr) (G1.own r hr)).symm)
  exact ordinary_gap_false xs P0 P1 xi g a0 a1 h0 h1 G0.stochastic G1.stochastic hx
    ha0 ha1 hh0 hh1 (hdom a0 a1 ha0 ha1 hb0 hb1) T gamma hg hgap

#print axioms trajectory_probability
#print axioms harmonic_conserved
#print axioms poisson_step
#print axioms dot_interval
#print axioms descent_window
#print axioms bounded_descent_false
#print axioms ordinary_gap_false
#print axioms grounded_reader_gap_false

end Scientific.Inference.CSP0028RealCompatibleDrift
