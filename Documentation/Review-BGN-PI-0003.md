# BGN-PI-0003 — Second-pass correctness review

**Review date:** 2026-12-31
**Reviewed source:** current `main` implementation of BGN-PI-0003
**Review type:** adversarial maintainer review; not an external independent mathematical review
**Purpose:** inspect semantic correctness, abstraction boundaries, theorem strength, test coverage and claims made by the documentation.

## Findings and dispositions

### 1. Time direction and irreversibility

**Finding:** a flow indexed by all real numbers with identity and composition is a two-sided action and therefore imposes reversibility. That is too strong as the general foundation for biological and open-system processes.

**Disposition:** corrected. `ContinuousEvolution` is now indexed by `ℝ≥0` and expresses a forward-time semigroup with identity, composition and continuous orbits. It does not impose inverses, differentiability or an ODE.

### 2. Structural causal intervention

**Finding:** the earlier assignment transformer replaced the target value but evaluated every other structural equation against the original assignment. It therefore did not propagate a change through descendants.

**Disposition:** corrected. `StructuralCausalModel.intervene` now constructs a model with the target equation replaced. `evaluate` recursively evaluates the acyclic parent relation in well-founded order, and `evaluate_satisfies_equation` establishes the structural equation property. The target intervention theorem and descendant-equation theorem are machine checked. Non-parent values supplied during recursion are immaterial because `depends_only_on_parents` is a required model field.

### 3. Hybrid invariants

**Finding:** reset preservation alone did not constrain evolution within a mode.

**Disposition:** corrected. The hybrid structure now requires invariant preservation by each mode's continuous flow and by each guarded reset. Non-Zeno behaviour and time divergence remain separate proof obligations.

### 4. Open-system maintenance

**Finding:** the first maintenance predicate required a safe successor but did not require successor admissibility for the internal state and environment.

**Disposition:** corrected. `OpenSystem` now requires a nonempty admissible environment witness. `SupportsMaintenance` requires the exchange relation, internal admissibility, environmental admissibility and the safe-state predicate at the successor. It induces an internal safe transition system; all-finite-horizon viability follows when safe states are explicitly assumed internally admissible.

### 5. Composition

The synchronous product and constrained product have explicit, different semantics. Both preserve component invariants under the stated component invariant assumptions. The constrained product includes a joint compatibility predicate; it does not pretend arbitrary coupling is independent. A vertical fixture composes a resource-count process with a Boolean signal process, both independently and under a resource bound. General n-ary composition can be derived by iteration and is not required as a separate primitive in this increment.

### 6. Probability and information

Stochastic state transitions and probabilistic communication channels use Mathlib `PMF`, retaining normalisation by construction. Relational channels remain available when only possibility, not probability, is specified. The library does not conflate information with energy or introduce entropy/capacity results without the requisite probability semantics.

### 7. Observability

The observable map separates states exactly when it is injective; the corresponding theorem is proved. This is correctly conditional on the chosen measurement map and does not imply that every biological system is globally observable.

### 8. Dimensions and energy

Dimension-indexed magnitudes prevent cross-dimension addition through the provided operation. The magnitude is interpreted in a canonical unit per dimension. The energy account is a balance structure with explicit heat, work and material-energy inflow/outflow terms. Neither construct claims a complete metrology or thermodynamics library.

### 9. Viability and persistence

Finite-horizon viability is explicit. All-finite-horizons viability follows from invariant safety plus total continuation. This does not by itself assert a concrete infinite trajectory for arbitrary branching relations, nor does it define life or biological persistence universally.

## Verification evidence

- Baseline before implementation: CI [53023234371](https://github.com/zharia/Biognosis/actions/runs/53023234371) passed.
- First complete mathematical core build: CI [53027351723](https://github.com/zharia/Biognosis/actions/runs/53027351723) passed Lean build and scientific metadata.
- Source assurance script checks production, examples and test Lean files for proof holes, explicit axiom declarations and unsafe declarations.
- CI axiom audit was enabled in run [53027849801](https://github.com/zharia/Biognosis/actions/runs/53027849801): 404 declarations under BioLib were audited and all dependencies were within the allowlist `propext`, `Classical.choice`, `Quot.sound`.
- Final post-review CI [53031221308](https://github.com/zharia/Biognosis/actions/runs/53031221308) passed on exact commit `6296721d1aaf19db45049cbd8b11a0d04fb38aea`: 5,445 build jobs; 20 Lean files passed source assurance; 10 immutable dependencies passed the manifest/licence audit; 15 references and 2 claims passed scientific metadata validation; and all 417 declarations under `BioLib` passed the axiom allowlist (`propext`, `Classical.choice`, `Quot.sound`).

## Remaining limits and release blockers

1. Continuous-state measurable Markov kernels.
2. ODE/vector-field existence and uniqueness theory.
3. Non-Zeno and time-divergence theorems for hybrid systems.
4. Full metrology, unit conversions, entropy and thermodynamic laws.
5. Empirical causal discovery and statistical identification.
6. Stronger infinite-path and resource-constrained self-maintenance results.
7. **External independent mathematical review:** this document is an adversarial maintainer review, not a substitute for review by a separate mathematician/formalisation specialist.

## Review conclusion

The abstraction boundaries are materially more precise after the corrections above, and the implementation and machine-verification gates are now green on the exact commit recorded above. This is an internal adversarial maintainer review, not an external independent mathematical review. BGN-PI-0003's implementation is complete; the foundation must not be declared released until a separate mathematician/formalisation specialist has reviewed the work and their disposition is recorded.
