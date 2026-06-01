# Test Framework

This directory contains local execution tests and LLVM toolchain pipeline validation for the current LLVM-mov / AArch64MovLite path. The current tests do not depend on Unicorn Engine. Test cases either produce binaries through the LLVM toolchain and run them in the currently runnable target environment, or validate behavior through static checks and C semantics tests.

## Prerequisites

Lightweight unit tests only need Python and pytest. Pipeline tests also need the built LLVM tools and this repository's build outputs:

- `build-llvm/bin/clang`, `opt`, and `llc`
- `build/pass/MovOnlyPass.so`
- `build/runtime/libmov_runtime_stubs.a`
- The movfuscator validation case directory; these case sources are outside `tests/`. When using the in-repository copy, set `MOVFUSCATOR=$PWD/movfuscator`.

`tests/` currently has no extra pip dependency file and does not require a CPU emulator.

## Usage

```bash
# Lightweight checks: MovLite assembly constraints and runtime semantics
python3 -m pytest tests/test_movlite_asm_verifier.py tests/test_movlite_semantics.py -v

# basic_c cases: reference execution vs AArch64MovLite pipeline output
python3 tests/run_basic_c_tests.py

# movfuscator validation cases
MOVFUSCATOR=$PWD/movfuscator TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py

# Full pytest run; requires complete build outputs and a runnable target environment
python3 -m pytest tests/ -v
```

See also:

- **[README.zh-cn.md](README.zh-cn.md)** - Chinese version of this document.
- **[AGENTS.md](AGENTS.md)** - Test paths, commands, and notes for AI / Agent workflows.
- **[run_basic_c_tests.py](run_basic_c_tests.py)** - Dual-execution pipeline validation for `tests/cases/basic_c/`.
- **[run_movfuscator_tests.py](run_movfuscator_tests.py)** - LLVM-mov pipeline tests using movfuscator validation C cases.
- **[movlite_asm_verifier.py](movlite_asm_verifier.py)** - Checks allowed AArch64MovLite instructions and addressing forms.

## movfuscator Case Tests

The movfuscator case runner uses C files from the **validation** directory of [movfuscator](https://github.com/xoreaxeaxeax/movfuscator) to test this repository's "Clang -> IR -> mov-only Pass -> link runtime stubs -> run" pipeline, then compares the result with normal compiled execution.

Those C sources are not stored under `tests/`. Case names such as `crc32` and `hanoi` resolve to `<MOVFUSCATOR>/validation/crc32.c` and `<MOVFUSCATOR>/validation/hanoi.c`. In this repository layout, the local copy is under `movfuscator/validation/`, so commands should set `MOVFUSCATOR=$PWD/movfuscator` when they intend to use that copy.

**Prerequisites:** LLVM has been built (`clang` / `opt` / `llc`), this repository has `build/pass/MovOnlyPass.so` and `build/runtime/libmov_runtime_stubs.a`, and movfuscator is cloned next to this repository or `MOVFUSCATOR` points to its root.

```bash
# Run from the repository root; LLVM_BIN can be inferred from build/CMakeCache.txt
python3 tests/run_movfuscator_tests.py

# ARM64 default cases: hello, prime, arithmetic, crc32, hanoi
MOVFUSCATOR=$PWD/movfuscator TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py

# Explicit cases, corresponding to movfuscator/validation/<name>.c
python3 tests/run_movfuscator_tests.py hello prime arithmetic crc32 hanoi
```

- **Meaningful pass criterion:** treat **prime** as the key signal. A passing `hello` only proves a smoke path; that binary is not meaningfully rewritten by the mov-only pipeline.
- **prime:** ARM32/ARM64 use the **arm-lite dispatch loop model** (block ID + jump table), avoiding SIGBUS from BlockAddress. For native **ARM64** tests, use `TARGET=arm64-apple-macosx`; for **x86_64** verification, use `TARGET=x86_64-apple-macosx`. The script can build an x86_64 runtime and run through `arch -x86_64`; on ARM Macs, Rosetta x86_64 `prime` is slower, so the runner gives it a longer timeout.
- **ARM64 default validation set:** `hello`, `prime`, `arithmetic`, `crc32`, `hanoi`. `crc32` passes through unsigned ordered pointer comparison lowering for ordinary integral pointers; `hanoi` uses the original default height 8 and gets a longer timeout.
- **Cases such as e:** `e.c` uses old-style C with implicit `int`, so compilation options need to be relaxed.
- Optional environment variables: `LLVM_BIN`, `BUILD`, `MOVFUSCATOR`, `TARGET`, and `MOV_PASS`; see the script header for details.

## Directory Layout

| Path | Description |
|------|-------------|
| **AGENTS.md** | Test paths, commands, and operational notes for AI workflows. |
| **README.md** | This English test framework document. |
| **README.zh-cn.md** | Chinese version of this document. |
| **cases/basic_c/** | Basic C coverage cases owned by `tests/`. |
| **movlite_asm_verifier.py** | AArch64MovLite assembly constraint checker. |
| **movlite_symbol_check.py** | Post-link binary helper-symbol checker. |
| **run_basic_c_tests.py** | Reference execution vs MovLite pipeline comparison for basic C cases. |
| **run_movfuscator_tests.py** | LLVM-mov pipeline tests using external or nested `movfuscator/validation` C cases. |
| **test_basic_c_runner.py** | Pytest coverage for the basic C runner and symbol/assembly checks. |
| **test_movfuscator_validation_runner.py** | Pytest coverage for movfuscator validation runner defaults and integration behavior. |
| **test_movlite_asm_verifier.py** | Unit tests for the MovLite assembly verifier. |
| **test_movlite_semantics.py** | C runtime semantics tests for MovLite. |
