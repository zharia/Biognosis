# Biognosis

**The mathematical foundations of living systems.**

> **Project website:** [Biognosis — A mathematics of living systems](https://zharia.github.io/Biognosis/)

Biognosis is an open scientific and formalisation project to develop rigorous mathematical foundations for biological systems, expressed in machine-checkable form and grounded in scientific evidence.

The repository is the home of the wider research programme. Its principal software artefact is **BioLib**, a Lean 4 library built on Mathlib. The distinction is deliberate:

- **Biognosis** is the research endeavour: scientific questions, concepts, literature, evidence, models, experiments and publications.
- **BioLib** is the formal mathematical library: definitions, structures, propositions, theorems and verified computational constructions.

The ambition is not to translate all biology into code, nor to impose terrestrial biology as the universal template for life. It is to identify and formalise mathematical principles that can describe living systems across physical substrates, scales, organisations and possible forms of life.

> Formalise what can be stated rigorously; distinguish observation from inference; preserve what remains unknown.

## Current status

BGN-PI-0003 is active. The baseline at `546e0ed5c0d504769a97dcf2f4171409a5284935` passed both CI jobs (run [53023234371](https://github.com/zharia/Biognosis/actions/runs/53023234371)). The increment adds system identity and boundaries, open-system exchange, synchronous composition, discrete and continuous-time evolution interfaces, observables, measurement relations, bounded parameter uncertainty, resource balance, information channels and finite-horizon viability.

The public library does not claim stochastic kernels, hybrid automata, general ODE theory, causal identification, dimensional analysis, infinite-horizon viability or a universal definition of life. Those are explicit limitations, not implicit accomplishments. See [the coverage audit](Documentation/Mathematical-Coverage-BGN-PI-0003.md), [roadmap](Documentation/Roadmap.md) and [programme record](Research/Programmes/BGN-PI-0003-mathematical-foundations-and-compositional-core.md).

## Architecture

```text
Biognosis/
├── BioLib/Foundations/   # Substrate-neutral mathematical core
├── BioLib/Examples/      # Vertical model fixtures
├── BioLib/Tests/         # Semantic and theorem tests
├── Science/              # Concepts, claims, references and evidence
├── Documentation/        # Architecture, methods and audits
├── Research/             # Programmes, increments and progress records
└── Scripts/              # Reproducible validation
```

The public entry point is `import BioLib`. The test root is `BioLibTests`. See [Architecture](Documentation/Architecture.md), [Formalisation Standards](Documentation/Formalisation-Standards.md), and [Scientific Method](Documentation/Scientific-Method.md).

## Build

Requires Lean 4 pinned in `lean-toolchain` and Lake:

```bash
lake exe cache get
lake build
```

Physlib is integrated narrowly through `BioLib.Integration.Physlib`; CRNT-Lean and GRN-Lean remain gated on toolchain migration. See [BGN-PI-0002 results](Documentation/Integration-Results-BGN-PI-0002.md).

## Research and evidence

See [research programmes](Research/README.md), [scientific references](Science/References/README.md) and [evidence policy](Documentation/Scientific-Method.md). Formal proof and empirical support are tracked independently.
