import Init

/-!
# Common sufficient representations

A representation is individually recoverable from every sensor and sufficient
for a protected target exactly when the target itself has a coherent decoder
from every sensor.  The theorem is set-theoretic and constructive; linear
row-space criteria are specializations after the factor maps have been formed.
-/

namespace Scientific.Foundations.CommonQuotient

universe u

/-- A single carrier recoverable from each modality and sufficient for one
protected target. -/
structure CommonRepresentation
    (State Index Target : Type u) (Observation : Index → Type u)
    (sensor : (i : Index) → State → Observation i)
    (target : State → Target) where
  Carrier : Type u
  encode : State → Carrier
  decode : Carrier → Target
  recover : (i : Index) → Observation i → Carrier
  encode_from_sensor : ∀ i state,
    encode state = recover i (sensor i state)
  target_from_carrier : ∀ state,
    target state = decode (encode state)

/-- A coherent family of direct target decoders from all modalities. -/
def SensorDecoders
    (State Index Target : Type u) (Observation : Index → Type u)
    (sensor : (i : Index) → State → Observation i)
    (target : State → Target) : Prop :=
  ∃ decoder : (i : Index) → Observation i → Target,
    ∀ i state, target state = decoder i (sensor i state)

/-- Existence of a common sufficient carrier is equivalent to existence of a
coherent decoder family.  In the reverse direction the protected target itself
is the minimal universal choice of carrier at this level of abstraction. -/
theorem commonRepresentation_iff_sensorDecoders
    (State Index Target : Type u) (Observation : Index → Type u)
    (sensor : (i : Index) → State → Observation i)
    (target : State → Target) :
    Nonempty (CommonRepresentation State Index Target Observation sensor target) ↔
      SensorDecoders State Index Target Observation sensor target := by
  constructor
  · intro representation
    cases representation with
    | intro common =>
        refine ⟨fun i observation => common.decode (common.recover i observation), ?_⟩
        intro i state
        rw [common.target_from_carrier, common.encode_from_sensor]
  · intro decoders
    cases decoders with
    | intro decoder hdecoder =>
        exact ⟨{
          Carrier := Target
          encode := target
          decode := fun value => value
          recover := decoder
          encode_from_sensor := hdecoder
          target_from_carrier := fun _ => rfl
        }⟩

/-- Every protected target is constant on each sensor fiber whenever a common
representation exists. -/
theorem target_eq_of_sensor_eq
    {State Index Target : Type u} {Observation : Index → Type u}
    {sensor : (i : Index) → State → Observation i}
    {target : State → Target}
    (common : CommonRepresentation State Index Target Observation sensor target)
    (i : Index) {left right : State}
    (hsame : sensor i left = sensor i right) :
    target left = target right := by
  rw [common.target_from_carrier, common.target_from_carrier,
    common.encode_from_sensor i left, common.encode_from_sensor i right, hsame]

end Scientific.Foundations.CommonQuotient

#print axioms Scientific.Foundations.CommonQuotient.commonRepresentation_iff_sensorDecoders
#print axioms Scientific.Foundations.CommonQuotient.target_eq_of_sensor_eq
