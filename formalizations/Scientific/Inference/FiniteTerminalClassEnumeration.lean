import Scientific.Inference.FiniteReachability

/-!
# Finite terminal-class representatives from a covering list

This Init-only construction scans a finite covering list from its right end
and retains a terminal vertex exactly when no retained vertex lies in its
communicating class. The result is a nodup list with exactly one representative
per terminal SCC, discharging the coverage and separation premises otherwise
passed externally to the stationary-row/chart theorem.
-/

namespace Scientific.Inference.FiniteTerminalClassEnumeration

open Scientific.Inference.FiniteReachability

universe u v
variable {V : Type u}

def communicatesWithList (edge : V → V → Prop) (x : V) (ys : List V) : Prop :=
  ∃ y, y ∈ ys ∧ Communicates edge x y

noncomputable def representatives (edge : V → V → Prop) : List V → List V
  | [] => []
  | x :: xs => by
      classical
      exact if h : Terminal edge x ∧
          ¬ communicatesWithList edge x (representatives edge xs)
        then x :: representatives edge xs else representatives edge xs

theorem representatives_nodup (edge : V → V → Prop) :
    ∀ xs, (representatives edge xs).Nodup
  | [] => by simp [representatives]
  | x :: xs => by
      classical
      change (if h : Terminal edge x ∧
          ¬ communicatesWithList edge x (representatives edge xs)
        then x :: representatives edge xs else representatives edge xs).Nodup
      split
      · rename_i h
        apply List.nodup_cons.mpr
        constructor
        · intro hx
          exact h.2 ⟨x, hx, communicates_refl edge x⟩
        · exact representatives_nodup edge xs
      · exact representatives_nodup edge xs

theorem terminal_of_mem_representatives (edge : V → V → Prop) :
    ∀ xs y, y ∈ representatives edge xs → Terminal edge y
  | [], y, hy => by simp [representatives] at hy
  | x :: xs, y, hy => by
      classical
      change y ∈ (if h : Terminal edge x ∧
          ¬ communicatesWithList edge x (representatives edge xs)
        then x :: representatives edge xs else representatives edge xs) at hy
      split at hy
      · rename_i h
        rcases List.mem_cons.mp hy with hxy | hy
        · subst y
          exact h.1
        · exact terminal_of_mem_representatives edge xs y hy
      · exact terminal_of_mem_representatives edge xs y hy

theorem representatives_cover_mem (edge : V → V → Prop) :
    ∀ xs x, x ∈ xs → Terminal edge x →
      ∃ y, y ∈ representatives edge xs ∧ Communicates edge y x
  | [], x, hxmem, hxterm => by
      simp at hxmem
  | a :: xs, x, hxmem, hxterm => by
      classical
      by_cases hxtail : x ∈ xs
      · obtain ⟨y, hy, hcomm⟩ := representatives_cover_mem edge xs x hxtail hxterm
        refine ⟨y, ?_, hcomm⟩
        change y ∈ (if h : Terminal edge a ∧
            ¬ communicatesWithList edge a (representatives edge xs)
          then a :: representatives edge xs else representatives edge xs)
        split
        · exact List.mem_cons_of_mem _ hy
        · exact hy
      · have hxa : x = a := (List.mem_cons.mp hxmem).resolve_right hxtail
        subst x
        by_cases hcomm : communicatesWithList edge a (representatives edge xs)
        · obtain ⟨y, hy, hay⟩ := hcomm
          have hnot : ¬ (Terminal edge a ∧
              ¬ communicatesWithList edge a (representatives edge xs)) := by
            intro hh
            exact hh.2 ⟨y, hy, hay⟩
          refine ⟨y, ?_, communicates_symm hay⟩
          change y ∈ (if h : Terminal edge a ∧
              ¬ communicatesWithList edge a (representatives edge xs)
            then a :: representatives edge xs else representatives edge xs)
          simp [hnot]
          exact hy
        · have hadd : Terminal edge a ∧
              ¬ communicatesWithList edge a (representatives edge xs) := ⟨hxterm, hcomm⟩
          refine ⟨a, ?_, communicates_refl edge a⟩
          change a ∈ (if h : Terminal edge a ∧
              ¬ communicatesWithList edge a (representatives edge xs)
            then a :: representatives edge xs else representatives edge xs)
          simp [hadd]
theorem representatives_pairwise_separated (edge : V → V → Prop) :
    ∀ xs, List.Pairwise
      (fun a b => ¬ Communicates edge a b ∧ ¬ Communicates edge b a)
      (representatives edge xs)
  | [] => by simp [representatives]
  | x :: xs => by
      classical
      change List.Pairwise
        (fun a b => ¬ Communicates edge a b ∧ ¬ Communicates edge b a)
        (if h : Terminal edge x ∧
          ¬ communicatesWithList edge x (representatives edge xs)
          then x :: representatives edge xs else representatives edge xs)
      split
      · rename_i h
        apply List.Pairwise.cons
        · intro y hy
          constructor
          · intro hcomm
            exact h.2 ⟨y, hy, hcomm⟩
          · intro hcomm
            exact h.2 ⟨y, hy, communicates_symm hcomm⟩
        · exact representatives_pairwise_separated edge xs
      · exact representatives_pairwise_separated edge xs

theorem pairwise_rel_of_mem {α : Type v} {R : α → α → Prop}
    (hsymm : ∀ {a b}, R a b → R b a) :
    ∀ {xs : List α}, List.Pairwise R xs →
      ∀ {x y}, x ∈ xs → y ∈ xs → x ≠ y → R x y := by
  intro xs hpair
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hparts := List.pairwise_cons.mp hpair
    intro x y hx hy hxy
    rcases List.mem_cons.mp hx with hxa | hx
    · subst x
      rcases List.mem_cons.mp hy with hay | hy
      · subst y
        exact False.elim (hxy rfl)
      · exact hparts.1 y hy
    · rcases List.mem_cons.mp hy with hay | hy
      · subst y
        exact hsymm (hparts.1 x hx)
      · exact ih hparts.2 hx hy hxy
theorem get_injective_of_nodup {α : Type v} :
    ∀ xs : List α, xs.Nodup →
      Function.Injective (fun i : Fin xs.length => xs.get i)
  | [], hnodup => by
      intro i
      exact Fin.elim0 i
  | a :: xs, hnodup => by
      intro i j hij
      have hparts := List.nodup_cons.mp hnodup
      cases i using Fin.cases with
      | zero =>
        cases j using Fin.cases with
        | zero => rfl
        | succ j =>
          simp at hij
          exact False.elim (hparts.1 (hij.symm ▸ List.get_mem xs j))
      | succ i =>
        cases j using Fin.cases with
        | zero =>
          simp at hij
          exact False.elim (hparts.1 (hij ▸ List.get_mem xs i))
        | succ j =>
          have htail : xs.get i = xs.get j := by simpa using hij
          exact congrArg Fin.succ (get_injective_of_nodup xs hparts.2 htail)

/-- A terminal communicating carrier is closed under every symbol support
edge that is dominated by the positive reference-mixture graph. This is the
pure graph obligation behind restriction of each symbol kernel to a recurrent
class; the numeric domination is proved separately from strict positivity of
reference weights and nonnegative symbol entries. -/
theorem terminal_carrier_closed_under_symbol_edges
    {A : Type v} (mixtureEdge : V → V → Prop)
    (symbolEdge : A → V → V → Prop)
    (hdom : ∀ a i j, symbolEdge a i j → mixtureEdge i j)
    (rep : V) (hterminal : Terminal mixtureEdge rep)
    (a : A) (i : {x // Communicates mixtureEdge rep x}) (j : V)
    (hij : symbolEdge a i.val j) :
    Communicates mixtureEdge rep j := by
  exact (terminal_reachable hterminal
    (i.property.1.trans (Path.single (hdom a i.val j hij)))).1
theorem finite_terminal_representative_index (edge : V → V → Prop)
    (vertices : List V) (cover : ∀ v, v ∈ vertices) :
    ∃ reps : List V, reps.Nodup ∧
      (∀ c : Fin reps.length, Terminal edge (reps.get c)) ∧
      (∀ x, Terminal edge x →
        ∃ c : Fin reps.length, Communicates edge (reps.get c) x) ∧
      (∀ c d : Fin reps.length, c ≠ d →
        ¬ Communicates edge (reps.get c) (reps.get d)) := by
  let reps := representatives edge vertices
  have hnodup : reps.Nodup := representatives_nodup edge vertices
  have hterminal : ∀ c : Fin reps.length, Terminal edge (reps.get c) := by
    intro c
    simpa [reps] using terminal_of_mem_representatives edge vertices (reps.get c) (List.get_mem reps c)
  have hcover : ∀ x, Terminal edge x →
      ∃ c : Fin reps.length, Communicates edge (reps.get c) x := by
    intro x hx
    obtain ⟨y, hy, hcomm⟩ := representatives_cover_mem edge vertices x (cover x) hx
    obtain ⟨c, hcy⟩ := List.mem_iff_get.mp hy
    exact ⟨c, hcy.symm ▸ hcomm⟩
  have hpair : List.Pairwise
      (fun a b => ¬ Communicates edge a b ∧ ¬ Communicates edge b a) reps := by
    simpa [reps] using representatives_pairwise_separated edge vertices
  have hsep : ∀ c d : Fin reps.length, c ≠ d →
      ¬ Communicates edge (reps.get c) (reps.get d) := by
    intro c d hcd hcomm
    have hne : reps.get c ≠ reps.get d := by
      intro heq
      exact hcd (get_injective_of_nodup reps hnodup heq)
    have hrel := pairwise_rel_of_mem
      (fun {a b} h => ⟨h.2, h.1⟩) hpair
      (List.get_mem reps c) (List.get_mem reps d) hne
    exact hrel.1 hcomm
  exact ⟨reps, hnodup, hterminal, hcover, hsep⟩

end Scientific.Inference.FiniteTerminalClassEnumeration

#print axioms Scientific.Inference.FiniteTerminalClassEnumeration.terminal_carrier_closed_under_symbol_edges
#print axioms Scientific.Inference.FiniteTerminalClassEnumeration.finite_terminal_representative_index
