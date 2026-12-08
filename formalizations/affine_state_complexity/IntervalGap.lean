import Mathlib

/-! Kernel-checked interval inequalities.
The hypothesis is the obstruction forced by image containment for
two successive maximal reachable intervals. It is not the full
state-complexity theorem. -/

theorem adjacent_gap
    (a l r lnext : ℝ)
    (ha : 0 < a) (ha1 : a ≤ 1) (hr : r < 1)
    (h : ∀ z : ℝ, r < z → z ≤ 1 →
      lnext ≤ (1-a)*l+a*z ∨ (1-a)*r+a*z ≤ r) :
    lnext-l ≤ a*(r-l) := by
  by_contra! hn
  let d : ℝ := lnext - ((1-a)*l+a*r)
  have hd : 0 < d := by dsimp [d]; linarith
  let delta : ℝ := min ((1-r)/2) (d/2)
  have hdelta : 0 < delta := lt_min (by linarith) (by linarith)
  have hdr : delta ≤ (1-r)/2 := min_le_left _ _
  have hdd : delta ≤ d/2 := min_le_right _ _
  have hprod : a*delta ≤ delta := by
    nlinarith [mul_nonneg (sub_nonneg.mpr ha1) (le_of_lt hdelta)]
  have hz : r+delta ≤ 1 := by linarith
  have heq : d = lnext - ((1-a)*l+a*r) := rfl
  rcases h (r+delta) (by linarith) hz with hh | hh
  · linarith
  · nlinarith [mul_pos ha hdelta]

theorem finite_cover_width
    (a w : ℝ) (N : ℕ) (h : 1 ≤ w + (N : ℝ)*a*w) :
    1 ≤ w*(1+(N : ℝ)*a) := by
  calc
    1 ≤ w + (N : ℝ)*a*w := h
    _ = w*(1+(N : ℝ)*a) := by ring

/-- Candidate finite-dimensional core of the lower bound. Indices
    0 through N describe N+1 inclusion-maximal intervals in sorted order.
    The obstruction hypothesis is exactly the disjunction forced by
    adjacent image containment; the reachable-set reduction is in the paper. -/
theorem sorted_cover_lower
    (N : ℕ) (a w : ℝ) (l r : ℕ → ℝ)
    (ha : 0 < a) (ha1 : a ≤ 1) (hl : l 0 = 0) (hr : r N = 1)
    (hwidth : ∀ i ≤ N, r i - l i ≤ w)
    (hrlt : ∀ i < N, r i < 1)
    (h : ∀ i < N, ∀ z : ℝ, r i < z → z ≤ 1 →
      l (i+1) ≤ (1-a)*l i+a*z ∨ (1-a)*r i+a*z ≤ r i) :
    1 ≤ w*(1+(N : ℝ)*a) := by
  have hg : ∀ i < N, l (i+1) - l i ≤ a*w := by
    intro i hi
    have hgap := adjacent_gap a (l i) (r i) (l (i+1)) ha ha1
      (hrlt i hi) (h i hi)
    exact hgap.trans (mul_le_mul_of_nonneg_left
      (hwidth i (Nat.le_of_lt hi)) (le_of_lt ha))
  have hsum : ∀ i ≤ N, l i ≤ (i : ℝ)*a*w := by
    intro i
    induction i with
    | zero =>
      intro hi
      simp [hl]
    | succ i ih =>
      intro hi
      have hilt : i < N := by omega
      have hp := ih (Nat.le_of_lt hilt)
      have hstep := hg i hilt
      rw [Nat.cast_succ]
      linarith
  have hend := hsum N (le_refl N)
  have hw := hwidth N (le_refl N)
  rw [hr] at hw
  apply finite_cover_width a w N
  linarith

/-- One interval of the optimal equal-spacing cover contains an image
    whose left endpoint is within one grid gap of its own left endpoint. -/
theorem image_fits_grid_interval
    (a w l s u : ℝ)
    (hleft : l ≤ s) (hgap : s-l ≤ a*w)
    (hlen : u-s ≤ (1-a)*w) :
    l ≤ s ∧ u ≤ l+w := by
  constructor
  · exact hleft
  · linarith

#print axioms adjacent_gap
#print axioms finite_cover_width
#print axioms sorted_cover_lower
#print axioms image_fits_grid_interval
