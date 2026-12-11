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

## Issue work skills

Issue implementation follows the skills under `.agents/skills/`, applied in order:

- `.agents/skills/issue-analysis/SKILL.md` — analyze the issue, parent, sub-issues, acceptance criteria and risks before implementing.
- `.agents/skills/issue-implementation/SKILL.md` — implementation rules: scope, conventions, tests, docs, compatibility.
- `.agents/skills/implementation-validation/SKILL.md` — run checks and report actual PASS/FAIL/BLOCKED/NOT RUN results.
- `.agents/skills/engineering-handoff/SKILL.md` — verify git/GitHub state, produce the mandatory final implementation report, definition of done.

Core principle: implementation is not the same as completion. A locally
implemented issue is not delivered until its changes have been reviewed,
committed, pushed, and submitted through the appropriate PR workflow.
