import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.Linarith

/-!
# Exact capacity and coordinate maxima on series-parallel trees

The mathematical interface is a supplied directed two-terminal construction
tree. Every leaf represents one distinct arc. At a series node the two
terminal flows agree; at a parallel node they add. An external return
capacity bounds the root flow. No graph-recognition claim is implicit.

This module is a formalization candidate. It has not yet been accepted by
the Lean kernel. It formalizes the fixed-capacity construction, not the
parametric envelope, convex-order lift, or complexity analysis.
-/

namespace Scientific.Moments.SeriesParallel

inductive Network where
  | edge (cap : ℚ)
  | serial (left right : Network)
  | parallel (left right : Network)

open Network

/-- Distinct leaf occurrences, including parallel copies. -/
def Leaf : Network → Type
  | edge _ => Unit
  | serial a b => Sum (Leaf a) (Leaf b)
  | parallel a b => Sum (Leaf a) (Leaf b)

abbrev Routing (n : Network) := Leaf n → ℚ

def nonnegative : Network → Prop
  | edge c => 0 ≤ c
  | serial a b => nonnegative a ∧ nonnegative b
  | parallel a b => nonnegative a ∧ nonnegative b

def capacity : Network → ℚ
  | edge c => c
  | serial a b => min (capacity a) (capacity b)
  | parallel a b => capacity a + capacity b

def value : (n : Network) → Routing n → ℚ
  | edge _, f => f ()
  | serial a _, f => value a (fun i => f (Sum.inl i))
  | parallel a b, f =>
      value a (fun i => f (Sum.inl i)) + value b (fun i => f (Sum.inr i))

def valid : (n : Network) → Routing n → Prop
  | edge c, f => 0 ≤ f () ∧ f () ≤ c
  | serial a b, f =>
      valid a (fun i => f (Sum.inl i)) ∧
      valid b (fun i => f (Sum.inr i)) ∧
      value a (fun i => f (Sum.inl i)) = value b (fun i => f (Sum.inr i))
  | parallel a b, f =>
      valid a (fun i => f (Sum.inl i)) ∧ valid b (fun i => f (Sum.inr i))

/-- Construct an arbitrary admissible terminal amount, with no search. -/
def route : (n : Network) → ℚ → Routing n
  | edge _, x => fun _ => x
  | serial a b, x => Sum.elim (route a x) (route b x)
  | parallel a b, x =>
      Sum.elim (route a (min x (capacity a))) (route b (x - min x (capacity a)))

theorem capacity_nonnegative (n : Network) :
    nonnegative n → 0 ≤ capacity n := by
  induction n with
  | edge c => exact id
  | serial a b ia ib =>
      intro h
      exact le_min (ia h.1) (ib h.2)
  | parallel a b ia ib =>
      intro h
      exact add_nonneg (ia h.1) (ib h.2)

theorem valid_bounds (n : Network) : ∀ f : Routing n,
    valid n f → 0 ≤ value n f ∧ value n f ≤ capacity n := by
  induction n with
  | edge c =>
      intro f hf
      exact hf
  | serial a b ia ib =>
      intro f hf
      obtain ⟨ha, hb, hab⟩ := hf
      have ha' := ia _ ha
      have hb' := ib _ hb
      exact ⟨ha'.1, le_min ha'.2 ((le_of_eq hab).trans hb'.2)⟩
  | parallel a b ia ib =>
      intro f hf
      have ha := ia _ hf.1
      have hb := ib _ hf.2
      exact ⟨add_nonneg ha.1 hb.1, add_le_add ha.2 hb.2⟩

theorem value_mono (n : Network) : ∀ f g : Routing n,
    (∀ i, f i ≤ g i) → value n f ≤ value n g := by
  induction n with
  | edge c =>
      intro f g h
      exact h ()
  | serial a b ia ib =>
      intro f g h
      exact ia _ _ (fun i => h (Sum.inl i))
  | parallel a b ia ib =>
      intro f g h
      exact add_le_add (ia _ _ (fun i => h (Sum.inl i)))
        (ib _ _ (fun i => h (Sum.inr i)))

/-- The interval of feasible terminal values is exactly the recursively
computed capacity interval. -/
theorem route_correct (n : Network) : ∀ x : ℚ,
    nonnegative n → 0 ≤ x → x ≤ capacity n →
    valid n (route n x) ∧ value n (route n x) = x := by
  induction n with
  | edge c =>
      intro x _ hx hc
      exact ⟨⟨hx, hc⟩, rfl⟩
  | serial a b ia ib =>
      intro x hn hx hc
      have ha := ia x hn.1 hx (hc.trans (min_le_left _ _))
      have hb := ib x hn.2 hx (hc.trans (min_le_right _ _))
      exact ⟨⟨ha.1, hb.1, ha.2.trans hb.2.symm⟩, ha.2⟩
  | parallel a b ia ib =>
      intro x hn hx hc
      have hca := capacity_nonnegative a hn.1
      have hcb := capacity_nonnegative b hn.2
      have hl : 0 ≤ min x (capacity a) := le_min hx hca
      have hr : 0 ≤ x - min x (capacity a) := sub_nonneg.mpr (min_le_left _ _)
      have hrb : x - min x (capacity a) ≤ capacity b := by
        by_cases h : x ≤ capacity a
        · rw [min_eq_left h, sub_self]
          exact hcb
        · rw [min_eq_right (le_of_lt (lt_of_not_ge h))]
          change x ≤ capacity a + capacity b at hc
          linarith
      have ha := ia _ hn.1 hl (min_le_right _ _)
      have hb := ib _ hn.2 hr hrb
      refine ⟨⟨ha.1, hb.1⟩, ?_⟩
      change value a (route a (min x (capacity a))) +
        value b (route b (x - min x (capacity a))) = x
      rw [ha.2, hb.2]
      linarith

theorem feasible_value_iff (n : Network) (hn : nonnegative n) (x : ℚ) :
    (∃ f : Routing n, valid n f ∧ value n f = x) ↔
      0 ≤ x ∧ x ≤ capacity n := by
  constructor
  · rintro ⟨f, hf, he⟩
    simpa only [he] using valid_bounds n f hf
  · rintro ⟨hx, hc⟩
    exact ⟨route n x, route_correct n x hn hx hc⟩

/-- The downward pass. This is a vector of individually attained maxima;
it is not assumed to be a feasible routing. -/
def maxima : (n : Network) → ℚ → Routing n
  | edge _, T => fun _ => T
  | serial a b, T => Sum.elim (maxima a T) (maxima b T)
  | parallel a b, T =>
      Sum.elim (maxima a (min T (capacity a))) (maxima b (min T (capacity b)))

def within (n : Network) (T : ℚ) (f : Routing n) : Prop :=
  valid n f ∧ value n f ≤ T

/-- Every capped routing is bounded above, coordinate by coordinate,
by the downward pass. -/
theorem maxima_upper (n : Network) : ∀ T : ℚ,
    ∀ f : Routing n, 0 ≤ T → T ≤ capacity n → within n T f →
      ∀ i : Leaf n, f i ≤ maxima n T i := by
  induction n with
  | edge c =>
      intro T f _ _ hf i
      cases i
      exact hf.2
  | serial a b ia ib =>
      intro T f hT hc hf i
      obtain ⟨⟨ha, hb, hab⟩, hv⟩ := hf
      change Sum (Leaf a) (Leaf b) at i
      cases i with
      | inl i =>
          exact ia T _ hT (hc.trans (min_le_left _ _)) ⟨ha, hv⟩ i
      | inr i =>
          exact ib T _ hT (hc.trans (min_le_right _ _))
            ⟨hb, (le_of_eq hab.symm).trans hv⟩ i
  | parallel a b ia ib =>
      intro T f hT _ hf i
      obtain ⟨⟨ha, hb⟩, hv⟩ := hf
      have hab := valid_bounds a _ ha
      have hbb := valid_bounds b _ hb
      change value a (fun i => f (Sum.inl i)) +
        value b (fun i => f (Sum.inr i)) ≤ T at hv
      have hla : value a (fun i => f (Sum.inl i)) ≤ T := by linarith [hbb.1]
      have hlb : value b (fun i => f (Sum.inr i)) ≤ T := by linarith [hab.1]
      change Sum (Leaf a) (Leaf b) at i
      cases i with
      | inl i =>
          exact ia _ _ (le_min hT (hab.1.trans hab.2)) (min_le_right _ _)
            ⟨ha, le_min hla hab.2⟩ i
      | inr i =>
          exact ib _ _ (le_min hT (hbb.1.trans hbb.2)) (min_le_right _ _)
            ⟨hb, le_min hlb hbb.2⟩ i

/-- For each individual leaf the bound is attained by an actual capped
routing, without requiring simultaneous attainment at other leaves. -/
theorem maxima_attained (n : Network) : ∀ T : ℚ,
    nonnegative n → 0 ≤ T → T ≤ capacity n →
    ∀ i : Leaf n, ∃ f : Routing n, within n T f ∧ f i = maxima n T i := by
  induction n with
  | edge c =>
      intro T _ hT hc i
      cases i
      exact ⟨fun _ => T, ⟨⟨hT, hc⟩, le_rfl⟩, rfl⟩
  | serial a b ia ib =>
      intro T hn hT hc i
      have hca := hc.trans (min_le_left _ _)
      have hcb := hc.trans (min_le_right _ _)
      change Sum (Leaf a) (Leaf b) at i
      cases i with
      | inl i =>
          obtain ⟨f, ⟨hf, hv⟩, he⟩ := ia T hn.1 hT hca i
          have hg := route_correct b (value a f) hn.2
            (valid_bounds a f hf).1 (hv.trans hcb)
          exact ⟨Sum.elim f (route b (value a f)),
            ⟨⟨hf, hg.1, hg.2.symm⟩, hv⟩, he⟩
      | inr i =>
          obtain ⟨g, ⟨hg, hv⟩, he⟩ := ib T hn.2 hT hcb i
          have hf := route_correct a (value b g) hn.1
            (valid_bounds b g hg).1 (hv.trans hca)
          refine ⟨Sum.elim (route a (value b g)) g, ⟨⟨hf.1, hg, hf.2⟩, ?_⟩, he⟩
          change value a (route a (value b g)) ≤ T
          rw [hf.2]
          exact hv
  | parallel a b ia ib =>
      intro T hn hT _ i
      have hca := capacity_nonnegative a hn.1
      have hcb := capacity_nonnegative b hn.2
      change Sum (Leaf a) (Leaf b) at i
      cases i with
      | inl i =>
          obtain ⟨f, ⟨hf, hv⟩, he⟩ :=
            ia _ hn.1 (le_min hT hca) (min_le_right _ _) i
          have hg := route_correct b 0 hn.2 le_rfl hcb
          refine ⟨Sum.elim f (route b 0), ⟨⟨hf, hg.1⟩, ?_⟩, he⟩
          change value a f + value b (route b 0) ≤ T
          rw [hg.2, add_zero]
          exact hv.trans (min_le_left _ _)
      | inr i =>
          obtain ⟨g, ⟨hg, hv⟩, he⟩ :=
            ib _ hn.2 (le_min hT hcb) (min_le_right _ _) i
          have hf := route_correct a 0 hn.1 le_rfl hca
          refine ⟨Sum.elim (route a 0) g, ⟨⟨hf.1, hg⟩, ?_⟩, he⟩
          change value a (route a 0) + value b g ≤ T
          rw [hf.2, zero_add]
          exact hv.trans (min_le_left _ _)

/-- The single feasibility check is necessary and sufficient for all
individual coordinate maxima to be simultaneously attained. -/
theorem greatest_routing_iff (n : Network) (T : ℚ)
    (hn : nonnegative n) (hT : 0 ≤ T) (hc : T ≤ capacity n) :
    (∃ f : Routing n, within n T f ∧
      ∀ g : Routing n, within n T g → ∀ i, g i ≤ f i) ↔
      within n T (maxima n T) := by
  constructor
  · rintro ⟨f, hf, hgreat⟩
    have he : f = maxima n T := by
      funext i
      apply le_antisymm (maxima_upper n T f hT hc hf i)
      obtain ⟨g, hg, hi⟩ := maxima_attained n T hn hT hc i
      rw [← hi]
      exact hgreat g hg i
    simpa only [he] using hf
  · intro hm
    exact ⟨maxima n T, hm, fun g hg => maxima_upper n T g hT hc hg⟩

/-- Feasibility of the simultaneous maxima also entails attaining the
external return-flow bound T. -/
theorem maxima_value_eq (n : Network) (T : ℚ)
    (hn : nonnegative n) (hT : 0 ≤ T) (hc : T ≤ capacity n)
    (hm : within n T (maxima n T)) : value n (maxima n T) = T := by
  apply le_antisymm hm.2
  have hr := route_correct n T hn hT hc
  have hdom := maxima_upper n T (route n T) hT hc ⟨hr.1, hr.2.le⟩
  have hv := value_mono n (route n T) (maxima n T) hdom
  simpa only [hr.2] using hv

/-- Local exact check at every parallel split. -/
def compatible : Network → ℚ → Prop
  | edge _, _ => True
  | serial a b, T => compatible a T ∧ compatible b T
  | parallel a b, T =>
      min T (capacity a) + min T (capacity b) = T ∧
      compatible a (min T (capacity a)) ∧ compatible b (min T (capacity b))

theorem compatible_iff (n : Network) : ∀ T : ℚ,
    nonnegative n → 0 ≤ T → T ≤ capacity n →
    (compatible n T ↔
      valid n (maxima n T) ∧ value n (maxima n T) = T) := by
  induction n with
  | edge c =>
      intro T _ hT hc
      constructor
      · intro _
        exact ⟨⟨hT, hc⟩, rfl⟩
      · intro _
        trivial
  | serial a b ia ib =>
      intro T hn hT hc
      have ha := ia T hn.1 hT (hc.trans (min_le_left _ _))
      have hb := ib T hn.2 hT (hc.trans (min_le_right _ _))
      constructor
      · intro h
        have h₁ := ha.mp h.1
        have h₂ := hb.mp h.2
        exact ⟨⟨h₁.1, h₂.1, h₁.2.trans h₂.2.symm⟩, h₁.2⟩
      · intro h
        obtain ⟨⟨h₁, h₂, he⟩, hv⟩ := h
        exact ⟨ha.mpr ⟨h₁, hv⟩, hb.mpr ⟨h₂, he.symm.trans hv⟩⟩
  | parallel a b ia ib =>
      intro T hn hT _
      let A := min T (capacity a)
      let B := min T (capacity b)
      have hA : 0 ≤ A := le_min hT (capacity_nonnegative a hn.1)
      have hB : 0 ≤ B := le_min hT (capacity_nonnegative b hn.2)
      have hAc : A ≤ capacity a := min_le_right _ _
      have hBc : B ≤ capacity b := min_le_right _ _
      have ha := ia A hn.1 hA hAc
      have hb := ib B hn.2 hB hBc
      constructor
      · intro h
        obtain ⟨hs, h₁, h₂⟩ := h
        have ha' := ha.mp h₁
        have hb' := hb.mp h₂
        refine ⟨⟨ha'.1, hb'.1⟩, ?_⟩
        change value a (maxima a A) + value b (maxima b B) = T
        rw [ha'.2, hb'.2]
        exact hs
      · intro h
        obtain ⟨⟨h₁, h₂⟩, hs⟩ := h
        change valid a (maxima a A) at h₁
        change valid b (maxima b B) at h₂
        change value a (maxima a A) + value b (maxima b B) = T at hs
        have hva := valid_bounds a _ h₁
        have hvb := valid_bounds b _ h₂
        have hla : value a (maxima a A) ≤ T := by linarith [hvb.1]
        have hlb : value b (maxima b B) ≤ T := by linarith [hva.1]
        have va := maxima_value_eq a A hn.1 hA hAc ⟨h₁, le_min hla hva.2⟩
        have vb := maxima_value_eq b B hn.2 hB hBc ⟨h₂, le_min hlb hvb.2⟩
        refine ⟨?_, ha.mpr ⟨h₁, va⟩, hb.mpr ⟨h₂, vb⟩⟩
        rw [va, vb] at hs
        exact hs

/-- A supplied return capacity R. Every coordinate optimum can be attained
simultaneously exactly when the local compatibility checks succeed. -/
theorem returned_network_iff (n : Network) (R : ℚ)
    (hn : nonnegative n) (hR : 0 ≤ R) :
    (∃ f : Routing n, within n (min R (capacity n)) f ∧
      ∀ g : Routing n, within n (min R (capacity n)) g → ∀ i, g i ≤ f i) ↔
      compatible n (min R (capacity n)) := by
  let T := min R (capacity n)
  have ht : 0 ≤ T := le_min hR (capacity_nonnegative n hn)
  have hc : T ≤ capacity n := min_le_right _ _
  rw [greatest_routing_iff n T hn ht hc, compatible_iff n T hn ht hc]
  constructor
  · intro h
    exact ⟨h.1, maxima_value_eq n T hn ht hc h⟩
  · rintro ⟨h, he⟩
    exact ⟨h, he.le⟩

end Scientific.Moments.SeriesParallel

#print axioms Scientific.Moments.SeriesParallel.feasible_value_iff
#print axioms Scientific.Moments.SeriesParallel.maxima_attained
#print axioms Scientific.Moments.SeriesParallel.returned_network_iff
