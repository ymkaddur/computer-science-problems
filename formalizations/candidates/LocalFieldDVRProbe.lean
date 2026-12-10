import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.RingTheory.DiscreteValuationRing.Basic

/-! Bounded import probe for Mathlib's canonical ring-of-integers DVR of a
nonarchimedean local field. This is API discovery only; no result is counted
until a concrete finite extension is equipped with the local-field structure.
-/

#check IsNonarchimedeanLocalField
#check Valuation.integer
#check IsDiscreteValuationRing
