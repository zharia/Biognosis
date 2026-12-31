# Architecture

## Purpose

Biognosis is a scientific research monorepo. BioLib is its primary Lean 4 library. The repository is broader than the code: scientific literature, evidence records, research programmes, conceptual definitions and formal results must remain connected.

The architecture must support reusable abstraction across biological domains and possible substrates while keeping formal models accountable to evidence and explicit assumptions.

## Repository layers

### Mathematical dependency layer

Mathlib is the default source of general mathematical infrastructure. BioLib should add biological and systems-oriented abstractions, not duplicate established algebra, topology, analysis, probability or category-theoretic developments.

Other Lean libraries may be adopted where their abstractions are mature, compatible and appropriately licensed. Adoption is an explicit architectural decision.

### BioLib foundations

The foundational layer is substrate-neutral and should make as few ontological commitments as possible. The current implemented surface includes state spaces, admissibility, entity identity, non-geometric boundaries, open-system exchange, transition relations, reachability, invariants, synchronous product composition, discrete evolution, continuous-time flows, observables, set-valued measurement, epistemic parameter sets, resource balances, relational information channels and finite-horizon viability.

These abstractions have deliberately bounded semantics. A product system is synchronous and independent; open-system exchange does not imply conservation; a continuous flow requires identity, composition and continuous orbits but not differentiability; measurement is not state; uncertainty sets are not probability distributions; and finite-horizon viability is not infinite persistence.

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

Research records should specify the question, rationale, scope, exclusions, hypotheses, literature, mathematical/formalisation objectives, validation, acceptance criteria, dependencies and completion evidence.

## Dependency direction

```text
Mathlib
  ↓
BioLib.Foundations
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

The public root import `BioLib` exposes stable foundational APIs. Experimental or incomplete work must not be re-exported until it meets acceptance criteria.

## Computational and proof boundary

Executable numerical models and machine-checked proofs serve different purposes. Floating-point simulation, numerical optimisation and data analysis may be essential, but they are not automatically proofs of mathematical properties.

Where computation is used, state semantics and numerical assumptions; record parameters, units, data, seeds and environment; quantify numerical error where relevant; distinguish approximate results from exact certificates; prove soundness of certificates where they establish propositions.

## Specialist libraries and upstream reuse

BioLib is a compositional layer over Mathlib and selected specialist Lean libraries, not a replacement for them. The default is to reuse an upstream definition directly when its semantics fit. BioLib may add adapters, aliases, bridge theorems or domain-specific extensions, but must not introduce structurally duplicate types solely to obtain a local namespace.

Physlib is adopted narrowly at exact commit `cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39`. CRNT-Lean and GRN-Lean remain deferred pending compatible migration and direct-use verification. Genetic-code source code remains excluded pending licence permission.

## Architecture evolution

Material changes require an Architecture Decision Record under `Documentation/Decisions/`.
