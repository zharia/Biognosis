import BioLib.Foundations.Systems
import BioLib.Foundations.Transitions

/-!
# Independent composition

The product construction models two components whose one-step transitions
occur together. It is deliberately not a model of arbitrary physical
interaction; coupled systems require an explicit joint transition relation.
-/

namespace BioLib

/-- Synchronous product of two transition systems. -/
def DynamicalSystem.product (A B : DynamicalSystem) : DynamicalSystem where
  states :=
    { State := A.states.State × B.states.State
      admissible := fun p => A.states.admissible p.1 ∧ B.states.admissible p.2 }
  step := fun p q => A.step p.1 q.1 ∧ B.step p.2 q.2

namespace DynamicalSystem

@[simp] theorem product_step_iff (A B : DynamicalSystem)
    (p q : A.states.State × B.states.State) :
    (A.product B).step p q ↔ A.step p.1 q.1 ∧ B.step p.2 q.2 :=
  Iff.rfl

/-- Product admissibility is exactly componentwise admissibility. -/
@[simp] theorem product_admissible_iff (A B : DynamicalSystem)
    (p : A.states.State × B.states.State) :
    (A.product B).states.admissible p ↔
      A.states.admissible p.1 ∧ B.states.admissible p.2 :=
  Iff.rfl

/-- A pair of component invariants induces an invariant of the product. -/
theorem product_invariant (A B : DynamicalSystem)
    (PA : A.states.State → Prop) (PB : B.states.State → Prop)
    (hA : A.IsInvariant PA) (hB : B.IsInvariant PB) :
    (A.product B).IsInvariant (fun p => PA p.1 ∧ PB p.2) := by
  intro p q hp hstep
  exact ⟨hA hp.1 hstep.1, hB hp.2 hstep.2⟩

/-- Reachability in the product projects to reachability in each component. -/
theorem product_reachable_left (A B : DynamicalSystem)
    {p q : A.states.State × B.states.State}
    (h : (A.product B).Reachable p q) :
    A.Reachable p.1 q.1 := by
  induction h with
  | refl _ => exact .refl _
  | step hs => exact .step hs.1
  | trans _ _ ih₁ ih₂ => exact .trans ih₁ ih₂

theorem product_reachable_right (A B : DynamicalSystem)
    {p q : A.states.State × B.states.State}
    (h : (A.product B).Reachable p q) :
    B.Reachable p.2 q.2 := by
  induction h with
  | refl _ => exact .refl _
  | step hs => exact .step hs.2
  | trans _ _ ih₁ ih₂ => exact .trans ih₁ ih₂

end DynamicalSystem
end BioLib
