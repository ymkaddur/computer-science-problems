import FiniteDyadicRegister

/-! Composition of the exact layer register through the entire fixed
schedule. The common integer denominator is a proof device, not a
register allocated by the machine. -/
namespace ReverseHierarchicalEntropy.FiniteFullBlockWord
open ReverseHierarchicalEntropy.FiniteTraceKernel
open ReverseHierarchicalEntropy.FiniteOrdinaryClock
open ReverseHierarchicalEntropy.LiteralStateBOS
open ReverseHierarchicalEntropy.ConcreteScheduleRisk
open ReverseHierarchicalEntropy.FiniteParityFactory
open ReverseHierarchicalEntropy.FiniteParityBlockCompiler
open ReverseHierarchicalEntropy.FiniteDyadicRegister

def prefixLayers (p : BlockParams) : (k : Nat) → k ≤ p.height → List (Fin p.height)
  | 0, _ => []
  | k+1, hk => prefixLayers p k (Nat.le_trans (Nat.le_succ k) hk) ++ [⟨k,hk⟩]

theorem prefixLayers_cast (p : BlockParams) (k : Nat) (hk : k ≤ p.height) :
    prefixLayers p k hk = (finElements k).map
      (fun i => (⟨i.val, Nat.lt_of_lt_of_le i.isLt hk⟩ : Fin p.height)) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [prefixLayers, finElements, List.map_append, List.map_map,
      List.map_cons, List.map_nil]
    rw [ih (Nat.le_trans (Nat.le_succ k) hk)]
    rfl

theorem prefixLayers_all (p : BlockParams) :
    prefixLayers p p.height (Nat.le_refl _) = finElements p.height := by
  rw [prefixLayers_cast]
  have h : (fun i : Fin p.height =>
      (⟨i.val,Nat.lt_of_lt_of_le i.isLt (Nat.le_refl _)⟩ : Fin p.height)) = id := by
    funext i
    exact Fin.ext rfl
  rw [h, List.map_id]

def pairPrefix {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (L : Nat) (k : Nat) (hk : k ≤ p.height) :
    List (Stage (Fin p.alphabet) W A × Nat) :=
  (prefixLayers p k hk).flatMap fun r =>
    (layerStages p hazard r).map (fun s => (s,L/blockTrials p r.val))

theorem pairPrefix_succ {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (L k : Nat) (hk : k+1 ≤ p.height) :
    pairPrefix p hazard L (k+1) hk =
      pairPrefix p hazard L k (Nat.le_trans (Nat.le_succ k) hk) ++
      (layerStages p hazard ⟨k,hk⟩).map (fun s => (s,L/blockTrials p k)) := by
  simp [pairPrefix, prefixLayers, List.flatMap_append]

theorem pairPrefix_all {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (L : Nat) :
    (pairPrefix p hazard L p.height (Nat.le_refl _)).map Prod.fst =
      blockStages p hazard := by
  unfold pairPrefix blockStages
  rw [prefixLayers_all]
  induction finElements p.height with
  | nil => rfl
  | cons r rs ih =>
    simp only [List.flatMap_cons, List.map_append]
    rw [ih]
    simp [List.map_map, layerStages, Function.comp_def]

def natWord : List Nat → List Bool → Nat
  | [], _ => 0
  | a::as, bs => a*bitValue (bs.headD false) + natWord as bs.tail

theorem natWord_append (as cs : List Nat) (bs ds : List Bool)
    (h : bs.length = as.length) :
    natWord (as++cs) (bs++ds) = natWord as bs + natWord cs ds := by
  induction as generalizing bs with
  | nil =>
    cases bs with
    | nil => simp [natWord]
    | cons b bs => simp at h
  | cons a as ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      have hh : bs.length = as.length := by simpa using h
      simp only [List.cons_append, natWord, List.headD, List.tail]
      rw [ih _ hh]
      omega

theorem natWord_constant {X : Type} (xs : List X) (c : Nat) (bs : List Bool)
    (h : bs.length = xs.length) :
    natWord (xs.map (fun _ => c)) bs = c * countTrue bs := by
  induction xs generalizing bs with
  | nil =>
    cases bs with
    | nil => simp [natWord, countTrue]
    | cons b bs => simp at h
  | cons x xs ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      have hh : bs.length = xs.length := by simpa using h
      change c * bitValue b + natWord (xs.map (fun _ => c)) bs = _
      rw [ih _ hh, ← Nat.mul_add]
      congr 1
      cases b <;> simp [bitValue, countTrue] <;> omega

theorem layerStages_length {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (r : Fin p.height) :
    (layerStages p hazard r).length = blockTrials p r.val := by
  simp [layerStages, finElements_length]

theorem exact_scale (n m j : Nat) (hn : 0 < n) (hd : n ∣ m) :
    m*j/n = (m/n)*j := by
  obtain ⟨a,ha⟩ := hd
  rw [ha, Nat.mul_assoc, Nat.mul_div_cancel_left _ hn,
    Nat.mul_div_cancel_left _ hn]

theorem scale_bound (n m k j : Nat) (hn : 0 < n) (hd : n ∣ m)
    (hj : j ≤ k*n) : m*j/n ≤ k*m := by
  rw [exact_scale n m j hn hd]
  calc
    m/n*j ≤ m/n*(k*n) := Nat.mul_le_mul_left _ hj
    _ = k*(n*(m/n)) := by ac_rfl
    _ = k*m := by rw [Nat.mul_comm n, Nat.div_mul_cancel hd]

/-- Every whole prefix before the last layer has the exact common
denominator value and a valid register. -/
theorem prefix_word_exact {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (last k : Nat) (hlast : last < p.height)
    (hk : k ≤ last) (bs : List Bool)
    (hlen : bs.length = (pairPrefix p hazard (blockTrials p last) k
      (Nat.le_trans hk (Nat.le_of_lt hlast))).length) :
    let ps := pairPrefix p hazard (blockTrials p last) k
      (Nat.le_trans hk (Nat.le_of_lt hlast))
    let j := advanceWord (ps.map Prod.fst) 0 bs
    j ≤ k*blockTrials p k ∧
      j*(blockTrials p last/blockTrials p k) = natWord (ps.map Prod.snd) bs := by
  induction k generalizing bs with
  | zero =>
    have hb : bs = [] := by
      cases bs with
      | nil => rfl
      | cons b bs => simp [pairPrefix, prefixLayers] at hlen
    subst bs
    simp [pairPrefix, prefixLayers, advanceWord, natWord]
  | succ k ih =>
    let L := blockTrials p last
    let r : Fin p.height := ⟨k, by omega⟩
    let ps := pairPrefix p hazard L k (by omega)
    let qs := (layerStages p hazard r).map (fun s => (s,L/blockTrials p k))
    have he : pairPrefix p hazard L (k+1) (by omega) = ps++qs :=
      pairPrefix_succ p hazard L k (by omega)
    change bs.length = (pairPrefix p hazard L (k+1) _).length at hlen
    rw [he, List.length_append] at hlen
    let b0 := bs.take ps.length
    let b1 := bs.drop ps.length
    have h0 : b0.length = ps.length := by
      simp [b0, List.length_take]
      omega
    have h1 : b1.length = qs.length := by
      simp [b1, List.length_drop]
      omega
    have hsplit : b0++b1 = bs := List.take_append_drop _ _
    have hlayer : b1.length = blockTrials p k := by
      rw [h1]
      simp [qs, layerStages_length, r]
    have hh := ih (by omega) b0 (by exact h0)
    let j := advanceWord (ps.map Prod.fst) 0 b0
    change j ≤ k*blockTrials p k ∧ j*(L/blockTrials p k) =
      natWord (ps.map Prod.snd) b0 at hh
    have h0' : b0.length = (ps.map Prod.fst).length := by simpa using h0
    have h0'' : b0.length = (ps.map Prod.snd).length := by simpa using h0
    have hqf : qs.map Prod.fst = layerStages p hazard r := by simp [qs, Function.comp_def]
    have hqs : qs.map Prod.snd = (layerStages p hazard r).map
        (fun _ => L/blockTrials p k) := by simp [qs]
    have hj : advanceWord (layerStages p hazard r) j b1 =
        blockTrials p (k+1)*(j+countTrue b1)/blockTrials p k := by
      have h := layer_advance_exact p hazard r j b1 hlayer hh.1
      simpa only [r, show k+1 < p.height by omega, if_true] using h
    have hjc : j+countTrue b1 ≤ (k+1)*blockTrials p k := by
      rw [Nat.add_mul, Nat.one_mul]
      exact Nat.add_le_add hh.1 (hlayer ▸ countTrue_le_length b1)
    have hbound := scale_bound (blockTrials p k) (blockTrials p (k+1)) (k+1)
      (j+countTrue b1) (blockTrials_pos p k)
      (blockTrials_dvd p k (k+1) (Nat.le_succ k)) hjc
    change (advanceWord ((pairPrefix p hazard L (k+1) _).map Prod.fst) 0 bs ≤
      (k+1)*blockTrials p (k+1)) ∧ _ 
    rw [he, ← hsplit, List.map_append, List.map_append,
      advanceWord_append _ _ _ _ _ h0', natWord_append _ _ _ _ h0'', hqf, hqs]
    change advanceWord (layerStages p hazard r) j b1 ≤ _ ∧
      advanceWord (layerStages p hazard r) j b1 * (L/blockTrials p (k+1)) =
        natWord (ps.map Prod.snd) b0 +
          natWord ((layerStages p hazard r).map (fun _ => L/blockTrials p k)) b1
    rw [hj]
    constructor
    · exact hbound
    · rw [layer_rescale_common p k last _ hk]
      change (j+countTrue b1)*(L/blockTrials p k) = _
      rw [Nat.add_mul, hh.2,
        natWord_constant _ _ _ (by simpa [layerStages_length, r] using hlayer),
        Nat.mul_comm (countTrue b1) (L/blockTrials p k)]

/-- Last-layer rounding of the exact common numerator. All words of the
actual stage length are covered, not just statistically likely ones. -/
theorem full_word_output {W : Type} {A : WeightAlgebra W} (p : BlockParams)
    (hazard : Nat → Nat → Coin A) (hheight : 0 < p.height) (bs : List Bool)
    (hlen : bs.length = (blockStages p hazard).length) :
    let last := p.height-1
    let L := blockTrials p last
    let ps := pairPrefix p hazard L p.height (Nat.le_refl _)
    let y := p.baseD * natWord (ps.map Prod.snd) bs / L
    advanceWord (blockStages p hazard) 0 bs = y ∧
      y ≤ p.height*p.baseD := by
  let k := p.height-1
  let L := blockTrials p k
  let r : Fin p.height := ⟨k,by omega⟩
  let ps := pairPrefix p hazard L k (by omega)
  let qs := (layerStages p hazard r).map (fun s => (s,L/blockTrials p k))
  have hk : k+1 = p.height := by omega
  have hall : pairPrefix p hazard L p.height (Nat.le_refl _) = ps++qs := by
    have hh := pairPrefix_succ p hazard L k (by omega)
    have hc : pairPrefix p hazard L p.height (Nat.le_refl _) =
        pairPrefix p hazard L (k+1) (by omega) := by
      congr 1
      exact hk.symm
    exact hc.trans hh
  have hst := pairPrefix_all p hazard L
  rw [hall, List.map_append] at hst
  have hqf : qs.map Prod.fst = layerStages p hazard r := by simp [qs, Function.comp_def]
  have hqs : qs.map Prod.snd = (layerStages p hazard r).map
    (fun _ => L/blockTrials p k) := by simp [qs]
  rw [hqf] at hst
  have hlen' : bs.length = ps.length + qs.length := by
    rw [← hst, List.length_append, List.length_map, ← hqf, List.length_map] at hlen
    exact hlen
  let b0 := bs.take ps.length
  let b1 := bs.drop ps.length
  have h0 : b0.length = ps.length := by simp [b0, List.length_take]; omega
  have h1 : b1.length = qs.length := by simp [b1, List.length_drop]; omega
  have hsplit : b0++b1 = bs := List.take_append_drop _ _
  have hlayer : b1.length = blockTrials p k := by
    rw [h1]
    simp [qs, layerStages_length, r]
  have hh := prefix_word_exact p hazard k k r.isLt (Nat.le_refl _) b0 h0
  let j := advanceWord (ps.map Prod.fst) 0 b0
  change j ≤ k*blockTrials p k ∧ j*(L/blockTrials p k) =
    natWord (ps.map Prod.snd) b0 at hh
  have hself : L/blockTrials p k = 1 := Nat.div_self (blockTrials_pos p k)
  rw [hself, Nat.mul_one] at hh
  have hjc : j+countTrue b1 ≤ p.height*L := by
    rw [← hk, Nat.add_mul, Nat.one_mul]
    have hc : countTrue b1 ≤ L := by
      change countTrue b1 ≤ blockTrials p k
      rw [← hlayer]
      exact countTrue_le_length b1
    exact Nat.add_le_add hh.1 hc
  have he := layer_advance_exact p hazard r j b1 hlayer hh.1
  have hfin : ¬ k+1 < p.height := by omega
  change advanceWord (layerStages p hazard r) j b1 =
    if k+1 < p.height then _ else _ at he
  rw [if_neg hfin] at he
  have h0' : b0.length = (ps.map Prod.fst).length := by simpa using h0
  have h0'' : b0.length = (ps.map Prod.snd).length := by simpa using h0
  change advanceWord (blockStages p hazard) 0 bs =
    p.baseD * natWord ((pairPrefix p hazard L p.height _).map Prod.snd) bs/L ∧
    p.baseD * natWord ((pairPrefix p hazard L p.height _).map Prod.snd) bs/L ≤
      p.height*p.baseD
  rw [← hst, hall, List.map_append, ← hsplit,
    advanceWord_append _ _ _ _ _ h0', natWord_append _ _ _ _ h0'', hqs,
    natWord_constant _ _ _ (by simpa [layerStages_length, r] using hlayer),
    hself, Nat.one_mul, ← hh.2, he]
  constructor
  · rfl
  · have h := Nat.mul_le_mul_left p.baseD hjc
    have h2 : p.baseD*(j+countTrue b1)/L ≤ p.baseD*(p.height*L)/L :=
      Nat.div_le_div_right h
    rw [show p.baseD*(p.height*L) = L*(p.height*p.baseD) by ac_rfl,
      Nat.mul_div_cancel_left _ (blockTrials_pos p k)] at h2
    exact h2

end ReverseHierarchicalEntropy.FiniteFullBlockWord

#print axioms ReverseHierarchicalEntropy.FiniteFullBlockWord.pairPrefix_all
#print axioms ReverseHierarchicalEntropy.FiniteFullBlockWord.prefix_word_exact
#print axioms ReverseHierarchicalEntropy.FiniteFullBlockWord.full_word_output
