import Init
import Scientific.Inference.FinitePacketRatStationary

/-!
# Rational one-class affine packet chart

This module verifies the algebraic packet-preservation core of the affine
chart for one recurrent class using explicit finite lists and rational
matrices. The chart-feature equalities are inputs (the sparse-fiber existence
theorem is not reconstructed here). The omitted recurrent representative
coordinate is recovered from normalization and the candidate class row sums.
-/

namespace Scientific.Inference.FinitePacketRatChart

open Scientific.Inference.FinitePacketRatStationary
open Scientific.Inference.FiniteReachability

def mixedKernel {I A B : Type} (inputs : List I) (p : I → Rat)
    (M : I → A → B → Rat) (i : A) (j : B) : Rat :=
  sumRat inputs (fun a => p a * M a i j)

def mixedExit {I A : Type} (inputs : List I) (p : I → Rat)
    (F : I → A → Rat) (i : A) : Rat :=
  sumRat inputs (fun a => p a * F a i)

theorem row_mixed_eq {I A B : Type} (inputs : List I) (states : List A)
    (p : I → Rat) (v : A → Rat) (M : I → A → B → Rat) (j : B) :
    sumRat inputs (fun a => p a * sumRat states (fun i => v i * M a i j)) =
      sumRat states (fun i => v i * mixedKernel inputs p M i j) := by
  calc
    sumRat inputs (fun a => p a * sumRat states (fun i => v i * M a i j)) =
        sumRat inputs (fun a => sumRat states (fun i => p a * (v i * M a i j))) := by
      apply sumRat_congr
      intro a ha
      exact (sumRat_mul_left states (fun i => v i * M a i j) (p a)).symm
    _ = sumRat states (fun i => sumRat inputs (fun a => p a * (v i * M a i j))) :=
      (sumRat_double_commute inputs states
        (fun a i => p a * (v i * M a i j))).symm
    _ = sumRat states (fun i => v i * sumRat inputs (fun a => p a * M a i j)) := by
      apply sumRat_congr
      intro i hi
      calc
        sumRat inputs (fun a => p a * (v i * M a i j)) =
            sumRat inputs (fun a => v i * (p a * M a i j)) := by
          apply sumRat_congr
          intro a ha
          calc
            p a * (v i * M a i j) = (p a * v i) * M a i j :=
              (Rat.mul_assoc _ _ _).symm
            _ = (v i * p a) * M a i j := by
              exact congrArg (fun x => x * M a i j) (Rat.mul_comm _ _)
            _ = v i * (p a * M a i j) := Rat.mul_assoc _ _ _
        _ = v i * sumRat inputs (fun a => p a * M a i j) :=
          sumRat_mul_left inputs (fun a => p a * M a i j) (v i)
    _ = sumRat states (fun i => v i * mixedKernel inputs p M i j) := by
      apply sumRat_congr
      intro i hi
      rfl

theorem sumRat_eq_self_add_erase {α : Type} [DecidableEq α] (xs : List α)
    (hnd : xs.Nodup) {a : α} (ha : a ∈ xs) (f : α → Rat) :
    sumRat xs f = f a + sumRat (xs.erase a) f := by
  classical
  induction xs generalizing a with
  | nil => simp at ha
  | cons b xs ih =>
      rcases List.nodup_cons.mp hnd with ⟨hbnot, hndxs⟩
      rcases List.mem_cons.mp ha with hab | ha
      · subst a
        simp [sumRat, FinitePacketListSumCore.sumList, List.erase]
      · have hba : b ≠ a := by
          intro h
          subst a
          exact hbnot ha
        have ih' := ih hndxs ha
        have herase : (b :: xs).erase a = b :: xs.erase a :=
          List.erase_cons_tail (by simpa [beq_iff_eq] using hba)
        change f b + sumRat xs f = f a + sumRat ((b :: xs).erase a) f
        rw [herase]
        change f b + sumRat xs f = f a + (f b + sumRat (xs.erase a) f)
        rw [ih']
        calc
          f b + (f a + sumRat (xs.erase a) f) =
              (f b + f a) + sumRat (xs.erase a) f :=
            (Rat.add_assoc _ _ _).symm
          _ = (f a + f b) + sumRat (xs.erase a) f := by
            exact congrArg (fun t => t + sumRat (xs.erase a) f) (Rat.add_comm _ _)
          _ = f a + (f b + sumRat (xs.erase a) f) :=
            Rat.add_assoc _ _ _

theorem mixed_row_sum {I R : Type} (inputs : List I) (states : List R)
    (p : I → Rat) (M : I → R → R → Rat) (i : R)
    (hrows : ∀ a, sumRat states (M a i) = 1)
    (hmass : sumRat inputs p = 1) :
    sumRat states (mixedKernel inputs p M i) = 1 := by
  calc
    sumRat states (mixedKernel inputs p M i) =
        sumRat inputs (fun a => p a * sumRat states (M a i)) := by
      change sumRat states (fun j => sumRat inputs (fun a => p a * M a i j)) = _
      calc
        sumRat states (fun j => sumRat inputs (fun a => p a * M a i j)) =
            sumRat inputs (fun a => sumRat states (fun j => p a * M a i j)) :=
          sumRat_double_commute inputs states (fun a j => p a * M a i j)
        _ = sumRat inputs (fun a => p a * sumRat states (M a i)) := by
          apply sumRat_congr
          intro a ha
          exact sumRat_mul_left states (M a i) (p a)
    _ = sumRat inputs p := by
      apply sumRat_congr
      intro a ha
      rw [hrows a, Rat.mul_one]
    _ = 1 := hmass

/-- One-class rational affine-chart preservation. The transient occupation
features and class-exit feature are equal at `p` and `p₀`; every stationary
coordinate except the representative's is equal as well. The missing
stationary coordinate is forced by total mass and the candidate class row
sums. -/
theorem rat_chart_preserves_packet
    {I T R : Type} (inputs : List I) (transient : List T) (recurrent : List R)
    (hnd : recurrent.Nodup) (rep : R) (hrep : rep ∈ recurrent)
    (p p₀ : I → Rat)
    (Q : I → T → T → Rat) (F : I → T → Rat)
    (M : I → R → R → Rat)
    (ξ x : T → Rat) (sigma : R → Rat)
    (hbalance₀ : ∀ j, j ∈ transient →
      x j = ξ j + sumRat transient (fun i => x i * mixedKernel inputs p₀ Q i j))
    (hrowsM : ∀ a r, sumRat recurrent (M a r) = 1)
    (hmass : sumRat inputs p = 1)
    (hsigma_mass : sumRat recurrent sigma = 1)
    (hstationary₀ : ∀ s, s ∈ recurrent →
      sumRat recurrent (fun r => sigma r * mixedKernel inputs p₀ M r s) = sigma s)
    (hchartQ : ∀ j, j ∈ transient →
      sumRat transient (fun i => x i * mixedKernel inputs p Q i j) =
        sumRat transient (fun i => x i * mixedKernel inputs p₀ Q i j))
    (hchartExit : sumRat transient (fun i => x i * mixedExit inputs p F i) =
      sumRat transient (fun i => x i * mixedExit inputs p₀ F i))
    (hchartM : ∀ s, s ∈ recurrent → s ≠ rep →
      sumRat recurrent (fun r => sigma r * mixedKernel inputs p M r s) =
        sumRat recurrent (fun r => sigma r * mixedKernel inputs p₀ M r s)) :
    (∀ j, j ∈ transient →
      x j = ξ j + sumRat transient (fun i => x i * mixedKernel inputs p Q i j)) ∧
    (sumRat transient (fun i => x i * mixedExit inputs p F i) =
      sumRat transient (fun i => x i * mixedExit inputs p₀ F i)) ∧
    sumRat recurrent sigma = 1 ∧
    (∀ s, s ∈ recurrent →
      sumRat recurrent (fun r => sigma r * mixedKernel inputs p M r s) = sigma s) := by
  classical
  have hrowsMixed : ∀ r, sumRat recurrent (mixedKernel inputs p M r) = 1 := by
    intro r
    exact mixed_row_sum inputs recurrent p M r (fun a => hrowsM a r) hmass
  have hstationary_total :
      sumRat recurrent (fun s => sumRat recurrent
        (fun r => sigma r * mixedKernel inputs p M r s)) = sumRat recurrent sigma := by
    calc
      sumRat recurrent (fun s => sumRat recurrent
          (fun r => sigma r * mixedKernel inputs p M r s)) =
        sumRat recurrent (fun r => sumRat recurrent
          (fun s => sigma r * mixedKernel inputs p M r s)) :=
            sumRat_double_commute recurrent recurrent
              (fun r s => sigma r * mixedKernel inputs p M r s)
      _ = sumRat recurrent (fun r => sigma r *
          sumRat recurrent (mixedKernel inputs p M r)) := by
        apply sumRat_congr
        intro r hr
        exact sumRat_mul_left recurrent (mixedKernel inputs p M r) (sigma r)
      _ = sumRat recurrent sigma := by
        apply sumRat_congr
        intro r hr
        rw [hrowsMixed r, Rat.mul_one]
  have hrepFlux :
      sumRat recurrent (fun r => sigma r * mixedKernel inputs p M r rep) = sigma rep := by
    let flux : R → Rat := fun s =>
      sumRat recurrent (fun r => sigma r * mixedKernel inputs p M r s)
    have htotal : sumRat recurrent flux = sumRat recurrent sigma := by
      simpa [flux] using hstationary_total
    have htail : sumRat (recurrent.erase rep) flux =
        sumRat (recurrent.erase rep) sigma := by
      apply sumRat_congr
      intro s hs
      rcases (List.Nodup.mem_erase_iff hnd).mp hs with ⟨hsne, hsmem⟩
      calc
        flux s = sumRat recurrent (fun r => sigma r * mixedKernel inputs p M r s) := rfl
        _ = sumRat recurrent (fun r => sigma r * mixedKernel inputs p₀ M r s) :=
          hchartM s hsmem hsne
        _ = sigma s := hstationary₀ s hsmem
    have hsplitFlux := sumRat_eq_self_add_erase recurrent hnd hrep flux
    have hsplitSigma := sumRat_eq_self_add_erase recurrent hnd hrep sigma
    rw [hsplitFlux, hsplitSigma, htail] at htotal
    have hle : flux rep + sumRat (recurrent.erase rep) sigma ≤
        sigma rep + sumRat (recurrent.erase rep) sigma := by
      rw [htotal]
      exact Rat.le_refl
    have hge : sigma rep + sumRat (recurrent.erase rep) sigma ≤
        flux rep + sumRat (recurrent.erase rep) sigma := by
      rw [← htotal]
      exact Rat.le_refl
    have hrep : flux rep = sigma rep :=
      Rat.le_antisymm
        ((Rat.add_le_add_right (c := sumRat (recurrent.erase rep) sigma)).mp hle)
        ((Rat.add_le_add_right (c := sumRat (recurrent.erase rep) sigma)).mp hge)
    simpa [flux] using hrep
  refine ⟨?_, hchartExit, hsigma_mass, ?_⟩
  · intro j hj
    rw [hchartQ j hj]
    exact hbalance₀ j hj
  · intro s hs
    by_cases hsr : s = rep
    · subst s
      exact hrepFlux
    · calc
        sumRat recurrent (fun r => sigma r * mixedKernel inputs p M r s) =
            sumRat recurrent (fun r => sigma r * mixedKernel inputs p₀ M r s) :=
          hchartM s hs hsr
        _ = sigma s := hstationary₀ s hs

inductive PacketFeature (T R : Type)
  | transient (state : T)
  | classExit
  | stationary (state : R)

def packetFeatures {T R : Type} [DecidableEq R] (transient : List T) (recurrent : List R)
    (rep : R) : List (PacketFeature T R) :=
  transient.map PacketFeature.transient ++
    (PacketFeature.classExit :: (recurrent.erase rep).map PacketFeature.stationary)

def packetFeatureValue {I T R : Type}
    (inputs : List I) (transient : List T) (recurrent : List R)
    (p : I → Rat) (Q : I → T → T → Rat) (F : I → T → Rat)
    (M : I → R → R → Rat) (x : T → Rat) (sigma : R → Rat)
    (feature : PacketFeature T R) : Rat :=
  match feature with
  | .transient j => sumRat transient (fun i => x i * mixedKernel inputs p Q i j)
  | .classExit => sumRat transient (fun i => x i * mixedExit inputs p F i)
  | .stationary j => sumRat recurrent (fun i => sigma i * mixedKernel inputs p M i j)

def mixLaw {I : Type} (lambda : Rat) (p₀ q : I → Rat) : I → Rat :=
  fun i => (1 - lambda) * p₀ i + lambda * q i

theorem sumRat_weighted_affine {α : Type} (xs : List α)
    (w A B : α → Rat) (c d : Rat) :
    sumRat xs (fun i => w i * (c * A i + d * B i)) =
      c * sumRat xs (fun i => w i * A i) +
        d * sumRat xs (fun i => w i * B i) := by
  calc
    sumRat xs (fun i => w i * (c * A i + d * B i)) =
        sumRat xs (fun i => c * (w i * A i) + d * (w i * B i)) := by
      apply sumRat_congr
      intro i hi
      calc
        w i * (c * A i + d * B i) =
            w i * (c * A i) + w i * (d * B i) := Rat.mul_add _ _ _
        _ = c * (w i * A i) + d * (w i * B i) := by
          congr 1
          · calc
              w i * (c * A i) = (w i * c) * A i := (Rat.mul_assoc _ _ _).symm
              _ = (c * w i) * A i :=
                congrArg (fun t => t * A i) (Rat.mul_comm (w i) c)
              _ = c * (w i * A i) := Rat.mul_assoc _ _ _
          · calc
              w i * (d * B i) = (w i * d) * B i := (Rat.mul_assoc _ _ _).symm
              _ = (d * w i) * B i :=
                congrArg (fun t => t * B i) (Rat.mul_comm (w i) d)
              _ = d * (w i * B i) := Rat.mul_assoc _ _ _
    _ = sumRat xs (fun i => c * (w i * A i)) +
        sumRat xs (fun i => d * (w i * B i)) :=
      sumRat_add xs (fun i => c * (w i * A i)) (fun i => d * (w i * B i))
    _ = c * sumRat xs (fun i => w i * A i) +
        d * sumRat xs (fun i => w i * B i) := by
      rw [sumRat_mul_left, sumRat_mul_left]

theorem mixedKernel_affine {I A B : Type} (inputs : List I)
    (lambda : Rat) (p₀ q : I → Rat) (M : I → A → B → Rat)
    (i : A) (j : B) :
    mixedKernel inputs (mixLaw lambda p₀ q) M i j =
      (1 - lambda) * mixedKernel inputs p₀ M i j +
        lambda * mixedKernel inputs q M i j := by
  unfold mixedKernel mixLaw
  calc
    sumRat inputs (fun a => ((1 - lambda) * p₀ a + lambda * q a) * M a i j) =
        sumRat inputs (fun a =>
          (1 - lambda) * (p₀ a * M a i j) +
            lambda * (q a * M a i j)) := by
      apply sumRat_congr
      intro a ha
      calc
        ((1 - lambda) * p₀ a + lambda * q a) * M a i j =
            ((1 - lambda) * p₀ a) * M a i j +
              (lambda * q a) * M a i j := Rat.add_mul _ _ _
        _ = (1 - lambda) * (p₀ a * M a i j) +
              lambda * (q a * M a i j) := by
          rw [Rat.mul_assoc, Rat.mul_assoc]
    _ = (1 - lambda) * sumRat inputs (fun a => p₀ a * M a i j) +
          lambda * sumRat inputs (fun a => q a * M a i j) := by
      rw [sumRat_add, sumRat_mul_left, sumRat_mul_left]

theorem mixedExit_affine {I A : Type} (inputs : List I)
    (lambda : Rat) (p₀ q : I → Rat) (F : I → A → Rat) (i : A) :
    mixedExit inputs (mixLaw lambda p₀ q) F i =
      (1 - lambda) * mixedExit inputs p₀ F i +
        lambda * mixedExit inputs q F i := by
  unfold mixedExit mixLaw
  calc
    sumRat inputs (fun a => ((1 - lambda) * p₀ a + lambda * q a) * F a i) =
        sumRat inputs (fun a =>
          (1 - lambda) * (p₀ a * F a i) + lambda * (q a * F a i)) := by
      apply sumRat_congr
      intro a ha
      calc
        ((1 - lambda) * p₀ a + lambda * q a) * F a i =
            ((1 - lambda) * p₀ a) * F a i + (lambda * q a) * F a i :=
              Rat.add_mul _ _ _
        _ = (1 - lambda) * (p₀ a * F a i) + lambda * (q a * F a i) := by
          rw [Rat.mul_assoc, Rat.mul_assoc]
    _ = (1 - lambda) * sumRat inputs (fun a => p₀ a * F a i) +
          lambda * sumRat inputs (fun a => q a * F a i) := by
      rw [sumRat_add, sumRat_mul_left, sumRat_mul_left]

theorem packetFeatureValue_affine {I T R : Type}
    (inputs : List I) (transient : List T) (recurrent : List R)
    (lambda : Rat) (p₀ q : I → Rat)
    (Q : I → T → T → Rat) (F : I → T → Rat) (M : I → R → R → Rat)
    (x : T → Rat) (sigma : R → Rat) (feature : PacketFeature T R) :
    packetFeatureValue inputs transient recurrent (mixLaw lambda p₀ q)
        Q F M x sigma feature =
      (1 - lambda) * packetFeatureValue inputs transient recurrent p₀
        Q F M x sigma feature +
      lambda * packetFeatureValue inputs transient recurrent q
        Q F M x sigma feature := by
  cases feature with
  | transient j =>
      simp only [packetFeatureValue]
      calc
        sumRat transient (fun i => x i * mixedKernel inputs (mixLaw lambda p₀ q) Q i j) =
            sumRat transient (fun i => x i *
              ((1 - lambda) * mixedKernel inputs p₀ Q i j +
                lambda * mixedKernel inputs q Q i j)) := by
          apply sumRat_congr
          intro i hi
          exact congrArg (fun v => x i * v) (mixedKernel_affine inputs lambda p₀ q Q i j)
        _ = (1 - lambda) * sumRat transient
              (fun i => x i * mixedKernel inputs p₀ Q i j) +
            lambda * sumRat transient (fun i => x i * mixedKernel inputs q Q i j) :=
          sumRat_weighted_affine transient x
            (fun i => mixedKernel inputs p₀ Q i j)
            (fun i => mixedKernel inputs q Q i j) (1 - lambda) lambda
  | classExit =>
      simp only [packetFeatureValue]
      calc
        sumRat transient (fun i => x i * mixedExit inputs (mixLaw lambda p₀ q) F i) =
            sumRat transient (fun i => x i *
              ((1 - lambda) * mixedExit inputs p₀ F i +
                lambda * mixedExit inputs q F i)) := by
          apply sumRat_congr
          intro i hi
          exact congrArg (fun v => x i * v) (mixedExit_affine inputs lambda p₀ q F i)
        _ = (1 - lambda) * sumRat transient
              (fun i => x i * mixedExit inputs p₀ F i) +
            lambda * sumRat transient (fun i => x i * mixedExit inputs q F i) :=
          sumRat_weighted_affine transient x
            (fun i => mixedExit inputs p₀ F i)
            (fun i => mixedExit inputs q F i) (1 - lambda) lambda
  | stationary j =>
      simp only [packetFeatureValue]
      calc
        sumRat recurrent (fun i => sigma i * mixedKernel inputs (mixLaw lambda p₀ q) M i j) =
            sumRat recurrent (fun i => sigma i *
              ((1 - lambda) * mixedKernel inputs p₀ M i j +
                lambda * mixedKernel inputs q M i j)) := by
          apply sumRat_congr
          intro i hi
          exact congrArg (fun v => sigma i * v) (mixedKernel_affine inputs lambda p₀ q M i j)
        _ = (1 - lambda) * sumRat recurrent
              (fun i => sigma i * mixedKernel inputs p₀ M i j) +
            lambda * sumRat recurrent (fun i => sigma i * mixedKernel inputs q M i j) :=
          sumRat_weighted_affine recurrent sigma
            (fun i => mixedKernel inputs p₀ M i j)
            (fun i => mixedKernel inputs q M i j) (1 - lambda) lambda

theorem mixLaw_strictly_positive {I : Type} (inputs : List I)
    (lambda : Rat) (p₀ q : I → Rat)
    (hlambda : 0 ≤ lambda) (hlambda_lt : lambda < 1)
    (hp₀ : ∀ i, i ∈ inputs → 0 < p₀ i)
    (hq : ∀ i, i ∈ inputs → 0 ≤ q i) :
    ∀ i, i ∈ inputs → 0 < mixLaw lambda p₀ q i := by
  intro i hi
  have hcoeff : 0 < 1 - lambda :=
    (Rat.lt_iff_sub_pos lambda 1).mp hlambda_lt
  have hfirst : 0 < (1 - lambda) * p₀ i := Rat.mul_pos hcoeff (hp₀ i hi)
  have hsecond : 0 ≤ lambda * q i := Rat.mul_nonneg hlambda (hq i hi)
  have hsum : 0 ≤ mixLaw lambda p₀ q i :=
    Rat.add_nonneg (Rat.le_of_lt hfirst) hsecond
  have hne : mixLaw lambda p₀ q i ≠ 0 := by
    intro hz
    have hmix : (1 - lambda) * p₀ i + lambda * q i = 0 := by
      change mixLaw lambda p₀ q i = 0 at hz
      exact hz
    have hle : (1 - lambda) * p₀ i ≤ 0 := by
      have h := le_add_of_nonneg_right
        ((1 - lambda) * p₀ i) (lambda * q i) hsecond
      rw [hmix] at h
      exact h
    exact (Rat.not_le.mpr hfirst) hle
  exact Rat.lt_of_le_of_ne hsum (Ne.symm hne)

theorem mixLaw_mass_one {I : Type} (inputs : List I)
    (lambda : Rat) (p₀ q : I → Rat)
    (hp₀ : sumRat inputs p₀ = 1) (hq : sumRat inputs q = 1) :
    sumRat inputs (mixLaw lambda p₀ q) = 1 := by
  calc
    sumRat inputs (mixLaw lambda p₀ q) =
        (1 - lambda) * sumRat inputs p₀ + lambda * sumRat inputs q := by
      unfold mixLaw
      rw [sumRat_add, sumRat_mul_left, sumRat_mul_left]
    _ = (1 - lambda) * 1 + lambda * 1 := by rw [hp₀, hq]
    _ = 1 := by
      rw [Rat.mul_one, Rat.mul_one]
      exact Rat.sub_add_cancel

/-- A sparse endpoint q with the same packet features as p₀ yields a
strictly positive point on the same rational affine fibre for every
`0≤lambda<1`; every feature remains exactly common. -/
theorem positive_segment_preserves_packet_features
    {I T R : Type} [DecidableEq R]
    (inputs : List I) (transient : List T) (recurrent : List R) (rep : R)
    (lambda : Rat) (p₀ q : I → Rat)
    (Q : I → T → T → Rat) (F : I → T → Rat) (M : I → R → R → Rat)
    (x : T → Rat) (sigma : R → Rat)
    (hlambda : 0 ≤ lambda) (hlambda_lt : lambda < 1)
    (hp₀_pos : ∀ i, i ∈ inputs → 0 < p₀ i)
    (hq_nonneg : ∀ i, i ∈ inputs → 0 ≤ q i)
    (hp₀_mass : sumRat inputs p₀ = 1) (hq_mass : sumRat inputs q = 1)
    (hendpoint : ∀ feature, feature ∈ packetFeatures transient recurrent rep →
      packetFeatureValue inputs transient recurrent p₀ Q F M x sigma feature =
        packetFeatureValue inputs transient recurrent q Q F M x sigma feature) :
    (∀ i, i ∈ inputs → 0 < mixLaw lambda p₀ q i) ∧
    sumRat inputs (mixLaw lambda p₀ q) = 1 ∧
    (∀ feature, feature ∈ packetFeatures transient recurrent rep →
      packetFeatureValue inputs transient recurrent (mixLaw lambda p₀ q)
        Q F M x sigma feature =
      packetFeatureValue inputs transient recurrent p₀ Q F M x sigma feature) := by
  refine ⟨mixLaw_strictly_positive inputs lambda p₀ q hlambda hlambda_lt hp₀_pos hq_nonneg,
    mixLaw_mass_one inputs lambda p₀ q hp₀_mass hq_mass, ?_⟩
  intro feature hfeature
  rw [packetFeatureValue_affine]
  rw [(hendpoint feature hfeature).symm]
  calc
    (1 - lambda) * packetFeatureValue inputs transient recurrent p₀ Q F M x sigma feature +
      lambda * packetFeatureValue inputs transient recurrent p₀ Q F M x sigma feature =
      ((1 - lambda) + lambda) *
        packetFeatureValue inputs transient recurrent p₀ Q F M x sigma feature :=
          (Rat.add_mul _ _ _).symm
    _ = 1 * packetFeatureValue inputs transient recurrent p₀ Q F M x sigma feature := by
      rw [Rat.sub_add_cancel]
    _ = packetFeatureValue inputs transient recurrent p₀ Q F M x sigma feature :=
      Rat.one_mul _

/-- A single common finite packet of feature expectations preserves the full
one-class rational chart. The omitted stationary coordinate is recovered
from total mass and the row-stochastic candidate kernel; no separate
stationary-coordinate equality is assumed for that representative. -/
theorem common_packet_chart_preserves
    {I T R : Type} [DecidableEq R] (inputs : List I) (transient : List T) (recurrent : List R)
    (hnd : recurrent.Nodup) (rep : R) (hrep : rep ∈ recurrent)
    (p p₀ : I → Rat)
    (Q : I → T → T → Rat) (F : I → T → Rat)
    (M : I → R → R → Rat)
    (ξ x : T → Rat) (sigma : R → Rat)
    (hbalance₀ : ∀ j, j ∈ transient →
      x j = ξ j + sumRat transient (fun i => x i * mixedKernel inputs p₀ Q i j))
    (hrowsM : ∀ a r, sumRat recurrent (M a r) = 1)
    (hmass : sumRat inputs p = 1)
    (hsigma_mass : sumRat recurrent sigma = 1)
    (hstationary₀ : ∀ s, s ∈ recurrent →
      sumRat recurrent (fun r => sigma r * mixedKernel inputs p₀ M r s) = sigma s)
    (hfeature : ∀ feature, feature ∈ packetFeatures transient recurrent rep →
      packetFeatureValue inputs transient recurrent p Q F M x sigma feature =
        packetFeatureValue inputs transient recurrent p₀ Q F M x sigma feature) :
    (∀ j, j ∈ transient →
      x j = ξ j + sumRat transient (fun i => x i * mixedKernel inputs p Q i j)) ∧
    (sumRat transient (fun i => x i * mixedExit inputs p F i) =
      sumRat transient (fun i => x i * mixedExit inputs p₀ F i)) ∧
    sumRat recurrent sigma = 1 ∧
    (∀ s, s ∈ recurrent →
      sumRat recurrent (fun r => sigma r * mixedKernel inputs p M r s) = sigma s) := by
  classical
  have hQ : ∀ j, j ∈ transient →
      sumRat transient (fun i => x i * mixedKernel inputs p Q i j) =
        sumRat transient (fun i => x i * mixedKernel inputs p₀ Q i j) := by
    intro j hj
    exact hfeature (.transient j) (by
      unfold packetFeatures
      exact List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨j, hj, rfl⟩)))
  have hExit : sumRat transient (fun i => x i * mixedExit inputs p F i) =
      sumRat transient (fun i => x i * mixedExit inputs p₀ F i) := by
    exact hfeature .classExit (by
      unfold packetFeatures
      exact List.mem_append.mpr (Or.inr (List.mem_cons.mpr (Or.inl rfl))))
  have hM : ∀ s, s ∈ recurrent → s ≠ rep →
      sumRat recurrent (fun r => sigma r * mixedKernel inputs p M r s) =
        sumRat recurrent (fun r => sigma r * mixedKernel inputs p₀ M r s) := by
    intro s hs hsne
    have hErase : s ∈ recurrent.erase rep :=
      (List.Nodup.mem_erase_iff hnd).mpr ⟨hsne, hs⟩
    exact hfeature (.stationary s) (by
      unfold packetFeatures
      exact List.mem_append.mpr (Or.inr
        (List.mem_cons.mpr (Or.inr (List.mem_map.mpr ⟨s, hErase, rfl⟩)))))
  exact rat_chart_preserves_packet inputs transient recurrent hnd rep hrep
    p p₀ Q F M ξ x sigma hbalance₀ hrowsM hmass hsigma_mass
    hstationary₀ hQ hExit hM

/-- Integrated one-class affine-fibre theorem: a sparse endpoint q sharing
the finite packet with the full-support base law p₀ yields a strictly
positive normalized mixture, and the same common packet preserves the
transient occupation equation, class-exit feature, and recurrent stationary
equations (including the omitted representative coordinate). -/
theorem positive_segment_common_packet_chart
    {I T R : Type} [DecidableEq R]
    (inputs : List I) (transient : List T) (recurrent : List R)
    (hnd : recurrent.Nodup) (rep : R) (hrep : rep ∈ recurrent)
    (lambda : Rat) (p₀ q : I → Rat)
    (Q : I → T → T → Rat) (F : I → T → Rat) (M : I → R → R → Rat)
    (ξ x : T → Rat) (sigma : R → Rat)
    (hlambda : 0 ≤ lambda) (hlambda_lt : lambda < 1)
    (hp₀_pos : ∀ i, i ∈ inputs → 0 < p₀ i)
    (hq_nonneg : ∀ i, i ∈ inputs → 0 ≤ q i)
    (hp₀_mass : sumRat inputs p₀ = 1) (hq_mass : sumRat inputs q = 1)
    (hendpoint : ∀ feature, feature ∈ packetFeatures transient recurrent rep →
      packetFeatureValue inputs transient recurrent p₀ Q F M x sigma feature =
        packetFeatureValue inputs transient recurrent q Q F M x sigma feature)
    (hbalance₀ : ∀ j, j ∈ transient →
      x j = ξ j + sumRat transient (fun i => x i * mixedKernel inputs p₀ Q i j))
    (hrowsM : ∀ a r, sumRat recurrent (M a r) = 1)
    (hsigma_mass : sumRat recurrent sigma = 1)
    (hstationary₀ : ∀ s, s ∈ recurrent →
      sumRat recurrent (fun r => sigma r * mixedKernel inputs p₀ M r s) = sigma s) :
    (∀ i, i ∈ inputs → 0 < mixLaw lambda p₀ q i) ∧
    ((∀ j, j ∈ transient →
      x j = ξ j + sumRat transient (fun i => x i * mixedKernel inputs (mixLaw lambda p₀ q) Q i j)) ∧
    (sumRat transient (fun i => x i * mixedExit inputs (mixLaw lambda p₀ q) F i) =
      sumRat transient (fun i => x i * mixedExit inputs p₀ F i)) ∧
    sumRat recurrent sigma = 1 ∧
    (∀ s, s ∈ recurrent →
      sumRat recurrent (fun r => sigma r * mixedKernel inputs (mixLaw lambda p₀ q) M r s) = sigma s)) := by
  obtain ⟨hpositive, hmass, hfeatures⟩ :=
    positive_segment_preserves_packet_features inputs transient recurrent rep
      lambda p₀ q Q F M x sigma hlambda hlambda_lt hp₀_pos hq_nonneg
      hp₀_mass hq_mass hendpoint
  have hchart := common_packet_chart_preserves inputs transient recurrent hnd rep hrep
    (mixLaw lambda p₀ q) p₀ Q F M ξ x sigma hbalance₀ hrowsM hmass
    hsigma_mass hstationary₀ hfeatures
  exact ⟨hpositive, hchart⟩

end Scientific.Inference.FinitePacketRatChart

#print axioms Scientific.Inference.FinitePacketRatChart.rat_chart_preserves_packet
#print axioms Scientific.Inference.FinitePacketRatChart.common_packet_chart_preserves
#print axioms Scientific.Inference.FinitePacketRatChart.packetFeatureValue_affine
#print axioms Scientific.Inference.FinitePacketRatChart.mixLaw_strictly_positive
#print axioms Scientific.Inference.FinitePacketRatChart.mixLaw_mass_one
#print axioms Scientific.Inference.FinitePacketRatChart.positive_segment_preserves_packet_features
#print axioms Scientific.Inference.FinitePacketRatChart.positive_segment_common_packet_chart
