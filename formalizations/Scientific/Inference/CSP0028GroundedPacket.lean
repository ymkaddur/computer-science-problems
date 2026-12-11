import Scientific.Inference.CSP0028OrderedElimination

/-!
Generic finite anchored packet formation. The hypotheses describe finite
lists, stochasticity, accessible killing, and closed classes with distinct
anchors. No stationary distribution, Poisson solution, or matrix inverse
is supplied as an assumption to the formation theorem.
Candidate source: no kernel execution is claimed.
-/

namespace Scientific.Inference.CSP0028GroundedPacket

open CSP0028OrderedElimination
universe u v
variable {V : Type u} {R : Type v} [Lean.Grind.Field R]

def dot (xs : List V) (x y : V → R) : R := ssum xs (fun i => x i * y i)
def row (xs : List V) (P : V → V → R) (x : V → R) (i : V) : R :=
  ssum xs (fun j => x j * P j i)
def col (xs : List V) (P : V → V → R) (y : V → R) (i : V) : R :=
  ssum xs (fun j => P i j * y j)

theorem ssum_append (xs ys : List V) (f : V → R) :
    ssum (xs ++ ys) f = ssum xs f + ssum ys f := by
  induction xs with
  | nil =>
    change ssum ys f = (0 : R) + ssum ys f
    grind only
  | cons k xs ih =>
    change f k + ssum (xs ++ ys) f = (f k + ssum xs f) + ssum ys f
    rw [ih]
    grind only

theorem ssum_perm {xs ys : List V} (hp : xs.Perm ys) (f : V → R) :
    ssum xs f = ssum ys f := by
  induction hp with
  | nil => rfl
  | cons k _ ih =>
    simp only [ssum]
    rw [ih]
  | swap a b ys =>
    simp only [ssum]
    grind only
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem ssum_sub (xs : List V) (f g : V → R) :
    ssum xs (fun i => f i - g i) = ssum xs f - ssum xs g := by
  induction xs with
  | nil =>
    change (0 : R) = 0 - 0
    grind only
  | cons k xs ih =>
    change (f k - g k) + ssum xs (fun i => f i - g i) =
      (f k + ssum xs f) - (g k + ssum xs g)
    rw [ih]
    grind only

theorem ssum_mul_right (xs : List V) (f : V → R) (c : R) :
    ssum xs (fun i => f i * c) = ssum xs f * c := by
  calc
    _ = ssum xs (fun i => c * f i) := ssum_congr xs _ _ (by intro i _; grind only)
    _ = c * ssum xs f := ssum_scale xs c f
    _ = _ := by grind only

theorem ssum_exchange (xs ys : List V) (f : V → V → R) :
    ssum xs (fun i => ssum ys (f i)) = ssum ys (fun j => ssum xs (fun i => f i j)) := by
  induction xs with
  | nil => exact (ssum_zero ys).symm
  | cons k xs ih =>
    change ssum ys (f k) + ssum xs (fun i => ssum ys (f i)) =
      ssum ys (fun j => f k j + ssum xs (fun i => f i j))
    rw [ih, ssum_add]

theorem ssum_single (xs : List V) (r : V) (f : V → R)
    (hn : xs.Nodup) (hr : r ∈ xs)
    (hz : ∀ i, i ∈ xs → i ≠ r → f i = 0) : ssum xs f = f r := by
  classical
  induction xs with
  | nil => simp at hr
  | cons k xs ih =>
    have hkn := (List.nodup_cons.mp hn).1
    have hxn := (List.nodup_cons.mp hn).2
    by_cases he : k = r
    · subst k
      have hsum : ssum xs f = 0 := by
        calc
          _ = ssum xs (fun _ => (0 : R)) := by
            apply ssum_congr
            intro i hi
            exact hz i (by simp [hi]) (fun h => hkn (h ▸ hi))
          _ = 0 := ssum_zero xs
      change f r + ssum xs f = f r
      rw [hsum]
      grind only
    · have hrt : r ∈ xs := by
        rcases List.mem_cons.mp hr with h | h
        · exact False.elim (he h.symm)
        · exact h
      change f k + ssum xs f = f r
      rw [hz k (by simp) he, ih hxn hrt (fun i hi h => hz i (by simp [hi]) h)]
      grind only

theorem dot_sub (xs : List V) (x f g : V → R) :
    dot xs x (fun i => f i - g i) = dot xs x f - dot xs x g := by
  unfold dot
  calc
    _ = ssum xs (fun i => x i * f i - x i * g i) :=
      ssum_congr xs _ _ (by intro i _; grind only)
    _ = _ := ssum_sub xs _ _

theorem dot_left_sub (xs : List V) (x y f : V → R) :
    dot xs (fun i => x i - y i) f = dot xs x f - dot xs y f := by
  unfold dot
  calc
    _ = ssum xs (fun i => x i * f i - y i * f i) :=
      ssum_congr xs _ _ (by intro i _; grind only)
    _ = _ := ssum_sub xs _ _

theorem pairing (xs : List V) (P : V → V → R) (x f : V → R) :
    dot xs x (col xs P f) = dot xs (row xs P x) f := by
  unfold dot row col
  calc
    _ = ssum xs (fun i => ssum xs (fun j => x i * (P i j * f j))) := by
      apply ssum_congr
      intro i _
      exact (ssum_scale xs (x i) _).symm
    _ = ssum xs (fun j => ssum xs (fun i => x i * (P i j * f j))) :=
      ssum_exchange xs xs _
    _ = _ := by
      apply ssum_congr
      intro j _
      calc
        _ = ssum xs (fun i => (x i * P i j) * f j) :=
          ssum_congr xs _ _ (by intro i _; grind only)
        _ = _ := ssum_mul_right xs _ _

variable [LE R]

def Stochastic (xs : List V) (P : V → V → R) : Prop :=
  (∀ i j, 0 ≤ P i j) ∧ (∀ i, i ∈ xs → ssum xs (P i) = 1)
def Probability (xs : List V) (x : V → R) : Prop :=
  (∀ i, i ∈ xs → 0 ≤ x i) ∧ ssum xs x = 1
def Stationary (xs : List V) (P : V → V → R) (x : V → R) : Prop :=
  Probability xs x ∧ (∀ i, i ∈ xs → row xs P x i = x i)

theorem row_mass (xs : List V) (P : V → V → R) (x : V → R)
    (hp : Stochastic xs P) : ssum xs (row xs P x) = ssum xs x := by
  unfold row
  rw [ssum_exchange]
  apply ssum_congr
  intro i hi
  rw [ssum_scale, hp.2 i hi]
  grind only

variable [LT R]

/-- All data describe the finite carrier. Each anchor has a closed block
    containing it and no other anchor. Reachability to the anchor set gives
    the escape order. No analytic or stationary-solution premise. -/
structure Grounding (all anchors D : List V) (P : V → V → R)
    (block : V → V → Prop) : Prop where
  partition : all.Perm (anchors ++ D)
  nodupAll : all.Nodup
  nodupAnchors : anchors.Nodup
  nodupD : D.Nodup
  separated : ∀ i, i ∈ D → i ∉ anchors
  stochastic : Stochastic all P
  escape : EscapeOrder (fun i => 0 < ssum anchors (P i)) (fun i j => 0 < P i j) D
  own : ∀ r, r ∈ anchors → block r r
  only_anchor : ∀ r, r ∈ anchors → ∀ q, q ∈ anchors → block r q → q = r
  closed : ∀ r, r ∈ anchors → ∀ i, i ∈ all → ∀ j, j ∈ all →
    block r i → ¬ block r j → P i j = 0

def AnchoredStationary (all : List V) (P : V → V → R)
    (block : V → V → Prop) (r : V) (x : V → R) : Prop :=
  Stationary all P x ∧ 0 < x r ∧ (∀ i, i ∈ all → ¬ block r i → x i = 0)

section Ground
variable {all anchors D : List V} {P : V → V → R} {block : V → V → Prop}
variable (G : Grounding all anchors D P block)
include G

theorem memA {i : V} (hi : i ∈ anchors) : i ∈ all :=
  G.partition.mem_iff.mpr (List.mem_append.mpr (Or.inl hi))
theorem memD {i : V} (hi : i ∈ D) : i ∈ all :=
  G.partition.mem_iff.mpr (List.mem_append.mpr (Or.inr hi))
theorem split_mem {i : V} (hi : i ∈ all) : i ∈ anchors ∨ i ∈ D :=
  List.mem_append.mp (G.partition.mem_iff.mp hi)

theorem split_sum (f : V → R) : ssum all f = ssum anchors f + ssum D f :=
  (ssum_perm G.partition f).trans (ssum_append anchors D f)

variable [ScalarOrder R]

theorem grounded_killed : Killed D P (fun i => ssum anchors (P i)) := by
  refine ⟨G.stochastic.1, ?_, ?_⟩
  · intro i
    exact ssum_nonneg anchors (P i) (fun j _ => G.stochastic.1 i j)
  · intro i hi
    have h := G.stochastic.2 i (memD G hi)
    rw [split_sum G] at h
    grind only

/-- Reuse the global killed system for stationary formation. A support theorem
    makes the returned row stay in the closed class of its own anchor. -/
theorem stationary_from_grounding (r : V) (hr : r ∈ anchors) :
    ∃ sigma : V → R, AnchoredStationary all P block r sigma := by
  classical
  obtain ⟨v, hv, _, hvpos⟩ := finite_solver D true P
    (fun i => ssum anchors (P i)) (P r) G.nodupD (grounded_killed G) G.escape
  have hvs := solution_support D true P (fun i => ssum anchors (P i)) (P r) v
    (block r) (grounded_killed G) G.escape hv
    (fun i hi h => G.closed r hr r (memA G hr) i (memD G hi) (G.own r hr) h)
    (fun i hi j hj h₁ h₂ => G.closed r hr j (memD G hj) i (memD G hi) h₂ h₁)
  let z : V → R := fun i => if i ∈ anchors then (if i = r then 1 else 0) else v i
  have hzr : z r = 1 := by simp [z, hr]
  have hzA : ∀ i, i ∈ anchors → i ≠ r → z i = 0 := by
    intro i hi h
    simp [z, hi, h]
  have hzD : ∀ i, i ∈ D → z i = v i := by
    intro i hi
    simp [z, G.separated i hi]
  have hzs : ∀ i, i ∈ all → ¬ block r i → z i = 0 := by
    intro i hi h
    rcases split_mem G hi with ha | hd
    · exact hzA i ha (fun e => h (e.symm ▸ G.own r hr))
    · rw [hzD i hd]
      exact hvs i hd h
  have hzn : ∀ i, i ∈ all → 0 ≤ z i := by
    intro i hi
    rcases split_mem G hi with ha | hd
    · by_cases he : i = r
      · subst i
        rw [hzr]
        exact ScalarOrder.nonneg_of_pos ScalarOrder.zero_lt_one
      · rw [hzA i ha he]
        exact ScalarOrder.zero_nonneg
    · rw [hzD i hd]
      exact hvpos (G.stochastic.1 r) i hd
  have hstatD : ∀ i, i ∈ D → row all P z i = z i := by
    intro i hi
    have hs := hv i hi
    change v i = P r i + ssum D (fun j => P j i * v j) at hs
    have ha : ssum anchors (fun j => z j * P j i) = P r i := by
      rw [ssum_single anchors r _ G.nodupAnchors hr (by
        intro j hj h
        rw [hzA j hj h]
        grind only), hzr]
      grind only
    have hd : ssum D (fun j => z j * P j i) = ssum D (fun j => P j i * v j) := by
      apply ssum_congr
      intro j hj
      rw [hzD j hj]
      grind only
    unfold row
    rw [split_sum G, ha, hd, hzD i hi]
    exact hs.symm
  have hstatOther : ∀ q, q ∈ anchors → q ≠ r → row all P z q = z q := by
    intro q hq hne
    have hnot : ¬ block r q := fun h => hne (G.only_anchor r hr q hq h)
    unfold row
    rw [hzA q hq hne]
    calc
      _ = ssum all (fun _ => (0 : R)) := by
        apply ssum_congr
        intro j hj
        by_cases hb : block r j
        · rw [G.closed r hr j hj q (memA G hq) hb hnot]
          grind only
        · rw [hzs j hj hb]
          grind only
      _ = 0 := ssum_zero all
  have hstat : ∀ i, i ∈ all → row all P z i = z i := by
    have hrest : ∀ i, i ∈ all → i ≠ r → row all P z i - z i = 0 := by
      intro i hi hne
      rcases split_mem G hi with ha | hd
      · rw [hstatOther i ha hne]
        grind only
      · rw [hstatD i hd]
        grind only
    have hsum : ssum all (fun i => row all P z i - z i) = 0 := by
      rw [ssum_sub, row_mass all P z G.stochastic]
      grind only
    have hs := ssum_single all r _ G.nodupAll (memA G hr) hrest
    rw [hs] at hsum
    intro i hi
    by_cases e : i = r
    · subst i
      grind only
    · have h := hrest i hi e
      grind only
  let m := ssum all z
  have hm : 0 < m := by
    have ha := ssum_single anchors r z G.nodupAnchors hr hzA
    rw [hzr] at ha
    unfold m
    rw [split_sum G, ha]
    exact ScalarOrder.add_pos_left ScalarOrder.zero_lt_one
      (ssum_nonneg D z (fun i hi => hzn i (memD G hi)))
  let sigma : V → R := fun i => (1 / m) * z i
  have hc : 0 < 1 / m := ScalarOrder.div_pos ScalarOrder.zero_lt_one hm
  have hmne := ScalarOrder.ne_zero_of_pos hm
  refine ⟨sigma, ⟨⟨?_, ?_⟩, ?_⟩, ?_, ?_⟩
  · intro i hi
    exact ScalarOrder.mul_nonneg (ScalarOrder.nonneg_of_pos hc) (hzn i hi)
  · unfold sigma
    rw [ssum_scale]
    exact Lean.Grind.Field.div_mul_cancel hmne
  · intro i hi
    unfold row sigma
    calc
      _ = ssum all (fun j => (1 / m) * (z j * P j i)) :=
        ssum_congr all _ _ (by intro j _; grind only)
      _ = (1 / m) * row all P z i := ssum_scale all _ _
      _ = _ := by rw [hstat i hi]
  · unfold sigma
    rw [hzr]
    exact ScalarOrder.mul_pos hc ScalarOrder.zero_lt_one
  · intro i hi h
    unfold sigma
    rw [hzs i hi h]
    grind only

/-- Given any prescribed anchor values, solve the inhomogeneous equation on
    nonanchors using the same globally killed matrix. -/
theorem grounded_extension (boundary rhs : V → R) :
    ∃ f : V → R, (∀ r, r ∈ anchors → f r = boundary r) ∧
      (∀ i, i ∈ D → f i = rhs i + col all P f i) := by
  classical
  let b := fun i => rhs i + ssum anchors (fun j => P i j * boundary j)
  obtain ⟨v, hv, _, _⟩ := finite_solver D false P
    (fun i => ssum anchors (P i)) b G.nodupD (grounded_killed G) G.escape
  let f : V → R := fun i => if i ∈ anchors then boundary i else v i
  have ha : ∀ i, i ∈ anchors → f i = boundary i := by intro i hi; simp [f, hi]
  have hd : ∀ i, i ∈ D → f i = v i := by intro i hi; simp [f, G.separated i hi]
  refine ⟨f, ha, ?_⟩
  intro i hi
  have hA := ssum_congr anchors (fun j => P i j * f j)
    (fun j => P i j * boundary j) (fun j hj => congrArg (fun z => P i j * z) (ha j hj))
  have hD := ssum_congr D (fun j => P i j * f j)
    (fun j => P i j * v j) (fun j hj => congrArg (fun z => P i j * z) (hd j hj))
  have h := hv i hi
  change v i = (rhs i + ssum anchors (fun j => P i j * boundary j)) +
    ssum D (fun j => P i j * v j) at h
  unfold col
  rw [hd i hi, split_sum G, hA, hD]
  grind only

/-- Stationary-weighted residual annihilation recovers every omitted anchor
    equation, including the reducible case with many anchors. -/
theorem complete_anchor_equations (sigma : V → V → R) (f rhs : V → R)
    (hσ : ∀ r, r ∈ anchors → AnchoredStationary all P block r (sigma r))
    (hlocal : ∀ i, i ∈ D → f i = rhs i + col all P f i)
    (hcompat : ∀ r, r ∈ anchors → dot all (sigma r) rhs = 0) :
    ∀ i, i ∈ all → f i = rhs i + col all P f i := by
  classical
  let res := fun i => (f i - rhs i) - col all P f i
  have hresD : ∀ i, i ∈ D → res i = 0 := by
    intro i hi
    have h := hlocal i hi
    unfold res
    grind only
  intro i hi
  rcases split_mem G hi with ha | hd
  · have hs := hσ i ha
    have hdot : dot all (sigma i) (col all P f) = dot all (sigma i) f := by
      rw [pairing]
      unfold dot
      apply ssum_congr
      intro j hj
      rw [hs.1.2 j hj]
    have hsum : dot all (sigma i) res = 0 := by
      unfold res
      rw [dot_sub, dot_sub, hcompat i ha, hdot]
      grind only
    have hrest : ∀ j, j ∈ all → j ≠ i → sigma i j * res j = 0 := by
      intro j hj hne
      rcases split_mem G hj with hjA | hjD
      · have hb : ¬ block i j := fun h => hne (G.only_anchor i ha j hjA h)
        rw [hs.2.2 j hj hb]
        grind only
      · rw [hresD j hjD]
        grind only
    unfold dot at hsum
    rw [ssum_single all i _ G.nodupAll hi hrest] at hsum
    have hn := ScalarOrder.ne_zero_of_pos hs.2.1
    have hz : res i = 0 := by grind only
    unfold res at hz
    grind only
  · exact hlocal i hd

/-- The extension is constant on each closed class if the RHS is zero.
    The support theorem is applied to the difference from the anchor value. -/
theorem constant_on_closed_block (boundary f : V → R)
    (ha : ∀ r, r ∈ anchors → f r = boundary r)
    (hd : ∀ i, i ∈ D → f i = col all P f i)
    (r : V) (hr : r ∈ anchors) :
    ∀ i, i ∈ all → block r i → f i = boundary r := by
  classical
  let c := boundary r
  let u := fun i => f i - c
  let b := fun i => ssum anchors (fun j => P i j * (boundary j - c))
  have hsol : Solves D (orient false P) b u := by
    intro i hi
    have hrow := G.stochastic.2 i (memD G hi)
    have hlocal := hd i hi
    unfold col at hlocal
    rw [split_sum G] at hrow hlocal
    have hA : ssum anchors (fun j => P i j * f j) =
        ssum anchors (fun j => P i j * boundary j) :=
      ssum_congr anchors _ _ (fun j hj => congrArg (fun x => P i j * x) (ha j hj))
    rw [hA] at hlocal
    have hb : b i = ssum anchors (fun j => P i j * boundary j) - ssum anchors (P i) * c := by
      unfold b
      calc
        _ = ssum anchors (fun j => P i j * boundary j - P i j * c) :=
          ssum_congr anchors _ _ (by intro j _; grind only)
        _ = _ := by rw [ssum_sub, ssum_mul_right]
    have hu : ssum D (fun j => P i j * u j) =
        ssum D (fun j => P i j * f j) - ssum D (P i) * c := by
      unfold u
      calc
        _ = ssum D (fun j => P i j * f j - P i j * c) :=
          ssum_congr D _ _ (by intro j _; grind only)
        _ = _ := by rw [ssum_sub, ssum_mul_right]
    change f i - c = b i + ssum D (fun j => P i j * u j)
    rw [hb, hu]
    grind only
  have hb : ∀ i, i ∈ D → ¬ (¬ block r i) → b i = 0 := by
    intro i hi hnn
    have hbi : block r i := Classical.byContradiction hnn
    unfold b
    calc
      _ = ssum anchors (fun _ => (0 : R)) := by
        apply ssum_congr
        intro j hj
        by_cases h : j = r
        · subst j
          unfold c
          grind only
        · have hn : ¬ block r j := fun hb => h (G.only_anchor r hr j hj hb)
          rw [G.closed r hr i (memD G hi) j (memA G hj) hbi hn]
          grind only
      _ = 0 := ssum_zero anchors
  have hc : ∀ i, i ∈ D → ∀ j, j ∈ D → ¬ (¬ block r i) → (¬ block r j) →
      orient false P i j = 0 := by
    intro i hi j hj hnn hn
    exact G.closed r hr i (memD G hi) j (memD G hj) (Classical.byContradiction hnn) hn
  have hs := solution_support D false P (fun i => ssum anchors (P i)) b u
    (fun i => ¬ block r i) (grounded_killed G) G.escape hsol hb hc
  intro i hi hbi
  rcases split_mem G hi with hA | hD
  · rw [G.only_anchor r hr i hA hbi, ha r hr]
  · have hz := hs i hD (fun h => h hbi)
    unfold u c at hz
    grind only

/-- Construct the full real-compatible harmonic/Poisson reader certificate
    from a family of stationary rows. Those rows are themselves constructed
    by stationary_from_grounding, so no certificate is assumed by the
    combined theorem below. -/
theorem form_reader (sigma : V → V → R) (g : V → R)
    (hσ : ∀ r, r ∈ anchors → AnchoredStationary all P block r (sigma r)) :
    ∃ a h : V → R,
      (∀ i, i ∈ all → a i = col all P a i) ∧
      (∀ i, i ∈ all → h i = (g i - a i) + col all P h i) ∧
      (∀ r, r ∈ anchors → ∀ i, i ∈ all → block r i →
        a i = dot all (sigma r) g) ∧
      (∀ r, r ∈ anchors → h r = 0) := by
  let boundary := fun r => dot all (sigma r) g
  obtain ⟨a, haA, haD⟩ := grounded_extension G boundary (fun _ => 0)
  have haD' : ∀ i, i ∈ D → a i = col all P a i := by
    intro i hi
    have h := haD i hi
    grind only
  have hconst := constant_on_closed_block G boundary a haA haD'
  have har := complete_anchor_equations G sigma a (fun _ => 0) hσ haD (by
    intro r _
    unfold dot
    calc
      _ = ssum all (fun _ => (0 : R)) := ssum_congr all _ _ (by intro i _; grind only)
      _ = 0 := ssum_zero all)
  have hcompat : ∀ r, r ∈ anchors → dot all (sigma r) (fun i => g i - a i) = 0 := by
    intro r hr
    have hm : dot all (sigma r) a = boundary r := by
      unfold dot
      calc
        _ = ssum all (fun i => sigma r i * boundary r) := by
          apply ssum_congr
          intro i hi
          classical
          by_cases hb : block r i
          · rw [hconst r hr i hi hb]
          · rw [(hσ r hr).2.2 i hi hb]
            grind only
        _ = ssum all (sigma r) * boundary r := ssum_mul_right all _ _
        _ = boundary r := by rw [(hσ r hr).1.1.2]; grind only
    rw [dot_sub, hm]
    unfold boundary
    grind only
  obtain ⟨h, hhA, hhD⟩ := grounded_extension G (fun _ => 0) (fun i => g i - a i)
  have hfull := complete_anchor_equations G sigma h (fun i => g i - a i) hσ hhD hcompat
  refine ⟨a, h, ?_, hfull, hconst, hhA⟩
  intro i hi
  have hh := har i hi
  grind only

theorem form_actual_reader (g : V → R) :
    ∃ sigma : V → V → R, ∃ a h : V → R,
      (∀ r, r ∈ anchors → AnchoredStationary all P block r (sigma r)) ∧
      (∀ i, i ∈ all → a i = col all P a i) ∧
      (∀ i, i ∈ all → h i = (g i - a i) + col all P h i) ∧
      (∀ r, r ∈ anchors → ∀ i, i ∈ all → block r i →
        a i = dot all (sigma r) g) ∧ (∀ r, r ∈ anchors → h r = 0) := by
  classical
  let sigma : V → V → R := fun r =>
    if hr : r ∈ anchors then Classical.choose (stationary_from_grounding G r hr)
    else fun _ => 0
  have hσ : ∀ r, r ∈ anchors → AnchoredStationary all P block r (sigma r) := by
    intro r hr
    unfold sigma
    rw [dif_pos hr]
    exact Classical.choose_spec (stationary_from_grounding G r hr)
  obtain ⟨a, h, ha, hh, hc, hz⟩ := form_reader G sigma g hσ
  exact ⟨sigma, a, h, hσ, ha, hh, hc, hz⟩
end Ground

#print axioms stationary_from_grounding
#print axioms grounded_extension
#print axioms complete_anchor_equations
#print axioms constant_on_closed_block
#print axioms form_actual_reader

end Scientific.Inference.CSP0028GroundedPacket
