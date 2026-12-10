import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.RingTheory.DiscreteValuationRing.Basic

/-! A bounded import probe for constructing the degree-one finite extension
`Q₂` integer ring without importing the heavier `PadicIntegers` module. -/

#check ℚ_[2]
#check Padic.valuation
#check Padic.valuation_mul
#check Padic.norm_eq_zpow_neg_valuation
#check IsDiscreteValuationRing
