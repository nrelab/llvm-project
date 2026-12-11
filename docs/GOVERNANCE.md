# Governance

Status: adopted at Phase 0 (see issue #1). This document defines ownership,
decision-making, platform scope and release channels for `nrelab/llvm-project`.

## Ownership

| Role | Who | Responsibility |
|---|---|---|
| Project owner | @xeondesk | Final decision authority; release approval; upstream sync sign-off |
| Maintainers | @xeondesk, @khulnasoft-bot | Review patches and integrations; run CI; triage issues |

Maintainer additions or removals require owner approval and are recorded in
this table and in `git log` review history.

## Decision process

- **Routine changes** (docs, tests, `nre/` code, CI): pull request reviewed and
  approved by at least one maintainer other than the author where possible.
- **Policy and architecture changes** (compatibility promises, patch policy,
  supported platforms, release channels): issue discussion followed by owner
  approval; recorded in this document or `docs/`.
- **Downstream patches to upstream LLVM**: must satisfy the patch policy in
  `docs/UPSTREAM.md` (owner, rationale, upstream link or `not-applicable`,
  tests, removal condition) and be approved by a maintainer.
- **Upstream syncs**: follow the sync procedure in `docs/UPSTREAM.md`; merge
  only after CI and maintainer approval.
- **Releases**: blocked unless `docs/RELEASE.md` criteria pass and the owner
  approves.

Deadlock or disputed scope decisions escalate to the project owner.

## Upstream-first and downstream-patch policy

Adopted. NRE LLVM is a downstream distribution and integration layer:

- Preserve upstream directory layout, build graph, coding standards, tests and
  release cadence; never move, rename or rewrite upstream directories.
- Keep NRE-owned code under `nre/`; prefer upstream extension points, public
  APIs and out-of-tree plugins over downstream patches.
- Every downstream patch needs an owner, rationale, upstream issue/PR link (or
  explicit `not-applicable`), tests and a removal condition.
- Prefer upstreaming generally useful fixes.

Rationale and enforcement details: `AGENTS.md`, `docs/UPSTREAM.md`,
`docs/ARCHITECTURE.md`, `patches/series.toml`.

## Supported platforms

### Host platforms (build and CI)

| Host | Status at launch |
|---|---|
| Linux x86_64 | supported target for CI |
| macOS arm64 | supported target for CI |
| macOS x86_64 | supported target for CI |
| Windows x86_64 | experimental host; CI best-effort until contract tests pass |

"Supported" requires the scaffold and contract tests to pass on that host in CI.
Windows moves to full support only after Phase 5+ gates pass there.

### Target architectures

Initial `LLVM_TARGETS_TO_BUILD` scope follows actual consumer evidence:
`X86`, `AArch64`, `WebAssembly` (see `README.md` quick start). `nre/` manifest
currently pins `targets = ["X86"]` for the lean developer build; expansion
requires a stated consumer and recorded baseline.

## Release channels

Launch channels, per `docs/COMPATIBILITY.md` release support states:

| Channel | Meaning |
|---|---|
| `experimental` | API may change; no production SLA. Default for all early integrations. |
| `preview` | Contract tests pass on declared platforms; breaking changes documented. |

`supported` and `deprecated` are defined states but are not launch channels —
an integration reaches `supported` only when release criteria, the security
process and a maintenance owner are met.

The distribution channel is recorded in `nre/manifest/toolchain.toml`
(`channel = "experimental"`).

## Response expectations

Initial targets, to be revisited after the first release:

| Item | Expectation |
|---|---|
| New issues | Triaged (labeled, area-assigned or closed as invalid) within 5 business days |
| Security reports | Acknowledged within 72 hours via the private channel in `docs/SECURITY.md` |
| Phase gate reviews | Maintainer review within 10 business days of a gate being declared ready |
| Upstream sync PRs | CI result and review within 2 weeks of opening |

These are targets, not SLAs; the `experimental` channel carries no production
support commitment.
