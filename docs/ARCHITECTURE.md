# Architecture

## System boundary

NRE LLVM is a downstream distribution and integration layer, not a rewrite of LLVM.

```text
NRE applications
  ├── Cognix / IDE adapters
  ├── MemoBuild / build orchestration
  ├── SIL / policy and semantic-integrity analysis
  └── Rust and AI/ML projects
          │ versioned protocols / CLI / public libraries
          ▼
NRE integration layer (nre/)
  ├── toolchain manifest and discovery
  ├── compiler/build event protocol
  ├── diagnostics and artifact metadata
  ├── optional CMake/Rust adapters
  └── compatibility and contract tests
          │ public APIs / documented extension points
          ▼
Upstream LLVM monorepo
  ├── LLVM IR, optimizers, code generators
  ├── Clang and tooling
  ├── LLD / LLDB
  ├── MLIR
  └── compiler runtimes and language projects
```

## Dependency direction

- NRE applications may depend on versioned NRE contracts.
- NRE adapters may use documented LLVM/Clang/MLIR public APIs.
- Upstream LLVM must never depend on NRE application code.
- NRE policy engines must not be embedded into LLVM core merely for convenience.
- Avoid linking all LLVM libraries into every application; expose narrow capabilities.

## Integration patterns

1. **CLI adapter:** invoke `clang`, `clang++`, `lld`, `llvm-profdata`, etc. with structured argument handling.
2. **Library adapter:** consume installed CMake package exports and public headers.
3. **Plugin/pass:** use documented LLVM pass/plugin APIs; pin supported LLVM ABI/version.
4. **LSP/debugger:** integrate through clangd/LSP and LLDB's supported interfaces.
5. **Build protocol:** serialize compiler identity, invocation, diagnostics and artifacts using versioned schemas.

## Compatibility promise

The NRE layer promises compatibility only for documented `nre/` contracts. It does not promise LLVM C++ ABI stability across arbitrary upstream commits.
