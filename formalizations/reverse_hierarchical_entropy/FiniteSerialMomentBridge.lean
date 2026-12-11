import FiniteCompiledPerturbation

/-! Independent finite stage words, deterministic execution of every word,
and a derived moment bound on the actual compiled ordinary-time event.
Only the deterministic comparison between the chosen increment sum and
the decoder is left as a hypothesis; no terminal risk is supplied. -/
namespace ReverseHierarchicalEntropy.FiniteSerialMomentBridge
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteMarkedParityBridge
open ReverseHierarchicalEntropy.FiniteOrderedMassAdapter
open ReverseHierarchicalEntropy.FiniteActivePerturbation
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler
open ReverseHierarchicalEntropy.FiniteSerialHarmonic
open ReverseHierarchicalEntropy.FiniteSerialWork
open ReverseHierarchicalEntropy.FiniteCompiledSerialBudget
open ReverseHierarchicalEntropy.FiniteSerialIdeal
open ReverseHierarchicalEntropy.FiniteProductMoments

noncomputable def wordLaw {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) : List (Stage X W A) → FiniteLaw A (List Bool)
  | [] => lawPure []
  | s::ss => lawBind (stageBitLaw I law s) (fun b =>
      lawMap (List.cons b) (wordLaw I law ss))

def runWord {W X : Type} {A : WeightAlgebra W} {o : Nat} (ho : 0 < o) :
    List (Stage X W A) → Nat → List Bool → Fin o
  | [], j, _ => boundedIndex o ho j
  | s::ss, j, bs => runWord ho ss
      (s.advance (boundedIndex s.registers s.regPositive j).val (bs.headD false)) bs.tail

def wordSum {W : Type} (A : WeightAlgebra W) :
    List (Bool → W) → List Bool → W
  | [], _ => A.zero
  | f::fs, bs => A.add (f (bs.headD false)) (wordSum A fs bs.tail)

theorem wordLaw_length {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (ss : List (Stage X W A)) :
    Supported A (wordLaw I law ss) (fun bs => bs.length = ss.length) := by
  induction ss with
  | nil => exact supported_pure A _ [] rfl
  | cons s ss ih =>
    change Supported A (lawBind (stageBitLaw I law s)
      (fun b => lawMap (List.cons b) (wordLaw I law ss))) _
    apply supported_bind A _ _ (fun _ => True) _
      (by intro a ha; exact Or.inr trivial)
    intro b hb atom hm
    change atom ∈ (wordLaw I law ss).atoms.map
      (fun z => (b::z.1,z.2)) at hm
    obtain ⟨z,hz,he⟩ := List.mem_map.mp hm
    rw [← he]
    rcases ih z hz with hzero | hlen
    · exact Or.inl hzero
    · right
      simp [hlen]

theorem wordLaw_nonnegative {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (hw : Nonnegative O law)
    (ss : List (Stage X W A)) (hok : HazardOK O ss) :
    Nonnegative O (wordLaw I law ss) := by
  induction ss with
  | nil => exact nonnegative_pure O _
  | cons s ss ih =>
    change Nonnegative O (lawBind (stageBitLaw I law s)
      (fun b => lawMap (List.cons b) (wordLaw I law ss)))
    apply nonnegative_bind O _ _
      (stageBitLaw_nonnegative I law hw s (fun k =>
        coin_nonnegative O _ (hok s (by simp) k).1 (hok s (by simp) k).2))
    intro b
    exact lawMap_nonnegative O _ (ih (fun z hz => hok z (by simp [hz]))) _

theorem word_output_reader {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) {o : Nat} (ho : 0 < o)
    (ss : List (Stage X W A)) (j : Nat) (f : Fin o → W) :
    expectation A (wordLaw I law ss) (fun bs => f (runWord ho ss j bs)) =
      expectation A (idealOutput I law ho ss j) f := by
  induction ss generalizing j with
  | nil => rfl
  | cons s ss ih =>
    change expectation A (lawBind (stageBitLaw I law s) (fun b =>
      lawMap (List.cons b) (wordLaw I law ss))) _ =
      expectation A (lawBind (stageBitLaw I law s) (fun b =>
        idealOutput I law ho ss (s.advance (boundedIndex s.registers s.regPositive j).val b))) f
    rw [expectation_bind, expectation_bind]
    apply congrArg (expectation A (stageBitLaw I law s))
    funext b
    rw [expect_map]
    exact ih (s.advance (boundedIndex s.registers s.regPositive j).val b)

noncomputable def incLaws {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X)
    (xs : List (Stage X W A × (Bool → W))) : List (FiniteLaw A W) :=
  xs.map (fun x => lawMap x.2 (stageBitLaw I law x.1))

theorem word_sum_reader {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X)
    (xs : List (Stage X W A × (Bool → W))) (f : W → W) :
    expectation A (wordLaw I law (xs.map Prod.fst))
      (fun bs => f (wordSum A (xs.map Prod.snd) bs)) =
      expectation A (sumLaw A (incLaws I law xs)) f := by
  induction xs generalizing f with
  | nil => rfl
  | cons x xs ih =>
    change expectation A (lawBind (stageBitLaw I law x.1) (fun b =>
      lawMap (List.cons b) (wordLaw I law (xs.map Prod.fst)))) _ =
      expectation A (lawBind (lawMap x.2 (stageBitLaw I law x.1)) (fun v =>
        lawMap (A.add v) (sumLaw A (incLaws I law xs)))) f
    rw [expectation_bind, expectation_bind, expect_map]
    apply congrArg (expectation A (stageBitLaw I law x.1))
    funext b
    rw [expect_map, expect_map]
    exact ih (fun z => f (A.add (x.2 b) z))

theorem compiled_moment_event {W X : Type} {A : WeightAlgebra W} {O : WeightOrder A}
    (I : OrderedInverse O) (law : FiniteLaw A X) (hw : Nonnegative O law)
    {o : Nat} (ho : 0 < o) (xs : List (Stage X W A × (Bool → W)))
    (hok : HazardOK O (xs.map Prod.fst)) (value : Fin o → W)
    (bad : W → Bool) (r : W) (hr : O.le A.zero r)
    (hcenter : ∀ l ∈ incLaws I law xs, expectation A l id = A.zero)
    (hpoint : ∀ bs : List Bool, bs.length = xs.length →
      O.le (A.mul r (indicator A bad (value (runWord ho (xs.map Prod.fst) 0 bs))))
        (square A (wordSum A (xs.map Prod.snd) bs)))
    (t : Nat) :
    O.le (A.mul r (expectation A (codeHorizon ho (xs.map Prod.fst) value law t)
        (indicator A (fun i => bad (serialDecoder value (xs.map Prod.fst)
          (decode ho (xs.map Prod.fst) i))))))
      (A.add (momentSum A (incLaws I law xs))
        (A.mul r (expectation A (codeHorizon ho (xs.map Prod.fst) value law t)
          (indicator A (codeActive ho (xs.map Prod.fst)))))) := by
  let ss := xs.map Prod.fst
  have hm := expectation_mono_on_support O (wordLaw I law ss)
    (fun bs => bs.length = ss.length) (wordLaw_length I law ss)
    (wordLaw_nonnegative I law hw ss hok)
    (fun bs => A.mul r (indicator A bad (value (runWord ho ss 0 bs))))
    (fun bs => square A (wordSum A (xs.map Prod.snd) bs)) (by
      intro bs hl
      apply hpoint bs
      simpa [ss] using hl)
  have he := expect_scaleReader A I.mul_comm (wordLaw I law ss) r
    (fun bs => indicator A bad (value (runWord ho ss 0 bs)))
  rw [he, word_output_reader I law ho ss 0 (fun j => indicator A bad (value j))] at hm
  change O.le _ (expectation A (wordLaw I law (xs.map Prod.fst))
      (fun bs => square A (wordSum A (xs.map Prod.snd) bs))) at hm
  rw [word_sum_reader I law xs (square A),
    centered_second_moment A I.mul_comm _ hcenter] at hm
  have h := compiled_event_bound I ho ss hok value law hw bad t
  have hh := O.mul_mono_left r _ _ hr h
  rw [A.left_distrib] at hh
  exact O.trans _ _ _ hh (O.add_mono _ _ _ _ hm (O.refl _))

end ReverseHierarchicalEntropy.FiniteSerialMomentBridge

#print axioms ReverseHierarchicalEntropy.FiniteSerialMomentBridge.wordLaw_length
#print axioms ReverseHierarchicalEntropy.FiniteSerialMomentBridge.word_output_reader
#print axioms ReverseHierarchicalEntropy.FiniteSerialMomentBridge.word_sum_reader
#print axioms ReverseHierarchicalEntropy.FiniteSerialMomentBridge.compiled_moment_event
