# BGN-PI-0003 — Mathematical Foundations and Compositional Core

- **Type:** Programme increment under BGN-RP-0001
- **Status:** Proposed for execution
- **Priority:** Critical / foundational
- **Owner:** Biognosis maintainers
- **Created:** 2026-12-31
- **Target branch:** `main` (no branch creation authorised or required)
- **Parent:** [BGN-RP-0001 — Biognosis Foundation and Ecosystem Integration](BGN-RP-0001-foundation.md)
- **Predecessor:** [BGN-PI-0002 — Upstream Formalisation Reuse and BioLib Integration](BGN-PI-0002-upstream-formalisation-integration.md)
- **Architecture authority:** [Architecture](../../Documentation/Architecture.md), [Formalisation Standards](../../Documentation/Formalisation-Standards.md), [Scientific Method](../../Documentation/Scientific-Method.md), [Integration Strategy](../../Documentation/Integration-Strategy.md)

## 1. Objective

Turn BioLib's initial state-space and transition-system scaffold into a coherent, documented, machine-checked and compositional mathematical foundation capable of supporting serious research across biological and biological-adjacent systems.

This increment closes the foundational gaps identified in the review of Biognosis: system identity and boundaries; environment and open-system semantics; interaction and composition; discrete, continuous, stochastic and hybrid dynamics; space and network structure; observables and measurement; uncertainty and causality; physical and informational processes; and the mathematical characterisation of persistence, viability and self-maintenance.

The objective is **not** to formalise all biology, define life by fiat, or create a universal mega-abstraction. It is to establish a small set of semantically precise mathematical interfaces, prove their useful properties, and demonstrate that they compose in more than one materially different model class.

## 2. Completion principle

The foundation is complete only when the repository can demonstrate all of the following:

1. A system can be represented with explicit state, admissibility, identity, boundary and environment semantics.
2. Systems can interact and compose without losing the meaning of their constituent models.
3. Multiple dynamical regimes can be represented without forcing them into one inappropriate formalism.
4. Observations, measurements, uncertainty and causal claims are distinguished from internal model state and logical nondeterminism.
5. Physical constraints and informational processes can be related through explicit interfaces without conflating their units or semantics.
6. At least two distinct, source-backed model classes use the common foundations and demonstrate non-trivial composition.
7. Selected system properties—at minimum invariant preservation, reachability, viability and persistence under stated assumptions—have machine-checked formulations and proofs where mathematically justified.
8. Clean builds, tests, dependency/proof audits, documentation and reproducibility evidence support every completion claim.

A larger list of definitions is not evidence of a stronger foundation. Every abstraction must earn its place through precise semantics, useful theorems and demonstrated composition.

## 3. Governing principles

- **Semantics before generality:** specify the mathematical meaning and intended interpretation before choosing a Lean structure.
- **Reuse before redefinition:** inspect Mathlib and specialist upstream libraries; record a decision before introducing a parallel definition.
- **Small interfaces, rich models:** keep common abstractions minimal and allow domain-specific structures to retain their own assumptions.
- **No universal dynamics type:** discrete, continuous, stochastic, event-driven and hybrid systems may share interfaces, but must not be collapsed into a false equivalence.
- **Open systems are first-class:** model system/environment exchange and boundary conditions explicitly.
- **Identity is not enclosure:** do not equate system identity with a fixed spatial region or a closed set of components.
- **Proof is conditional:** theorem statements must expose assumptions; proofs do not validate empirical premises.
- **Measurement is not state:** distinguish latent model variables, observables, measurement maps, noise and inference.
- **Uncertainty is typed:** distinguish probabilistic variation, epistemic uncertainty, parameter ranges and logical nondeterminism.
- **Dimensional discipline:** preserve units, dimensions, conserved quantities and the distinction between energy and information.
- **No speculative universality:** substrate-neutral names do not make a definition universal; generality requires examples and counterexample analysis.
- **Risk-proportionate formal methods:** prioritise kernel-checked proofs for foundational invariants and bridges; use tests, review and explicit assurance arguments where formal proof is not proportionate.
- **No scope creep:** numerical simulation engines, broad biological domain catalogues and CX-specific implementation remain outside this increment unless a narrowly necessary example is approved.

## 4. Scope

### Included

- Audit and stabilise the existing public BioLib API and exact Lean/Mathlib dependency graph.
- Review the existing state-space, transition, reachability and invariant abstractions against established mathematical literature and Mathlib.
- Define system identity, admissible states, boundaries, environments, ports/interfaces and exchange semantics.
- Define interaction and compositional constructions, with proofs for the properties actually claimed.
- Establish distinct interfaces for discrete, continuous, stochastic and hybrid dynamics, including explicit assumptions and safe interoperability points.
- Assess and formalise appropriate topological, metric, graph and spatial abstractions where they are needed by the selected examples.
- Define observables and measurement maps; distinguish model state from evidence and noisy observations.
- Formalise carefully bounded physical/informational interfaces: conservation and transfer, energy accounting, reaction processes, information-bearing states and communication channels.
- Develop a precise first treatment of invariants, reachability, viability regions and persistence.
- Produce at least two vertical examples from distinct model classes, preferably (a) reaction/transport or open reaction systems and (b) information-bearing or regulatory systems. Final selection must follow the upstream and literature audit.
- Add theorem-level tests, executable examples where appropriate, scientific references, API documentation and reproducibility records.
- Audit imported theorem assumptions, axioms, proof holes, licences, provenance and dependency compatibility.
- Update the project architecture, roadmap, evidence register and programme status from actual results.

### Excluded

- A universal formal definition or necessary-and-sufficient criterion for life.
- Exhaustive formalisation of metabolism, genetics, neuroscience, morphogenesis, ecology, evolution or every other biological domain.
- A general-purpose simulator, numerical solver, differentiable-programming stack or performance benchmark suite.
- Assuming all systems are finite, deterministic, differentiable, spatially embedded, Euclidean, three-dimensional or carbon-based.
- Treating information as energy, or treating every information measure as interchangeable.
- Treating correlation as causation or model fit as causal identification.
- Importing CRNT-Lean or GRN-Lean before their compatibility, theorem and dependency gates pass.
- Copying code from sources without compatible licensing.
- Adding abstractions solely to anticipate hypothetical future use.

## 5. Work packages and milestones

### M0 — Baseline, audit and mathematical coverage map

**Purpose:** establish exactly what exists and what can safely be built upon.

Tasks:
- [ ] Verify a clean checkout build of all public and test roots on the pinned Lean/Mathlib graph.
- [ ] Verify the Physlib adapter and direct-use tests; resolve any build failures.
- [ ] Reconcile the actual repository state with BGN-PI-0002; do not treat queued workflows as passing evidence.
- [ ] Inventory every public BioLib declaration, its semantic role, dependencies and intended stability.
- [ ] Audit production and test sources for `sorry`, `admit`, unexpected axioms, unsafe declarations and unreviewed theorem assumptions.
- [ ] Map Mathlib and upstream coverage for each proposed topic; identify reuse, gaps and duplication risks.
- [ ] Produce a source-backed mathematical coverage matrix with explicit defer/reject decisions.

Exit criteria:
- Reproducible baseline build and test evidence exists.
- Every existing public declaration is accounted for.
- The coverage matrix identifies the minimal additions needed for the selected vertical examples.
- No unresolved baseline defect is concealed by later work.

### M1 — Core system semantics: identity, state, boundary and environment

**Purpose:** give the word “system” a precise and useful mathematical meaning without imposing a physical substrate.

Tasks:
- [ ] Review and refine state-space and admissibility definitions.
- [ ] Specify system identity across state evolution; distinguish identity, state equality and observational equivalence.
- [ ] Specify static and dynamic boundaries, including open, closed and isolated-system distinctions where meaningful.
- [ ] Define environment state and system/environment coupling through explicit interfaces or exchange relations.
- [ ] Represent nested or overlapping systems only where their semantics can be stated precisely.
- [ ] State and prove basic well-formedness and preservation properties.

Exit criteria:
- Definitions distinguish a system, its state, its boundary and its environment.
- No fixed geometry, finite component set or closed-system assumption is silently imposed.
- At least one open-system example exercises the interfaces.

### M2 — Interaction, interfaces and composition

**Purpose:** make composability a proved property rather than an architectural aspiration.

Tasks:
- [ ] Specify interaction relations and system interfaces/ports.
- [ ] Define the selected product, coupling, network and hierarchical composition constructions.
- [ ] State compatibility conditions for composing systems with shared resources or environmental state.
- [ ] Prove relevant preservation results for admissibility and invariants under composition.
- [ ] Distinguish composition of representations from physical interaction and causal influence.
- [ ] Document when composition is undefined or requires additional assumptions.

Exit criteria:
- At least two composition constructions have explicit semantics.
- At least one non-trivial theorem demonstrates a property preserved under a supported composition.
- Counterexamples or limitations are recorded for unsupported composition assumptions.

### M3 — Dynamical regimes and mathematical space

**Purpose:** support multiple modes of change without conflating their semantics.

Tasks:
- [ ] Establish a discrete transition/dynamics interface and its relationship to the existing reachability core.
- [ ] Specify continuous-time dynamics through appropriate Mathlib/upstream structures; state existence, uniqueness and regularity assumptions rather than assuming them.
- [ ] Specify stochastic dynamics at the correct level of abstraction, keeping probability assumptions explicit.
- [ ] Specify hybrid/event-driven dynamics and the conditions under which continuous and discrete transitions interact.
- [ ] Review topology, metric spaces, graphs and spatial embeddings for the selected use cases.
- [ ] Define safe bridges between regimes only where a mathematical mapping can be stated and proved.
- [ ] Record deferred areas where Mathlib or upstream coverage is insufficient.

Exit criteria:
- At least two distinct dynamical regimes are represented and tested.
- Their semantic differences and assumptions are documented.
- No blanket equivalence between transition systems, ODEs, stochastic processes or hybrid systems is asserted.

### M4 — Observables, measurement, uncertainty and causality

**Purpose:** connect formal models to scientific inquiry without confusing the model with the world.

Tasks:
- [ ] Define observable quantities and measurement maps from model state to observation spaces.
- [ ] Distinguish latent state, observation, measurement process, noise and inferred parameter.
- [ ] Specify uncertainty categories: probabilistic variation, epistemic uncertainty, parameter bounds and nondeterminism.
- [ ] Establish dimensional/unit conventions for physical quantities and conversions.
- [ ] Define the intended causal vocabulary and distinguish structural causal assumptions, interventions and statistical association.
- [ ] Document identifiability and observability as distinct properties; formalise only bounded results with justified assumptions.
- [ ] Connect formal objects to evidence-register identifiers and reproducibility records without making the evidence database part of mathematical truth.

Exit criteria:
- A worked example demonstrates state-to-observation mapping with uncertainty.
- The model does not silently equate hidden state with measured data.
- Causal claims and parameter-identification claims expose their assumptions.

### M5 — Physical and informational process interfaces

**Purpose:** formalise the interfaces through which systems exchange, transform and constrain matter, energy and information.

Tasks:
- [ ] Audit Physlib and other upstream coverage for the specific mathematical structures needed.
- [ ] Specify resource and quantity flows, conservation and balance laws at an appropriate abstract level.
- [ ] Specify energy/work/heat and thermodynamic quantities without assuming equilibrium or closed-system conditions universally.
- [ ] Specify reaction/process networks using upstream CRNT definitions if and only if the compatibility and theorem gates pass; otherwise preserve a documented integration boundary.
- [ ] Specify information-bearing states, transformations and communication channels with explicit alphabet, channel and probability assumptions.
- [ ] Keep information measures and physical energy quantities dimensionally and semantically distinct.
- [ ] Add only bridges whose interpretation and mathematical strength can be proved.

Exit criteria:
- At least one physical/resource-flow example and one information-process example use the common system interfaces.
- Conservation, balance or channel properties are stated with all assumptions.
- No unverified upstream result is represented as a BioLib theorem.

### M6 — Persistence, viability and self-maintenance

**Purpose:** formalise selected properties relevant to living organisation while avoiding a premature definition of life.

Tasks:
- [ ] Define invariant sets and forward invariance with clear discrete/continuous scope.
- [ ] Define reachability and bounded reachability properties where useful.
- [ ] Define viability regions and conditions for remaining within them.
- [ ] Define persistence for a specified model class and time notion; do not use one definition indiscriminately across domains.
- [ ] Investigate resource-constrained self-maintenance as a relation between internal processes, environmental exchange and continued viability.
- [ ] Distinguish persistence of a state, persistence of an organisation and persistence through reproduction or lineage.
- [ ] Treat autonomy, adaptation and emergence as research concepts requiring separate operational definitions, not as labels inferred from a theorem name.

Exit criteria:
- At least two of invariant preservation, viability and persistence have machine-checked results for a specified model class.
- A self-maintenance example states its resource and environmental assumptions.
- No result is advertised as a universal criterion for life.

### M7 — Vertical integration, independent review and foundation release gate

**Purpose:** prove that the foundation is useful, composable, reproducible and honestly described.

Tasks:
- [ ] Complete at least two distinct vertical examples using the same general foundations but materially different domain semantics.
- [ ] Demonstrate a non-trivial cross-module composition and identify what cannot be composed.
- [ ] Add tests for edge cases, degenerate cases, boundary conditions and assumptions.
- [ ] Generate or maintain public API documentation and worked examples.
- [ ] Run clean-checkout builds with the pinned dependency graph; verify the manifest and CI workflows.
- [ ] Publish declaration/proof-status and dependency/licence/provenance audits for relied-upon results.
- [ ] Review the mathematical specifications and scientific correspondence independently; record review findings and resolutions.
- [ ] Update README, architecture, roadmap, research register, website status and this programme's completion report.
- [ ] Tag a foundation release only after all release gates pass; otherwise report the exact remaining blockers.

Exit criteria:
- All mandatory work-package exit criteria are satisfied or explicitly deferred with rationale and owner.
- Clean build and test workflows pass for the exact release commit.
- No production proof holes or unreviewed axioms remain in the foundation surface.
- Every public foundational abstraction has semantics, assumptions, provenance and at least one use or a justified reason for inclusion.
- Two distinct vertical examples demonstrate meaningful reuse and composition.
- Independent review is recorded.
- Public project claims match the implemented and verified state.

## 6. Suggested vertical examples

The examples are validation instruments, not a commitment to complete those scientific domains.

| Candidate | Mathematical stress test | Required caution |
|---|---|---|
| Open reaction/transport system | State, environment exchange, reaction/process network, continuous or discrete dynamics, resource balance, invariant/viability | CRNT dependency remains gated; concentration state is not a reaction complex |
| Information-bearing or regulatory system | State transformations, discrete/network dynamics, observables, noisy communication or regulatory interaction | Do not equate a circuit design graph with its physical or kinetic realisation |
| Spatially distributed process | Topology/geometry, neighbourhood, local interaction, coupling and emergent global behaviour | Do not assume Euclidean 3D geometry is universal |

Select at least two after M0. Prefer examples that challenge different assumptions rather than two variants of the same model.

## 7. Deliverables

1. Reviewed mathematical coverage and reuse matrix.
2. Revised BioLib public architecture and semantic specifications.
3. Machine-checked core system, boundary, environment and composition foundations.
4. Explicit interfaces for selected dynamical regimes and mathematical spaces.
5. Observable/measurement and uncertainty foundations.
6. Physical/resource and informational-process interfaces.
7. Bounded viability/persistence results.
8. At least two cross-domain vertical examples.
9. Proof-status, axiom, dependency, licence and provenance audit.
10. Reproducible CI evidence, API documentation and independent review.
11. Updated roadmap, research records and a foundation-release decision.

## 8. Dependencies and sequencing

- BGN-PI-0002 supplies the upstream reuse decisions and intended Physlib/CRNT/GRN integration boundaries. Its outstanding verification must be resolved or explicitly dispositioned before any dependency is relied upon.
- M0 is a hard gate for production formalisation. Specification and literature review may proceed, but new public APIs must not be built on an unverified baseline.
- M1 precedes M2; M2 and M3 may proceed in bounded parallel work only after their shared semantics are agreed.
- M4 and M5 depend on stable state/environment/interface definitions.
- M6 depends on the relevant dynamics and resource semantics.
- M7 integrates and independently reviews the outputs of all prior work packages.
- If an upstream dependency cannot be migrated, document the boundary and continue only with a justified alternative; do not silently duplicate its theory.

## 9. Validation and assurance

For each foundational declaration or theorem, record:
- mathematical statement and semantic interpretation;
- assumptions, typeclass constraints and domain restrictions;
- source literature or upstream provenance;
- proof status and any axioms relied upon;
- relevant counterexamples and non-applicability conditions;
- tests or examples exercising the API;
- dependency and licence provenance where imported.

Validation must include Lean kernel checking, public and test-root builds, metadata checks, edge-case tests, dependency/manifest checks, scientific correspondence review and independent mathematical review. CI green is necessary for the release gate, but not sufficient evidence of scientific adequacy.

## 10. Risks and controls

| Risk | Control |
|---|---|
| Over-generalised abstractions | Require multiple materially different examples and counterexample analysis |
| Foundation becomes a catalogue of definitions | Require theorems, composition and use cases for every major abstraction |
| Dynamics regimes are conflated | Separate semantics; prove only explicit bridges |
| Terrestrial biology becomes an implicit template | Keep substrate-specific assumptions local to domain modules |
| Upstream migration blocks progress | Maintain explicit defer boundaries; do not copy code or theorem claims |
| Physical and information quantities are conflated | Preserve dimensions, units and semantic distinctions |
| Formal proof is mistaken for empirical truth | Maintain separate proof and evidence status |
| Scope expands without closure | Work-package exit criteria and explicit exclusions |
| Verification is overstated | Record exact commit, workflow, environment and result; queued is not passed |

## 11. Progress log

### 2026-12-31 — Increment established

- Added BGN-PI-0003 to address the remaining mathematical and engineering foundation gaps identified in the foundation review.
- Defined eight work packages from baseline audit through independent foundation-release review.
- Made composition and two materially different vertical examples mandatory evidence of generality.
- Explicitly separated system semantics, dynamics, measurement, physical processes, information and life-relevant properties.
- No BioLib implementation or CI result is claimed by this planning document. All work-package tasks begin unchecked; status must change only when supported by repository artefacts and verification evidence.

## 12. Completion report

To be completed only after M7 review. Record the exact release commit, build/test workflow runs, theorem/proof audit, independent review, accepted deferrals and remaining limitations. Do not mark the increment complete while any mandatory gate is unresolved.
