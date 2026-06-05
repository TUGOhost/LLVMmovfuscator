# Test Framework

This directory contains local execution tests and LLVM toolchain pipeline validation for the current LLVM-mov / AArch64MovLite path. The current tests do not depend on Unicorn Engine. Test cases either produce binaries through the LLVM toolchain and run them in the currently runnable target environment, or validate behavior through static checks and C semantics tests.

## Prerequisites

Lightweight unit tests only need Python and pytest. Pipeline tests also need the built LLVM tools and this repository's build outputs:

- `build-llvm/bin/clang`, `opt`, and `llc`
- `build/pass/MovOnlyPass.so`
- `build/runtime/libmov_runtime_stubs.a`
- The built-in movfuscator validation subset under `tests/cases/movfuscator_validation/`. Set `MOVFUSCATOR=/path/to/movfuscator` only when you intentionally want to use an external validation tree.

`tests/` currently has no extra pip dependency file and does not require a CPU emulator.

## Usage

```bash
# Lightweight checks: MovLite assembly constraints and runtime semantics
python3 -m pytest tests/test_movlite_asm_verifier.py tests/test_movlite_semantics.py -v

# basic_c cases: reference execution vs AArch64MovLite pipeline output
python3 tests/run_basic_c_tests.py

# movfuscator validation cases
TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py

# Full built-in ARM64 set, preserving reviewable artifacts
TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py --all-arm64 -o artifacts/movfuscator_validation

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

The movfuscator case runner uses a committed subset of [movfuscator](https://github.com/xoreaxeaxeax/movfuscator) **validation** C files to test this repository's "Clang -> IR -> mov-only Pass -> link runtime stubs -> run" pipeline, then compares the result with normal compiled execution.

By default, case names such as `crc32` and `hanoi` resolve to `tests/cases/movfuscator_validation/crc32.c` and `tests/cases/movfuscator_validation/hanoi.c`. If `MOVFUSCATOR` is set, the runner instead resolves cases from `<MOVFUSCATOR>/validation/<name>.c`, which is useful when comparing against the full reference corpus.

**Prerequisites:** LLVM has been built (`clang` / `opt` / `llc`), this repository has `build/pass/MovOnlyPass.so` and `build/runtime/libmov_runtime_stubs.a`, and the built-in validation subset is present.

```bash
# Run from the repository root; LLVM_BIN can be inferred from build/CMakeCache.txt
python3 tests/run_movfuscator_tests.py

# ARM64 default cases use the built-in validation subset
TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py

# Explicit cases, corresponding to tests/cases/movfuscator_validation/<name>.c
python3 tests/run_movfuscator_tests.py hello prime arithmetic crc32 hanoi sudoku nqueens knight e pi s2 mersenne md5

# Full built-in ARM64 validation plus scalar floating-point v2 cases
TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py --all-arm64 -o artifacts/movfuscator_validation
```

- **Meaningful pass criterion:** treat **prime** as the key signal. A passing `hello` only proves a smoke path; that binary is not meaningfully rewritten by the mov-only pipeline.
- **prime:** ARM32/ARM64 use the **arm-lite dispatch loop model** (block ID + jump table), avoiding SIGBUS from BlockAddress. For native **ARM64** tests, use `TARGET=arm64-apple-macosx`; for **x86_64** verification, use `TARGET=x86_64-apple-macosx`. The script can build an x86_64 runtime and run through `arch -x86_64`; on ARM Macs, Rosetta x86_64 `prime` is slower, so the runner gives it a longer timeout.
- **ARM64 default validation set:** `hello`, `prime`, `arithmetic`, `crc32`, `hanoi`, `sudoku`, `nqueens`, `knight`, `e`, `pi`, `s2`, `mersenne`, `md5`. `crc32` passes through unsigned ordered pointer comparison lowering for ordinary integral pointers; `hanoi` and `knight` use longer per-case timeouts.
- **Scalar FP v2 validation:** the built-in validation subset includes `float`, `float_reg_spill`, `mandelbrot`, `sin`, `ray`, `ray3`, `3d`, `timesoftfloat`, and `gen_alu_test`. `ray.c` is patched in a temporary copy for its legacy `main(int,char*)` signature. `timesoftfloat` directly takes SoftFloat function addresses and is treated as an expected strict-inline exclusion.
- **Special FP checks:** `ray3` compares both stdout and `image.ppm`; `3d` links `-lncurses` and uses bounded startup smoke because it is an infinite interactive loop; `gen_alu_test` first generates C, then compiles/runs the generated ALU test and fails if output contains `FAIL`.
- **Review artifacts:** `artifacts/movfuscator_validation/` is the only committed artifact bundle. It contains per-case IR, prepared IR, AArch64MovLite assembly, binaries where available, captured stdout/reference output, and an artifact manifest for third-party reverse-engineering review.
- **Old-style C cases:** the built-in copies of `e`, `pi`, `s2`, `mersenne`, and `md5` preserve the original validation logic but use explicit `int main` so modern Clang accepts them.
- Optional environment variables: `LLVM_BIN`, `BUILD`, `MOVFUSCATOR`, `TARGET`, and `MOV_PASS`; see the script header for details.

## Directory Layout

| Path | Description |
|------|-------------|
| **AGENTS.md** | Test paths, commands, and operational notes for AI workflows. |
| **README.md** | This English test framework document. |
| **README.zh-cn.md** | Chinese version of this document. |
| **cases/basic_c/** | Basic C coverage cases owned by `tests/`. |
| **cases/movfuscator_validation/** | Committed movfuscator validation subset used by default. |
| **movlite_asm_verifier.py** | AArch64MovLite assembly constraint checker. |
| **movlite_symbol_check.py** | Post-link binary helper-symbol checker for `__mov_*` and SoftFloat functions. |
| **run_basic_c_tests.py** | Reference execution vs MovLite pipeline comparison for basic C cases. |
| **run_movfuscator_tests.py** | LLVM-mov pipeline tests using the built-in or external movfuscator validation C cases. |
| **test_basic_c_runner.py** | Pytest coverage for the basic C runner and symbol/assembly checks. |
| **test_movfuscator_validation_runner.py** | Pytest coverage for movfuscator validation runner defaults and integration behavior. |
| **test_movlite_asm_verifier.py** | Unit tests for the MovLite assembly verifier. |
| **test_movlite_semantics.py** | C runtime semantics tests for MovLite. |
