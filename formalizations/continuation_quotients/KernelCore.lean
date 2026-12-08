import Mathlib

/-! Kernel-checked components: exact collision conditions for common
linear codes, one-step continuation invariance, and finite description
capacity. The complete manuscript theorems are not formalized. -/

theorem shared_code_collision
    {V W U M : Type*} [AddCommGroup V] [AddCommGroup W]
    [AddCommGroup U] [AddCommGroup M]
    (p : V →+ W) (s : V →+ U) (h : W →+ M)
    (hs : ∀ z, s z = 0 → h (p z) = 0 → p z = 0)
    {x y : V} (hside : s x = s y) (hcode : h (p x) = h (p y)) :
    p x = p y := by
  have hz : s (x-y) = 0 := by rw [map_sub, hside, sub_self]
  have hc : h (p (x-y)) = 0 := by
    rw [map_sub, map_sub, hcode, sub_self]
  have hp := hs (x-y) hz hc
  simpa only [map_sub, sub_eq_zero] using hp

theorem kernel_invariant_of_all_words
    {X I Y : Type*} (A : I → X → X) (C : X → Y)
    (run : List I → X → X)
    (hcons : ∀ i w x, run (i::w) x = run w (A i x))
    {x y : X} (h : ∀ w, C (run w x) = C (run w y)) (i : I) :
    ∀ w, C (run w (A i x)) = C (run w (A i y)) := by
  intro w
  simpa only [hcons] using h (i::w)

theorem description_capacity {X M : Type*} [Fintype X] [Fintype M]
    (encode : X → M) (decode : M → X)
    (h : ∀ x, decode (encode x) = x) :
    Fintype.card X ≤ Fintype.card M :=
  Fintype.card_le_of_injective encode (fun x y he => by
    simpa only [h] using congrArg decode he)

#print axioms shared_code_collision
#print axioms kernel_invariant_of_all_words
#print axioms description_capacity
