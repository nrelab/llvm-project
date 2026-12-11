#!/usr/bin/env bash
set -euo pipefail
BUILD_DIR="${BUILD_DIR:-build/nre-smoke}"
JOBS="${JOBS:-4}"
PROJECTS="${LLVM_ENABLE_PROJECTS:-clang;lld}"
TARGETS="${LLVM_TARGETS_TO_BUILD:-X86}"

cmake -S llvm -B "$BUILD_DIR" -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DLLVM_ENABLE_PROJECTS="$PROJECTS" \
  -DLLVM_TARGETS_TO_BUILD="$TARGETS" \
  -DLLVM_ENABLE_ASSERTIONS=ON \
  -DLLVM_CCACHE_BUILD=ON
cmake --build "$BUILD_DIR" --parallel "$JOBS"
