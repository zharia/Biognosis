import BioLib
import BioLib.Examples.Vertical

namespace BioLib.Tests

example (S : DynamicalSystem) (x : S.states.State) :
    S.Reachable x x := .refl x

example (S : DynamicalSystem) {x y : S.states.State}
    (h : S.step x y) : S.Reachable x y := .step h

example : BioLib.Examples.integratedDynamics.step ((2 : Nat), true) ((3 : Nat), false) := by
  dsimp [BioLib.Examples.integratedDynamics, DynamicalSystem.product,
    BioLib.Examples.resourceDynamics, BioLib.Examples.signalDynamics]
  norm_num

example (S : DynamicalSystem) (P : S.states.State → Prop)
    (hInv : S.IsInvariant P) {x y : S.states.State}
    (hReach : S.Reachable x y) (hx : P x) : P y :=
  S.invariant_of_reachable P hInv hReach hx

example (A B : DynamicalSystem)
    (PA : A.states.State → Prop) (PB : B.states.State → Prop)
    (hA : A.IsInvariant PA) (hB : B.IsInvariant PB) :
    (A.product B).IsInvariant (fun p => PA p.1 ∧ PB p.2) :=
  DynamicalSystem.product_invariant A B PA PB hA hB

example (A B : DynamicalSystem)
    (compatible : (A.states.State × B.states.State) →
      (A.states.State × B.states.State) → Prop)
    (PA : A.states.State → Prop) (PB : B.states.State → Prop)
    (hA : A.IsInvariant PA) (hB : B.IsInvariant PB) :
    (A.coupled B compatible).IsInvariant (fun p => PA p.1 ∧ PB p.2) :=
  DynamicalSystem.coupled_invariant A B compatible PA PB hA hB

example (S : DynamicalSystem) (safe : S.states.State → Prop)
    (x : S.states.State) (hs : safe x) (hl : S.step x x) :
    ∀ n, S.ViableFor safe n x :=
  DynamicalSystem.viableFor_of_safe_self_loop S safe x hs hl

example (S : DynamicalSystem) (safe : S.states.State → Prop)
    (hinv : S.IsInvariant safe)
    (htotal : ∀ ⦃x⦄, safe x → ∃ y, S.step x y)
    {x : S.states.State} (hx : safe x) :
    S.PersistentlyViable safe x :=
  S.persistentlyViable_of_invariant_and_total safe hinv htotal hx

example (R : ResourceBalance Nat) :
    R.before + R.inflow = R.after + R.outflow := R.balanced

example (E : EnergyBalance Nat) :
    E.storedBefore + E.heatIn + E.workIn + E.materialEnergyIn =
      E.storedAfter + E.heatOut + E.workOut + E.materialEnergyOut :=
  E.firstLaw

example (K : StochasticEvolution Bool) (x : Bool) :
    ∑' y, K.kernel x y = 1 :=
  StochasticEvolution.transition_mass_one K x

example (C : StochasticInformationChannel Bool Bool) (x : Bool) :
    ∑' y, C.transmit x y = 1 :=
  StochasticInformationChannel.output_mass_one C x

example (O : Observable Nat Bool) (h : O.Separating) {x y : Nat}
    (heq : O.measure x = O.measure y) : x = y :=
  O.state_eq_of_equal_observation h heq

example (M : StructuralCausalModel Bool Bool)
    (target : Bool) (value : Bool) :
    (M.intervene target value).evaluate target = value :=
  StructuralCausalModel.intervene_target M target value

example (M : StructuralCausalModel Bool Bool)
    (target node : Bool) (value : Bool) (hne : node ≠ target) :
    (M.intervene target value).evaluate node =
      M.equation node (M.intervene target value).evaluate :=
  StructuralCausalModel.intervene_recomputes_other_equations
    M target node value hne

end BioLib.Tests
