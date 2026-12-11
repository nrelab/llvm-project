# Upstream policy and synchronization

## Remotes and branches

- `upstream`: `https://github.com/llvm/llvm-project.git`
- `origin`: `https://github.com/nrelab/llvm-project.git`
- `upstream/main`: fetched mirror of upstream main; never commit directly.
- `nre/main`: downstream integration branch.
- `nre/release/<llvm-major>.<llvm-minor>`: release stabilization branch.

## First-time setup

```bash
git remote add upstream https://github.com/llvm/llvm-project.git
git fetch upstream --tags
git switch -c nre/main upstream/main
git push -u origin nre/main
```

If the fork was created on GitHub, verify its default branch and ancestry before switching.

## Sync procedure

1. Open a sync PR; record current NRE HEAD and proposed upstream SHA.
2. Fetch upstream and create a temporary sync branch from `nre/main`.
3. Merge the selected upstream commit; do not silently rewrite history.
4. Resolve conflicts while preserving upstream semantics.
5. Reapply/review downstream patches and update `patches/series.toml`.
6. Run formatting, configure/build smoke tests, targeted LLVM tests and NRE contract tests.
7. Run ABI/API checks for published NRE interfaces.
8. Update `nre/manifest/toolchain.toml`, compatibility matrix and release notes.
9. Merge only after CI and maintainers approve.

## Patch policy

Every downstream patch must:
- be minimal and independently reviewable;
- include a test demonstrating the behavior;
- explain why an out-of-tree adapter or upstream contribution is insufficient;
- link an upstream issue/PR, or state why it is not applicable;
- include an owner and a removal condition.

Prefer upstreaming generally useful fixes. A patch without an owner or test is not release eligible.

## Submodules

Do not convert LLVM subprojects into Git submodules. Preserve the upstream monorepo history and layout.
