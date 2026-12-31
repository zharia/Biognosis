import BioLib.Foundations.States
import Mathlib.Algebra.Group.Defs

/-!
# Physical resource flows and information channels

Resource quantities and information-bearing symbols have distinct carrier
types. The library does not identify information with energy or assign units
without a domain-specific quantity model.
-/

universe u v

namespace BioLib

/-- A balance equation for an additive resource quantity. -/
structure ResourceBalance (Quantity : Type u) [AddCommMonoid Quantity] where
  before : Quantity
  inflow : Quantity
  after : Quantity
  outflow : Quantity
  balanced : before + inflow = after + outflow

/-- A communication channel specifies which outputs are possible for an input. -/
structure InformationChannel (Input : Type u) (Output : Type v) where
  transmit : Input → Output → Prop

namespace ResourceBalance

variable {Quantity : Type u} [AddCommMonoid Quantity]

theorem total_conserved (R : ResourceBalance Quantity) :
    R.before + R.inflow = R.after + R.outflow :=
  R.balanced

end ResourceBalance
end BioLib
