# External Formalisation Integration Strategy

**Review snapshot:** 2026-12-30  
**Status:** Initial technical assessment; dependency decisions are provisional until BioLib integration builds are verified.

## 1. Governing policy: reuse before redefinition

BioLib is intended to compose formalised knowledge, not to compete with every specialist Lean library.

For each proposed mathematical or biological concept, the default order is:

1. Search Mathlib and the relevant specialist libraries for an existing definition and theorem API.
2. Reuse the upstream declaration directly when its semantics match the intended model.
3. Add a thin BioLib bridge, adapter, notation layer or theorem only where this improves composition or records a genuine semantic correspondence.
4. Extend an upstream structure when the additional fields express a real domain-specific refinement.
5. Introduce a distinct BioLib definition only when no suitable upstream definition exists or its semantics are materially different. Document the difference and, where possible, prove a mapping or equivalence.

Do not create a second Species, Complex, Reaction, Network, PhaseSpace, field, flow or sequence model merely to obtain a preferred namespace. A namespace alias (abbrev) or adapter is preferable to a second type when the underlying object is the same.

A successful build is not sufficient for adoption. Each imported result must be checked for meaning, hypotheses, theorem status, axioms, proof holes, source correspondence and version compatibility.

## 2. Integration vocabulary

| Decision | Meaning |
|---|---|
| **Depend** | Import the upstream Lean declaration from its package; retain upstream identity and provenance. |
| **Bridge** | Add a thin BioLib definition or theorem that connects upstream objects to another model without replacing them. |
| **Extend** | Build a domain-specific structure or predicate on top of an upstream abstraction. |
| **Cite** | Record the result as relevant prior work without importing its code. |
| **Port** | Re-formalise a result only when direct reuse is unavailable or unsuitable; preserve attribution and explain semantic differences. |
| **Defer** | Do not add the package until compatibility or proof-scope questions are resolved. |
| **Do not depend** | Explicitly reject a package as a dependency for the current architecture, while retaining any relevant citation. |

## 3. Candidate integration matrix

| Candidate | Mathematical / domain coverage | Toolchain snapshot | Licence | Decision |
|---|---|---|---|---|
| Mathlib4 | General mathematics and core Lean ecosystem | BioLib and current Mathlib pin: Lean/Mathlib 4.37.1 | Apache-2.0 | **Depend**; primary mathematical foundation |
| Physlib | Mathematical physics, including electromagnetism, waves, fluid dynamics, mechanics, thermodynamics, tensors and variational calculus | Lean/Mathlib 4.37.1; reviewed commit cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39 | Apache-2.0 | **Adopt as first specialist dependency candidate**; perform import/build smoke tests |
| CRNT-Lean | Chemical reaction networks, stoichiometry, kinetics, equilibria, persistence, stochastic systems, network composition and supporting dynamical mathematics | Lean/Mathlib 4.34.0; reviewed commit 7386777488a41efd92e6abc2bccf889fb611660e | MIT | **High-priority reuse; defer direct dependency** pending compatibility migration and integration build |
| GRN-Lean | LOICA-oriented gene-regulatory circuits, Hill kinetics, signed interaction graphs, structural certificates and associated dynamics | Lean/Mathlib 4.31.0; reviewed commit 070ba8da6a09bdc4b0550396c61611668768bc0b; pins a specific older CRNT-Lean commit | MIT | **Reuse specialist API; defer direct dependency** until its CRNT dependency and toolchain are compatible |
| Genetic-code formalisation | Nucleic-acid bases, amino acids, transcription, translation, replication, mutation and properties of the standard genetic code | Paper reports Lean 4.17.0-rc1 and Mathlib4 | Preprint; code licence/repository not yet verified | **Cite and investigate source availability**; no package dependency decision |
| SciLean (legacy repository) | Proof-of-concept scientific computing, symbolic transformations, differentiation and numerical algorithms | Reservoir reports an old Lean 4.28.0-rc1 snapshot failing to build | Apache-2.0 | **Do not depend on legacy repository**; it is explicitly deprecated |
| NumLean / NumLeanAD / successor SciLean | Successor projects named by the deprecated SciLean repository for arrays, AD, rounding-error bounds and numerical algorithms | Requires a separate current audit | To be verified per repository | **Future review only**; do not infer compatibility from the legacy project |

Reviewed upstream snapshots: CRNT-Lean 7386777488a41efd92e6abc2bccf889fb611660e (2026-11-03); GRN-Lean 070ba8da6a09bdc4b0550396c61611668768bc0b (2026-07-22); Physlib cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39 (2026-12-30). Toolchain values are repository declarations or ecosystem build records observed during this review. They are not claims that every module has been independently rebuilt by BioLib.

## 4. Specialist project assessments

### 4.1 CRNT-Lean

Repository: https://github.com/marpaia/crnt-lean

CRNT-Lean is the most directly relevant existing formalisation for chemical and metabolic reaction systems. Its core representations include:

- CRNT.Complex S, an abbreviation for S → ℕ, assigning a natural stoichiometric coefficient to each species;
- CRNT.Reaction S, a directed source/target pair of complexes;
- CRNT.Network S, a finite indexed family of reactions over a finite species type;
- reaction vectors and stoichiometric subspaces;
- reaction graphs, linkage classes, weak reversibility and deficiency;
- kinetic abstractions and mass-action vector fields;
- equilibrium, persistence, stability, stochastic and compositional results.

Its mathematics layer also contains reusable material on forward flows, Lyapunov/LaSalle methods, Nagumo invariance, P-matrix univalence, fixed-point theory, linear algebra and geometry. These declarations are potentially valuable beyond chemical reaction networks, but their assumptions and generality must be assessed declaration by declaration.

**BioLib reuse rule:** do not introduce competing core Complex, Reaction or finite Network structures if the CRNT definitions meet the use case. The intended BioLib chemistry layer should import and use these declarations directly. BioLib may add bridges to its substrate-neutral state and transition abstractions, or extend a CRNT network with spatial, energetic, informational or environmental state where the extension is mathematically justified.

**Important semantic boundaries:**

- CRNT species are drawn from a finite type with decidable equality; this is appropriate for finite networks, not automatically for every potentially infinite or open-ended substrate.
- A complex is a natural-valued stoichiometric vector; it is not itself a concentration state.
- A reaction is a directed edge between complexes; kinetic laws and trajectories are separate layers.
- The network indexes reaction channels, allowing parallel reactions.
- The library documents both proved results and restricted/conditional frontiers. A module's presence or successful elaboration must not be mistaken for proof of an unrestricted classical theorem.

**Compatibility:** current master declares Lean 4.34.0 and Mathlib v4.34.0, while BioLib is pinned to 4.37.1. Direct use is deferred until a compatible upstream revision or maintained compatibility strategy is identified and a clean BioLib build proves the integration. The repository is MIT-licensed.

Primary technical entry points: CRNT.Basic.Complex, CRNT.Basic.Reaction, CRNT.Basic.Network, docs/architecture.md, docs/design.md, docs/field-map.md and the per-area documentation.

### 4.2 GRN-Lean

Repository: https://github.com/marpaia/grn-lean

GRN-Lean formalises gene-regulatory circuits in a Hill-kinetic ODE perspective, with a design object aligned to LOICA. Its modules include:

- GRN.Basic: node kinds, nodes, edges and the LOICA-oriented GRN design object;
- GRN.InteractionGraph: signed species-to-species interaction graph and sign extraction from operator kinetics;
- GRN.Certificate: monotonicity, positive feedback and negative feedback certificates;
- GRN.Dynamics.*: Hill-kinetic vector fields, steady states, dose response, EC50, invariant boxes and related dynamical results;
- GRN.Interop: lossless JSON interoperability with LOICA-shaped design data.

Its architecture explicitly reuses CRNT-Lean for general dynamical and fixed-point mathematics, including Nagumo invariance, P-matrix/Gale–Nikaido univalence and determinant sign machinery.

**BioLib reuse rule:** use GRN-Lean as the specialist reference and, when compatible, dependency for LOICA-compatible gene-regulatory circuits and Hill-kinetic results. Do not treat its GRN structure as a universal ontology for all gene-regulatory systems: it deliberately mirrors a particular circuit/design representation. A broader BioLib genetics or regulatory abstraction must be justified independently and should bridge to this model where appropriate, not silently replace it.

The certificate layer also has a meaningful boundary: structural graph predicates and their kernel-checkable proofs are distinct from the extraction of signs from kinetic data and from the analytic theorem connecting a certificate to a dynamical property. Preserve those distinctions.

**Compatibility:** current master declares Lean/Mathlib 4.31.0 and pins CRNT-Lean at a specific older commit. Direct adoption therefore depends on a compatible CRNT-Lean revision and a tested toolchain migration. The repository is MIT-licensed.

### 4.3 Genetic-code formalisation

Preprint: https://arxiv.org/abs/2610.36343

Jones and Josephson formalise nucleic-acid bases, amino acids, transcription, translation, replication and mutation. The work proves properties including transcription injectivity, translation non-injectivity and sequence-length preservation under specified operations.

This is a valuable existing starting point for molecular information and sequence transformations. It also explicitly discusses model boundaries: canonical amino-acid assumptions, codon mappings, template versus coding strands, splicing and biological exceptions.

**BioLib reuse rule:** prefer the authors' actual definitions and theorem statements if the source is made available under a compatible licence and can be built or migrated. The paper reports Lean 4.17.0-rc1 and Mathlib4. Its methods section points to the ATOMS Lab GitHub organisation rather than identifying a specific repository in the accessible paper text; the source repository and licence therefore remain unverified in this review. Do not claim code-level reuse until the exact source is located and inspected.

If the source remains unavailable, a future BioLib implementation should cite the paper, compare its formal semantics carefully, and explicitly identify itself as an independent formalisation rather than a reuse of the authors' code.

### 4.4 Physlib

Repository: https://github.com/leanprover-community/physlib

Physlib is a curated, community-maintained library of formalised physics. Its current declared Lean and Mathlib versions match BioLib's 4.37.1 pin. Its package exposes separate Physlib, PhyslibAlpha and QuantumInfo targets; the Alpha target has a lighter review process and QuantumInfo retains distinct conventions and review norms.

Particularly relevant existing modules include:

- Electromagnetism: fields, potentials, current densities and Maxwell equations;
- Classical mechanics: configuration spaces, phase spaces, Hamiltonian mechanics and wave equations;
- Fluid dynamics: flow, continuity, momentum, Cauchy stress and thermodynamic extensions;
- Mathematical infrastructure: gradients, divergence, tensors, inner-product spaces, variational calculus and related analysis.

**BioLib reuse rule:** Physlib is the first adopted specialist package. The initial integration imports only `Physlib.FluidDynamics.Basic` and aliases `FluidDynamics.MassDensity` and `FluidDynamics.VelocityField` without redefining them. Import further modules only when a concrete BioLib domain needs them; do not make all of Physlib part of the public BioLib root. Use its physical definitions and theorems for physical mechanisms, while BioLib supplies biological interpretation and cross-domain composition.

Potential applications include electro-biological communication, field-mediated interactions, wave propagation, transport, locomotion and energy/thermodynamic constraints. These are use cases to investigate, not claims that Physlib already contains biological models.

Prefer the curated Physlib target for stable dependencies. Treat PhyslibAlpha and QuantumInfo as separately assessed targets rather than assuming their review and API guarantees are identical.

### 4.5 SciLean and successor projects

The legacy lecopivo/SciLean repository explicitly states that it is deprecated and superseded by NumLean, NumLeanAD and a new SciLean project. Its earlier implementation also has old Lean pins and an OpenBLAS linking requirement.

BioLib should not add the deprecated repository as a dependency. If a concrete need arises for differentiable programming, numerical arrays, verified rounding-error bounds or numerical algorithms, review the successor projects individually and keep executable numerical infrastructure distinct from theorem-level mathematical foundations.

## 5. How BioLib should integrate upstream definitions

### 5.1 Preserve upstream identity

When an upstream type is semantically suitable, use it directly. For example, a BioLib chemistry module should consume CRNT.Complex S and CRNT.Reaction S rather than define structurally identical local types.

A local alias may improve discoverability without creating a second type:

    abbrev BioLib.Chemistry.Complex := CRNT.Complex

Such aliases should be introduced only where they improve API clarity. They must not conceal the upstream origin.

### 5.2 Add bridges, not duplicate models

A bridge should state the exact correspondence between two representations. Examples include:

- a map from a CRNT concentration vector to a BioLib system state;
- a theorem that a CRNT reaction transition preserves a BioLib invariant;
- an extension that attaches energy or environmental state to an existing reaction network;
- a mapping between a GRN signed interaction graph and a more general interaction representation.

A bridge must state whether it is an equivalence, an embedding, a forgetful projection or a one-way interpretation. Do not imply stronger correspondence than is proved.

### 5.3 Extend only when the semantics require it

Use structure extension or composition when adding genuinely new data. For example, an energetic reaction model may contain a CRNT network together with an energy state, energy-transfer law and admissibility constraints. The original CRNT network remains intact as a component.

### 5.4 Keep specialist assumptions local

Finite species, mass-action kinetics, Hill kinetics, Euclidean spatial geometry, three-dimensional electromagnetic fields and canonical genetic codes are useful model choices. None should become universal assumptions of BioLib's substrate-neutral foundations.

### 5.5 Keep proofs and evidence distinct

Upstream theorem reuse transfers a formal result under its stated assumptions. It does not validate empirical parameters, biological interpretation or a proposed model's fit to nature. Preserve references, assumptions and model correspondence in BioLib documentation.


### 5.6 Relationship to BioLib's initial transition-system scaffold

BioLib's initial StateSpace and DynamicalSystem abstractions are relational: a state carrier with admissibility and a transition relation from which reachability is generated inductively. CRNT-Lean's reusable dynamics layer includes continuous-time ODE solution curves and Mathlib's continuous Flow/semiflow structure, with explicit existence, uniqueness and regularity assumptions.

These are related but not interchangeable mathematical objects. The BioLib transition relation can represent discrete, abstract or event-driven steps; an ODE flow represents parameterised continuous evolution. Do not replace either with the other, and do not create a second continuous-flow theory if CRNT-Lean's abstractions suffice. A future bridge may construct a transition relation from a flow (for example, evolution over a chosen time interval), or interpret discrete transitions as a separate dynamical model, but must state the sampling/time semantics and prove the required correspondence.

This distinction is important for CX and other computational substrates, where discrete update rules, continuous fields, stochastic jumps and hybrid evolution may coexist.

## 6. Dependency and version policy

1. Keep Mathlib as the sole mandatory general-purpose mathematical foundation; specialist packages add domain APIs, not a competing foundational layer.
2. Add a specialist package only when a concrete BioLib module imports it.
3. Pin exact compatible revisions in lake-manifest.json; do not depend on moving branches for reproducible builds.
4. Require a clean build of all BioLib public and test roots after adding a dependency.
5. Record the package's Lean and Mathlib revisions, licence, upstream commit, imported modules and relevant proof-status evidence.
6. Avoid simultaneous incompatible Mathlib revisions. Do not solve version conflicts by silently copying upstream declarations.
7. Prefer upstream compatibility work or a reviewed migration over maintaining a long-lived private fork.
8. If an upstream package cannot be integrated, document the blocker and retain a reference-level relationship until it can.

## 7. Executed integration sequence and decisions

1. BioLib's Lake configuration now pins Physlib at the exact 4.37.1-compatible revision; `lake-manifest.json` locks its transitive graph.
2. `BioLib.Integration.Physlib` directly aliases the selected FluidDynamics field types; the test root checks definitional identity.
3. CRNT-Lean remains deferred pending a controlled 4.37.1 migration. The upstream revision reviewed here is still pinned to Lean/Mathlib 4.34.0.
4. GRN-Lean remains deferred because it is pinned to Lean/Mathlib 4.31.0 and an older CRNT-Lean revision; its migration depends on the CRNT result.
5. Genetic-code source is recovered, but code reuse is rejected pending a verifiable licence.
6. The deprecated SciLean repository remains excluded; successors require a concrete numerical-computing use case.

See [BGN-PI-0002 integration results](Integration-Results-BGN-PI-0002.md) for exact revisions, decisions and outstanding CI evidence.

## 8. Remaining follow-on sequence

1. Complete BioLib's clean-checkout build and direct Physlib integration test when GitHub Actions runner assignment recovers.
2. Complete the isolated CRNT-Lean 4.34.0 → 4.37.1 migration probe; if green, test direct imports of `CRNT.Complex`, `CRNT.Reaction` and `CRNT.Network` against BioLib's locked Mathlib/Physlib graph. If red, classify exact source/API blockers and defer without copying declarations.
3. Run the GRN-Lean migration probe against the same migrated CRNT source only after CRNT succeeds.
4. Keep genetic-code source paper-only until a compatible licence or explicit permission is supplied.
5. Review successor SciLean/NumLean repositories only when BioLib has a concrete numerical-computing requirement.

## 9. Review limitations

This is a repository- and documentation-level technical assessment, not a full proof audit of every theorem in CRNT-Lean, GRN-Lean or Physlib. CRNT-Lean's field map and semantic audit provide unusually detailed coverage information, but important theorems still require declaration-level inspection before being relied upon. GRN-Lean's README and source modules were inspected for its core design and certificate layers. Physlib's package metadata, exact package pin, licence and selected FluidDynamics module were inspected; a thin direct-use adapter and test have been added. The genetic-code source repository was recovered, but it declares no licence.

Update this document when upstream versions, APIs, licences or proof status materially change.
