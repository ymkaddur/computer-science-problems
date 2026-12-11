import FiniteParityBlockCompiler

/-! Exact register evaluation for the actual ordered block compiler.
The integer accumulator and its divisibility are program arithmetic,
not assumptions about the terminal risk. -/
namespace ReverseHierarchicalEntropy.FiniteDyadicRegister
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.LiteralStateBOS
open ReverseHierarchicalEntropy.ConcreteScheduleRisk
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler

def advanceWord {W X : Type} {A : WeightAlgebra W} :
    List (Stage X W A) → Nat → List Bool → Nat
  | [], j, _ => j
  | s::ss, j, bs => advanceWord ss
      (s.advance (boundedIndex s.registers s.regPositive j).val (bs.headD false)) bs.tail

theorem advanceWord_append {W X : Type} {A : WeightAlgebra W}
    (ss tt : List (Stage X W A)) (j : Nat) (bs cs : List Bool)
    (hlen : bs.length = ss.length) :
    advanceWord (ss ++ tt) j (bs ++ cs) =
      advanceWord tt (advanceWord ss j bs) cs := by
  induction ss generalizing j bs with
  | nil =>
    cases bs with
    | nil => rfl
    | cons b bs => simp at hlen
  | cons s ss ih =>
    cases bs with
    | nil => simp at hlen
    | cons b bs =>
      have hl : bs.length = ss.length := by simpa using hlen
      exact ih _ bs hl

theorem countTrue_append (bs cs : List Bool) :
    countTrue (bs ++ cs) = countTrue bs + countTrue cs := by
  induction bs with
  | nil => simp [countTrue]
  | cons b bs ih =>
    cases b <;> simp [countTrue, ih] <;> omega

theorem countTrue_le_length (bs : List Bool) : countTrue bs ≤ bs.length := by
  induction bs with
  | nil => simp [countTrue]
  | cons b bs ih =>
    cases b <;> simp [countTrue] <;> omega

theorem countTrue_bit (b : Bool) : countTrue [b] = bitValue b := by
  cases b <;> rfl

theorem list_split_last {X : Type} (xs : List X) (h : xs ≠ []) :
    ∃ ys a, xs = ys ++ [a] := by
  induction xs with
  | nil => exact False.elim (h rfl)
  | cons a xs ih =>
    cases xs with
    | nil => exact ⟨[], a, rfl⟩
    | cons b xs =>
      obtain ⟨ys,z,hz⟩ := ih (by simp)
      exact ⟨a::ys,z,congrArg (List.cons a) hz⟩

theorem finElements_split (n : Nat) (hn : 0 < n) :
    ∃ (is : List (Fin n)) (i : Fin n),
      finElements n = is ++ [i] ∧ is.length + 1 = n ∧
        (∀ x ∈ is, x.val + 1 < n) ∧ i.val + 1 = n := by
  cases n with
  | zero => omega
  | succ n =>
    refine ⟨(finElements n).map Fin.castSucc, Fin.last n, rfl, ?_, ?_, rfl⟩
    · simp [finElements_length]
    · intro x hx
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
      rw [← he]
      have h := y.isLt
      change y.val + 1 < n+1
      omega

def layerStages {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (r : Fin p.height) :
    List (Stage (Fin p.alphabet) W A) :=
  (finElements (blockTrials p r.val)).map (makeStage p hazard r)

theorem blockTrials_pos (p : BlockParams) (r : Nat) : 0 < blockTrials p r :=
  gridDenominator_pos p.nPositive r

theorem blockTrials_dvd (p : BlockParams) (r s : Nat) (hrs : r ≤ s) :
    blockTrials p r ∣ blockTrials p s := by
  have he : r/16 ≤ s/16 := Nat.div_le_div_right hrs
  refine ⟨2 ^ (s/16-r/16), ?_⟩
  unfold blockTrials gridDenominator
  calc
    p.baseN * 2 ^ (s/16) =
      p.baseN * 2 ^ (r/16 + (s/16-r/16)) := by rw [Nat.add_sub_of_le he]
    _ = (p.baseN * 2 ^ (r/16)) * 2 ^ (s/16-r/16) := by
      rw [Nat.pow_add, Nat.mul_assoc]

theorem advance_plain {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (r : Fin p.height)
    (is : List (Fin (blockTrials p r.val))) (j : Nat) (bs : List Bool)
    (hi : ∀ i ∈ is, i.val+1 < blockTrials p r.val)
    (hlen : bs.length = is.length)
    (hj : j+bs.length ≤ (r.val+1)*blockTrials p r.val) :
    advanceWord (is.map (makeStage p hazard r)) j bs = j + countTrue bs := by
  induction is generalizing j bs with
  | nil =>
    cases bs with
    | nil => simp [advanceWord, countTrue]
    | cons b bs => simp at hlen
  | cons i is ih =>
    cases bs with
    | nil => simp at hlen
    | cons b bs =>
      have hl : bs.length = is.length := by simpa using hlen
      have hh : j < blockRegs p r.val := by
        unfold blockRegs
        simp only [List.length_cons] at hj
        omega
      have hb := bitValue_le_one b
      have hnext : (j+bitValue b)+bs.length ≤ (r.val+1)*blockTrials p r.val := by
        simp only [List.length_cons] at hj
        omega
      have hib := hi i (by simp)
      have hh' : j < (makeStage p hazard r i).registers := hh
      change advanceWord (is.map (makeStage p hazard r))
        ((makeStage p hazard r i).advance
          (boundedIndex (makeStage p hazard r i).registers
            (makeStage p hazard r i).regPositive j).val b) bs = _
      rw [boundedIndex_value _ _ _ hh']
      change advanceWord (is.map (makeStage p hazard r))
        (blockAdvance p r.val i.val j b) bs = _
      simp only [blockAdvance, hib, if_true]
      rw [ih _ _ (fun x hx => hi x (by simp [hx])) hl hnext]
      cases b <;> simp [bitValue, countTrue] <;> omega

theorem layer_advance_exact {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (r : Fin p.height) (j : Nat) (bs : List Bool)
    (hlen : bs.length = blockTrials p r.val)
    (hj : j ≤ r.val*blockTrials p r.val) :
    advanceWord (layerStages p hazard r) j bs =
      if r.val+1 < p.height then
        blockTrials p (r.val+1) * (j+countTrue bs) / blockTrials p r.val
      else p.baseD * (j+countTrue bs) / blockTrials p r.val := by
  obtain ⟨is,i,hlist,hsize,hi,hlast⟩ :=
    finElements_split (blockTrials p r.val) (blockTrials_pos p r.val)
  have hnonempty : bs ≠ [] := by
    intro he
    rw [he] at hlen
    have hp := blockTrials_pos p r.val
    simp at hlen
    omega
  obtain ⟨xs,b,hbs⟩ := list_split_last bs hnonempty
  have hl : xs.length = is.length := by
    rw [hbs, List.length_append] at hlen
    simp only [List.length_cons, List.length_nil] at hlen
    omega
  have hb : j + blockTrials p r.val ≤ (r.val+1)*blockTrials p r.val := by
    rw [Nat.add_mul, Nat.one_mul]
    exact Nat.add_le_add_right hj _
  have hx : j+xs.length ≤ (r.val+1)*blockTrials p r.val := by omega
  have ha := advance_plain p hazard r is j xs hi hl hx
  have hlen' : xs.length = (is.map (makeStage p hazard r)).length := by simpa using hl
  have hc := countTrue_le_length xs
  have hreg : j+countTrue xs < blockRegs p r.val := by
    unfold blockRegs
    omega
  have hnot : ¬ i.val+1 < blockTrials p r.val := by omega
  unfold layerStages
  rw [hlist, List.map_append, List.map_cons, List.map_nil, hbs,
    advanceWord_append _ _ _ _ _ hlen', ha, countTrue_append, countTrue_bit]
  have hreg' : j+countTrue xs < (makeStage p hazard r i).registers := hreg
  change (makeStage p hazard r i).advance
    (boundedIndex (makeStage p hazard r i).registers
      (makeStage p hazard r i).regPositive (j+countTrue xs)).val b = _
  rw [boundedIndex_value _ _ _ hreg']
  change blockAdvance p r.val i.val (j+countTrue xs) b = _
  simp only [blockAdvance, hnot, if_false, Nat.add_assoc]

/-- Lift the exact integer register to any common multiple of its
denominator. No rounding is introduced at a layer change. -/
theorem rescale_common (n m l j : Nat) (hn : 0 < n) (hm : 0 < m)
    (hnm : n ∣ m) (hml : m ∣ l) :
    (m*j/n)*(l/m) = j*(l/n) := by
  obtain ⟨a,ha⟩ := hnm
  obtain ⟨b,hb⟩ := hml
  have h1 : m*j/n = a*j := by
    rw [ha, Nat.mul_assoc, Nat.mul_div_cancel_left _ hn]
  have h2 : l/m = b := by rw [hb, Nat.mul_div_cancel_left _ hm]
  have h3 : l/n = a*b := by
    rw [hb, ha, Nat.mul_assoc, Nat.mul_div_cancel_left _ hn]
  rw [h1,h2,h3]
  ac_rfl

theorem layer_rescale_common (p : BlockParams) (r last j : Nat) (h : r+1 ≤ last) :
    (blockTrials p (r+1)*j/blockTrials p r)*
      (blockTrials p last/blockTrials p (r+1)) =
      j*(blockTrials p last/blockTrials p r) :=
  rescale_common _ _ _ _ (blockTrials_pos p r) (blockTrials_pos p (r+1))
    (blockTrials_dvd p r (r+1) (Nat.le_succ r)) (blockTrials_dvd p (r+1) last h)

end ReverseHierarchicalEntropy.FiniteDyadicRegister

#print axioms ReverseHierarchicalEntropy.FiniteDyadicRegister.advanceWord_append
#print axioms ReverseHierarchicalEntropy.FiniteDyadicRegister.blockTrials_dvd
#print axioms ReverseHierarchicalEntropy.FiniteDyadicRegister.layer_advance_exact
#print axioms ReverseHierarchicalEntropy.FiniteDyadicRegister.layer_rescale_common
