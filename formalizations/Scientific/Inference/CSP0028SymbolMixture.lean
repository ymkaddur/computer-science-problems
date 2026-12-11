import Scientific.Inference.CSP0028HarmonicComparison

/-!
Symbol mixtures, positive-support transfer and actual affine reader features.
The graph of the reference is still supplied as a finite grounding certificate.
The theorem does not assume equality of occupations or of final reader values.
-/
namespace Scientific.Inference.CSP0028SymbolMixture
open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift
open CSP0028HarmonicComparison
universe u v w
variable {V : Type u} {I : Type v} {R : Type w} [Lean.Grind.Field R]

def mix (symbols : List I) (p : I → R) (K : I → V → V → R) (i j : V) : R :=
  ssum symbols (fun a => p a * K a i j)

theorem exchange (is : List I) (vs : List V) (f : I → V → R) :
    ssum is (fun i => ssum vs (f i)) = ssum vs (fun v => ssum is (fun i => f i v)) := by
  induction is with
  | nil => exact (ssum_zero vs).symm
  | cons i is ih =>
    change ssum vs (f i) + ssum is (fun j => ssum vs (f j)) =
      ssum vs (fun v => f i v + ssum is (fun j => f j v))
    rw [ih, ssum_add]

theorem col_mix (symbols : List I) (xs : List V) (p : I → R)
    (K : I → V → V → R) (a : V → R) (i : V) :
    col xs (mix symbols p K) a i =
      ssum symbols (fun k => p k * col xs (K k) a i) := by
  unfold col mix
  calc
    _ = ssum xs (fun j => ssum symbols (fun k => p k * K k i j * a j)) := by
      apply ssum_congr
      intro j _
      exact (ssum_mul_right symbols _ _).symm
    _ = ssum symbols (fun k => ssum xs (fun j => p k * K k i j * a j)) :=
      (exchange symbols xs _).symm
    _ = _ := by
      apply ssum_congr
      intro k _
      rw [← ssum_scale]
      apply ssum_congr
      intro j _
      grind only

theorem row_mix (symbols : List I) (xs : List V) (p : I → R)
    (K : I → V → V → R) (a : V → R) (i : V) :
    row xs (mix symbols p K) a i =
      ssum symbols (fun k => p k * row xs (K k) a i) := by
  unfold row mix
  calc
    _ = ssum xs (fun j => ssum symbols (fun k => a j * (p k * K k j i))) := by
      apply ssum_congr
      intro j _
      exact (ssum_scale symbols _ _).symm
    _ = ssum symbols (fun k => ssum xs (fun j => a j * (p k * K k j i))) :=
      (exchange symbols xs _).symm
    _ = _ := by
      apply ssum_congr
      intro k _
      rw [← ssum_scale]
      apply ssum_congr
      intro j _
      grind only

variable [LE R] [LT R] [ScalarOrder R]

/-- The extra scalar dichotomy is ordinary trichotomy restricted to
    nonnegative scalars. No graph or reader statement is axiomatized. -/
class PositiveDichotomy (R : Type w) [Lean.Grind.Field R] [LE R] [LT R] : Prop where
  zero_or_pos : ∀ x : R, 0 ≤ x → x = 0 ∨ 0 < x

theorem mix_stochastic (symbols : List I) (xs : List V) (p : I → R)
    (K : I → V → V → R) (hp : Probability symbols p)
    (hK : ∀ k, k ∈ symbols → Stochastic xs (K k)) :
    Stochastic xs (mix symbols p K) := by
  refine ⟨?_, ?_⟩
  · intro i j
    exact ssum_nonneg symbols _ (fun k hk =>
      ScalarOrder.mul_nonneg (hp.1 k hk) ((hK k hk).1 i j))
  · intro i hi
    unfold mix
    rw [← exchange symbols xs (fun k j => p k * K k i j)]
    calc
      _ = ssum symbols p := by
        apply ssum_congr
        intro k hk
        rw [ssum_scale, (hK k hk).2 i hi]
        grind only
      _ = 1 := hp.2

theorem sum_pos_of_member (xs : List V) (f : V → R) (i : V)
    (hi : i ∈ xs) (hp : 0 < f i) (hn : ∀ j, j ∈ xs → 0 ≤ f j) :
    0 < ssum xs f := by
  induction xs with
  | nil => simp at hi
  | cons k xs ih =>
    rcases List.mem_cons.mp hi with h | h
    · subst i
      exact ScalarOrder.add_pos_left hp (ssum_nonneg xs f (fun j hj => hn j (by simp [hj])))
    · exact ScalarOrder.add_pos_right (hn k (by simp))
        (ih h (fun j hj => hn j (by simp [hj])))

variable [PositiveDichotomy R]

theorem sum_pos_iff (xs : List V) (f : V → R)
    (hn : ∀ j, j ∈ xs → 0 ≤ f j) :
    0 < ssum xs f ↔ ∃ j, j ∈ xs ∧ 0 < f j := by
  constructor
  · intro hp
    classical
    by_cases h : ∃ j, j ∈ xs ∧ 0 < f j
    · exact h
    · have hz : ∀ j, j ∈ xs → f j = 0 := by
        intro j hj
        rcases PositiveDichotomy.zero_or_pos (f j) (hn j hj) with hzero | hpos
        · exact hzero
        · exact False.elim (h ⟨j, hj, hpos⟩)
      have hs := ssum_congr xs f (fun _ => (0 : R)) hz
      rw [ssum_zero] at hs
      rw [hs] at hp
      exact False.elim (ScalarOrder.not_le_of_lt hp (ScalarOrder.le_refl _))
  · rintro ⟨j, hj, hp⟩
    exact sum_pos_of_member xs f j hj hp hn

theorem mix_pos_iff (symbols : List I) (p : I → R)
    (K : I → V → V → R) (hp : ∀ k, k ∈ symbols → 0 < p k)
    (hK : ∀ k, k ∈ symbols → ∀ i j, 0 ≤ K k i j) (i j : V) :
    0 < mix symbols p K i j ↔ ∃ k, k ∈ symbols ∧ 0 < K k i j := by
  unfold mix
  rw [sum_pos_iff symbols _ (fun k hk =>
    ScalarOrder.mul_nonneg (ScalarOrder.nonneg_of_pos (hp k hk)) (hK k hk i j))]
  constructor
  · rintro ⟨k, hk, hpos⟩
    rcases PositiveDichotomy.zero_or_pos (K k i j) (hK k hk i j) with hz | hpos'
    · rw [hz] at hpos
      have hzero : p k * 0 = (0 : R) := by grind only
      rw [hzero] at hpos
      exact False.elim (ScalarOrder.not_le_of_lt hpos (ScalarOrder.le_refl _))
    · exact ⟨k, hk, hpos'⟩
  · rintro ⟨k, hk, hpos⟩
    exact ⟨k, hk, ScalarOrder.mul_pos (hp k hk) hpos⟩

/-- All full-support mixtures have the same finite grounding. In particular
    the target grounding is constructed from the reference, not supplied. -/
theorem transfer_grounding (symbols : List I) (xs anchors D : List V)
    (p q : I → R) (K : I → V → V → R) (block : V → V → Prop)
    (hp : ∀ k, k ∈ symbols → 0 < p k) (hq : ∀ k, k ∈ symbols → 0 < q k)
    (hqm : ssum symbols q = 1)
    (hK : ∀ k, k ∈ symbols → Stochastic xs (K k))
    (G : Grounding xs anchors D (mix symbols p K) block) :
    Grounding xs anchors D (mix symbols q K) block := by
  let P := mix symbols p K
  let Q := mix symbols q K
  have hn := fun k hk => (hK k hk).1
  have hQ : Stochastic xs Q := mix_stochastic symbols xs q K
    ⟨fun k hk => ScalarOrder.nonneg_of_pos (hq k hk), hqm⟩ hK
  have he (i j : V) : 0 < P i j ↔ 0 < Q i j :=
    (mix_pos_iff symbols p K hp hn i j).trans (mix_pos_iff symbols q K hq hn i j).symm
  have hl (i : V) : 0 < ssum anchors (P i) → 0 < ssum anchors (Q i) := by
    intro h
    obtain ⟨j, hj, hpos⟩ := (sum_pos_iff anchors (P i) (fun j _ => G.stochastic.1 i j)).mp h
    exact sum_pos_of_member anchors (Q i) j hj ((he i j).mp hpos) (fun j _ => hQ.1 i j)
  refine ⟨G.partition, G.nodupAll, G.nodupAnchors, G.nodupD, G.separated, hQ, ?_,
    G.own, G.only_anchor, ?_⟩
  · exact escape_mono D _ _ _ _ hl (fun i j h => (he i j).mp h) G.escape
  · intro r hr i hi j hj hbi hbj
    have hz := G.closed r hr i hi j hj hbi hbj
    rcases PositiveDichotomy.zero_or_pos (Q i j) (hQ.1 i j) with hzero | hpos
    · exact hzero
    · have hbad := (he i j).mpr hpos
      change 0 < P i j at hbad
      change P i j = 0 at hz
      rw [hz] at hbad
      exact False.elim (ScalarOrder.not_le_of_lt hbad (ScalarOrder.le_refl _))

/-- The symbol-conditioned features themselves suffice for the ordinary-time
    contradiction. The common support transfer and comparison are in the
    proof, including all omitted anchor equations. -/
theorem symbol_chart_gap_false [ArchOrder R] (symbols : List I) (xs anchors D : List V)
    (p q : I → R) (K : I → V → V → R) (block : V → V → Prop)
    (hp : ∀ k, k ∈ symbols → 0 < p k) (hq : ∀ k, k ∈ symbols → 0 < q k)
    (hqm : ssum symbols q = 1) (hK : ∀ k, k ∈ symbols → Stochastic xs (K k))
    (G : Grounding xs anchors D (mix symbols p K) block)
    (xi g : V → R) (hx : Probability xs xi)
    (hcol : ∀ i, i ∈ D →
      ssum symbols (fun k => p k * col xs (K k) (formed xs anchors D (mix symbols p K) block G g).a i) ≤
      ssum symbols (fun k => q k * col xs (K k) (formed xs anchors D (mix symbols p K) block G g).a i))
    (hrow : ∀ r, r ∈ anchors →
      (∀ i, i ∈ xs → block r i → g i = g r) ∨
      (∀ i, i ∈ D →
        ssum symbols (fun k => p k * row xs (K k) ((formed xs anchors D (mix symbols p K) block G g).sigma r) i) =
        ssum symbols (fun k => q k * row xs (K k) ((formed xs anchors D (mix symbols p K) block G g).sigma r) i)))
    (T : Nat) (gamma : R) (hg : 0 < gamma)
    (hgap : ∀ t, T ≤ t → gamma ≤ dot xs (trajectory xs (mix symbols p K) xi t) g -
       dot xs (trajectory xs (mix symbols q K) xi t) g) : False := by
  let P := mix symbols p K
  let Q := mix symbols q K
  let G1 := transfer_grounding symbols xs anchors D p q K block hp hq hqm hK G
  let C := formed xs anchors D P block G g
  apply reference_chart_gap_false xs anchors D P Q block G G1 xi g hx ?_ ?_ T gamma hg hgap
  · intro i hi
    change C.a i ≤ col xs Q C.a i
    rw [C.harmonic i (memD G hi)]
    change col xs (mix symbols p K) C.a i ≤ col xs (mix symbols q K) C.a i
    rw [col_mix, col_mix]
    exact hcol i hi
  · intro r hr
    rcases hrow r hr with hconst | heq
    · exact Or.inl hconst
    · apply Or.inr
      intro i hi
      change row xs Q (C.sigma r) i = C.sigma r i
      rw [← (C.stat r hr).1.2 i (memD G hi)]
      change row xs (mix symbols q K) (C.sigma r) i = row xs (mix symbols p K) (C.sigma r) i
      rw [row_mix, row_mix]
      exact (heq i hi).symm

#print axioms col_mix
#print axioms row_mix
#print axioms mix_pos_iff
#print axioms transfer_grounding
#print axioms symbol_chart_gap_false

end Scientific.Inference.CSP0028SymbolMixture
