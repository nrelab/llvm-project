# Compatibility policy

| Surface | Compatibility promise | Policy |
|---|---|---|
| LLVM C++ APIs | No blanket ABI/API guarantee | Pin exact upstream SHA; rebuild consumers |
| LLVM C API | Per upstream API contract | Test each supported release |
| Clang tooling | Version-coupled | Pin clang/clangd to distribution build |
| LLVM pass plugins | LLVM-build coupled | Build and test against exact LLVM revision |
| LLDB | Version-coupled | Ship matching debugger and libraries |
| MLIR dialects | NRE dialects require schema/version policy | Version dialects and conversion tests |
| NRE build protocol | SemVer within schema major | Backward-compatibility tests |
| NRE CLI | SemVer | Stable machine-readable output |
| Rust crates | SemVer | Public API and MSRV CI |

## Release support states

- `experimental`: API may change; no production SLA.
- `preview`: contract tests pass on declared platforms; breaking changes documented.
- `supported`: release criteria, security process and maintenance owner are met.
- `deprecated`: removal release and migration path are documented.

Never label an integration supported based only on a README or successful local build.
