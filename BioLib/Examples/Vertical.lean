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

/-!
# Vertical examples

These fixtures exercise distinct semantics: an open resource reservoir, a
discrete information channel, a stochastic kernel interface, and dimensioned
quantities. They are formal examples, not empirical claims about organisms.
-/

namespace BioLib.Examples

def reservoir : OpenSystem where
  internal := StateSpace.unrestricted Nat
  Environment := Nat
  exchange := fun inside outside inside' outside' =>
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

/-- The identity flow is a concrete continuous-time evolution. -/
def identityFlow : ContinuousEvolution ℝ where
  evolve := fun _ x => x
  evolve_zero := by intro x; rfl
  evolve_add := by intro t s x; rfl
  continuous_orbit := by intro x; exact continuous_const

example : identityFlow.evolve 12 7 = 7 := rfl

end BioLib.Examples
