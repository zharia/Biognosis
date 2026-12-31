# BGN-PI-0003 — Mathematical Foundations and Compositional Core

- **Type:** Programme increment under BGN-RP-0001
- **Status:** Active implementation; final verification and independent review outstanding
- **Priority:** Critical / foundational
- **Owner:** Biognosis maintainers
- **Created:** 2026-12-31
- **Target:** `main`; no branch or pull request
- **Parent:** [BGN-RP-0001](BGN-RP-0001-foundation.md)
- **Predecessor:** [BGN-PI-0002](BGN-PI-0002-upstream-formalisation-integration.md)

## Objective

Establish a small, semantically precise, machine-checked and compositional mathematical foundation. Completion requires useful theorems, distinct examples, clean builds, proof/dependency audits, documentation and independent review. A catalogue of definitions or a green CI run alone is insufficient.

## Work-package status

### M0 — Baseline and coverage audit
- [x] Inspected the Lean source/test roots and pinned Lean/Mathlib manifest.
- [x] Baseline commit `546e0ed5c0d504769a97dcf2f4171409a5284935` passed CI [53023234371](https://github.com/zharia/Biognosis/actions/runs/53023234371).
- [x] Inventoried the original public declarations and upstream reuse boundaries.
- [x] Published [Mathematical Coverage and Reuse Audit](../../Documentation/Mathematical-Coverage-BGN-PI-0003.md).

### M1 — Identity, boundaries and environments
- [x] Entity identity is an explicit equivalence relation, distinct from state equality.
- [x] Static and state-dependent non-geometric component boundary predicates.
- [x] Open system with internal/environment admissibility and exchange relation.
- [x] Well-formedness condition and admissibility-preservation theorem.
- [x] Explicit nonempty admissible environment witness.
- [x] Environmental maintenance predicate requiring admissible successor state/environment and safe successor.
- [x] Maintenance-induced internal transition system and conditional all-finite-horizon viability theorem.

### M2 — Interaction and composition
- [x] Synchronous independent product.
- [x] Constrained composition with explicit joint compatibility predicate.
- [x] Product admissibility/step characterisations.
- [x] Product and constrained-product invariant-preservation theorems.
- [x] Cross-domain vertical fixture composing a natural-number resource process with a Boolean signal process, both independently and under a joint resource constraint.
- [ ] More general hierarchical/n-ary composition remains a candidate for a later extension; binary composition is the primitive.

### M3 — Dynamical regimes
- [x] Deterministic discrete-time evolution and iteration.
- [x] Forward-time continuous semigroup over nonnegative real time, with identity, composition and continuous-orbit laws.
- [x] Discrete stochastic transition kernel using Mathlib `PMF` and its normalisation theorem.
- [x] Hybrid automaton with forward mode-indexed flow, continuous-flow invariant preservation, guards, resets and reset-invariant theorem.
- [ ] Continuous-state measurable Markov kernels, ODE existence/uniqueness and non-Zeno/time-divergence theorems remain outside the current core.

### M4 — Observables, measurement, uncertainty and causality
- [x] Deterministic observable and set-valued measurement relation.
- [x] State observability/separation theorem from injectivity of the observation map.
- [x] Nonempty epistemic parameter-uncertainty sets.
- [x] Structural identifiability predicate and injectivity theorem.
- [x] Structural causal model with parent dependence, well-founded acyclicity, recursive evaluator and equation-replacement intervention that reevaluates descendants.
- [ ] Empirical causal discovery, counterfactual inference and statistical identifiability remain outside the mathematical core.

### M5 — Physical and informational processes
- [x] Additive resource-balance equation.
- [x] First-law-style energy account with stored energy, heat, work and material-energy transfers.
- [x] Relational and PMF-valued information channels with separate input/output types.
- [x] Dimension-indexed physical magnitude type.
- [ ] Unit conversion/metrology, entropy, full thermodynamic laws and reaction-network kinetics remain domain extensions; CRNT integration remains gated by BGN-PI-0002.

### M6 — Viability and persistence
- [x] Finite-horizon viability predicate and safe self-loop theorem.
- [x] All-finite-horizons persistence predicate with invariant and total-continuation theorem.
- [x] Open-system maintenance derives finite-horizon viability when safe states are internally admissible.
- [x] Invariant safety along reachability.
- [ ] Resource-constrained self-maintenance theorem and infinite-path existence under general branching assumptions remain open.

### M7 — Integration and release review
- [x] Distinct open-resource and information-channel fixtures, plus a resource/signal composite model.
- [x] Discrete, continuous, stochastic and hybrid interface tests.
- [x] Proof-hole/axiom/unsafe-source audit added to CI.
- [ ] Final post-change CI must pass on the exact head commit.
- [ ] Independent mathematical review and disposition.
- [ ] Clean-checkout reproducibility and release decision.

## Semantics and exclusions

Exact implemented semantics and limits are recorded in the [coverage audit](../../Documentation/Mathematical-Coverage-BGN-PI-0003.md). The increment does not claim a universal definition of life, a general simulator, empirical validation, continuous-state probability kernels, ODE theory, statistical causal discovery, unit conversion, entropy laws, non-Zeno guarantees or unqualified infinite-horizon persistence.

## Progress log

### 2026-12-31 — Baseline audit and implementation batches

- Baseline CI passed at `546e0ed5c0d504769a97dcf2f4171409a5284935`.
- Added identity/boundary/open-system semantics; independent and constrained composition; discrete, continuous, stochastic and hybrid interfaces; measurement, uncertainty, identifiability and causal models; dimension-indexed quantities; resource, energy and information interfaces; and bounded viability/persistence.
- Added vertical examples, theorem tests, coverage/reuse audit, architecture and roadmap updates, and static source and theorem-axiom audit gates in CI.
- First implementation CI exposed Lean syntax/import/proof issues; fixes were applied. Do not infer final verification until the latest run completes.

## Completion report

Record exact release commit, successful workflow runs, theorem/axiom/dependency audit, independent review, accepted deferrals and remaining limitations only after M7 gates pass.


### 2026-12-31 — Open-system maintenance and viability refinement

- Added an explicit nonempty-admissible-environment condition to `OpenSystem`.
- Added an internal transition relation existentially abstracting over admissible environments, with a safe maintenance transition system.
- Proved invariant safety and total continuation from the maintenance contract.
- Derived all-finite-horizon viability under the explicit condition that safe states are internally admissible.
- Added a vertical example exercising the derivation. CI is being rerun after proof corrections; the result is not yet accepted.
