import BioLib.Foundations.Boundaries
import BioLib.Foundations.Composition
import BioLib.Foundations.Dynamics
import BioLib.Foundations.Measurement
import BioLib.Foundations.Processes
import BioLib.Foundations.Viability
import BioLib.Foundations.Probability
import BioLib.Foundations.Hybrid
import BioLib.Foundations.Causality
import BioLib.Foundations.Dimensions

namespace BioLib.Examples

def reservoir : OpenSystem where
  internal := StateSpace.unrestricted Nat
  Environment := Nat
  environment_nonempty := ⟨0, trivial⟩
  exchange := fun (inside outside inside' outside' : Nat) =>
    inside + outside = inside' + outside'

theorem reservoir_exchange_conserves_total
    {inside outside inside' outside' : Nat}
    (h : inside + outside = inside' + outside') :
    inside + outside = inside' + outside' := h

theorem reservoir_supports_maintenance :
    reservoir.SupportsMaintenance (fun _ => True) := by
  intro inside outside hInside hOutside
  refine ⟨inside, outside, ?_, hInside, hOutside, trivial⟩
  simp [reservoir]

/-- The open-system maintenance contract yields all-finite-horizon viability. -/
example (inside : Nat) :
    (reservoir.maintenanceSystem (fun _ => True)).PersistentlyViable
      (fun _ => True) inside :=
  reservoir.persistentlyViable_of_supportsMaintenance
    (fun _ => True) reservoir_supports_maintenance
    (by intro x _; exact StateSpace.unrestricted_admissible Nat x) trivial

def natIdentity : SystemIdentity Nat where
  same := Eq
  refl := by intro x; rfl
  symm := by intro x y h; exact h.symm
  trans := by intro x y z hxy hyz; exact hxy.trans hyz

def expandingBoundary : DynamicBoundary Nat Nat where
  internal := fun state component => component < state

example : expandingBoundary.internal 5 2 := by simp [expandingBoundary]

def boundedParameters : ParameterUncertainty Nat where
  admissible := {0, 1}
  nonempty := ⟨0, by simp⟩

def positiveMeasurement : MeasurementRelation Nat Bool where
  possible := fun state observed => observed = decide (0 < state)

example : positiveMeasurement.possible 5 true := by simp [positiveMeasurement]

/-- A two-node acyclic model demonstrates intervention propagation. -/
def booleanCausalModel : StructuralCausalModel Bool Bool where
  parents := fun node => if node then {false} else ∅
  equation := fun node assignment => if node then assignment false else false
  depends_only_on_parents := by
    intro node x y hparents
    cases node with
    | false => rfl
    | true =>
        have hzero : x false = y false := hparents false (by simp)
        exact hzero
  acyclic := by
    change ∀ child : Bool,
      Acc (fun parent child => parent ∈ (if child then {false} else ∅)) child
    intro child
    cases child with
    | false =>
        apply Acc.intro
        intro parent h
        simp at h
    | true =>
        apply Acc.intro
        intro parent h
        have hparent : parent = false := by simpa using h
        subst parent
        apply Acc.intro
        intro parent h
        simp at h

example : (booleanCausalModel.intervene false true).evaluate true = true := by
  have htarget :
      (booleanCausalModel.intervene false true).evaluate false = true :=
    booleanCausalModel.intervene_target false true
  rw [(booleanCausalModel.intervene false true).evaluate_satisfies_equation true]
  exact htarget

def identityChannel : InformationChannel Bool Bool where
  transmit := fun input output => output = input

theorem identityChannel_preserves_symbol (input output : Bool)
    (h : identityChannel.transmit input output) : output = input := h

def reservoirLevel : Observable Nat Nat where
  measure := id

def increment : DiscreteEvolution Nat where
  next := Nat.succ

example : increment.iterate 3 0 = 3 := by decide

/-- A resource process and a Boolean signal process are distinct model classes. -/
def resourceDynamics : DynamicalSystem where
  states := StateSpace.unrestricted Nat
  step := fun (before after : Nat) => after = before + 1

def signalDynamics : DynamicalSystem where
  states := StateSpace.unrestricted Bool
  step := fun (before after : Bool) => after = !before

/-- Their synchronous product is a genuinely cross-domain composite system. -/
def integratedDynamics := resourceDynamics.product signalDynamics

example : integratedDynamics.step ((2 : Nat), true) ((3 : Nat), false) := by
  change resourceDynamics.step (2 : Nat) (3 : Nat) ∧ signalDynamics.step true false
  simp [resourceDynamics, signalDynamics]

/-- The same components can be coupled by a joint resource-bound constraint. -/
def boundedIntegratedDynamics :=
  resourceDynamics.coupled signalDynamics
    (fun (_ : Nat × Bool) (after : Nat × Bool) => after.1 ≤ 10)

example : boundedIntegratedDynamics.step ((2 : Nat), true) ((3 : Nat), false) := by
  change (3 : Nat) ≤ 10 ∧ resourceDynamics.step (2 : Nat) (3 : Nat) ∧ signalDynamics.step true false
  simp [resourceDynamics, signalDynamics]

def identityFlow : ContinuousEvolution ℝ where
  evolve := fun _ x => x
  evolve_zero := by intro x; rfl
  evolve_add := by intro t s x; rfl
  continuous_orbit := by intro x; exact continuous_const

example : identityFlow.evolve 12 7 = 7 := rfl

def trivialHybrid : HybridAutomaton Bool ℝ where
  flow := fun _ => identityFlow
  invariant := fun _ _ => True
  flow_preserves_invariant := by intro mode x t h; trivial
  guard := fun _ _ _ => True
  reset := fun _ _ x => x
  reset_preserves_invariant := by intro m m' x hInv hGuard; trivial

example (m m' : Bool) (x : ℝ) :
    trivialHybrid.Jump (m, x) (m', x) := by
  simp [HybridAutomaton.Jump, trivialHybrid]

inductive PhysicalDimension
  | length
  | time

def lengthExample : DimensionedQuantity PhysicalDimension .length := ⟨2⟩

example :
    (lengthExample.add lengthExample).magnitude = (2 : ℝ) + 2 := rfl

end BioLib.Examples
