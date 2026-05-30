# LLVM-mov：基于 LLVM 的 mov-only 实现（M/o/Vfuscator 风格）
# 设计见仓库顶层 docs/DESIGN.md
# 构建：需先构建 llvm-project，再指定 LLVM_DIR 为「包含 LLVMConfig.cmake 的目录」：
#   cmake -S src -B build -G Ninja -DLLVM_DIR=/path/to/llvm-project-21.1.8/build-llvm/lib/cmake/llvm
# 注意：LLVM_DIR 必须是 .../lib/cmake/llvm，不能是构建根目录。

cmake_minimum_required(VERSION 3.20)
project(llvm-mov LANGUAGES C CXX ASM)

set(CMAKE_CXX_STANDARD 17)

find_package(LLVM REQUIRED CONFIG)
message(STATUS "Found LLVM ${LLVM_PACKAGE_VERSION}")

include_directories(${LLVM_INCLUDE_DIRS})
add_definitions(${LLVM_DEFINITIONS})
separate_arguments(LLVM_COMPILE_FLAGS_LIST NATIVE_COMMAND ${LLVM_COMPILE_FLAGS})
add_compile_options(${LLVM_COMPILE_FLAGS_LIST})

add_subdirectory(pass)
add_subdirectory(runtime)