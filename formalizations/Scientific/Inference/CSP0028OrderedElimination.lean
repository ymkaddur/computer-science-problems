import Init
import Init.Grind.Ring.Field

/-!
Generic finite elimination of killed stochastic kernels, with no matrix,
topology, real-analysis, or probability-library imports. The scalar order
interface consists only of elementary ordered-field consequences.
This source is a formalization candidate until an exact kernel receipt exists.
-/

namespace Scientific.Inference.CSP0028OrderedElimination

universe u v

class ScalarOrder (R : Type v) [Lean.Grind.Field R] [LE R] [LT R] : Prop where
  zero_nonneg : (0 : R) ≤ 0
  zero_lt_one : (0 : R) < 1
  add_nonneg : ∀ {a b : R}, 0 ≤ a → 0 ≤ b → 0 ≤ a + b
  add_pos_left : ∀ {a b : R}, 0 < a → 0 ≤ b → 0 < a + b
  add_pos_right : ∀ {a b : R}, 0 ≤ a → 0 < b → 0 < a + b
  mul_nonneg : ∀ {a b : R}, 0 ≤ a → 0 ≤ b → 0 ≤ a * b
  mul_pos : ∀ {a b : R}, 0 < a → 0 < b → 0 < a * b
  div_nonneg : ∀ {a b : R}, 0 ≤ a → 0 ≤ b → 0 ≤ a / b
  div_pos : ∀ {a b : R}, 0 < a → 0 < b → 0 < a / b
  nonneg_of_pos : ∀ {a : R}, 0 < a → 0 ≤ a
  ne_zero_of_pos : ∀ {a : R}, 0 < a → a ≠ 0
  le_of_sub_nonneg : ∀ {a b : R}, 0 ≤ b - a → a ≤ b
  sub_nonneg : ∀ {a b : R}, a ≤ b → 0 ≤ b - a
  sub_pos : ∀ {a b : R}, a < b → 0 < b - a
  le_trans : ∀ {a b c : R}, a ≤ b → b ≤ c → a ≤ c
  add_le_add : ∀ {a b c d : R}, a ≤ b → c ≤ d → a + c ≤ b + d
  le_refl : ∀ a : R, a ≤ a
  le_total : ∀ a b : R, a ≤ b ∨ b ≤ a
  not_le_of_lt : ∀ {a b : R}, a < b → ¬ b ≤ a

def EscapeOrder {V : Type u} (leak : V → Prop) (edge : V → V → Prop) :
    List V → Prop
  | [] => True
  | k :: xs => leak k ∧ EscapeOrder (fun i => leak i ∨ edge i k) edge xs

def SortedRanks {V : Type u} (rank : V → Nat) : List V → Prop
  | [] => True
  | k :: xs => (∀ j, j ∈ xs → rank k ≤ rank j) ∧ SortedRanks rank xs

/-- A distance-to-exit ordering supplies the static elimination certificate. -/
theorem escape_of_rank {V : Type u} (xs : List V) (rank : V → Nat)
    (leak : V → Prop) (edge : V → V → Prop)
    (hord : SortedRanks rank xs)
    (hpath : ∀ i, i ∈ xs → leak i ∨
      ∃ j, j ∈ xs ∧ rank j < rank i ∧ edge i j) :
    EscapeOrder leak edge xs := by
  induction xs generalizing leak with
  | nil => trivial
  | cons k xs ih =>
    change (∀ j, j ∈ xs → rank k ≤ rank j) ∧ SortedRanks rank xs at hord
    change leak k ∧ EscapeOrder (fun i => leak i ∨ edge i k) edge xs
    constructor
    · rcases hpath k (by simp) with hk | ⟨j, hj, hjrank, _⟩
      · exact hk
      · rcases List.mem_cons.mp hj with h | h
        · subst j
          omega
        · have hh := hord.1 j h
          omega
    · apply ih (fun i => leak i ∨ edge i k) hord.2
      intro i hi
      rcases hpath i (by simp [hi]) with h | ⟨j, hj, hr, he⟩
      · exact Or.inl (Or.inl h)
      · rcases List.mem_cons.mp hj with h | h
        · subst j
          exact Or.inl (Or.inr he)
        · exact Or.inr ⟨j, h, hr, he⟩

theorem escape_mono {V : Type u} (xs : List V)
    (leak leak' : V → Prop) (edge edge' : V → V → Prop)
    (hl : ∀ i, leak i → leak' i)
    (he : ∀ i j, edge i j → edge' i j)
    (h : EscapeOrder leak edge xs) : EscapeOrder leak' edge' xs := by
  induction xs generalizing leak leak' with
  | nil => trivial
  | cons k xs ih =>
    change leak k ∧ EscapeOrder (fun i => leak i ∨ edge i k) edge xs at h
    change leak' k ∧ EscapeOrder (fun i => leak' i ∨ edge' i k) edge' xs
    refine ⟨hl k h.1, ?_⟩
    apply ih (fun i => leak i ∨ edge i k) (fun i => leak' i ∨ edge' i k)
    · intro i hi
      exact hi.elim (fun h => Or.inl (hl i h)) (fun h => Or.inr (he i k h))
    · exact h.2

section Field
variable {R : Type v} [Lean.Grind.Field R]
variable {V : Type u}

def ssum (xs : List V) (f : V → R) : R :=
  match xs with
  | [] => 0
  | k :: ys => f k + ssum ys f

theorem ssum_congr (xs : List V) (f g : V → R)
    (h : ∀ i, i ∈ xs → f i = g i) : ssum xs f = ssum xs g := by
  induction xs with
  | nil => rfl
  | cons k xs ih =>
    change f k + ssum xs f = g k + ssum xs g
    rw [h k (by simp), ih (fun i hi => h i (by simp [hi]))]

theorem ssum_add (xs : List V) (f g : V → R) :
    ssum xs (fun i => f i + g i) = ssum xs f + ssum xs g := by
  induction xs with
  | nil =>
    change (0 : R) = 0 + 0
    grind only
  | cons k xs ih =>
    change f k + g k + ssum xs (fun i => f i + g i) =
      (f k + ssum xs f) + (g k + ssum xs g)
    rw [ih]
    grind only

theorem ssum_scale (xs : List V) (a : R) (f : V → R) :
    ssum xs (fun i => a * f i) = a * ssum xs f := by
  induction xs with
  | nil =>
    change (0 : R) = a * 0
    grind only
  | cons k xs ih =>
    change a * f k + ssum xs (fun i => a * f i) =
      a * (f k + ssum xs f)
    rw [ih]
    grind only

def pivot (Q : V → V → R) (k : V) : R := 1 - Q k k
def coefficient (Q : V → V → R) (k i : V) : R := Q i k / pivot Q k
def reduced (Q : V → V → R) (k i j : V) : R :=
  Q i j + coefficient Q k i * Q k j
def reducedRhs (Q : V → V → R) (k : V) (b : V → R) (i : V) : R :=
  b i + coefficient Q k i * b k
def reducedLeak (Q : V → V → R) (k : V) (ell : V → R) (i : V) : R :=
  ell i + coefficient Q k i * ell k

def orient (transpose : Bool) (Q : V → V → R) (i j : V) : R :=
  if transpose then Q j i else Q i j

theorem orient_pivot (tr : Bool) (Q : V → V → R) (k : V) :
    pivot (orient tr Q) k = pivot Q k := by
  cases tr <;> rfl

theorem orient_reduced (tr : Bool) (Q : V → V → R) (k : V) :
    orient tr (reduced Q k) = reduced (orient tr Q) k := by
  funext i j
  cases tr
  · rfl
  · change Q j i + (Q j k / pivot Q k) * Q k i =
      Q j i + (Q k i / pivot Q k) * Q j k
    rw [Lean.Grind.Field.div_mul, Lean.Grind.Field.div_mul]
    have h : Q j k * Q k i = Q k i * Q j k := by grind only
    rw [h]

def Solves (xs : List V) (A : V → V → R) (b u : V → R) : Prop :=
  ∀ i, i ∈ xs → u i = b i + ssum xs (fun j => A i j * u j)

theorem reduced_dot (xs : List V) (Q : V → V → R) (k i : V) (u : V → R) :
    ssum xs (fun j => reduced Q k i j * u j) =
      ssum xs (fun j => Q i j * u j) +
      coefficient Q k i * ssum xs (fun j => Q k j * u j) := by
  calc
    _ = ssum xs (fun j => Q i j * u j + coefficient Q k i * (Q k j * u j)) := by
      apply ssum_congr
      intro j _
      unfold reduced
      grind only
    _ = _ := by rw [ssum_add, ssum_scale]

theorem coefficient_cancel (Q : V → V → R) (k i : V)
    (hd : pivot Q k ≠ 0) : coefficient Q k i * pivot Q k = Q i k :=
  Lean.Grind.Field.div_mul_cancel hd

/-- Both directions are proved for an arbitrary signed RHS. Self-loop
    contributions are retained until their exact cancellation. -/
theorem elimination_equiv (xs : List V) (Q : V → V → R)
    (k : V) (b u : V → R) (hd : pivot Q k ≠ 0) :
    Solves (k :: xs) Q b u ↔
      (u k = (b k + ssum xs (fun j => Q k j * u j)) / pivot Q k) ∧
      Solves xs (reduced Q k) (reducedRhs Q k b) u := by
  have hp (i : V) : coefficient Q k i * pivot Q k = Q i k :=
    coefficient_cancel Q k i hd
  constructor
  · intro h
    have hk := h k (by simp)
    change u k = b k + (Q k k * u k + ssum xs (fun j => Q k j * u j)) at hk
    have hku : pivot Q k * u k = b k + ssum xs (fun j => Q k j * u j) := by
      unfold pivot
      grind only
    have hdiv : (b k + ssum xs (fun j => Q k j * u j)) / pivot Q k *
        pivot Q k = b k + ssum xs (fun j => Q k j * u j) :=
      Lean.Grind.Field.div_mul_cancel hd
    refine ⟨?_, ?_⟩
    · grind only
    · intro i hi
      have hrow := h i (by simp [hi])
      change u i = b i + (Q i k * u k + ssum xs (fun j => Q i j * u j)) at hrow
      have hcross : Q i k * u k =
          coefficient Q k i * (b k + ssum xs (fun j => Q k j * u j)) := by
        rw [← hku, ← hp i]
        grind only
      unfold reducedRhs
      rw [reduced_dot]
      grind only
  · rintro ⟨hk, h⟩
    have hdiv : (b k + ssum xs (fun j => Q k j * u j)) / pivot Q k *
        pivot Q k = b k + ssum xs (fun j => Q k j * u j) :=
      Lean.Grind.Field.div_mul_cancel hd
    have hku : pivot Q k * u k = b k + ssum xs (fun j => Q k j * u j) := by
      rw [hk]
      grind only
    intro i hi
    rcases List.mem_cons.mp hi with heq | hi
    · subst i
      change u k = b k + (Q k k * u k + ssum xs (fun j => Q k j * u j))
      unfold pivot at hku
      grind only
    · have hrow := h i hi
      unfold reducedRhs at hrow
      rw [reduced_dot] at hrow
      have hcross : Q i k * u k =
          coefficient Q k i * (b k + ssum xs (fun j => Q k j * u j)) := by
        rw [← hku, ← hp i]
        grind only
      change u i = b i + (Q i k * u k + ssum xs (fun j => Q i j * u j))
      grind only

section Order
variable [LE R] [LT R] [ScalarOrder R]

theorem ssum_nonneg (xs : List V) (f : V → R)
    (h : ∀ i, i ∈ xs → 0 ≤ f i) : 0 ≤ ssum xs f := by
  induction xs with
  | nil => exact ScalarOrder.zero_nonneg
  | cons k xs ih =>
    exact ScalarOrder.add_nonneg (h k (by simp))
      (ih (fun i hi => h i (by simp [hi])))

def Killed (xs : List V) (Q : V → V → R) (ell : V → R) : Prop :=
  (∀ i j, 0 ≤ Q i j) ∧ (∀ i, 0 ≤ ell i) ∧
  (∀ i, i ∈ xs → ssum xs (Q i) + ell i = 1)

theorem pivot_pos (xs : List V) (Q : V → V → R) (ell : V → R) (k : V)
    (h : Killed (k :: xs) Q ell) (hk : 0 < ell k) : 0 < pivot Q k := by
  have hr := h.2.2 k (by simp)
  change Q k k + ssum xs (Q k) + ell k = 1 at hr
  have heq : pivot Q k = ssum xs (Q k) + ell k := by
    unfold pivot
    grind only
  rw [heq]
  exact ScalarOrder.add_pos_right
    (ssum_nonneg xs (Q k) (fun j _ => h.1 k j)) hk

theorem reduce_killed (xs : List V) (Q : V → V → R) (ell : V → R) (k : V)
    (h : Killed (k :: xs) Q ell) (hd : 0 < pivot Q k) :
    Killed xs (reduced Q k) (reducedLeak Q k ell) := by
  have hdne := ScalarOrder.ne_zero_of_pos hd
  have hc (i : V) : 0 ≤ coefficient Q k i :=
    ScalarOrder.div_nonneg (h.1 i k) (ScalarOrder.nonneg_of_pos hd)
  refine ⟨?_, ?_, ?_⟩
  · intro i j
    exact ScalarOrder.add_nonneg (h.1 i j) (ScalarOrder.mul_nonneg (hc i) (h.1 k j))
  · intro i
    exact ScalarOrder.add_nonneg (h.2.1 i) (ScalarOrder.mul_nonneg (hc i) (h.2.1 k))
  · intro i hi
    have hrow := h.2.2 i (by simp [hi])
    have hk := h.2.2 k (by simp)
    change Q i k + ssum xs (Q i) + ell i = 1 at hrow
    change Q k k + ssum xs (Q k) + ell k = 1 at hk
    have hks : ssum xs (Q k) + ell k = pivot Q k := by
      unfold pivot
      grind only
    have hcanc := coefficient_cancel Q k i hdne
    unfold reduced reducedLeak
    rw [ssum_add, ssum_scale]
    calc
      _ = (ssum xs (Q i) + ell i) +
          coefficient Q k i * (ssum xs (Q k) + ell k) := by grind only
      _ = 1 := by rw [hks, hcanc]; grind only

theorem reduce_escape (xs : List V) (Q : V → V → R) (ell : V → R) (k : V)
    (h : Killed (k :: xs) Q ell) (hd : 0 < pivot Q k)
    (hk : 0 < ell k)
    (ho : EscapeOrder (fun i => 0 < ell i ∨ 0 < Q i k)
      (fun i j => 0 < Q i j) xs) :
    EscapeOrder (fun i => 0 < reducedLeak Q k ell i)
      (fun i j => 0 < reduced Q k i j) xs := by
  have hc (i : V) : 0 ≤ coefficient Q k i :=
    ScalarOrder.div_nonneg (h.1 i k) (ScalarOrder.nonneg_of_pos hd)
  apply escape_mono xs _ _ _ _ ?_ ?_ ho
  · intro i hi
    rcases hi with hi | hi
    · exact ScalarOrder.add_pos_left hi (ScalarOrder.mul_nonneg (hc i) (h.2.1 k))
    · have hs : 0 < coefficient Q k i := ScalarOrder.div_pos hi hd
      exact ScalarOrder.add_pos_right (h.2.1 i) (ScalarOrder.mul_pos hs hk)
  · intro i j hij
    exact ScalarOrder.add_pos_left hij (ScalarOrder.mul_nonneg (hc i) (h.1 k j))

omit [LT R] [ScalarOrder R] in
theorem orient_nonneg (tr : Bool) (Q : V → V → R)
    (h : ∀ i j, 0 ≤ Q i j) : ∀ i j, 0 ≤ orient tr Q i j := by
  intro i j
  cases tr
  · exact h i j
  · exact h j i

/-- Complete finite existence, uniqueness on the actual carrier, and positivity
    for both the column and the transposed (row) equation. The static escape
    order is sufficient; it need not be recomputed after any pivot. -/
theorem finite_solver (xs : List V) (tr : Bool)
    (Q : V → V → R) (ell b : V → R)
    (hn : xs.Nodup) (hk : Killed xs Q ell)
    (he : EscapeOrder (fun i => 0 < ell i) (fun i j => 0 < Q i j) xs) :
    ∃ u : V → R, Solves xs (orient tr Q) b u ∧
      (∀ w : V → R, Solves xs (orient tr Q) b w →
        ∀ i, i ∈ xs → w i = u i) ∧
      ((∀ i, 0 ≤ b i) → ∀ i, i ∈ xs → 0 ≤ u i) := by
  classical
  induction xs generalizing Q ell b with
  | nil =>
    refine ⟨fun _ => 0, ?_, ?_, ?_⟩
    · intro i hi; simp at hi
    · intro w hw i hi; simp at hi
    · intro hb i hi; simp at hi
  | cons k xs ih =>
    have hkn := (List.nodup_cons.mp hn).1
    have hxn := (List.nodup_cons.mp hn).2
    change (0 < ell k) ∧ EscapeOrder (fun i => 0 < ell i ∨ 0 < Q i k)
      (fun i j => 0 < Q i j) xs at he
    have hd := pivot_pos xs Q ell k hk he.1
    have hdA : 0 < pivot (orient tr Q) k := by rw [orient_pivot]; exact hd
    have hdne := ScalarOrder.ne_zero_of_pos hdA
    have hk' := reduce_killed xs Q ell k hk hd
    have he' := reduce_escape xs Q ell k hk hd he.1 he.2
    obtain ⟨v, hv, huniq, hpos⟩ :=
      ih (reduced Q k) (reducedLeak Q k ell) (reducedRhs (orient tr Q) k b)
        hxn hk' he'
    let A := orient tr Q
    have hv' : Solves xs (reduced A k) (reducedRhs A k b) v := by
      dsimp [A]
      rw [← orient_reduced]
      exact hv
    let u : V → R := fun i =>
      if i = k then (b k + ssum xs (fun j => A k j * v j)) / pivot A k else v i
    have huTail : ∀ i, i ∈ xs → u i = v i := by
      intro i hi
      have hh : i ≠ k := fun heq => hkn (heq ▸ hi)
      simp [u, hh]
    have huHead : u k = (b k + ssum xs (fun j => A k j * v j)) / pivot A k := by
      simp [u]
    have huSum (i : V) (B : V → V → R) :
        ssum xs (fun j => B i j * u j) = ssum xs (fun j => B i j * v j) :=
      ssum_congr xs _ _ (fun j hj => congrArg (fun z => B i j * z) (huTail j hj))
    have hu : Solves (k :: xs) A b u := by
      apply (elimination_equiv xs A k b u hdne).2
      refine ⟨?_, ?_⟩
      · rw [huHead, huSum k A]
      · intro i hi
        rw [huTail i hi, huSum i (reduced A k)]
        exact hv' i hi
    refine ⟨u, hu, ?_, ?_⟩
    · intro w hw i hi
      have hw' := (elimination_equiv xs A k b w hdne).1 hw
      have hwr : Solves xs (orient tr (reduced Q k)) (reducedRhs A k b) w := by
        rw [orient_reduced]
        exact hw'.2
      have htail := huniq w hwr
      rcases List.mem_cons.mp hi with heq | hi
      · subst i
        rw [hw'.1, huHead]
        have hs : ssum xs (fun j => A k j * w j) =
            ssum xs (fun j => A k j * v j) :=
          ssum_congr xs _ _ (fun j hj => congrArg (fun z => A k j * z) (htail j hj))
        rw [hs]
      · rw [huTail i hi]
        exact htail i hi
    · intro hb i hi
      have hA := orient_nonneg tr Q hk.1
      have hb' (j : V) : 0 ≤ reducedRhs A k b j :=
        ScalarOrder.add_nonneg (hb j) (ScalarOrder.mul_nonneg
          (ScalarOrder.div_nonneg (hA j k) (ScalarOrder.nonneg_of_pos hdA)) (hb k))
      have hvt := hpos hb'
      rcases List.mem_cons.mp hi with heq | hi
      · subst i
        rw [huHead]
        exact ScalarOrder.div_nonneg (ScalarOrder.add_nonneg (hb k)
          (ssum_nonneg xs _ (fun j hj => ScalarOrder.mul_nonneg (hA k j) (hvt j hj))))
          (ScalarOrder.nonneg_of_pos hdA)
      · rw [huTail i hi]
        exact hvt i hi

omit [LE R] [LT R] [ScalarOrder R] in
theorem ssum_zero (xs : List V) : ssum xs (fun _ => (0 : R)) = 0 := by
  induction xs with
  | nil => rfl
  | cons k xs ih =>
    change (0 : R) + ssum xs (fun _ => (0 : R)) = 0
    rw [ih]
    grind only

/-- If the oriented coefficient matrix has no incoming influence from C
    into its complement, a RHS supported in C has a solution supported in C.
    This is derived through every pivot; support is not assumed of the solver. -/
theorem solution_support (xs : List V) (tr : Bool)
    (Q : V → V → R) (ell b u : V → R) (C : V → Prop)
    (hk : Killed xs Q ell)
    (he : EscapeOrder (fun i => 0 < ell i) (fun i j => 0 < Q i j) xs)
    (hs : Solves xs (orient tr Q) b u)
    (hb : ∀ i, i ∈ xs → ¬ C i → b i = 0)
    (hclosed : ∀ i, i ∈ xs → ∀ j, j ∈ xs → ¬ C i → C j → orient tr Q i j = 0) :
    ∀ i, i ∈ xs → ¬ C i → u i = 0 := by
  classical
  induction xs generalizing Q ell b with
  | nil => intro i hi; simp at hi
  | cons k xs ih =>
    change (0 < ell k) ∧ EscapeOrder (fun i => 0 < ell i ∨ 0 < Q i k)
      (fun i j => 0 < Q i j) xs at he
    have hd := pivot_pos xs Q ell k hk he.1
    let A := orient tr Q
    have hdA : 0 < pivot A k := by dsimp [A]; rw [orient_pivot]; exact hd
    have hdne := ScalarOrder.ne_zero_of_pos hdA
    have hs' := (elimination_equiv xs A k b u hdne).1 hs
    have hr : Solves xs (orient tr (reduced Q k)) (reducedRhs A k b) u := by
      rw [orient_reduced]
      exact hs'.2
    have hb' : ∀ i, i ∈ xs → ¬ C i → reducedRhs A k b i = 0 := by
      intro i hi hCi
      have hbi := hb i (by simp [hi]) hCi
      unfold reducedRhs
      by_cases hCk : C k
      · have hz : A i k = 0 := hclosed i (by simp [hi]) k (by simp) hCi hCk
        have hcoef : coefficient A k i * pivot A k = 0 := by
          rw [coefficient_cancel A k i hdne, hz]
        have hcoef0 : coefficient A k i = 0 := by grind only
        rw [hbi, hcoef0]
        grind only
      · rw [hbi, hb k (by simp) hCk]
        grind only
    have hcl' : ∀ i, i ∈ xs → ∀ j, j ∈ xs → ¬ C i → C j →
        orient tr (reduced Q k) i j = 0 := by
      intro i hi j hj hCi hCj
      rw [orient_reduced]
      change reduced A k i j = 0
      have hz : A i j = 0 := hclosed i (by simp [hi]) j (by simp [hj]) hCi hCj
      unfold reduced
      rw [hz]
      by_cases hCk : C k
      · have hzik : A i k = 0 :=
          hclosed i (by simp [hi]) k (by simp) hCi hCk
        have hcoef : coefficient A k i * pivot A k = 0 := by
          rw [coefficient_cancel A k i hdne, hzik]
        have hcoef0 : coefficient A k i = 0 := by grind only
        rw [hcoef0]
        grind only
      · have hzkj : A k j = 0 :=
          hclosed k (by simp) j (by simp [hj]) hCk hCj
        rw [hzkj]
        grind only
    have htail := ih (reduced Q k) (reducedLeak Q k ell) (reducedRhs A k b)
      (reduce_killed xs Q ell k hk hd) (reduce_escape xs Q ell k hk hd he.1 he.2)
      hr hb' hcl'
    intro i hi hCi
    rcases List.mem_cons.mp hi with heq | hi
    · subst i
      have hsum : ssum xs (fun j => A k j * u j) = 0 := by
        calc
          _ = ssum xs (fun _ => (0 : R)) := by
            apply ssum_congr
            intro j hj
            by_cases hCj : C j
            · have hz : A k j = 0 := hclosed k (by simp) j (by simp [hj]) hCi hCj
              rw [hz]
              grind only
            · rw [htail j hj hCj]
              grind only
          _ = 0 := ssum_zero xs
      have hku : u k * pivot A k = b k + ssum xs (fun j => A k j * u j) := by
        rw [hs'.1]
        exact Lean.Grind.Field.div_mul_cancel hdne
      rw [hb k (by simp) hCi, hsum] at hku
      grind only
    · exact htail i hi hCi

end Order
end Field

#print axioms escape_of_rank
#print axioms elimination_equiv
#print axioms reduce_killed
#print axioms reduce_escape
#print axioms finite_solver
#print axioms solution_support

end Scientific.Inference.CSP0028OrderedElimination
