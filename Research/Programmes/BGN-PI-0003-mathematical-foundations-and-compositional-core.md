# BGN-PI-0003 — Mathematical Foundations and Compositional Core

- **Type:** Programme increment under BGN-RP-0001
- **Status:** Active implementation; foundation release review outstanding
- **Priority:** Critical / foundational
- **Owner:** Biognosis maintainers
- **Created:** 2026-12-31
- **Target:** `main`; no branch or pull request
- **Parent:** [BGN-RP-0001](BGN-RP-0001-foundation.md)
- **Predecessor:** [BGN-PI-0002](BGN-PI-0002-upstream-formalisation-integration.md)

## Objective and completion principle

Establish a small, semantically precise, machine-checked and compositional mathematical foundation. Completion requires useful theorems, multiple distinct examples, clean builds, proof/dependency audits, documentation and independent review. A catalogue of definitions or a green CI run alone is insufficient.

## Implemented work

### M0 — Baseline and coverage audit
- [x] Inspected the full Lean source/test roots and pinned Lean/Mathlib manifest.
- [x] Baseline commit `546e0ed5c0d504769a97dcf2f4171409a5284935` passed CI run [53023234371](https://github.com/zharia/Biognosis/actions/runs/53023234371): Lean build and scientific metadata jobs both succeeded.
- [x] Inventoried the original public declarations and identified reuse boundaries.
- [x] Published [Mathematical Coverage and Reuse Audit](../../Documentation/Mathematical-Coverage-BGN-PI-0003.md).

### M1 — Identity, boundaries and environments
- [x] Added `SystemIdentity` as an explicit equivalence relation on entities, distinct from equality of states.
- [x] Added non-geometric `SystemBoundary`.
- [x] Added `OpenSystem` with internal state, environment admissibility and exchange relation.
- [x] Added a well-formedness predicate and theorem exposing admissibility preservation as an explicit assumption.

### M2 — Interaction and composition
- [x] Added a synchronous product construction for independent transition systems.
- [x] Proved product step and admissibility characterisations.
- [x] Proved component invariant preservation under product composition.
- [x] Proved reachability projection to both components.
- [ ] General coupled/shared-resource composition remains separate; it requires an explicit joint relation and compatibility semantics.

### M3 — Dynamical regimes
- [x] Added deterministic discrete-time evolution and iteration.
- [x] Added continuous-time flow interface with identity, semigroup law and continuous orbits.
- [ ] Probability kernels and measurable Markov dynamics remain unimplemented.
- [ ] Hybrid automata, guards, resets and time-progress semantics remain unimplemented.
- [ ] ODE/vector-field existence and uniqueness theory remains outside this core.

### M4 — Observables and uncertainty
- [x] Added deterministic observables and set-valued measurement relations.
- [x] Added nonempty parameter uncertainty sets.
- [ ] Causal models, intervention semantics, identifiability and observability results remain open.
- [ ] Dimensional/unit-safe measurement conventions remain open.

### M5 — Physical and informational processes
- [x] Added additive resource balance equation.
- [x] Added relational information channel with separate input/output types.
- [x] Added distinct open-reservoir and information-channel examples.
- [ ] Dimensional analysis, energy/entropy, thermodynamics and specialised reaction-network semantics remain open and upstream-gated.

### M6 — Viability and persistence
- [x] Added finite-horizon viability predicate.
- [x] Proved safe self-loop viability for every finite horizon.
- [x] Proved invariant safety along reachability.
- [ ] Infinite-horizon viability, robust persistence and resource-constrained self-maintenance remain open.

### M7 — Integration and release review
- [x] Added separate open-resource and information-channel vertical fixtures.
- [x] Added semantic tests for composition, resource balance and viability.
- [ ] Run final CI on the completed source commit and resolve all failures.
- [ ] Complete proof/axiom/dependency/licence audit against final tree.
- [ ] Obtain independent mathematical review and record disposition.
- [ ] Complete clean-checkout reproducibility check and publish final release decision.

## Semantic boundaries and deferred work

The exact semantics and limitations are in [the mathematical coverage audit](../../Documentation/Mathematical-Coverage-BGN-PI-0003.md). In particular, stochastic kernels, hybrid automata, general ODE theory, causal inference, dimensional analysis and infinite-horizon persistence are not claimed as implemented. They require separate specifications and appropriate Mathlib reuse. This increment does not define life.

## Verification and progress log

### 2026-12-31 — M0 audit and foundational implementation batch

- Added modular Lean foundations for boundaries/open systems, synchronous composition, discrete and continuous-time evolution, measurement/uncertainty, resource and information interfaces, and bounded viability.
- Added distinct vertical fixtures and semantic tests.
- Added coverage/reuse audit and updated architecture, roadmap and public project status.
- Baseline CI was green before these changes. The implementation batch is **awaiting CI**; no post-change compilation claim is made here.

## Completion report

To be filled only after M7 release gates pass. Exact commit, workflow evidence, audit results, review disposition and accepted limitations must be recorded.
