import Init

/-!
# Protected exact reductions and composition

A reduction is exact only when the protected decision and every future action
descend through it.  A retained representative and witness pullback then turn
an accepted reduced witness into an original witness.  Exact reductions compose,
so a multistage proof needs only the local closure and pullback laws.
-/

namespace Scientific.Foundations.ProtectedReduction

universe u

/-- Exact reduction with protected future actions and witness recovery. -/
structure ExactReduction
    (Source Target Action : Type u)
    (SourceWitness : Source → Type u)
    (TargetWitness : Target → Type u) where
  project : Source → Target
  sourceDecision : Source → Prop
  targetDecision : Target → Prop
  sourceWitnessValid : ∀ source, SourceWitness source → Prop
  targetWitnessValid : ∀ target, TargetWitness target → Prop
  sourceStep : Action → Source → Source
  targetStep : Action → Target → Target
  decision_exact : ∀ source,
    sourceDecision source ↔ targetDecision (project source)
  step_exact : ∀ action source,
    project (sourceStep action source) = targetStep action (project source)
  pullback : ∀ source, TargetWitness (project source) → SourceWitness source
  pullback_valid : ∀ source witness,
    targetWitnessValid (project source) witness →
      sourceWitnessValid source (pullback source witness)

def run {State Action : Type u}
    (step : Action → State → State) : List Action → State → State
  | [], state => state
  | action :: tail, state => run step tail (step action state)

/-- Projection commutes with every finite protected action word. -/
theorem project_run
    {Source Target Action : Type u}
    {SourceWitness : Source → Type u}
    {TargetWitness : Target → Type u}
    (reduction : ExactReduction Source Target Action SourceWitness TargetWitness) :
    ∀ actions source,
      reduction.project (run reduction.sourceStep actions source) =
        run reduction.targetStep actions (reduction.project source)
  | [], _ => rfl
  | action :: tail, source => by
      rw [run, run, project_run reduction tail, reduction.step_exact]

/-- Decision exactness is stable after every protected action word. -/
theorem decision_run_iff
    {Source Target Action : Type u}
    {SourceWitness : Source → Type u}
    {TargetWitness : Target → Type u}
    (reduction : ExactReduction Source Target Action SourceWitness TargetWitness)
    (actions : List Action) (source : Source) :
    reduction.sourceDecision (run reduction.sourceStep actions source) ↔
      reduction.targetDecision
        (run reduction.targetStep actions (reduction.project source)) := by
  rw [← project_run reduction actions source]
  exact reduction.decision_exact _

/-- Composition of two exact reductions preserves decisions, all future
actions, and witness recovery. -/
def compose
    {Source Middle Target Action : Type u}
    {SourceWitness : Source → Type u}
    {MiddleWitness : Middle → Type u}
    {TargetWitness : Target → Type u}
    (first : ExactReduction Source Middle Action SourceWitness MiddleWitness)
    (second : ExactReduction Middle Target Action MiddleWitness TargetWitness)
    (hdecision : first.targetDecision = second.sourceDecision)
    (hstep : first.targetStep = second.sourceStep)
    (hwitness : first.targetWitnessValid = second.sourceWitnessValid) :
    ExactReduction Source Target Action SourceWitness TargetWitness where
  project := fun source => second.project (first.project source)
  sourceDecision := first.sourceDecision
  targetDecision := second.targetDecision
  sourceWitnessValid := first.sourceWitnessValid
  targetWitnessValid := second.targetWitnessValid
  sourceStep := first.sourceStep
  targetStep := second.targetStep
  decision_exact := by
    intro source
    constructor
    · intro hsource
      have hmiddle : first.targetDecision (first.project source) :=
        (first.decision_exact source).mp hsource
      have hmiddle' : second.sourceDecision (first.project source) := by
        rw [← hdecision]
        exact hmiddle
      exact (second.decision_exact (first.project source)).mp hmiddle'
    · intro htarget
      have hmiddle' : second.sourceDecision (first.project source) :=
        (second.decision_exact (first.project source)).mpr htarget
      have hmiddle : first.targetDecision (first.project source) := by
        rw [hdecision]
        exact hmiddle'
      exact (first.decision_exact source).mpr hmiddle
  step_exact := by
    intro action source
    calc
      second.project (first.project (first.sourceStep action source)) =
          second.project (first.targetStep action (first.project source)) := by
        rw [first.step_exact]
      _ = second.project (second.sourceStep action (first.project source)) := by
        rw [hstep]
      _ = second.targetStep action (second.project (first.project source)) :=
        second.step_exact action (first.project source)
  pullback := fun source witness =>
    first.pullback source (second.pullback (first.project source) witness)
  pullback_valid := by
    intro source witness hvalid
    apply first.pullback_valid
    rw [hwitness]
    apply second.pullback_valid
    exact hvalid

end Scientific.Foundations.ProtectedReduction

#print axioms Scientific.Foundations.ProtectedReduction.project_run
#print axioms Scientific.Foundations.ProtectedReduction.decision_run_iff
#print axioms Scientific.Foundations.ProtectedReduction.compose
