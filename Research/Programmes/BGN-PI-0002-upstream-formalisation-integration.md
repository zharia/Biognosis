# BGN-PI-0002 — Upstream Formalisation Reuse and BioLib Integration

- **Type:** Programme increment under BGN-RP-0001
- **Status:** Proposed for execution
- **Priority:** High
- **Owner:** Biognosis maintainers
- **Created:** 2026-12-30
- **Target branch:** main (no branch creation authorised or required)
- **Parent:** [BGN-RP-0001 — Biognosis Foundation and Ecosystem Integration](BGN-RP-0001-foundation.md)
- **Architecture authority:** [External Formalisation Integration Strategy](../../Documentation/Integration-Strategy.md)

## 1. Objective

Update BioLib's engineering and mathematical foundations to reuse existing Lean formalisation projects wherever their definitions, theorem APIs and semantics are suitable. Integrate compatible upstream libraries as dependencies, preserve upstream type identity, and add only the bridges or extensions required to make those libraries compose within BioLib.

The increment turns the existing ecosystem assessment into a bounded, verifiable implementation plan. It does not authorise broad biological formalisation or indiscriminate dependency adoption.

## 2. Desired outcome

At completion:

1. BioLib has a verified baseline build and reproducible dependency state.
2. Physlib has either been integrated through a minimal, pinned dependency or rejected/deferred with a documented technical reason.
3. CRNT-Lean has either been made compatible and integrated, or its exact blockers and upstream remediation path are recorded.
4. GRN-Lean has been assessed and, where feasible, integrated through a compatible CRNT-Lean dependency without duplicating its circuit or kinetic definitions.
5. The genetic-code formalisation has been traced to its source repository and licence, or its source-access limitation has been closed with an explicit no-code-reuse decision.
6. BioLib contains only narrowly scoped adapters, bridges and integration tests needed to demonstrate upstream reuse and composability. No duplicate upstream definitions are introduced.
7. Every dependency and reused theorem has traceable provenance, version, licence, assumptions and proof-status notes.

A deferred dependency is an acceptable outcome when a hard compatibility, licensing, maintenance or semantic gate cannot be satisfied. Silent duplication is not an acceptable workaround.

## 3. Governing implementation rules

- **Reuse first:** search upstream declarations before creating a new BioLib type or theorem.
- **Preserve identity:** import upstream types directly. Use aliases only as API conveniences; do not wrap or copy types without a semantic reason.
- **Bridge explicitly:** state whether a correspondence is an equivalence, embedding, projection, interpretation or partial mapping. Prove the claimed relationship.
- **Extend compositionally:** add biological, spatial, energetic or environmental semantics around an upstream object rather than replacing its core representation.
- **Keep assumptions local:** finite-species CRNT, Hill kinetics, LOICA circuit semantics and three-dimensional physical models must not become universal BioLib assumptions.
- **Inspect proofs:** record hypotheses, axioms, admitted results, noncomputable assumptions and the boundary between structural certificates and analytic conclusions for every imported theorem relied upon.
- **Pin dependencies:** use exact upstream revisions and a committed lake-manifest.json. No floating branch dependencies in reproducible builds.
- **One Mathlib graph:** do not accept a dependency graph that silently brings incompatible Mathlib revisions.
- **No speculative forks:** prefer upstream compatibility work. A temporary fork requires a separate decision, a narrowly defined patch set and an upstream contribution/exit plan.
- **No scope creep:** do not add biological domains, simulation engines, new numerical infrastructure or unrelated abstractions in this increment.

## 4. Scope

### Included

- Verify the current BioLib baseline and repair only issues blocking reproducible build/CI.
- Test Physlib as the first specialist dependency candidate at the existing Lean/Mathlib 4.37.1 pin.
- Assess and execute a bounded CRNT-Lean compatibility migration to the BioLib toolchain.
- Assess GRN-Lean compatibility through its pinned CRNT-Lean dependency.
- Locate and inspect the genetic-code formalisation source and licence.
- Create thin integration modules and tests only where required to prove upstream reuse and composability.
- Update Lake configuration and manifest, CI, documentation, references and programme progress.
- Record explicit adopt, defer or reject decisions for each candidate.

### Excluded

- Rewriting CRNT-Lean, GRN-Lean, Physlib or the genetic-code formalisation inside BioLib.
- Creating parallel BioLib definitions for existing upstream types solely for namespace consistency.
- Completing a theorem-by-theorem audit of every declaration in each upstream project; audit only declarations imported or relied upon in this increment, while recording broader audit needs.
- Formalising metabolism, genetics, gene regulation, morphogenesis, ecology, neural systems or other biological domains beyond the minimal integration examples.
- Changing BioLib's Lean or Mathlib version solely to accommodate one dependency without a separate compatibility decision and impact assessment.
- Adding the deprecated SciLean repository or adopting successor numerical libraries without a concrete approved use case.
- Introducing simulation, benchmarking, runtime interoperability or CX-specific implementation work.

## 5. Candidate order and decision gates

| Order | Candidate | Initial disposition | Integration gate |
|---|---|---|---|
| 0 | BioLib baseline | Required first | Clean checkout builds library and tests; CI green; manifest reproducible |
| 1 | Physlib | First dependency experiment | Matching Lean/Mathlib 4.37.1; curated target; minimal imports build; licence and module scope checked |
| 2 | CRNT-Lean | Highest-value biological dependency | Compatible Lean/Mathlib graph; core Complex/Reaction/Network APIs compile; imported theorem assumptions reviewed |
| 3 | GRN-Lean | Dependent specialist integration | Compatible with selected CRNT-Lean revision; LOICA/Hill APIs compile; no competing BioLib circuit types |
| 4 | Genetic-code formalisation | Source recovery and reuse decision | Exact repository, source revision, licence and Lean migration path verified |
| Deferred | SciLean successors | Not in implementation scope | Revisit only under a separately approved numerical-computing requirement |

A candidate passes only when all applicable gates pass. A README claim, successful package resolution or isolated compilation is not sufficient evidence of full integration.

## 6. Milestones

### M0 — Baseline reproducibility

**Purpose:** establish a trustworthy starting point before changing dependencies.

Tasks:
- [ ] Inspect current main head, lean-toolchain, lakefile.toml, lake-manifest.json presence and CI state.
- [ ] Obtain a successful clean build of BioLib and BioLibTests using the pinned Lean version.
- [ ] Resolve CI failures or transient workflow configuration defects; distinguish infrastructure failures from Lean failures.
- [ ] Generate and commit the Lake manifest from the resolved baseline.
- [ ] Record exact baseline commit, Lean version, Mathlib revision and CI run.

Exit criteria:
- [ ] Clean checkout build succeeds.
- [ ] CI succeeds for the exact recorded commit.
- [ ] Manifest is present and reproducible.
- [ ] No production sorry or admit introduced.

### M1 — Physlib integration

**Purpose:** establish the first specialist dependency using the already aligned toolchain.

Tasks:
- [ ] Inspect Physlib package targets and selected modules at the reviewed upstream commit.
- [ ] Add Physlib as a pinned dependency only if its curated target resolves against BioLib's Lean/Mathlib 4.37.1 graph.
- [ ] Import the smallest useful representative module set; do not import the full package through BioLib.lean.
- [ ] Build the library and tests from a clean checkout with cache and without cache where practical.
- [ ] Add one minimal integration test demonstrating direct use of an upstream declaration; do not create a biological theory merely to exercise the dependency.
- [ ] Record exact imported modules, upstream commit, licence, dependency graph and any namespace/API concerns.

Exit criteria:
- [ ] Dependency resolves to one coherent Mathlib revision.
- [ ] Selected imports and BioLib tests build.
- [ ] The upstream declaration is used directly; no duplicate local physical definition is introduced.
- [ ] CI passes and the manifest pins the exact revision.

Decision: adopt, defer or reject Physlib with evidence. Do not keep an unused dependency.

### M2 — CRNT-Lean compatibility and integration

**Purpose:** make the established chemical reaction network formalisation reusable from BioLib.

Tasks:
- [ ] Retrieve the exact reviewed CRNT-Lean revision and its package configuration.
- [ ] Compare Lean/Mathlib API changes between its declared 4.34.0 baseline and BioLib's 4.37.1 baseline.
- [ ] Build CRNT-Lean independently at its original revision to establish its baseline.
- [ ] Attempt a controlled migration to the BioLib toolchain; record source changes and classify each as mechanical, API-related or semantic.
- [ ] Check whether the migrated dependency can coexist with Physlib without duplicate or incompatible Mathlib revisions.
- [ ] Compile direct-use checks for CRNT.Complex, CRNT.Reaction and CRNT.Network.
- [ ] Inspect the declarations and theorem hypotheses actually imported or relied upon, including relevant axioms, proof holes and restricted theorem frontiers.
- [ ] Add a minimal BioLib bridge only if required to connect CRNT objects to existing BioLib state/system abstractions.
- [ ] Prove only the exact correspondence claimed by the bridge; do not assert equivalence where only a projection or interpretation exists.

Exit criteria:
- [ ] CRNT-Lean builds on the selected compatible revision/toolchain.
- [ ] Core definitions retain their upstream identity.
- [ ] Imported theorem assumptions and proof status are documented.
- [ ] Any BioLib bridge has explicit semantics and kernel-checked tests/theorems.
- [ ] CI and clean manifest-based build pass.

Decision: adopt a pinned compatible upstream revision, defer pending upstream migration, or reject direct dependency with a recorded reason. Do not copy CRNT declarations into BioLib as a compatibility shortcut.

### M3 — GRN-Lean compatibility and integration

**Purpose:** reuse the specialist gene-regulatory circuit and Hill-kinetic formalisation without making its LOICA-oriented design universal.

Tasks:
- [ ] Establish the exact GRN-Lean baseline and its pinned CRNT-Lean revision.
- [ ] Determine whether GRN-Lean can migrate against the CRNT-Lean revision selected in M2.
- [ ] Identify Lean/Mathlib API changes and classify required modifications.
- [ ] Build the GRN package and inspect the public interfaces used by BioLib.
- [ ] Check the semantics and proof boundaries of the LOICA design model, signed interaction graph, certificates and Hill-kinetic dynamics.
- [ ] Integrate only the modules required for direct reuse; retain the specialist model's original namespace and type identity.
- [ ] Add a thin BioLib adapter only where a demonstrated composition use case requires it.
- [ ] Record whether upstream contribution is preferable to maintaining a BioLib-specific patch.

Exit criteria:
- [ ] GRN-Lean builds against the selected compatible CRNT-Lean/Mathlib graph, or a precise blocker is documented.
- [ ] No duplicate BioLib LOICA/GRN/Hill definitions are introduced.
- [ ] The model's scope and assumptions remain explicit.
- [ ] CI and clean manifest-based build pass for an adopted dependency.

Decision: adopt, defer or reject, with a dependency and maintenance rationale.

### M4 — Genetic-code source recovery

**Purpose:** establish whether code-level reuse is legally and technically possible.

Tasks:
- [ ] Search the cited authors' and ATOMS Lab's public repositories for the exact formalisation.
- [ ] Confirm repository identity with the paper/authors and verify that it contains the definitions and theorems described in the preprint.
- [ ] Inspect the source licence and attribution requirements.
- [ ] Record its Lean/Mathlib pin, package structure, build instructions and source revision.
- [ ] Compare its definitions for bases, codons, amino acids, transcription, translation, replication and mutation with BioLib's intended use.
- [ ] If compatible, build a minimal isolated integration test and evaluate migration effort.
- [ ] If source or licence cannot be verified, retain the paper as a citation only and prohibit copying source code.

Exit criteria:
- [ ] Exact source and licence verified, with a reuse/defer decision; or
- [ ] A documented source-recovery failure and explicit paper-only decision is recorded.
- [ ] No unlicensed or unattributed code is imported.

### M5 — Consolidation, documentation and release gate

**Purpose:** leave BioLib with a coherent and maintainable integration state.

Tasks:
- [ ] Consolidate dependency versions and remove unused or failed experimental dependencies.
- [ ] Verify the complete Lake manifest and clean-checkout build.
- [ ] Run CI for all library and test roots.
- [ ] Check for duplicate or shadow definitions introduced during the increment.
- [ ] Add an upstream provenance record for every adopted package and important imported API.
- [ ] Update the integration matrix with final decisions, exact revisions, imported modules, licences and known limitations.
- [ ] Update architecture, formalisation standards, roadmap, reference catalogue and this programme's progress log.
- [ ] Record deferred items and any upstream issues/patches required.
- [ ] Produce a concise final report mapping each acceptance criterion to a commit, CI run or explicit deferral.

Exit criteria:
- [ ] Every candidate has a final evidence-backed decision.
- [ ] Every adopted dependency is pinned, used, licensed and documented.
- [ ] No unneeded dependency remains.
- [ ] Clean build and CI pass for the final commit.
- [ ] No duplicate upstream definitions were introduced.
- [ ] Outstanding work is explicitly transferred to a future programme or recorded as deferred.

## 7. Sprint plan

Sprints are outcome-based and may span multiple work sessions. Complete them in order; do not begin downstream integration while a prerequisite gate is unresolved.

| Sprint | Milestone | Bounded work | Deliverable / exit condition |
|---|---|---|---|
| S0 | M0 | Baseline inspection, clean build, CI and manifest | Reproducible baseline commit and green CI |
| S1 | M1 | Physlib package resolution, minimal imports and tests | Adopt/defer/reject decision with build evidence |
| S2 | M2 | CRNT 4.34.0 baseline and 4.37.1 migration assessment | Migration report, classified changes and compatibility decision |
| S3 | M2 | CRNT migration, direct API tests and theorem-scope review | Pinned CRNT integration or evidence-backed deferral |
| S4 | M3 | GRN dependency-chain and toolchain migration assessment | Compatible dependency graph or exact blocker report |
| S5 | M3 | GRN direct-use tests, semantic review and integration decision | Pinned GRN integration or evidence-backed deferral |
| S6 | M4 | Genetic-code source and licence recovery | Verified source reuse decision or explicit paper-only outcome |
| S7 | M5 | Consolidation, duplicate-definition audit, documentation and final CI | Final acceptance report and clean reproducible build |

## 8. Validation and quality protocol

For every adopted package:

1. Record upstream URL, exact commit, licence, Lean version, Mathlib revision and package target.
2. Build the upstream package at its unmodified baseline where possible.
3. Build the selected revision in BioLib's dependency graph.
4. Compile a minimal direct-use example for each important imported definition.
5. Inspect the exact imported theorem statements and their hypotheses.
6. Record axioms, sorryAx, admitted results, noncomputable assumptions and any external trust boundary relevant to relied-upon results.
7. Distinguish a structural certificate from the theorem that interprets it analytically or empirically.
8. Test the public and test roots from a clean checkout.
9. Confirm the manifest pins exact revisions and that CI builds the same graph.
10. Check that no local duplicate type shadows the upstream type.

For every bridge:

- State its direction and mathematical strength.
- State any loss of information.
- State the domain and assumptions.
- Prove the stated correspondence in Lean.
- Add a test or example showing intended composition.
- Cite the upstream definitions and theorem dependencies.

A successful build proves type-checking under the declared assumptions; it does not establish biological adequacy or empirical truth.

## 9. Risks and mitigations

| Risk | Consequence | Mitigation |
|---|---|---|
| Lean/Mathlib version incompatibility | Dependency cannot join BioLib graph | Controlled migration; one Mathlib revision; defer rather than duplicate |
| Upstream API changes | Fragile adapters | Pin commits; isolate imports; document migration |
| Upstream project maintenance stalls | Long-term dependency burden | Assess activity and ownership; keep integration thin; define exit strategy |
| Theorem assumptions misunderstood | Unsound scientific interpretation | Declaration-level review for relied-upon results |
| Duplicate local abstractions | Fragmented ecosystem and conversion burden | Search-before-define rule and duplicate-definition audit |
| Licence/source uncertainty | Unlawful or untraceable reuse | Verify exact licence and provenance before source import |
| Scope creep into biology or simulation | Delayed integration and unclear acceptance | Restrict work to dependency integration and minimal proof of composition |
| Temporary fork becomes permanent | Maintenance divergence | Prefer upstream PR/patch; require explicit fork decision and retirement plan |

## 10. Dependencies and hand-offs

- Depends on the BioLib package and CI established by BGN-RP-0001 M0.
- Uses the ecosystem findings and policies in Documentation/Integration-Strategy.md.
- Does not supersede BGN-RP-0001; it executes the integration workstream beneath its M2 milestone and supplies evidence for M3/M4 domain selection.
- Successful completion informs the first biological-domain programme. It does not itself authorise a full chemistry, genetics or gene-regulation formalisation programme.
- Any required change to the Lean/Mathlib baseline must be recorded as a separate architecture decision before implementation.

## 11. Progress log

### 2026-12-30 — Programme increment drafted

- Defined the bounded objective: integrate and reuse upstream formalisation projects rather than reimplement their definitions.
- Established ordered candidate sequence: baseline, Physlib, CRNT-Lean, GRN-Lean, genetic-code source recovery.
- Defined six milestones (M0–M5), eight outcome-based sprints (S0–S7), hard dependency gates, acceptance criteria and validation protocol.
- Explicitly excluded broad biological formalisation, numerical/simulation infrastructure and unverified code reuse.
- No package dependencies or Lean source files are changed by this planning increment.
- Implementation status remains **not started**; all future completion claims require build/test/CI evidence.

## 12. Completion report template

At completion, replace this section's pending status with a concise report containing:

- Final commit SHA and CI run URL.
- Adopted dependencies with exact commits, licences and imported modules.
- Per-candidate adopt/defer/reject decisions and supporting evidence.
- Bridge modules and theorem references, including their assumptions.
- Clean-build commands and outcomes.
- Duplicate-definition audit result.
- Outstanding upstream issues and deferred work.

Do not mark the increment complete while any mandatory acceptance criterion is unverified.
