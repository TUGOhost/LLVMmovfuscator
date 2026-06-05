# AArch64MovLite v1 Implementation Summary

Chinese version: [AARCH64_MOVLITE_V1_IMPLEMENTATION.zh-cn.md](AARCH64_MOVLITE_V1_IMPLEMENTATION.zh-cn.md)

This document summarizes the current ARM64 mov-style obfuscation closed loop. It does not claim that a strict pure-mov backend is complete. Instead, it records the engineering path that v1 currently runs end to end, the key tradeoffs, verification method, and current boundaries.

## 1. Goal

AArch64MovLite v1 aims to complete the first-stage loop on Apple Silicon macOS:

```text
C source
  -> clang -O0 -S -emit-llvm
  -> opt -passes=aarch64-movlite-prepare
  -> llc -march=aarch64movlite -mtriple=aarch64movlite-apple-macosx
  -> clang -target arm64-apple-macosx link runtime
  -> native arm64 executable
  -> compare with reference executable
```

The core acceptance criterion is not "it appears to compile". Every case must run through dual-path execution comparison:

- reference: `clang -O0 case.c -o case_ref`
- MovLite: `clang -> opt target-prep -> llc AArch64MovLite -> clang link`
- same argv, stdin fixture, and execution environment
- stdout must match exactly
- process exit code must match exactly
- stderr is not a hard acceptance signal unless the case explicitly declares it

## 2. Current Architecture

The current implementation has four layers:

```text
Clang frontend
  generates -O0 LLVM IR

MovOnlyPass / aarch64-movlite-prepare
  expands user-level i32 arithmetic/comparisons directly
  lowers engineering v2 scalar floating point through strict-inline SoftFloat bitcode
  lowers br/switch to inline-asm block-id dispatch

AArch64MovLite LLVM target
  reuses the AArch64 backend for arm64 assembly output
  lets llc recognize an independent target/triple

runtime / libc boundary
  keeps __mov_* compatibility helpers and dispatch state
  treats libc, ABI, stack frame, call/return as v1 exemptions
```

In the ARM context, "mov" means the ARM-Lite / data-transfer-style constraint, not the literal x86 `mov` instruction. v1 allows runtime, libc boundaries, function ABI scaffolding, stack frames, call/return, and symbol materialization to use native AArch64 instructions.

The current contract is only for `-O0` IR. Even if `-O2` or `-O3` happens to compile, it is not an accepted path for obfuscation correctness or semantic correctness.

### 2.1 Semantic v1 Substrate

`src/runtime/movlite_semantics.{h,c}` defines a strict core semantic model and a shared contract for future lowering. It does not claim that the current LLVM pass already emits the full strict core. It fixes the semantic boundaries that otherwise tend to drift:

- **Value ABI**: `BoolOff = 0/8`, `ByteOff = raw_byte * 8`, and `i32 = {b0,b1,b2,b3}` byte-vector. The strict core does not compute `ByteOff` at runtime with shift/multiply/add.
- **Value equality**: `EQ_VALUE` first maps byte values to `canonical_byte_cells[ByteOff]`, then uses `ALIAS_EQ_ADDR`. Therefore `x=5,y=5` is true even if the two variables live in different cells.
- **Inactive safety**: `GATED_LOAD`, `GATED_STORE`, and `GATED_TABLE_LOOKUP` require inactive paths to access only dummy readable/writable cells. Every table pointer and index in nested lookups must be safe.
- **vPC double buffering**: each sweep starts with `vpc_next = vpc_cur`. Blocks read only `vpc_cur`; `UPDATE_VPC*` writes only `vpc_next`; the sweep commits at the end.
- **State strategy**: v1 double-buffers only vPC. Ordinary scalar and restricted virtual-memory cells are written immediately. Phi nodes are represented as active gated writes on predecessor edges.
- **Restricted virtual memory**: v1 address semantics are `object_id + ByteOff` and only cover compiler-created locals, globals, and simple arrays. Arbitrary native pointer dereference is still outside strict v1.
- **External calls**: strict v1 does not support ordinary calls. The engineering stub uses a single-shot `request_valid/request_done/return_block` handshake to avoid executing the same source-level call repeatedly across multiple sweeps.

These semantics have independent unit-test coverage. The current pass has already removed AArch64MovLite arithmetic/comparison helper calls; later work should continue replacing the directly expanded native IR with mov-like IR described by this substrate.

### 2.2 Strict Core Verifier

`tests/movlite_asm_verifier.py` is an assembly/disassembly allowlist checker. Its scope is delimited by `__movlite_core_begin` / `__movlite_core_end`. Legacy artifacts without markers only use legacy runner checks, so runtime/ABI scaffolding is not misclassified as pure core.

The strict whitelist currently accepts only conservative forms:

```text
MOVZ/MOVK
MOV register copy, or forms accepted by the alias policy
LDR/STR [xBase]
LDR/STR [xBase, xOffset], without extend/shift
```

Rejected forms include `ADD/SUB/LSL/CMP/CSEL/B.cond/CBZ/TBZ/LDP/STP`, SP-relative spills, pre/post-index addressing, literal loads, and scaled/extended addressing. Engineering mode allows only an `ADRP` immediately followed by `ADD ... @PAGEOFF` on the same register for address materialization; other `ADD` instructions still fail.

## 3. LLVM Target Registration

The vendored LLVM tree adds an experimental target:

- target name: `aarch64movlite`
- display name: `AArch64MovLite (little endian)`
- triple: `aarch64movlite-apple-macosx`

Files involved:

| File | Purpose |
|------|---------|
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/TargetInfo/AArch64TargetInfo.h` | Declares `getTheAArch64MovLiteTarget()` |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/TargetInfo/AArch64TargetInfo.cpp` | Registers the `aarch64movlite` target |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/AArch64TargetMachine.cpp` | Binds `AArch64leTargetMachine` |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/MCTargetDesc/AArch64MCTargetDesc.cpp` | Registers MC-layer components |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/AArch64AsmPrinter.cpp` | Registers the asm printer |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/AsmParser/AArch64AsmParser.cpp` | Registers the asm parser |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/Disassembler/AArch64Disassembler.cpp` | Registers the disassembler/symbolizer |
| `llvm-project-21.1.8/llvm/lib/TargetParser/Triple.cpp` | Parses `aarch64movlite` as an AArch64 architecture |

Acceptance check:

```bash
build-llvm/bin/llc --version | grep aarch64movlite
```

Expected output includes:

```text
aarch64movlite - AArch64MovLite (little endian)
```

## 4. target-prep Pass

Pass names:

- main name: `aarch64-movlite-prepare`
- compatibility alias: `mov-only`

Implementation:

- `src/pass/MovOnlyPass.cpp`
- `src/pass/ArmLiteISA.h`

### 4.1 Arithmetic Lowering

Only `-O0` IR is supported. Current i32 coverage:

| IR | AArch64MovLite lowering |
|----|-------------------------|
| `add` | direct IR `add` |
| `sub` | direct IR `sub` |
| `mul` | direct IR `mul` |
| `udiv` | direct IR `udiv` with zero-divisor guard |
| `urem` | direct IR `urem` with zero-divisor guard |
| `sdiv` | direct IR `sdiv` with zero-divisor guard |
| `srem` | direct IR `srem` with zero-divisor guard |

Division and remainder keep the old helper semantics: if the divisor is zero, return 0. The pass emits `select(divisor == 0, 1, divisor)` to build a safe divisor, then uses another `select` for the final result so the final binary does not need `__mov_udiv`, `__mov_sdiv`, or related helpers.

### 4.2 Comparison Lowering

Integer comparisons:

| IR predicate | AArch64MovLite lowering |
|--------------|-------------------------|
| `eq/ne` | direct IR `icmp` |
| unsigned compare | direct IR `icmp` |
| signed compare | direct IR `icmp` |

Pointer comparisons:

- pointer `eq` -> direct IR `icmp eq`
- pointer `ne` -> direct IR `icmp ne`
- pointer `ult/ule/ugt/uge` over ordinary integral pointers -> `ptrtoint` to intptr, then unsigned integer `icmp`
- mixed pointer/integer comparisons are explicitly unsupported

Engineering v2 scalar floating point:

| IR | AArch64MovLite v2 lowering |
|----|----------------------------|
| `fadd/fsub/fmul/fdiv` over `float`/`double` | bitcast to integer bit patterns, temporarily call committed SoftFloat primitives such as `float32_add`/`float64_add`, then inline the imported SoftFloat bitcode before output |
| `fneg` over `float`/`double` | expand in IR as sign-bit xor over the IEEE bit pattern |
| `fcmp oeq/une/olt/ole/ogt/oge` | temporarily use SoftFloat `eq`/`lt`/`le` primitives and compose the predicate in IR; strict inlining removes the primitive calls |
| `sitofp/uitofp/fptosi/fptoui/fpext/fptrunc` | lower through SoftFloat conversion primitives such as `int32_to_float32`, `float32_to_int32_round_to_zero`, `float32_to_float64`, and `float64_to_float32`, then inline them |
| `llvm.fmuladd.*` | lower to SoftFloat primitive-backed multiply followed by primitive-backed add, then inline both primitive bodies |

The v2 runtime includes SoftFloat-derived source under `src/runtime/softfloat/`. CMake builds `build/pass/softfloat_movlite.bc`, and `MovOnlyPass` links that bitcode into modules that need scalar FP lowering, marks imported functions for forced inlining, and deletes the imported function bodies before the prepared IR is written. `MOVLITE_SOFTFLOAT_BC` can override the bitcode path. `movlite_soft_*` wrapper symbols remain as runtime ABI/test entry points, but `MovOnlyPass` does not emit calls to them; the validation runner rejects prepared AArch64MovLite IR that still contains `movlite_soft_*` or SoftFloat function calls/declarations, and rejects final binaries with SoftFloat function symbols. Runtime/helper/libc/ABI code remains engineering scaffolding and is not required to satisfy the strict ARM-Lite whitelist. For direct `float64_*` calls, the pass swaps the two 32-bit words at the SoftFloat ABI boundary because SoftFloat's `{high, low}` aggregate ABI order differs from IEEE `double` bit order. User programs that directly call or take addresses of SoftFloat APIs, such as `timesoftfloat`, are outside strict-inline scope.

### 4.3 Control-Flow Lowering

ARM-Lite control flow uses a per-function block table and block IDs:

```text
unconditional br:
  inline asm stores next_block_id into __dispatch_target
  inline asm loads block_table[__dispatch_target]
  inline asm br target

conditional br:
  inline asm selects false_id/true_id by cond
  inline asm stores selected id into __dispatch_target
  inline asm loads block_table[selected_id]
  inline asm br target

switch:
  inline asm scans case_values/case_ids with default_id fallback
  inline asm stores selected id into __dispatch_target
  inline asm loads block_table[selected_id]
  inline asm br target
```

`br` and `switch` are no longer converted to `__arm_lite_*dispatch` runtime helper calls. The pass expands them into AArch64 inline asm in IR. PHI nodes are first lowered to stack slots with `DemotePHIToStack`, avoiding SSA breakage after CFG rewriting.

### 4.4 Mach-O blockaddress Handling

On Mach-O, if the pass fully deletes original CFG edges, `blockaddress` may be lowered by llc into invalid `.quad 1` entries. v1 handles this as follows:

1. Preserve the original `br`/`switch` terminator in IR to keep CFG edges and block labels stable.
2. Insert side-effect inline asm before the terminator. The call is not marked `noreturn`, and the original terminator is not removed.
3. The runner checks that generated `.s` does not contain `bl ___arm_lite_*dispatch` or unresolved `.quad 1`.

As a result, generated `.s` may still show native fallback terminators from preserved CFG edges, but user control flow executes the inline-asm `br` first. This is a v1 engineering tradeoff. Cleaner future approaches include generating block-table labels without relying on original CFG edges, or controlling label emission more directly in the backend/MC layer.

### 4.5 Explicitly Unsupported

The pass errors out for these IR features:

- LLVM SIMD vectors
- floating-point widths other than scalar `float`/`double`
- atomics
- inline asm
- signed or non-integral pointer ordered comparisons
- scenarios requiring complete struct/union/bitfield ABI semantics

Ordinary indirect calls are allowed in engineering v2 as ABI scaffolding. Direct SoftFloat API references and function-pointer benchmarks such as `timesoftfloat` are not strict-inline supported. C aggregate structs that contain scalar float fields are handled through normal ABI scaffolding; this is distinct from LLVM SIMD vector support.

## 5. Runtime ABI

Implementation:

- `src/runtime/mov_stubs.c`
- `src/runtime/mov_state.c`
- `src/runtime/arm64_lite_runtime.S`
- `src/runtime/CMakeLists.txt`

### 5.1 Helper ABI

`mov_state.c` independently provides `__dispatch_target`, avoiding a dependency that would pull helper objects into the final AArch64MovLite binary.

`mov_stubs.c` still keeps compatibility/fallback helpers:

```text
__mov_add
__mov_sub
__mov_mul
__mov_udiv
__mov_urem
__mov_sdiv
__mov_srem

__mov_icmp_eq
__mov_icmp_ne
__mov_icmp_ugt
__mov_icmp_uge
__mov_icmp_ult
__mov_icmp_ule
__mov_icmp_sgt
__mov_icmp_sge
__mov_icmp_slt
__mov_icmp_sle

__mov_icmp_ptr_eq
__mov_icmp_ptr_ne
```

These helpers are currently C implementations. They are v1 runtime scaffolding and are not required to be ARM-Lite themselves. The AArch64MovLite main path no longer calls them, and the runner checks that final binaries contain no `__mov_*` helper symbols.

### 5.2 arm64 Dispatch

The current AArch64MovLite v1 user control flow no longer calls `__arm_lite_*dispatch`. The pass inserts AArch64 inline asm directly in IR, expanding the core logic from `arm64_lite_runtime.S`:

- access the C global `__dispatch_target` through the Mach-O asm symbol `___dispatch_target`;
- write or read the block ID;
- load the target basic block from the per-function block table;
- branch to the target address with `br`.

`arm64_lite_runtime.S` still keeps these strong symbols as fallback/backcompat scaffolding:

```text
__arm_lite_dispatch_return
__arm_lite_cond_dispatch
__arm_lite_switch_dispatch
```

On Mach-O, C symbols require three leading underscores in assembly labels. For example, C `__dispatch_target` corresponds to asm `___dispatch_target`.

A previous issue was that the static archive preferred the weak C fallback in `mov_stubs.c.o`, so dispatch entered basic blocks through ordinary function-call mechanics, corrupted the call frame, and triggered abort. The current fix:

- aarch64 builds do not compile the C fallback dispatch by default;
- arm64 dispatch strong symbols remain available for fallback/backcompat;
- C fallback is enabled only for non-aarch64 or explicit `MOV_RUNTIME_FORCE_C_FALLBACK`.

## 6. Testing and Execution Comparison

### 6.1 basic C Suite

Location:

- `tests/cases/basic_c/control_switch_recursion.c`
- `tests/cases/basic_c/int_arith.c`
- `tests/cases/basic_c/memory_io_heap.c`
- `tests/cases/basic_c/memory_io_heap.stdin`
- `tests/cases/basic_c/pointer_order.c`
- `tests/cases/basic_c/scalar_fp.c`

Coverage:

- signed/unsigned int
- `sdiv/srem/udiv/urem`
- if/for/while
- break/continue
- switch
- normal functions
- recursion
- local/global variables
- char/int arrays
- pointer dereference
- pointer arithmetic
- unsigned ordered pointer comparisons over ordinary integral pointers
- string literals
- malloc/free
- printf/getchar
- scalar `float`/`double` arithmetic, comparisons, casts, and strict-inline SoftFloat v2 symbol checks

Runner:

- `tests/run_basic_c_tests.py`

Command:

```bash
LLVM_BIN=$PWD/build-llvm/bin python3 tests/run_basic_c_tests.py -o artifacts/basic_c
```

Expected result when the LLVM and runtime build outputs are present:

```text
PASS control_switch_recursion
PASS int_arith
PASS memory_io_heap
PASS pointer_order
PASS scalar_fp

all passed: 5 cases
```

### 6.2 movfuscator Validation Runner

Runner:

- `tests/run_movfuscator_tests.py`

For the arm64 target, this runner uses:

```text
clang -O0 -S -emit-llvm
opt -passes=aarch64-movlite-prepare
llc -march=aarch64movlite -mtriple=aarch64movlite-apple-macosx
clang -target arm64-apple-macosx link runtime
```

It compares stdout and exit code for deterministic cases. The built-in ARM64 validation subset is used by default; set `MOVFUSCATOR=/path/to/movfuscator` only when intentionally comparing against an external validation tree.

ARM64 default validation set:

```text
hello, prime, arithmetic, crc32, hanoi, sudoku, nqueens, knight, e, pi, s2, mersenne, md5
```

Scalar FP v2 validation set:

```text
float, float_reg_spill, mandelbrot, sin, ray, ray3, 3d, timesoftfloat, gen_alu_test
```

`timesoftfloat` directly takes SoftFloat function addresses and is treated as an expected strict-inline exclusion. `ray3` compares stdout plus `image.ppm`; `3d` uses bounded startup smoke because it is an infinite interactive ncurses program; `gen_alu_test` generates and then runs a second-stage ALU C test.

Commands:

```bash
TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py

TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py --all-arm64 -o artifacts/movfuscator_validation
```

### 6.3 pytest

Current pytest coverage includes runner defaults, symbol checks, strict assembly verifier behavior, MovLite runtime semantics, SoftFloat wrapper bit-pattern preservation, and selected integration cases. Lightweight collection does not require build outputs:

```bash
python3 -m pytest --collect-only -q tests/
```

Current collection:

```text
22 tests collected
```

Full pytest execution still requires complete build outputs and a runnable target environment for the pipeline tests:

```bash
python3 -m pytest tests/ -v
```

The current test framework does not depend on Unicorn Engine.

## 7. Build Commands

Full build:

```bash
cmake -S llvm-project-21.1.8/llvm -B build-llvm -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_PROJECTS=clang
ninja -C build-llvm clang opt llc

cmake -S src -B build -G Ninja -DLLVM_DIR=$PWD/build-llvm/lib/cmake/llvm
ninja -C build
```

Artifacts:

```text
build-llvm/bin/clang
build-llvm/bin/opt
build-llvm/bin/llc
build/pass/MovOnlyPass.so
build/runtime/libmov_runtime_stubs.a
```

## 8. Generated Artifact Examples

basic C suite artifacts:

```text
artifacts/basic_c/int_arith/int_arith_ref
artifacts/basic_c/int_arith/int_arith_movlite
artifacts/basic_c/pointer_order/pointer_order_ref
artifacts/basic_c/pointer_order/pointer_order_movlite
artifacts/basic_c/scalar_fp/scalar_fp_ref
artifacts/basic_c/scalar_fp/scalar_fp_movlite
```

movfuscator validation artifacts:

```text
artifacts/movfuscator_validation/hello/hello_ref
artifacts/movfuscator_validation/hello/hello_mov
artifacts/movfuscator_validation/prime/prime_ref
artifacts/movfuscator_validation/prime/prime_mov
artifacts/movfuscator_validation/ray3/image.ppm
artifacts/movfuscator_validation/ray3/image_mov.ppm
artifacts/movfuscator_validation/gen_alu_test/generated_alu/generated_alu.c
```

The same directories usually also keep:

```text
*.ll
*_movlite.ll / *_mov.ll
*_movlite.s / *_mov.s
executables where available
out_ref.txt / out_mov.txt
```

## 9. Current Boundary

Completed:

- `aarch64movlite` target is recognized by `llc`;
- `aarch64-movlite-prepare` can lower the basic C subset;
- AArch64 user-control-flow sites have moved from `__arm_lite_*dispatch` runtime calls to inline-asm expansion;
- AArch64 arithmetic/comparison sites have moved from `__mov_*` helper calls to direct IR expansion;
- the `.s -> clang link -> native arm64 executable` path works;
- the full basic C suite passes dual-path execution comparison;
- the ARM64 default validation set passes dual-path execution comparison: `hello`, `prime`, `arithmetic`, `crc32`, `hanoi`, `sudoku`, `nqueens`, `knight`, `e`, `pi`, `s2`, `mersenne`, and `md5`;
- scalar FP v2 strict-inline validation is covered by the built-in validation subset: `float`, `float_reg_spill`, `mandelbrot`, `sin`, `ray`, `ray3`, `3d`, and two-stage `gen_alu_test`; `timesoftfloat` is an expected exclusion because it directly takes SoftFloat function addresses;
- the runner checks for remaining dispatch helper calls, unresolved block-table entries, `__mov_*` helper symbols, and SoftFloat function symbols in final binaries.

Not complete or later-stage:

- runtime/helpers themselves are not ARM-Lite/pure-mov;
- v1 is still not a strict pure-mov backend; runtime/helper/libc/ABI scaffolding remains exempt;
- AArch64MovLite currently reuses the AArch64 backend and has no custom SelectionDAG/GlobalISel lowering;
- `llc -filetype=obj` is only a staged experiment, not the hard v1 path;
- `-O0` is the only committed path; `-O2`/`-O3` are not accepted for obfuscation or semantic correctness;
- SIMD vector, atomic, inline asm, and complex ABI cases are unsupported;
- ARM32 remains design-compatible only and is not a hard v1 acceptance target.

## 10. Recommended Next Steps

Suggested priority:

1. Design block-table label emission that does not depend on preserving IR CFG edges.
2. Gradually replace current direct IR arithmetic/comparison with ARM-Lite table/data-transfer implementations.
3. Define instruction allowlist boundaries separately for user semantics, ABI scaffolding, runtime, and libc.
4. Extend the basic C suite with multi-argument functions, more pointer cases, nested switches, array-boundary cases, and deeper recursion.
5. Evaluate the MC/Mach-O details required to make `llc -filetype=obj` an official path.
