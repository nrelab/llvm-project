# NRE-owned build entry point. Kept separate from upstream llvm/CMakeLists.txt.
cmake_minimum_required(VERSION 3.20)
project(NRELLVMIntegration LANGUAGES C CXX)

option(NRE_BUILD_EXAMPLES "Build NRE integration examples" OFF)
option(NRE_BUILD_TESTS "Build NRE integration contract tests" OFF)

find_package(LLVM CONFIG QUIET)
if(NOT LLVM_FOUND)
  message(STATUS "LLVM package not found; configure with -DLLVM_DIR=<prefix>/lib/cmake/llvm")
else()
  message(STATUS "Using LLVM ${LLVM_PACKAGE_VERSION} from ${LLVM_DIR}")
  message(STATUS "LLVM definitions: ${LLVM_DEFINITIONS}")
endif()

if(NRE_BUILD_EXAMPLES)
  add_subdirectory(examples)
endif()

if(NRE_BUILD_TESTS)
  enable_testing()
  add_subdirectory(tests)
endif()
