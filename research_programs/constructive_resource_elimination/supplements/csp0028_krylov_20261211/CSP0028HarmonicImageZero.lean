import Scientific.Inference.CSP0028RealCompatibleDrift

/-!
NOT_RUN candidate. Exclude a nonzero harmonic column in the image of
I-P on the actual finite carrier, by reusing the checked ordinary
Poisson drift, harmonic conservation, and bounded descent declarations.
No graph, stationary row, polynomial, matrix inverse, or limit is supplied.
The scalar trichotomy is explicit because ScalarOrder deliberately has
a minimal interface. Rank-nullity and the observable quotient are
separate mathematical obligations, not asserted by this theorem.
-/
namespace Scientific.Inference.CSP0028HarmonicImageZero

open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift

universe u v
variable {V : Type u} {R : Type v} [Lean.Grind.Field R]
variable [LE R] [LT R] [ScalarOrder R]

private theorem zero_dot (xs : List V) (x : V → R) :
    dot xs x (fun _ => 0) = 0 := by
  unfold dot
  calc
    _ = ssum xs (fun _ => (0:R)) :=
      ssum_congr xs _ _ (by intro i _; grind only)
    _ = _ := ssum_zero xs

private theorem zero_harmonic (xs : List V) (P : V → V → R) :
    ∀ i, i ∈ xs → (0:R) = col xs P (fun _ => 0) i := by
  intro i _
  unfold col
  symm
  calc
    _ = ssum xs (fun _ => (0:R)) :=
      ssum_congr xs _ _ (by intro j _; grind only)
    _ = _ := ssum_zero xs

/-- A harmonic residual cannot be nonzero at any actual initial
    probability row. The proof uses the actual finite iterates. -/
theorem harmonic_image_zero_at_probability [ArchOrder R]
    (xs : List V) (P : V → V → R) (xi a h : V → R)
    (hp : Stochastic xs P) (hx : Probability xs xi)
    (ha : ∀ i, i ∈ xs → a i = col xs P a i)
    (hh : ∀ i, i ∈ xs → a i = h i - col xs P h i)
    (htrich : ∀ b : R, b = 0 ∨ 0 < b ∨ b < 0) :
    dot xs xi a = 0 := by
  let F := fun t => dot xs (trajectory xs P xi t) h
  let b := dot xs xi a
  obtain ⟨lo,hi,hbox⟩ := exists_box xs h
  have hb : ∀ t, lo ≤ F t ∧ F t ≤ hi := by
    intro t
    exact dot_interval xs (trajectory xs P xi t) h lo hi
      (trajectory_probability xs P xi hp hx t)
      (fun i hi => (hbox i hi).1) (fun i hi => (hbox i hi).2)
  have heq : ∀ t, F t - F (t+1) = b := by
    intro t
    have hh0 : ∀ i, i ∈ xs →
        h i = (a i - (0:R)) + col xs P h i := by
      intro i hi
      have he := hh i hi
      grind only
    have he := poisson_step xs P xi a (fun _ => 0) h
      (zero_harmonic xs P) hh0 t
    rw [zero_dot, harmonic_conserved xs P xi a ha t] at he
    unfold F b
    grind only
  rcases htrich b with hz | hp | hn
  · exact hz
  · exfalso
    apply bounded_descent_false F 0 b lo hi hp
    · intro t _
      have he := heq t
      have hh' : F (t+1) + b = F t := by grind only
      rw [hh']
      exact ScalarOrder.le_refl _
    · exact hb
  · exfalso
    let G := fun t => (0:R) - F t
    have hpos : 0 < (0:R)-b := ScalarOrder.sub_pos hn
    apply bounded_descent_false G 0 ((0:R)-b) ((0:R)-hi) ((0:R)-lo) hpos
    · intro t _
      have he := heq t
      have hh' : G (t+1) + ((0:R)-b) = G t := by
        unfold G
        grind only
      rw [hh']
      exact ScalarOrder.le_refl _
    · intro t
      constructor
      · apply ScalarOrder.le_of_sub_nonneg
        have he : G t - ((0:R)-hi) = hi - F t := by
          unfold G
          grind only
        rw [he]
        exact ScalarOrder.sub_nonneg (hb t).2
      · apply ScalarOrder.le_of_sub_nonneg
        have he : (0:R)-lo-G t = F t-lo := by
          unfold G
          grind only
        rw [he]
        exact ScalarOrder.sub_nonneg (hb t).1

/-- Actual coordinate detection by a formed point-mass initial row.
    This conclusion is the kernel/image intersection obstruction on the
    finite carrier, not the subsequent rank-nullity or entropy theorem. -/
theorem harmonic_image_zero_on_carrier [ArchOrder R]
    (xs : List V) (hn : xs.Nodup) (P : V → V → R) (a h : V → R)
    (hp : Stochastic xs P)
    (ha : ∀ i, i ∈ xs → a i = col xs P a i)
    (hh : ∀ i, i ∈ xs → a i = h i - col xs P h i)
    (htrich : ∀ b : R, b = 0 ∨ 0 < b ∨ b < 0) :
    ∀ i, i ∈ xs → a i = 0 := by
  classical
  intro i hi
  let xi : V → R := fun j => if j = i then 1 else 0
  have hxi : Probability xs xi := by
    refine ⟨?_,?_⟩
    · intro j _
      unfold xi
      split
      · exact ScalarOrder.nonneg_of_pos ScalarOrder.zero_lt_one
      · exact ScalarOrder.zero_nonneg
    · have he := ssum_single xs i xi hn hi
          (fun j _ hj => by simp [xi,hj])
      rw [he]
      simp [xi]
  have hdot : dot xs xi a = a i := by
    unfold dot
    rw [ssum_single xs i (fun j => xi j * a j) hn hi
      (by intro j _ hj; have he : xi j = 0 := by simp [xi,hj]; rw [he]; grind only)]
    have he : xi i = 1 := by simp [xi]
    rw [he]
    grind only
  rw [← hdot]
  exact harmonic_image_zero_at_probability xs P xi a h hp hxi ha hh htrich

#print axioms harmonic_image_zero_on_carrier

end Scientific.Inference.CSP0028HarmonicImageZero
