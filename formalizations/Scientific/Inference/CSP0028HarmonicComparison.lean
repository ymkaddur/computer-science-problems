import Scientific.Inference.CSP0028RealCompatibleDrift

/-!
Comparison from actual formed reader certificates. Only nonanchor equations
of stationary rows and nonnegative harmonic defects are used; occupation
rows, class-entry fluxes and global matrix inverses are unnecessary.
-/
namespace Scientific.Inference.CSP0028HarmonicComparison
open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift
universe u v
variable {V : Type u} {R : Type v} [Lean.Grind.Field R] [LE R] [LT R]

/-- The nonanchor stationary equations determine the remaining anchor equation
    for a row supported on one closed block. -/
theorem stationary_chart (xs anchors D : List V) (P : V → V → R)
    (block : V → V → Prop) (G : Grounding xs anchors D P block)
    (r : V) (hr : r ∈ anchors) (sigma : V → R)
    (hp : Probability xs sigma) (ha : 0 < sigma r)
    (hs : ∀ i, i ∈ xs → ¬ block r i → sigma i = 0)
    (hD : ∀ i, i ∈ D → row xs P sigma i = sigma i) :
    AnchoredStationary xs P block r sigma := by
  classical
  have hOther : ∀ q, q ∈ anchors → q ≠ r → row xs P sigma q = sigma q := by
    intro q hq hne
    have hnot : ¬ block r q := fun h => hne (G.only_anchor r hr q hq h)
    unfold row
    rw [hs q (memA G hq) hnot]
    calc
      _ = ssum xs (fun _ => (0 : R)) := by
        apply ssum_congr
        intro j hj
        by_cases hb : block r j
        · rw [G.closed r hr j hj q (memA G hq) hb hnot]
          grind only
        · rw [hs j hj hb]
          grind only
      _ = 0 := ssum_zero xs
  have hrest : ∀ i, i ∈ xs → i ≠ r → row xs P sigma i - sigma i = 0 := by
    intro i hi hne
    rcases split_mem G hi with hA | hD'
    · rw [hOther i hA hne]
      grind only
    · rw [hD i hD']
      grind only
  have hsum : ssum xs (fun i => row xs P sigma i - sigma i) = 0 := by
    rw [ssum_sub, row_mass xs P sigma G.stochastic]
    grind only
  rw [ssum_single xs r _ G.nodupAll (memA G hr) hrest] at hsum
  refine ⟨⟨hp, ?_⟩, ha, hs⟩
  intro i hi
  by_cases h : i = r
  · subst i
    grind only
  · have hh := hrest i hi h
    grind only

/-- A stationary row supported on a constant-reader class gives exactly
    that constant, even if its other coordinates change. -/
theorem constant_reader_mean (xs : List V) (P : V → V → R)
    (block : V → V → Prop) (r : V) (sigma g : V → R) (c : R)
    (hs : AnchoredStationary xs P block r sigma)
    (hg : ∀ i, i ∈ xs → block r i → g i = c) :
    dot xs sigma g = c := by
  classical
  unfold dot
  calc
    _ = ssum xs (fun i => sigma i * c) := by
      apply ssum_congr
      intro i hi
      by_cases hb : block r i
      · rw [hg i hi hb]
      · rw [hs.2.2 i hi hb]
        grind only
    _ = ssum xs sigma * c := ssum_mul_right xs sigma c
    _ = c := by rw [hs.1.1.2]; grind only

/-- Pair the Poisson equation with any anchored stationary row. This
    identifies its reader mean even without a separate uniqueness theorem. -/
theorem reader_mean (xs anchors : List V) (P : V → V → R)
    (block : V → V → Prop)
    (a h g : V → R)
    (hh : ∀ i, i ∈ xs → h i = (g i - a i) + col xs P h i)
    (hc : ∀ r, r ∈ anchors → ∀ i, i ∈ xs → block r i → a i = a r)
    (r : V) (hr : r ∈ anchors) (sigma : V → R)
    (hs : AnchoredStationary xs P block r sigma) :
    a r = dot xs sigma g := by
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
  have hm := constant_reader_mean xs P block r sigma a (a r) hs (hc r hr)
  rw [hm] at he
  grind only

variable [ScalarOrder R]

/-- Comparison for the actual grounded solution, with possibly signed
    coordinates. Positivity is applied to the difference equation. -/
theorem subharmonic_comparison (xs anchors D : List V) (P : V → V → R)
    (block : V → V → Prop) (G : Grounding xs anchors D P block)
    (a b : V → R)
    (ha : ∀ i, i ∈ D → a i ≤ col xs P a i)
    (hb : ∀ i, i ∈ D → b i = col xs P b i)
    (hA : ∀ r, r ∈ anchors → a r ≤ b r) :
    ∀ i, i ∈ xs → a i ≤ b i := by
  classical
  let u := fun i => b i - a i
  let rhs := fun i => if i ∈ D then
    (col xs P a i - a i) + ssum anchors (fun j => P i j * u j) else 0
  have hpos : ∀ i, 0 ≤ rhs i := by
    intro i
    by_cases hi : i ∈ D
    · simp only [rhs, if_pos hi]
      exact ScalarOrder.add_nonneg (ScalarOrder.sub_nonneg (ha i hi))
        (ssum_nonneg anchors _ (fun j hj => ScalarOrder.mul_nonneg
          (G.stochastic.1 i j) (ScalarOrder.sub_nonneg (hA j hj))))
    · simp only [rhs, if_neg hi]
      exact ScalarOrder.zero_nonneg
  have hsol : Solves D (orient false P) rhs u := by
    intro i hi
    have hcol : col xs P b i - col xs P a i = col xs P u i := by
      unfold col
      rw [← ssum_sub]
      apply ssum_congr
      intro j hj
      unfold u
      grind only
    have he := hb i hi
    have hu : u i = (col xs P a i - a i) + col xs P u i := by
      unfold u at *
      grind only
    have hsplit : col xs P u i =
        ssum anchors (fun j => P i j * u j) +
        ssum D (fun j => P i j * u j) := split_sum G _
    rw [hsplit] at hu
    change u i = rhs i + ssum D (fun j => P i j * u j)
    simp only [rhs, if_pos hi]
    grind only
  obtain ⟨v, _, huniq, hvpos⟩ := finite_solver D false P
    (fun i => ssum anchors (P i)) rhs G.nodupD (grounded_killed G) G.escape
  intro i hi
  rcases split_mem G hi with h | h
  · exact hA i h
  · apply ScalarOrder.le_of_sub_nonneg
    change 0 ≤ u i
    rw [huniq u hsol i h]
    exact hvpos hpos i h

structure ReaderCertificate (xs anchors : List V) (P : V → V → R)
    (block : V → V → Prop) (g : V → R) where
  sigma : V → V → R
  a : V → R
  h : V → R
  stat : ∀ r, r ∈ anchors → AnchoredStationary xs P block r (sigma r)
  harmonic : ∀ i, i ∈ xs → a i = col xs P a i
  poisson : ∀ i, i ∈ xs → h i = (g i - a i) + col xs P h i
  terminal : ∀ r, r ∈ anchors → ∀ i, i ∈ xs → block r i →
    a i = dot xs (sigma r) g

/-- Choose only certificates proved to exist by positive elimination. -/
noncomputable def formed (xs anchors D : List V) (P : V → V → R)
    (block : V → V → Prop) (G : Grounding xs anchors D P block) (g : V → R) :
    ReaderCertificate xs anchors P block g :=
  Classical.choice (by
    obtain ⟨sigma, a, h, hs, ha, hh, hc, _⟩ := form_actual_reader G g
    exact ⟨⟨sigma, a, h, hs, ha, hh, hc⟩⟩)

/-- Each class either has constant reader or preserves the reference
    stationary feature equations on nonanchors. Transient features only
    have to increase. Both actual certificates are formed here. -/
theorem reference_chart_gap_false [ArchOrder R] (xs anchors D : List V)
    (P0 P1 : V → V → R) (block : V → V → Prop)
    (G0 : Grounding xs anchors D P0 block) (G1 : Grounding xs anchors D P1 block)
    (xi g : V → R) (hx : Probability xs xi)
    (hdefect : ∀ i, i ∈ D →
      (formed xs anchors D P0 block G0 g).a i ≤
        col xs P1 (formed xs anchors D P0 block G0 g).a i)
    (hclasses : ∀ r, r ∈ anchors →
      (∀ i, i ∈ xs → block r i → g i = g r) ∨
      (∀ i, i ∈ D → row xs P1 ((formed xs anchors D P0 block G0 g).sigma r) i =
        (formed xs anchors D P0 block G0 g).sigma r i))
    (T : Nat) (gamma : R) (hg : 0 < gamma)
    (hgap : ∀ t, T ≤ t → gamma ≤ dot xs (trajectory xs P0 xi t) g -
       dot xs (trajectory xs P1 xi t) g) : False := by
  let C0 := formed xs anchors D P0 block G0 g
  let C1 := formed xs anchors D P1 block G1 g
  have hanchor : ∀ r, r ∈ anchors → C0.a r ≤ C1.a r := by
    intro r hr
    have h0 := C0.terminal r hr r (memA G0 hr) (G0.own r hr)
    have h1 := C1.terminal r hr r (memA G1 hr) (G1.own r hr)
    have he : C0.a r = C1.a r := by
      rcases hclasses r hr with hconst | hrow
      · rw [h0, h1, constant_reader_mean xs P0 block r (C0.sigma r) g (g r)
          (C0.stat r hr) hconst,
          constant_reader_mean xs P1 block r (C1.sigma r) g (g r)
          (C1.stat r hr) hconst]
      · have hs0 := C0.stat r hr
        have hs1 := stationary_chart xs anchors D P1 block G1 r hr (C0.sigma r)
          hs0.1.1 hs0.2.1 hs0.2.2 hrow
        have hmean := reader_mean xs anchors P1 block C1.a C1.h g C1.poisson
          (fun q hq i hi hb =>
            (C1.terminal q hq i hi hb).trans
              (C1.terminal q hq q (memA G1 hq) (G1.own q hq)).symm) r hr (C0.sigma r) hs1
        exact h0.trans hmean.symm
    rw [he]
    exact ScalarOrder.le_refl _
  have hdom := subharmonic_comparison xs anchors D P1 block G1 C0.a C1.a
    hdefect (fun i hi => C1.harmonic i (memD G1 hi)) hanchor
  exact ordinary_gap_false xs P0 P1 xi g C0.a C1.a C0.h C1.h
    G0.stochastic G1.stochastic hx C0.harmonic C1.harmonic C0.poisson C1.poisson
    (dot_mono xs xi C0.a C1.a hx.1 hdom) T gamma hg hgap

#print axioms stationary_chart
#print axioms constant_reader_mean
#print axioms reader_mean
#print axioms subharmonic_comparison
#print axioms reference_chart_gap_false

end Scientific.Inference.CSP0028HarmonicComparison
