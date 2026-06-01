# 测试框架

本目录提供当前 LLVM-mov / AArch64MovLite 的本机测试与工具链流水线验证。现有测试不依赖 Unicorn Engine；测试用例通过 LLVM 工具链生成二进制后在当前可运行的目标环境中执行，或通过静态检查 / C 语义测试验证。

## 前提

轻量单元测试只需要 Python 与 pytest。流水线测试还需要已构建的 LLVM 与本仓库构建产物：

- `build-llvm/bin/clang`、`opt`、`llc`
- `build/pass/MovOnlyPass.so`
- `build/runtime/libmov_runtime_stubs.a`
- movfuscator validation 用例目录；这些用例源码不在 `tests/` 下。使用仓库内副本时设置 `MOVFUSCATOR=$PWD/movfuscator`。

`tests/` 当前没有额外的 pip 依赖文件，也不需要安装 CPU 模拟器。

## 使用

```bash
# 轻量检查：MovLite 汇编约束与 runtime 语义
python3 -m pytest tests/test_movlite_asm_verifier.py tests/test_movlite_semantics.py -v

# basic_c 用例：参考执行 vs AArch64MovLite 流水线输出
python3 tests/run_basic_c_tests.py

# movfuscator validation 用例
MOVFUSCATOR=$PWD/movfuscator TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py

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

用 [movfuscator](https://github.com/xoreaxeaxeax/movfuscator) 仓库 **validation** 目录下的 C 文件，测试本仓库的「Clang → IR → mov-only Pass → 链接 runtime 桩 → 运行」流水线，并与正常编译运行结果对比。

这些 C 源码不存放在 `tests/` 目录下。`crc32`、`hanoi` 这类用例名会解析到 `<MOVFUSCATOR>/validation/crc32.c` 和 `<MOVFUSCATOR>/validation/hanoi.c`。在当前仓库布局中，本地副本位于 `movfuscator/validation/`，因此要使用仓库内副本时应设置 `MOVFUSCATOR=$PWD/movfuscator`。

**前提**：已构建 LLVM（clang/opt/llc）、本仓库 `build/pass/MovOnlyPass.so` 与 `build/runtime/libmov_runtime_stubs.a`；将 movfuscator 克隆到本仓库旁，或设置 `MOVFUSCATOR` 指向其根目录。

```bash
# 从仓库根目录执行；LLVM_BIN 可从 build/CMakeCache.txt 自动推导
python3 tests/run_movfuscator_tests.py

# ARM64 默认运行 hello、prime、arithmetic、crc32、hanoi
MOVFUSCATOR=$PWD/movfuscator TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py

# 指定用例（对应 movfuscator/validation/<名>.c）
python3 tests/run_movfuscator_tests.py hello prime arithmetic crc32 hanoi
```

- **有效测试标准**：以 **prime 通过** 为准。hello 因对应二进制未被 mov-only 真正改写，通过不代表控制流正确。
- **prime**：ARM32/ARM64 使用 **arm-lite 调度循环模型**（block ID + 跳转表），避免 BlockAddress 导致的 SIGBUS。在 **ARM64** 本机测试可设 `TARGET=arm64-apple-macosx`；在 **x86_64** 上验证时可设 `TARGET=x86_64-apple-macosx`，脚本会自动编译 x86_64 runtime 并用 `arch -x86_64` 运行；在 ARM Mac 上通过 Rosetta 跑 x86_64 的 prime 较慢，脚本对 prime 使用更长超时。
- **ARM64 默认验证集**：`hello`、`prime`、`arithmetic`、`crc32`、`hanoi`。`crc32` 通过普通 integral pointer 的 unsigned ordered compare lowering 跑通；`hanoi` 使用原始默认高度 8，runner 为它配置更长运行超时。
- **e** 等：e.c 为旧式 C（隐式 int），需放宽编译选项。
- 可选环境变量：`LLVM_BIN`、`BUILD`、`MOVFUSCATOR`、`TARGET`、`MOV_PASS`，见脚本头部注释。

## 目录结构

| 路径 | 说明 |
|------|------|
| **AGENTS.md** | 供 AI 使用的测试路径、命令与操作说明。 |
| **README.md** | 英文版测试框架说明。 |
| **README.zh-cn.md** | 本文件，中文版测试框架说明。 |
| **cases/basic_c/** | `tests/` 自带的 basic C 覆盖用例。 |
| **movlite_asm_verifier.py** | AArch64MovLite 汇编约束检查器。 |
| **movlite_symbol_check.py** | 链接后二进制 helper 符号检查。 |
| **run_basic_c_tests.py** | basic C 用例的参考执行与 MovLite 流水线对比。 |
| **run_movfuscator_tests.py** | 使用外部或嵌套 `movfuscator/validation` C 用例测试 LLVM-mov 流水线。 |
| **test_basic_c_runner.py** | basic C runner 与符号/汇编检查的 pytest 覆盖。 |
| **test_movfuscator_validation_runner.py** | movfuscator validation runner 默认用例与集成行为覆盖。 |
| **test_movlite_asm_verifier.py** | MovLite 汇编 verifier 单元测试。 |
| **test_movlite_semantics.py** | MovLite runtime 语义 C 测试。 |
