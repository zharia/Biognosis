import Mathlib.Probability.ProbabilityMassFunction.Basic

/-!
# Discrete stochastic dynamics

A stochastic transition assigns a genuine probability mass function to each
state. Normalisation is inherited from Mathlib's PMF type rather than
reimplemented as an informal nonnegative weight.
-/

universe u

namespace BioLib

/-- A discrete-time Markov transition kernel on a state type. -/
structure StochasticEvolution (State : Type u) where
  kernel : State → PMF State

namespace StochasticEvolution

theorem transition_mass_one (K : StochasticEvolution State) (x : State) :
    ∑' y, K.kernel x y = 1 :=
  (K.kernel x).tsum_coe

end StochasticEvolution
end BioLib
