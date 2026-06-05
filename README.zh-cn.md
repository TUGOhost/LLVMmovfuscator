# LLVMmovfuscator

用 **LLVM** 实现 ARM 平台的 mov-style / data-transfer-style 混淆原型。当前主线是 Apple Silicon 上的 **AArch64MovLite**：用户语义中的 i32 算术/比较和 engineering v2 scalar floating-point 操作在 LLVM IR 中处理，控制流降到 block-id dispatch，再通过隔离的 experimental LLVM target 输出 AArch64 汇编并链接运行。

这里的 “mov” 在 ARM 语境下不是字面 x86 `mov`，而是受限的 ARM-Lite 模型：用户语义尽量收敛到 `MOV`/`LDR`/`STR` 风格的数据传送和 runtime helper；libc 调用、函数 ABI、栈帧、call/return、符号取址和 runtime dispatch 桩允许使用原生 AArch64 指令。

English version: [README.md](README.md)

## 仓库结构

| 路径 | 说明 |
|------|------|
| **src/** | 基于 LLVM 的 ARM mov-style 实现：target-prep Pass（`pass/`）+ 运行时桩（`runtime/`）。见 [src/README.md](src/README.md)。 |
| **patches/** | 不提交完整 LLVM 源码时保留的 LLVM 侧小补丁。 |
| **llvm-project-21.1.8/** | 本地 LLVM 21.1.8 源码树，不纳入 Git 提交；用于构建 Pass 与 Clang/opt/llc。 |
| **docs/DESIGN.md** | 基于 LLVM 的实现方案与阶段规划（推荐先读）。 |
| **docs/AARCH64_MOVLITE_V1_IMPLEMENTATION.md** | AArch64MovLite v1 的实现汇总、关键取舍、验证命令和当前边界。 |
| **movfuscator/** | 本地原版 M/o/Vfuscator clone，不纳入 Git 提交；用作参考与测试用例来源。 |
| **tests/** | 本机测试、静态检查、C 语义测试、movfuscator validation runner，以及 AArch64MovLite basic C 双轨执行比对。 |

## 目标

- **v1 功能**：在 `-O0` LLVM IR 上覆盖基础 ANSI C 子集，包括 32-bit signed/unsigned int 算术、比较、if/for/while、break/continue、switch、普通函数、递归、局部/全局变量、数组、指针解引用、malloc/free 与 printf/puts/putchar/getchar 等 libc 边界。
- **v2 scalar FP 范围**：将用户 `float`/`double` 算术、比较、cast 和 `llvm.fmuladd.*` 降到整数 bit pattern，并在 `llc` 前严格内联已提交的 SoftFloat-derived bitcode。普通 scalar FP 产物不应残留 SoftFloat 函数调用或符号。包含 scalar float 的 C aggregate struct（如 validation 中的 `vector` struct）通过普通 ABI scaffolding 支持；真正的 LLVM SIMD vector 仍不支持。
- **v1 实现方式**：`aarch64-movlite-prepare` pass 将用户语义算术/比较直接展开，将分支降到 ARM-Lite dispatch；`llc -march=aarch64movlite` 输出 `.s`，再由系统 clang/assembler 链接为 arm64 Mach-O 可执行文件。AArch64MovLite runner 会检查最终 binary 不含 `__mov_*` helper 符号或 SoftFloat 函数符号。
- **多架构目标**：当前硬验收是 Apple Silicon macOS arm64；ARM32 保留设计兼容，x86 M/o/Vfuscator 子树作为参考实现和 validation case 来源。

## 快速开始

本仓库不提交完整 `llvm-project-21.1.8/` 和 `movfuscator/` 大目录。需要在本地准备：

```bash
# 将 LLVM 21.1.8 源码放到 llvm-project-21.1.8/ 后，应用 AArch64MovLite target 注册补丁
git apply --unidiff-zero patches/llvm-21.1.8-aarch64movlite-target.patch

# 可选：需要对比外部 validation 语料或使用原版编译器时，clone 原版仓库。
git clone https://github.com/xoreaxeaxeax/movfuscator movfuscator
```

- **使用原版编译器**（LCC + mov 后端）
  ```bash
  cd movfuscator && ./build.sh && sudo ./install.sh
  movcc example.c -o example
  ```
- **构建 LLVM-mov（使用本地 LLVM）**
  ```bash
  # 1. 构建 LLVM（仅需一次；会注册 aarch64movlite target）
  cmake -S llvm-project-21.1.8/llvm -B build-llvm -G Ninja -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_PROJECTS=clang
  ninja -C build-llvm clang opt llc

  # 2. 构建 Pass 与运行时
  cmake -S src -B build -G Ninja -DLLVM_DIR=$PWD/build-llvm/lib/cmake/llvm
  ninja -C build
  ```
  验证 target 注册：
  ```bash
  build-llvm/bin/llc --version | grep aarch64movlite
  ```

- **AArch64MovLite 编译流水线**
  ```bash
  build-llvm/bin/clang -O0 -S -emit-llvm -target arm64-apple-macosx case.c -o case.ll
  build-llvm/bin/opt -load-pass-plugin build/pass/MovOnlyPass.so \
    -passes=aarch64-movlite-prepare case.ll -S -o case_movlite.ll
  build-llvm/bin/llc -march=aarch64movlite -mtriple=aarch64movlite-apple-macosx \
    case_movlite.ll -o case_movlite.s
  clang -target arm64-apple-macosx case_movlite.s build/runtime/libmov_runtime_stubs.a -o case_movlite
  ```

- **执行比对**
  当前测试不依赖 Unicorn Engine，也不需要安装额外 CPU 模拟器；测试会在当前可运行的目标环境中执行生成的二进制，或通过静态检查 / C 语义测试验证。
  ```bash
  LLVM_BIN=$PWD/build-llvm/bin python3 tests/run_basic_c_tests.py -o artifacts/basic_c
  TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
    python3 tests/run_movfuscator_tests.py
  ```
  runner 会构建 reference 与 MovLite 两条路径，使用相同 stdin/argv，硬比较 deterministic 用例的 stdout 和 process exit code。Floating-point v2 对 `3d` smoke、`ray3` 图像对比、两阶段 `gen_alu_test` 有显式特殊检查；`timesoftfloat` 会直接取址 SoftFloat 函数，因此是 strict-inline 预期排除项。
  ARM64 默认验证 `hello`、`prime`、`arithmetic`、`crc32`、`hanoi`、`sudoku`、`nqueens`、`knight`、`e`、`pi`、`s2`、`mersenne`、`md5`；`crc32` 通过普通 integral pointer 的 unsigned ordered compare lowering 跑通。完整内置 ARM64 validation 与 scalar FP v2 集合可保留构建产物运行：
  ```bash
  TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
    python3 tests/run_movfuscator_tests.py --all-arm64 -o artifacts/movfuscator_validation
  ```
  `artifacts/movfuscator_validation/` 是有意可提交的 curated artifact bundle，方便第三方直接查看 IR、AArch64MovLite 汇编、二进制和输出结果。

- **设计与实现**
  阅读 [docs/DESIGN.md](docs/DESIGN.md) 了解方案与阶段；阅读 [docs/AARCH64_MOVLITE_V1_IMPLEMENTATION.md](docs/AARCH64_MOVLITE_V1_IMPLEMENTATION.md) 查看 v1 实现汇总；代码在 `src/`。

## 参考

- [mov is Turing-complete](http://stedolan.net/research/mov.pdf) — Stephen Dolan
- [M/o/Vfuscator](https://github.com/xoreaxeaxeax/movfuscator) — Chris Domas (@xoreaxeaxeax)
