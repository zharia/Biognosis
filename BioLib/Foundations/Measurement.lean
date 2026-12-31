import BioLib.Foundations.States

/-!
# Observables, measurement, and uncertainty

The model state and observation spaces are distinct. Measurement is a map;
uncertainty is represented as a set of admissible values, not implicitly as a
probability distribution.
-/

namespace BioLib

/-- A deterministic observable from latent state to an observation space. -/
structure Observable (State Observation : Type*) where
  measure : State → Observation

/-- A set-valued measurement relation permits multiple readings per state. -/
structure MeasurementRelation (State Observation : Type*) where
  possible : State → Observation → Prop

/-- A nonempty set of admissible parameter values represents bounded uncertainty. -/
structure ParameterUncertainty (Parameter : Type*) where
  admissible : Set Parameter
  nonempty : ∃ p, admissible p

namespace Observable

def equivalentUnder (O : Observable State Observation) (x y : State) : Prop :=
  O.measure x = O.measure y

theorem equivalentUnder_refl (O : Observable State Observation) (x : State) :
    O.equivalentUnder x x := rfl

end Observable
end BioLib
