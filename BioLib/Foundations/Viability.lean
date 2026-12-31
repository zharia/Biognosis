import BioLib.Foundations.Transitions

/-!
# Bounded viability and persistence

Viability is relative to a transition relation, a safe-state predicate, and a
finite horizon. Infinite-horizon viability is represented as viability for
every finite horizon and requires an explicit total-continuation assumption.
This definition does not identify persistence with reproduction or life.
-/

namespace BioLib

namespace DynamicalSystem

def ViableFor (S : DynamicalSystem) (safe : S.states.State → Prop) :
    Nat → S.states.State → Prop
  | 0, x => safe x
  | n + 1, x =>
      safe x ∧ ∃ y, S.step x y ∧ ViableFor S safe n y

def PersistentlyViable (S : DynamicalSystem)
    (safe : S.states.State → Prop) (x : S.states.State) : Prop :=
  ∀ n, S.ViableFor safe n x

theorem viableFor_zero (S : DynamicalSystem)
    (safe : S.states.State → Prop) (x : S.states.State) :
    S.ViableFor safe 0 x ↔ safe x := Iff.rfl

theorem viableFor_of_safe_self_loop (S : DynamicalSystem)
    (safe : S.states.State → Prop) (x : S.states.State)
    (hsafe : safe x) (hloop : S.step x x) :
    ∀ n, S.ViableFor safe n x := by
  intro n
  induction n with
  | zero => exact hsafe
  | succ n ih =>
      exact ⟨hsafe, x, hloop, ih⟩

theorem persistentlyViable_of_invariant_and_total (S : DynamicalSystem)
    (safe : S.states.State → Prop)
    (hinv : S.IsInvariant safe)
    (htotal : ∀ ⦃x⦄, safe x → ∃ y, S.step x y)
    {x : S.states.State} (hx : safe x) :
    S.PersistentlyViable safe x := by
  intro n
  induction n generalizing x with
  | zero => exact hx
  | succ n ih =>
      obtain ⟨y, hxy⟩ := htotal hx
      exact ⟨hx, y, hxy, ih (hinv hx hxy)⟩

theorem safe_of_invariant (S : DynamicalSystem)
    (safe : S.states.State → Prop)
    (hinv : S.IsInvariant safe)
    {x y : S.states.State}
    (hxy : S.Reachable x y) (hx : safe x) : safe y :=
  S.invariant_of_reachable safe hinv hxy hx

end DynamicalSystem
end BioLib
