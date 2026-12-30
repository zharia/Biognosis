# Lean and Mathematical Biology: Initial Ecosystem Landscape

**Review status:** Initial survey; not exhaustive.

## Summary

There is no single comprehensive biological counterpart to Mathlib. Current efforts are concentrated in particular biological formalisms and use cases. Biognosis can provide a broader compositional framework while reusing specialised work rather than competing with it.

This survey is a snapshot. Repository activity, toolchain compatibility, proof coverage and licensing must be checked again before adopting any dependency.

## Relevant Lean projects

### CRNT-Lean

- Repository: https://github.com/marpaia/crnt-lean
- Focus: chemical reaction network theory in Lean 4.
- Relevance: a domain-specific formalisation connecting reaction-network structure, stoichiometry, kinetics and dynamical properties.
- Architectural significance: demonstrates that important biochemical mathematics can be formalised as a reusable library.
- Integration posture: study abstractions and theorem interfaces; do not duplicate results without reason. Assess licence and toolchain compatibility before direct dependency.

### GRN-Lean

- Repository: https://github.com/marpaia/grn-lean
- Focus: gene-regulatory circuits from a Hill-kinetic ODE perspective.
- Relationship: project documentation identifies CRNT-Lean as a source of general dynamics and fixed-point mathematics.
- Integration posture: map abstractions and results against future BioLib genetics, gene regulation and dynamics modules.

### Formalisation of the genetic code in Lean

- Preprint: https://arxiv.org/abs/2610.36343
- Authors: Colin T. Jones and Tyler R. Josephson.
- Focus: formal models of nucleic-acid bases, amino acids, transcription, translation, replication and mutation, including properties of the genetic code.
- Status: arXiv preprint; do not describe as peer-reviewed unless status changes.
- Integration posture: examine definitions, semantic assumptions and theorem scope before considering reuse.

## Mathematical infrastructure

### Mathlib

- Repository: https://github.com/leanprover-community/mathlib4
- Role: primary general-purpose mathematical dependency.
- Policy: prefer Mathlib for established mathematics; contribute upstream where a result is general-purpose and suitable.

### Physlib

- Repository: https://github.com/leanprover-community/physlib
- Role: formalisation of mathematical physics.
- Relevance: potentially useful for physical foundations, but not a biological ontology.

### SciLean

- Project: https://scilean.github.io/
- Role: scientific computing and differentiable programming in Lean.
- Relevance: numerical and differentiable scientific models. Current maintenance and compatibility require review before adoption.

## Gaps and opportunities

Candidate opportunities include substrate-neutral system and state abstractions; system boundaries and system–environment relations; cross-domain composition and multiscale systems; explicit uncertainty and empirical parameter provenance; viability and persistence under energetic constraints; morphogenesis and spatial organisation; biological communication and information transfer; evolutionary dynamics; neural and electro-biological systems; and formal links between mathematical results and scientific evidence.

These are candidate directions, not claims that no prior work exists. Each requires focused literature and software review.

## Adoption criteria

Before adopting an external library, assess mathematical semantics and theorem coverage; actual proof status, axioms and unfinished obligations; Lean and Mathlib compatibility; API stability and maintainership; licence compatibility; documentation and scientific provenance; and whether dependency or independent re-formalisation is preferable.

A repository's existence or successful build is not sufficient evidence of correctness, completeness or scientific validity.

## Sources

See [references.json](../Science/References/references.json). Revise this landscape during ecosystem integration and whenever a dependency decision is proposed.


## Detailed integration review — 2026-12-30

The detailed review is recorded in [Integration Strategy](Integration-Strategy.md). The principal findings are:

- **CRNT-Lean** provides reusable native definitions for finite chemical reaction networks: species-indexed natural-valued complexes, directed reactions, finite indexed networks, reaction vectors and stoichiometry. It also provides substantial kinetic, dynamical, stochastic and network-theoretic results. Its current Lean/Mathlib 4.34.0 pin is incompatible with BioLib's 4.37.1 pin without migration and build verification. Reuse is a priority; direct dependency is deferred.
- **GRN-Lean** provides a LOICA-aligned gene-regulatory circuit model, Hill-kinetic dynamics, signed interaction graphs and structural certificates. It reuses CRNT-Lean mathematics and pins Lean/Mathlib 4.31.0 plus an older CRNT-Lean revision. Treat it as a specialist model, not a universal gene-regulatory ontology. Direct dependency is deferred.
- **Physlib** provides curated mathematical physics modules relevant to electromagnetism, wave propagation, fluid transport, mechanics, thermodynamics and tensor analysis. Its current Lean/Mathlib 4.37.1 pin matches BioLib. It is the first specialist dependency candidate for a minimal import/build experiment.
- **Genetic-code formalisation** is a 2026 preprint describing formal definitions and theorems for nucleic-acid bases, amino acids, transcription, translation, replication and mutation. The paper reports Lean 4.17.0-rc1. The accessible methods section points to an ATOMS Lab GitHub organisation but does not identify a specific source repository or licence; code reuse remains unverified.
- **Legacy SciLean** is explicitly deprecated and should not be added as a dependency. Its stated successors (NumLean, NumLeanAD and a new SciLean) require an independent current review before any use.

The default policy is now explicit: reuse upstream declarations directly where semantics match; bridge or extend them where BioLib needs composition; create a new definition only for a genuine semantic gap. Do not duplicate upstream types solely for namespace consistency.
