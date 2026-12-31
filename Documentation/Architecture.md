# Architecture

## Purpose

Biognosis is a scientific research monorepo. BioLib is its primary Lean 4 library. Scientific literature, evidence records, research programmes, conceptual definitions and formal results remain connected while retaining distinct epistemic roles.

## Mathematical and systems foundations

Mathlib is the default source of general mathematical infrastructure. BioLib adds semantically bounded interfaces: state spaces and admissibility; entity identity; non-geometric boundaries; open-system exchange; transition relations, reachability and invariants; independent and constrained composition; discrete and continuous-time dynamics; discrete stochastic kernels; hybrid automata; observables and measurement; parameter uncertainty and identifiability; acyclic structural causal models with well-founded evaluation and interventions; dimension-indexed quantities; resource and energy balances; relational and probabilistic information channels; and finite-horizon viability.

Important boundaries:
- A product is synchronous; a constrained composition includes an explicit joint compatibility relation.
- An open exchange relation does not imply conservation unless a model states it. A maintenance contract induces a safe internal transition system; its all-finite-horizon viability theorem requires safe states to be internally admissible.
- A continuous flow requires identity, composition and continuous orbits, not differentiability or an ODE.
- A PMF kernel is discrete and normalised by Mathlib; no continuous measurable kernel is implied.
- Hybrid guards and resets do not prove non-Zeno time progress.
- Measurement differs from latent state; set uncertainty differs from probability.
- Causal interventions are structural-model operations, not observational associations.
- Dimension indices prevent cross-dimension arithmetic; canonical units and conversions require a metrology layer.
- Finite-horizon viability is not infinite persistence.

## Scientific and research infrastructure

The `Science/` tree maintains references, atomic evidence claims and concepts. A reference is not a claim; a claim is not automatically a theorem; a theorem is not empirical confirmation. The `Research/` tree records programmes, milestones, reviews and reproducibility.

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

Science + Research ↔ provenance and research links
```

Lean modules do not depend on prose research records at compile time. Provenance is maintained in documentation and structured metadata.

## Package and release strategy

Keep one Lake package until concrete dependency or maintenance constraints justify splitting it. The public `BioLib` root exposes stable foundational APIs; the test root imports examples and theorem tests. Experimental modules must not enter the public root before their semantics and verification are adequate.

Physlib is adopted narrowly at its pinned revision. CRNT-Lean and GRN-Lean remain deferred pending compatible migration and direct-use verification. Unlicensed source code is not copied.

## Computational and proof boundary

Numerical simulation, floating-point computation and machine-checked proofs serve different purposes. A proof establishes a conditional mathematical statement; it does not validate empirical premises. Record assumptions, units, data, seeds, numerical error and provenance for computational results.

Material architecture changes require an Architecture Decision Record.
