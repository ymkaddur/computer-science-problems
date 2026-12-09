import Init

/-!
# Finite representability-preserving saturation

This module isolates the well-founded constructive argument used by lattice
saturation. A state has a natural-number defect, a semantic representability
predicate, a terminal constructor, and a selected represented successor when
it is nonterminal. Every successor strictly lowers the defect and every
terminal witness pulls back along the recorded steps.

The result is an explicit finite trace and an explicit witness at the initial
state. It does not assert that a particular list of lattice enlargements is a
complete cover; that is the substantive domain-specific hypothesis supplied by
the dyadic orbit theorem.
-/

namespace Scientific.Algebra.FiniteSaturation

universe u

/-- Data needed to turn a representation decision-and-selection procedure into
an actual witness by strict saturation. -/
structure SaturationSystem where
  State : Type u
  Witness : State → Type u
  represented : State → Prop
  terminal : State → Prop
  defect : State → Nat
  Step : State → State → Prop
  pullback : {x y : State} → Step x y → Witness y → Witness x
  progress : {x y : State} → Step x y → defect y < defect x
  terminalWitness : (x : State) → terminal x → represented x → Witness x
  next : (x : State) → represented x → ¬ terminal x →
    {y : State // Step x y ∧ represented y}

/-- A saturation trace carries its terminal witness and every pullback edge. -/
inductive Trace (system : SaturationSystem) : system.State → Type u
  | done {x : system.State} (witness : system.Witness x) : Trace system x
  | step {x y : system.State} (edge : system.Step x y)
      (tail : Trace system y) : Trace system x

/-- Pull the terminal witness back through the complete trace. -/
def Trace.realize {system : SaturationSystem} :
    {x : system.State} → Trace system x → system.Witness x
  | _, .done witness => witness
  | _, .step edge tail => system.pullback edge tail.realize

/-- Number of strict saturation steps in a trace. -/
def Trace.length {system : SaturationSystem} :
    {x : system.State} → Trace system x → Nat
  | _, .done _ => 0
  | _, .step _ tail => tail.length + 1

/-- Strict defect descent bounds every trace by the initial defect. -/
theorem Trace.length_le_defect {system : SaturationSystem}
    {x : system.State} (trace : Trace system x) :
    trace.length ≤ system.defect x := by
  induction trace with
  | done witness =>
      exact Nat.zero_le _
  | step edge tail ih =>
      exact Nat.succ_le_of_lt
        (Nat.lt_of_le_of_lt ih (system.progress edge))

/-- If every saturation edge lowers the charged defect by at least `drop`,
then the complete trace costs at most the initial defect divided by that drop.
The multiplicative form avoids division and is the exact estimate used when an
index-`q` enlargement lowers the determinant valuation by two. -/
theorem Trace.length_mul_le_defect {system : SaturationSystem}
    (drop : Nat)
    (edgeDrop : ∀ {x y : system.State}, system.Step x y →
      system.defect y + drop ≤ system.defect x)
    {x : system.State} (trace : Trace system x) :
    trace.length * drop ≤ system.defect x := by
  induction trace with
  | done witness =>
      simp [Trace.length]
  | @step x y edge tail ih =>
      calc
        (Trace.step edge tail).length * drop =
            tail.length * drop + drop := by
              simp [Trace.length, Nat.add_mul]
        _ ≤ system.defect y + drop := Nat.add_le_add_right ih drop
        _ ≤ system.defect x := edgeDrop edge

/-- Construct the complete saturation trace. The recursion is computational:
`next` is the represented candidate selected by the supplied finite search. -/
def buildTrace (system : SaturationSystem)
    [DecidablePred system.terminal]
    (x : system.State) (hx : system.represented x) : Trace system x :=
  if hterminal : system.terminal x then
    .done (system.terminalWitness x hterminal hx)
  else
    let successor := system.next x hx hterminal
    .step successor.property.1
      (buildTrace system successor.val successor.property.2)
termination_by system.defect x
decreasing_by
  exact system.progress successor.property.1

/-- The represented initial state receives an explicit witness. -/
def construct (system : SaturationSystem)
    [DecidablePred system.terminal]
    (x : system.State) (hx : system.represented x) : system.Witness x :=
  (buildTrace system x hx).realize

/-- The generated trace inherits the global defect bound. -/
theorem buildTrace_length_le_defect (system : SaturationSystem)
    [DecidablePred system.terminal]
    (x : system.State) (hx : system.represented x) :
    (buildTrace system x hx).length ≤ system.defect x :=
  Trace.length_le_defect _

/-- Fixed-drop specialization for the generated saturation trace. -/
theorem buildTrace_length_mul_le_defect (system : SaturationSystem)
    [DecidablePred system.terminal]
    (drop : Nat)
    (edgeDrop : ∀ {x y : system.State}, system.Step x y →
      system.defect y + drop ≤ system.defect x)
    (x : system.State) (hx : system.represented x) :
    (buildTrace system x hx).length * drop ≤ system.defect x :=
  Trace.length_mul_le_defect drop edgeDrop _

/-- Completeness of `next` implies that a represented state with no represented
strict successor is terminal. This is the abstract form of “no accepted
index-q enlargement implies primitive representation.” -/
theorem terminal_of_no_represented_step (system : SaturationSystem)
    [DecidablePred system.terminal]
    (x : system.State) (hx : system.represented x)
    (hnone : ∀ y, system.Step x y → ¬ system.represented y) :
    system.terminal x := by
  by_cases hterminal : system.terminal x
  · exact hterminal
  · let successor := system.next x hx hterminal
    exact False.elim
      (hnone successor.val successor.property.1 successor.property.2)

end Scientific.Algebra.FiniteSaturation

#print axioms Scientific.Algebra.FiniteSaturation.Trace.length_le_defect
#print axioms Scientific.Algebra.FiniteSaturation.Trace.length_mul_le_defect
#print axioms Scientific.Algebra.FiniteSaturation.buildTrace_length_le_defect
#print axioms Scientific.Algebra.FiniteSaturation.buildTrace_length_mul_le_defect
#print axioms Scientific.Algebra.FiniteSaturation.terminal_of_no_represented_step
