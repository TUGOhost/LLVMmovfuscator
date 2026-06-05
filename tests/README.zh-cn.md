# 测试框架

本目录提供当前 LLVM-mov / AArch64MovLite 的本机测试与工具链流水线验证。现有测试不依赖 Unicorn Engine；测试用例通过 LLVM 工具链生成二进制后在当前可运行的目标环境中执行，或通过静态检查 / C 语义测试验证。

## 前提

轻量单元测试只需要 Python 与 pytest。流水线测试还需要已构建的 LLVM 与本仓库构建产物：

- `build-llvm/bin/clang`、`opt`、`llc`
- `build/pass/MovOnlyPass.so`
- `build/runtime/libmov_runtime_stubs.a`
- 内置 movfuscator validation 子集：`tests/cases/movfuscator_validation/`。只有在需要使用外部完整 validation 树时才设置 `MOVFUSCATOR=/path/to/movfuscator`。

`tests/` 当前没有额外的 pip 依赖文件，也不需要安装 CPU 模拟器。

## 使用

```bash
# 轻量检查：MovLite 汇编约束与 runtime 语义
python3 -m pytest tests/test_movlite_asm_verifier.py tests/test_movlite_semantics.py -v

# basic_c 用例：参考执行 vs AArch64MovLite 流水线输出
python3 tests/run_basic_c_tests.py

# movfuscator validation 用例
TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py

# 完整内置 ARM64 集合，并保留可分析产物
TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py --all-arm64 -o artifacts/movfuscator_validation

# 全量 pytest；需要完整 build 产物与可运行目标环境
python3 -m pytest tests/ -v
```

详见：

- **[README.md](README.md)** — 本文件的英文版。
- **[AGENTS.md](AGENTS.md)** — 面向 AI / Agent 的测试路径、命令与注意事项。
- **[run_basic_c_tests.py](run_basic_c_tests.py)** — `tests/cases/basic_c/` 的双执行流水线验证。
- **[run_movfuscator_tests.py](run_movfuscator_tests.py)** — 使用 movfuscator validation C 用例测试 LLVM-mov 流水线。
- **[movlite_asm_verifier.py](movlite_asm_verifier.py)** — AArch64MovLite 允许指令与寻址形式检查。

## movfuscator 用例测试

使用提交到本仓库的 [movfuscator](https://github.com/xoreaxeaxeax/movfuscator) **validation** C 子集，测试本仓库的「Clang → IR → mov-only Pass → 链接 runtime 桩 → 运行」流水线，并与正常编译运行结果对比。

默认情况下，`crc32`、`hanoi` 这类用例名会解析到 `tests/cases/movfuscator_validation/crc32.c` 和 `tests/cases/movfuscator_validation/hanoi.c`。如果设置了 `MOVFUSCATOR`，runner 会改为从 `<MOVFUSCATOR>/validation/<名>.c` 取用例，便于对比完整参考语料。

**前提**：已构建 LLVM（clang/opt/llc）、本仓库 `build/pass/MovOnlyPass.so` 与 `build/runtime/libmov_runtime_stubs.a`；内置 validation 子集存在。

```bash
# 从仓库根目录执行；LLVM_BIN 可从 build/CMakeCache.txt 自动推导
python3 tests/run_movfuscator_tests.py

# ARM64 默认运行内置 validation 子集
TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py

# 指定用例（对应 tests/cases/movfuscator_validation/<名>.c）
python3 tests/run_movfuscator_tests.py hello prime arithmetic crc32 hanoi sudoku nqueens knight e pi s2 mersenne md5

# 完整内置 ARM64 validation 与 scalar floating-point v2 用例
TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py --all-arm64 -o artifacts/movfuscator_validation
```

- **有效测试标准**：以 **prime 通过** 为准。hello 因对应二进制未被 mov-only 真正改写，通过不代表控制流正确。
- **prime**：ARM32/ARM64 使用 **arm-lite 调度循环模型**（block ID + 跳转表），避免 BlockAddress 导致的 SIGBUS。在 **ARM64** 本机测试可设 `TARGET=arm64-apple-macosx`；在 **x86_64** 上验证时可设 `TARGET=x86_64-apple-macosx`，脚本会自动编译 x86_64 runtime 并用 `arch -x86_64` 运行；在 ARM Mac 上通过 Rosetta 跑 x86_64 的 prime 较慢，脚本对 prime 使用更长超时。
- **ARM64 默认验证集**：`hello`、`prime`、`arithmetic`、`crc32`、`hanoi`、`sudoku`、`nqueens`、`knight`、`e`、`pi`、`s2`、`mersenne`、`md5`。`crc32` 通过普通 integral pointer 的 unsigned ordered compare lowering 跑通；`hanoi` 与 `knight` 使用更长的单用例超时。
- **Scalar FP v2 验证**：内置 validation 子集包含 `float`、`float_reg_spill`、`mandelbrot`、`sin`、`ray`、`ray3`、`3d`、`timesoftfloat`、`gen_alu_test`。`ray.c` 的旧式 `main(int,char*)` 签名会在临时副本中修正。`timesoftfloat` 会直接取址 SoftFloat 函数，因此作为 strict-inline 预期排除项处理。
- **特殊 FP 检查**：`ray3` 同时比较 stdout 与 `image.ppm`；`3d` 链接 `-lncurses` 并使用限时启动 smoke，因为它是无限交互循环；`gen_alu_test` 先生成 C，再把生成的 ALU 测试经 MovLite 编译运行，输出包含 `FAIL` 即失败。
- **可分析产物**：`artifacts/movfuscator_validation/` 是唯一提交的 artifact bundle，包含各用例的原始 IR、prepared IR、AArch64MovLite 汇编、可用二进制、stdout/reference 输出，以及供第三方反编译分析使用的 manifest。
- **旧式 C 用例**：内置的 `e`、`pi`、`s2`、`mersenne`、`md5` 保留原始验证逻辑，但改为显式 `int main`，以便现代 Clang 接受。
- 可选环境变量：`LLVM_BIN`、`BUILD`、`MOVFUSCATOR`、`TARGET`、`MOV_PASS`，见脚本头部注释。

## 目录结构

| 路径 | 说明 |
|------|------|
| **AGENTS.md** | 供 AI 使用的测试路径、命令与操作说明。 |
| **README.md** | 英文版测试框架说明。 |
| **README.zh-cn.md** | 本文件，中文版测试框架说明。 |
| **cases/basic_c/** | `tests/` 自带的 basic C 覆盖用例。 |
| **cases/movfuscator_validation/** | 默认使用的 movfuscator validation 子集。 |
| **movlite_asm_verifier.py** | AArch64MovLite 汇编约束检查器。 |
| **movlite_symbol_check.py** | 链接后二进制 `__mov_*` 和 SoftFloat 函数符号检查。 |
| **run_basic_c_tests.py** | basic C 用例的参考执行与 MovLite 流水线对比。 |
| **run_movfuscator_tests.py** | 使用内置或外部 movfuscator validation C 用例测试 LLVM-mov 流水线。 |
| **test_basic_c_runner.py** | basic C runner 与符号/汇编检查的 pytest 覆盖。 |
| **test_movfuscator_validation_runner.py** | movfuscator validation runner 默认用例与集成行为覆盖。 |
| **test_movlite_asm_verifier.py** | MovLite 汇编 verifier 单元测试。 |
| **test_movlite_semantics.py** | MovLite runtime 语义 C 测试。 |
