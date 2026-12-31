# Biognosis Roadmap

The roadmap sequences the project from reliable foundations to a scientifically useful, composable formal library. Milestones are gated by evidence and acceptance criteria, not calendar optimism.

## M0 — Repository and engineering foundation

**Status:** In progress

Deliverables: repository identity and documentation; pinned Lean/Mathlib; Lake package and public imports; initial systems abstractions; CI build and metadata validation; contribution, security, citation and licence metadata.

Acceptance: clean checkout builds; CI builds library and test roots; metadata validation passes; scope and epistemic standards are documented.

## M1 — Scientific knowledge infrastructure

Deliverables: stable reference catalogue; atomic claim register and evidence statuses; concept register and glossary; source-to-claim provenance; reproducibility template; correction and dispute review process.

Acceptance: stable IDs; metadata integrity checks; independent evidence/formalisation statuses; pilot claim with source and limitation records.

## M2 — Ecosystem integration and architecture review

Deliverables: declaration-level reuse maps for CRNT-Lean, GRN-Lean and the genetic-code formalisation; Physlib and scientific-computing dependency assessment; mathematical coverage and duplication analysis; explicit depend / bridge / extend / cite / defer decisions; version-compatibility experiments and pinned dependency decisions.

Acceptance: each candidate has scope, licence, toolchain, proof-status and API assessment; every high-value existing definition is marked for direct reuse, bridge, extension or justified non-use; no external dependency without a recorded decision and clean integration build; BioLib boundaries reviewed against existing work. The implementation work is sequenced in [BGN-PI-0002 — Upstream Formalisation Reuse and BioLib Integration](../Research/Programmes/BGN-PI-0002-upstream-formalisation-integration.md); its executed decisions are recorded in [the integration results](Integration-Results-BGN-PI-0002.md). Physlib is now directly integrated. CRNT-Lean and GRN-Lean remain explicitly deferred pending upstream toolchain migration; genetic-code source reuse is blocked by the absence of a declared licence.

## M3 — General mathematical foundations

**Execution plan:** [BGN-PI-0003 — Mathematical Foundations and Compositional Core](../Research/Programmes/BGN-PI-0003-mathematical-foundations-and-compositional-core.md) is the active proposed increment for closing the gaps in system semantics, composition, dynamics, measurement, physical/informational processes and life-relevant properties.

Candidate subjects: state spaces and admissibility; systems, boundaries and environments; transitions, reachability and invariants; interactions, coupling and composition; observables and measurement; continuous, discrete and stochastic dynamics; uncertainty and parameter spaces.

Acceptance: definitions have explicit semantics; foundations are composable and tested; no biological interpretation is smuggled into substrate-neutral abstractions; public APIs reviewed before stable domain modules depend on them.

## M4 — Initial biological domains

Selection and validation examples must follow the mathematical coverage and upstream-reuse gates in [BGN-PI-0003](../Research/Programmes/BGN-PI-0003-mathematical-foundations-and-compositional-core.md).

Initial candidates: chemical species and reaction networks; molecular information and sequence transformations; gene regulation; energy and thermodynamic constraints; persistence, viability and adaptation.

Selection follows M2/M3 findings. Existing work should be reused or integrated where scientifically and technically appropriate.

Acceptance: bounded programme per domain; source-backed specification; theorem statements accurately reflect assumptions; examples and tests cover edge cases; scientific review recorded.

## M5 — Integrated research and release

Deliverables: cross-domain examples; documentation and generated API reference; reproducibility and release process; publication-quality descriptions; external review and archival citation.

Acceptance: release scope explicit; public claims match implemented and reviewed functionality; dependency and axiom audits available; versioned release rebuilds from a clean environment.

## Scope control

This roadmap is not permission for uncontrolled expansion. New work must satisfy an existing milestone or be proposed as a separately justified programme. Do not add a domain merely because it is interesting; first establish the question, dependency and acceptance criteria.
