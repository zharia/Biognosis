import BioLib.Foundations.States

/-!
# Systems

The initial system abstraction is intentionally substrate-neutral. A system
has a state space and a one-step transition relation. More elaborate notions
of boundary, environment, interaction, observability and dynamics will be
introduced as separate abstractions rather than silently built into this core.
-/

namespace BioLib

/-- A transition system over an explicitly specified state space. -/
structure DynamicalSystem where
  states : StateSpace
  step : states.State → states.State → Prop

namespace DynamicalSystem

/-- Reachability by zero or more one-step transitions. -/
inductive Reachable (S : DynamicalSystem) : S.states.State → S.states.State → Prop
  | refl (x : S.states.State) : Reachable S x x
  | step {x y : S.states.State} (h : S.step x y) : Reachable S x y
  | trans {x y z : S.states.State}
      (hxy : Reachable S x y) (hyz : Reachable S y z) : Reachable S x z

@[refl] theorem reachable_refl (S : DynamicalSystem) (x : S.states.State) :
    S.Reachable x x :=
  .refl x

theorem reachable_of_step (S : DynamicalSystem) {x y : S.states.State}
    (h : S.step x y) : S.Reachable x y :=
  .step h

end DynamicalSystem
end BioLib
