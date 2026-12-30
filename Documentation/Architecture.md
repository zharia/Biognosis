# Architecture

## Purpose

Biognosis is a scientific research monorepo. BioLib is its primary Lean 4 library. The repository is broader than the code: scientific literature, evidence records, research programmes, conceptual definitions and formal results must remain connected.

The architecture must support reusable abstraction across biological domains and possible substrates while keeping formal models accountable to evidence and explicit assumptions.

## Repository layers

### Mathematical dependency layer

Mathlib is the default source of general mathematical infrastructure. BioLib should add biological and systems-oriented abstractions, not duplicate established algebra, topology, analysis, probability or category-theoretic developments.

Other Lean libraries may be adopted where their abstractions are mature, compatible and appropriately licensed. Adoption is an explicit architectural decision.

### BioLib foundations

The foundational layer is substrate-neutral and should make as few ontological commitments as possible. Initial concepts include state spaces and admissibility; systems and boundaries; transitions and reachability; interactions and coupling; observables and measurement; environments and system–environment relations; composition and decomposition.

These concepts should be introduced only when their semantics and mathematical role are clear. A generic name is not a licence to hide assumptions.

### Physical and informational processes

This layer represents processes that may occur in biological systems but are not, by themselves, sufficient definitions of life: matter and chemical species; reaction networks and kinetics; energy, work and dissipation; information, encoding and transmission; continuous, discrete and stochastic dynamics; spatial, temporal and network structures.

### Biological organisation

Domain modules may include genetics, gene regulation, metabolism, cellular organisation, morphogenesis, evolution, neural systems, communication and ecology. A domain module must state empirical scope and mathematical assumptions. Terrestrial biology is a rich evidence base, not a universal ontological constraint.

### System properties and integrated models

Properties such as persistence, viability, adaptation, regulation, homeostasis and emergence require careful definitions; their meanings vary by discipline. Integrated models may compose modules across scales or substrates. Validity depends on component assumptions and bridge results.

## Scientific infrastructure

The `Science/` tree is first-class:
- `References/` maintains stable bibliographic records.
- `Evidence/` maintains atomic claims and evidence status.
- `Concepts/` maintains terminology and ontology decisions.

A reference is not a claim. A claim is not automatically a theorem. A theorem is not empirical confirmation. Provenance links these artefacts without collapsing their epistemic status.

## Research infrastructure

The `Research/` tree records programmes, milestones, sprints, reviews and reports. A programme can span multiple BioLib modules; a module can support multiple programmes.

Research records should specify the question, rationale, scope, exclusions, hypotheses, literature, mathematical/formalisation objectives, validation, acceptance criteria, dependencies and outstanding questions.

## Dependency direction

```text
Mathlib
  ↓
BioLib.Prelude / BioLib.Foundations
  ↓
BioLib physical and informational processes
  ↓
BioLib biological domains
  ↓
BioLib integrated models and properties

Science + Research
  ↕ provenance and research links
BioLib declarations, examples and theorem results
```

Lean modules must not depend on prose research records at compile time. Scientific provenance is maintained through documentation and structured metadata.

## Package strategy

Start with one Lake package and one monorepo. Do not split into multiple packages until concrete dependency, release or maintenance constraints justify it. Keep imports modular so future extraction remains possible.

The public root import `BioLib` should expose stable foundational APIs. Experimental or incomplete work must not be re-exported until it meets acceptance criteria.

## Computational and proof boundary

Executable numerical models and machine-checked proofs serve different purposes. Floating-point simulation, numerical optimisation and data analysis may be essential, but they are not automatically proofs of mathematical properties.

Where computation is used, state semantics and numerical assumptions; record parameters, units, data, seeds and environment; quantify numerical error where relevant; distinguish approximate results from exact certificates; prove soundness of certificates where they establish propositions.

## Architecture evolution

Material changes require an Architecture Decision Record under `Documentation/Decisions/`.


## Specialist libraries and upstream reuse

BioLib is a compositional layer over Mathlib and selected specialist Lean libraries, not a replacement for them. The default is to reuse an upstream definition directly when its semantics fit. BioLib may add adapters, aliases, bridge theorems or domain-specific extensions, but must not introduce structurally duplicate types solely to obtain a local namespace.

The current integration posture is:

- Mathlib remains the mandatory mathematical foundation.
- Physlib is adopted at exact commit `cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39` (Lean/Mathlib 4.37.1, Apache-2.0), with a narrow direct-use adapter for FluidDynamics field types; final CI verifies the import.
- CRNT-Lean is the preferred existing formalisation for finite chemical reaction networks and their kinetics, but its current 4.34.0 pin must be reconciled with BioLib before direct dependency.
- GRN-Lean is the specialist reference for LOICA-compatible Hill-kinetic gene-regulatory circuits; its 4.31.0 toolchain and pinned CRNT-Lean dependency must be migrated and verified before adoption.
- The genetic-code source repository is identified as ATOMSLab/LeanGenetics, but has no declared licence; the paper is citable, while code reuse is deferred pending explicit permission.
- The deprecated SciLean repository is not a dependency candidate; successor projects require separate review.

The detailed declaration, semantic, licence and compatibility assessments are maintained in [Integration Strategy](Integration-Strategy.md) and the [BGN-PI-0002 execution record](Integration-Results-BGN-PI-0002.md).

### Dependency admission gates

A specialist dependency is admitted only when a concrete BioLib module uses it, its licence is compatible, its Lean/Mathlib graph is compatible, its required imports build from a clean checkout, its relevant declarations and theorem hypotheses have been inspected, and the exact revisions are pinned in the Lake manifest.

Do not resolve incompatible toolchains by silently copying upstream code or maintaining duplicate local definitions. Prefer an upstream migration or a thin, documented bridge. Keep specialist imports out of the public BioLib root unless they are stable and intentionally part of the public API.
