# Rust ecosystem integration contract

Rust's compiler owns Rust language semantics. NRE LLVM supplies compatible LLVM toolchain builds and optional developer tools; it does not replace rustc.

Requirements:
- declare exact rustc version and LLVM backend compatibility;
- distinguish rustc's bundled LLVM from an external NRE LLVM build;
- avoid assuming an arbitrary system `llvm-config` is compatible;
- test target triples, linker behavior, debug info and sanitizers where supported;
- document when a project should use rustup's toolchain instead.

Status: planned.
