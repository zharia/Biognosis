# ADR-0001: Project and library identity

- Status: Accepted
- Date: 2026-12-30

## Context

The repository contains a broad scientific and mathematical research endeavour, while its principal software deliverable is a Lean library. One name should not be forced to carry both meanings.

## Decision

- Repository and research project: **Biognosis**.
- Primary Lean library: **BioLib**.
- The repository is the monorepo for code, scientific knowledge, research programmes and documentation.
- BioLib is the primary formal software artefact within that repository.

## Rationale

The distinction is conceptually clear and permits the research programme to grow beyond a single library. The library remains a well-defined artefact without implying all research activity is code.

## Consequences

- Repository: `zharia/Biognosis`.
- Lean package and namespace: `BioLib`.
- Public import: `import BioLib`.
- Research records use Biognosis programme identifiers.
- Documentation preserves the distinction.
