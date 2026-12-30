import BioLib

/-!
# Foundational smoke tests

These examples check the public abstractions and invariant-preservation lemma.
-/

namespace BioLib.Tests

example (S : DynamicalSystem) (x : S.states.State) :
    S.Reachable x x :=
  .refl x

example (S : DynamicalSystem) {x y : S.states.State}
    (h : S.step x y) : S.Reachable x y :=
  .step h

example (S : DynamicalSystem) (P : S.states.State → Prop)
    (hInv : S.IsInvariant P) {x y : S.states.State}
    (hReach : S.Reachable x y) (hx : P x) : P y :=
  S.invariant_of_reachable P hInv hReach hx

end BioLib.Tests
