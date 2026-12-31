# BGN-RP-0001 — Biognosis Foundation and Ecosystem Integration

- Status: Active
- Priority: Foundational
- Owner: Biognosis maintainers
- Started: 2026-12-30

## Objective

Establish Biognosis as a rigorous scientific and mathematical monorepo, with BioLib as its primary Lean 4 library. Determine how existing Lean formalisation efforts in mathematical biology should inform the architecture, then develop a defensible path toward reusable mathematical foundations for living systems.

**Current foundation-completion increment:** [BGN-PI-0003 — Mathematical Foundations and Compositional Core](BGN-PI-0003-mathematical-foundations-and-compositional-core.md) has delivered a compositional, machine-checked core and passed its full CI, source, dependency and axiom audits. An external independent mathematical review remains before foundation release. BGN-PI-0002 remains the upstream-reuse predecessor; its outstanding CRNT-Lean/GRN-Lean migration decisions remain separate and must be reconciled before those dependencies are relied upon.

## Central question

What mathematical abstractions and formal interfaces are required to describe living systems across different physical substrates, organisational scales and dynamical regimes, without presupposing terrestrial biological particulars?

## Scope

Included: repository, package and CI foundation; scientific literature and evidence infrastructure; ecosystem audit and integration decisions; substrate-neutral systems foundations; research governance and reproducibility; architecture for subsequent biological domain programmes.

Excluded: exhaustive formalisation of all biology; implementation of every biological domain; a universal definition of life; CX-specific simulation implementation; numerical simulation infrastructure before a concrete use case and validation design exist.

## Milestones

### M0 — Repository and engineering foundation
**Status:** Initial implementation committed; verification outstanding.

- [x] Establish Biognosis/BioLib identity.
- [x] Add README, contribution guidance, citation metadata and licence context.
- [x] Pin Lean and Mathlib; establish Lake package.
- [x] Add substrate-neutral state and transition foundations.
- [x] Add CI build and metadata validation.
- [ ] Verify CI on GitHub Actions and correct any build failures.
- [ ] Add release and documentation-generation conventions after first stable API.

Acceptance: clean build and CI success; documented commands; no production proof holes.

### M1 — Scientific knowledge infrastructure
**Status:** Initial schema established; review and expansion outstanding.

- [x] Create reference catalogue schema and initial ecosystem references.
- [x] Create evidence register and separate scientific/formalisation statuses.
- [x] Establish glossary and ontology notes.
- [ ] Expand bibliography with primary sources for foundational mathematics and biological domains.
- [ ] Add claim-to-reference review and provenance validation.
- [ ] Add reproducibility record template.
- [ ] Review initial claim entries for source adequacy and status calibration.

Acceptance: metadata validates; stable IDs; pilot claims have adequate source and limitation records.

### M2 — Ecosystem integration
**Status:** Ecosystem assessment documented; implementation is assigned to [BGN-PI-0002 — Upstream Formalisation Reuse and BioLib Integration](BGN-PI-0002-upstream-formalisation-integration.md).

- [x] Record CRNT-Lean, GRN-Lean, genetic-code formalisation, Mathlib, Physlib and SciLean.
- [x] Review CRNT-Lean architecture, core definitions, documented theorem scope, licence and declared toolchain; full declaration-level axiom audit remains outstanding.
- [x] Review GRN-Lean core interfaces, LOICA-specific semantics, licence and relationship to CRNT-Lean; full theorem audit remains outstanding.
- [x] Review genetic-code preprint semantics and reported toolchain; exact source repository and code licence remain unverified.
- [x] Assess Mathlib coverage before creating new foundations.
- [x] Assess Physlib and legacy SciLean status, relevant modules, licences and toolchain compatibility.
- [x] Produce integration matrix and explicit depend / bridge / extend / cite / defer decisions in Documentation/Integration-Strategy.md.

Acceptance: every candidate has technical assessment; no dependency without a recorded decision.

### M3 — General mathematical foundations
**Status:** Implementation complete and CI-verified under [BGN-PI-0003](BGN-PI-0003-mathematical-foundations-and-compositional-core.md); external independent review remains a release gate.

- [x] Define substrate-neutral state-space abstraction.
- [x] Define transition system and reachability.
- [x] Prove preservation of a one-step invariant along reachability.
- [x] Review definitions against established mathematical systems literature.
- [x] Specify boundary and environment semantics.
- [x] Specify interactions and composition.
- [x] Specify observables and measurement abstractions.
- [x] Evaluate discrete, continuous, stochastic and hybrid dynamics interfaces.
- [x] Add tests and documentation for accepted abstractions.

Acceptance: abstractions are composable and exercised in distinct resource, signal, open-system and information-channel models; semantics and assumptions documented. The implementation and machine-checking gates passed in CI run [53031221308](https://github.com/zharia/Biognosis/actions/runs/53031221308); independent external review remains a foundation-release gate.

### M4 — Initial biological domains
**Status:** Not started; domain selection follows M2/M3 and the vertical-example selection in BGN-PI-0003.

Candidates: chemical species and reaction networks; molecular information and sequence transformations; gene regulation; energy and thermodynamic constraints; persistence, viability and adaptation.

Acceptance: each domain has bounded programme, source-backed specification, explicit formal semantics and tests. Existing work assessed before reimplementation.

### M5 — Integrated research and release
**Status:** Not started.

Deliverables: cross-domain examples; documentation and API reference; reproducibility and release process; publication-quality descriptions; external review and archival citation.

Acceptance: release claims match reviewed artefacts; dependency and axiom audits available; versioned release rebuilds cleanly.

## Sprint plan

Sprints are deliverable-bounded rather than calendar-bound.

| Sprint | Focus | Exit condition |
|---|---|---|
| S0 | Repository bootstrap | M0 baseline, package and CI present |
| S1 | Scientific metadata | Reference and claim schemas validate |
| S2 | Ecosystem audit | Candidate assessment matrix and decisions |
| S3 | Foundational systems | State, transition and invariant API reviewed |
| S4 | Boundary and interaction semantics | Specification and candidate models reviewed |
| S5 | Dynamics and observables | Interfaces specified and tested |
| S6 | Domain selection | First biological domain programme approved |
| S7 | Integration and release readiness | Cross-domain validation and release gates satisfied |

## Validation

Lean kernel build for all public and test roots; no `sorry` or `admit` in production; axiom review for important results; metadata validation; scientific review of model correspondence; reproducible build and documented toolchain; explicit distinction between proof and empirical validation.

## Risks

| Risk | Mitigation |
|---|---|
| Reimplementing existing formal work | M2 ecosystem audit before domain expansion |
| Over-generalised abstractions | Require concrete model classes and semantic review |
| Empirical claims overstated by formal proofs | Independent evidence and formalisation status axes |
| Toolchain churn | Pin versions; update deliberately with CI verification |
| Scope expansion | Milestone gates and explicit exclusions |
| Literature catalogue becomes a link dump | Atomic claims, source notes and provenance |

## Progress log

### 2026-12-30 — Initial repository establishment

- Repository created at `zharia/Biognosis`.
- Confirmed public repository, default branch `main`, Apache-2.0 licence and initially empty tree apart from licence.
- Established Biognosis/BioLib identity.
- Added initial documentation, Lean package scaffold, evidence/reference metadata, research plan and CI.
- Initial Lean abstractions are intentionally modest; no biological domain formalisation is claimed.
- Remaining immediate verification: GitHub Actions execution and correction of any build or metadata issues.

## Outstanding questions

- Which existing CRNT and gene-regulatory definitions should be reused, adapted or independently formalised?
- What mathematical semantics best describe boundaries and system identity when boundaries are dynamic or scale-dependent?
- How should uncertain empirical parameters and model uncertainty be represented without conflating them with logical nondeterminism?
- Which initial domain best tests the general foundations while adding reusable scientific value?


### 2026-12-30 — Specialist library reuse assessment

- Inspected current repository metadata, toolchain pins, package manifests and representative source modules for CRNT-Lean, GRN-Lean and Physlib.
- Confirmed CRNT-Lean's core chemical abstractions: Complex S = S → ℕ, Reaction S as source/target complexes, and Network S as a finite indexed family of reaction channels. Recorded the finite-species and separation-of-structure-from-kinetics boundaries.
- Confirmed GRN-Lean's LOICA-oriented design object, signed interaction graph, structural certificates and reuse of CRNT-Lean dynamical/matrix results. Recorded that this is a specialist circuit representation, not a universal gene-regulatory ontology.
- Confirmed Physlib currently declares Lean/Mathlib 4.37.1, matching BioLib. Inspected representative Maxwell-equation, thermodynamic-flow, phase-space and wave-equation modules.
- Confirmed legacy SciLean is explicitly deprecated; successor projects require independent review.
- Inspected the genetic-code preprint. The paper reports Lean 4.17.0-rc1 and points to an ATOMS Lab GitHub organisation without identifying a specific source repository in the accessible methods text; code-level reuse and licence remain unverified.
- Added Documentation/Integration-Strategy.md and linked it from the architecture, ecosystem landscape, formalisation standards and README.
- Updated the roadmap and scientific reference catalogue.
- No specialist package has been added to lakefile.toml. Physlib is the first candidate for a minimal integration experiment; CRNT-Lean and GRN-Lean remain blocked on toolchain compatibility.
- This is a technical/API and repository assessment, not a complete theorem-by-theorem proof audit. The outstanding theorem/axiom audits and dependency build experiments remain explicit work.


### 2026-12-30 — Upstream integration programme increment created

- Added BGN-PI-0002 as the bounded implementation plan for upstream formalisation reuse.
- Registered the increment in the research programme index and linked it from the roadmap and parent programme.
- The increment defines six milestones (baseline, Physlib, CRNT-Lean, GRN-Lean, genetic-code source recovery, consolidation) and eight outcome-based sprints.
- No dependencies or Lean source files were changed in this planning step. Implementation remains not started pending execution of S0.


### 2026-12-31 — BGN-PI-0002 implementation

- Executed the upstream-reuse increment: Physlib is pinned and integrated through a narrow adapter; its upstream type identity is covered by test examples.
- Added an isolated CI migration probe for CRNT-Lean 4.34.0 → 4.37.1 and, dependent on that result, GRN-Lean 4.31.0 → 4.37.1.
- Recovered the ATOMSLab/LeanGenetics source repository; no licence is declared, so code reuse is deferred pending explicit permission.
- Updated the integration strategy, architecture, standards, roadmap, reference catalogue and programme evidence. See [BGN-PI-0002 execution results](../../Documentation/Integration-Results-BGN-PI-0002.md).
- Final acceptance remains contingent on green CI for the final commit; queued runs are not counted as verification.

### 2026-12-31 — Upstream reuse evidence and CI gate

- Upstream baseline CI is green for reviewed CRNT-Lean commit `7386777488a41efd92e6abc2bccf889fb611660e` ([run 41677887006](https://github.com/marpaia/crnt-lean/actions/runs/41677887006)), GRN-Lean commit `070ba8da6a09bdc4b0550396c61611668768bc0b` ([run 29940342145](https://github.com/marpaia/grn-lean/actions/runs/29940342145)), and Physlib commit `cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39` ([run 52771798054](https://github.com/leanprover-community/physlib/actions/runs/52771798054)).
- BioLib adopts Physlib narrowly; CRNT/GRN migration probes are isolated and do not modify upstream repositories. Genetic-code source reuse remains blocked by absent licensing.
- The seven-file BioLib Lean source audit found no `sorry`, `admit` or duplicate declaration names.
- BioLib's own CI remains queued without runner assignment during GitHub's reported Actions dispatch incident. The programme is not considered fully verified until clean build and integration workflows complete.
