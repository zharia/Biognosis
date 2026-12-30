import BioLib.Integration.Physlib

/-!
# Physlib integration tests

These examples verify that BioLib's discoverability aliases preserve the exact
upstream Physlib field types.
-/

namespace BioLib.Tests

example (d : ℕ) :
    BioLib.Integration.Physlib.MassDensity d =
      FluidDynamics.MassDensity d := rfl

example (d : ℕ) (ρ : BioLib.Integration.Physlib.MassDensity d) :
    (ρ : FluidDynamics.ScalarField d) = ρ := rfl

example (d : ℕ) :
    BioLib.Integration.Physlib.VelocityField d =
      FluidDynamics.VelocityField d := rfl

end BioLib.Tests
