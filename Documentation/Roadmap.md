# Roadmap

## Current position

The initial repository, scientific metadata, and Lean package foundations are established. The first upstream integration is implemented narrowly, with Physlib adopted and CRNT/GRN migration gates retained.

The next foundation work is tracked by [BGN-PI-0003 — Mathematical Foundations and Compositional Core](../Research/Programmes/BGN-PI-0003-mathematical-foundations-and-compositional-core.md). Implemented and verified coverage is recorded in [the mathematical coverage audit](Mathematical-Coverage-BGN-PI-0003.md). The programme remains open until its unimplemented stochastic, hybrid, causal, dimensional and infinite-horizon topics receive proper specifications or are explicitly accepted as deferred by review.

## Programme sequence

1. Repository and scientific knowledge infrastructure.
2. Upstream formalisation assessment and bounded integration.
3. General systems mathematics: identity, boundaries, environments, composition, dynamics, measurement, resources, information and viability.
4. Selected biological domains, chosen after mathematical and source audits.
5. Cross-domain integration, independent review and reproducible release.

## Acceptance discipline

No milestone is complete solely because code compiles. Each public abstraction requires precise semantics, assumptions, provenance, examples and relevant theorem tests. Scientific claims require evidence; Lean proofs establish only their stated conditional mathematical propositions. The foundation release gate additionally requires an independent mathematical review and a complete proof/dependency audit.
