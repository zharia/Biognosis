import Physlib.FluidDynamics.Basic

/-!
# Physlib integration

This module deliberately exposes selected Physlib declarations by direct alias.
It does not introduce a second physical model or re-export the entire Physlib API.
-/ 

namespace BioLib.Integration.Physlib

/-- The upstream time-dependent mass-density field, retaining Physlib's type identity. -/
abbrev MassDensity (d : ℕ) := FluidDynamics.MassDensity d

/-- The upstream time-dependent velocity field, retaining Physlib's type identity. -/
abbrev VelocityField (d : ℕ) := FluidDynamics.VelocityField d

/-- Physlib's mass-density and scalar-field interfaces are definitionally identical. -/
theorem massDensity_eq_scalarField (d : ℕ) :
    MassDensity d = FluidDynamics.ScalarField d := rfl

end BioLib.Integration.Physlib
