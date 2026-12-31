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
| Boundary | `SystemBoundary`, `DynamicBoundary` | Static and state-dependent membership; no spatial geometry required |
| Open systems | `OpenSystem` exchange relation, nonempty admissible environment, well-formedness and maintenance-induced transition system | Conservation is not implicit; `SupportsMaintenance` requires an admissible successor state/environment and a safe successor; under safe-state admissibility it derives all-finite-horizon viability |
| Reachability/invariants | Existing relation closure and preservation theorem | Finite relational reachability |
| Independent composition | Synchronous product | Both component transitions occur together |
| Constrained composition | Joint compatibility predicate plus component transitions | Captures explicit coupling constraints; no implicit shared-resource semantics |
| Discrete dynamics | Deterministic successor and iteration | Natural-number time |
| Continuous dynamics | Forward-time (nonnegative real) topological semigroup with identity, composition law and continuous orbits | No differentiability or ODE existence/uniqueness claimed |
| Stochastic dynamics | Mathlib `PMF`-valued transition kernel | Discrete state distributions; no measurable continuous-state kernel |
| Hybrid dynamics | Mode-indexed forward continuous flow with invariant preservation, guards and reset maps | Zeno exclusion and time-divergence remain model-specific |
| Observation | Deterministic observable and set-valued measurement relation | Latent state remains distinct from readings |
| Observability | State-separating observable iff its measurement map is injective | A property of the chosen observable, not of the system in isolation |
| Uncertainty | Nonempty parameter set | Epistemic range, not probability |
| Identifiability | Injective parameter-to-observation map | Structural criterion only; no statistical estimation claim |
| Causality | Structural equations, parent sets, parent-dependence and well-founded acyclicity; well-founded evaluator and equation-replacement intervention | Descendant equations are reevaluated; no empirical causal discovery |
| Resource accounting | Additive balance equation | Units remain domain-specific |
| Energy | First-law-style stored-energy/heat/work/material-energy account | Sign convention is explicit; no equilibrium or entropy law is assumed |
| Information | Relational and PMF-valued input/output channels | No entropy, capacity or energy equivalence claimed |
| Dimensions | Dimension-indexed real magnitude | Canonical-unit convention; explicit metrology conversion remains open |
| Viability | Finite-horizon safe continuation and all-finite-horizons persistence predicate | Requires an explicit total-continuation assumption; not a universal life criterion |

## Vertical examples

1. **Open resource reservoir:** internal and environmental quantities exchange under a stated total-balance relation. This exercises environment coupling and conservation as an explicit model law.
2. **Information-bearing channel:** a Boolean identity channel preserves its symbol, without identifying information with physical energy.
3. **Cross-domain composition:** a natural-number resource process and Boolean signal process are combined by both synchronous product and a resource-bounded constrained product; the composite transition is checked.
4. **Continuous and discrete fixtures:** a deterministic increment map and identity continuous flow exercise distinct time regimes.
5. **Stochastic kernel tests:** Mathlib PMF normalisation is reused for both state transitions and communication outputs.

These are formal fixtures and API tests, not empirical validation.

## Upstream reuse and provenance

Mathlib supplies general topology, sets, algebra and discrete probability. The stochastic kernel directly uses Mathlib's `PMF` type, preserving its probability normalisation theorem. Physlib remains the only adopted specialist dependency at its pinned Apache-2.0 revision. CRNT-Lean and GRN-Lean remain gated on toolchain migration; no unverified dependency or unlicensed code is introduced.

## Proof and source audit

The CI source assurance script rejects `sorry`, `admit`, explicit axiom declarations and unsafe declarations in production, example and test Lean sources. The theorem axiom-audit module emits `#print axioms` results for the core public results. The Lean kernel build and test root remain authoritative for type correctness. The static scan is not represented as a substitute for theorem-level axiom inspection.

## Remaining limitations requiring review or further formalisation

- General measurable Markov kernels over continuous state spaces.
- Non-Zeno and time-divergence results for hybrid systems.
- ODE/vector-field existence and uniqueness results.
- Explicit unit systems, conversions, full dimensional equations, entropy and thermodynamic laws.
- Causal graph identification from empirical data, counterfactual semantics and statistical assumptions.
- Infinite-horizon viability under non-finitely branching relations and resource-constrained self-maintenance results.
- Independent external mathematical review and release decision.

The remaining items are stated as limits, not concealed behind broad module names. The foundation remains a mathematical library, not a simulator or universal definition of life.


## Mathematical literature basis

The coverage choices are informed by the following canonical sources, without claiming that the current BioLib interfaces reproduce their full theories:

- **Dynamical systems:** Katok and Hasselblatt, *Introduction to the Modern Theory of Dynamical Systems* (1995), [REF-KATOK-HASSELBLATT-DYNAMICS](../Science/References/references.json).
- **Stochastic processes:** Kallenberg, *Foundations of Modern Probability*, 2nd ed. (2002), [REF-KALLENBERG-PROBABILITY](../Science/References/references.json). BioLib currently reuses Mathlib's discrete PMF rather than introducing a competing probability type.
- **Hybrid systems:** Alur et al., “The Algorithmic Analysis of Hybrid Systems” (1995), [REF-ALUR-HYBRID](../Science/References/references.json). The current automaton exposes guards and resets but does not establish non-Zeno time progress.
- **Causal inference:** Pearl, *Causality*, 2nd ed. (2009), [REF-PEARL-CAUSALITY](../Science/References/references.json). The current structural model formalises parent dependence and interventions, not empirical identification.
- **Viability:** Aubin, *Viability Theory* (1991), [REF-AUBIN-VIABILITY](../Science/References/references.json). BioLib's finite-horizon and all-finite-horizons predicates are deliberately bounded abstractions.
- **Physical dimensions:** NIST, *The International System of Units (SI)*, SP 330 (2019), [REF-NIST-SI](../Science/References/references.json). The present type index distinguishes dimensions but does not implement metrology or unit conversion.


## Second-pass correctness review

The implementation received a separate adversarial review after the first green build. Two semantic refinements were made before release:
- Continuous-time evolution was changed from a two-sided real-time group action to a forward-time semigroup over nonnegative real time. This avoids imposing reversibility on biological and open-system processes.
- Structural causal interventions now replace the target equation in a new acyclic model and evaluate the resulting model recursively in parent-before-child order. This allows downstream equations to respond to the intervention; the earlier one-step assignment transformer was removed.
- Hybrid invariants are now required to be preserved both by within-mode continuous evolution and by guarded reset maps.
- Open-system maintenance support now requires the successor internal state and successor environment to remain admissible, as well as satisfying the safe-state predicate.

These refinements are included in the current source and are subject to the latest CI run. The full review record is [Review BGN-PI-0003](Review-BGN-PI-0003.md).


## Open-system viability refinement

The open-system interface now includes an explicit witness that at least one admissible environment state exists. Its maintenance contract induces an internal transition system by existentially abstracting over admissible current and successor environments. The preservation and totality lemmas establish a safe transition relation. Given the explicit premise that safe states are internally admissible, the library derives viability for every finite horizon. This is a conditional theorem: it does not infer safe-state admissibility from the maintenance contract, and it does not establish resource sufficiency or an empirical self-maintenance criterion.
