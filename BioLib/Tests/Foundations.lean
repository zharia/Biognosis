import BioLib
import BioLib.Examples.Vertical

/-!
# Foundational tests

The test root exercises system admissibility, transitions, invariants,
composition, continuous/discrete interfaces, measurement, resource accounting,
information channels and bounded viability.
-/

namespace BioLib.Tests

example (S : DynamicalSystem) (x : S.states.State) :
    S.Reachable x x := .refl x

example (S : DynamicalSystem) {x y : S.states.State}
    (h : S.step x y) : S.Reachable x y := .step h

example (S : DynamicalSystem) (P : S.states.State → Prop)
    (hInv : S.IsInvariant P) {x y : S.states.State}
    (hReach : S.Reachable x y) (hx : P x) : P y :=
  S.invariant_of_reachable P hInv hReach hx

example (A B : DynamicalSystem)
    (PA : A.states.State → Prop) (PB : B.states.State → Prop)
    (hA : A.IsInvariant PA) (hB : B.IsInvariant PB) :
    (A.product B).IsInvariant (fun p => PA p.1 ∧ PB p.2) :=
  DynamicalSystem.product_invariant A B PA PB hA hB

example (S : DynamicalSystem) (safe : S.states.State → Prop)
    (x : S.states.State) (hs : safe x) (hl : S.step x x) :
    ∀ n, S.ViableFor safe n x :=
  DynamicalSystem.viableFor_of_safe_self_loop S safe x hs hl

example (R : ResourceBalance Nat) :
    R.before + R.inflow = R.after + R.outflow :=
  R.balanced

end BioLib.Tests
