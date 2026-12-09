import PositiveProductCertificate

/-!
# Positive tree certificates

Composition of the product bounds over a finite binary branching structure.
This module describes a candidate algebraic proof interface, not a proof of
probabilistic acquisition or of a full finite-state estimator.
-/

namespace PositiveProductCertificate

def productSummary (f g : Factor) : Factor :=
  { exactValue := f.exactValue * g.exactValue
    approximation := f.approximation * g.approximation
    error := f.error * g.exactValue + f.exactValue * g.error }

theorem valid_productSummary (f g : Factor)
    (hf : valid f) (hg : valid g) : valid (productSummary f g) := by
  have h : validList [f, g] := by
    exact ⟨hf, hg, trivial⟩
  simpa [valid, productSummary, exactProduct, approxProduct, errorBudget]
    using product_bounds [f, g] h

def sumSummary (f g : Factor) : Factor :=
  { exactValue := f.exactValue + g.exactValue
    approximation := f.approximation + g.approximation
    error := f.error + g.error }

theorem valid_sumSummary (f g : Factor)
    (hf : valid f) (hg : valid g) : valid (sumSummary f g) := by
  constructor
  · exact Nat.add_le_add hf.1 hg.1
  · change f.exactValue + g.exactValue ≤
      f.approximation + g.approximation + (f.error + g.error)
    calc
      _ ≤ (f.approximation + f.error) +
            (g.approximation + g.error) := Nat.add_le_add hf.2 hg.2
      _ = _ := by
        simp only [Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]

inductive WeightedTree where
  | leaf (mass : Nat)
  | fork (leftWeight : Factor) (left : WeightedTree)
      (rightWeight : Factor) (right : WeightedTree)

def validTree : WeightedTree → Prop
  | .leaf _ => True
  | .fork e l f r => valid e ∧ validTree l ∧ valid f ∧ validTree r

def treeSummary : WeightedTree → Factor
  | .leaf m => { exactValue := m, approximation := m, error := 0 }
  | .fork e l f r =>
    sumSummary (productSummary e (treeSummary l))
      (productSummary f (treeSummary r))

/-- Local product and sum certificates suffice for the entire positive
    branching structure, including zero-weight branches. -/
theorem valid_treeSummary (t : WeightedTree) (h : validTree t) :
    valid (treeSummary t) := by
  induction t with
  | leaf m =>
    simp [treeSummary, valid]
  | fork e l f r ihl ihr =>
    have hv : valid e ∧ validTree l ∧ valid f ∧ validTree r := h
    exact valid_sumSummary _ _
      (valid_productSummary e (treeSummary l) hv.1 (ihl hv.2.1))
      (valid_productSummary f (treeSummary r) hv.2.2.1 (ihr hv.2.2.2))

end PositiveProductCertificate

#print axioms PositiveProductCertificate.valid_treeSummary
