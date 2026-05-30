# TESTS KNOWLEDGE BASE

**Generated:** 2026-05-26
**Commit:** e9ae3fa
**Branch:** main

## OVERVIEW
`tests/` has two jobs: prove Unicorn can execute tiny cross-architecture samples, and drive end-to-end LLVM-mov runs against movfuscator validation cases. Because the active project goal is ARM mov/data-transfer obfuscation, ARM32/ARM64 coverage is the key signal for target behavior; x86 tests remain useful as reference and regression scaffolding. For agent work, this directory is the preferred validation entry point before relying on physical hardware.

## WHERE TO LOOK
| Task | Location | Notes |
|------|----------|-------|
| Human context | `tests/README.md` | Explains setup, meaningful cases, and target quirks. |
| Emulator API | `tests/unicorn_runner.py` | `create_emulator`, `supported_architectures`, `run_until`. |
| Smoke tests | `tests/test_example_unicorn.py` | Minimal x86_64, x86_32, arm32, arm64 execution checks. |
| Pipeline tests | `tests/run_movfuscator_tests.py` | Clang -> IR -> mov-only pass -> runtime -> stdout comparison. |
| Dependencies | `tests/requirements.txt` | Unicorn dependency list. |
| Install helper | `tests/scripts/install_unicorn.sh` | Optional network install script. |

## CODE MAP
| Symbol | Type | Location | Role |
|--------|------|----------|------|
| `ARCH_MODES` | constant | `tests/unicorn_runner.py:36` | Supported emulator names and modes. |
| `create_emulator` | function | `tests/unicorn_runner.py:44` | Creates a Unicorn instance for one architecture. |
| `run_until` | function | `tests/unicorn_runner.py:76` | Thin timeout wrapper around `emu_start`. |
| `DEFAULT_CASES` | constant | `tests/run_movfuscator_tests.py:48` | Non-ARM64 default remains `hello`. |
| `ARM64_DEFAULT_CASES` | constant | `tests/run_movfuscator_tests.py:49` | ARM64 default validation cases: `hello`, `prime`, `arithmetic`, `crc32`, `hanoi`. |
| `default_cases_for_target` | function | `tests/run_movfuscator_tests.py:105` | Selects the default case list from `TARGET`. |
| `get_llvm_bin` | function | `tests/run_movfuscator_tests.py:67` | Infers `LLVM_BIN` from env or `build/CMakeCache.txt`. |
| `build_x86_64_runtime` | function | `tests/run_movfuscator_tests.py:158` | Builds x86_64 stubs for cross-arch runs. |
| `build_arm_runtime` | function | `tests/run_movfuscator_tests.py:217` | Builds ARM32/ARM64 stubs for target-specific runs. |
| `test_one` | function | `tests/run_movfuscator_tests.py:401` | Runs one validation case end to end. |
| `_run_test_in_dir` | function | `tests/run_movfuscator_tests.py:458` | Executes compile, pass, link, run, and stdout comparison. |

## CONVENTIONS
- Prefer Unicorn-based tests for agent-driven validation.
- For project-goal claims, prefer ARM32/ARM64 test coverage; use x86 results as reference/comparison unless the task explicitly targets x86.
- Install dependencies with `python3 -m pip install -r tests/requirements.txt`; verify with a direct `import unicorn` command in fresh environments.
- `tests/run_movfuscator_tests.py` can infer `LLVM_BIN` from `build/CMakeCache.txt`; env vars override when needed.
- The runner does **not** default to this repo's bundled `movfuscator/`; it defaults to `../movfuscator/validation`. Use `MOVFUSCATOR=$PWD/movfuscator` for the in-repo subtree.
- With `TARGET=arm64-apple-macosx`, no-argument runs default to `hello`, `prime`, `arithmetic`, `crc32`, and `hanoi`.
- `hello` is a smoke case only. Treat `prime` as the meaningful integration check for control-flow correctness.
- `crc32` is currently an ARM64 expected failure for the v1 ordered-pointer-compare boundary; the expected message must mention `ordered pointer comparisons are outside v1`.
- `hanoi` uses the original default height 8 and has a longer per-case timeout.
- Use `-o DIR` / `--output-dir DIR` when debugging so generated `.ll`, transformed `.ll`, binaries, and captured stdout are preserved.
- On Apple Silicon, x86_64 target runs may build x86_64 runtime stubs and invoke `arch -x86_64`; treat that as intentional.
- `TARGET` can force clang/opt triples such as `x86_64-apple-macosx` or `arm64-apple-macosx`.

## ANTI-PATTERNS
- Do not assume a passing `hello` run means the mov-only pipeline is correct.
- Do not skip Unicorn install verification when the environment is fresh.
- Do not hardcode LLVM tool paths if `build/CMakeCache.txt` or env vars already define them.
- Do not forget `MOVFUSCATOR=$PWD/movfuscator` when you want the local bundled validation corpus.
- Do not discard `-o` artifacts while investigating a failing pipeline case.
- Do not treat runtime cross-builds in the runner as drift from CMake; they are fallback scaffolding for target mismatch.

## COMMANDS
```bash
python3 -m pip install -r tests/requirements.txt
python3 -c "import unicorn; from unicorn import Uc; print('unicorn OK')"
python3 -m pytest tests/test_example_unicorn.py -v
python3 -m pytest tests/ -v
MOVFUSCATOR=$PWD/movfuscator TARGET=arm64-apple-macosx python3 tests/run_movfuscator_tests.py
MOVFUSCATOR=$PWD/movfuscator TARGET=arm64-apple-macosx python3 tests/run_movfuscator_tests.py -o artifacts
```

## NOTES
- Supported emulator names are `x86_64`, `x86_32`, `arm32`, and `arm64`.
- `tests/scripts/install_unicorn.sh` exists for setup automation, but the Python install path is the clearest baseline.
