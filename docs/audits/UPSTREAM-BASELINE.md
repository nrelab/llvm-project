# Upstream baseline — LLVM smoke build

**Audit date:** 2026-12-11
**Issue:** #3 (Phase 2 — Upstream baseline), sub-issues #30–#33
**Purpose:** reproducible clean-build baseline of unmodified upstream LLVM
before any NRE downstream changes. This is a measurement artifact, not a
release build.

## Upstream selection

| Field | Value |
|---|---|
| Repository | `https://github.com/llvm/llvm-project.git` |
| Branch | `main` |
| Commit SHA | `b1658765ed70cf11a5bff9f0d797c30499ab71f9` |
| Commit date | 2026-12-11T14:13:51Z |
| LLVM version | 24.0.0 (main-branch development version; `cmake/Modules/LLVMVersion.cmake`) |
| Selection rationale | `nre/manifest/toolchain.toml` tracks `branch = "main"` with `sync_policy = "merge-upstream-into-nre-main"`; baseline pins the exact `main` HEAD at audit time. Release-branch baselines can be re-measured later. |

## Host environment

| Component | Value |
|---|---|
| OS | macOS 13.7.8 (Darwin 22.6.0), x86_64 |
| CPU | 4 logical cores (Intel Mac) |
| RAM | 24 GiB |
| Disk free at start | ~285 GiB |
| C compiler | AppleClang 15.0.0.15000100 (`/usr/bin/cc`, Xcode toolchain) — selected by CMake default search |
| C++ compiler | AppleClang 15.0.0.15000100 (`/usr/bin/c++`) |
| Note | Homebrew clang 21.1.8 and ld64.lld 23.0.0 are installed but were **not** used; CMake picked `/usr/bin/cc`/`/usr/bin/c++`. |
| CMake | 4.4.3 |
| Ninja | 1.13.2 |
| Python | 3.9.6 (Xcode framework; CMake minimum 3.8 satisfied) |
| Perl | 5.30.3 |
| Git | 2.55.0 |
| ccache | **not installed** — see deviation below |

## Build configuration

Source: shallow clone (`--depth 1`) of upstream `main` at the pinned SHA,
checked out to `/Users/khulnasoft/work/nrelab-llvm-upstream` (outside this
repository; build trees are never committed).

Command (run from the upstream clone root):

```bash
cmake -S llvm -B build/nre-smoke -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DLLVM_ENABLE_PROJECTS="" \
  -DLLVM_TARGETS_TO_BUILD="X86" \
  -DLLVM_ENABLE_ASSERTIONS=ON \
  -DLLVM_CCACHE_BUILD=OFF
cmake --build build/nre-smoke --parallel 2
```

**Deviations from `scripts/build-smoke.sh`:**

1. `LLVM_CCACHE_BUILD=OFF` — the script defaults to `ON`, but ccache is not
   installed on this host and `brew install ccache` was not possible without
   upgrading unrelated toolchain packages mid-baseline. A cache-free build is
   the more reproducible baseline anyway.
2. `LLVM_ENABLE_PROJECTS=""` — the script defaults to `clang;lld`. The host
   was concurrently running an unrelated `brew install llvm lld` source build
   (4 cores / 24 GiB RAM), making the full `clang;lld` scope impractical;
   scope was reduced to LLVM core only with maintainer approval. Clang/lld
   baselines are deferred to later phases.
3. `--parallel 2` — bounded parallelism per `AGENTS.md` build-safety rules;
   raised to `-j3` automatically once the concurrent brew build finished
   (see build timeline note below).

With no projects enabled, CMake built LLVM core only: all clang/lld/MLIR/
runtime projects disabled; `LLVM_TARGETS_TO_BUILD=X86`.

Configure results: **PASS**.
- `clang;lld` configuration (superseded): 135.7 s configure + 42.2 s generate.
- Final LLVM-only configuration: 42.0 s configure + 22.2 s generate.
Warnings (both runs): CMP0219 policy notice (cosmetic), `std::regex`
exceptions warning in third-party benchmark — upstream-known, non-fatal.

## Build timeline

- 2026-12-11 ~19:35 UTC — initial `clang;lld` build started at `-j4`; aborted
  after memory exhaustion risk was identified (concurrent brew build).
- ~19:55 UTC — restarted at `-j2`; still `clang;lld` scope.
- ~20:20 UTC — scope reduced to LLVM-only (`LLVM_ENABLE_PROJECTS=""`) with
  maintainer approval; ninja resumed completed LLVM-core edges.
- RSS sampled every 5 s scoped to processes referencing
  `nrelab-llvm-upstream` (excludes the concurrent brew build).

## Results

| Metric | Value |
|---|---|
| Configure time | 64 s (LLVM-only run: 42.0 s configure + 22.2 s generate) |
| Build wall time | 3 h 22 m for the final uninterrupted `-j4` invocation (1,601 remaining edges at its start); earlier `-j2`/`-j3` segments resumed via ninja — see timeline |
| Build CPU time | ~58,910 CPU-seconds (~16.4 CPU-hours) summed over all `.ninja_log` edges across every attempt (3,548 edges total, including aborted `clang;lld` work) |
| Peak build-process RSS | 1.88 GiB (1,967,660 KiB; sampled every 5 s, scoped to processes referencing the build tree) |
| Build directory size | 2.6 GiB (`build/nre-smoke`) |
| Source checkout size | 5.7 GiB total incl. build dir (~3.1 GiB source + `.git`) |
| Selected tests | `llvm-lit llvm/test/Analysis`: 1,715 discovered — **1,202 passed, 510 unsupported, 3 expectedly failed, 0 failed** in 42.92 s |

### Build notes

- Parallelism history: `-j4` (initial `clang;lld` attempt, aborted for memory
  safety) → `-j2` → `-j3` (auto-restart after the concurrent brew build
  finished; that run was interrupted) → `-j4` final.
- The host concurrently ran `brew install llvm lld` (a ~4 h source build)
  during the early segments; wall time above reflects the final `-j4`
  segment. Treat it as an upper-bound baseline on this host.
- Host memory pressure (24 GiB, heavy compressor/swap activity) was the
  dominant slowdown; `-j4` was the maximum safe parallelism for LLVM-only
  scope.
- Unittest binaries (`unittests/*Tests`) are not part of the default `all`
  target; lit tests above exercise the built tools (`opt`, `llc`, `FileCheck`,
  `llvm-as`, …) instead.

## Reproduction

```bash
git clone --depth 1 https://github.com/llvm/llvm-project.git
cd llvm-project && git fetch --depth 1 origin b1658765ed70cf11a5bff9f0d797c30499ab71f9 && git checkout FETCH_HEAD
# then run the cmake commands above
```
