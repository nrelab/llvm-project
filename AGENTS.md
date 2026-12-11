# Agent Operating Contract — NRE LLVM

## Mission
Maintain an upstream-compatible LLVM fork and a small, testable NRE integration layer.

## Non-negotiable rules
- Read `docs/ARCHITECTURE.md`, `docs/UPSTREAM.md`, `docs/COMPATIBILITY.md` and `nre/manifest/toolchain.toml` before architectural changes.
- Do not claim to have inspected NRE repositories unless their current source was actually retrieved.
- Do not invent repository names, package APIs, dependency versions, upstream SHAs or test results.
- Never move, rename or rewrite upstream LLVM directories to fit NRE naming.
- Prefer upstream extension points, public APIs and out-of-tree plugins.
- Every downstream patch needs an owner, rationale, upstream issue/PR link (or explicit `not-applicable`), tests and removal condition.
- No integration becomes `supported` until its contract tests pass on CI.
- Never commit generated build trees, caches, binaries, credentials or local environment files.

## Required workflow
1. Inspect git status, remotes, current branch and upstream SHA.
2. Read the relevant upstream documentation and nearby implementation/tests.
3. Write a short plan and identify affected upstream/NRE boundaries.
4. Make the smallest change possible.
5. Add unit, integration and regression tests.
6. Run formatting, targeted tests, relevant LLVM checks and `git diff --check`.
7. Record commands, results, platform and commit SHA in the PR.
8. Update docs, compatibility matrix and patch ledger when behavior changes.

## Build safety
- Use out-of-tree builds only.
- Start with a narrow target set and bounded parallelism on memory-constrained hosts.
- Do not enable full LTO for developer builds by default.
- Treat ThinLTO/Full LTO, PGO and BOLT as measured release-profile choices, not universal defaults.
- Preserve a known-good build preset before changing compiler or linker configuration.

## Rust integration
- Keep Rust crates under `nre/rust/`.
- Avoid depending on LLVM C++ implementation details from Rust.
- Prefer a narrow C ABI or command-line protocol where appropriate.
- Any unsafe FFI must document ownership, lifetime, thread-safety and error mapping.

## Security
- Treat compiler inputs, plugins, build scripts and downloaded toolchains as untrusted.
- Pin dependencies and verify checksums/signatures where available.
- Do not run untrusted build scripts on privileged runners.

## Issue Implementation & Engineering Handoff

### Purpose

Every agent working on GitHub issues, sub-issues, bug fixes, features, or refactoring tasks MUST produce a clear, evidence-based implementation report before finishing its work.

The report must communicate:

- What was implemented.
- What changed technically.
- Which validations were performed.
- Whether the implementation is complete.
- What remains unresolved.
- What the next engineer or agent should do.

Core principle: Implementation is not the same as completion.

A locally implemented issue is not considered delivered until its changes have been reviewed, committed, pushed, and submitted through the appropriate PR workflow.

### 1. Issue Analysis Requirements

Before implementation:

- Read the complete GitHub issue.
- Inspect its parent issue, sub-issues, dependencies, and related PRs.
- Review repository AGENTS.md, relevant skills, architecture, and contribution guidelines.
- Inspect existing implementation before modifying files.
- Identify acceptance criteria and expected behavior.
- Identify security, compatibility, and regression risks.
- Break complex tasks into independently verifiable subtasks.
- Create an implementation checklist when the issue requires multiple changes.
- Never assume an issue is implemented simply because similar code already exists.

### 2. Implementation Requirements

During implementation:

- Follow existing architecture and coding conventions.
- Keep changes within the issue's intended scope.
- Avoid unnecessary dependencies.
- Preserve supported runtime and platform compatibility.
- Add or update tests for behavior changes.
- Update documentation when implementation changes documented behavior.
- Preserve backward compatibility unless explicitly approved otherwise.
- Check for untracked files, generated artifacts, and unintended modifications.
- Do not silently skip failed implementation steps.

### 3. Validation Requirements

Run the relevant checks and report their actual results.

Examples:

- Unit tests
- Integration tests
- Full test suite
- Build and compilation
- Static analysis
- Linting and formatting
- Security checks
- Documentation validation
- Git diff validation

For every check, report one of:

- **PASS** — executed successfully.
- **FAIL** — executed but failed.
- **BLOCKED** — could not execute because of an external dependency or limitation.
- **NOT RUN** — not executed.

Never claim a test passed without executing it.

Report warnings and manual-acceptance advisories separately.

### 4. Git and GitHub Handoff Verification

Before reporting completion, inspect:

- Current branch.
- Working-tree status.
- Modified files.
- Untracked files.
- Staged changes.
- Commit status.
- Push status.
- Existing PR status.
- GitHub issue status.

Distinguish these states explicitly:

| State | Meaning |
|---|---|
| Implemented locally | Code changes exist locally. |
| Validated | Relevant checks have passed. |
| Committed | Changes have a git commit. |
| Pushed | Changes exist on the remote branch. |
| PR opened | Changes have been submitted for review. |
| Merged | Changes have been integrated into the target branch. |
| Issue closed | GitHub issue has been closed. |

Never imply that a change was committed, pushed, submitted, merged, or closed without verifying it.

### 5. Documentation Verification

Check whether the implementation requires updates to:

- `README.md`
- `AGENTS.md`
- `SKILL.md`
- `SECURITY.md`
- `CONTRIBUTING.md`
- Architecture documentation
- Feature-specific documentation
- Issue-specific acceptance criteria

Report failed patches, incomplete documentation, and untracked documentation files.

### 6. Mandatory Final Implementation Report

Every completed implementation task MUST end with this structure:

**Implementation Summary**

The implementation log shows that Issue #[NUMBER] ([TITLE]) has been implemented locally on branch [BRANCH_NAME].

**Implementation Results**

Describe the primary behavior implemented.

Explain important technical changes.

Identify security or architectural improvements.

Mention updated documentation.

Report compatibility and dependency changes.

Only include verified changes.

**Files Changed**

List important files and explain their purpose.

**Validation**

| Check | Result |
|---|---|
| Relevant unit tests | PASS / FAIL / NOT RUN |
| Integration tests | PASS / FAIL / NOT RUN |
| Full test suite | PASS / FAIL / NOT RUN |
| Build | PASS / FAIL / NOT RUN |
| Lint and formatting | PASS / FAIL / NOT RUN |
| Git diff check | PASS / FAIL / NOT RUN |

Include actual test counts and relevant warnings where available.

**Important Handoff Status**

Explicitly report:

- GitHub issue status.
- Current branch.
- Whether changes are committed.
- Whether changes are pushed.
- Whether a PR exists.
- Whether the PR is merged.
- Untracked files.
- Failed or incomplete operations.
- Remaining documentation work.
- Outstanding acceptance criteria.

**Remaining Work**

List unfinished tasks with clear, actionable descriptions.

If nothing remains, explicitly state that no known implementation tasks remain.

**Recommended Next Step**

Give ONE specific next action based on the actual repository and GitHub state.

Examples:

- Review the complete diff and commit the implementation.
- Push the feature branch and open a PR.
- Resolve failing tests before proceeding.
- Address remaining acceptance criteria.
- Request review on the existing PR.
- Verify merge status and close the issue if appropriate.

### 7. Reporting Rules

- Be factual, concise, and technically specific.
- Never fabricate test results, commits, PRs, or GitHub status.
- Separate implementation results from delivery status.
- Report failures even when the primary implementation succeeds.
- Mention failed patches and incomplete operations.
- Identify untracked files before recommending staging.
- Do not automatically close issues merely because implementation is complete.
- Do not claim full completion when acceptance criteria remain unresolved.
- Preserve enough technical context for another agent to continue without repeating the investigation.
- Prefer actionable handoffs over generic completion messages.

### 8. Definition of Done

An implementation task can be considered technically complete when:

- Issue acceptance criteria are satisfied.
- Implementation is complete.
- Relevant tests pass.
- Regression checks pass.
- Documentation is updated.
- Security and compatibility requirements are satisfied.
- No unintended changes remain.
- Git working-tree state is understood.
- Final implementation report is produced.

Delivery completion additionally requires the appropriate commit, push, PR review, and merge workflow.

Remember: A successful implementation report must tell the next engineer exactly what happened, what is verified, what is not finished, and what to do next.
