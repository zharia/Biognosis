import BioLib.Foundations.States
import Mathlib.Data.Set.Basic

/-!
# Observables, measurement, and uncertainty

The model state and observation spaces are distinct. Measurement is a map;
uncertainty is represented as a set of admissible values, not implicitly as a
probability distribution.
-/

universe u v

namespace BioLib

/-- A deterministic observable from latent state to an observation space. -/
structure Observable (State : Type u) (Observation : Type v) where
  measure : State → Observation

/-- A set-valued measurement relation permits multiple readings per state. -/
structure MeasurementRelation (State : Type u) (Observation : Type v) where
  possible : State → Observation → Prop

/-- A nonempty set of admissible parameter values represents bounded uncertainty. -/
structure ParameterUncertainty (Parameter : Type u) where
  admissible : Set Parameter
  nonempty : ∃ p, admissible p

namespace Observable

variable {State : Type u} {Observation : Type v}

def equivalentUnder (O : Observable State Observation) (x y : State) : Prop :=
  O.measure x = O.measure y

theorem equivalentUnder_refl (O : Observable State Observation) (x : State) :
    O.equivalentUnder x x := rfl

end Observable
end BioLib
