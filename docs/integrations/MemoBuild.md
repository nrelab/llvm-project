# MemoBuild integration contract

MemoBuild remains the build orchestrator. NRE LLVM provides discoverable compiler/toolchain capabilities and optional structured build metadata.

Candidate capabilities:
- locate compiler and linker executables;
- report compiler version, target and supported features;
- consume compilation database entries;
- emit invocation start/finish and diagnostics events;
- expose artifact metadata and optional profiling outputs.

Do not make MemoBuild depend on LLVM internals. Confirm its current source, build model, cache model and supported platforms before implementing an adapter.

Status: planned.
