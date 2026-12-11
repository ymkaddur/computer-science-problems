import FiniteParityFactory

/-! UNVERIFIED CANDIDATE: exact frozen layer carrier; not a compiled full
hierarchy or proof of its risk. The additional sum has exactly two update
slots and one freeze slot. -/
namespace ReverseHierarchicalEntropy.FiniteFreezeCarrier

open ReverseHierarchicalEntropy.LiteralStateBOS
open ReverseHierarchicalEntropy.FiniteParityFactory

def freezeLayerCode {Phase : Type} (phase : FinCode Phase)
    (r d N L : Nat) :
    FinCode (Fin (r*d+1) × (Fin (N+1) × (Fin L × (Phase ⊕ (Bool ⊕ Unit))))) :=
  prodCode (finCode (r*d+1))
    (prodCode (finCode (N+1))
      (prodCode (finCode L) (sumCode phase (sumCode boolCode unitCode))))

theorem freezeLayerCard {Phase : Type} (phase : FinCode Phase)
    (r d N L : Nat) :
    codeCard (freezeLayerCode phase r d N L) =
      (r*d+1)*((N+1)*(L*(codeCard phase+3))) := by
  simp only [freezeLayerCode, codeCard_prod, codeCard_sum, codeCard_fin,
    codeCard_bool, codeCard_unit]

theorem parityFreezeLayerCard (parents m r d N L : Nat) :
    codeCard (freezeLayerCode (parityPhaseCode parents m) r d N L) =
      (r*d+1)*((N+1)*(L*((1+parents*(4*m))+3))) := by
  rw [freezeLayerCard, parityPhaseCard]

end ReverseHierarchicalEntropy.FiniteFreezeCarrier

#print axioms ReverseHierarchicalEntropy.FiniteFreezeCarrier.freezeLayerCard
#print axioms ReverseHierarchicalEntropy.FiniteFreezeCarrier.parityFreezeLayerCard
