# NRE LLVM — Unified Compiler Infrastructure

NRE Lab's upstream-compatible LLVM monorepo fork and integration layer.

> **Scaffold status:** architecture and integration contracts are initialized; upstream LLVM source has not been vendored into this scaffold. This repository is intended to be created from a fork of `llvm/llvm-project`, then populated with these NRE-owned files.

## Principles

1. **Upstream first:** preserve LLVM's directory layout, build graph, coding standards, tests and release cadence.
2. **Small downstream delta:** keep NRE-owned code under `nre/`; track every upstream modification as a reviewable patch.
3. **Composable integrations:** expose stable, versioned interfaces instead of coupling NRE applications to LLVM internals.
4. **Reproducible builds:** pin the exact upstream commit, toolchain, CMake options and dependencies.
5. **No false compatibility claims:** an integration is `planned` until an executable contract test passes.

## Repository map

- `llvm/`, `clang/`, `lld/`, `lldb/`, `mlir/`, `compiler-rt/`, `libc/`, `libcxx/`, etc. — upstream LLVM source; do not replace with NRE code.
- `nre/` — NRE-owned CMake, Rust workspace, APIs, adapters, manifests and policy.
- `docs/` — architecture, upstream workflow, compatibility and integration documentation.
- `patches/` — downstream patches only when an upstream extension point is insufficient.
- `scripts/` — bootstrap, sync, validation, build and release helpers.
- `.github/` — CI, issue templates and contribution automation.

## Quick start

```bash
# 1. Fork https://github.com/llvm/llvm-project to nrelab/llvm-project.
# 2. Clone your fork and add upstream:
git clone https://github.com/nrelab/llvm-project.git
cd llvm-project
git remote add upstream https://github.com/llvm/llvm-project.git
git fetch upstream

# 3. Copy this scaffold's contents into the fork root (without replacing upstream files).
#    Then verify the upstream pin in nre/manifest/toolchain.toml.

# 4. Configure a lean developer build (example: macOS/Linux, Ninja).
cmake -S llvm -B build/nre-dev -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DLLVM_ENABLE_PROJECTS="clang;clang-tools-extra;lld;lldb;mlir" \
  -DLLVM_ENABLE_RUNTIMES="compiler-rt;libcxx;libcxxabi;libunwind" \
  -DLLVM_TARGETS_TO_BUILD="X86;AArch64;WebAssembly" \
  -DLLVM_ENABLE_ASSERTIONS=ON \
  -DLLVM_CCACHE_BUILD=ON

cmake --build build/nre-dev --parallel
cmake --build build/nre-dev --target check-llvm check-clang check-lld
```

Start with one host target and a small project set. Expand only after baseline build time, peak memory, disk use and test coverage are recorded.

## Governance

Ownership, maintainers, decision process, supported platforms and release
channels are defined in `docs/GOVERNANCE.md`.

## Important

- Do not use `LLVM_ENABLE_PROJECTS=all` as the default CI configuration.
- Runtimes belong in `LLVM_ENABLE_RUNTIMES` where upstream supports that configuration.
- Never force-push or rewrite the upstream tracking branch.
- Do not rebase a release branch without recording the old and new upstream SHAs.
- Keep secrets out of manifests, build logs and CI artifacts.
- Consult `docs/UPSTREAM.md` before syncing LLVM.
