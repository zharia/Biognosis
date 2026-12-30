# AGENTS.md — Biognosis Engineering SOP

This file defines the repository-wide operating procedures for human contributors and coding agents. It is authoritative for work performed in this repository unless the user explicitly authorises a narrowly scoped exception.

## 1. Governing principles

1. **Follow the authorised scope.** Implement the requested work and necessary supporting changes only. Do not expand scope, introduce speculative abstractions, or undertake adjacent refactors without approval.
2. **Reuse before redefining.** Search BioLib and its documented upstream ecosystem before introducing a type, theorem, interface, or domain model. Prefer direct upstream declarations and thin, explicit adapters. Never duplicate an upstream definition merely to obtain a local namespace or preferred API.
3. **Preserve mathematical meaning.** State the semantics and assumptions of every model and bridge. Distinguish equivalence, embedding, projection, interpretation, and partial correspondence. Prove the strength claimed; do not overstate it.
4. **Evidence before assertion.** A change is not complete because code was written, a workflow was queued, or documentation says it is complete. Verify the relevant build, tests, static checks, CI, and repository state.
5. **Keep documentation current.** Update the README, architecture/integration records, programme increment, progress log, and decision records as part of the same workstream.
6. **Prefer the smallest maintainable change.** Keep dependencies, imports, adapters, tests, and public API surface narrow.
7. **Do not silently alter foundational choices.** Changes to the Lean toolchain, Mathlib baseline, dependency graph, trust model, licensing posture, or architecture require an explicit impact assessment and architecture decision.

## 2. Git and branch authorisation — mandatory

**Do not create a branch unless the user has explicitly authorised that branch or explicitly authorised branch creation for the current task.**

- The default workflow is to work on the repository's existing default branch (main unless repository configuration says otherwise), when the user has authorised the requested changes.
- Do not create branches for convenience, isolation, experimentation, parallelism, automation, or personal preference.
- Do not create a branch merely because a tool or workflow commonly expects one.
- Do not create temporary, backup, feature, release, hotfix, worktree, or other branches without explicit permission.
- Do not infer permission to create a branch from permission to edit the repository, implement a programme increment, commit changes, or create a pull request.
- If the task cannot safely or technically proceed on the authorised existing branch, stop before creating a branch and ask the user for explicit permission. Explain the concrete constraint and proposed branch name.
- Never switch, reset, rebase, force-push, delete, or otherwise rewrite an existing branch without explicit authorisation.
- Do not create a pull request unless the user explicitly requests one. Permission to commit or complete an increment is not permission to open a PR.
- Before writing, inspect the current default branch and HEAD. After writing, verify the resulting commit and branch. Do not claim a change is on main unless the repository confirms it.
- If a user explicitly names a branch for a task, use only that branch; do not create additional branches.

This policy is a hard constraint, not a preference. When in doubt, do not create the branch.

## 3. Standard execution procedure

### 3.1 Establish the working state

Before changing files:

- Confirm repository identity, default branch, current branch/ref, and HEAD commit.
- Inspect the working tree or equivalent repository state where available; do not overwrite unrelated changes.
- Read this file and any more-specific AGENTS.md governing the target path.
- Read the relevant README, architecture documents, programme increment, sprint/milestone status, and prior progress records.
- Identify deliverables, acceptance criteria, dependencies, and explicit exclusions.
- Check whether work is already implemented or partially complete. Do not duplicate it.

### 3.2 Plan and execute

- Use the existing programme increment and its milestone/sprint structure where one exists.
- If no suitable increment exists and the task is substantial, propose or create a bounded increment only when that is within the user's request.
- Work in coherent, reviewable batches. Complete related tasks together; avoid needless one-file-at-a-time iteration.
- Keep changes within the approved scope. Record newly discovered prerequisites or blockers in the programme rather than silently expanding the work.
- Prefer scripts and repeatable commands for multi-step validation. Preserve useful logs and test evidence.
- Do not modify upstream repositories unless explicitly authorised. Prefer upstream-compatible changes, pinned dependencies, and documented deferrals.

### 3.3 Validate

Run checks appropriate to the change, including where relevant:

- Clean-checkout dependency resolution and build.
- All affected Lean library and test roots.
- Targeted tests and the complete relevant test suite.
- Formatting, linting, static checks, and repository-specific integrity checks.
- CI for the exact final commit.
- Dependency and manifest reproducibility.
- Duplicate-definition and placeholder audits when integrating formalised concepts.
- Licence and provenance checks before importing or copying external source.

A queued, pending, skipped, cancelled, or unassigned workflow is not a passing check. A successful upstream build does not prove that a dependency builds in BioLib's graph. A local partial build does not prove a clean-checkout build.

If a check cannot run, record what was attempted, the observable result, the blocker, and the next verification action. Do not report it as passed.

### 3.4 Document and commit

- Update the PI task checkboxes, milestone/sprint status, progress log, decisions, and evidence links as work proceeds.
- Update the README when project status, architecture, dependencies, capabilities, usage, or material programme outcomes change.
- Update integration, architecture, formalisation, provenance, and reference records when affected.
- Use commit messages that describe the change.
- Commit only authorised work; do not bundle unrelated changes.
- Do not create a PR unless explicitly requested.
- After committing, fetch or inspect committed files and verify final commit SHA, branch, and relevant CI state.

## 4. Programme increment (PI) tracking SOP

Programme increments are the authoritative execution records for substantial, multi-stage work.

### 4.1 Required PI structure

Each PI should include, proportionate to its size:

- Unique identifier and descriptive title (for example, BGN-PI-0002).
- Parent research programme and architecture authority.
- Objective, desired outcomes, scope, and explicit exclusions.
- Governing implementation rules and dependency/order constraints.
- Candidate/dependency decision gates where relevant.
- Milestones with tasks and objectively testable exit criteria.
- Outcome-based sprints with deliverables and acceptance conditions.
- Validation and quality protocol.
- Risks, mitigations, dependencies, and hand-offs.
- Progress log with dated, factual entries.
- Completion report template and final evidence.

Register each PI in Research/README.md, link it from its parent programme, and connect it to the roadmap where it materially affects project sequencing.

### 4.2 Status vocabulary

Use these meanings consistently:

- **Not started:** no implementation work has begun.
- **In progress:** implementation is underway; acceptance criteria remain.
- **Implemented — verification pending:** source/documentation changes are present, but required checks have not completed.
- **Blocked:** progress depends on an external or unresolved prerequisite; name the blocker and next action.
- **Deferred:** deliberately postponed with rationale, owner/trigger, and re-entry condition.
- **Complete:** every mandatory acceptance criterion has evidence and all required checks have passed, or an explicitly approved deferral is itself the accepted outcome.
- **Cancelled:** stopped by an explicit decision; preserve rationale and work disposition.

Do not use complete to describe code that merely exists. Do not mark a task complete when its stated exit criterion is unverified. A programme may be closed with a documented, evidence-backed defer decision only where its own acceptance criteria permit that outcome.

### 4.3 Progress recording

For each meaningful work batch, record:

- Date and milestone/sprint.
- Files or components changed.
- Exact implementation outcome.
- Commands/checks executed and results.
- CI workflow/run URL and exact commit SHA.
- Decisions made and rationale.
- Remaining work, blockers, and next action.

Keep historical entries; append corrections or later evidence rather than rewriting history to make earlier status appear more successful.

### 4.4 Completion gate

Before declaring a PI complete:

1. Review every milestone, sprint, task, and exit criterion.
2. Confirm each checked item has corresponding implementation or decision evidence.
3. Run all required checks against the exact final commit.
4. Verify dependency lock/manifest and clean-checkout reproducibility where applicable.
5. Confirm documentation, research register, parent programme, and roadmap are consistent.
6. Record final commit SHA, CI links/results, adopted/deferred/rejected decisions, and residual limitations.
7. Ensure no mandatory task remains unchecked or ambiguously described.

If infrastructure prevents validation, leave the PI in Implemented — verification pending or Blocked. Do not manufacture a completion claim.

## 5. Lean and formalisation SOP

- Respect the repository's pinned lean-toolchain and Mathlib revision. Do not upgrade either casually.
- Pin external dependencies to exact revisions and commit the resulting lake-manifest.json.
- Maintain one compatible Mathlib revision across the dependency graph.
- Import only required modules; avoid broad root imports when a narrow module suffices.
- Preserve upstream type identity through direct imports and aliases where appropriate.
- Put adapters in clearly named integration namespaces and keep specialist dependencies out of the general public root unless deliberately approved.
- For every bridge, document direction, mathematical strength, assumptions, information loss, and proof obligations.
- Inspect exact theorem declarations relied upon, including hypotheses and relevant axioms/trust boundaries.
- Never introduce sorry, admit, or equivalent placeholders into production formalisation. Disclose such boundaries in upstream dependencies explicitly.
- Distinguish formal validity under assumptions from empirical truth, biological adequacy, or physical realisability.
- Keep domain-specific assumptions local; do not universalise a specialist model.

## 6. External dependency, source, and licensing SOP

Before adopting or copying external work:

- Identify canonical upstream repository and exact commit/release.
- Verify licence metadata and licence terms applicable to the actual source files.
- Record Lean/toolchain and Mathlib compatibility, package targets, maintenance state, and transitive dependency impact.
- Prefer dependency reuse over copying source.
- Do not copy source when the licence is absent, ambiguous, or incompatible. Record a paper/reference-only or permission-pending decision instead.
- Keep provenance for imported modules, reused declarations, theorem assumptions, and local adapters.
- Do not fork upstream code without explicit user approval and a documented maintenance/exit plan.

## 7. Reporting standard

Final reports must distinguish:

- **Implemented:** what changed, with file links and commit SHA.
- **Verified:** what actually built or passed, with exact run links and commit association.
- **Deferred/rejected:** what was not adopted and why.
- **Blocked/unverified:** what remains, why it remains, and the next concrete action.

Be concise but complete. Do not substitute confidence, intention, queued CI, or documentation assertions for evidence. Never claim to have run commands, inspected files, or verified GitHub state unless the relevant execution result confirms it.

## 8. Repository-specific programme tracking

- The active foundation programme is BGN-RP-0001.
- BGN-PI-0002 governs upstream formalisation reuse and BioLib integration. Its status and acceptance gates are recorded in Research/Programmes/BGN-PI-0002-upstream-formalisation-integration.md.
- Keep Research/README.md, Research/Programmes/BGN-RP-0001-foundation.md, Documentation/Roadmap.md, Documentation/Integration-Strategy.md, Documentation/Integration-Results-BGN-PI-0002.md, and the root README mutually consistent when relevant.
- Do not mark BGN-PI-0002 complete while its mandatory clean-build and CI acceptance criteria remain unverified. Update its status only when new evidence supports the change.
- Future substantial work should receive a new PI identifier under the appropriate parent programme, with milestones, sprints, explicit scope boundaries, and evidence-based completion gates.

## 9. Conflict resolution

If an instruction, automation, template, or conventional workflow conflicts with this SOP, follow the user's explicit instruction and this file's branch-authorisation rule. If the conflict cannot be resolved without an unauthorised action, stop and ask for permission. Never treat tool convenience or an agent's default workflow as authorisation.
