# Contributing to Biognosis

Biognosis is a scientific and mathematical research project with a machine-checked Lean library. Contributions must preserve mathematical precision, scientific traceability and clear scope.

## Before starting

1. Read [Architecture](Documentation/Architecture.md).
2. Read [Scientific Method](Documentation/Scientific-Method.md).
3. For Lean work, read [Formalisation Standards](Documentation/Formalisation-Standards.md).
4. Check existing programmes under [Research](Research/README.md).
5. Prefer extending an existing abstraction or programme over creating a parallel one.

Substantial work should state the question, intended result, dependencies, exclusions and acceptance criteria before implementation.

## Scientific contributions

Every substantive assertion should have a stable claim identifier, cite primary literature where available, distinguish observation from interpretation and assumption, record scope and uncertainty, and avoid claiming more generality than the evidence supports. A source's presence in the bibliography is not endorsement of every claim it contains.

## Lean contributions

- Reuse Mathlib abstractions where appropriate.
- Prefer general, composable definitions over premature specialisation.
- State mathematical assumptions explicitly.
- Do not use `sorry`, `admit` or unreviewed axioms in production modules.
- Keep experimental work out of the public root import.
- Distinguish propositions, decision procedures and certificates; prove soundness bridges where feasible.
- Document representation choices and theorem hypotheses.
- Add examples and tests that exercise intended semantics.
- Audit axioms for important public results.

Lean's kernel checks derivations relative to the axioms and definitions in scope; it does not certify empirical truth.

## References and provenance

Use stable `REF-...` identifiers in `Science/References/references.json`. Prefer DOI, arXiv, PubMed, publisher or canonical repository URLs. Do not add copyrighted full text unless redistribution is permitted. Link claims to reference identifiers in `Science/Evidence/claims.json`.

## Scope and quality

A contribution should identify what is being added and excluded, assumptions, dependencies, tests, validation and documentation updates. Material changes to foundational abstractions or project policy require an Architecture Decision Record.

Run before proposing changes:

```bash
lake build
python3 Scripts/validate_science.py
git diff --check
```

A contribution is not complete merely because it compiles. Documentation, provenance, tests and status records must agree with the implementation.
