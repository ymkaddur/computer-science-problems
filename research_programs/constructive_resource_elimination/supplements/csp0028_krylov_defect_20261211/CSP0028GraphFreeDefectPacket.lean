import Scientific.Inference.CSP0028RealCompatibleDrift

/-!
NOT_RUN. Graph-free candidate. A shifted Krylov dependence is an explicit
finite coefficient list, not a supplied stationary distribution. The
formation of a minimal dependence by finite-dimensional rank, its
nonzero first coefficient in a concrete ordered field, and the sparse
support pivot remain separate formal obligations. The temporal
contradiction reuses the previously checked D6 generic drift theorem.
-/
namespace Scientific.Inference.CSP0028GraphFreeDefectPacket
open CSP0028OrderedElimination CSP0028GroundedPacket CSP0028RealCompatibleDrift

universe u v
variable {V : Type u} {R : Type v} [Lean.Grind.Field R]

def defect (xs : List V) (P : V → V → R) (f : V → R) : V → R :=
  fun i => f i - col xs P f i

def defectSeries (xs : List V) (P : V → V → R) (f : V → R) :
    List R → V → R
  | [] => fun _ => 0
  | c :: cs => fun i => c * f i + defectSeries xs P (defect xs P f) cs i

private theorem defect_zero (xs : List V) (P : V → V → R) (i : V) :
    defect xs P (fun _ => 0) i = 0 := by
  unfold defect col
  have e : ssum xs (fun j => P i j * 0) = (0 : R) := by
    calc
      _ = ssum xs (fun _ => 0) :=
        ssum_congr xs _ _ (by intro j _; grind only)
      _ = _ := ssum_zero xs
  rw [e]
  grind only

private theorem defect_add (xs : List V) (P : V → V → R)
    (f g : V → R) (i : V) :
    defect xs P (fun j => f j + g j) i =
      defect xs P f i + defect xs P g i := by
  unfold defect col
  have e : ssum xs (fun j => P i j * (f j + g j)) =
      ssum xs (fun j => P i j * f j) + ssum xs (fun j => P i j * g j) := by
    calc
      _ = ssum xs (fun j => P i j * f j + P i j * g j) :=
        ssum_congr xs _ _ (by intro j _; grind only)
      _ = _ := ssum_add xs _ _
  rw [e]
  grind only

private theorem defect_sub (xs : List V) (P : V → V → R)
    (f g : V → R) (i : V) :
    defect xs P (fun j => f j - g j) i =
      defect xs P f i - defect xs P g i := by
  unfold defect col
  have e : ssum xs (fun j => P i j * (f j - g j)) =
      ssum xs (fun j => P i j * f j) - ssum xs (fun j => P i j * g j) := by
    calc
      _ = ssum xs (fun j => P i j * f j - P i j * g j) :=
        ssum_congr xs _ _ (by intro j _; grind only)
      _ = _ := ssum_sub xs _ _
  rw [e]
  grind only

private theorem defect_scale (xs : List V) (P : V → V → R)
    (c : R) (f : V → R) (i : V) :
    defect xs P (fun j => c * f j) i = c * defect xs P f i := by
  unfold defect col
  have e : ssum xs (fun j => P i j * (c * f j)) =
      c * ssum xs (fun j => P i j * f j) := by
    calc
      _ = ssum xs (fun j => c * (P i j * f j)) :=
        ssum_congr xs _ _ (by intro j _; grind only)
      _ = _ := ssum_scale xs c _
  rw [e]
  grind only

/-- Horner-style finite evaluation in I-P commutes with the defect operator. -/
theorem defect_series_shift (xs : List V) (P : V → V → R)
    (g : V → R) (cs : List R) :
    defect xs P (defectSeries xs P g cs) =
      defectSeries xs P (defect xs P g) cs := by
  induction cs generalizing g with
  | nil =>
    funext i
    exact defect_zero xs P i
  | cons c cs ih =>
    funext i
    change defect xs P (fun j => c*g j +
        defectSeries xs P (defect xs P g) cs j) i =
      c*defect xs P g i + defectSeries xs P (defect xs P (defect xs P g)) cs i
    rw [defect_add, defect_scale, ih]

def relationPotential (xs : List V) (P : V → V → R) (g : V → R)
    (c : R) (cs : List R) : V → R :=
  fun i => (-1 / c) * defectSeries xs P g cs i

def relationHarmonic (xs : List V) (P : V → V → R) (g : V → R)
    (c : R) (cs : List R) : V → R :=
  fun i => g i - defect xs P (relationPotential xs P g c cs) i

/-- The nonzero leading coefficient of the dependence of defect powers
    constructs both columns by finite scalar operations. No graph,
    inverse, stationary row or harmonic-solution premise. -/
theorem packet_of_shifted_dependence (xs : List V) (P : V → V → R)
    (g : V → R) (c : R) (cs : List R) (hc : c ≠ 0)
    (hrel : ∀ i, i ∈ xs → c*defect xs P g i +
      defectSeries xs P (defect xs P (defect xs P g)) cs i = 0) :
    (∀ i, i ∈ xs → relationHarmonic xs P g c cs i =
      col xs P (relationHarmonic xs P g c cs) i) ∧
    (∀ i, i ∈ xs → relationPotential xs P g c cs i =
      (g i - relationHarmonic xs P g c cs i) +
        col xs P (relationPotential xs P g c cs) i) := by
  let h := relationPotential xs P g c cs
  let a := relationHarmonic xs P g c cs
  have hk : ((-1 : R)/c)*c = -1 := Lean.Grind.Field.div_mul_cancel hc
  have hshift : defect xs P h =
      fun i => ((-1 : R)/c)*defectSeries xs P (defect xs P g) cs i := by
    funext i
    change defect xs P (fun j => ((-1 : R)/c)*defectSeries xs P g cs j) i = _
    rw [defect_scale, defect_series_shift]
  have hshift2 : defect xs P (defect xs P h) =
      fun i => ((-1 : R)/c)*defectSeries xs P (defect xs P (defect xs P g)) cs i := by
    rw [hshift]
    funext i
    rw [defect_scale, defect_series_shift]
  have hdd : ∀ i, i ∈ xs → defect xs P (defect xs P h) i = defect xs P g i := by
    intro i hi
    have e : defectSeries xs P (defect xs P (defect xs P g)) cs i =
        -(c*defect xs P g i) := by
      have hh := hrel i hi
      grind only
    rw [hshift2, e]
    calc
      _ = -(((-1 : R)/c)*c)*defect xs P g i := by grind only
      _ = _ := by rw [hk]; grind only
  refine ⟨?_, ?_⟩
  · intro i hi
    have hz : defect xs P a i = 0 := by
      change defect xs P (fun j => g j - defect xs P h j) i = 0
      rw [defect_sub, hdd i hi]
      grind only
    change a i = col xs P a i
    unfold defect at hz
    grind only
  · intro i _
    change h i = (g i-a i)+col xs P h i
    change h i = (g i-(g i-defect xs P h i))+col xs P h i
    unfold defect
    grind only

variable [LE R] [LT R] [ScalarOrder R]

/-- A positively detected harmonic defect would force unbounded drift
    of a fixed finite column along actual probability trajectories.
    This is the ordered part of the obstruction to a repeated zero
    factor in the minimal Krylov relation. -/
theorem no_positive_harmonic_defect [ArchOrder R] (xs : List V)
    (P : V → V → R) (xi u v : V → R)
    (hp : Stochastic xs P) (hx : Probability xs xi)
    (hu : ∀ i, i ∈ xs → defect xs P u i = 0)
    (hv : ∀ i, i ∈ xs → defect xs P v i = u i)
    (hpos : 0 < dot xs xi u) : False := by
  let F := fun t => dot xs (trajectory xs P xi t) v
  have ha : ∀ i, i ∈ xs → u i = col xs P u i := by
    intro i hi
    have hh := hu i hi
    unfold defect at hh
    grind only
  obtain ⟨lo,hi,hbox⟩ := exists_box xs v
  apply bounded_descent_false F 0 (dot xs xi u) lo hi hpos
  · intro t _
    have e : dot xs (trajectory xs P xi t) u = F t - F (t+1) := by
      calc
        _ = dot xs (trajectory xs P xi t) (defect xs P v) := by
          unfold dot
          apply ssum_congr
          intro i hi
          rw [hv i hi]
        _ = _ := by
          unfold defect F
          rw [dot_sub, pairing] <;> rfl
    rw [harmonic_conserved xs P xi u ha t] at e
    have he : F (t+1) + dot xs xi u = F t := by grind only
    rw [he]
    exact ScalarOrder.le_refl _
  · intro t
    exact dot_interval xs (trajectory xs P xi t) v lo hi
      (trajectory_probability xs P xi hp hx t)
      (fun i hi => (hbox i hi).1) (fun i hi => (hbox i hi).2)

/-- The same explicit pair is retained by a second actual kernel when
    its two column actions agree. Reuse the checked generic temporal
    contradiction, without a new stationary or reset comparison. -/
theorem shifted_relation_preserved_gap_false [ArchOrder R] (xs : List V)
    (P Q : V → V → R) (xi g : V → R) (c : R) (cs : List R)
    (hp : Stochastic xs P) (hq : Stochastic xs Q) (hx : Probability xs xi)
    (hc : c ≠ 0)
    (hrel : ∀ i, i ∈ xs → c*defect xs P g i +
      defectSeries xs P (defect xs P (defect xs P g)) cs i = 0)
    (ha : ∀ i, i ∈ xs → col xs Q (relationHarmonic xs P g c cs) i =
      col xs P (relationHarmonic xs P g c cs) i)
    (hh : ∀ i, i ∈ xs → col xs Q (relationPotential xs P g c cs) i =
      col xs P (relationPotential xs P g c cs) i)
    (T : Nat) (gamma : R) (hg : 0 < gamma)
    (hgap : ∀ t, T ≤ t → gamma ≤ dot xs (trajectory xs P xi t) g -
      dot xs (trajectory xs Q xi t) g) : False := by
  let a := relationHarmonic xs P g c cs
  let h := relationPotential xs P g c cs
  obtain ⟨haP,hhP⟩ := packet_of_shifted_dependence xs P g c cs hc hrel
  have haQ : ∀ i, i ∈ xs → a i = col xs Q a i := by
    intro i hi
    change relationHarmonic xs P g c cs i = col xs Q (relationHarmonic xs P g c cs) i
    rw [ha i hi]
    exact haP i hi
  have hhQ : ∀ i, i ∈ xs → h i = (g i-a i)+col xs Q h i := by
    intro i hi
    change relationPotential xs P g c cs i = (g i-relationHarmonic xs P g c cs i) +
      col xs Q (relationPotential xs P g c cs) i
    rw [hh i hi]
    exact hhP i hi
  exact ordinary_gap_false xs P Q xi g a a h h hp hq hx
    haP haQ hhP hhQ (ScalarOrder.le_refl _) T gamma hg hgap

#print axioms packet_of_shifted_dependence
#print axioms no_positive_harmonic_defect
#print axioms shifted_relation_preserved_gap_false

end Scientific.Inference.CSP0028GraphFreeDefectPacket
