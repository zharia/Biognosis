import BioLib.Foundations.Systems

/-!
# Transition properties

This module records properties of transition systems that are independent
of any particular biological interpretation.
-/

namespace BioLib

namespace DynamicalSystem

/-- A state predicate is invariant when every one-step transition preserves it. -/
def IsInvariant (S : DynamicalSystem) (P : S.states.State → Prop) : Prop :=
  ∀ ⦃x y⦄, P x → S.step x y → P y

/-- A one-step invariant is preserved along every reachable transition. -/
theorem invariant_of_reachable (S : DynamicalSystem)
    (P : S.states.State → Prop) (hInv : IsInvariant S P)
    {x y : S.states.State} (hxy : S.Reachable x y) (hx : P x) : P y := by
  induction hxy with
  | refl _ => exact hx
  | step h => exact hInv hx h
  | trans _ _ ih₁ ih₂ => exact ih₂ (ih₁ hx)

end DynamicalSystem
end BioLib
