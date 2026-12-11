import Init

/-!
Candidate only, NOT_RUN. Algebraic core of the direct complement-image
argument and the multiplication-only coefficient transport in edition 6.

The first lemma uses the actual kernel and surjectivity contracts supplied
by primitive pairing elimination. It does not formalize formation of Smith
normal form, the DVR realization, or the full minimum-width algorithm.
-/
namespace AnchoredComplement

universe u v w

structure PairingMaps (V : Type u) (M : Type v) (W : Type w) where
  zeroM : M
  zeroW : W
  subV : V → V → V
  subM : M → M → M
  subW : W → W → W
  scaleV : V → V
  scaleM : M → M
  scaleW : W → W
  embedM : M → V
  embedW : W → V
  f : V → M
  g : V → W
  f_sub : ∀ x y, f (subV x y) = subM (f x) (f y)
  g_sub : ∀ x y, g (subV x y) = subW (g x) (g y)
  f_scale : ∀ x, f (scaleV x) = scaleM (f x)
  g_scale : ∀ x, g (scaleV x) = scaleW (g x)
  subM_self : ∀ x, subM x x = zeroM
  subW_zero : ∀ x, subW x zeroW = x
  g_embedM_zero : ∀ x, g (embedM x) = zeroW

/-- A scaled image bound transfers to the perpendicular via a constructive
subtraction, without cancellation of the scale. -/
theorem complement_scaled_image
    {V : Type u} {M : Type v} {W : Type w}
    (P : PairingMaps V M W)
    (hsurj : ∀ z, ∃ v, P.g v = z)
    (hker : ∀ v, P.f v = P.zeroM → ∃ w, P.embedW w = v)
    (hscaled : ∀ y, ∃ a, P.f (P.embedM a) = P.scaleM y) :
    ∀ z, ∃ w, P.g (P.embedW w) = P.scaleW z := by
  intro z
  obtain ⟨v, hv⟩ := hsurj z
  obtain ⟨a, ha⟩ := hscaled (P.f v)
  let v' := P.subV (P.scaleV v) (P.embedM a)
  have hf : P.f v' = P.zeroM := by
    change P.f (P.subV (P.scaleV v) (P.embedM a)) = P.zeroM
    rw [P.f_sub, P.f_scale, ha, P.subM_self]
  obtain ⟨w, hw⟩ := hker v' hf
  refine ⟨w, ?_⟩
  rw [hw]
  change P.g (P.subV (P.scaleV v) (P.embedM a)) = P.scaleW z
  rw [P.g_sub, P.g_scale, hv, P.g_embedM_zero, P.subW_zero]

structure PowerAction (A : Type u) where
  scale : Nat → A → A
  scale_add : ∀ a b x, scale a (scale b x) = scale (a + b) x

theorem sufficient_gap (a b d : Nat) (h : b + 2*d ≤ a) :
    d + b/2 ≤ a/2 := by omega

/-- The diagonal transport is an identity of multiplication by powers,
not a division in the finite scalar ring. -/
theorem coefficient_transport
    {A : Type u} (P : PowerAction A)
    (a b d : Nat) (z : A) (h : b + 2*d ≤ a) :
    P.scale (b/2) (P.scale (a/2-d-b/2) z) = P.scale (a/2-d) z := by
  have hh := sufficient_gap a b d h
  rw [P.scale_add]
  have heq : b/2 + (a/2-d-b/2) = a/2-d := by omega
  rw [heq]

#print axioms complement_scaled_image
#print axioms sufficient_gap
#print axioms coefficient_transport

end AnchoredComplement
