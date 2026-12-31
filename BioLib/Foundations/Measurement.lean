import BioLib.Foundations.States
import Mathlib.Data.Set.Basic

/-!
# Observables, measurement, and uncertainty

The model state and observation spaces are distinct. Measurement is a map;
uncertainty is represented as a set of admissible values, not implicitly as a
probability distribution. Identifiability is injectivity of a specified
parameter-to-observation map, not a synonym for state observability.
-/

universe u v w

namespace BioLib

structure Observable (State : Type u) (Observation : Type v) where
  measure : State → Observation

structure MeasurementRelation (State : Type u) (Observation : Type v) where
  possible : State → Observation → Prop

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

/-- A parameter is identifiable when equal observations force equal parameters. -/
def Identifiable {Parameter : Type u} {Observation : Type v}
    (observe : Parameter → Observation) : Prop :=
  Function.Injective observe

theorem parameter_eq_of_observation_eq {Parameter : Type u}
    {Observation : Type v} (observe : Parameter → Observation)
    (h : Identifiable observe) {p q : Parameter}
    (heq : observe p = observe q) : p = q :=
  h heq

end BioLib
