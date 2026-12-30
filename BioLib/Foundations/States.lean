import Mathlib

/-!
# State spaces

A state space is an abstract carrier together with a predicate identifying
admissible states. No assumptions are made about the carrier's physical
interpretation, finiteness, topology or substrate.
-/

universe u

namespace BioLib

/-- A carrier of possible states and a predicate for admissibility. -/
structure StateSpace where
  State : Type u
  admissible : State → Prop := fun _ => True

namespace StateSpace

/-- Regard any type as a state space in which every element is admissible. -/
def unrestricted (α : Type u) : StateSpace := ⟨α, fun _ => True⟩

@[simp] theorem unrestricted_admissible (α : Type u) (x : α) :
    (unrestricted α).admissible x := by
  trivial

end StateSpace
end BioLib
