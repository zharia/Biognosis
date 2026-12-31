# Mathematical coverage and reuse audit — BGN-PI-0003

**Audit date:** 2026-12-31
**Baseline:** `main` at `546e0ed5c0d504769a97dcf2f4171409a5284935`
**Baseline CI:** [53023234371](https://github.com/zharia/Biognosis/actions/runs/53023234371), Lean and scientific-metadata jobs succeeded.

## Baseline inventory

The pre-increment public library contained `StateSpace`, `DynamicalSystem`, reflexive/transitive `Reachable`, `IsInvariant`, and `invariant_of_reachable`. A narrow Physlib adapter preserved upstream type identity for mass-density and velocity fields. The original test root exercised reachability, invariant preservation and Physlib direct use.

## Implemented coverage and decisions

| Topic | Implementation / reuse | Semantics and limits |
|---|---|---|
| State and admissibility | Existing `StateSpace` | No topology, finiteness or substrate implied |
| Identity | `SystemIdentity` equivalence relation | Entity identity is not state equality |
| Boundary | `SystemBoundary` predicate | No spatial geometry required |
| Open systems | `OpenSystem` exchange relation and well-formedness | Conservation is not implicit |
| Reachability/invariants | Existing relation closure and preservation theorem | Finite relational reachability |
| Independent composition | Synchronous product | Both component transitions occur together |
| Constrained composition | Joint compatibility predicate plus component transitions | Captures explicit coupling constraints; no implicit shared-resource semantics |
| Discrete dynamics | Deterministic successor and iteration | Natural-number time |
| Continuous dynamics | Topological flow with identity, semigroup law and continuous orbits | No differentiability or ODE existence/uniqueness claimed |
| Stochastic dynamics | Mathlib `PMF`-valued transition kernel | Discrete state distributions; no measurable continuous-state kernel |
| Hybrid dynamics | Mode-indexed continuous flow, guards and reset maps | Zeno exclusion and time-divergence remain model-specific |
| Observation | Deterministic observable and set-valued measurement relation | Latent state remains distinct from readings |
| Uncertainty | Nonempty parameter set | Epistemic range, not probability |
| Identifiability | Injective parameter-to-observation map | Structural criterion only; no statistical estimation claim |
| Causality | Structural equations, parent sets, parent-dependence and well-founded acyclicity; intervention operator | Assignment-level semantics; no empirical causal discovery |
| Resource accounting | Additive balance equation | Units remain domain-specific |
| Information | Relational input/output channel | No entropy, capacity or energy equivalence claimed |
| Dimensions | Dimension-indexed real magnitude | Canonical-unit convention; explicit metrology conversion remains open |
| Viability | Finite-horizon safe continuation | No unqualified infinite persistence claim |

## Vertical examples

1. **Open resource reservoir:** internal and environmental quantities exchange under a stated total-balance relation. This exercises environment coupling and conservation as an explicit model law.
2. **Information-bearing channel:** a Boolean identity channel preserves its symbol, without identifying information with physical energy.
3. **Continuous and discrete fixtures:** a deterministic increment map and identity continuous flow exercise distinct time regimes.
4. **Stochastic kernel test:** any Mathlib PMF-valued transition is shown to have total mass one by the upstream PMF theorem.

These are formal fixtures and API tests, not empirical validation.

## Upstream reuse and provenance

Mathlib supplies general topology, sets, algebra and discrete probability. The stochastic kernel directly uses Mathlib's `PMF` type, preserving its probability normalisation theorem. Physlib remains the only adopted specialist dependency at its pinned Apache-2.0 revision. CRNT-Lean and GRN-Lean remain gated on toolchain migration; no unverified dependency or unlicensed code is introduced.

## Proof and source audit

The production source assurance script rejects `sorry`, `admit`, explicit axiom declarations and unsafe declarations. The Lean kernel build and test root remain authoritative for type correctness. The static script is not represented as a substitute for theorem-level axiom inspection.

## Remaining limitations requiring review or further formalisation

- General measurable Markov kernels over continuous state spaces.
- Non-Zeno and time-divergence results for hybrid systems.
- ODE/vector-field existence and uniqueness results.
- Explicit unit systems, conversions, dimensional equations and thermodynamic laws.
- Causal graph identification from empirical data, counterfactual semantics and statistical assumptions.
- Infinite-horizon viability and resource-constrained self-maintenance results.
- Independent external mathematical review and release decision.

The remaining items are stated as limits, not concealed behind broad module names. The foundation remains a mathematical library, not a simulator or universal definition of life.
