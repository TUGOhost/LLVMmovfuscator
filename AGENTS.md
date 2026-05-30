# PROJECT KNOWLEDGE BASE

**Generated:** 2026-05-26
**Commit:** e9ae3fa
**Branch:** main

## OVERVIEW
LLVMmovfuscator's active goal is ARM-platform mov-style obfuscation: use LLVM to lower C/C++ toward an ARM32/ARM64 data-transfer-only model inspired by M/o/Vfuscator. In ARM context, "mov" means the constrained ARM-Lite model (`MOV` plus `LDR`/`STR` families and current dispatch scaffolding), not a literal x86 `mov` instruction. The repo keeps two tracks: a local LLVM-based ARM-focused prototype under `src/`, and the original x86 M/o/Vfuscator under `movfuscator/` as local reference material and test-case source. The giant `llvm-project-21.1.8/` subtree is local build input, not committed source; keep LLVM-side changes in `patches/`.

## STRUCTURE
```text
LLVMmovfuscator/
|- src/                 # LLVM-mov MVP: pass + runtime stubs/ARM-Lite asm
|- tests/               # Unicorn harness + LLVM-mov integration runner
|- patches/             # Small dependency patches committed instead of full upstream trees
|- movfuscator/         # Local original upstream-style compiler clone, ignored by Git
|- docs/                # Design rationale and roadmap
|- llvm-project-21.1.8/ # Local LLVM source tree, ignored by Git
|- build-llvm/          # Generated vendored LLVM build tree when present
|- build/               # Generated local build outputs
`- artifacts/           # Preserved test outputs
```

## WHERE TO LOOK
| Task | Location | Notes |
|------|----------|-------|
| Bootstrap local build | `README.md` | Canonical two-stage build: prepare/patched local LLVM first, then `src/`. |
| LLVM-mov architecture | `docs/DESIGN.md` | Scheme B/D tradeoffs, ARM migration, arm-lite model. |
| Src-local agent guide | `src/AGENTS.md` | More detailed map for pass/runtime ownership and ARM runtime files. |
| Pass behavior | `src/pass/MovOnlyPass.cpp` | Main transformation logic, i32 helper lowering, and ARM/x86 branch split. |
| ARM-Lite contract | `src/pass/ArmLiteISA.h` | Allowed minimal ARM instruction model and shared symbol names. |
| Runtime stubs | `src/runtime/mov_stubs.c` | MVP C helpers and weak ARM dispatch fallbacks, not final pure-mov runtime. |
| Runtime selection | `src/runtime/CMakeLists.txt` | Adds ARM32/ARM64 assembly runtime files based on target processor. |
| Local tests | `tests/AGENTS.md` | Prefer Unicorn-based validation for agent work. |
| Original compiler flow | `movfuscator/AGENTS.md` | Subtree-specific guide for LCC backend and validation corpus. |

## CODE MAP
| Symbol | Type | Location | Role |
|--------|------|----------|------|
| `MovOnlyPass::run` | method | `src/pass/MovOnlyPass.cpp:234` | Rewrites i32 binary ops, integer comparisons, and branches to runtime calls / arm-lite dispatch. |
| `getOrDeclareMovMul` | function | `src/pass/MovOnlyPass.cpp:50` | Declares the MVP multiplication helper used by the pass. |
| `emitAsmStoreBlockAddress` | function | `src/pass/MovOnlyPass.cpp:191` | x86-specific block-address store workaround. |
| `storeBlockAddressViaAsm` | function | `src/pass/MovOnlyPass.cpp:213` | ARM block-address store workaround for AArch64/ARM lowering. |
| `DISPATCH_TARGET` | constant | `src/pass/ArmLiteISA.h:39` | Shared ARM-Lite dispatch target symbol name. |
| `__arm_lite_dispatch_return` | function | `src/runtime/mov_stubs.c:46` | Weak C fallback for ARM-Lite block-table dispatch. |
| `create_emulator` | function | `tests/unicorn_runner.py:44` | Creates Unicorn instances for `x86_64`, `x86_32`, `arm32`, `arm64`. |
| `build_arm_runtime` | function | `tests/run_movfuscator_tests.py:144` | Cross-builds ARM runtime stubs when `TARGET` and current build architecture differ. |
| `test_one` | function | `tests/run_movfuscator_tests.py:259` | End-to-end LLVM-mov pipeline validation against one movfuscator case. |

## CONVENTIONS
- Treat `README.md`, `src/README.md`, and `src/AGENTS.md` as the build and usage path for the LLVM-based implementation.
- Build order matters: prepare `llvm-project-21.1.8/`, apply `patches/llvm-21.1.8-aarch64movlite-target.patch`, create `build-llvm/` from `llvm-project-21.1.8/llvm`, then configure `src/` into `build/` with `LLVM_DIR=$PWD/build-llvm/lib/cmake/llvm`.
- Keep the repo's split-brain structure explicit: `src/` is the active ARM-oriented LLVM prototype; `movfuscator/` is x86 reference implementation and case source.
- When explaining project purpose, emphasize ARM mov/data-transfer obfuscation first; the x86 M/o/Vfuscator material is reference, compatibility background, and validation input.
- On ARM, read "mov-only" as restricted data-transfer lowering (`MOV`/`LDR`/`STR` family plus current ARM-Lite dispatch scaffolding), not literal x86 mov semantics.
- Docs are mostly Chinese with English identifiers and command names; preserve that mix instead of translating code-facing names.
- `tests/run_movfuscator_tests.py` does not default to this repo's bundled `movfuscator/`; set `MOVFUSCATOR=$PWD/movfuscator` if you want local cases.
- The current MVP pass/runtime covers i32 add/sub/mul, unsigned div/rem helpers, integer comparisons, and branch lowering; check `MovOnlyPass.cpp` plus `mov_stubs.c` before changing support claims.
- The pass plugin path is `build/pass/MovOnlyPass.so`; runtime archive path is `build/runtime/libmov_runtime_stubs.a`.

## ANTI-PATTERNS (THIS PROJECT)
- Do not casually edit `llvm-project-21.1.8/`; it is vendored upstream and dominates repo size.
- Do not describe the project as primarily an x86 M/o/Vfuscator reimplementation without also stating the ARM mov/data-transfer obfuscation goal.
- Do not point `LLVM_DIR` at `build-llvm/` root; it must be the `lib/cmake/llvm` directory.
- Do not assume the pass plugin lives directly under `build/`; current CMake emits it under `build/pass/`.
- Do not treat `hello` as proof the mov-only pipeline is correct; `tests/README.md` calls out `prime` as the meaningful integration case.
- Do not bypass Unicorn-based tests when validating generated binaries for agent-driven work.
- Do not change ARM runtime selection without checking both `src/runtime/CMakeLists.txt` and `tests/run_movfuscator_tests.py` target-runtime fallback logic.

## UNIQUE STYLES
- ARM support uses an `arm-lite` dispatch-loop model rather than trying to mirror x86 fault-based control flow literally.
- The LLVM path is intentionally MVP-first: runtime stubs and pass wiring are acceptable intermediate scaffolding while compatibility with original crt/data tables is still evolving.

## COMMANDS
```bash
cmake -S llvm-project-21.1.8/llvm -B build-llvm -G Ninja -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_PROJECTS=clang
ninja -C build-llvm
cmake -S src -B build -G Ninja -DLLVM_DIR=$PWD/build-llvm/lib/cmake/llvm
ninja -C build
python3 -m pip install -r tests/requirements.txt
python3 -m pytest tests/ -v
MOVFUSCATOR=$PWD/movfuscator python3 tests/run_movfuscator_tests.py hello prime
```

## NOTES
- `build/` and `artifacts/` are generated output; document them, but avoid hand-editing generated files.
- `build-llvm/` is also generated output when present; rebuild it through CMake/Ninja rather than editing it.
- `movfuscator/` contains its own `.git` metadata and should be treated like a nested upstream project with local guidance already in place.
