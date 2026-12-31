# Roadmap

## Current position

The repository, scientific metadata, Lean package and initial upstream integration are established. BGN-PI-0003 now has an implemented compositional core covering system identity, boundaries, environments, two composition constructions, discrete/continuous/stochastic/hybrid interfaces, measurement, uncertainty, causality, dimension-indexed quantities, resource and information processes, and finite-horizon viability.

The [mathematical coverage audit](Mathematical-Coverage-BGN-PI-0003.md) records exact semantics and remaining limits. The implementation passed full CI on commit `6296721d1aaf19db45049cbd8b11a0d04fb38aea` ([run 53031221308](https://github.com/zharia/Biognosis/actions/runs/53031221308)), including a 5,445-target clean-checkout build, source/dependency checks and a 417-declaration axiom audit. The remaining foundation-release gate is external independent mathematical review.

## Programme sequence

1. Repository and scientific knowledge infrastructure.
2. Upstream formalisation assessment and bounded integration.
3. General systems mathematics and compositional process interfaces.
4. Selected biological domains, chosen after mathematical and source audits.
5. Cross-domain integration, independent review and reproducible release.

## Acceptance discipline

No milestone is complete solely because code compiles. Each public abstraction requires precise semantics, assumptions, provenance, examples and relevant theorem tests. Scientific claims require evidence; Lean proofs establish only their stated conditional propositions. A foundation release requires independent review and a complete proof/dependency audit.
