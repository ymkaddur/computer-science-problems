import Init

/-!
# Weighted representative reduction preserves every score threshold

The vector-space span implementation is deliberately abstracted behind
`SpanSystem`. The theorem below isolates the exact compositional obligation
for weighted exterior signatures: every discarded candidate must be
represented using retained candidates of at least its score. It then proves
that every threshold span is unchanged.
-/

namespace Scientific.Algebra.WeightedSpanReduction

structure SpanSystem (V : Type) where
  Span : List V → V → Prop
  mem : ∀ xs x, x ∈ xs → Span xs x
  mono : ∀ {xs ys x}, (∀ y, y ∈ xs → y ∈ ys) → Span xs x → Span ys x
  trans : ∀ {xs ys x}, (∀ y, y ∈ ys → Span xs y) → Span ys x → Span xs x

abbrev Candidate (V : Type) := V × Nat

def atLeast {V : Type} (threshold : Nat) (xs : List (Candidate V)) :
    List (Candidate V) :=
  xs.filter fun candidate => threshold ≤ candidate.2

def values {V : Type} (xs : List (Candidate V)) : List V :=
  xs.map Prod.fst

/-- A retained list is a valid weighted representative system when it is a
sublist of the original candidates and every original candidate is spanned
by retained candidates whose scores are no smaller. -/
def ValidRepresentatives {V : Type} (S : SpanSystem V)
    (original retained : List (Candidate V)) : Prop :=
  (∀ candidate, candidate ∈ retained → candidate ∈ original) ∧
  (∀ candidate, candidate ∈ original →
    ∃ representatives : List (Candidate V),
      (∀ representative, representative ∈ representatives →
        representative ∈ retained ∧ candidate.2 ≤ representative.2) ∧
      S.Span (values representatives) candidate.1)

theorem weighted_representatives_preserve_threshold_span
    {V : Type} (S : SpanSystem V)
    (original retained : List (Candidate V))
    (hvalid : ValidRepresentatives S original retained)
    (threshold : Nat) (x : V) :
    S.Span (values (atLeast threshold original)) x ↔
      S.Span (values (atLeast threshold retained)) x := by
  constructor
  · intro hx
    apply S.trans ?_ hx
    intro vector hv
    rcases List.mem_map.mp hv with ⟨candidate, hc, rfl⟩
    have hfilter := List.mem_filter.mp hc
    rcases hvalid.2 candidate hfilter.1 with ⟨representatives, hrep, hspan⟩
    apply S.mono (ys := values (atLeast threshold retained)) ?_ hspan
    intro v hv
    rcases List.mem_map.mp hv with ⟨representative, hrepresentative, rfl⟩
    have hretained := (hrep representative hrepresentative).1
    have hscore := (hrep representative hrepresentative).2
    have hthreshold : threshold ≤ representative.2 :=
      Nat.le_trans (of_decide_eq_true hfilter.2) hscore
    apply List.mem_map.mpr
    exact ⟨representative,
      List.mem_filter.mpr ⟨hretained, by simp [hthreshold]⟩, rfl⟩
  · intro hx
    apply S.mono (ys := values (atLeast threshold original)) ?_ hx
    intro v hv
    rcases List.mem_map.mp hv with ⟨candidate, hcandidate, rfl⟩
    have hfiltered := List.mem_filter.mp hcandidate
    exact List.mem_map.mpr ⟨candidate,
      List.mem_filter.mpr ⟨hvalid.1 candidate hfiltered.1, hfiltered.2⟩, rfl⟩

/-- Exact characterization: a retained sublist preserves every score-threshold
span if and only if every original candidate has a representation using
retained candidates whose scores are at least its own. -/
theorem validRepresentatives_iff_thresholdSpans
    {V : Type} (S : SpanSystem V)
    (original retained : List (Candidate V))
    (hretained : ∀ candidate, candidate ∈ retained → candidate ∈ original) :
    ValidRepresentatives S original retained ↔
      (∀ threshold x,
        S.Span (values (atLeast threshold original)) x ↔
          S.Span (values (atLeast threshold retained)) x) := by
  constructor
  · intro hvalid threshold x
    exact weighted_representatives_preserve_threshold_span S original retained
      hvalid threshold x
  · intro hthreshold
    constructor
    · exact hretained
    · intro candidate hc
      have hcandidate : S.Span (values (atLeast candidate.2 original)) candidate.1 :=
        S.mem _ _ (List.mem_map.mpr ⟨candidate,
          List.mem_filter.mpr ⟨hc, by simp⟩, rfl⟩)
      have hretainedSpan := (hthreshold candidate.2 candidate.1).mp hcandidate
      refine ⟨atLeast candidate.2 retained, ?_, hretainedSpan⟩
      intro representative hrepresentative
      have hfilter := List.mem_filter.mp hrepresentative
      exact ⟨hfilter.1, of_decide_eq_true hfilter.2⟩

end Scientific.Algebra.WeightedSpanReduction

#print axioms Scientific.Algebra.WeightedSpanReduction.weighted_representatives_preserve_threshold_span
#print axioms Scientific.Algebra.WeightedSpanReduction.validRepresentatives_iff_thresholdSpans
