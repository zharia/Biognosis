import BioLib

/-!
# Axiom dependency audit

The CI action's axiom-audit pass inspects all declarations under BioLib.
These explicit declarations also preserve a readable list of representative
foundational theorems in the Lean build.
-/

#print axioms BioLib.DynamicalSystem.invariant_of_reachable
#print axioms BioLib.DynamicalSystem.product_invariant
#print axioms BioLib.DynamicalSystem.coupled_invariant
#print axioms BioLib.DynamicalSystem.viableFor_of_safe_self_loop
#print axioms BioLib.DynamicalSystem.persistentlyViable_of_invariant_and_total
#print axioms BioLib.StochasticEvolution.transition_mass_one
#print axioms BioLib.StochasticInformationChannel.output_mass_one
#print axioms BioLib.HybridAutomaton.jump_preserves_invariant
#print axioms BioLib.StructuralCausalModel.evaluate_satisfies_equation
#print axioms BioLib.StructuralCausalModel.intervene_target
#print axioms BioLib.StructuralCausalModel.intervene_recomputes_other_equations
#print axioms BioLib.parameter_eq_of_observation_eq
#print axioms BioLib.Observable.state_eq_of_equal_observation
#print axioms BioLib.OpenSystem.exchange_preserves_admissibility
#print axioms BioLib.ResourceBalance.total_conserved
#print axioms BioLib.EnergyBalance.energy_accounting
#print axioms BioLib.DiscreteEvolution.iterate_succ
#print axioms BioLib.ContinuousEvolution.evolve_three
