import Mathlib.Probability.ProbabilityMassFunction.Basic

/-!
# Discrete stochastic dynamics and channels

A stochastic transition assigns a genuine probability mass function to each
state. Normalisation is inherited from Mathlib's PMF type. A probabilistic
communication channel is a separate map from inputs to output distributions.
-/

universe u v

namespace BioLib

structure StochasticEvolution (State : Type u) where
  kernel : State → PMF State

structure StochasticInformationChannel (Input : Type u) (Output : Type v) where
  transmit : Input → PMF Output

namespace StochasticEvolution

theorem transition_mass_one (K : StochasticEvolution State) (x : State) :
    ∑' y, K.kernel x y = 1 :=
  (K.kernel x).tsum_coe

end StochasticEvolution

namespace StochasticInformationChannel

theorem output_mass_one (C : StochasticInformationChannel Input Output)
    (x : Input) :
    ∑' y, C.transmit x y = 1 :=
  (C.transmit x).tsum_coe

end StochasticInformationChannel
end BioLib
