# Dependency and licence audit — BGN-PI-0003

**Audit date:** 2026-12-31  
**Toolchain:** `leanprover/lean4:v4.37.1`  
**Lock source:** repository `lake-manifest.json`

## Direct dependencies

| Package | Requested revision | Resolved revision | Licence | Decision |
|---|---|---|---|---|
| Mathlib | `v4.37.1` | `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf` | Apache-2.0 | General mathematics; reused directly |
| Physlib | `cd4d4e0bf5056da7e13cb1b739535c4a08d4cb39` | same | Apache-2.0 | Narrow adapter; upstream type identity preserved |

## Locked transitive dependencies

Every transitive dependency below is pinned to the immutable 40-character revision in the manifest. Licences were checked against the `LICENSE` file at the resolved revision.

| Package | Resolved revision | Licence |
|---|---|---|
| plausible | `a8bf4891aaf66ddc65658bd750547a9bf92d24e9` | Apache-2.0 |
| LeanSearchClient | `bb1df0f7eae8bd95584b37b5f6bd33c6440d2e3c` | Apache-2.0 |
| importGraph | `f0ec96a5dd1e6b3bc30b24b8d4a8654f44400fb4` | Apache-2.0 |
| proofwidgets | `b73b2425e20b658d63cd5ae2ed30be6348834470` | Apache-2.0 |
| aesop | `ca855b22e68cfea2e5c1c10cc7df40ed293e1cc2` | Apache-2.0 |
| Qq | `18f91fdfbd847b5caa9f53cab0431d61a070bb7e` | Apache-2.0 |
| batteries | `18769424d1fbdc9c879be31a1c59d2f3aa5622b1` | Apache-2.0 |
| Cli | `34f029c3662d55f9d83b8231c636030769aaa555` | MIT |

The manifest records immutable resolved revisions even where the upstream Lake configuration requests a moving branch such as `main` or `master`. The lock file, not the branch name, determines the build inputs.

## Reuse and licensing decisions

- No source code from CRNT-Lean or GRN-Lean is vendored by this increment.
- Their migration probes operate on reviewed upstream revisions in isolated CI checkouts.
- Genetic-code source remains excluded because its licence is undeclared.
- No new package was introduced for BioLib's stochastic interfaces; Mathlib's PMF is reused.

## CI enforcement

`Scripts/audit_dependencies.py` checks the toolchain, exact direct dependency pins, the reviewed transitive package set, immutable resolved revisions and the reviewed licence map. Any dependency addition, revision drift or unreviewed package fails CI. This is a manifest/licence inventory check, not a substitute for reviewing the licence terms of future code copied from an upstream project.
