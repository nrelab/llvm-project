# NRE LLVM — Implementation Plan (Phases 0–20)

## Phase 0 — Governance and scope
- [x] Confirm project owner, maintainers and decision process.
- [x] Approve upstream-first and downstream-patch policy.
- [x] Define initial supported platforms and release channels.
- **Gate:** maintainers and scope documented (`docs/GOVERNANCE.md`).

## Phase 1 — NRE repository inventory
- [x] Enumerate every repository in the NRE Lab organization.
- [x] Capture default branch, license, language, build system, CI and release state.
- [x] Identify canonical repositories for SIL, MemoBuild, Cognix and Rust projects.
- [x] Build dependency and ownership graph.
- **Gate:** inventory reviewed by repository owners (`docs/audits/ORG-INVENTORY.md`, `docs/audits/DEPENDENCY-GRAPH.md` — pending owner review).

## Phase 2 — Upstream baseline
- [x] Select upstream LLVM commit/tag.
- [x] Record LLVM version, required host tools and supported targets.
- [x] Run a clean upstream smoke build and selected tests.
- [x] Store baseline build time, peak RSS and disk footprint.
- **Gate:** reproducible baseline artifact and report (`docs/audits/UPSTREAM-BASELINE.md`; LLVM-core/X86 scope, host-contention caveats documented).

## Phase 3 — Fork and branch policy
- [ ] Create `nrelab/llvm-project` from official upstream.
- [ ] Configure `upstream` and `origin` remotes.
- [ ] Protect `nre/main`; require CI and review.
- [ ] Configure release branches and tags.
- **Gate:** fork ancestry and branch protection verified.

## Phase 4 — Scaffold adoption
- [ ] Add `nre/`, docs, scripts, CI and manifests.
- [ ] Validate TOML, shell scripts and Rust workspace.
- [ ] Preserve all upstream files and notices.
- **Gate:** scaffold CI passes.

## Phase 5 — Build profiles
- [ ] Establish smoke, integration and release presets.
- [ ] Select target architectures based on actual consumers.
- [ ] Set bounded parallelism for constrained runners.
- [ ] Add build metrics collection.
- **Gate:** clean build succeeds on primary CI host.

## Phase 6 — LLVM core
- [ ] Verify LLVM libraries/tools and public C/C++ API use cases.
- [ ] Add only required NRE examples/adapters.
- [ ] Add tests and performance baselines.
- **Gate:** core adapter contract tests pass.

## Phase 7 — Clang and clang tooling
- [ ] Validate clang, clang++ and compilation database workflow.
- [ ] Validate clangd/LSP and diagnostics consumption.
- [ ] Define optional static-analysis adapter.
- **Gate:** end-to-end compile and editor diagnostics test passes.

## Phase 8 — Linker and debugger
- [ ] Validate LLD selection and linker compatibility.
- [ ] Validate LLDB launch, attach and symbol workflows.
- [ ] Publish platform support matrix.
- **Gate:** debugger/linker integration tests pass.

## Phase 9 — Runtime libraries
- [ ] Select compiler-rt, libc++, libc++abi and libunwind scope.
- [ ] Define runtime packaging and ABI policy.
- [ ] Add platform smoke tests.
- **Gate:** runtime test suite passes for declared platforms.

## Phase 10 — MLIR and domain compilers
- [ ] Identify concrete NRE MLIR use cases.
- [ ] Prototype one dialect/pass only when a consumer exists.
- [ ] Define dialect versioning and conversion tests.
- **Gate:** real consumer can compile and execute a representative pipeline.

## Phase 11 — NRE toolchain discovery
- [ ] Implement compiler/linker discovery.
- [ ] Expose version, target and capability metadata.
- [ ] Add machine-readable CLI output.
- **Gate:** discovery contract tests pass on supported OSes.

## Phase 12 — Build protocol
- [ ] Finalize event schema and compatibility policy.
- [ ] Add compiler invocation and diagnostic adapters.
- [ ] Add schema compatibility fixtures.
- **Gate:** protocol round-trip and backward-compatibility tests pass.

## Phase 13 — MemoBuild integration
- [ ] Audit actual MemoBuild architecture and extension points.
- [ ] Agree compiler adapter and event contract.
- [ ] Add opt-in integration and end-to-end build test.
- **Gate:** MemoBuild can use NRE LLVM without forking its orchestration core.

## Phase 14 — Cognix integration
- [ ] Confirm canonical Cognix repository and current LSP/debugger architecture.
- [ ] Integrate clangd and LLDB as optional toolchain providers.
- [ ] Add editor smoke tests.
- **Gate:** C/C++ workspace indexing, diagnostics and debugging work.

## Phase 15 — SIL integration
- [ ] Audit SIL's current API and security boundaries.
- [ ] Keep semantic policy in SIL.
- [ ] Add optional Clang evidence adapter.
- [ ] Test no-network and source-privacy modes.
- **Gate:** SIL remains independently operable; adapter tests pass.

## Phase 16 — Rust ecosystem
- [ ] Map rustc bundled LLVM versus external toolchain use.
- [ ] Define supported Rust versions and target triples.
- [ ] Validate linker, debug-info and sanitizer workflows.
- **Gate:** declared Rust projects pass integration tests.

## Phase 17 — Performance engineering
- [ ] Capture clean and incremental build baselines.
- [ ] Compare Ninja, ccache/sccache and linker choices.
- [ ] Benchmark ThinLTO/Full LTO only for release profiles.
- [ ] Track compile/link stage time, peak RSS and artifact size.
- **Gate:** every optimization has reproducible before/after evidence.

## Phase 18 — Security, provenance and licensing
- [ ] Add SBOM and build provenance generation.
- [ ] Review third-party notices and licenses.
- [ ] Harden untrusted build execution.
- [ ] Establish vulnerability intake and disclosure process.
- **Gate:** release security checklist passes.

## Phase 19 — Packaging and distribution
- [ ] Define supported host/target matrix.
- [ ] Produce versioned toolchain packages and checksums.
- [ ] Publish SDK CMake exports and toolchain manifest.
- [ ] Test install, upgrade and uninstall.
- **Gate:** clean-machine install and consumer tests pass.

## Phase 20 — Release and operations
- [ ] Freeze upstream SHA and patch series.
- [ ] Run full declared test matrix.
- [ ] Publish release notes, SBOM, provenance and compatibility table.
- [ ] Establish upstream sync cadence and support policy.
- **Gate:** maintainers approve production release.

## Global definition of done
- No unreviewed downstream patch.
- Exact upstream SHA recorded.
- CI reproducible from documented commands.
- NRE-owned APIs versioned and tested.
- Integration statuses reflect evidence, not intention.
- Security, license and provenance checks complete.
