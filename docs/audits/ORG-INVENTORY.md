# NRE Lab organization inventory

**Audit date:** 2026-12-11
**Method:** GitHub API metadata (`gh api orgs/nrelab/repos`, per-repo contents,
releases) plus README inspection of canonical-repo candidates. No source trees
were cloned; facts below are limited to repository metadata and READMEs.
**Scope:** all 52 repositories in the `nrelab` organization.

This inventory supports PLAN.md Phase 1 (issue #2). The gate requires review
by repository owners; entries marked **proposed** or **unverified** need that
review before being treated as canonical.

## Summary

- 52 repositories: 46 public, 6 private (`channel-versions`,
  `cognix-channel-config`, `cognix-internal`, `cognix-server`, `cognix-web`,
  `warp-sources`).
- Dominant language: Rust. Other languages: Python, TypeScript, Go, Shell,
  Ruby, JavaScript, Makefile.
- CI: most active repos use GitHub Actions; 15 repos have no detected CI.
- Releases exist for: `cognix` (preview), `cognix-internal` (stable),
  `MemoBuild` v0.2.0, `memokey` v0.1.0, `cognix-agent-action` v1.0.3,
  `cognix-agent-worker`, `cognix-sdk-python` v0.11.0, `cowdelta` v0.2.0.
- License gaps: 26 of 52 repos report no license or `NOASSERTION`
  (`FLUX`, `Image2Native`, `RepoSync`, `awesome-collector`,
  `channel-versions`, `cmdforge-dev`, `codesrc`, `cognix-agent-action`,
  `cognix-ai`, `cognix-channel-config`, `cognix-server`, `cognix-web`,
  `core-foundation-rs`, `cratejet`, `fun`, `homebrew-cognix`, `keyring`,
  `llvm-project`, `memobuild-docker-extension`, `nre-velocity`,
  `nrelab.github.io`, `repo-sync`, `rust-cheats`, `rust-starter`,
  `tsnative`, `warp-sources`). License review is tracked separately
  (Phase 18, `LICENSE-REVIEW.md`).

## Canonical repositories

Identifications below are **proposed** from names, descriptions and READMEs;
owner confirmation is required by the phase gate.

| Project | Proposed canonical repo | Evidence | Confidence |
|---|---|---|---|
| SIL | `nrelab/SIL` | Only repo named SIL; README: "Semantic Integrity Layer for Code, Data & AI Systems"; Rust; active | high |
| MemoBuild | `nrelab/MemoBuild` | Rust build system, v0.2.0 release, CI; `memokey` README states it serves the memobuild supply-chain | high |
| Cognix | `nrelab/cognix` + `nrelab/cognix-internal` | `cognix` is the public product repo (AGPL-3.0, `master`, preview releases); `cognix-internal` is private, self-described "Internal development repository for Cognix", publishes stable releases. Which is canonical for source-of-truth needs owner confirmation | medium — two candidates |
| Rust projects | see grouping below | NRE-authored Rust codebases listed under "Other NRE projects" and family tables | per-repo |

### Rust ecosystem grouping (for Phase 16 planning)

- **Cognix Rust components:** `cognix`, `cognix-internal`, `cognix-server`,
  `cognix-session`, `cognix-terminal`, `cognix-ai`, `cognix-vendor`,
  `cognix-workflows`, `cognix-channel-config` (private).
- **Build/infra Rust:** `MemoBuild`, `memokey`, `RepoSync`, `workflows`,
  `nre-velocity`, `Image2Native` (mixed Python/Rust), `kyro`, `cowdelta`,
  `cratejet`, `cmdforge`, `tsnative`, `fun`, `rust-cheats`, `rust-starter`.
- **Forks (excluded from NRE Rust scope):** `rstash`, `core-foundation-rs`.

## Notable observations

- `RepoSync` (Rust, last push 2026-11-04) and `repo-sync` (Python, last push
  2026-12-07) appear to be related or successor repos — possible duplicate;
  needs owner clarification.
- `memobuild-docker-extension` is an auto-generated Docker extension example;
  despite the name it is unrelated to MemoBuild the build system.
- `mnemora` has no code yet (no detected language/build); description suggests
  a memory platform — possible future MemoBuild-adjacent project, unverified.
- `warp-sources` is a private mirror of warpdotdev sources pinned for
  `nrelab/cognix`.
- `llvm-project` currently contains only the NRE scaffold (this repo); the
  upstream LLVM monorepo has not been vendored yet (Phase 2/3).

## Repository tables

"Build" lists detected build systems from root manifests; "CI" counts files
in `.github/workflows`; "Last push" is `pushed_at` (UTC date).

<!-- GENERATED from GitHub API metadata on 2026-12-11; regenerate before reuse. -->

### Cognix family

| Repo | Visibility | License | Language | Default branch | Build | CI | Latest release | Last push | Flags | Description |
|---|---|---|---|---|---|---|---|---|---|---|
| `cognix` | public | AGPL-3.0 | Rust | `master` | cargo, cargo-lock, github-actions, make | 20 wf | v0.2026.12.09.23.05.preview_00 | 2026-12-11 | — |  |
| `cognix-internal` | private | AGPL-3.0 | Rust | `master` | cargo, cargo-lock, github-actions, make | 29 wf | v0.2026.12.09.23.09.stable_00 | 2026-12-11 | — | Internal development repository for Cognix |
| `cognix-server` | private | — | Rust | `main` | cargo, cargo-lock, github-actions | 2 wf | — | 2026-12-06 | — |  |
| `cognix-session` | public | AGPL-3.0 | Rust | `main` | cargo, cargo-lock, github-actions | 1 wf | — | 2026-12-10 | — |  |
| `cognix-terminal` | public | MIT | Rust | `main` | cargo, github-actions | 2 wf | — | 2026-08-01 | — |  |
| `cognix-ai` | public | — | Rust | `main` | cargo, cargo-lock | — | — | 2026-07-23 | — |  |
| `cognix-vendor` | public | MIT | Rust | `main` | cargo, cargo-lock, github-actions | 3 wf | — | 2026-12-07 | — |  |
| `cognix-web` | private | — | TypeScript | `main` | npm, typescript | — | — | 2026-12-06 | — |  |
| `cognix-proto-apis` | public | AGPL-3.0 | Python | `main` | cargo, cargo-lock, github-actions, make, npm | 1 wf | — | 2026-12-06 | — |  |
| `cognix-sdk-python` | public | Apache-2.0 | Python | `main` | github-actions, python | 3 wf | v0.11.0 | 2026-12-04 | — |  |
| `cognix-for-oss` | public | MIT | Python | `main` | github-actions, python | 1 wf | — | 2026-12-04 | — |  |
| `cognix-workflows` | public | Apache-2.0 | Rust | `main` | cargo, github-actions | 2 wf | — | 2026-12-08 | — |  |
| `cognix-agent-action` | public | — | TypeScript | `main` | github-actions, npm, typescript | 10 wf | v1.0.3 | 2026-12-06 | — | Use the Cognix coding agent in GitHub Actions |
| `cognix-agent-worker` | public | MIT | Go | `main` | github-actions, go | 4 wf | v2026-12-06-23-38-02 | 2026-12-06 | — | Run Cognix cloud agents on your own infrastructure with full orchestration an... |
| `cognix-channel-config` | private | — | Rust | `main` | cargo, cargo-lock, github-actions | 1 wf | — | 2026-11-29 | — |  |
| `homebrew-cognix` | public | — | Ruby | `main` | — | — | — | 2026-12-06 | — | Homebrew tap for Cognix tools |
| `warp-sources` | private | — | Rust | `main` | github-actions | 1 wf | — | 2026-11-16 | — | Central mirror of warpdotdev sources used by nrelab/cognix (full history, pin... |
| `oss-trunk-linter` | public | MIT | JavaScript | `main` | — | — | — | 2026-12-07 | — | Configuration for Trunk linter to use across Cognix repos. |

### MemoBuild family

| Repo | Visibility | License | Language | Default branch | Build | CI | Latest release | Last push | Flags | Description |
|---|---|---|---|---|---|---|---|---|---|---|
| `MemoBuild` | public | MIT | Rust | `main` | cargo, cargo-lock, github-actions, npm | 4 wf | v0.2.0 | 2026-09-13 | — |  |
| `memokey` | public | MIT | Rust | `main` | cargo, cargo-lock, github-actions | 1 wf | v0.1.0 | 2026-09-13 | — |  |
| `memobuild-docker-extension` | public | — | TypeScript | `main` | make | — | — | 2026-11-03 | — |  |
| `mnemora` | public | Apache-2.0 | — | `main` | — | — | — | 2026-11-19 | — | A distinctive product identity with room to grow into a complete memory platf... |

### SIL

| Repo | Visibility | License | Language | Default branch | Build | CI | Latest release | Last push | Flags | Description |
|---|---|---|---|---|---|---|---|---|---|---|
| `SIL` | public | MIT | Rust | `main` | cargo, cargo-lock, github-actions, python | 5 wf | — | 2026-11-29 | — | Semantic Integrity Layer for Code |

### NRE LLVM

| Repo | Visibility | License | Language | Default branch | Build | CI | Latest release | Last push | Flags | Description |
|---|---|---|---|---|---|---|---|---|---|---|
| `llvm-project` | public | NOASSERTION | Rust | `main` | github-actions | 2 wf | — | 2026-12-11 | — | NRE LLVM project scaffold — upstream-compatible LLVM fork with NRE integratio... |

### Other NRE projects

| Repo | Visibility | License | Language | Default branch | Build | CI | Latest release | Last push | Flags | Description |
|---|---|---|---|---|---|---|---|---|---|---|
| `kyro` | public | Apache-2.0 | Rust | `main` | cargo, cargo-lock, github-actions | 1 wf | — | 2026-10-08 | — |  |
| `cowdelta` | public | MIT | Rust | `main` | cargo, cargo-lock, github-actions | 2 wf | v0.2.0 | 2026-11-30 | — |  |
| `cratejet` | public | NOASSERTION | Rust | `main` | cargo, cargo-lock, github-actions | 5 wf | — | 2026-12-06 | — |  |
| `RepoSync` | public | — | Rust | `main` | cargo, cargo-lock, github-actions | 1 wf | — | 2026-11-04 | — |  |
| `repo-sync` | public | — | Python | `main` | github-actions, make, python | 4 wf | — | 2026-12-07 | — |  |
| `tsnative` | public | — | Rust | `main` | cargo, cargo-lock | — | — | 2026-09-06 | — |  |
| `workflows` | public | Apache-2.0 | Rust | `main` | cargo, github-actions, make | 1 wf | — | 2026-12-07 | — |  |
| `fun` | public | — | Rust | `main` | cargo, cargo-lock, github-actions | 1 wf | — | 2026-10-28 | — |  |
| `nre-velocity` | public | — | Rust | `main` | cargo | — | — | 2026-02-23 | — |  |
| `cmdforge` | public | MIT | Rust | `main` | cargo, github-actions, npm | 1 wf | — | 2026-11-17 | — |  |
| `cmdforge-dev` | public | — | — | `main` | — | — | — | 2026-11-17 | — |  |
| `Image2Native` | public | — | Python | `main` | cargo, cargo-lock, github-actions, make | 1 wf | — | 2026-11-20 | — | Build a cross-platform compiler and packaging system that takes an existing D... |
| `rust-cheats` | public | NOASSERTION | Makefile | `main` | cargo, cargo-lock, github-actions | 1 wf | — | 2026-10-22 | — |  |
| `rust-starter` | public | NOASSERTION | Shell | `main` | cargo, cargo-lock, github-actions, make | 3 wf | — | 2026-12-09 | — |  |
| `awesome-collector` | public | — | Python | `main` | github-actions, python | 3 wf | — | 2026-12-10 | — | Awesome Repository Collector for the NRE Lab knowledge-base ecosystem. |
| `agent-skills` | public | MIT | Python | `main` | github-actions | 1 wf | — | 2026-12-06 | — | This repository is where common agent skills that should be shared across rep... |
| `codesrc` | public | — | — | `main` | — | — | — | 2026-10-29 | — | Give coding agents access to any package's source code. |
| `StarTerm` | public | Apache-2.0 | — | `main` | — | — | — | 2026-03-31 | — | Rust-based AI Agent Terminal |
| `FLUX` | public | — | — | `main` | — | — | — | 2026-09-15 | — |  |
| `openclaw-matrix` | public | MIT | — | `main` | — | — | — | 2026-02-24 | — |  |
| `keyring` | public | — | Shell | `dev` | — | — | — | 2026-03-07 | — |  |
| `nrelab-api` | public | Apache-2.0 | Makefile | `main` | github-actions, go, make | 1 wf | — | 2026-09-13 | — |  |
| `nrelab.github.io` | public | — | TypeScript | `main` | github-actions, npm, typescript | 1 wf | — | 2026-12-09 | — |  |
| `channel-versions` | private | — | Shell | `main` | github-actions | 1 wf | — | 2026-12-06 | — |  |

### Forks and mirrors

| Repo | Visibility | License | Language | Default branch | Build | CI | Latest release | Last push | Flags | Description |
|---|---|---|---|---|---|---|---|---|---|---|
| `actions-runner-controller` | public | Apache-2.0 | — | `master` | github-actions, go, make | 14 wf | — | 2026-09-13 | fork | Kubernetes controller for GitHub Actions self-hosted runners |
| `core-foundation-rs` | public | NOASSERTION | Rust | `main` | cargo, github-actions | 1 wf | — | 2026-02-23 | fork | Rust bindings to Core Foundation and other low level libraries on Mac OS X an... |
| `rstash` | public | Apache-2.0 | — | `main` | cargo, cargo-lock, github-actions | 4 wf | — | 2026-12-06 | fork |  |

### Templates

| Repo | Visibility | License | Language | Default branch | Build | CI | Latest release | Last push | Flags | Description |
|---|---|---|---|---|---|---|---|---|---|---|
| `PROJECT-TEMPLATE` | public | Apache-2.0 | — | `main` | — | — | — | 2026-03-31 | — | This repository contains a template you can use to seed a repository for a ne... |
