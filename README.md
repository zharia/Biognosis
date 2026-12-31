# Biognosis

**The mathematical foundations of living systems.**

> **Project website:** [Biognosis — A mathematics of living systems](https://zharia.github.io/Biognosis/)

Biognosis is an open scientific and formalisation project to develop rigorous mathematical foundations for biological systems, expressed in machine-checkable form and grounded in scientific evidence.

Its principal software artefact is **BioLib**, a Lean 4 library built on Mathlib. Biognosis is the research endeavour—scientific questions, concepts, literature, evidence, models and experiments—while BioLib provides reusable mathematical definitions, structures, propositions and proofs.

The ambition is not to translate all biology into code or impose terrestrial biology as the universal template for life. It is to identify mathematical principles capable of describing living systems across physical substrates, scales and organisations.

## Current position

BGN-PI-0003's implementation is complete and CI-verified on [`6296721d1aaf19db45049cbd8b11a0d04fb38aea`](https://github.com/zharia/Biognosis/commit/6296721d1aaf19db45049cbd8b11a0d04fb38aea). The full build, source/dependency audits and axiom audit passed in [CI run 53031221308](https://github.com/zharia/Biognosis/actions/runs/53031221308). An external independent mathematical review remains outstanding before foundation release. Its public mathematical core includes system identity and boundaries, open-system exchange, independent and constrained composition, discrete and forward-time continuous dynamics, discrete stochastic kernels, hybrid automata, observables, measurement and uncertainty, acyclic structural causal interventions, dimension-indexed quantities, resource and energy balances, relational and probabilistic information channels, and finite-horizon viability.

The library explicitly does not claim empirical validation, a universal definition of life, general ODE theory, continuous-state stochastic kernels, non-Zeno results, unit conversion, causal discovery or infinite-horizon persistence. See the [coverage audit](Documentation/Mathematical-Coverage-BGN-PI-0003.md), [second-pass review](Documentation/Review-BGN-PI-0003.md), [roadmap](Documentation/Roadmap.md) and [programme record](Research/Programmes/BGN-PI-0003-mathematical-foundations-and-compositional-core.md).

## Build

Requires the Lean version pinned in `lean-toolchain` and Lake:

```bash
lake exe cache get
lake build
```

The public entry point is `import BioLib`; the test root is `BioLibTests`. Physlib is adopted narrowly. CRNT-Lean and GRN-Lean remain gated on compatible migration. See [BGN-PI-0002](Documentation/Integration-Results-BGN-PI-0002.md).

## Scientific method

Formal proof, model assumptions and empirical support are separate. A theorem establishes its conditional mathematical statement; it does not validate the empirical premises. See [Scientific Method](Documentation/Scientific-Method.md) and [Formalisation Standards](Documentation/Formalisation-Standards.md).
