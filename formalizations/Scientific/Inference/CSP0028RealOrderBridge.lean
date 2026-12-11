import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Scientific.Inference.CSP0028HarmonicComparison

/-!
Instantiate the checked finite algebra over actual real numbers and discharge
the ordinary-time risk cutoff using the scalar infimum of tail suprema.
No Markov convergence theorem, spectral theory, or entropy theorem is imported.
-/
namespace Scientific.Inference.CSP0028RealOrderBridge
open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift
open CSP0028HarmonicComparison
noncomputable section

local instance : ScalarOrder ℝ where
  zero_nonneg := le_rfl
  zero_lt_one := zero_lt_one
  add_nonneg := add_nonneg
  add_pos_left := add_pos_of_pos_of_nonneg
  add_pos_right := add_pos_of_nonneg_of_pos
  mul_nonneg := mul_nonneg
  mul_pos := mul_pos
  div_nonneg := div_nonneg
  div_pos := div_pos
  nonneg_of_pos := le_of_lt
  ne_zero_of_pos := ne_of_gt
  le_of_sub_nonneg := sub_nonneg.mp
  sub_nonneg := sub_nonneg.mpr
  sub_pos := sub_pos.mpr
  le_trans := le_trans
  add_le_add := add_le_add
  le_refl := le_refl
  le_total := le_total
  not_le_of_lt := fun h hn => (not_lt_of_ge hn) h

theorem accumulated_eq_nsmul (g : ℝ) (n : Nat) :
    accumulated g n = n • g := by
  induction n with
  | zero => simp [accumulated]
  | succ n ih => simp [accumulated, ih, succ_nsmul, add_comm]

local instance : ArchOrder ℝ where
  escape gamma lo hi hg := by
    obtain ⟨n, hn⟩ := exists_lt_nsmul hg (hi-lo)
    refine ⟨n, ?_⟩
    rw [accumulated_eq_nsmul]
    simpa [add_comm] using (sub_lt_iff_lt_add.mp hn)

def tailSup (e : Nat → ℝ) (T : Nat) : ℝ :=
  sSup (Set.range (fun n : Nat => e (T+n)))

/-- The usual scalar limsup, defined directly for bounded sequences. -/
def riskLimsup (e : Nat → ℝ) : ℝ :=
  sInf (Set.range (tailSup e))

theorem cutoff_of_riskLimsup (e : Nat → ℝ) (delta zeta : ℝ)
    (hbound : ∀ t, e t ≤ 1) (hr : riskLimsup e ≤ delta) (hz : 0 < zeta) :
    ∃ T : Nat, ∀ t, T ≤ t → e t ≤ delta + zeta := by
  have hn : (Set.range (tailSup e)).Nonempty := ⟨tailSup e 0, ⟨0, rfl⟩⟩
  have hlt : riskLimsup e < delta + zeta :=
    lt_of_le_of_lt hr (lt_add_of_pos_right _ hz)
  obtain ⟨y, ⟨T, rfl⟩, hy⟩ := exists_lt_of_csInf_lt hn hlt
  refine ⟨T, ?_⟩
  intro t ht
  have hb : BddAbove (Set.range (fun n : Nat => e (T+n))) := by
    refine ⟨1, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact hbound _
  have hm : e t ∈ Set.range (fun n : Nat => e (T+n)) := by
    refine ⟨t-T, ?_⟩
    rw [Nat.add_sub_of_le ht]
  exact le_of_lt (lt_of_le_of_lt (le_csSup hb hm) hy)

universe u
variable {V : Type u}

/-- The two ordinary-time risks contradict the formed affine comparison for
    every real transition kernel satisfying the stated finite graph and chart
    hypotheses. Neither a limiting occupation law nor a supplied drift
    potential is required. -/
theorem real_risk_contradiction (xs anchors D : List V)
    (P0 P1 : V → V → ℝ) (block : V → V → Prop)
    (G0 : Grounding xs anchors D P0 block) (G1 : Grounding xs anchors D P1 block)
    (xi g : V → ℝ) (hx : Probability xs xi)
    (hg : ∀ i, i ∈ xs → 0 ≤ g i ∧ g i ≤ 1)
    (hdefect : ∀ i, i ∈ D →
      (formed xs anchors D P0 block G0 g).a i ≤
        col xs P1 (formed xs anchors D P0 block G0 g).a i)
    (hclasses : ∀ r, r ∈ anchors →
      (∀ i, i ∈ xs → block r i → g i = g r) ∨
      (∀ i, i ∈ D → row xs P1 ((formed xs anchors D P0 block G0 g).sigma r) i =
        (formed xs anchors D P0 block G0 g).sigma r i))
    (delta : ℝ) (hd : delta < 1 / 2)
    (hnull : riskLimsup (fun t => 1 - dot xs (trajectory xs P0 xi t) g) ≤ delta)
    (halt : riskLimsup (fun t => dot xs (trajectory xs P1 xi t) g) ≤ delta) : False := by
  let zeta := (1 - 2*delta) / 4
  let gamma := (1 - 2*delta) / 2
  have hz : 0 < zeta := by unfold zeta; grind
  have hgamma : 0 < gamma := by unfold gamma; grind
  have hr0 (t : Nat) : 1 - dot xs (trajectory xs P0 xi t) g ≤ 1 := by
    have hh := dot_interval xs (trajectory xs P0 xi t) g 0 1
      (trajectory_probability xs P0 xi G0.stochastic hx t)
      (fun i hi => (hg i hi).1) (fun i hi => (hg i hi).2)
    grind
  have hr1 (t : Nat) : dot xs (trajectory xs P1 xi t) g ≤ 1 :=
    (dot_interval xs (trajectory xs P1 xi t) g 0 1
      (trajectory_probability xs P1 xi G1.stochastic hx t)
      (fun i hi => (hg i hi).1) (fun i hi => (hg i hi).2)).2
  obtain ⟨T0, h0⟩ := cutoff_of_riskLimsup _ delta zeta hr0 hnull hz
  obtain ⟨T1, h1⟩ := cutoff_of_riskLimsup _ delta zeta hr1 halt hz
  apply reference_chart_gap_false xs anchors D P0 P1 block G0 G1 xi g hx
    hdefect hclasses (max T0 T1) gamma hgamma
  intro t ht
  have h₀ := h0 t (Nat.le_trans (Nat.le_max_left _ _) ht)
  have h₁ := h1 t (Nat.le_trans (Nat.le_max_right _ _) ht)
  unfold gamma zeta at *
  grind

#print axioms accumulated_eq_nsmul
#print axioms cutoff_of_riskLimsup
#print axioms real_risk_contradiction

end
end Scientific.Inference.CSP0028RealOrderBridge
