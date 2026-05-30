# 测试框架（Unicorn Engine）

本目录提供基于 **Unicorn Engine** 的模拟器测试框架，用于在**不依赖实体机**的情况下测试本仓库生成的程序（x86_64、x86_32、ARM32、ARM64）。适合 CI 与 AI 自动化；若有实体机也可在真机上做对比测试。

## 安装

**需联网**（或已具备离线 wheel）：

```bash
pip install -r tests/requirements.txt
# 或
pip install unicorn
```

验证：

```bash
python3 -c "import unicorn; print('OK')"
```

可选脚本（从仓库根目录执行）：

```bash
bash tests/scripts/install_unicorn.sh
```

## 使用

- **按架构创建模拟器**：`create_emulator("x86_64")` / `"x86_32"` / `"arm32"` / `"arm64"`，然后 `mem_map`、`mem_write`、`emu_start`。
- **运行示例测试**：`python3 tests/test_example_unicorn.py` 或 `python3 -m pytest tests/ -v`。
- **借助 movfuscator 用例测 LLVM-mov 流水线**：见下方「movfuscator 用例测试」。

详见：

- **[AGENTS.md](AGENTS.md)** — 面向 AI / Agent 的安装步骤、创建各架构模拟器的方法、命令与操作清单。
- **[unicorn_runner.py](unicorn_runner.py)** — `create_emulator(arch)` 与 `supported_architectures()` 的实现。

## movfuscator 用例测试

用 [movfuscator](https://github.com/xoreaxeaxeax/movfuscator) 仓库 **validation** 目录下的 C 文件，测试本仓库的「Clang → IR → mov-only Pass → 链接 runtime 桩 → 运行」流水线，并与正常编译运行结果对比。

**前提**：已构建 LLVM（clang/opt）、本仓库 `build/pass/MovOnlyPass.so` 与 `build/runtime/libmov_runtime_stubs.a`；将 movfuscator 克隆到本仓库旁（或设置 `MOVFUSCATOR` 指向其根目录）。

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
- **ARM64 默认验证集**：`hello`、`prime`、`arithmetic`、`crc32`、`hanoi`。其中 `crc32` 当前因 v1 不支持 ordered pointer compare 报 `XFAIL`；`hanoi` 使用原始默认高度 8，runner 为它配置更长运行超时。
- **e** 等：e.c 为旧式 C（隐式 int），需放宽编译选项。
- 可选环境变量：`LLVM_BIN`、`BUILD`、`MOVFUSCATOR`、`TARGET`，见脚本头部注释。

## 目录结构

| 路径 | 说明 |
|------|------|
| **AGENTS.md** | 供 AI 使用的安装与使用说明（含无预装、可联网环境的安装步骤）。 |
| **README.md** | 本文件，人类可读的测试框架说明。 |
| **requirements.txt** | pip 依赖（unicorn）。 |
| **unicorn_runner.py** | 多架构模拟器创建与辅助接口。 |
| **test_example_unicorn.py** | 示例测试：各架构创建与最小执行。 |
| **run_movfuscator_tests.py** | 使用 movfuscator/validation 的 C 用例测试 LLVM-mov 流水线。 |
| **scripts/install_unicorn.sh** | 可选安装脚本。 |
