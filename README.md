# Biognosis

**The mathematical foundations of living systems.**

> **Project website:** [Biognosis — A mathematics of living systems](https://zharia.github.io/Biognosis/)


Biognosis is an open scientific and formalisation project to develop rigorous mathematical foundations for biological systems, expressed in machine-checkable form and grounded in scientific evidence.

The repository is the home of the wider research programme. Its principal software artefact is **BioLib**, a Lean 4 library built on Mathlib. The distinction is deliberate:

- **Biognosis** is the research endeavour: scientific questions, concepts, literature, evidence, models, experiments and publications.
- **BioLib** is the formal mathematical library: definitions, structures, propositions, theorems and verified computational constructions.

The ambition is not to translate all biology into code, nor to impose terrestrial biology as the universal template for life. It is to identify and formalise mathematical principles that can describe living systems across different physical substrates, scales, organisations and possible forms of life.

> Formalise what can be stated rigorously; distinguish what is observed from what is inferred; preserve what remains unknown.

## Project status

This repository remains in its foundation phase, but its first upstream-integration increment has now been implemented. BioLib has general transition-system foundations and a narrow Physlib adapter; it does not yet claim a formalisation of any complete biological domain. Implementation status and verification status are reported separately: the integration source and documentation are committed, while BioLib's clean build and the isolated CRNT/GRN migration probes remain awaiting GitHub Actions execution.

| Area | Current position |
|---|---|
| Repository and governance | Foundation structure and research registers established |
| Lean toolchain | Lean 4.37.1 |
| Mathlib | v4.37.1; exact resolved revision locked in `lake-manifest.json` |
| General systems foundations | Initial abstract state-space and transition-system definitions |
| Specialist formalisation reuse | Physlib adopted narrowly; CRNT-Lean and GRN-Lean migration gates pending; genetic-code source code withheld pending licence |
| Biological domain modules | Not yet implemented as BioLib domain theories |
| Scientific literature register | Initial ecosystem references and provenance records |
| Evidence and provenance model | Defined, with structured references and claim validation |
| Research programme | BGN-RP-0001 foundation programme; BGN-PI-0002 upstream-reuse increment; BGN-PI-0003 mathematical-foundation completion plan established |
| Continuous integration | Lean build, metadata validation and isolated upstream migration workflows configured; final BioLib build/probe results pending |

See [the roadmap](Documentation/Roadmap.md), [research programme register](Research/README.md), [BGN-PI-0002](Research/Programmes/BGN-PI-0002-upstream-formalisation-integration.md), and [BGN-PI-0003 — Mathematical Foundations and Compositional Core](Research/Programmes/BGN-PI-0003-mathematical-foundations-and-compositional-core.md).

## Why this project exists

Biology has extensive mathematical disciplines—chemical reaction network theory, population dynamics, information theory, evolutionary theory, statistical mechanics, control theory and mathematical neuroscience. These bodies of work are powerful, but their results are distributed across disciplines, notations, modelling traditions and software implementations.

Lean and Mathlib provide an opportunity to build a composable, machine-checked mathematical substrate for biological reasoning. The project will connect established mathematics to scientific claims while making assumptions, limitations and proof obligations explicit.

The central design question is:

**What is the smallest coherent mathematical language capable of describing living systems without presupposing that life must resemble life on Earth?**

## Scope and principles

Biognosis will:
- formalise reusable mathematical structures before domain-specific encodings;
- build on Mathlib rather than duplicate established mathematics;
- treat scientific literature and empirical evidence as first-class artefacts;
- preserve the distinction between a theorem, a model assumption and an empirical claim;
- represent uncertainty, parameter bounds and stochasticity where appropriate;
- support multiple physical substrates and organisational scales;
- document established results and unresolved questions;
- maintain traceability from sources to claims, formal definitions, theorems, tests and research outputs.

Biognosis will not:
- claim that a Lean proof establishes that its premises describe nature;
- treat successful compilation as scientific validation;
- encode speculative hypotheses as established facts;
- force all biological systems into one universal model;
- reimplement mathematical infrastructure already adequately supplied by Mathlib;
- make formal verification an end in itself where it adds no meaningful scientific value.

## Architecture

The monorepo keeps the formal library and scientific research infrastructure together while keeping their responsibilities distinct.

```text
Biognosis/
├── BioLib/                 # Lean library source
├── BioLib.lean             # Public library import
├── BioLibTests.lean        # Test import root
├── Science/                # Concepts, evidence and references
├── Documentation/          # Architecture, methods and decisions
├── Research/               # Programmes, milestones, sprints and reports
├── Scripts/                # Reproducible validation
└── .github/workflows/      # Continuous integration
```

Intended mathematical layering:

1. **Mathlib** — general mathematical infrastructure.
2. **General systems** — state spaces, boundaries, transitions, interactions and observables.
3. **Physical and informational processes** — chemistry, energy, matter, information and dynamics.
4. **Biological organisation** — genetics, metabolism, cells, morphogenesis, evolution, neural systems and ecology.
5. **System properties** — persistence, viability, adaptation, regulation, emergence and homeostasis.
6. **Integrated models** — compositions across scales, substrates and domains.

This is a dependency guide, not a claim that biology has one strict hierarchy. See [Architecture](Documentation/Architecture.md).

## Getting started

Prerequisites: Lean 4 pinned in [lean-toolchain](lean-toolchain), Lake and Git. Lean is normally installed through [elan](https://github.com/leanprover/elan).

```bash
lake exe cache get
lake build
```

The first command retrieves precompiled Mathlib artifacts where available. The second builds the project and test target.

```lean
import BioLib
```

The first specialist integration is available through `import BioLib.Integration.Physlib`, which preserves the upstream identity of Physlib's mass-density and velocity-field types. Its direct-use checks live in `BioLib.Tests.Physlib`, included by the `BioLibTests` test root. The public `BioLib` root does not re-export Physlib. Other specialist imports remain gated by compatibility, semantic and licence review.

## Scientific method and evidence

Every substantive scientific claim should be traceable to references and assigned an evidence status. Formalisation status is tracked separately. A proposition may be fully proved inside a model whose empirical applicability remains uncertain; an experimentally supported claim may not yet have a useful formal representation.

Read [the evidence policy](Documentation/Scientific-Method.md) and [formalisation standards](Documentation/Formalisation-Standards.md).

## Research ecosystem

The initial ecosystem review identifies work in chemical reaction network theory, gene-regulatory networks, genetic-code formalisation, Mathlib and scientific computing. It is a starting survey, not an exhaustive review. See [the ecosystem landscape](Documentation/Ecosystem-Landscape.md), the [upstream integration strategy](Documentation/Integration-Strategy.md), the [BGN-PI-0002 integration results](Documentation/Integration-Results-BGN-PI-0002.md) and [reference catalogue](Science/References/README.md).

## Upstream formalisation reuse

BGN-PI-0002 converts the ecosystem survey into a bounded integration increment. Its governing rule is **reuse upstream definitions before introducing BioLib equivalents**: preserve upstream type identity, add only thin adapters where useful, and state precisely what any mathematical bridge proves.

| Project | Decision | Current evidence and boundary |
|---|---|---|
| [Physlib](https://github.com/leanprover-community/physlib) | **Adopted narrowly** | Apache-2.0; pinned to `cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39`. BioLib imports only `Physlib.FluidDynamics.Basic` through its adapter. The upstream Physlib build/cache workflow succeeded; BioLib's own clean integration build remains pending. |
| [CRNT-Lean](https://github.com/marpaia/crnt-lean) | **Deferred pending migration** | Reviewed at `7386777488a41efd92e6abc2bccf889fb611660e`, originally Lean/Mathlib 4.34.0. Its `Complex`, `Reaction` and `Network` definitions are documented as upstream-owned reuse targets. An isolated Lean 4.37.1 migration probe is configured; do not treat the dependency as adopted until the probe and direct-use tests pass. |
| [GRN-Lean](https://github.com/marpaia/grn-lean) | **Deferred pending CRNT** | Reviewed at `070ba8da6a09bdc4b0550396c61611668768bc0b`, originally Lean/Mathlib 4.31.0 and pinned to an older CRNT revision. Its LOICA-specific model and certificate/dynamics boundaries are documented. Migration is gated on CRNT compatibility. |
| [LeanGenetics](https://github.com/ATOMSLab/LeanGenetics) | **Reference only; no code reuse** | Source recovered at `0b0d8265cf24dc912357e8624532cf865aa0905d`; no licence is declared and its toolchain is Lean 4.21.0-rc3. The paper/source may be referenced, but code is not copied or added as a dependency without compatible permission. |
| SciLean successors | **Not adopted** | The deprecated SciLean repository is excluded; successor numerical libraries require a concrete approved use case. |

The dependency graph is pinned in `lake-manifest.json`; Physlib is the only specialist dependency adopted by BioLib in this increment. No CRNT, GRN or genetics definitions have been copied into BioLib. No CRNT-to-transition-system bridge is asserted: a reaction network and a relational transition system are not interchangeable without an explicit semantic construction.

### Verification status

- The exact reviewed upstream baseline CI runs for CRNT-Lean and GRN-Lean succeeded; Physlib's pinned upstream build/cache workflow also succeeded. These upstream results do **not** prove BioLib's own build or a migrated CRNT/GRN build.
- BioLib CI builds the library and test target and validates scientific metadata. A separate workflow probes CRNT-Lean migration to Lean/Mathlib 4.37.1, then GRN-Lean against that migrated CRNT source.
- At the latest recorded check for this update, BioLib's final CI and the CRNT migration probe were queued without runner assignment. Therefore the integration implementation is committed, but a green final build and migration result must not be inferred. Check the [Actions runs](https://github.com/zharia/Biognosis/actions) for current status.

See [BGN-PI-0002 — programme and sprint plan](Research/Programmes/BGN-PI-0002-upstream-formalisation-integration.md) for milestones, gates and progress, and [integration results](Documentation/Integration-Results-BGN-PI-0002.md) for exact revisions, provenance and detailed evidence.

## Relationship to Computational Xenobiology

[Computational Xenobiology](https://github.com/zharia/computational-xenobiology) investigates possible biological systems in computational universes. Biognosis develops reusable mathematical and scientific foundations; CX supplies demanding research questions, candidate models and use cases. CX-specific assumptions must not silently enter BioLib's general abstractions. See [the integration note](Documentation/CX-Relationship.md).

## Contributing

Contributions are welcome from mathematics, biology, physics, computer science, formal methods and adjacent disciplines. Start with [CONTRIBUTING.md](CONTRIBUTING.md). New work should state scope, assumptions, evidence, limitations and validation.

## Project identity

- Repository and research project: **Biognosis**
- Primary Lean library: **BioLib**
- Language: **Lean 4**
- Mathematical foundation: **Mathlib**
- Licence: Apache-2.0

See [CITATION.cff](CITATION.cff) for citation metadata and [LICENSE](LICENSE) for licensing.
