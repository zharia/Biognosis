# BGN-PI-0002 — Upstream Formalisation Reuse and BioLib Integration

- **Type:** Programme increment under BGN-RP-0001
- **Status:** Implementation complete; final CI verification blocked by GitHub Actions runner-assignment incident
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
- [x] Inspect current main head, lean-toolchain, lakefile.toml, lake-manifest.json presence and CI state.
- [ ] Obtain a successful clean build of BioLib and BioLibTests using the pinned Lean version (CI pending; no local Lean/Lake executable available).
- [ ] Resolve any CI failures or transient workflow configuration defects after the queued verification workflows execute.
- [x] Create and commit a Lake manifest from the exact Physlib 4.37.1 lock graph, locking Mathlib and all transitive revisions; Lake's clean-checkout acceptance check remains pending.
- [x] Record the baseline source head (`d1eefa1070d944a102c4466b88c29c9acaf9babb`), Lean 4.37.1 and Mathlib v4.37.1; final build evidence remains pending.

Exit criteria:
- [ ] Clean checkout build succeeds.
- [ ] CI succeeds for the exact recorded commit.
- [ ] Manifest is committed and all upstream revisions are exact; clean-checkout reproducibility is still pending CI.
- [x] No production `sorry` or `admit` introduced; all seven Lean files were scanned.

### M1 — Physlib integration

**Purpose:** establish the first specialist dependency using the already aligned toolchain.

Tasks:
- [x] Inspect Physlib package targets and selected FluidDynamics module at reviewed commit `cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39`.
- [x] Add Physlib as a pinned dependency at the exact 4.37.1-compatible revision; its curated `Physlib` target is selected, not `PhyslibAlpha` or `QuantumInfo`.
- [x] Import only `Physlib.FluidDynamics.Basic` through `BioLib.Integration.Physlib`; do not import the package root through `BioLib.lean`.
- [ ] Build the library and tests from a clean checkout with cache and without cache where practical (final CI run pending).
- [x] Add direct-use integration tests checking definitional identity of the upstream mass-density and scalar-field types.
- [x] Record exact imported modules, upstream commit, Apache-2.0 licence, locked dependency graph and namespace/API boundaries in the integration results.

Exit criteria:
- [x] The committed Lake graph contains one Mathlib revision (`58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`) shared by the exact Physlib 4.37.1 lock graph; runtime resolution remains CI-gated.
- [ ] Selected imports and BioLib tests build.
- [x] Physlib's `MassDensity` and `VelocityField` declarations are used through direct aliases; no duplicate physical structure is introduced.
- [ ] CI passes and the manifest pins the exact revision.

Decision: adopt, defer or reject Physlib with evidence. Do not keep an unused dependency.

### M2 — CRNT-Lean compatibility and integration

**Purpose:** make the established chemical reaction network formalisation reusable from BioLib.

Tasks:
- [x] Retrieve reviewed CRNT-Lean revision `7386777488a41efd92e6abc2bccf889fb611660e` and package configuration.
- [x] Compare declared toolchain and dependency pins: CRNT-Lean 4.34.0 versus BioLib 4.37.1; a full API migration remains the subject of the CI probe.
- [x] Verify CRNT-Lean's original revision build through its upstream CI at the exact reviewed commit (static and core jobs succeeded: [run 41677887006](https://github.com/marpaia/crnt-lean/actions/runs/41677887006)).
- [ ] Execute the isolated CI migration probe to Lean/Mathlib 4.37.1 and classify any failures (workflow queued; no upstream source is modified).
- [ ] Verify the migrated dependency graph against BioLib's locked Physlib/Mathlib graph after the CRNT probe.
- [ ] Compile direct-use checks for `CRNT.Complex`, `CRNT.Reaction` and `CRNT.Network` only if the isolated migration probe succeeds.
- [x] Inspect the exact core declaration shape and upstream verification boundaries; a declaration-level theorem audit remains deferred until a compatible revision is built.
- [x] Bridge decision: no CRNT-to-`DynamicalSystem` bridge is justified yet; a structural reaction network is not automatically a transition system. Defer any bridge until a concrete semantic mapping is specified.
- [x] No bridge is introduced, so no correspondence theorem is claimed; any future bridge must state and prove its exact mathematical strength.

Exit criteria:
- [ ] CRNT-Lean builds on the selected compatible revision/toolchain.
- [x] No CRNT definitions are copied or shadowed; any future adoption must import the upstream declarations directly.
- [x] No CRNT theorem is imported or relied upon in this increment; this boundary is explicit in the results record.
- [x] No CRNT bridge is introduced before adoption; bridge necessity and semantics remain a migration follow-on.
- [ ] CI and clean manifest-based build pass.

Decision: adopt a pinned compatible upstream revision, defer pending upstream migration, or reject direct dependency with a recorded reason. Do not copy CRNT declarations into BioLib as a compatibility shortcut.

### M3 — GRN-Lean compatibility and integration

**Purpose:** reuse the specialist gene-regulatory circuit and Hill-kinetic formalisation without making its LOICA-oriented design universal.

Tasks:
- [x] Establish GRN-Lean commit `070ba8da6a09bdc4b0550396c61611668768bc0b` and pinned CRNT-Lean revision `99137993e729c8add247388718a22a0e0f393dab`.
- [x] Determine the dependency gate: GRN migration is chained behind successful CRNT migration and uses the reviewed CRNT revision in the isolated probe.
- [x] Identify the initial pin delta (Lean/Mathlib 4.31.0 to 4.37.1) and exact CRNT revision change; detailed API classification is gated on the probe.
- [ ] Build GRN against migrated CRNT and inspect public interfaces (dependent CI job queued behind CRNT).
- [x] Inspect the LOICA design object and signed-graph certificate boundary; record that graph predicates are kernel-reducible while kinetic sign extraction/GRN wrappers are a separate compiled-evaluation boundary.
- [x] Defer GRN integration until its dependency chain is compatible; no BioLib GRN type or shadow module is introduced.
- [x] No GRN adapter is justified before a compatible dependency and concrete composition use case exist; defer rather than invent an adapter.
- [x] Record upstream migration as the preferred route; no BioLib-specific fork or patch is introduced. Reassess an upstream contribution only if the migration probe identifies a concrete source change.

Exit criteria:
- [x] Record the current blocker precisely: GRN-Lean is pinned to Lean/Mathlib 4.31.0 and an older CRNT revision; it is not admitted until the dependent 4.37.1 probe passes.
- [x] No GRN/LOICA/Hill definitions are introduced in BioLib.
- [x] GRN-Lean's LOICA-specific scope and certificate/dynamics boundary are documented.
- [x] No GRN dependency is adopted; its original upstream CI is green and migration CI remains a hard gate.

Decision: adopt, defer or reject, with a dependency and maintenance rationale.

### M4 — Genetic-code source recovery

**Purpose:** establish whether code-level reuse is legally and technically possible.

Tasks:
- [x] Search the cited authors' and ATOMS Lab's public repositories; identify `ATOMSLab/LeanGenetics`.
- [x] Confirm the recovered repository contains `GeneticCode/GeneticCode.lean` and the expected base, transcription, translation, replication and mutation model.
- [x] Inspect licence metadata and repository tree: no `LICENSE` file and no GitHub-detected licence; source code reuse is therefore rejected pending explicit permission.
- [x] Record source commit `0b0d8265cf24dc912357e8624532cf865aa0905d`, Lean 4.21.0-rc3, `lakefile.lean`, and absence of a declared licence.
- [x] Review the recovered source's domain coverage; BioLib has no genetics module yet, so no premature semantic mapping or parallel definitions are introduced.
- [x] Not applicable: the recovered source has no declared licence and uses Lean 4.21.0-rc3; no source import or code-level test is authorised.
- [x] Retain the paper and source repository as provenance references only; prohibit code copying absent explicit compatible permission.

Exit criteria:
- [x] Exact source and licensing status verified; the repository declares no licence, so code reuse is deferred pending explicit permission.
- [x] The licence-recovery failure and explicit paper/source-reference-only decision are recorded.
- [x] No unlicensed or unattributed genetic-code source is imported.

### M5 — Consolidation, documentation and release gate

**Purpose:** leave BioLib with a coherent and maintainable integration state.

Tasks:
- [x] Keep only the adopted Physlib dependency; CRNT-Lean and GRN-Lean are not added, and the unlicensed genetic-code source is not imported.
- [x] Commit a complete pinned Lake manifest; clean-checkout build verification remains a CI gate.
- [ ] Run CI for all library and test roots.
- [x] Audit all seven BioLib Lean files: no `sorry`/`admit` tokens and no duplicate declaration names; no duplicate CRNT, GRN or Physlib model definitions were introduced.
- [x] Add exact provenance, licence, module and revision records for Physlib and all assessed candidate projects.
- [x] Update the integration matrix with final decisions, exact revisions, imported modules, licences and known limitations in the execution-results record.
- [x] Update architecture, formalisation standards, roadmap, README, research register, bibliography, reference catalogue and programme progress.
- [x] Record CRNT/GRN migration deferrals and genetic-code licensing restriction with their next admissible steps.
- [x] Produce the integration-results report mapping each candidate to exact source revisions, upstream CI evidence, implementation commits or explicit deferral; final BioLib CI remains pending.

Exit criteria:
- [x] Every candidate has an evidence-backed adopt/defer decision; CRNT/GRN remain conditional on migration CI and genetics remains licence-blocked.
- [x] Physlib is pinned, imported through a narrow adapter, Apache-2.0 licensed and documented.
- [x] No CRNT/GRN/genetic-code dependency is retained; only the used Physlib specialist dependency is added.
- [ ] Clean build and CI pass for the final commit.
- [x] Source and declaration audit found no duplicate upstream definitions.
- [x] CRNT/GRN migration and genetic-code licensing follow-ons are explicitly recorded.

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


### 2026-12-31 — BGN-PI-0002 implementation and verification

- Added Physlib at exact revision `cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39` (Lean/Mathlib 4.37.1, Apache-2.0) and committed a locked Lake dependency graph.
- Added `BioLib.Integration.Physlib` with direct aliases for `FluidDynamics.MassDensity` and `FluidDynamics.VelocityField`; test-root examples assert definitional identity. The public `BioLib` root remains free of specialist re-exports.
- Added an isolated upstream compatibility workflow. It attempts CRNT-Lean migration from 4.34.0 to 4.37.1, runs its core/frontier/scaffold/analyzer/test and static integrity gates, then attempts GRN-Lean migration from 4.31.0 to the same toolchain and the reviewed CRNT revision. The workflow is queued; no upstream source repository is modified.
- Recovered the exact genetic-code source repository, `ATOMSLab/LeanGenetics`, and verified its source file and Lean 4.21.0-rc3 pin. No licence is declared; code reuse is explicitly rejected pending compatible permission.
- Added `Documentation/Integration-Results-BGN-PI-0002.md` and updated architecture, integration strategy, formalisation standards, roadmap, README, research register, bibliography and structured references.
- CRNT and GRN remain unadopted until their isolated migration probes pass. This is a controlled compatibility gate, not an assertion that the libraries are mathematically incompatible.
- Local Lean/Lake executables are unavailable in the execution environment. Final acceptance therefore depends on GitHub Actions completing successfully for the final source commit; do not treat queued runs as passing evidence.


### 2026-12-31 — Upstream baseline and static source audits

- Verified upstream CI success for the exact reviewed CRNT-Lean commit: [run 41677887006](https://github.com/marpaia/crnt-lean/actions/runs/41677887006), with both static and core jobs successful.
- Verified upstream CI success for the exact reviewed GRN-Lean commit: [run 29940342145](https://github.com/marpaia/grn-lean/actions/runs/29940342145).
- Verified Physlib's exact pinned commit has a successful build/cache workflow: [run 52771798054](https://github.com/leanprover-community/physlib/actions/runs/52771798054).
- Inspected CRNT's exact Complex, Reaction and Network declarations and GRN's design/certificate source. Recorded the type semantics and the boundary between kernel-reducible graph certificates and kinetic sign extraction.
- Audited all seven BioLib Lean files: no `sorry` or `admit` tokens and no duplicate declaration names.
- The isolated migration workflow is still queued because GitHub reports an Actions runner-assignment incident. BioLib's own clean build, the Physlib direct-import test, and the 4.37.1 migration probes remain unverified until runners execute.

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

### 2026-12-31 — CI dispatch incident and final verification gate

- BioLib's source-level work, dependency pinning, direct-use adapter, dedicated tests, candidate decisions, provenance and duplicate/placeholder audit are complete.
- The final BioLib CI and isolated migration probe runs are still queued with no runner assigned. GitHub's official status page reports an Actions run-start-delay incident caused by a backlog of runner-update events and says mitigation is being rolled out: https://www.githubstatus.com/.
- This is an external execution blocker, not a reported Lean build failure. Do not mark S0/S1 or migration probes green until the jobs actually start and finish.
- Final source commit before this log update: `5da67f03babb9ae16fa26cac83e0d4c076c6d31f`. Latest CI evidence and the run links are maintained in the integration-results record.


### 2026-12-31 — Corrected migration probe setup

- The first isolated migration attempt [53026318144](https://github.com/zharia/Biognosis/actions/runs/53026318144) stopped before compilation: the external CRNT checkout had no Lake manifest, and `lean-action` requires one during configuration.
- Corrected `.github/workflows/upstream-compatibility.yml` to install Lean 4.37.1 and generate a manifest with `lake update` for CRNT and for the GRN/local-CRNT workspace before the build action runs.
- This failure is classified as workflow setup, not a mathematical or Lean compatibility result. The corrected probe must complete before the migration gate can be accepted.
