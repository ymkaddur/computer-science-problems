import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.RingTheory.Localization.FractionRing

#check PadicInt
#check PadicInt.valuation
#check PadicInt.valuation_p
#check PadicInt.norm_add_eq_max_of_ne
#check PadicInt.norm_eq_zpow_neg_valuation
#check PadicInt.ideal_eq_span_pow_p
#synth IsDiscreteValuationRing ℤ_[2]
#synth IsDomain ℤ_[2]
#synth IsFractionRing ℤ_[2] (FractionRing ℤ_[2])
