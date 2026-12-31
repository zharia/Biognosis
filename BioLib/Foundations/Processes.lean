import BioLib.Foundations.States
import Mathlib.Algebra.Group.Defs

/-!
# Physical resource flows and energy accounting

Resource quantities and information-bearing symbols have distinct carrier
types. The energy account uses one additive energy type for stored energy and
heat, work, and material-energy transfers; its balance equation is an explicit
model law, not an empirical assertion about a particular system.
-/

universe u v

namespace BioLib

structure ResourceBalance (Quantity : Type u) [AddCommMonoid Quantity] where
  before : Quantity
  inflow : Quantity
  after : Quantity
  outflow : Quantity
  balanced : before + inflow = after + outflow

/-- First-law-style energy bookkeeping with a declared input/output sign convention. -/
structure EnergyBalance (Energy : Type u) [AddCommMonoid Energy] where
  storedBefore : Energy
  heatIn : Energy
  workIn : Energy
  materialEnergyIn : Energy
  storedAfter : Energy
  heatOut : Energy
  workOut : Energy
  materialEnergyOut : Energy
  firstLaw :
    storedBefore + heatIn + workIn + materialEnergyIn =
      storedAfter + heatOut + workOut + materialEnergyOut

structure InformationChannel (Input : Type u) (Output : Type v) where
  transmit : Input → Output → Prop

namespace ResourceBalance

variable {Quantity : Type u} [AddCommMonoid Quantity]

theorem total_conserved (R : ResourceBalance Quantity) :
    R.before + R.inflow = R.after + R.outflow :=
  R.balanced

end ResourceBalance

namespace EnergyBalance

variable {Energy : Type u} [AddCommMonoid Energy]

theorem energy_accounting (E : EnergyBalance Energy) :
    E.storedBefore + E.heatIn + E.workIn + E.materialEnergyIn =
      E.storedAfter + E.heatOut + E.workOut + E.materialEnergyOut :=
  E.firstLaw

end EnergyBalance
end BioLib
