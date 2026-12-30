# ADR-0002: Monorepo and initial Lean package

- Status: Accepted
- Date: 2026-12-30

## Context

Biognosis requires linked scientific references, evidence records, formal definitions, research programmes and documentation. Initial scope does not justify multiple independently released packages.

## Decision

Use one monorepo and one Lake package initially. Keep Lean modules modular and scientific/research infrastructure outside the Lean build graph.

## Rationale

A single repository simplifies provenance, review, version alignment and cross-domain development. Modular imports preserve the option of future package extraction if dependency and release constraints justify it.

## Consequences

- BioLib is the primary Lean library.
- Research and evidence artefacts are maintained alongside source code.
- Package splitting requires a later ADR supported by concrete constraints.
- The initial toolchain and Mathlib dependency are pinned.
