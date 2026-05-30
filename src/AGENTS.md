# SRC KNOWLEDGE BASE

**Generated:** 2026-05-26
**Commit:** e9ae3fa
**Branch:** main

## OVERVIEW
`src/` is the active ARM-oriented LLVM-mov MVP: a pass plugin plus a runtime-stub library for experimenting with ARM mov/data-transfer obfuscation. It follows the scheme-B shape from `docs/DESIGN.md`: rewrite selected LLVM IR operations to `__mov_*` helper calls, then link runtime scaffolding. ARM32/ARM64 targets use the current ARM-Lite block-ID dispatch model; x86 branch lowering remains reference/compatibility scaffolding, not the primary project target.

## WHERE TO LOOK
| Task | Location | Notes |
|------|----------|-------|
| Build wiring | `src/CMakeLists.txt` | Requires `LLVM_DIR` from the vendored LLVM build. |
| Pass target | `src/pass/CMakeLists.txt` | Emits `build/pass/MovOnlyPass.so`. |
| Pass logic | `src/pass/MovOnlyPass.cpp` | Main IR rewrite logic and x86/ARM branch split. |
| ARM-Lite contract | `src/pass/ArmLiteISA.h` | Symbol names and minimal ARM-Lite model. |
| Runtime target | `src/runtime/CMakeLists.txt` | Emits `build/runtime/libmov_runtime_stubs.a`; selects ARM asm by processor. |
| Runtime C stubs | `src/runtime/mov_stubs.c` | MVP helpers and weak ARM dispatch fallback. |
| ARM64 runtime asm | `src/runtime/arm64_lite_runtime.S` | AArch64 dispatch helpers. |
| ARM32 runtime asm | `src/runtime/arm32_lite_runtime.S` | ARM32 dispatch helpers. |
| Usage docs | `src/README.md` | Human-facing build and manual pass invocation steps. |

## CODE MAP
| Symbol | Type | Location | Role |
|--------|------|----------|------|
| `MovOnlyPass::run` | method | `src/pass/MovOnlyPass.cpp:234` | Rewrites supported IR instructions. |
| `getOrDeclareMovMul` | function | `src/pass/MovOnlyPass.cpp:50` | Declares `__mov_mul`. |
| `getOrDeclareMovUdiv` | function | `src/pass/MovOnlyPass.cpp:62` | Declares `__mov_udiv`. |
| `getOrDeclareMovUrem` | function | `src/pass/MovOnlyPass.cpp:74` | Declares `__mov_urem`. |
| `emitAsmStoreBlockAddress` | function | `src/pass/MovOnlyPass.cpp:191` | x86 block-address store helper. |
| `storeBlockAddressViaAsm` | function | `src/pass/MovOnlyPass.cpp:213` | ARM block-table address store workaround. |
| `DISPATCH_TARGET` | constant | `src/pass/ArmLiteISA.h:39` | Shared ARM-Lite dispatch target symbol. |
| `__dispatch_target` | global | `src/runtime/mov_stubs.c:43` | Runtime block-ID slot for ARM-Lite dispatch. |
| `__arm_lite_dispatch_return` | function | `src/runtime/mov_stubs.c:46` | Weak C dispatch fallback. |
| `_arm_lite_dispatch_return` | asm label | `src/runtime/arm64_lite_runtime.S:14` | AArch64 dispatch implementation. |
| `__arm_lite_dispatch_return` | asm label | `src/runtime/arm32_lite_runtime.S:16` | ARM32 dispatch implementation. |

## CONVENTIONS
- The implementation is MVP scaffolding, not a final pure-mov backend.
- `LLVM_DIR` must point at `build-llvm/lib/cmake/llvm`, not the `build-llvm/` root.
- Supported pass rewrites are currently i32 binary ops (`add`, `sub`, `mul`, `udiv`, `urem`, simplified signed div/rem), integer comparisons, and branches.
- Prefer ARM terminology in docs and new APIs: "mov-style" or "data-transfer-only" for ARM, with ARM-Lite as the current concrete model.
- x86 branch lowering stores `BlockAddress` values in globals and calls `__mov_br` / `__mov_cond_br`; treat it as reference/compatibility unless a task explicitly targets x86.
- ARM branch lowering uses per-function block tables, integer block IDs, `__dispatch_target`, and ARM-Lite dispatch helpers.
- Keep `pass/` and `runtime/` responsibilities separate: IR rewrite policy belongs in `pass/`, execution scaffolding belongs in `runtime/`.

## ANTI-PATTERNS
- Do not describe `mov_stubs.c` as the final mov-only runtime; comments and docs say it is MVP scaffolding.
- Do not remove either block-address store helper without testing both x86 and ARM flows.
- Do not frame new work as generic x86 movfuscator parity when it is really advancing ARM mov/data-transfer obfuscation.
- Do not add behavior to only x86 or only ARM unless the design doc or requested change explicitly calls for divergence.
- Do not assume the plugin path is `build/MovOnlyPass.so`; current CMake emits `build/pass/MovOnlyPass.so`.
- Do not change runtime architecture selection without updating `src/runtime/CMakeLists.txt` and checking `tests/run_movfuscator_tests.py` fallback runtime builds.

## COMMANDS
```bash
cmake -S src -B build -G Ninja -DLLVM_DIR=$PWD/build-llvm/lib/cmake/llvm
ninja -C build
build-llvm/bin/clang -S -emit-llvm -o prog.ll prog.c
build-llvm/bin/opt -load-pass-plugin build/pass/MovOnlyPass.so -passes=mov-only -S -o prog_mov.ll prog.ll
build-llvm/bin/llc -filetype=obj -o prog_mov.o prog_mov.ll
build-llvm/bin/clang prog_mov.o build/runtime/libmov_runtime_stubs.a -o prog_mov
```

## NOTES
- `src/pass/` and `src/runtime/` are still small enough that this file should stay at `src/` level; add deeper `AGENTS.md` files only if either subtree grows materially.
- `arm64_lite_runtime.S` and `arm32_lite_runtime.S` intentionally contain dispatch branch instructions; that is part of the current ARM-Lite runtime scaffold, not the final pure data-transfer target.
