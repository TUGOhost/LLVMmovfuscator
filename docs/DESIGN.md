# LLVM-Based M/o/Vfuscator Functionality - Design Notes

Chinese version: [DESIGN.zh-cn.md](DESIGN.zh-cn.md)

## 1. Goal

Use **LLVM** to implement mov-style obfuscation inspired by [M/o/Vfuscator](https://github.com/xoreaxeaxeax/movfuscator). The active project direction has moved to ARM: on Apple Silicon macOS, **AArch64MovLite** expands user-level C arithmetic/comparison semantics directly, lowers control flow to ARM-Lite dispatch, and emits native arm64 Mach-O executables.

The historical x86 target remains important background. The original M/o/Vfuscator demonstrates that "mov is Turing-complete", and this repository keeps the `movfuscator/` subtree as reference material and a source of validation cases. On ARM, however, "mov-only" means a restricted data-transfer model, specifically MOV/LDR/STR families plus the current dispatch scaffolding, not a literal x86 `mov`.

The original `movfuscator/` implementation and the new LLVM implementation are intended to coexist.

---

## 2. Original M/o/Vfuscator Recap

### 2.1 Architecture

- **Frontend**: LCC (C89), responsible for syntax and semantic analysis.
- **Backend**:
  - `mov.md`: LCC lburg grammar that maps DAG nodes to templates such as `# emit2`.
  - `movfuscator.c`: the actual code generator. Every "instruction" is ultimately emitted by `emit2_nt()` as an assembly sequence containing only mov instructions according to the node type.
- **Runtime**: `crt0.c`, `crtf.c`, and `crtd.c` provide startup, stack handling, and data tables. `data_setup()` generates lookup tables in `.data`, such as `or`/`and`/`xor`, `alu_add8l`, and `alu_eq`. Arithmetic and comparisons are implemented through **mov plus table lookups**.
- **Control flow**:
  - There is no traditional jmp. `store_target`, `store_jmp_regs`, and `execution_off` save the next logical block address and soft-register state. A later **fault**, for example `movw %ax, %cs`, transfers control to a signal handler such as `master_loop`, which restores execution based on `target` and `on`.
  - Optional `-Wf--no-mov-flow`: uses real `jmp`/`cmp` for easier debugging, but the output is no longer pure mov.

### 2.2 Mechanisms to Reproduce in LLVM

| Mechanism | Original implementation |
|-----------|-------------------------|
| Soft registers | Integer R0-R7, floating F0-F7, and double D0-D7 are global symbols. eax/ecx/edx/ebx act as carriers. |
| Arithmetic/logic | Example: `alu_add` moves operands into `alu_x`/`alu_y`, calls `alu_add32` internally using 8-bit tables such as `alu_add8l`/`alu_add8h`, then moves the result to the destination. |
| Compare and branch | `jmp_eqi` and similar operations compute the condition with tables such as `alu_eq`, then use `alu_bool`, `store_target`, `store_jmp_regs`, and `execution_off`; a later fault performs unified dispatch. |
| Jump | `jmp_jumpv(addr)` writes `addr` into `branch_temp`, stores the target with `on`, saves soft registers, and turns execution off. |
| External call | `jmp_extern` restores esp, writes the target into `external`, faults into `dispatch`, and then performs `jmp *external`; this contains one non-mov jump. |

LLVM needs corresponding designs for these mechanisms, either as pseudo-operations plus runtime tables in IR/MI, or as direct mov-sequence emission in a custom backend.

---

## 3. Why LLVM

- **Frontend**: Clang supports C99/C11/C++ and avoids maintaining LCC patches and C89 limitations.
- **Intermediate representation**: LLVM IR provides one common representation for optimization and for experimenting with multiple mov-only lowering strategies.
- **Maintainability**: The implementation can live in a small number of passes or custom backend components instead of relying on LCC lburg rules and large patches to files such as `gen.c`/`bind.c`.
- **Extensibility**: The project can start with an MVP for integers and simple control flow, then add floating point, external calls, and compatibility with the original `post/` scripts.

---

## 4. Implementation Paths

### 4.1 Path A: New LLVM Target, for example `X86MovOnly`

- **Approach**: Add a target whose instruction set contains only a mov-like instruction family, or several mov addressing forms. Lower all arithmetic, comparison, and branching in SelectionDAG or GlobalISel into "mov plus fixed global symbols", including tables and soft registers.
- **Pros**: Fits the LLVM code generation pipeline and can reuse register allocation, frame handling, and related backend infrastructure if soft registers are modeled consistently.
- **Cons**: Very large implementation cost: TableGen, AsmPrinter, MCTargetDesc, SelectionDAG/GlobalISel lowering, and many table-lookup mov sequences must be rewritten as LLVM lowering rules.

### 4.2 Path B: IR-Level Replacement plus Runtime Library, Recommended for the First Stage

- **Approach**:
  - Run an LLVM IR pass that replaces `add`, `sub`, `icmp`, `br`, `call`, and similar operations with calls to agreed runtime functions such as `@__mov_add(i32, i32) -> i32` and `@__mov_br(ptr block)`.
  - Implement those runtime functions using handwritten assembly plus lookup tables and soft-register conventions compatible with the original design, or generate them with this project's mov code generator.
  - When the resulting IR is compiled with an existing backend, the user program is expressed through the mov abstraction; only the runtime needs to be mov-only.
- **More complete variant**: Remove ordinary `call`/`ret` as well and simulate control flow through global state plus indirect dispatch, similar to the original `jmp_jumpv` plus fault model. That requires an IR/backend ABI for return addresses, arguments, and soft-register save/restore.
- **Pros**: Fastest path to validating arithmetic and simple branches. The runtime can be aligned with the original movfuscator `data_setup` and CRT, making `post/` and `validation/` reuse easier.
- **Cons**: If ordinary `call`/`ret` remains, the binary still contains call/return instructions. Pure mov output requires additional control-flow replacement and runtime entry conventions.

### 4.3 Path C: MachineInstr Pass plus Custom AsmPrinter

- **Approach**: Run a pass over X86 MachineInstr, replace arithmetic/comparison/branch instructions with mov-only pseudo instructions or custom MI sequences, then extend or replace AsmPrinter so those MI sequences print only mov assembly.
- **Pros**: Avoids a full new target, reuses X86 instruction selection and much of the backend, and can produce strictly mov-only assembly.
- **Cons**: Requires deep X86 backend work and careful compatibility with the CRT and data-table layout.

### 4.4 Path D: Standalone Mov Code Generator plus Clang Driver

- **Approach**: Use Clang only as the frontend, producing LLVM IR or bitcode. A separate executable or library reads the IR, walks basic blocks and operations, calls C++ emitters modeled after the original `alu_*`/`jmp_*` helpers, writes `.s`, and links with the CRT through gas and ld.
- **Pros**: Closest to the structure of `movfuscator.c`; straightforward to reason about; easier to align with the original CRT, data tables, and `post/` scripts.
- **Cons**: The project must maintain its own IR-to-block/operation mapping, stack model, and calling convention instead of reusing LLVM code generation directly.

---

## 5. Recommended Route and Phases

- **Phase 1: MVP**
  - Use **Path B or Path D**:
    - B: an initial IR pass can turn simple operations and branches into calls to `@__mov_*`, backed by a small mov-only runtime. Current AArch64MovLite already eliminates arithmetic/comparison helper calls first, while keeping runtime helpers as compatibility and fallback scaffolding.
    - D: write an "IR to mov-only asm" generator that directly calls original-style `alu_*`/`jmp_*` logic, possibly by extracting key routines from `movfuscator.c` into callable C++ or script interfaces, and links the generated `.s` with the existing CRT and data tables.
  - Goal: produce a runnable executable for C programs using integer add/sub, comparisons, conditional branches, and simple function calls, with output limited to mov or mov plus one agreed jump.

- **Phase 2**
  - Align with movfuscator's **CRT, data tables, and soft-register layout**. The generated `.s` should link with `movfuscator/crt0.o`, `crtf.o`, `crtd.o`, and the data segment produced by `data_setup`. It should also support `post/` scripts such as xor and shuffle.

- **Phase 3**
  - Choose based on project needs:
    - introduce **Path C** (MI pass plus custom AsmPrinter) to produce only mov inside the LLVM pipeline, or
    - extend **Path D** to support floating point, more C features, 64-bit targets, and similar work.

---

## 6. Compatibility and Reuse of Original Components

| Component | Recommendation |
|-----------|----------------|
| **crt0/crtf/crtd** | Prefer reusing the original runtime. If LLVM-generated code follows the same entry, stack, soft-register, and fault conventions, it can link directly. |
| **Data tables** | Match the symbols and layout produced by movfuscator's `data_setup()` so `alu_*` logic can be shared. |
| **softfloat** | The original implementation is mov-only. Reuse its object files or later rewrite it in LLVM IR and feed it through the mov backend. |
| **post/** | Keep output assembly format and symbols, such as `REQ` and soft-register names, compatible with the original scripts. |
| **validation/** | Use it for regression tests: compile the same C sources with LLVM-mov and compare execution with the original movcc output. |

---

## 7. Summary

- **Goal**: implement LLVM-based mov-style obfuscation with the active ARM/AArch64MovLite path first, while keeping the original x86 M/o/Vfuscator behavior, CRT, data tables, and post scripts as compatibility references.
- **Recommended start**: Path B (IR replacement plus runtime) or Path D (standalone mov code generator plus Clang), implementing integers and control flow first, then aligning runtime and data layout.
- **Later work**: Add MachineInstr-level lowering plus a custom AsmPrinter (Path C), or a new target (Path A), to integrate more deeply with LLVM and more strictly guarantee mov/data-transfer-style output.

The current `movfuscator/` directory remains as reference implementation and test source. The active LLVM prototype lives under `src/`, and the vendored LLVM target patch applies to `llvm-project-21.1.8/llvm`.

---

## 8. Migration to ARM Platforms: ARM32 and ARM64

### 8.1 Goals and Constraints

Move the "data transfer only plus table lookup" obfuscation model to **ARM**, supporting both **AArch32 (ARM32)** and **AArch64 (ARM64)**:

- **Instruction-set equivalence**: ARM does not use x86 `mov`. Define "**data transfer only**" as **MOV** for register/register and immediate loads plus **LDR**/**STR** and byte/halfword variants such as LDRB/STRB and LDRH/STRH. Arithmetic, comparison, and general branches are not used for user semantics; arithmetic and comparisons are still implemented through **lookup tables in memory**, as in the x86 version.
- **Control flow**: ARM needs a **single dispatch point** equivalent to the x86 fault mechanism. Other control-flow actions store the target address and trigger an exception or dispatch transition.

### 8.2 ARM Equivalent of "Mov-Only"

| Purpose | Original x86 | ARM32 / ARM64 equivalent |
|---------|---------------|--------------------------|
| Immediate to register | `mov reg, #imm` | `MOV reg, #imm` or PC-relative LDR |
| Memory to register | `mov reg, [addr]` | `LDR reg, [addr]` or `LDR reg, =symbol` |
| Register to memory | `mov [addr], reg` | `STR reg, [addr]` |
| Register to register | `mov dst, src` | `MOV dst, src`; on AArch64 this is often an alias such as ORR/ADD, so the accepted encoding policy must be constrained to data-transfer semantics |
| Byte/halfword | movb / movw | LDRB/STRB, LDRH/STRH |

- **ARM32**: ARM and Thumb MOV/LDR/STR variants can be used. Addressing differs from x86, but base-plus-offset/index LDR/STR is enough for table lookup and soft-register access.
- **ARM64**: MOV is often encoded as `ORR Xd, XZR, Xm` or as immediate materialization. To preserve a "data transfer only" interpretation, allow only LDR/STR/LDRB/STRB/LDRH/STRH plus MOV forms that do not express computation, such as register copy and immediate load. ADD/SUB/ORR used as arithmetic remain forbidden; computation goes through tables.

With this definition, the **data and algorithm layers** - soft registers, tables, execution on/off, and target storage - can be shared with the x86 design. Only code generation and CRT split by target architecture.

### 8.3 Control Flow: Replacing Faults on ARM

On x86, instructions such as `movw %ax, %cs` intentionally fault, and a signal handler returns to a master loop that jumps based on `target`. ARM can use one of the following approaches:

| Option | Approach | ARM32 | ARM64 | Notes |
|--------|----------|-------|-------|-------|
| **A. Undefined instruction (UDF)** | Place `UDF #0`, or a fixed immediate, at the end of a logical block. User mode raises Undefined Instruction/SIGILL. A handler reads `target`, restores soft registers, and jumps to `target`. | Supported | Supported | Closest to the x86 fault plus signal model and does not introduce additional user ISA semantics. |
| **B. Single indirect branch (BR/BLX)** | Allow exactly one branch instruction, such as `BR Xt` or `BLX Rt`, only for dispatch from the global `target`; all other control flow still stores the target and toggles execution state. | Supported | Supported | Simpler to implement, but relaxes pure data transfer to "data transfer plus one BR", similar to `--no-mov-loop`. |
| **C. SVC / software interrupt** | Enter the kernel with `SVC #imm` and return to a selected address. This requires kernel support or privileged/embedded assumptions. | Possible but heavy | Possible but heavy | Not recommended for a general user-mode migration. |

**Recommendation**: default to **Option A, UDF plus signal handler**, matching the x86 behavior. Option B can be provided as a fast/debug mode similar to `--no-mov-loop`.

### 8.4 ARM32 and ARM64 Differences under One Abstraction

- **Word size and soft registers**
  - ARM32: 32-bit. Soft registers R0-RN, F0-FN, and similar groups can use 4-byte cells like the x86 version.
  - ARM64: can use either 32-bit Wn or 64-bit Xn soft registers. For compatibility with existing tables, start with a **32-bit ABI**: soft registers and table entries stay 32-bit, and ARM64 emits 32-bit LDR/STR/MOV where possible.

- **CRT and ABI**
  - Each architecture gets its own CRT, such as `crt0_arm32.c` / `crt0_arm64.c` or assembly equivalents. The CRT handles stack setup, signal registration for UDF to handler, `_start`, and `main` invocation. The handler reads `target`, restores `jmp_r0`, `jmp_f0`, and related state, then dispatches.
  - The data segment, including tables, soft registers, `on`, `target`, and selector symbols, should remain **architecture-independent** where possible. It can reuse the same `data_setup` layout or generate an equivalent ARM layout.

- **External calls**
  - As on x86, either allow one `BR` to libc in a mode similar to `--no-mov-extern`, or route through UDF and let the handler branch/branch-link based on `external`. This keeps non-mov operations minimized at the boundary.

### 8.5 LLVM-Side Strategy

- **Shared IR and algorithms**: the same mov-only IR pass or standalone generator can dispatch by target triple:
  - `Triple.isX86()` -> existing x86 mov sequences and x86 fault model.
  - `Triple.isARM()` / `Triple.isAArch64()` -> ARM MOV/LDR/STR sequences plus a block-ending **UDF**, or optional single-BR dispatch.

- **Code generation**:
  - With **Path D**, implement separate ARM32 and ARM64 emitters, analogous to `movfuscator.c` and `emit2_nt`, that write ARM assembly. The logic of `alu_*` and `jmp_*` stays the same; only the emitted "mov" operations become LDR/STR/MOV.
  - With **Path B/C**, choose x86 or ARM mov-only runtime/inline sequences during lowering based on `Triple`, and normalize the fault mechanism to UDF or single-BR dispatch.

- **Build and testing**:
  - Provide separate or parameterized CRT/linker support for ARM, such as `movfuscator/crt0_arm.o` and `crtf_arm64.o`.
  - Compile and run the same `validation/` C sources on ARM32/ARM64, comparing with x86 or original movcc results.

### 8.6 ARM Migration Summary

- **Instruction equivalence**: ARM "mov-only" means **MOV + LDR + STR**, including byte/halfword variants. Arithmetic and comparisons use **lookup tables**, matching the x86 design.
- **Control flow**: use **UDF plus signal handler** to implement dispatch equivalent to the x86 fault model. Optionally allow one **BR** for non-mov dispatch mode.
- **ARM32/ARM64 compatibility**: dispatch a shared IR/algorithm layer by **Triple** into target-specific assembly emitters. Keep data tables and soft-register layout unified, initially as 32-bit. Only CRT and fault instruction details differ by architecture.
- This migrates the "data transfer only plus lookup table" capability to ARM32 and ARM64 without changing the core obfuscation idea and remains compatible with the LLVM implementation paths B/D/C.

### 8.7 ARM-Lite Instruction Set: Minimal Turing-Complete Subset

To address ARM test failures such as `prime`, define an **arm-lite** instruction set: a very small ARM subset that is Turing-complete and suitable for generated programs.

#### Design Principles

- Keep the instruction count as low as practical, roughly 6-8 forms.
- Provide enough power for Turing completeness: data transfer, memory access, and minimal control flow.
- Implement all arithmetic and comparisons through **memory lookup tables**, as in x86 movfuscator.
- Implement control flow through a **dispatch loop plus jump table**, allowing only a very small number of control instructions.

#### ARM32 arm-lite Instruction Set

| Instruction | Form | Purpose |
|-------------|------|---------|
| MOV | `MOV Rd, Rm` / `MOV Rd, #imm` | Register copy and immediate load |
| MOVW/MOVT | `MOVW Rd, #imm16` / `MOVT Rd, #imm16` | 32-bit immediate load |
| LDR | `LDR Rd, [Rn, #off]` / `LDR Rd, [Rn, Rm]` | Word load |
| STR | `STR Rd, [Rn, #off]` / `STR Rd, [Rn, Rm]` | Word store |
| LDRB | `LDRB Rd, [Rn, Rm]` | Byte load, required for tables |
| STRB | `STRB Rd, [Rn, Rm]` | Byte store |
| CMP | `CMP Rn, #0` | Compare, only zero-test inside the dispatch loop |
| B | `BNE label` | Conditional branch, only inside the dispatch loop |

#### ARM64 arm-lite Instruction Set

| Instruction | Form | Purpose |
|-------------|------|---------|
| MOV | `MOV Xd, Xm` / `MOV Xd, #imm` | Register copy and immediate load |
| MOVZ/MOVK | `MOVZ Xd, #imm16, LSL #N` | Segmented 64-bit immediate load |
| LDR | `LDR Xd, [Xn, #off]` / `LDR Xd, [Xn, Xm]` | Memory load |
| STR | `STR Xd, [Xn, #off]` / `STR Xd, [Xn, Xm]` | Memory store |
| LDRB | `LDRB Wd, [Xn, Xm]` | Byte load |
| STRB | `STRB Wd, [Xn, Xm]` | Byte store |
| CMP | `CMP Xn, #0` | Compare, only zero-test inside the dispatch loop |
| B.NE | `B.NE label` | Conditional branch, only inside the dispatch loop |

#### Turing Completeness

- LDR/STR provide arbitrary memory read/write, so tables can implement all arithmetic and logic.
- MOV provides register-to-register data transfer.
- CMP+BNE provide minimal control flow, limited to the dispatch loop.
- User-level conditional branches select the next block ID through table lookup and do not require additional branch instructions.

#### Dispatch Loop Model

```text
dispatch_loop:  LDR state_id -> lookup jump table -> jump to block
block_0..N:     arm-lite instructions -> STR next_id -> B dispatch_loop
```

---

## 9. AArch64MovLite v1 Closed Loop

### 9.1 Target and Pipeline

v1 registers an isolated experimental target in the vendored LLVM tree:

- target name: `aarch64movlite`
- display name: `AArch64MovLite (little endian)`
- triple: `aarch64movlite-apple-macosx`

`llc --version` should list this target. The current implementation reuses the AArch64 backend's assembly emission. The hard v1 path emits `.s`, then passes it to the system clang/assembler/linker:

```bash
clang -O0 -S -emit-llvm -target arm64-apple-macosx case.c -o case.ll
opt -load-pass-plugin build/pass/MovOnlyPass.so \
  -passes=aarch64-movlite-prepare case.ll -S -o case_movlite.ll
llc -march=aarch64movlite -mtriple=aarch64movlite-apple-macosx \
  case_movlite.ll -o case_movlite.s
clang -target arm64-apple-macosx case_movlite.s build/runtime/libmov_runtime_stubs.a -o case_movlite
```

`llc -filetype=obj` is a staged goal, but v1 acceptance is based on `.s -> clang`.

### 9.2 target-prep Pass

The pass name is fixed as `aarch64-movlite-prepare`. `mov-only` remains as a compatibility alias.

v1 only commits to `-O0` LLVM IR. The current transform range is:

| IR | v1 lowering |
|----|-------------|
| i32 `add/sub/mul` | AArch64MovLite expands directly to IR arithmetic |
| i32 `sdiv/srem/udiv/urem` | AArch64MovLite expands directly to IR arithmetic with a zero-divisor guard |
| signed/unsigned integer `icmp` | AArch64MovLite expands directly to IR `icmp` |
| pointer `eq/ne` | AArch64MovLite expands directly to IR `icmp` |
| ordinary integral pointer `ult/ule/ugt/uge` | AArch64MovLite emits `ptrtoint` to intptr, then unsigned integer `icmp` |
| scalar `float`/`double` arithmetic | engineering v2 bitcasts operands to integer bit patterns, temporarily lowers through committed SoftFloat primitives such as `float32_add`/`float64_add`, strictly inlines imported SoftFloat bitcode before `llc`, and expands `fneg` as a sign-bit xor |
| scalar FP casts/comparisons | engineering v2 lowers through SoftFloat primitives such as `float32_to_int32_round_to_zero`, `float32_to_float64`, `float32_eq/lt/le`, then eliminates those function calls through strict inlining; external ABI materialization remains native |
| `br` | AArch64MovLite inline-asm block-id dispatch |
| `switch` | AArch64MovLite inline-asm block-id dispatch |

`br`/`switch` lowering uses a per-function block table and block IDs. On Mach-O, if CFG edges are fully deleted, `blockaddress` can degrade to `.quad 1`. Therefore the pass preserves IR CFG edges to stabilize label generation. The runner removes the native fallback branch immediately following the dispatch call in the generated assembly and checks that the block table contains no unresolved `.quad 1`.

### 9.3 Runtime ABI

`src/runtime/mov_state.c` provides standalone dispatch state. `src/runtime/mov_stubs.c` keeps compatibility/fallback helper ABI:

- arithmetic: `__mov_add/__mov_sub/__mov_mul/__mov_udiv/__mov_urem/__mov_sdiv/__mov_srem`
- comparisons: `__mov_icmp_eq/ne/ugt/uge/ult/ule/sgt/sge/slt/sle`
- pointer equality: `__mov_icmp_ptr_eq/__mov_icmp_ptr_ne`
- dispatch state: `__dispatch_target`, provided by `mov_state.c` so the AArch64MovLite main path does not pull in the helper object

Apple Silicon arm64 uses strong symbols from `src/runtime/arm64_lite_runtime.S`:

- `__arm_lite_dispatch_return`
- `__arm_lite_cond_dispatch`
- `__arm_lite_switch_dispatch`

The C fallback is only for non-aarch64 or explicit fallback builds. This avoids Mach-O static archives resolving the weak C dispatch implementation first and breaking the call frame.

### 9.4 Support and Limits

Hard v1 target:

- Native execution on Apple Silicon macOS arm64.
- A basic ANSI C subset, focused on 32-bit signed/unsigned int, conditionals, loops, switch, normal functions, recursion, local/global variables, char/int arrays, pointer dereference, pointer arithmetic, unsigned ordered comparisons over ordinary integral pointers, string literals, malloc/free, printf/puts/putchar/getchar.
- External libc calls use the native ARM ABI; libc itself is not required to be ARM-Lite.
- Function ABI scaffolding, stack frames, call/return, symbol materialization, runtime helpers, and dispatch stubs are v1 exemption areas.

v1 explicitly rejects these in the pass:

- LLVM SIMD vectors
- floating-point widths other than scalar `float`/`double`
- atomics
- inline asm
- signed or non-integral pointer ordered comparisons
- scenarios that need full struct/union/bitfield ABI semantics

Engineering v2 permits ordinary indirect calls as ABI scaffolding. Direct SoftFloat API references and function-pointer benchmarks such as `timesoftfloat` are outside strict-inline scope. It also supports C aggregate structs containing scalar floats, such as the `ray`/`ray3`/`3d` validation `vector` structs; this does not imply SIMD vector support.

### 9.5 Execution Comparison

Execution comparison is the hard acceptance rule. Each case uses two paths:

- reference: `clang -O0 case.c -o case_ref`
- MovLite: `clang -O0 -S -emit-llvm -> opt -passes=aarch64-movlite-prepare -> llc -march=aarch64movlite -> clang -target arm64-apple-macosx`

The runner uses the same argv/stdin fixture and strictly compares:

- stdout exact match
- process exit code exact match

stderr is not a hard v1 acceptance condition unless a case declares it.

Current command:

```bash
LLVM_BIN=$PWD/build-llvm/bin python3 tests/run_basic_c_tests.py -o artifacts/basic_c
MOVFUSCATOR=$PWD/movfuscator TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py hello prime arithmetic
```
