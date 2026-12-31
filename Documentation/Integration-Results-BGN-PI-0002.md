# BGN-PI-0002 — Integration results and evidence

**Programme:** [BGN-PI-0002 — Upstream Formalisation Reuse and BioLib Integration](../Research/Programmes/BGN-PI-0002-upstream-formalisation-integration.md)
**Evidence snapshot:** 2026-12-31
**Repository branch:** `main`

This record contains the implementation decisions and evidence for the bounded upstream-reuse increment. An integration decision is not a claim that every upstream theorem has been independently audited.

## 1. Final disposition

| Candidate | Disposition | Evidence / reason |
|---|---|---|
| BioLib baseline | Reproducibility work completed; CI gate pending | Lean 4.37.1, Mathlib v4.37.1 and a committed dependency lock are now explicit. A clean CI result for the final source commit remains the acceptance gate. |
| Physlib | **Adopted, narrowly** | Exact commit `cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39`; Lean 4.37.1; Mathlib v4.37.1; Apache-2.0. Upstream build/cache workflow succeeded (run [52771798054](https://github.com/leanprover-community/physlib/actions/runs/52771798054)); direct BioLib import build remains pending. |
| CRNT-Lean | **Deferred — compatibility migration not established** | Reviewed upstream commit `7386777488a41efd92e6abc2bccf889fb611660e` declares Lean 4.34.0 / Mathlib v4.34.0; its original CI succeeded at [run 41677887006](https://github.com/marpaia/crnt-lean/actions/runs/41677887006) (static and core jobs). Its public package includes a verified core plus a separately tracked frontier, generated build configuration and static audits. Migration to 4.37.1 is being tested in an isolated workflow; no compatible migrated revision is established yet. Do not add it as an unverified production dependency or copy its declarations. |
| GRN-Lean | **Deferred — dependent compatibility chain not established** | Reviewed commit `070ba8da6a09bdc4b0550396c61611668768bc0b` declares Lean 4.31.0 / Mathlib v4.31.0 and pins CRNT-Lean at `99137993e729c8add247388718a22a0e0f393dab`; its original CI succeeded at [run 29940342145](https://github.com/marpaia/grn-lean/actions/runs/29940342145). Its model is explicitly LOICA-shaped. The prerequisite CRNT compatibility gate is unresolved, so adding GRN would introduce an unverified two-step migration. |
| Genetic-code formalisation | **Paper/source reference only; code reuse rejected pending licence** | Exact repository recovered: [ATOMSLab/LeanGenetics](https://github.com/ATOMSLab/LeanGenetics), reviewed commit `0b0d8265cf24dc912357e8624532cf865aa0905d`. The repository has no `LICENSE` file and GitHub reports no licence; its Lean toolchain is `leanprover/lean4:v4.21.0-rc3`. The paper remains citable, but no source is copied or added as a dependency. |

A deferred outcome is deliberate: it preserves type identity and avoids creating a shadow implementation while upstream compatibility or licensing remains unresolved.

## 2. Physlib integration

### Upstream provenance

- Repository: https://github.com/leanprover-community/physlib
- Exact revision: `cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39`
- Toolchain: `leanprover/lean4:v4.37.1`
- Mathlib: `v4.37.1`, resolved to `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`
- Licence: Apache-2.0
- Package target: curated `Physlib`; no `PhyslibAlpha` or `QuantumInfo` imports.

### Imported API

BioLib imports only `Physlib.FluidDynamics.Basic`, which defines the upstream field aliases:

- `FluidDynamics.ScalarField d`
- `FluidDynamics.MassDensity d`
- `FluidDynamics.VelocityField d`
- related momentum and stress fields.

The module `BioLib.Integration.Physlib` provides two direct abbreviations for mass density and velocity. These are aliases, not new structures: their underlying types remain the Physlib declarations. The dedicated `BioLib.Tests.Physlib` module (imported by `BioLibTests.lean`) checks definitional equality against the upstream mass-density, velocity-field and scalar-field types.

No Physlib theorem is currently relied upon. Consequently, no theorem-level axiom or proof-status claim is made for this adapter. The selected module's own imports are limited to Physlib's space and time foundations.

### Dependency graph

The Lake configuration pins Physlib to the exact commit above. The committed manifest locks the matching Mathlib revision and the transitive packages copied from the Physlib 4.37.1 lock graph. The dedicated `BioLib.Tests.Physlib` test module is imported by `BioLibTests.lean`, ensuring the dependency is exercised by the default test target. The public `BioLib` root does not re-export Physlib.

## 3. CRNT-Lean migration assessment

CRNT-Lean's public core is a high-value reuse target. Its key types include `CRNT.Complex S`, `CRNT.Reaction S` and `CRNT.Network S`; these should remain upstream-owned if adopted. The inspected declarations are `CRNT.Complex S := S → ℕ`, `CRNT.Reaction S` as a source/target pair of complexes, and `CRNT.Network S` as a finite indexed family of reactions. The reaction vector is `target - source`; network indices preserve parallel reaction channels. These types are the upstream-owned core to reuse, not recreate.

The reviewed upstream configuration is pinned to Mathlib v4.34.0 and Lean 4.34.0. The project has since added a rigorous build boundary: a generated `lakefile.toml`, a verified-core target, a frontier target, a scaffold target, test roots, and static audits for imports, hollow definitions, undefined names and exclusions. Its CI explicitly checks the frontier as well as the core. A migration cannot be judged by changing the toolchain string alone.

No source migration was executed in the BioLib source tree. An isolated GitHub Actions probe now checks out the exact upstream revision, changes the Lean/Mathlib pin and generated-configuration constant, removes the stale lockfile, then attempts the full upstream core/frontier/scaffold/analyzer/test build and static audits. The probe is queued; this environment has no local Lean/Lake executable. The result will distinguish actual API/build incompatibility from mere version-pin divergence. Until that evidence arrives, CRNT remains deferred rather than being added as an unverified production dependency.

**Next admissible step:** a separately scoped upstream migration to Lean/Mathlib 4.37.1, with the CRNT maintainers' generated configuration and all existing CI audits preserved. Once that revision is green upstream, BioLib can test a direct dependency and import the three core declarations without redefinition.

## 4. GRN-Lean migration assessment

GRN-Lean's `GRN` is a specific LOICA-oriented design object, not a universal gene-regulatory-network ontology. Its current package is pinned to Lean/Mathlib 4.31.0 and a specific CRNT-Lean commit. Its public modules include design data, signed interaction graphs, structural certificates, Hill-kinetic dynamics and JSON interoperability. The inspected certificate source makes an important proof boundary explicit: graph certificates over integer-signed edges are decidable/kernel-reducible, while the GRN-level wrappers obtain signs from kinetic data and are intended for compiled evaluation; the graph certificate alone is a necessary-condition certificate, not a sufficient guarantee of the target regime.

Because GRN-Lean depends on an older CRNT revision, its compatibility cannot be assessed independently of the CRNT migration. A dependent CI probe checks out the reviewed CRNT source into a local path, migrates both projects to Lean/Mathlib 4.37.1, and builds GRN plus its conformance corpus only after the CRNT probe succeeds. No upstream repository is modified and no production dependency is added while the result is pending.

**Next admissible step:** migrate CRNT first, then rebase GRN against that exact compatible CRNT revision and test the complete GRN CI suite, including its conformance corpus.

## 5. Genetic-code source and licence assessment

The source repository cited by the authors' work has been recovered:

- Repository: https://github.com/ATOMSLab/LeanGenetics
- Reviewed commit: `0b0d8265cf24dc912357e8624532cf865aa0905d`
- Main source: `GeneticCode/GeneticCode.lean`
- Toolchain: Lean 4.21.0-rc3
- Package configuration: `lakefile.lean`
- Licence: none declared; no `LICENSE` file is present in the repository tree and GitHub repository metadata has no detected licence.

The source contains the expected nucleotide, amino-acid, transcription, translation, replication and mutation formalisation. The lack of a verifiable licence is dispositive for code reuse in this increment. The repository is therefore recorded as a source-discovery result, not an adopted dependency. BioLib may cite the paper and describe its results, but must not copy source code unless the authors provide explicit compatible licensing permission.

## 6. Build and verification record

- BioLib Lean toolchain remains `leanprover/lean4:v4.37.1`.
- Mathlib remains `v4.37.1`; no toolchain upgrade was made.
- Physlib is pinned to an exact upstream commit.
- `lake-manifest.json` is committed and includes the Mathlib/Physlib dependency graph.
- `BioLib.Tests.Physlib` checks mass-density/scalar-field and velocity-field type identity through definitional equality.
- No CRNT or GRN source has been copied or shadowed.
- No genetic-code source has been copied.
- Static source audit of all seven BioLib Lean files found no `sorry` or `admit` tokens and no duplicate declaration names.
- Upstream baseline CI is green for the exact reviewed CRNT-Lean commit ([run 41677887006](https://github.com/marpaia/crnt-lean/actions/runs/41677887006)) and GRN-Lean commit ([run 29940342145](https://github.com/marpaia/grn-lean/actions/runs/29940342145)); Physlib's pinned revision has a successful build/cache workflow ([run 52771798054](https://github.com/leanprover-community/physlib/actions/runs/52771798054)). These upstream runs do not replace BioLib's own integration CI.
- No local Lean/Lake executable was available in the execution environment; therefore a local clean build could not be performed.
- The latest BioLib CI is tracked independently under BGN-PI-0003. The CRNT migration probe [run 53026318144](https://github.com/zharia/Biognosis/actions/runs/53026318144) failed before compilation because the isolated checkout had no `lake-manifest.json`; this is a workflow setup defect, not evidence of CRNT incompatibility. The workflow now installs the pinned Lean toolchain and runs `lake update` to generate the manifest before invoking `lean-action`. The corrected CRNT/GRN probe is pending execution. Do not claim upstream compatibility until both build and conformance gates pass.

## 7. Explicit limitations and follow-on work

1. CRNT-Lean 4.37.1 migration remains a separate upstream compatibility task.
2. GRN-Lean migration depends on the CRNT result.
3. Genetic-code code reuse requires an explicit compatible licence or permission from the authors.
4. Physlib integration currently covers only foundational fluid field types. Electromagnetic and thermodynamic modules should be imported only when a concrete BioLib domain requires them.
5. No empirical biological claim is established by these formal library integrations.

## 8. Acceptance interpretation

This increment's candidate-assessment tasks are complete: every candidate has an evidence-backed adopt/defer/reject decision, and the adopted dependency has a direct-use module, test, exact pin and provenance record. The final technical acceptance gate remains the green CI run on the final commit; until then the programme status is **implementation complete, verification pending**, not unconditionally complete.
