# TESTS KNOWLEDGE BASE

**Generated:** 2026-05-31
**Commit:** 6260d5b
**Branch:** main

## OVERVIEW
`tests/` validates the active LLVM-mov / AArch64MovLite path without Unicorn Engine. It has three jobs: unit-test MovLite assembly and symbol constraints, compile/run C semantics checks for the MovLite runtime model, and drive end-to-end LLVM-mov runs against basic C and movfuscator validation cases. Because the active project goal is ARM mov/data-transfer obfuscation, ARM32/ARM64 coverage is the key signal for target behavior; x86 tests remain useful as reference and regression scaffolding.

## WHERE TO LOOK
| Task | Location | Notes |
|------|----------|-------|
| Human context | `tests/README.md` | Explains setup, meaningful cases, and target quirks. |
| Basic C cases | `tests/cases/basic_c/` | Small owned C cases for targeted pipeline coverage. |
| Basic C runner | `tests/run_basic_c_tests.py` | Reference execution vs AArch64MovLite pipeline comparison. |
| Pipeline tests | `tests/run_movfuscator_tests.py` | Clang -> IR -> mov-only pass -> runtime -> stdout comparison. |
| Assembly verifier | `tests/movlite_asm_verifier.py` | Checks AArch64MovLite core instruction and addressing constraints. |
| Symbol checker | `tests/movlite_symbol_check.py` | Rejects linked mov helper symbols that should not remain. |
| Pytest coverage | `tests/test_*.py` | Unit and integration checks for runners, verifier, symbols, and semantics. |

## CODE MAP
| Symbol | Type | Location | Role |
|--------|------|----------|------|
| `check_movlite_asm_text` | function | `tests/movlite_asm_verifier.py:40` | Validates AArch64MovLite assembly snippets. |
| `check_no_mov_helper_symbols` | function | `tests/movlite_symbol_check.py:38` | Verifies linked binaries do not retain helper symbols. |
| `test_value_abi_equality_gating_vpc_tables_vm_and_external_request` | test | `tests/test_movlite_semantics.py:32` | Compiles and runs MovLite runtime semantics checks. |
| `DEFAULT_CASES` | constant | `tests/run_movfuscator_tests.py:48` | Non-ARM64 default remains `hello`. |
| `ARM64_DEFAULT_CASES` | constant | `tests/run_movfuscator_tests.py:49` | ARM64 default validation cases: `hello`, `prime`, `arithmetic`, `crc32`, `hanoi`. |
| `default_cases_for_target` | function | `tests/run_movfuscator_tests.py:105` | Selects the default case list from `TARGET`. |
| `get_llvm_bin` | function | `tests/run_movfuscator_tests.py:67` | Infers `LLVM_BIN` from env or `build/CMakeCache.txt`. |
| `build_x86_64_runtime` | function | `tests/run_movfuscator_tests.py:158` | Builds x86_64 stubs for cross-arch runs. |
| `build_arm_runtime` | function | `tests/run_movfuscator_tests.py:217` | Builds ARM32/ARM64 stubs for target-specific runs. |
| `test_one` | function | `tests/run_movfuscator_tests.py:401` | Runs one validation case end to end. |
| `check_movlite_asm` | function | `tests/run_basic_c_tests.py:74` | Applies MovLite assembly constraints to basic C output. |
| `test_one_case` | function | `tests/run_basic_c_tests.py:115` | Runs one basic C case through reference and MovLite paths. |

## CONVENTIONS
- Current tests do not require Unicorn Engine. Do not reintroduce Unicorn as a test dependency unless adding a new emulator-backed test path deliberately.
- For quick local checks, run focused pytest targets such as `test_movlite_asm_verifier.py` and `test_movlite_semantics.py`.
- For project-goal claims, prefer ARM32/ARM64 pipeline coverage; use x86 results as reference/comparison unless the task explicitly targets x86.
- `tests/run_movfuscator_tests.py` can infer `LLVM_BIN` from `build/CMakeCache.txt`; env vars override when needed.
- The runner does **not** default to this repo's bundled `movfuscator/`; it defaults to `../movfuscator/validation`. Use `MOVFUSCATOR=$PWD/movfuscator` for the in-repo subtree.
- Movfuscator validation cases such as `crc32` and `hanoi` are not source files under `tests/`; they resolve to `<MOVFUSCATOR>/validation/<case>.c`.
- With `TARGET=arm64-apple-macosx`, no-argument runs default to `hello`, `prime`, `arithmetic`, `crc32`, and `hanoi`.
- `hello` is a smoke case only. Treat `prime` as the meaningful integration check for control-flow correctness.
- `crc32` is currently an ARM64 expected failure for the v1 ordered-pointer-compare boundary; the expected message must mention `ordered pointer comparisons are outside v1`.
- `hanoi` uses the original default height 8 and has a longer per-case timeout.
- Use `-o DIR` / `--output-dir DIR` when debugging so generated `.ll`, transformed `.ll`, assembly, binaries, and captured stdout are preserved.
- On Apple Silicon, x86_64 target runs may build x86_64 runtime stubs and invoke `arch -x86_64`; treat that as intentional.
- `TARGET` can force clang/opt triples such as `x86_64-apple-macosx` or `arm64-apple-macosx`.

## ANTI-PATTERNS
- Do not assume a passing `hello` run means the mov-only pipeline is correct.
- Do not add or require Unicorn installation for the current test suite.
- Do not treat full `python3 -m pytest tests/ -v` as a pure unit suite; integration tests require LLVM/build outputs and a runnable target environment.
- Do not hardcode LLVM tool paths if `build/CMakeCache.txt` or env vars already define them.
- Do not forget `MOVFUSCATOR=$PWD/movfuscator` when you want the local bundled validation corpus.
- Do not discard `-o` artifacts while investigating a failing pipeline case.
- Do not treat runtime cross-builds in the runner as drift from CMake; they are fallback scaffolding for target mismatch.

## COMMANDS
```bash
python3 -m pytest tests/test_movlite_asm_verifier.py tests/test_movlite_semantics.py -v
python3 tests/run_basic_c_tests.py
MOVFUSCATOR=$PWD/movfuscator TARGET=arm64-apple-macosx python3 tests/run_movfuscator_tests.py
MOVFUSCATOR=$PWD/movfuscator TARGET=arm64-apple-macosx python3 tests/run_movfuscator_tests.py -o artifacts
python3 -m pytest tests/ -v
```

## NOTES
- There is no dedicated Python dependency file for the current test path.
- Current tests execute generated binaries through the local OS/runtime path, or validate assembly/text/semantics directly.
