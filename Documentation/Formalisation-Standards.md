# Formalisation Standards

## Objective

BioLib should formalise mathematical structures and results that clarify biological reasoning, improve composability or enable reliable verification. Formalisation is not a contest to maximise theorem count or code volume.

## Mathematical statement first

Before implementing a definition or theorem, write down the intended mathematical object; domain and codomain; assumptions and parameter conditions; intended interpretation; equivalent or competing definitions; target result; known counterexamples and limiting cases.

The Lean encoding must preserve this meaning. If implementation forces a material semantic change, update the specification.

## Reuse and abstraction

- Search Mathlib before introducing new general mathematics.
- Prefer established structures and typeclasses where they fit the semantics.
- Do not generalise prematurely: abstractions need a clear mathematical role and meaningful use.
- Do not specialise a general theorem to biology unless the specialisation adds scientific meaning or useful API structure.
- Avoid embedding empirical assumptions into generic mathematical types.

## Assumptions and axioms

Production modules must not contain `sorry`, `admit` or unreviewed axioms. Deliberate axioms or additional assumptions must be explicit, justified and documented.

Important public theorems should have their axiom dependencies audited. Lean's kernel checks the derivation relative to axioms and definitions in scope; it does not certify empirical truth.

## Definitions and propositions

Where useful, distinguish a mathematical predicate; a computable test or decision procedure; a certificate format; and a theorem connecting computation or certificate to the predicate.

A computable result must not be described as proof of a broader statement than its soundness theorem warrants.

## Numerical methods

Numerical approximations, simulations and floating-point algorithms are distinct from exact proofs. State error bounds and assumptions where available. If a numerical method produces a proof certificate, formalise and test the certificate checker.

## Module structure

Use domain-oriented modules and stable import paths. Each module should explain the mathematics, intended semantics, dependencies, assumptions, references and current limitations. Experimental work should be isolated from the public root import.

## Tests and examples

Add construction examples, boundary and degenerate cases, counterexample tests, theorem tests for intended properties, regression tests and computational tests for executable procedures. Test semantics, not merely compilation.

## Documentation and acceptance

For material results, connect formal declarations to mathematical sources, scientific claims, assumptions and scope, tests and review status.

A formalisation is ready for stable public use when semantics are clear, assumptions explicit, proof obligations discharged, tests adequate, documentation current and scientific correspondence reviewed to the level appropriate for the claim.
