import BioLib

/-!
# Axiom dependency audit

These declarations expose Lean's axiom dependencies in the CI log. The
repository source audit separately rejects explicit local axioms and proof
holes. Kernel primitives reported by Lean must be distinguished from
project-introduced axioms.
-/

#print axioms BioLib.DynamicalSystem.invariant_of_reachable
#print axioms BioLib.DynamicalSystem.product_invariant
#print axioms BioLib.DynamicalSystem.coupled_invariant
#print axioms BioLib.DynamicalSystem.viableFor_of_safe_self_loop
#print axioms BioLib.DynamicalSystem.persistentlyViable_of_invariant_and_total
#print axioms BioLib.StochasticEvolution.transition_mass_one
#print axioms BioLib.HybridAutomaton.jump_preserves_invariant
#print axioms BioLib.StructuralCausalModel.intervene_target
#print axioms BioLib.parameter_eq_of_observation_eq
#print axioms BioLib.OpenSystem.exchange_preserves_admissibility
#print axioms BioLib.ResourceBalance.total_conserved
#print axioms BioLib.DiscreteEvolution.iterate_succ
#print axioms BioLib.ContinuousEvolution.evolve_three
