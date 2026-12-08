import Mathlib

/- Reachability and invariant covers for an arbitrary input alphabet. -/
namespace ContinuationInformation

variable {X A Q Y : Type*}

def evolve (F : A → X → X) (x : X) (ws : List A) : X :=
  ws.foldl (fun u a => F a u) x

def memory (U : Q → A → Q) (q : Q) (ws : List A) : Q :=
  ws.foldl U q

def reachable (F : A → X → X) (S : X → Q) (U : Q → A → Q)
    (q : Q) : Set X :=
  {x | ∃ x₀ ws, evolve F x₀ ws = x ∧ memory U (S x₀) ws = q}

theorem reachable_initial (F : A → X → X) (S : X → Q) (U : Q → A → Q)
    (x : X) : x ∈ reachable F S U (S x) := by
  exact ⟨x, [], rfl, rfl⟩

theorem reachable_transition (F : A → X → X) (S : X → Q) (U : Q → A → Q)
    (q : Q) (a : A) (x : X) (hx : x ∈ reachable F S U q) :
    F a x ∈ reachable F S U (U q a) := by
  obtain ⟨x₀, ws, h₁, h₂⟩ := hx
  refine ⟨x₀, ws ++ [a], ?_, ?_⟩
  · simp [evolve, List.foldl_append, ← h₁]
  · simp [memory, List.foldl_append, ← h₂]

theorem invariant_cover_iff (F : A → X → X) (S : X → Q) (U : Q → A → Q)
    (safe : Q → X → Prop) :
    (∀ x ws, safe (memory U (S x) ws) (evolve F x ws)) ↔
    ∃ C : Q → Set X,
      (∀ x, x ∈ C (S x)) ∧
      (∀ q a x, x ∈ C q → F a x ∈ C (U q a)) ∧
      (∀ q x, x ∈ C q → safe q x) := by
  constructor
  · intro h
    refine ⟨reachable F S U, reachable_initial F S U,
      reachable_transition F S U, ?_⟩
    intro q x hx
    obtain ⟨x₀, ws, h₁, h₂⟩ := hx
    rw [← h₁, ← h₂]
    exact h x₀ ws
  · rintro ⟨C, hinit, hstep, hs⟩ x ws
    have hr : ∀ (ws : List A), ∀ q x, x ∈ C q →
        evolve F x ws ∈ C (memory U q ws) := by
      intro ws
      induction ws with
      | nil =>
        intro q x hx
        exact hx
      | cons a ws ih =>
        intro q x hx
        exact ih (U q a) (F a x) (hstep q a x hx)
    exact hs _ _ (hr ws (S x) x (hinit x))

/- If each interval image is contained in an indexed interval with strictly
   ordered endpoints, the exact scalar lower bound follows. The extraction of
   a sorted maximal family from arbitrary finite boxes is outside this file. -/
theorem ordered_endpoint
    (l u : ℕ → ℝ) (i : ℕ) (a : ℝ)
    (ha : 0 < a) (hl : 0 < l (i+1))
    (hl1 : l (i+1) ≤ 1)
    (hleft : ∀ j, i+1 ≤ j → l (i+1) ≤ l j)
    (hright : ∀ j, j ≤ i → u j ≤ u i)
    (hcover : ∀ z : ℝ, 0 ≤ z → z ≤ 1 →
      ∃ j : ℕ, l j ≤ (1-a)*l (i+1)+a*z ∧
        (1-a)*u (i+1)+a*z ≤ u j) :
    u (i+1)-u i ≤ a*(u (i+1)-l (i+1)) := by
  by_contra hn
  have hp : 0 < u (i+1)-u i-a*(u (i+1)-l (i+1)) := by linarith
  let δ : ℝ := min (a*l (i+1)/2) ((u (i+1)-u i-a*(u (i+1)-l (i+1)))/2)
  have hal := mul_pos ha hl
  have hd : 0 < δ := by
    dsimp [δ]
    exact lt_min (by linarith) (by linarith)
  have hsmall : δ ≤ (u (i+1)-u i-a*(u (i+1)-l (i+1)))/2 := min_le_right _ _
  have hhalf : δ ≤ a*l (i+1)/2 := min_le_left _ _
  let z : ℝ := l (i+1)-δ/a
  have hz0 : 0 ≤ z := by
    dsimp [z]
    apply sub_nonneg.mpr
    apply (div_le_iff₀ ha).mpr
    nlinarith
  have hz1 : z ≤ 1 := by
    dsimp [z]
    have hh := div_nonneg hd.le ha.le
    linarith
  have heq : a*z = a*l (i+1)-δ := by
    dsimp [z]
    field_simp
  obtain ⟨j,hj₁,hj₂⟩ := hcover z hz0 hz1
  have hj : j ≤ i := by
    by_contra h
    have hji : i+1 ≤ j := by omega
    have hh := hleft j hji
    nlinarith
  have hprev := hright j hj
  nlinarith

theorem contained_center_bound (l u l' u' z a : ℝ)
    (h₁ : l' ≤ (1-a)*l+a*z)
    (h₂ : (1-a)*u+a*z ≤ u') :
    |(l'+u')/2 - ((1-a)*(l+u)/2+a*z)| ≤
      ((u'-l')-(1-a)*(u-l))/2 := by
  apply abs_le.mpr
  constructor <;> linarith

/- The exact scalar bilinear-gradient identities. -/
theorem product_step (a b e t : ℝ) :
    (a-t*e*b)*(b-t*e*a) =
      a*b-t*e*(a^2+b^2)+t^2*e^2*(a*b) := by ring

theorem energy_step (a b e t : ℝ) :
    (a-t*e*b)^2+(b-t*e*a)^2 =
      (1+t^2*e^2)*(a^2+b^2)-4*t*e*(a*b) := by ring

theorem scalar_energy_identifiable (p s₁ s₂ t e : ℝ)
    (ht : t ≠ 0) (he : e ≠ 0)
    (h : p-t*e*s₁+t^2*e^2*p = p-t*e*s₂+t^2*e^2*p) :
    s₁=s₂ := by
  have hmul : (t*e)*(s₁-s₂)=0 := by linarith
  exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left (mul_ne_zero ht he))

end ContinuationInformation

#print axioms ContinuationInformation.reachable_initial
#print axioms ContinuationInformation.reachable_transition
#print axioms ContinuationInformation.invariant_cover_iff
#print axioms ContinuationInformation.ordered_endpoint
#print axioms ContinuationInformation.contained_center_bound
#print axioms ContinuationInformation.product_step
#print axioms ContinuationInformation.energy_step
#print axioms ContinuationInformation.scalar_energy_identifiable
