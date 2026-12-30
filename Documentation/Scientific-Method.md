# Scientific Method and Evidence Policy

## Purpose

Biognosis must preserve a strict distinction between what is observed, inferred, assumed for a model and conjectural. Formalisation is a method of precision; it is not a substitute for scientific evidence.

## Atomic claims

Substantive claims should be recorded in `Science/Evidence/claims.json`. A claim should be narrow enough that its support, scope and limitations can be assessed independently.

Each claim should record a stable identifier; concise statement; scientific evidence status; domain; supporting and contradicting references; type of support; scope and conditions; limitations and uncertainty; formalisation status and relevant Lean declarations; review state.

Do not combine a well-supported observation with a speculative explanation in one claim.

## Evidence status

| Status | Meaning |
|---|---|
| `established` | Strong, convergent support; treated as established within stated scope. |
| `supported` | Substantial support, but material limitations remain. |
| `contested` | Credible evidence or interpretations materially disagree. |
| `preliminary` | Early or limited evidence; replication or broader validation is needed. |
| `hypothetical` | Scientifically motivated possibility not yet adequately evidenced. |
| `assumption` | Premise adopted for a model or derivation, not asserted as empirical fact. |
| `refuted` | Evidence strongly contradicts the claim within stated scope. |

Status applies to the exact claim and scope, not an entire theory or paper. A claim may be established in one regime and unsupported outside it.

## Support type

Record the principal support type: empirical observation or experiment; systematic review or meta-analysis; theoretical derivation; mathematical theorem; computational model or simulation; expert synthesis or standard; conjecture or proposed mechanism.

A mathematical theorem supports a conditional mathematical statement; it does not independently establish the truth of empirical premises.

## Formalisation status

Formalisation is tracked on a separate axis:

| Status | Meaning |
|---|---|
| `not_started` | No formal work has begun. |
| `proposed` | Candidate formalisation outlined. |
| `specified` | Definitions, assumptions and target propositions stated. |
| `partial` | Some relevant definitions or results formalised. |
| `proved` | Stated proposition proved in Lean under recorded assumptions. |
| `computationally_certified` | Computation produces a certificate checked against a formal specification. |
| `scientifically_reviewed` | Domain experts reviewed correspondence between model and science. |
| `deprecated` | Formalisation superseded or no longer recommended. |

A claim may be scientifically established and not formalised. A theorem may be fully proved while its empirical interpretation remains hypothetical.

## Literature review practice

Prefer primary sources for specific experimental findings and foundational mathematical results. Use high-quality reviews to map fields, identify consensus and locate primary literature. Record disagreements and negative results.

For important sources, capture bibliographic identity and persistent identifier; source type and publication status; relevant claims; methods and system studied; assumptions and limitations; corrections, retractions or superseding versions.

Do not infer consensus from citation counts or a single review. Do not treat preprints as peer-reviewed publications.

## Model-to-world correspondence

Every biological model should state its target system and scale; what entities and variables represent; how variables are measured or estimated; governing assumptions; boundary and environmental conditions; parameter provenance and uncertainty; exclusions; and expected domain of applicability.

A model is an abstraction, not a miniature copy of reality. Its usefulness depends on the question and validity of its abstractions.

## Reproducibility

Computational research should record source revision, data provenance, parameter values, units, random seeds, software/toolchain versions and execution environment. Preserve raw data where permitted; otherwise preserve stable identifiers, hashes and access conditions.

## Review and change control

Changes to evidence status require a reason and supporting references. Material disagreement should be documented rather than silently erased. Retractions, corrections and contradictory evidence should trigger review of dependent claims and models.
