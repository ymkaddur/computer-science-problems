import Init

/-!
# Exact path laws of binary selector grafts

A uniform leaf of a full binary tree of fixed height represents one
equally probable history. Path laws are represented by lists of paths,
up to permutation, so multiplicities (including repeated equal suffix
labels) are retained. The prefix ends immediately before the grafted
suffix root: its boundary value occurs exactly once.

The theorem separates two obligations in prediction-process rank lifts:
first prove the lower-rank label is constant at each prefix level;
then the complete next-rank path law depends only on the multiset
of selector leaves and the suffix family. No probabilistic independence
of the successive rank labels is assumed.
-/

namespace Scientific.Inference.FiniteSelectorLaw

universe u v w

inductive Tree (A : Type u) : Nat → Type u where
  | leaf : A → Tree A 0
  | node {n : Nat} : Tree A n → Tree A n → Tree A (n + 1)

def leaves {A : Type u} : {n : Nat} → Tree A n → List A
  | _, .leaf a => [a]
  | _, .node l r => leaves l ++ leaves r

def constant {A : Type u} (a : A) : (n : Nat) → Tree A n
  | 0 => .leaf a
  | n + 1 => .node (constant a n) (constant a n)

def graft {A : Type u} {B : Type v} {m : Nat}
    (suffix : A → Tree B m) : {n : Nat} → Tree A n → Tree B (m + n)
  | _, .leaf a => suffix a
  | _, .node l r => .node (graft suffix l) (graft suffix r)

/-- Every list entry is one entire root-to-leaf path, including the
root and the leaf. The node label may depend on the whole residual tree. -/
def pathLaw {B : Type v} {L : Type w}
    (label : {h : Nat} → Tree B h → L) :
    {n : Nat} → Tree B n → List (List L)
  | _, .leaf b => [[label (.leaf b)]]
  | _, .node l r =>
    (pathLaw label l ++ pathLaw label r).map (fun p => label (.node l r) :: p)

/-- Labels of the prefix levels, excluding the suffix boundary. -/
def prefixLabels {L : Type w} (level : Nat → L) : Nat → List L
  | 0 => []
  | n + 1 => level n :: prefixLabels level n

def graftedPaths {A : Type u} {L : Type w}
    (level : Nat → L) (suffixPaths : A → List (List L)) :
    {n : Nat} → Tree A n → List (List L)
  | _, .leaf a => suffixPaths a
  | _, .node (n := n) l r =>
    (graftedPaths level suffixPaths l ++ graftedPaths level suffixPaths r).map
      (fun p => level n :: p)

/-- The finite, multiplicity-preserving path-law decomposition.
The common prefix is deterministic at each depth. -/
theorem graftedPaths_eq {A : Type u} {L : Type w}
    (level : Nat → L) (suffixPaths : A → List (List L))
    {n : Nat} (t : Tree A n) :
    graftedPaths level suffixPaths t =
      ((leaves t).flatMap suffixPaths).map (fun p => prefixLabels level n ++ p) := by
  induction t with
  | leaf a => simp [graftedPaths, leaves, prefixLabels]
  | @node n l r ihl ihr =>
    simp only [graftedPaths, leaves, prefixLabels, ihl, ihr, List.flatMap_append,
      List.map_append, List.map_map, List.cons_append, Function.comp_def]

/-- A proof of level constancy turns an actual grafted tree's path law
into the common-prefix expansion. -/
theorem pathLaw_graft_eq {A : Type u} {B : Type v} {L : Type w}
    {m : Nat} (suffix : A → Tree B m)
    (label : {h : Nat} → Tree B h → L) (level : Nat → L)
    (hlevel : ∀ n (l r : Tree A n),
      label (graft suffix (.node l r)) = level n)
    {n : Nat} (t : Tree A n) :
    pathLaw label (graft suffix t) =
      graftedPaths level (fun a => pathLaw label (suffix a)) t := by
  induction t with
  | leaf a => rfl
  | @node n l r ihl ihr =>
    simp only [graft, pathLaw, graftedPaths, ihl, ihr]
    have he := hlevel n l r
    change label (.node (graft suffix l) (graft suffix r)) = level n at he
    rw [he]

/-- Equal selector leaf multisets imply equal complete path laws
for all suffix families, once the lower-rank prefix labels are fixed. -/
theorem graftedPaths_perm_of_leaves_perm {A : Type u} {L : Type w}
    (level : Nat → L) (suffixPaths : A → List (List L))
    {n : Nat} {t s : Tree A n} (h : List.Perm (leaves t) (leaves s)) :
    List.Perm (graftedPaths level suffixPaths t) (graftedPaths level suffixPaths s) := by
  rw [graftedPaths_eq, graftedPaths_eq]
  exact (h.flatMap_right suffixPaths).map (fun p => prefixLabels level n ++ p)

theorem pathLaw_graft_perm_of_leaves_perm
    {A : Type u} {B : Type v} {L : Type w} {m n : Nat}
    (suffix : A → Tree B m)
    (label : {h : Nat} → Tree B h → L) (level : Nat → L)
    (hlevel : ∀ n (l r : Tree A n),
      label (graft suffix (.node l r)) = level n)
    {t s : Tree A n} (h : List.Perm (leaves t) (leaves s)) :
    List.Perm (pathLaw label (graft suffix t)) (pathLaw label (graft suffix s)) := by
  rw [pathLaw_graft_eq suffix label level hlevel,
    pathLaw_graft_eq suffix label level hlevel]
  exact graftedPaths_perm_of_leaves_perm level _ h

/-- When every suffix already has the same path law, the actual
selector leaf labels can be discarded at this rank. This is the
inductive common-rank step, given constancy at the preceding rank. -/
theorem graftedPaths_perm_constant {A : Type u} {L : Type w}
    (level : Nat → L) (suffixPaths : A → List (List L)) (a₀ : A)
    (h : ∀ a, List.Perm (suffixPaths a) (suffixPaths a₀))
    {n : Nat} (t : Tree A n) :
    List.Perm (graftedPaths level suffixPaths t)
      (graftedPaths level suffixPaths (constant a₀ n)) := by
  induction t with
  | leaf a => exact h a
  | @node n l r ihl ihr =>
    simp only [constant, graftedPaths]
    exact (ihl.append ihr).map (fun p => level n :: p)

/-! ## Recursive rank, with the redundant root label made explicit -/

def permSetoid (A : Type w) : Setoid (List A) where
  r := List.Perm
  iseqv := ⟨List.Perm.refl, fun h => h.symm, fun h₁ h₂ => h₁.trans h₂⟩

abbrev Law (A : Type w) := Quotient (permSetoid A)

def lawOf {A : Type w} (xs : List A) : Law A :=
  Quotient.mk (permSetoid A) xs

theorem lawOf_eq_iff {A : Type w} (xs ys : List A) :
    lawOf xs = lawOf ys ↔ List.Perm xs ys :=
  ⟨fun h => Quotient.exact h, fun h => Quotient.sound h⟩

def trueCount : {n : Nat} → Tree Bool n → Nat
  | _, .leaf true => 1
  | _, .leaf false => 0
  | _, .node l r => trueCount l + trueCount r

theorem leaves_length {A : Type u} {n : Nat} (t : Tree A n) :
    (leaves t).length = 2 ^ n := by
  induction t with
  | leaf a => rfl
  | @node n l r ihl ihr =>
    simp only [leaves, List.length_append, ihl, ihr, Nat.pow_succ, Nat.mul_two]

theorem pathLaw_length {B : Type v} {L : Type w}
    (label : {h : Nat} → Tree B h → L)
    {n : Nat} (t : Tree B n) :
    (pathLaw label t).length = 2 ^ n := by
  induction t with
  | leaf b => rfl
  | @node n l r ihl ihr =>
    simp only [pathLaw, List.length_map, List.length_append, ihl, ihr,
      Nat.pow_succ, Nat.mul_two]

/-- Rank zero encodes the conditional mean by its exact numerator
and dyadic denominator exponent. At each higher rank we retain the
lower-rank root label together with the path law. The root label is
redundant since every path begins at the root; retaining it explicitly
makes the refinement projection definitional. -/
def RankValue : Nat → Type
  | 0 => Nat × Nat
  | k + 1 => RankValue k × Law (List (RankValue k))

def rank : (k : Nat) → {n : Nat} → Tree Bool n → RankValue k
  | 0, n, t => (n, trueCount t)
  | k + 1, _, t =>
    (rank k t, lawOf (pathLaw (fun {_} s => rank k s) t))

theorem rank_succ_refines {n k : Nat} {t s : Tree Bool n}
    (h : rank (k + 1) t = rank (k + 1) s) :
    rank k t = rank k s :=
  congrArg Prod.fst h

/-- If every possible suffix has the same rank k, any selector
of a specified depth has the same rank k as the constant selector.
The level-constancy premise is proved by induction on the actual
recursive rank, not assumed for a supplied arbitrary label. -/
theorem rank_graft_common {A : Type u} {m : Nat}
    (suffix : A → Tree Bool m) (a₀ : A) (k : Nat)
    (h : ∀ a, rank k (suffix a) = rank k (suffix a₀)) :
    ∀ n (t : Tree A n),
      rank k (graft suffix t) =
        rank k (graft suffix (constant a₀ n)) := by
  induction k with
  | zero =>
    intro n t
    induction t with
    | leaf a => exact h a
    | @node n l r ihl ihr =>
      have h₁ : trueCount (graft suffix l) =
          trueCount (graft suffix (constant a₀ n)) :=
        congrArg Prod.snd ihl
      have h₂ : trueCount (graft suffix r) =
          trueCount (graft suffix (constant a₀ n)) :=
        congrArg Prod.snd ihr
      simp only [rank, graft, constant, trueCount, h₁, h₂]
      rfl
  | succ k ih =>
    have hlow : ∀ a, rank k (suffix a) = rank k (suffix a₀) :=
      fun a => rank_succ_refines (h a)
    let label : {j : Nat} → Tree Bool j → RankValue k :=
      fun {_} s => rank k s
    let level : Nat → RankValue k :=
      fun n => rank k (graft suffix (constant a₀ (n + 1)))
    have hlevel : ∀ n (l r : Tree A n),
        label (graft suffix (.node l r)) = level n :=
      fun n l r => ih hlow (n + 1) (.node l r)
    have hpath : ∀ a, List.Perm (pathLaw label (suffix a))
        (pathLaw label (suffix a₀)) := by
      intro a
      apply (lawOf_eq_iff _ _).mp
      exact congrArg Prod.snd (h a)
    intro n t
    change (rank k (graft suffix t), lawOf (pathLaw label (graft suffix t))) =
      (rank k (graft suffix (constant a₀ n)),
        lawOf (pathLaw label (graft suffix (constant a₀ n))))
    apply Prod.ext
    · exact ih hlow n t
    · apply (lawOf_eq_iff _ _).mpr
      rw [pathLaw_graft_eq suffix label level hlevel,
        pathLaw_graft_eq suffix label level hlevel]
      exact graftedPaths_perm_constant level _ a₀ hpath t

/-- The complete rank-lifting theorem for finite selectors.
All suffixes share rank k. Two selectors of the same depth with
equal multisets of leaf labels therefore have equal rank k+1
after grafting the same suffix family. -/
theorem rank_graft_succ_of_leaves_perm {A : Type u} {m n : Nat}
    (suffix : A → Tree Bool m) (a₀ : A) (k : Nat)
    (h : ∀ a, rank k (suffix a) = rank k (suffix a₀))
    {t s : Tree A n} (hperm : List.Perm (leaves t) (leaves s)) :
    rank (k + 1) (graft suffix t) = rank (k + 1) (graft suffix s) := by
  let label : {j : Nat} → Tree Bool j → RankValue k :=
    fun {_} v => rank k v
  let level : Nat → RankValue k :=
    fun d => rank k (graft suffix (constant a₀ (d + 1)))
  have hlevel : ∀ d (l r : Tree A d),
      label (graft suffix (.node l r)) = level d :=
    fun d l r => rank_graft_common suffix a₀ k h (d + 1) (.node l r)
  change (rank k (graft suffix t), lawOf (pathLaw label (graft suffix t))) =
    (rank k (graft suffix s), lawOf (pathLaw label (graft suffix s)))
  apply Prod.ext
  · exact (rank_graft_common suffix a₀ k h n t).trans
      (rank_graft_common suffix a₀ k h n s).symm
  · apply (lawOf_eq_iff _ _).mpr
    exact pathLaw_graft_perm_of_leaves_perm suffix label level hlevel hperm

end Scientific.Inference.FiniteSelectorLaw

#print axioms Scientific.Inference.FiniteSelectorLaw.graftedPaths_eq
#print axioms Scientific.Inference.FiniteSelectorLaw.pathLaw_graft_eq
#print axioms Scientific.Inference.FiniteSelectorLaw.pathLaw_graft_perm_of_leaves_perm
#print axioms Scientific.Inference.FiniteSelectorLaw.graftedPaths_perm_constant
#print axioms Scientific.Inference.FiniteSelectorLaw.leaves_length
#print axioms Scientific.Inference.FiniteSelectorLaw.pathLaw_length
#print axioms Scientific.Inference.FiniteSelectorLaw.rank_succ_refines
#print axioms Scientific.Inference.FiniteSelectorLaw.rank_graft_common
#print axioms Scientific.Inference.FiniteSelectorLaw.rank_graft_succ_of_leaves_perm
