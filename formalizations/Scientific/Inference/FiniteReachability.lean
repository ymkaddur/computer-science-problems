import Init

/-!
# Terminal communicating classes of a finite directed support graph

An explicit list covering the vertices suffices to find a terminal class
reachable from any starting vertex. No matrix, probability, or topology
import is needed. The scan is a proof of finite graph decomposition, not
a complexity claim about computing the reachability relation.

The terminal predicate means that every reachable vertex can return to
the current vertex. It is constant on communicating classes, and a
terminal class cannot have an outgoing edge to another class. A
nonterminal vertex has a path wholly in the nonterminal part ending at
an edge into a terminal class.
-/

namespace Scientific.Inference.FiniteReachability

universe u
variable {V : Type u}

/-- Reflexive transitive reachability by finite directed paths. -/
inductive Path (edge : V → V → Prop) : V → V → Prop
  | refl (a : V) : Path edge a a
  | cons {a b c : V} : edge a b → Path edge b c → Path edge a c

theorem Path.trans {edge : V → V → Prop} {a b c : V}
    (h₁ : Path edge a b) (h₂ : Path edge b c) : Path edge a c := by
  induction h₁ with
  | refl a => exact h₂
  | cons hab _ ih => exact Path.cons hab (ih h₂)

theorem Path.single {edge : V → V → Prop} {a b : V}
    (h : edge a b) : Path edge a b :=
  Path.cons h (Path.refl b)

theorem Path.map {edge other : V → V → Prop}
    (h : ∀ a b, edge a b → other a b) {a b : V}
    (p : Path edge a b) : Path other a b := by
  induction p with
  | refl a => exact Path.refl a
  | cons hab _ ih => exact Path.cons (h _ _ hab) ih

theorem path_iff_of_edge_iff {edge other : V → V → Prop}
    (h : ∀ a b, edge a b ↔ other a b) (a b : V) :
    Path edge a b ↔ Path other a b :=
  ⟨Path.map (fun x y => (h x y).mp),
   Path.map (fun x y => (h x y).mpr)⟩

def Communicates (edge : V → V → Prop) (a b : V) : Prop :=
  Path edge a b ∧ Path edge b a

theorem communicates_refl (edge : V → V → Prop) (a : V) :
    Communicates edge a a := ⟨Path.refl a, Path.refl a⟩

theorem communicates_symm {edge : V → V → Prop} {a b : V}
    (h : Communicates edge a b) : Communicates edge b a :=
  ⟨h.2, h.1⟩

theorem communicates_trans {edge : V → V → Prop} {a b c : V}
    (h₁ : Communicates edge a b) (h₂ : Communicates edge b c) :
    Communicates edge a c :=
  ⟨h₁.1.trans h₂.1, h₂.2.trans h₁.2⟩

/-- A vertex lies in a sink strongly connected component exactly when
all vertices reachable from it can return to it. -/
def Terminal (edge : V → V → Prop) (a : V) : Prop :=
  ∀ b, Path edge a b → Path edge b a

theorem terminal_reachable {edge : V → V → Prop} {a b : V}
    (ha : Terminal edge a) (hab : Path edge a b) :
    Communicates edge a b ∧ Terminal edge b := by
  have hba := ha b hab
  refine ⟨⟨hab, hba⟩, ?_⟩
  intro c hbc
  exact (ha c (hab.trans hbc)).trans hab

theorem terminal_iff_of_communicates {edge : V → V → Prop} {a b : V}
    (h : Communicates edge a b) : Terminal edge a ↔ Terminal edge b :=
  ⟨fun ha => (terminal_reachable ha h.1).2,
   fun hb => (terminal_reachable hb h.2).2⟩

theorem terminal_edge_closed {edge : V → V → Prop} {a b : V}
    (ha : Terminal edge a) (hab : edge a b) :
    Communicates edge a b ∧ Terminal edge b :=
  terminal_reachable ha (Path.single hab)

/-- Starting from a vertex, examine the supplied list. If the current
vertex reaches the next entry, continue from that entry. At the end,
every listed vertex reachable from the selected vertex can return.
The proof uses only transitivity and the covering list. -/
theorem reaches_list_terminal (edge : V → V → Prop) (xs : List V)
    (start : V) :
    ∃ a, Path edge start a ∧
      ∀ b, b ∈ xs → Path edge a b → Path edge b a := by
  induction xs generalizing start with
  | nil =>
    exact ⟨start, Path.refl start, fun _ h _ => False.elim (List.not_mem_nil h)⟩
  | cons x xs ih =>
    classical
    by_cases h : Path edge start x
    · obtain ⟨a, hxa, hrest⟩ := ih x
      refine ⟨a, h.trans hxa, ?_⟩
      intro b hb hab
      rcases List.mem_cons.mp hb with rfl | hb
      · exact hxa
      · exact hrest b hb hab
    · obtain ⟨a, hsa, hrest⟩ := ih start
      refine ⟨a, hsa, ?_⟩
      intro b hb hab
      rcases List.mem_cons.mp hb with rfl | hb
      · exact False.elim (h (hsa.trans hab))
      · exact hrest b hb hab

/-- Every vertex reaches a terminal communicating class in a finite
graph, including graphs with isolated vertices or self-loops. -/
theorem reaches_terminal (edge : V → V → Prop) (vertices : List V)
    (cover : ∀ v, v ∈ vertices) (start : V) :
    ∃ a, Path edge start a ∧ Terminal edge a := by
  obtain ⟨a, hsa, hclose⟩ := reaches_list_terminal edge vertices start
  exact ⟨a, hsa, fun b hab => hclose b (cover b) hab⟩

def transientEdge (edge : V → V → Prop) (a b : V) : Prop :=
  edge a b ∧ ¬ Terminal edge a ∧ ¬ Terminal edge b

/-- Extract the first edge into a terminal class. The preceding path
is contained wholly in the nonterminal subgraph. -/
theorem exit_along_path {edge : V → V → Prop} {a b : V}
    (h : Path edge a b) (ha : ¬ Terminal edge a)
    (hb : Terminal edge b) :
    ∃ x y, Path (transientEdge edge) a x ∧
      ¬ Terminal edge x ∧ edge x y ∧ Terminal edge y := by
  induction h with
  | refl a => exact False.elim (ha hb)
  | @cons a v b hav _ ih =>
    classical
    by_cases hv : Terminal edge v
    · exact ⟨a, v, Path.refl a, ha, hav, hv⟩
    · obtain ⟨x, y, hpath, hx, hxy, hy⟩ := ih hv hb
      exact ⟨x, y, Path.cons ⟨hav, ha, hv⟩ hpath, hx, hxy, hy⟩

/-- The exact graph hypothesis consumed by a transient occupation
certificate: every nonterminal state has a nonterminal path to a
positive exit into a closed class. -/
theorem transient_path_to_exit (edge : V → V → Prop) (vertices : List V)
    (cover : ∀ v, v ∈ vertices) (a : V) (ha : ¬ Terminal edge a) :
    ∃ x y, Path (transientEdge edge) a x ∧
      ¬ Terminal edge x ∧ edge x y ∧ Terminal edge y := by
  obtain ⟨b, hab, hb⟩ := reaches_terminal edge vertices cover a
  exact exit_along_path hab ha hb

/-- Every path starting in an edge-closed carrier is an actual path
on the subtype of that carrier. -/
theorem Path.restrict {edge : V → V → Prop} {carrier : V → Prop}
    {a b : V} (p : Path edge a b)
    (closed : ∀ x y, carrier x → edge x y → carrier y) :
    ∀ ha : carrier a, ∃ hb : carrier b,
      Path (fun x y : Subtype carrier => edge x.val y.val)
        ⟨a, ha⟩ ⟨b, hb⟩ := by
  induction p with
  | refl a =>
    intro ha
    refine ⟨ha, ?_⟩
    exact Path.refl (⟨a, ha⟩ : Subtype carrier)
  | @cons a v b hav _ ih =>
    intro ha
    obtain ⟨hb, hp⟩ := ih (closed a v ha hav)
    exact ⟨hb, Path.cons hav hp⟩

/-- The support relation restricted to a terminal communicating
class is strongly connected. This is a path on the class subtype,
not merely a path in the full ambient graph. -/
theorem terminal_class_internal_paths {edge : V → V → Prop} {a : V}
    (ha : Terminal edge a)
    (b c : {x // Communicates edge a x}) :
    Path (fun x y : {x // Communicates edge a x} => edge x.val y.val) b c := by
  have hp := b.property.2.trans c.property.1
  have hclosed : ∀ x y, Communicates edge a x → edge x y →
      Communicates edge a y := by
    intro x y hx hxy
    exact (terminal_reachable ha (hx.1.trans (Path.single hxy))).1
  obtain ⟨hc, hsub⟩ := hp.restrict hclosed b.property
  exact hsub

/-- The transient path-to-exit statement on the actual transient
subtype, ending with an edge into the terminal subtype. -/
theorem transient_subtype_exit (edge : V → V → Prop) (vertices : List V)
    (cover : ∀ v, v ∈ vertices) (a : {v // ¬ Terminal edge v}) :
    ∃ (x : {v // ¬ Terminal edge v}) (y : {v // Terminal edge v}),
      Path (fun i j : {v // ¬ Terminal edge v} => edge i.val j.val) a x ∧
      edge x.val y.val := by
  obtain ⟨x, y, hpath, hx, hxy, hy⟩ :=
    transient_path_to_exit edge vertices cover a.val a.property
  have hclosed : ∀ i j, (¬ Terminal edge i) → transientEdge edge i j →
      ¬ Terminal edge j := by
    intro i j _ h
    exact h.2.2
  obtain ⟨hx', hp⟩ := hpath.restrict hclosed a.property
  refine ⟨⟨x, hx'⟩, ⟨y, hy⟩, ?_, hxy⟩
  exact hp.map (fun _ _ h => h.1)

/-! ## Simple paths and quantitative propagation

The existing reachability relation does not retain a path length. For
quantitative occupation certificates, retain a list of the visited
vertices, excluding the starting vertex. Erasing loops gives a witness
whose length is strictly smaller than the size of any covering list.
The numerical residual inequality is a separate scalar instantiation.
-/

inductive ListedPath (edge : V → V → Prop) : V → List V → V → Prop
  | refl (a : V) : ListedPath edge a [] a
  | cons {a b c : V} {xs : List V} :
      edge a b → ListedPath edge b xs c → ListedPath edge a (b :: xs) c

theorem ListedPath.toPath {edge : V → V → Prop} {a b : V} {xs : List V}
    (p : ListedPath edge a xs b) : Path edge a b := by
  induction p with
  | refl a => exact Path.refl a
  | cons h _ ih => exact Path.cons h ih

/-- Every encountered vertex has a suffix of the given walk. The suffix
also retains the no-repetition property when the given walk is simple. -/
theorem ListedPath.simpleSuffix {edge : V → V → Prop} {a b : V} {xs : List V}
    (p : ListedPath edge a xs b) (hs : List.Nodup (a :: xs))
    (v : V) (hv : v ∈ a :: xs) :
    ∃ ys, ListedPath edge v ys b ∧ List.Nodup (v :: ys) := by
  induction p with
  | refl a =>
    have he : v = a := by simpa using hv
    subst v
    exact ⟨[], ListedPath.refl a, hs⟩
  | @cons a c b xs hac hcb ih =>
    rcases List.mem_cons.mp hv with he | hv
    · subst v
      exact ⟨c :: xs, ListedPath.cons hac hcb, hs⟩
    · exact ih (List.nodup_cons.mp hs).2 hv

/-- Loop erasure on a finite path, without choosing a shortest path
by an external optimization theorem. -/
theorem Path.exists_simple_list {edge : V → V → Prop} {a b : V}
    (p : Path edge a b) :
    ∃ xs, ListedPath edge a xs b ∧ List.Nodup (a :: xs) := by
  induction p with
  | refl a => exact ⟨[], ListedPath.refl a, by simp⟩
  | @cons a c b hac _ ih =>
    obtain ⟨xs, hp, hn⟩ := ih
    classical
    by_cases ha : a ∈ c :: xs
    · exact hp.simpleSuffix hn a ha
    · exact ⟨c :: xs, ListedPath.cons hac hp, List.nodup_cons.mpr ⟨ha, hn⟩⟩

/-- Actual witness path of length at most card(vertices)-1. Duplicates
in the supplied covering list are harmless; use a nodup enumeration for
the cardinality bound. -/
theorem Path.exists_bounded_list {edge : V → V → Prop} {a b : V}
    (p : Path edge a b) (vertices : List V) (cover : ∀ v, v ∈ vertices) :
    ∃ xs, ListedPath edge a xs b ∧ xs.length < vertices.length := by
  obtain ⟨xs, hp, hn⟩ := p.exists_simple_list
  classical
  have hl := hn.length_le_of_subset (fun v _ => cover v)
  exact ⟨xs, hp, by simpa [List.length_cons, Nat.lt_iff_add_one_le] using hl⟩

section Propagation

variable {K : Type v} [LE K]

/-- Iterate an abstract scalar bound transformer. In the stationary
residual application the transformer is t ↦ (t+η)/γ, with γ>0. -/
def propagate (step : K → K) : Nat → K → K
  | 0, x => x
  | n + 1, x => step (propagate step n x)

theorem propagate_mono_length (step : K → K)
    (hle : ∀ x : K, x ≤ x)
    (htrans : ∀ {x y z : K}, x ≤ y → y ≤ z → x ≤ z)
    (x : K)
    (hinc : ∀ k, propagate step k x ≤ propagate step (k + 1) x)
    {n m : Nat} (h : n ≤ m) :
    propagate step n x ≤ propagate step m x := by
  induction h with
  | refl => exact hle _
  | step h ih => exact htrans ih (hinc _)

/-- Propagate a local inequality backwards along an actual walk.
This proof requires only the displayed order and monotonicity laws,
so no real-analysis import or duplicated ordered-field library is needed. -/
theorem ListedPath.propagate_bound {edge : V → V → Prop}
    (f : V → K) (step : K → K)
    (htrans : ∀ {x y z : K}, x ≤ y → y ≤ z → x ≤ z)
    (hmono : ∀ {x y : K}, x ≤ y → step x ≤ step y)
    (hlocal : ∀ a b, edge a b → f a ≤ step (f b))
    {a b : V} {xs : List V} (p : ListedPath edge a xs b) (bound : K)
    (hb : f b ≤ bound) :
    f a ≤ propagate step xs.length bound := by
  induction p with
  | refl a => exact hb
  | cons h _ ih =>
    exact htrans (hlocal _ _ h) (hmono (ih hb))

/-- A fixed reachable target yields a common finite-horizon residual
bound at every source. This includes singleton and periodic classes.
For a nonnegative scalar carrier use the monotone expansive map
(t+η)/γ with 0<γ≤1; no stationarity or spectral-gap assumption is hidden
inside this path theorem. -/
theorem uniform_propagation_to_target (edge : V → V → Prop)
    (vertices : List V) (cover : ∀ v, v ∈ vertices)
    (target : V) (reach : ∀ a, Path edge a target)
    (f : V → K) (step : K → K)
    (hle : ∀ x : K, x ≤ x)
    (htrans : ∀ {x y z : K}, x ≤ y → y ≤ z → x ≤ z)
    (hmono : ∀ {x y : K}, x ≤ y → step x ≤ step y)
    (hlocal : ∀ a b, edge a b → f a ≤ step (f b))
    (bound : K) (hb : f target ≤ bound) :
    (∀ k, propagate step k bound ≤ propagate step (k + 1) bound) →
    ∀ a, f a ≤ propagate step (vertices.length - 1) bound := by
  intro hinc a
  obtain ⟨xs, hp, hn⟩ := (reach a).exists_bounded_list vertices cover
  have hl : xs.length ≤ vertices.length - 1 := by omega
  exact htrans (hp.propagate_bound f step htrans hmono hlocal bound hb)
    (propagate_mono_length step hle htrans bound hinc hl)

end Propagation

end Scientific.Inference.FiniteReachability

#print axioms Scientific.Inference.FiniteReachability.path_iff_of_edge_iff
#print axioms Scientific.Inference.FiniteReachability.terminal_edge_closed
#print axioms Scientific.Inference.FiniteReachability.reaches_terminal
#print axioms Scientific.Inference.FiniteReachability.transient_path_to_exit
#print axioms Scientific.Inference.FiniteReachability.terminal_class_internal_paths
#print axioms Scientific.Inference.FiniteReachability.transient_subtype_exit
#print axioms Scientific.Inference.FiniteReachability.Path.exists_bounded_list
#print axioms Scientific.Inference.FiniteReachability.ListedPath.propagate_bound
#print axioms Scientific.Inference.FiniteReachability.uniform_propagation_to_target
