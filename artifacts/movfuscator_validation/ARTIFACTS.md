# Movfuscator Validation Artifacts

Generated: 2026-06-06 Asia/Shanghai

Command:

```bash
TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py --all-arm64 -o artifacts/movfuscator_validation
```

Target and toolchain:

- `TARGET=arm64-apple-macosx`
- `MOVLITE_LINK_TARGET=arm64-apple-macosx` (runner default)
- `LLVM_BIN=$PWD/build-llvm/bin`
- Pass plugin: `build/pass/MovOnlyPass.so`
- Runtime archive: `build/runtime/libmov_runtime_stubs.a`

Status:

| Case | Status | Notes |
|------|--------|-------|
| `hello` | PASS | default integer validation |
| `prime` | PASS | key control-flow integration signal |
| `arithmetic` | PASS | integer arithmetic validation |
| `crc32` | PASS | unsigned ordered pointer compare coverage |
| `hanoi` | PASS | longer timeout case |
| `sudoku` | PASS | default validation case |
| `nqueens` | PASS | default validation case |
| `knight` | PASS | animated stdout case |
| `e` | PASS | legacy validation case with explicit `int main` |
| `pi` | PASS | legacy validation case with explicit `int main` |
| `s2` | PASS | legacy validation case with explicit `int main` |
| `mersenne` | PASS | legacy validation case with explicit `int main` |
| `md5` | PASS | legacy validation case with committed `md5.h` |
| `float` | PASS | scalar FP v2 |
| `float_reg_spill` | PASS | scalar FP v2 register pressure |
| `mandelbrot` | PASS | scalar FP v2 output comparison |
| `sin` | PASS | scalar FP v2 math kernel |
| `ray` | PASS | uses temporary `ray_compat.c` for legacy main signature |
| `ray3` | PASS | stdout and `image.ppm` comparison |
| `3d` | PASS | bounded smoke run because the program is interactive |
| `timesoftfloat` | XFAIL | direct/address-taken SoftFloat APIs cannot be strictly inlined |
| `gen_alu_test` | PASS | two-stage generated ALU validation |

Per-case directories contain the generated source/IR and binary artifacts produced by the runner. Passing cases generally include:

- `<case>.ll`: original LLVM IR from Clang
- `<case>_mov.ll`: prepared IR after `aarch64-movlite-prepare`
- `<case>_mov.s`: AArch64MovLite assembly
- `<case>_mov`: linked MovLite executable
- `<case>_ref`: reference executable when the case uses reference comparison
- `out_mov.txt` and `out_ref.txt`: captured output when applicable

`timesoftfloat` is intentionally partial: it preserves the original IR and failed prepared-IR output path, but no final MovLite binary is expected until direct/address-taken SoftFloat helper support changes.
