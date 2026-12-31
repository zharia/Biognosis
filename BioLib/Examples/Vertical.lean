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
  exchange := fun (inside outside inside' outside' : Nat) =>
    inside + outside = inside' + outside'

theorem reservoir_exchange_conserves_total
    {inside outside inside' outside' : Nat}
    (h : inside + outside = inside' + outside') :
    inside + outside = inside' + outside' := h

def identityChannel : InformationChannel Bool Bool where
  transmit := fun input output => output = input

theorem identityChannel_preserves_symbol (input output : Bool)
    (h : identityChannel.transmit input output) : output = input := h

def reservoirLevel : Observable Nat Nat where
  measure := id

def increment : DiscreteEvolution Nat where
  next := Nat.succ

example : increment.iterate 3 0 = 3 := by decide

def identityFlow : ContinuousEvolution ℝ where
  evolve := fun _ x => x
  evolve_zero := by intro x; rfl
  evolve_add := by intro t s x; rfl
  continuous_orbit := by intro x; exact continuous_const

example : identityFlow.evolve 12 7 = 7 := rfl

/-- A trivial automaton exercises the mode/guard/reset interface. -/
def trivialHybrid : HybridAutomaton Bool ℝ where
  flow := fun _ => identityFlow
  invariant := fun _ _ => True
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
