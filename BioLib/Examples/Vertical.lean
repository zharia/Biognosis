import BioLib.Foundations.Boundaries
import BioLib.Foundations.Composition
import BioLib.Foundations.Dynamics
import BioLib.Foundations.Measurement
import BioLib.Foundations.Processes
import BioLib.Foundations.Viability

/-!
# Vertical examples

These examples exercise materially different semantics: an open resource
reservoir and a discrete information channel. They are mathematical fixtures,
not empirical claims about a particular organism.
-/

namespace BioLib.Examples

/-- A resource reservoir exchanges an internal quantity with its environment. -/
def reservoir : OpenSystem where
  internal := StateSpace.unrestricted Nat
  Environment := Nat
  exchange := fun inside outside inside' outside' =>
    inside + outside = inside' + outside'

theorem reservoir_exchange_conserves_total
    {inside outside inside' outside' : Nat}
    (h : inside + outside = inside' + outside') :
    inside + outside = inside' + outside' := h

/-- A one-symbol-at-a-time channel that transmits a Boolean unchanged. -/
def identityChannel : InformationChannel Bool Bool where
  transmit := fun input output => output = input

theorem identityChannel_preserves_symbol (input output : Bool)
    (h : identityChannel.transmit input output) : output = input := h

/-- The reservoir's internal measurement is deliberately separate from state. -/
def reservoirLevel : Observable Nat Nat where
  measure := id

/-- A simple discrete evolution used to exercise the discrete-time interface. -/
def increment : DiscreteEvolution Nat where
  next := Nat.succ

example : increment.iterate 3 0 = 3 := by decide

end BioLib.Examples
