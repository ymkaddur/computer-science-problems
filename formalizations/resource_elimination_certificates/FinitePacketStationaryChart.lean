import resource_elimination_certificates.FinitePacketStationaryPositive
import Scientific.Inference.AffineKernelChart

noncomputable section

/-!
# Recurrent stationary rows plugged into the affine finite-packet chart

This module composes the terminal-SCC stationary-row construction with B's
`AffineKernelChart.chart_preserves_packet`. It discharges the candidate-law
closed-class row-stochasticity premise from the per-symbol restricted row sums
returned by the terminal-class theorem, and discharges the reference stationary
premise from the constructed normalized stationary rows.

The transient occupation certificate and the two transient-plus-exit row-sum
identities remain explicit inputs: they are supplied by the finite occupation
formation theorem and the actual transient/terminal partition. The chart
feature equality is the exact affine-fiber premise produced by the sparse
fiber theorem. This is a bridge theorem, not the complete entropy/reader
contradiction.
-/

namespace ResourceEliminationCertificates.FinitePacketStationaryChart

open scoped BigOperators
open Scientific.Inference

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

local instance (p : Prop) : Decidable p := Classical.propDecidable p

/-- The terminal-class stationary rows and B's affine chart preserve the
reference finite packet at every law in the same chart. The theorem returns a
single reference family `sigma`; for every feature-equality certificate using
that family, the candidate law has the same transient occupation, class exit
fluxes, and stationary class rows. -/
theorem exists_terminal_class_chart_packet
    {I X C T : Type*} [Fintype I] [Fintype X] [Fintype C] [Fintype T]
    (p₀ p : I → K) (M : I → X → X → K) (rep : C → X)
    [∀ c, Fintype (FinitePacketStationaryPositive.recurrentClassCarrier p₀ M (rep c))]
    [∀ c, DecidableEq (FinitePacketStationaryPositive.recurrentClassCarrier p₀ M (rep c))]
    [DecidableEq X] [DecidableEq C] [DecidableEq T]
    (hp₀ : ∀ a, 0 < p₀ a) (hmass₀ : (∑ a, p₀ a) = 1)
    (hmass : (∑ a, p a) = 1)
    (hM : ∀ a i j, 0 ≤ M a i j)
    (hrowsM : ∀ a i, (∑ j, M a i j) = 1)
    (hterminal : ∀ c, FiniteReachability.Terminal
      (fun i j => 0 < FinitePacketStationaryPositive.mixedKernel p₀ M i j) (rep c))
    (hcover : ∀ x, FiniteReachability.Terminal
      (fun i j => 0 < FinitePacketStationaryPositive.mixedKernel p₀ M i j) x →
      ∃ c, FiniteReachability.Communicates
        (fun i j => 0 < FinitePacketStationaryPositive.mixedKernel p₀ M i j) (rep c) x)
    (hseparated : ∀ c d, c ≠ d → ¬ FiniteReachability.Communicates
      (fun i j => 0 < FinitePacketStationaryPositive.mixedKernel p₀ M i j) (rep c) (rep d))
    (ξ x : T → K) (Q : I → T → T → K) (F : I → T → C → K)
    (ho₀ : Occupation.occupation ξ x (AffineKernelChart.mixed p₀ Q))
    (hr : ∀ i, (∑ j, AffineKernelChart.mixed p Q i j) +
      (∑ c, AffineKernelChart.mixed p F i c) = 1)
    (hr₀ : ∀ i, (∑ j, AffineKernelChart.mixed p₀ Q i j) +
      (∑ c, AffineKernelChart.mixed p₀ F i c) = 1)
    (last : C) (repClass : ∀ c,
      FinitePacketStationaryPositive.recurrentClassCarrier p₀ M (rep c)) :
    ∃ sigma : ∀ c,
      FinitePacketStationaryPositive.recurrentClassCarrier p₀ M (rep c) → K,
      (∀ c, (∀ i, 0 < sigma c i) ∧ (∑ i, sigma c i) = 1) ∧
      ∀ hchart : ∀ j,
        SparseFiber.feature
          (AffineKernelChart.columns last repClass x sigma Q F
            (fun a c i j => M a i.val j.val)) p j =
        SparseFiber.feature
          (AffineKernelChart.columns last repClass x sigma Q F
            (fun a c i j => M a i.val j.val)) p₀ j,
        Occupation.occupation ξ x (AffineKernelChart.mixed p Q) ∧
        Occupation.exitFlux x (AffineKernelChart.mixed p F) =
          Occupation.exitFlux x (AffineKernelChart.mixed p₀ F) ∧
        ∀ c j, (∑ i, sigma c i *
          AffineKernelChart.mixed p (fun a => M a c) i j) = sigma c j := by
  classical
  let R : C → Type := fun c =>
    FinitePacketStationaryPositive.recurrentClassCarrier p₀ M (rep c)
  let Mclass : I → ∀ c, R c → R c → K := fun a c i j => M a i.val j.val
  obtain ⟨sigma, hsigma, hrowsClass, _, _⟩ :=
    FinitePacketStationaryPositive.exists_positive_stationary_rows_for_terminal_classes
      p₀ M rep hp₀ hmass₀ hM hrowsM hterminal hcover hseparated
  have hm : ∀ c i, (∑ j, AffineKernelChart.mixed p (fun a => Mclass a c) i j) = 1 := by
    intro c i
    calc
      (∑ j, AffineKernelChart.mixed p (fun a => Mclass a c) i j) =
          ∑ a, p a * (∑ j : R c, M a i.val j.val) := by
        unfold AffineKernelChart.mixed
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro a ha
        rw [Finset.mul_sum]
      _ = ∑ a, p a := by
        apply Finset.sum_congr rfl
        intro a ha
        rw [hrowsClass a c i, mul_one]
      _ = 1 := hmass
  have hm₀ : ∀ c j, (∑ i, sigma c i *
      AffineKernelChart.mixed p₀ (fun a => Mclass a c) i j) = sigma c j := by
    intro c j
    simpa [FinitePacketStationaryPositive.rowStep,
      FinitePacketStationaryPositive.mixedClassKernel,
      AffineKernelChart.mixed, Mclass] using (hsigma c).2.2 j
  refine ⟨sigma, ?_, ?_⟩
  · intro c
    exact ⟨(hsigma c).1, (hsigma c).2.1⟩
  · intro hchart
    exact AffineKernelChart.chart_preserves_packet
      last repClass ξ x sigma Q F Mclass p p₀ hchart ho₀ hr hr₀ hm hm₀


/-- Fully enumerated terminal-SCC chart integration. The finite terminal-class
index is constructed from the covering list, rather than supplied as an
external class enumeration. The chosen omitted representative exists because
the ambient finite state set is nonempty. For every candidate symbol-exit
kernel satisfying the actual transient-plus-exit row conservation and every
affine feature equality, the complete reference packet is preserved. -/
theorem exists_enumerated_terminal_class_chart_packet
    {I X T : Type*} [Fintype I] [Fintype X] [Fintype T]
    [DecidableEq X] [DecidableEq T] [Nonempty X]
    (p₀ p : I → K) (M : I → X → X → K)
    (vertices : List X) (cover : ∀ x, x ∈ vertices)
    (hp₀ : ∀ a, 0 < p₀ a) (hmass₀ : (∑ a, p₀ a) = 1)
    (hmass : (∑ a, p a) = 1)
    (hM : ∀ a i j, 0 ≤ M a i j)
    (hrowsM : ∀ a i, (∑ j, M a i j) = 1)
    (ξ x : T → K) (Q : I → T → T → K)
    (ho₀ : Occupation.occupation ξ x (AffineKernelChart.mixed p₀ Q)) :
    ∃ reps : List X, reps.Nodup ∧
      ∃ sigma : ∀ c : Fin reps.length,
        FinitePacketStationaryPositive.recurrentClassCarrier p₀ M (reps.get c) → K,
        (∀ c, (∀ i, 0 < sigma c i) ∧ (∑ i, sigma c i) = 1) ∧
        ∃ last : Fin reps.length,
          ∀ F : I → T → Fin reps.length → K,
            (∀ i, (∑ j, AffineKernelChart.mixed p Q i j) +
              (∑ c, AffineKernelChart.mixed p F i c) = 1) →
            (∀ i, (∑ j, AffineKernelChart.mixed p₀ Q i j) +
              (∑ c, AffineKernelChart.mixed p₀ F i c) = 1) →
            (∀ j, SparseFiber.feature
              (AffineKernelChart.columns last
                (fun c => ⟨reps.get c,
                  FiniteReachability.communicates_refl
                    (fun i j => 0 < FinitePacketStationaryPositive.mixedKernel p₀ M i j)
                    (reps.get c)⟩)
                x sigma Q F
                (fun a c i j => M a i.val j.val)) p j =
              SparseFiber.feature
              (AffineKernelChart.columns last
                (fun c => ⟨reps.get c,
                  FiniteReachability.communicates_refl
                    (fun i j => 0 < FinitePacketStationaryPositive.mixedKernel p₀ M i j)
                    (reps.get c)⟩)
                x sigma Q F
                (fun a c i j => M a i.val j.val)) p₀ j) →
            Occupation.occupation ξ x (AffineKernelChart.mixed p Q) ∧
            Occupation.exitFlux x (AffineKernelChart.mixed p F) =
              Occupation.exitFlux x (AffineKernelChart.mixed p₀ F) ∧
            ∀ c j, (∑ i, sigma c i *
              AffineKernelChart.mixed p (fun a => M a c) i j) = sigma c j := by
  classical
  let edge : X → X → Prop := fun i j =>
    0 < FinitePacketStationaryPositive.mixedKernel p₀ M i j
  obtain ⟨reps, hnodup, _, hcover, _, sigma, hsigma, hrowsClass⟩ :=
    FinitePacketStationaryPositive.exists_positive_stationary_rows_for_every_terminal_class
      p₀ M vertices cover hp₀ hmass₀ hM hrowsM
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨a, _, haTerminal⟩ :=
    FiniteReachability.reaches_terminal edge vertices cover x₀
  obtain ⟨last, _⟩ := hcover a haTerminal
  let R : Fin reps.length → Type := fun c =>
    FinitePacketStationaryPositive.recurrentClassCarrier p₀ M (reps.get c)
  let repClass : ∀ c, R c := fun c =>
    ⟨reps.get c, FiniteReachability.communicates_refl edge (reps.get c)⟩
  let Mclass : I → ∀ c, R c → R c → K := fun a c i j => M a i.val j.val
  have hm : ∀ c i, (∑ j, AffineKernelChart.mixed p (fun a => Mclass a c) i j) = 1 := by
    intro c i
    calc
      (∑ j, AffineKernelChart.mixed p (fun a => Mclass a c) i j) =
          ∑ a, p a * (∑ j : R c, M a i.val j.val) := by
        unfold AffineKernelChart.mixed
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro a ha
        rw [Finset.mul_sum]
      _ = ∑ a, p a := by
        apply Finset.sum_congr rfl
        intro a ha
        rw [hrowsClass a c i, mul_one]
      _ = 1 := hmass
  have hm₀ : ∀ c j, (∑ i, sigma c i *
      AffineKernelChart.mixed p₀ (fun a => Mclass a c) i j) = sigma c j := by
    intro c j
    simpa [FinitePacketStationaryPositive.rowStep,
      FinitePacketStationaryPositive.mixedClassKernel,
      AffineKernelChart.mixed, Mclass] using (hsigma c).2.2 j
  refine ⟨reps, hnodup, sigma, ?_, last, ?_⟩
  · intro c
    exact ⟨(hsigma c).1, (hsigma c).2.1⟩
  · intro F hr hr₀ hchart
    exact AffineKernelChart.chart_preserves_packet
      last repClass ξ x sigma Q F Mclass p p₀ hchart ho₀ hr hr₀ hm hm₀
end ResourceEliminationCertificates.FinitePacketStationaryChart

#print axioms ResourceEliminationCertificates.FinitePacketStationaryChart.exists_terminal_class_chart_packet
#print axioms ResourceEliminationCertificates.FinitePacketStationaryChart.exists_enumerated_terminal_class_chart_packet

end
