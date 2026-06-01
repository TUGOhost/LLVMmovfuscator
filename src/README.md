# src — LLVM-mov 实现

本目录为基于 LLVM 的 ARM mov-style 实现，对应 [docs/DESIGN.md](../docs/DESIGN.md) 中的 **AArch64MovLite v1**。v1 采用 target-prep pass + runtime scaffolding + experimental LLVM target 的组合：先把 `-O0` LLVM IR 中的用户语义算术/比较直接展开，把控制流降到 block-id dispatch，再由 `llc -march=aarch64movlite` 输出 AArch64 汇编。

## 目录

| 子目录   | 说明 |
|----------|------|
| **pass/**   | `MovOnlyPass` / `aarch64-movlite-prepare`：将 i32 `add/sub/mul/sdiv/srem/udiv/urem`、整数比较、指针 eq/ne 与普通 integral pointer unsigned ordered compare 直接展开，将 `br`、`switch` 降到 ARM-Lite dispatch。 |
| **runtime/** | `mov_state.c` dispatch state、`mov_stubs.c` 兼容 helper ABI 与 `arm64_lite_runtime.S` dispatch 桩。runtime/libc/ABI scaffolding 属于 v1 豁免范围，不要求自身 ARM-Lite 化。 |

## 构建

需先在仓库根目录准备本地 LLVM 21.1.8 源码树，并应用仓库中的 AArch64MovLite target 注册补丁：

```bash
git apply --unidiff-zero patches/llvm-21.1.8-aarch64movlite-target.patch
```

然后构建 LLVM：

```bash
# 在仓库根目录
cmake -S llvm-project-21.1.8/llvm -B build-llvm -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_PROJECTS=clang
ninja -C build-llvm

cmake -S src -B build -G Ninja -DLLVM_DIR=$PWD/build-llvm/lib/cmake/llvm
ninja -C build
```

产物：

- `build/pass/MovOnlyPass.so`（或 `.dylib`）— 可加载 Pass
- `build/runtime/libmov_runtime_stubs.a` — 运行时桩库

## 使用

1. **生成 IR**（Apple Silicon arm64）
   `build-llvm/bin/clang -O0 -S -emit-llvm -target arm64-apple-macosx -o prog.ll prog.c`

2. **运行 AArch64MovLite target-prep pass**
   `build-llvm/bin/opt -load-pass-plugin build/pass/MovOnlyPass.so -passes=aarch64-movlite-prepare -S -o prog_movlite.ll prog.ll`

3. **经 experimental target 输出汇编并链接**
   `build-llvm/bin/llc -march=aarch64movlite -mtriple=aarch64movlite-apple-macosx prog_movlite.ll -o prog_movlite.s`
   `clang -target arm64-apple-macosx prog_movlite.s build/runtime/libmov_runtime_stubs.a -o prog_movlite`

`llc -filetype=obj` 也会在 runner 中尝试生成 `.o`；v1 硬路径仍是 `.s -> clang/assembler/linker`。

## 当前支持（AArch64MovLite v1）

- 仅承诺 `-O0` LLVM IR。
- i32 `add/sub/mul/sdiv/srem/udiv/urem` → ARM-Lite 路径直接展开为 IR；除零保持当前 helper 语义，返回 0。
- signed/unsigned integer `icmp` → ARM-Lite 路径直接展开为 IR `icmp`。
- pointer `eq/ne` → ARM-Lite 路径直接展开为 IR `icmp`；普通 integral pointer 的 `ult/ule/ugt/uge` 通过 `ptrtoint` 降到 intptr 后执行 unsigned integer `icmp`。
- `br` 与 `switch` → ARM-Lite block-id dispatch；runner 会清理 dispatch 调用后的 native fallback branch 并检查 block table 不含 unresolved `.quad 1`。
- AArch64MovLite runner 会检查最终 binary 不含 `__mov_*` helper 符号；`mov_stubs.c` helper 保留给兼容/fallback 路径。
- 普通函数、递归、局部/全局变量、char/int 数组、指针解引用、指针加减、字符串字面量、malloc/free、printf/puts/putchar/getchar 通过基础 C suite 覆盖。

## 明确不支持（v1）

float、vector、atomic、inline asm、function pointer / indirect call，以及需要完整 struct/union/bitfield ABI 语义的场景。pass 遇到这些 IR 会明确报错。

## 验收命令

```bash
build-llvm/bin/llc --version | grep aarch64movlite
LLVM_BIN=$PWD/build-llvm/bin python3 tests/run_basic_c_tests.py -o artifacts/basic_c
MOVFUSCATOR=$PWD/movfuscator TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py
```

ARM64 默认运行 `hello`、`prime`、`arithmetic`、`crc32`、`hanoi`；`crc32` 通过普通 integral pointer 的 unsigned ordered compare lowering 跑通。
