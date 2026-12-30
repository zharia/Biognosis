# Biognosis

**The mathematical foundations of living systems.**

*Making the complexity of life more understandable, more testable, and more shareable.*

Biognosis is an open scientific endeavour to build a rigorous mathematical language for understanding living systems. It brings biology, mathematics and computer-assisted proof together so that ideas about life can be expressed precisely, examined carefully and connected across disciplines.

At its heart is a deceptively simple ambition: **to understand the principles that make living systems work—and to make that understanding dependable enough that other people can inspect, challenge, build upon and use it.**

## A simple introduction: what is Biognosis?

Life is extraordinarily intricate. A single cell coordinates thousands of interacting processes. Genes influence which molecules are made; molecules take part in chemical reactions; reactions move energy and materials; cells sense and respond to their surroundings; and living things develop, adapt and evolve.

Scientists already understand many parts of this picture. Yet the knowledge is spread across different fields, each with its own terminology, mathematical tools and models. It can be difficult to see how one result connects to another, or to know precisely which assumptions a conclusion depends upon.

Biognosis aims to help join those pieces together.

Think of it as building a shared mathematical toolkit for studying life. Rather than treating every biological problem as an isolated calculation, we seek reusable principles and carefully defined building blocks. These can then be combined to describe systems ranging from molecular interactions and cells to organisms, ecosystems—and, where the mathematics permits, forms of life very different from those found on Earth.

The project has two complementary parts:

- **Biognosis** is the wider research endeavour: the questions we investigate, the scientific literature and evidence we draw upon, the models we develop, and the knowledge we publish.
- **BioLib** is its formal mathematical library: a growing collection of definitions and results expressed in Lean 4, where proofs can be checked by a computer.

Lean is a language in which mathematical statements and their proofs can be written with exceptional precision. Its proof-checking system can verify that a purported proof follows from its stated premises. This does not make the premises automatically true of the natural world; it makes the reasoning from those premises explicit and checkable.

You do not need to know Lean, advanced mathematics or biology to understand the purpose of Biognosis. Those disciplines are the tools used to build the project. The larger aim is accessible to everyone: **better ways to understand life, distinguish what we know from what we merely suspect, and make scientific knowledge cumulative rather than fragmented.**

## Why this matters: how Biognosis can help make the world better

A deeper understanding of living systems is not an abstract luxury. It underpins medicine, agriculture, conservation, biotechnology, public health and our ability to respond to environmental change. The more reliably we can reason about biological systems, the better equipped we are to make decisions that affect human and ecological well-being.

Biognosis contributes to that long-term effort by working on the foundations beneath individual applications.

### More reliable scientific reasoning

Mathematical models can be powerful, but their assumptions are not always easy to see, compare or verify. Formalisation makes definitions precise and allows mathematical arguments to be checked independently. This can expose hidden assumptions, ambiguous concepts and gaps in reasoning before they become embedded in later work.

### Knowledge that can be checked and built upon

Scientific progress depends on more than publishing a conclusion. Other people must be able to understand how it was reached, test its limits and reuse the work. A machine-checkable library can preserve mathematical results in a form that is explicit, reusable and less vulnerable to accidental changes in meaning.

### Less duplication, better use of research effort

Reusable foundations can spare researchers from repeatedly rebuilding the same mathematical machinery. Where a formal result provides a useful screening condition or rules out an impossible class of models, it may help researchers focus computational and experimental effort more productively. Such tools complement experiments; they do not replace them.

### Better connections between disciplines

Biological questions rarely respect academic boundaries. A common mathematical foundation can help researchers connect ideas from chemistry, physics, information theory, control theory, computer science and biology. It can also make it easier to identify when two disciplines are describing related structures in different language.

### A stronger foundation for responsible innovation

Synthetic biology and biotechnology can create substantial benefits, but interventions in living systems demand care. Clearer models, explicit assumptions and independently checkable reasoning can contribute to better-informed design and evaluation. Formal proof alone cannot establish that an organism or intervention is safe; empirical evidence, domain expertise and appropriate oversight remain essential.

### A more open scientific inheritance

By developing the work in the open, documenting its sources and preserving the distinction between evidence, assumptions and mathematical conclusions, Biognosis aims to make useful foundations available beyond a single laboratory, institution or commercial platform. Students, independent researchers and future projects should be able to inspect the work and extend it.

**The world is made better not by claiming certainty, but by making knowledge more trustworthy, more accessible and more useful.** Biognosis is a contribution to that endeavour: patient foundational work intended to help many other kinds of discovery become clearer and stronger.

## What Biognosis is—and is not

The distinction between mathematics and nature is central to the project:

- A computer-checked proof establishes that a conclusion follows from specified assumptions and definitions. It does not, by itself, establish that those assumptions accurately describe a living system.
- A mathematical model is a representation of some aspects of reality, not reality in its entirety.
- A simulation explores the behaviour of a model under chosen conditions. It is not a substitute for a proof or an experiment.
- An experimentally supported claim and a formally proved theorem are different kinds of knowledge. Both matter, and their status must remain visible.
- Speculative ideas can be investigated, but they must not be presented as established scientific facts.

We aim to be ambitious about what can be understood and exacting about what has actually been demonstrated.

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

Specialist imports will be available as modules mature, e.g. `BioLib.Chemistry.ReactionNetworks` (planned, not yet implemented).

## Scientific method and evidence

Every substantive scientific claim should be traceable to references and assigned an evidence status. Formalisation status is tracked separately. A proposition may be fully proved inside a model whose empirical applicability remains uncertain; an experimentally supported claim may not yet have a useful formal representation.

Read [the evidence policy](Documentation/Scientific-Method.md) and [formalisation standards](Documentation/Formalisation-Standards.md).

## Research ecosystem

The initial ecosystem review identifies work in chemical reaction network theory, gene-regulatory networks, genetic-code formalisation, Mathlib and scientific computing. It is a starting survey, not an exhaustive review. See [the ecosystem landscape](Documentation/Ecosystem-Landscape.md), the [upstream integration strategy](Documentation/Integration-Strategy.md) and [reference catalogue](Science/References/README.md).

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
