import BioLib.Foundations.Transitions

/-!
# Bounded viability

Viability is defined relative to a transition relation, a safe-state predicate,
and a finite horizon. This avoids conflating persistence notions across
different time regimes or claiming a universal definition of life.
-/

namespace BioLib

namespace DynamicalSystem

/-- A state can remain safe for at least n transitions. -/
def ViableFor (S : DynamicalSystem) (safe : S.states.State → Prop) :
    Nat → S.states.State → Prop
  | 0, x => safe x
  | n + 1, x =>
      safe x ∧ ∃ y, S.step x y ∧ ViableFor S safe n y

theorem viableFor_zero (S : DynamicalSystem)
    (safe : S.states.State → Prop) (x : S.states.State) :
    S.ViableFor safe 0 x ↔ safe x := Iff.rfl

/-- A safe self-loop witnesses viability for every finite horizon. -/
theorem viableFor_of_safe_self_loop (S : DynamicalSystem)
    (safe : S.states.State → Prop) (x : S.states.State)
    (hsafe : safe x) (hloop : S.step x x) :
    ∀ n, S.ViableFor safe n x := by
  intro n
  induction n with
  | zero => exact hsafe
  | succ n ih =>
      exact ⟨hsafe, x, hloop, ih⟩

/-- Invariance of a safe predicate gives safety along every reachable path. -/
theorem safe_of_invariant (S : DynamicalSystem)
    (safe : S.states.State → Prop)
    (hinv : S.IsInvariant safe)
    {x y : S.states.State}
    (hxy : S.Reachable x y) (hx : safe x) : safe y :=
  S.invariant_of_reachable safe hinv hxy hx

end DynamicalSystem
end BioLib
