import BioLib.Foundations.Systems
import Mathlib.Topology.Basic
import Mathlib.Topology.Instances.Real

/-!
# Distinct dynamical regimes

Discrete maps and continuous-time flows are represented separately. The
continuous interface states the flow laws and continuity of each orbit; it
does not assume differentiability or an ODE. Stochastic and hybrid semantics
are not silently identified with either interface.
-/

universe u

namespace BioLib

/-- A deterministic discrete-time evolution law. -/
structure DiscreteEvolution (State : Type u) where
  next : State → State

namespace DiscreteEvolution

variable {State : Type u}

/-- The state after a natural-number number of discrete steps. -/
def iterate (D : DiscreteEvolution State) : Nat → State → State
  | 0, x => x
  | n + 1, x => D.next (D.iterate n x)

@[simp] theorem iterate_zero (D : DiscreteEvolution State) (x : State) :
    D.iterate 0 x = x := rfl

@[simp] theorem iterate_succ (D : DiscreteEvolution State)
    (n : Nat) (x : State) :
    D.iterate (n + 1) x = D.next (D.iterate n x) := rfl

end DiscreteEvolution

/-- A continuous-time flow with identity, composition, and continuous orbits. -/
structure ContinuousEvolution (State : Type u) [TopologicalSpace State] where
  evolve : ℝ → State → State
  evolve_zero : ∀ x, evolve 0 x = x
  evolve_add : ∀ t s x, evolve (t + s) x = evolve t (evolve s x)
  continuous_orbit : ∀ x, Continuous (fun t : ℝ => evolve t x)

namespace ContinuousEvolution

variable {State : Type u} [TopologicalSpace State]

theorem evolve_three (F : ContinuousEvolution State)
    (t s r : ℝ) (x : State) :
    F.evolve (t + s + r) x = F.evolve t (F.evolve s (F.evolve r x)) := by
  rw [F.evolve_add, F.evolve_add]

end ContinuousEvolution
end BioLib
