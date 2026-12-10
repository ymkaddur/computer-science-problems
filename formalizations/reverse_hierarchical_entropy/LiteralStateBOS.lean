import Init

/-!
# Literal finite-state coding and BOS-shaped compilation for CSP-0008

This module replaces the failed Mathlib `Fintype.card` and external BOS compiler
dependencies by an Init-only finite list code.  The code allocates an explicit
`Fin S` carrier, proves decode-after-encode, calculates the literal slot count
for triangular counters and heterogeneous layers, and lifts a semantic binary-
randomized transition to a time-homogeneous finite machine.

The private bit is the terminal program coin.  Its probability is supplied as
fixed program data by the caller; the compiler itself is independent of the
unknown input law and of ordinary time.
-/

namespace ReverseHierarchicalEntropy.LiteralStateBOS

/-! ## Explicit finite codes -/

structure FinCode (α : Type) where
  elements : List α
  complete : ∀ x : α, x ∈ elements

def codeCard {α : Type} (code : FinCode α) : Nat :=
  code.elements.length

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

noncomputable def codeEncode {α : Type} (code : FinCode α) (x : α) :
    Fin (codeCard code) := by
  classical
  refine ⟨listIndex x code.elements, ?_⟩
  exact listIndex_lt_length _ _ (code.complete x)

def codeDecode {α : Type} (code : FinCode α) (fallback : α)
    (i : Fin (codeCard code)) : α :=
  (listGetNat code.elements i.val).getD fallback

theorem codeDecode_encode {α : Type} (code : FinCode α)
    (fallback x : α) :
    codeDecode code fallback (codeEncode code x) = x := by
  classical
  unfold codeDecode codeEncode
  rw [listGetNat_index _ _ (code.complete x)]
  rfl

def finElements : (n : Nat) → List (Fin n)
  | 0 => []
  | n + 1 => (finElements n).map Fin.castSucc ++ [Fin.last n]

theorem finElements_complete (n : Nat) (x : Fin n) : x ∈ finElements n := by
  induction n with
  | zero => exact Fin.elim0 x
  | succ n ih =>
      by_cases h : x.val = n
      · have hx : x = Fin.last n := Fin.ext h
        simp [finElements, hx]
      · have hlt : x.val < n := by omega
        let y : Fin n := ⟨x.val, hlt⟩
        have hy : y ∈ finElements n := ih y
        apply List.mem_append.mpr
        left
        apply List.mem_map.mpr
        exact ⟨y, hy, by apply Fin.ext; rfl⟩

theorem finElements_length (n : Nat) : (finElements n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [finElements, ih]

def finCode (n : Nat) : FinCode (Fin n) where
  elements := finElements n
  complete := finElements_complete n

def unitCode : FinCode Unit where
  elements := [()]
  complete := by intro x; cases x; simp

def boolCode : FinCode Bool where
  elements := [false, true]
  complete := by intro x; cases x <;> simp

def sumCode {α β : Type} (left : FinCode α) (right : FinCode β) :
    FinCode (α ⊕ β) where
  elements := left.elements.map Sum.inl ++ right.elements.map Sum.inr
  complete := by
    intro x
    cases x with
    | inl a =>
        apply List.mem_append.mpr
        left
        exact List.mem_map.mpr ⟨a, left.complete a, rfl⟩
    | inr b =>
        apply List.mem_append.mpr
        right
        exact List.mem_map.mpr ⟨b, right.complete b, rfl⟩

def prodCode {α β : Type} (left : FinCode α) (right : FinCode β) :
    FinCode (α × β) where
  elements := left.elements.flatMap fun a =>
    right.elements.map fun b => (a, b)
  complete := by
    intro x
    rcases x with ⟨a, b⟩
    apply List.mem_flatMap.mpr
    refine ⟨a, left.complete a, ?_⟩
    exact List.mem_map.mpr ⟨b, right.complete b, rfl⟩

theorem length_flatMap_product {α β : Type} (xs : List α) (ys : List β) :
    (xs.flatMap fun a => ys.map fun b => (a, b)).length =
      xs.length * ys.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
      simp [ih, Nat.add_mul, Nat.add_comm]

theorem codeCard_fin (n : Nat) : codeCard (finCode n) = n := by
  exact finElements_length n

theorem codeCard_unit : codeCard unitCode = 1 := rfl

theorem codeCard_bool : codeCard boolCode = 2 := rfl

theorem codeCard_sum {α β : Type} (left : FinCode α) (right : FinCode β) :
    codeCard (sumCode left right) = codeCard left + codeCard right := by
  simp [codeCard, sumCode]

theorem codeCard_prod {α β : Type} (left : FinCode α) (right : FinCode β) :
    codeCard (prodCode left right) = codeCard left * codeCard right := by
  unfold codeCard prodCode
  exact length_flatMap_product left.elements right.elements

/-! ## Triangular counters without `Fintype` -/

def TriCounter : Nat → Type
  | 0 => Fin 0
  | m + 1 => TriCounter m ⊕ Fin (m + 1)

def triangularSize : Nat → Nat
  | 0 => 0
  | m + 1 => triangularSize m + (m + 1)

def triCode : (m : Nat) → FinCode (TriCounter m)
  | 0 => finCode 0
  | m + 1 => sumCode (triCode m) (finCode (m + 1))

theorem codeCard_triCode (m : Nat) :
    codeCard (triCode m) = triangularSize m := by
  induction m with
  | zero => rfl
  | succ m ih =>
      change codeCard (sumCode (triCode m) (finCode (m + 1))) =
        triangularSize m + (m + 1)
      rw [codeCard_sum, ih, codeCard_fin]

theorem two_mul_triangularSize (m : Nat) :
    2 * triangularSize m = m * (m + 1) := by
  induction m with
  | zero => rfl
  | succ m ih =>
      simp only [triangularSize]
      rw [Nat.mul_add, ih]
      simp [Nat.add_mul, Nat.mul_add]
      omega

theorem triangularSize_closed (m : Nat) :
    triangularSize m = m * (m + 1) / 2 := by
  apply Nat.eq_div_of_mul_eq_right (by decide : 2 ≠ 0)
  exact two_mul_triangularSize m

/-! ## Heterogeneous hierarchy allocation -/

structure LayerSpec where
  trials : Nat
  registers : Nat
  parents : Nat
  accepted : Nat
deriving DecidableEq

abbrev LayerPhase (spec : LayerSpec) :=
  Unit ⊕ (Fin spec.parents × TriCounter spec.accepted)

abbrev LayerState (spec : LayerSpec) :=
  Fin spec.trials × (Fin spec.registers × LayerPhase spec)

def phaseCode (spec : LayerSpec) : FinCode (LayerPhase spec) :=
  sumCode unitCode (prodCode (finCode spec.parents) (triCode spec.accepted))

def layerCode (spec : LayerSpec) : FinCode (LayerState spec) :=
  prodCode (finCode spec.trials)
    (prodCode (finCode spec.registers) (phaseCode spec))

def layerSlotCount (spec : LayerSpec) : Nat :=
  spec.trials *
    (spec.registers * (1 + spec.parents * triangularSize spec.accepted))

theorem codeCard_phaseCode (spec : LayerSpec) :
    codeCard (phaseCode spec) =
      1 + spec.parents * triangularSize spec.accepted := by
  simp [phaseCode, codeCard_sum, codeCard_prod, codeCard_unit,
    codeCard_fin, codeCard_triCode]

theorem codeCard_layerCode (spec : LayerSpec) :
    codeCard (layerCode spec) = layerSlotCount spec := by
  simp [layerCode, layerSlotCount, codeCard_prod, codeCard_fin,
    codeCard_phaseCode]

theorem layerSlotCount_closed (spec : LayerSpec) :
    layerSlotCount spec =
      spec.trials *
        (spec.registers *
          (1 + spec.parents * (spec.accepted * (spec.accepted + 1) / 2))) := by
  unfold layerSlotCount
  rw [triangularSize_closed]

def ActiveState : List LayerSpec → Type
  | [] => Fin 0
  | spec :: rest => LayerState spec ⊕ ActiveState rest

def activeCode : (specs : List LayerSpec) → FinCode (ActiveState specs)
  | [] => finCode 0
  | spec :: rest => sumCode (layerCode spec) (activeCode rest)

def activeSlotCount : List LayerSpec → Nat
  | [] => 0
  | spec :: rest => layerSlotCount spec + activeSlotCount rest

theorem codeCard_activeCode (specs : List LayerSpec) :
    codeCard (activeCode specs) = activeSlotCount specs := by
  induction specs with
  | nil => rfl
  | cons spec rest ih =>
      change codeCard (sumCode (layerCode spec) (activeCode rest)) =
        layerSlotCount spec + activeSlotCount rest
      rw [codeCard_sum, codeCard_layerCode, ih]

abbrev HierarchyState (specs : List LayerSpec) (outputSlots : Nat) :=
  ActiveState specs ⊕ Fin outputSlots

def hierarchyCode (specs : List LayerSpec) (outputSlots : Nat) :
    FinCode (HierarchyState specs outputSlots) :=
  sumCode (activeCode specs) (finCode outputSlots)

def hierarchySlotCount (specs : List LayerSpec) (outputSlots : Nat) : Nat :=
  activeSlotCount specs + outputSlots

theorem codeCard_hierarchyCode (specs : List LayerSpec) (outputSlots : Nat) :
    codeCard (hierarchyCode specs outputSlots) =
      hierarchySlotCount specs outputSlots := by
  simp [hierarchyCode, hierarchySlotCount, codeCard_sum,
    codeCard_activeCode, codeCard_fin]

/-! ## Fintype-free transition lift and BOS-shaped machine -/

noncomputable def liftBinaryStep {α Input : Type}
    (code : FinCode α) (fallback : α)
    (step : α → Input → Bool → α)
    (state : Fin (codeCard code)) (input : Input) (coin : Bool) :
    Fin (codeCard code) :=
  codeEncode code (step (codeDecode code fallback state) input coin)

theorem liftBinaryStep_simulation {α Input : Type}
    (code : FinCode α) (fallback : α)
    (step : α → Input → Bool → α)
    (state : α) (input : Input) (coin : Bool) :
    liftBinaryStep code fallback step (codeEncode code state) input coin =
      codeEncode code (step state input coin) := by
  simp [liftBinaryStep, codeDecode_encode]

structure BinaryBOSMachine (Input Value : Type) where
  stateCount : Nat
  initial : Fin stateCount
  next : Fin stateCount → Input → Bool → Fin stateCount
  coinOne : Fin stateCount → Input → Value
  decoder : Fin stateCount → Value

noncomputable def compileBinaryBOS {α Input Value : Type}
    (code : FinCode α) (fallback initial : α)
    (step : α → Input → Bool → α)
    (coinOne : α → Input → Value)
    (decoder : α → Value) : BinaryBOSMachine Input Value where
  stateCount := codeCard code
  initial := codeEncode code initial
  next := liftBinaryStep code fallback step
  coinOne := fun state input => coinOne (codeDecode code fallback state) input
  decoder := fun state => decoder (codeDecode code fallback state)

theorem compileBinaryBOS_initial {α Input Value : Type}
    (code : FinCode α) (fallback initial : α)
    (step : α → Input → Bool → α)
    (coinOne : α → Input → Value)
    (decoder : α → Value) :
    codeDecode code fallback
      (compileBinaryBOS code fallback initial step coinOne decoder).initial =
        initial := by
  exact codeDecode_encode code fallback initial

theorem compileBinaryBOS_next {α Input Value : Type}
    (code : FinCode α) (fallback initial : α)
    (step : α → Input → Bool → α)
    (coinOne : α → Input → Value)
    (decoder : α → Value)
    (state : α) (input : Input) (coin : Bool) :
    (compileBinaryBOS code fallback initial step coinOne decoder).next
        (codeEncode code state) input coin =
      codeEncode code (step state input coin) := by
  exact liftBinaryStep_simulation code fallback step state input coin

theorem compileBinaryBOS_decoder {α Input Value : Type}
    (code : FinCode α) (fallback initial : α)
    (step : α → Input → Bool → α)
    (coinOne : α → Input → Value)
    (decoder : α → Value)
    (state : α) :
    (compileBinaryBOS code fallback initial step coinOne decoder).decoder
        (codeEncode code state) = decoder state := by
  simp [compileBinaryBOS, codeDecode_encode]

end ReverseHierarchicalEntropy.LiteralStateBOS

#print axioms ReverseHierarchicalEntropy.LiteralStateBOS.codeDecode_encode
#print axioms ReverseHierarchicalEntropy.LiteralStateBOS.triangularSize_closed
#print axioms ReverseHierarchicalEntropy.LiteralStateBOS.codeCard_hierarchyCode
#print axioms ReverseHierarchicalEntropy.LiteralStateBOS.liftBinaryStep_simulation
#print axioms ReverseHierarchicalEntropy.LiteralStateBOS.compileBinaryBOS_next
