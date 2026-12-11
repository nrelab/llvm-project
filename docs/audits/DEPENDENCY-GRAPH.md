# NRE Lab dependency and ownership graph

**Audit date:** 2026-12-11
**Method:** repository metadata and README/description inspection only; no
source trees were cloned. Edges are marked **verified** (stated in the
dependency's own README/description) or **inferred** (from naming/family
convention — needs owner confirmation).

This graph feeds PLAN.md Phase 1 and the integration boundaries in
`docs/INTEGRATION-MATRIX.md`. It describes repository relationships, not
crate-level dependencies.

## Verified edges

| From | To | Evidence |
|---|---|---|
| `memokey` | `MemoBuild` | memokey README: Ed25519 keys "for the memobuild supply-chain system" |
| `cognix-vendor` | `cognix` | cognix-vendor README: vendor snapshots "for nrelab/cognix" |
| `cognix-agent-action` | `cognix` | Description: "Use the Cognix coding agent in GitHub Actions" |
| `cognix-agent-worker` | `cognix` | Description: "Run Cognix cloud agents on your own infrastructure" |
| `cognix-workflows` | `cognix` | README: workflows "accessible within Cognix" |
| `homebrew-cognix` | `cognix` | Description: "Homebrew tap for Cognix tools" |
| `warp-sources` | `cognix` | Description: mirror of warpdotdev sources "used by nrelab/cognix" |
| `oss-trunk-linter` | Cognix repos | Description: Trunk linter config "across Cognix repos" |
| `cognix-ai` | `cognix` | README: "AI engine extracted from the Cognix monorepo" |
| `llvm-project` | `MemoBuild`, `SIL`, `cognix`, Rust projects | `docs/INTEGRATION-MATRIX.md` planned integrations (all `planned`/`investigating` — no verified consumer edges yet) |

## Inferred edges (need owner confirmation)

| From | To | Basis |
|---|---|---|
| `cognix-internal` | `cognix` | Identical README/product; private repo self-described as "Internal development repository for Cognix"; publishes `stable` releases while public `cognix` publishes `preview` |
| `cognix-server` | `cognix` | "Cognix-compatible GraphQL API backed by synced client contracts" |
| `cognix-session` | `cognix` | "Cognix Session Sharing Protocol" |
| `cognix-terminal` | `cognix` | Terminal emulation library in the Cognix family |
| `cognix-proto-apis` | `cognix` | Protocol/API definitions for Cognix |
| `cognix-sdk-python` | `cognix` | Python SDK for the Cognix product |
| `cognix-for-oss` | `cognix` | OSS-facing Cognix tooling |
| `cognix-web` | `cognix` | Web UI for Cognix (private) |
| `cognix-channel-config` | `cognix` | Release-channel configuration (private) |
| `repo-sync` / `RepoSync` | org infra | Possible duplicate/successor pair — see ORG-INVENTORY notes |
| `mnemora` | `MemoBuild`? | "memory platform" identity; no code yet — speculative |
| `Image2Native` | `llvm-project`? | "cross-platform compiler and packaging system" — a plausible future LLVM consumer; unverified |
| `awesome-collector`, `agent-skills`, `nrelab-api`, `channel-versions`, `codesrc`, `nrelab.github.io` | org-wide | Org infrastructure/knowledge-base tooling; exact consumers unverified |

## Ownership

- All repositories are owned by the `nrelab` GitHub organization.
- Per `docs/GOVERNANCE.md`, `llvm-project` maintainers are @xeondesk and
  @khulnasoft-bot.
- Maintainers/owners of other repositories were not enumerated by this audit
  (requires org membership review); the Phase 1 gate requires repository-owner
  review of `ORG-INVENTORY.md`.

## Explicit non-edges

- `memobuild-docker-extension` is an auto-generated Docker extension example;
  no verified relationship to `MemoBuild` despite the name.
- `actions-runner-controller`, `core-foundation-rs`, `rstash` are forks;
  `warp-sources` is a pinned mirror — none are NRE-authored upstreams.
