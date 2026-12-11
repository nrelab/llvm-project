# NRE integration matrix

This is an initial hypothesis, not a verified audit of every NRE Lab repository.

| Project | Proposed boundary | LLVM capability | Status | Evidence required |
|---|---|---|---|---|
| SIL | Optional analysis adapter; SIL owns semantic/policy decisions | Clang tooling, diagnostics, optional instrumentation | investigating | inspect current source, API and CI; adapter contract tests |
| MemoBuild | Build orchestration and compiler/build event ingestion | compiler discovery, compilation database, LLD, profiling tools | planned | inspect current architecture and supported compiler matrix |
| Cognix | IDE/editor toolchain adapter | clangd/LSP, LLDB, diagnostics | planned | confirm repository and current editor/LSP interfaces |
| Rust projects | Rust toolchain interoperability | LLVM backend tools, profiling and diagnostics | planned | define supported rustc versions and target triples |
| AI/ML projects | Model compiler and accelerator pipeline | MLIR dialects and code generation | planned | identify concrete models, targets and deployment needs |

## Admission checklist

- [ ] Repository owner and canonical URL confirmed.
- [ ] Source tree and license inspected.
- [ ] Existing build/test/release workflow mapped.
- [ ] Integration use case stated without assuming LLVM is required.
- [ ] Adapter boundary and data ownership documented.
- [ ] Threat model and trust boundary reviewed.
- [ ] Version/ABI policy agreed.
- [ ] Contract tests run in CI.
- [ ] Maintainer and support tier assigned.
