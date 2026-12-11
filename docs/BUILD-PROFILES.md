# Build profiles

Build profiles are starting points, not universal performance claims.

## Developer smoke (recommended first build)

```bash
cmake -S llvm -B build/dev -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DLLVM_ENABLE_PROJECTS="clang;lld" \
  -DLLVM_TARGETS_TO_BUILD="X86" \
  -DLLVM_ENABLE_ASSERTIONS=ON \
  -DLLVM_CCACHE_BUILD=ON
cmake --build build/dev --parallel 4
```

## NRE integration build

```bash
cmake -S llvm -B build/integration -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DLLVM_ENABLE_PROJECTS="clang;clang-tools-extra;lld;lldb;mlir" \
  -DLLVM_ENABLE_RUNTIMES="compiler-rt;libcxx;libcxxabi;libunwind" \
  -DLLVM_TARGETS_TO_BUILD="X86;AArch64;WebAssembly" \
  -DLLVM_ENABLE_ASSERTIONS=ON \
  -DLLVM_CCACHE_BUILD=ON
cmake --build build/integration --parallel 4
```

## Measurement requirements

Record:
- exact source SHA and dirty state;
- compiler, linker, CMake, Ninja and host versions;
- full configure command/cache;
- wall-clock configure/build/test time;
- peak RSS and CPU utilization;
- build directory and artifact sizes;
- cache hit/miss information;
- test counts and failures.

Do not compare timings from different machines or cache states as if they were controlled experiments.

## LTO policy

- Developer builds: LTO off unless specifically benchmarking it.
- Release candidates: compare ThinLTO and Full LTO against a non-LTO baseline.
- Record link time, peak memory, binary size and runtime benchmark.
- Never assume LTO improves total build throughput.
