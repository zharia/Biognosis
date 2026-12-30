# Biognosis

**The mathematical foundations of living systems.**

Biognosis is an open scientific and formalisation project to develop rigorous mathematical foundations for biological systems, expressed in machine-checkable form and grounded in scientific evidence.

The repository is the home of the wider research programme. Its principal software artefact is **BioLib**, a Lean 4 library built on Mathlib. The distinction is deliberate:

- **Biognosis** is the research endeavour: scientific questions, concepts, literature, evidence, models, experiments and publications.
- **BioLib** is the formal mathematical library: definitions, structures, propositions, theorems and verified computational constructions.

The ambition is not to translate all biology into code, nor to impose terrestrial biology as the universal template for life. It is to identify and formalise mathematical principles that can describe living systems across different physical substrates, scales, organisations and possible forms of life.

> Formalise what can be stated rigorously; distinguish what is observed from what is inferred; preserve what remains unknown.

## Project status

This repository is in its foundation phase. The initial Lean package and scientific governance infrastructure are being established. The current library contains only general transition-system foundations; it does not yet claim a formalisation of any complete biological domain.

| Area | Current position |
|---|---|
| Repository and governance | Initial setup |
| Lean / Mathlib package | Scaffolded and version-pinned |
| General systems foundations | Initial abstract definitions |
| Biological domain modules | Planned; not yet implemented |
| Scientific literature register | Initial ecosystem references |
| Evidence and provenance model | Defined; register to grow with research |
| Research programme | Initial milestones and sprints documented |
| Continuous integration | Lean build and metadata validation configured |

See [the roadmap](Documentation/Roadmap.md) and [research programme register](Research/README.md).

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

The first specialist integration is available through `import BioLib.Integration.Physlib`, which preserves selected Physlib field-type identity. Other specialist imports remain gated by compatibility and licence review.

## Scientific method and evidence

Every substantive scientific claim should be traceable to references and assigned an evidence status. Formalisation status is tracked separately. A proposition may be fully proved inside a model whose empirical applicability remains uncertain; an experimentally supported claim may not yet have a useful formal representation.

Read [the evidence policy](Documentation/Scientific-Method.md) and [formalisation standards](Documentation/Formalisation-Standards.md).

## Research ecosystem

The initial ecosystem review identifies work in chemical reaction network theory, gene-regulatory networks, genetic-code formalisation, Mathlib and scientific computing. It is a starting survey, not an exhaustive review. See [the ecosystem landscape](Documentation/Ecosystem-Landscape.md), the [upstream integration strategy](Documentation/Integration-Strategy.md), the [BGN-PI-0002 integration results](Documentation/Integration-Results-BGN-PI-0002.md) and [reference catalogue](Science/References/README.md).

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
