import Init

/-!
# Init-only finite enumerations and explicit Fin encodings

`FiniteEnum` is a small alternative to Mathlib's `Fintype` interface.  It
stores a finite list covering every element, without importing Mathlib's
Finset/Fintype hierarchy.  The `encode`/`decode` maps give an explicit
injection into `Fin (elements.length)` and a left inverse.  This is enough to
compile a concrete state type into a BOS `Fin S` machine while allowing
unreachable duplicate enumeration slots, if any, to remain as extra states.
-/

namespace Scientific.Inference

class FiniteEnum (α : Type) where
  elements : List α
  complete : ∀ x : α, x ∈ elements

def finiteEnumCard (α : Type) [FiniteEnum α] : Nat :=
  (FiniteEnum.elements (α := α)).length

def listGetNat : List α → Nat → Option α
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, i + 1 => listGetNat xs i

def listIndex [DecidableEq α] (x : α) : List α → Nat
  | [] => 0
  | a :: xs => if a = x then 0 else listIndex x xs + 1

theorem listIndex_lt_length [DecidableEq α] (xs : List α) (x : α)
    (hx : x ∈ xs) : listIndex x xs < xs.length := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
      simp only [List.mem_cons] at hx
      by_cases h : a = x
      · simp [listIndex, h]
      · have htail : x ∈ xs := by
          rcases hx with hEq | hmem
          · exact False.elim (h hEq.symm)
          · exact hmem
        simp [listIndex, h]
        have hlt := ih htail
        omega

theorem listGetNat_index [DecidableEq α] (xs : List α) (x : α)
    (hx : x ∈ xs) :
    listGetNat xs (listIndex x xs) = some x := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
      simp only [List.mem_cons] at hx
      by_cases h : a = x
      · simp [listIndex, listGetNat, h]
      · have htail : x ∈ xs := by
          rcases hx with hEq | hmem
          · exact False.elim (h hEq.symm)
          · exact hmem
        have hidx : listIndex x (a :: xs) = listIndex x xs + 1 := by
          simp [listIndex, h]
        rw [hidx]
        simpa only [listGetNat] using ih htail

noncomputable def finiteEnumEncode [FiniteEnum α] (x : α) :
    Fin (finiteEnumCard α) := by
  classical
  refine ⟨listIndex x (FiniteEnum.elements (α := α)), ?_⟩
  exact listIndex_lt_length _ _ (FiniteEnum.complete x)

def finiteEnumDecode [FiniteEnum α] (fallback : α)
    (i : Fin (finiteEnumCard α)) : α :=
  (listGetNat (FiniteEnum.elements (α := α)) i.val).getD fallback

theorem finiteEnumDecode_encode [FiniteEnum α] (fallback : α) (x : α) :
    finiteEnumDecode fallback (finiteEnumEncode x) = x := by
  classical
  unfold finiteEnumDecode finiteEnumEncode
  rw [listGetNat_index _ _ (FiniteEnum.complete x)]
  rfl

noncomputable def finiteEnumLift [FiniteEnum α] (fallback : α)
    (step : α → ι → α) (state : Fin (finiteEnumCard α)) (input : ι) :
    Fin (finiteEnumCard α) :=
  finiteEnumEncode (step (finiteEnumDecode fallback state) input)

theorem finiteEnumLift_simulation [FiniteEnum α] (fallback : α)
    (step : α → ι → α) (state : α) (input : ι) :
    finiteEnumLift fallback step (finiteEnumEncode state) input =
      finiteEnumEncode (step state input) := by
  simp [finiteEnumLift, finiteEnumDecode_encode]

def finEnumElements : (n : Nat) → List (Fin n)
  | 0 => []
  | n + 1 => (finEnumElements n).map Fin.castSucc ++ [Fin.last n]

instance finiteEnumFin (n : Nat) : FiniteEnum (Fin n) where
  elements := finEnumElements n
  complete := by
    induction n with
    | zero => intro x; exact Fin.elim0 x
    | succ n ih =>
        intro x
        by_cases h : x.val = n
        · have hx : x = Fin.last n := Fin.ext h
          simp [finEnumElements, hx]
        · have hlt : x.val < n := by omega
          let y : Fin n := ⟨x.val, hlt⟩
          have hy : y ∈ finEnumElements n := ih y
          apply List.mem_append.mpr
          left
          apply List.mem_map.mpr
          exact ⟨y, hy, by apply Fin.ext; rfl⟩

theorem finEnumElements_length (n : Nat) :
    (finEnumElements n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [finEnumElements, ih]

instance finiteEnumUnit : FiniteEnum Unit where
  elements := [()]
  complete := by intro x; cases x; simp

instance finiteEnumBool : FiniteEnum Bool where
  elements := [false, true]
  complete := by intro x; cases x <;> simp

instance finiteEnumSum (α β : Type) [FiniteEnum α] [FiniteEnum β] :
    FiniteEnum (α ⊕ β) where
  elements :=
    (FiniteEnum.elements (α := α)).map Sum.inl ++
      (FiniteEnum.elements (α := β)).map Sum.inr
  complete := by
    intro x
    cases x with
    | inl a =>
        apply List.mem_append.mpr
        left
        exact List.mem_map.mpr ⟨a, FiniteEnum.complete a, rfl⟩
    | inr b =>
        apply List.mem_append.mpr
        right
        exact List.mem_map.mpr ⟨b, FiniteEnum.complete b, rfl⟩

instance finiteEnumProd (α β : Type) [FiniteEnum α] [FiniteEnum β] :
    FiniteEnum (α × β) where
  elements := (FiniteEnum.elements (α := α)).flatMap fun a =>
    (FiniteEnum.elements (α := β)).map fun b => (a, b)
  complete := by
    intro x
    rcases x with ⟨a, b⟩
    apply List.mem_flatMap.mpr
    refine ⟨a, FiniteEnum.complete a, ?_⟩
    exact List.mem_map.mpr ⟨b, FiniteEnum.complete b, rfl⟩

instance finiteEnumSigma (α : Type) (β : α → Type) [FiniteEnum α]
    [∀ a, FiniteEnum (β a)] : FiniteEnum (Sigma β) where
  elements := (FiniteEnum.elements (α := α)).flatMap fun a =>
    (FiniteEnum.elements (α := β a)).map fun b => ⟨a, b⟩
  complete := by
    intro x
    rcases x with ⟨a, b⟩
    apply List.mem_flatMap.mpr
    refine ⟨a, FiniteEnum.complete a, ?_⟩
    exact List.mem_map.mpr ⟨b, FiniteEnum.complete b, rfl⟩

theorem list_length_flatMap_eq_sum {α β : Type} (xs : List α)
    (f : α → List β) :
    (xs.flatMap f).length = (xs.map fun a => (f a).length).sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [ih]

theorem list_sum_map_const {α : Type} (xs : List α) (c : Nat) :
    (xs.map fun _ => c).sum = xs.length * c := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
      rw [Nat.add_mul, Nat.one_mul]
      omega

theorem finiteEnumCard_fin (n : Nat) : finiteEnumCard (Fin n) = n := by
  simp [finiteEnumCard, finiteEnumFin, finEnumElements_length]

theorem finiteEnumCard_unit : finiteEnumCard Unit = 1 := by
  rfl

theorem finiteEnumCard_bool : finiteEnumCard Bool = 2 := by
  rfl

theorem finiteEnumCard_sum (α β : Type) [FiniteEnum α] [FiniteEnum β] :
    finiteEnumCard (α ⊕ β) = finiteEnumCard α + finiteEnumCard β := by
  simp [finiteEnumCard, finiteEnumSum]

theorem finiteEnumCard_prod (α β : Type) [FiniteEnum α] [FiniteEnum β] :
    finiteEnumCard (α × β) = finiteEnumCard α * finiteEnumCard β := by
  change ((FiniteEnum.elements (α := α)).flatMap fun a =>
    (FiniteEnum.elements (α := β)).map fun b => (a, b)).length = _
  rw [list_length_flatMap_eq_sum]
  simp [list_sum_map_const]

theorem finiteEnumCard_sigma (α : Type) (β : α → Type)
    [FiniteEnum α] [∀ a, FiniteEnum (β a)] :
    finiteEnumCard (Sigma β) =
      (FiniteEnum.elements (α := α)).map
        (fun a => finiteEnumCard (β a)) |>.sum := by
  change ((FiniteEnum.elements (α := α)).flatMap fun a =>
    (FiniteEnum.elements (α := β a)).map fun b => ⟨a, b⟩).length = _
  rw [list_length_flatMap_eq_sum]
  simp [finiteEnumCard]

end Scientific.Inference

#print axioms Scientific.Inference.finiteEnumDecode_encode
#print axioms Scientific.Inference.finiteEnumLift_simulation
#print axioms Scientific.Inference.finiteEnumCard_fin
#print axioms Scientific.Inference.finiteEnumCard_sum
