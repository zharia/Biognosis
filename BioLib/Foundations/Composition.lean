import BioLib.Foundations.Systems
import BioLib.Foundations.Transitions

/-!
# Independent and constrained composition

The product construction models synchronous component transitions.
Constrained composition adds an explicit joint compatibility predicate,
allowing shared-resource and coupling constraints without pretending that
the components evolve independently.
-/

namespace BioLib

/-- Synchronous product of two transition systems. -/
def DynamicalSystem.product (A B : DynamicalSystem) : DynamicalSystem where
  states :=
    { State := A.states.State × B.states.State
      admissible := fun p => A.states.admissible p.1 ∧ B.states.admissible p.2 }
  step := fun p q => A.step p.1 q.1 ∧ B.step p.2 q.2

/-- Product constrained by a joint compatibility relation on transitions. -/
def DynamicalSystem.coupled (A B : DynamicalSystem)
    (compatible : (A.states.State × B.states.State) →
      (A.states.State × B.states.State) → Prop) : DynamicalSystem where
  states :=
    { State := A.states.State × B.states.State
      admissible := fun p => A.states.admissible p.1 ∧ B.states.admissible p.2 }
  step := fun p q =>
    compatible p q ∧ A.step p.1 q.1 ∧ B.step p.2 q.2

namespace DynamicalSystem

@[simp] theorem product_step_iff (A B : DynamicalSystem)
    (p q : A.states.State × B.states.State) :
    (A.product B).step p q ↔ A.step p.1 q.1 ∧ B.step p.2 q.2 :=
  Iff.rfl

@[simp] theorem product_admissible_iff (A B : DynamicalSystem)
    (p : A.states.State × B.states.State) :
    (A.product B).states.admissible p ↔
      A.states.admissible p.1 ∧ B.states.admissible p.2 :=
  Iff.rfl

theorem coupled_step_components (A B : DynamicalSystem)
    (compatible : (A.states.State × B.states.State) →
      (A.states.State × B.states.State) → Prop)
    {p q : A.states.State × B.states.State}
    (h : (A.coupled B compatible).step p q) :
    A.step p.1 q.1 ∧ B.step p.2 q.2 :=
  ⟨h.2.1, h.2.2⟩

/-- Component invariants remain invariant under either supported composition. -/
theorem product_invariant (A B : DynamicalSystem)
    (PA : A.states.State → Prop) (PB : B.states.State → Prop)
    (hA : A.IsInvariant PA) (hB : B.IsInvariant PB) :
    (A.product B).IsInvariant (fun p => PA p.1 ∧ PB p.2) := by
  intro p q hp hstep
  exact ⟨hA hp.1 hstep.1, hB hp.2 hstep.2⟩

theorem coupled_invariant (A B : DynamicalSystem)
    (compatible : (A.states.State × B.states.State) →
      (A.states.State × B.states.State) → Prop)
    (PA : A.states.State → Prop) (PB : B.states.State → Prop)
    (hA : A.IsInvariant PA) (hB : B.IsInvariant PB) :
    (A.coupled B compatible).IsInvariant (fun p => PA p.1 ∧ PB p.2) := by
  intro p q hp hstep
  exact ⟨hA hp.1 hstep.2.1, hB hp.2 hstep.2.2⟩

end DynamicalSystem
end BioLib
