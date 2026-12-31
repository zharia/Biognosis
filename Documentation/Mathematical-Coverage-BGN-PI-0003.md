# Mathematical coverage and reuse audit — BGN-PI-0003

**Audit date:** 2026-12-31  
**Baseline:** `main` at `546e0ed5c0d504769a97dcf2f4171409a5284935`  
**Baseline CI:** [53023234371](https://github.com/zharia/Biognosis/actions/runs/53023234371), both Lean build and scientific-metadata jobs succeeded.

## Baseline inventory

The pre-increment public library contained:
- `StateSpace`: carrier plus admissibility predicate.
- `DynamicalSystem`: state space plus one-step relation.
- `Reachable`: reflexive/transitive closure of the one-step relation.
- `IsInvariant` and `invariant_of_reachable`.
- A narrow Physlib adapter with direct aliases for mass-density and velocity fields.

The public declarations above were small and explicit. No existing public declarations were removed or renamed. The baseline test root exercised reflexive reachability, one-step reachability and invariant preservation, plus the Physlib direct-use checks.

## Reuse and coverage decisions

| Topic | Existing coverage / reuse target | BioLib decision in this increment | Limits |
|---|---|---|---|
| State carriers and predicates | Lean types; Mathlib predicates/sets | Retain `StateSpace` | No topology, finiteness or substrate implied |
| Relations and reachability | Existing BioLib relation and inductive closure | Retain | Reachability is finite, reflexive/transitive closure |
| Invariants | Existing BioLib theorem | Retain and extend by product result | One-step preservation is the premise |
| Identity | Equivalence relations | Add explicit `SystemIdentity` | Identity of entities is not equality of states |
| Boundary | Predicate over components | Add `SystemBoundary` | No geometry or fixed membership assumption |
| Open systems | Explicit state/environment exchange relation | Add `OpenSystem` and well-formedness condition | Does not impose conservation without a domain law |
| Composition | Product types and relations | Add synchronous product | Not arbitrary coupling; no shared-resource semantics |
| Discrete dynamics | Endomorphism of state carrier | Add `DiscreteEvolution` and iteration | Deterministic discrete-time interface |
| Continuous dynamics | Topological spaces and continuous maps | Add `ContinuousEvolution` flow interface | No differentiability, generator or ODE asserted |
| Stochastic dynamics | Measure theory / probability measures | Defer probability-kernel formalisation | Requires a measurable-state and kernel specification; do not model it as unnormalised weights |
| Hybrid dynamics | Product state and transition relations | Defer hybrid event/reset semantics | Requires explicit guards, reset maps and time-progress assumptions |
| Observables | Functions and relations | Add deterministic observable and set-valued measurement | No statistical inference implied |
| Epistemic uncertainty | Sets | Add nonempty parameter uncertainty set | Distinct from probability distributions and nondeterministic transitions |
| Resource accounting | Additive commutative monoids | Add balance equation | Units and physical interpretation remain domain-specific |
| Information channels | Relations between input/output alphabets | Add relational channel | No entropy, capacity or energy equivalence asserted |
| Viability | Transition relation and predicate | Add finite-horizon viability | Infinite-horizon viability requires stronger assumptions |
| Persistence/self-maintenance | Domain-specific dynamics and resource constraints | Bounded safety theorem and explicit open-system example | No universal persistence or life criterion claimed |
| Topology/space | Mathlib topology | Used only for continuous orbit continuity | No spatial embedding is presumed |

## Vertical examples

1. **Open resource reservoir:** internal and environmental quantities exchange under a stated total-balance relation. This exercises environment coupling and resource accounting; it does not claim all physical exchange is conservative.
2. **Information-bearing channel:** a Boolean identity channel preserves its symbol. This exercises input/output semantics without identifying information with physical energy.
3. A deterministic discrete evolution and continuous flow interface exercise distinct time semantics.

The examples are formal fixtures. They demonstrate API use and type-level separation, not empirical validation.

## Upstream integration

- Mathlib remains the general mathematics source.
- Physlib remains the only adopted specialist dependency. Its adapter remains narrow and its upstream type identity is retained.
- CRNT-Lean and GRN-Lean remain deferred under the migration gates documented in BGN-PI-0002. No unsupported dependency was introduced.
- No unlicensed source was copied.

## Proof and assumption audit

The newly introduced theorems are proved by definitional reduction, constructor fields, or induction on the explicitly defined finite reachability/viability relations. No additional axiom is introduced by the source in this increment. This statement is to be corroborated by the CI proof-audit script and Lean kernel build before M7 closure.

## Explicit outstanding limitations

The following are not represented as completed:
- Probability kernels with measurable dependence and normalisation.
- Hybrid automata with guards, resets, and time-divergence/non-Zeno conditions.
- General continuous dynamics from vector fields/ODEs, existence and uniqueness results.
- Dimensional analysis and unit-safe physical quantities.
- Causal models, interventions, identifiability and observability theorems.
- Infinite-horizon viability, robust persistence and self-maintenance under resource constraints.
- Independent external mathematical review.

These require dedicated semantic specifications and review; they must not be marked complete merely because adjacent interfaces compile.
