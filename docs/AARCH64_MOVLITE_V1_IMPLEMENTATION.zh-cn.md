# AArch64MovLite v1 实现汇总

English version: [AARCH64_MOVLITE_V1_IMPLEMENTATION.md](AARCH64_MOVLITE_V1_IMPLEMENTATION.md)

本文汇总当前 ARM64 mov-style 混淆闭环的实现状态。目标不是声明已经实现了严格的 pure-mov 后端，而是记录 v1 已经跑通的工程链路、关键取舍、验证方式和后续边界。

## 1. 目标

AArch64MovLite v1 的目标是在 Apple Silicon macOS 上跑通第一阶段闭环：

```text
C source
  -> clang -O0 -S -emit-llvm
  -> opt -passes=aarch64-movlite-prepare
  -> llc -march=aarch64movlite -mtriple=aarch64movlite-apple-macosx
  -> clang -target arm64-apple-macosx link runtime
  -> native arm64 executable
  -> compare with reference executable
```

v1 的核心验收不是“看起来能编译”，而是每个 case 都走双轨执行比对：

- reference：`clang -O0 case.c -o case_ref`
- MovLite：`clang -> opt target-prep -> llc AArch64MovLite -> clang link`
- 使用相同 argv、stdin fixture、运行环境
- stdout 必须完全一致
- process exit code 必须完全一致
- stderr 暂不作为硬验收，除非 case 明确声明

## 2. 当前架构

当前实现分为四层：

```text
Clang frontend
  生成 -O0 LLVM IR

MovOnlyPass / aarch64-movlite-prepare
  把用户语义中的 i32 算术/比较直接展开
  将 engineering v2 scalar floating point 通过 strict-inline SoftFloat bitcode lowering
  把 br/switch 降到 inline asm block-id dispatch

AArch64MovLite LLVM target
  复用 AArch64 backend 输出 arm64 汇编，使 llc 能识别独立 target/triple

runtime / libc boundary
  保留 __mov_* 兼容 helper 与 dispatch state；libc、ABI、栈帧、call/return 属于 v1 豁免范围
```

ARM 语境下的 “mov” 指 ARM-Lite / data-transfer-style 约束，不是字面 x86 `mov`。v1 允许 runtime、libc 边界、函数 ABI scaffolding、栈帧、call/return、符号取址使用原生 AArch64 指令。
当前只承诺 `-O0` IR；`-O2`/`-O3` 即使偶尔能编译，也不作为混淆正确性或语义正确性的验收路径。

### 2.1 语义 v1 substrate

新增 `src/runtime/movlite_semantics.{h,c}` 作为 strict core 语义模型和后续 lowering 的公共契约。它不声称当前 LLVM pass 已经完整生成 strict core，而是先把容易漂移的语义边界固定下来：

- **值 ABI**：`BoolOff = 0/8`，`ByteOff = raw_byte * 8`，`i32 = {b0,b1,b2,b3}` byte-vector；strict core 不在运行时用 shift/multiply/add 计算 `ByteOff`。
- **值相等**：`EQ_VALUE` 先把 byte 值映射到 `canonical_byte_cells[ByteOff]`，再用 `ALIAS_EQ_ADDR`；因此 `x=5,y=5` 为 true，即使二者变量 cell 地址不同。
- **inactive safety**：`GATED_LOAD`、`GATED_STORE`、`GATED_TABLE_LOOKUP` 的语义要求 inactive path 只访问 dummy readable/write cells，nested lookup 的每层 table pointer 和 index 都必须 safe。
- **vPC 双缓冲**：每轮 sweep 开始 `vpc_next = vpc_cur`，所有 block 只读 `vpc_cur`，`UPDATE_VPC*` 只写 `vpc_next`，sweep 末尾 commit。
- **状态策略**：v1 只对 vPC 双缓冲；普通 scalar / restricted virtual memory cell 立即写。Phi 通过 predecessor-edge active gated writes 表达。
- **受限 virtual memory**：v1 地址语义是 `object_id + ByteOff`，只覆盖 compiler-created locals/globals/simple arrays；任意 native pointer dereference 仍不属于 strict v1。
- **外部调用**：strict v1 不支持普通 call；engineering stub 使用 `request_valid/request_done/return_block` single-shot handshake，避免同一个 source-level call 被多轮 sweep 重复执行。

这些语义有独立单元测试覆盖；当前 pass 已先把 AArch64MovLite 算术/比较 helper call 消掉，后续任务应继续把直接展开的 native IR 替换为该 substrate 所描述的 mov-like IR。

### 2.2 strict core verifier

新增 `tests/movlite_asm_verifier.py` 作为反汇编/汇编文本白名单检查器。检查范围由 `__movlite_core_begin` / `__movlite_core_end` 标记；没有 marker 的旧式产物只走 legacy runner 检查，避免把 runtime/ABI scaffold 误判为 pure core。

strict whitelist 当前只接受保守 forms：

```text
MOVZ/MOVK
MOV register copy 或接受的 alias policy
LDR/STR [xBase]
LDR/STR [xBase, xOffset]，不带 extend/shift
```

拒绝项包括 `ADD/SUB/LSL/CMP/CSEL/B.cond/CBZ/TBZ/LDP/STP`、SP-relative spill、pre/post-index、literal load，以及 scaled/extended addressing。Engineering mode 只允许 `ADRP` 后紧跟同一寄存器的 `ADD ... @PAGEOFF` 作为地址 materialization；其它 `ADD` 仍失败。

## 3. LLVM target 注册

新增 experimental target：

- target name：`aarch64movlite`
- display name：`AArch64MovLite (little endian)`
- triple：`aarch64movlite-apple-macosx`

涉及文件：

| 文件 | 作用 |
|------|------|
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/TargetInfo/AArch64TargetInfo.h` | 声明 `getTheAArch64MovLiteTarget()` |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/TargetInfo/AArch64TargetInfo.cpp` | 注册 `aarch64movlite` target |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/AArch64TargetMachine.cpp` | 绑定 `AArch64leTargetMachine` |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/MCTargetDesc/AArch64MCTargetDesc.cpp` | 注册 MC 层组件 |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/AArch64AsmPrinter.cpp` | 注册 asm printer |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/AsmParser/AArch64AsmParser.cpp` | 注册 asm parser |
| `llvm-project-21.1.8/llvm/lib/Target/AArch64/Disassembler/AArch64Disassembler.cpp` | 注册 disassembler/symbolizer |
| `llvm-project-21.1.8/llvm/lib/TargetParser/Triple.cpp` | 让 `aarch64movlite` 解析为 AArch64 arch |

验收：

```bash
build-llvm/bin/llc --version | grep aarch64movlite
```

期望能看到：

```text
aarch64movlite - AArch64MovLite (little endian)
```

## 4. target-prep pass

pass 名称：

- 主名称：`aarch64-movlite-prepare`
- 兼容 alias：`mov-only`

实现位置：

- `src/pass/MovOnlyPass.cpp`
- `src/pass/ArmLiteISA.h`

### 4.1 算术 lowering

只承诺 `-O0` IR，当前覆盖 i32：

| IR | AArch64MovLite lowering |
|----|-------------------------|
| `add` | direct IR `add` |
| `sub` | direct IR `sub` |
| `mul` | direct IR `mul` |
| `udiv` | direct IR `udiv` with zero-divisor guard |
| `urem` | direct IR `urem` with zero-divisor guard |
| `sdiv` | direct IR `sdiv` with zero-divisor guard |
| `srem` | direct IR `srem` with zero-divisor guard |

除法/取模保持旧 helper 语义：divisor 为 0 时返回 0。pass 用 `select(divisor == 0, 1, divisor)` 生成 safe divisor，再用结果 `select` 避免最终 binary 需要链接 `__mov_udiv/__mov_sdiv` 等 helper。

### 4.2 比较 lowering

整数比较：

| IR predicate | AArch64MovLite lowering |
|--------------|-------------------------|
| `eq/ne` | direct IR `icmp` |
| unsigned compare | direct IR `icmp` |
| signed compare | direct IR `icmp` |

指针比较：

- pointer `eq` -> direct IR `icmp eq`
- pointer `ne` -> direct IR `icmp ne`
- 普通 integral pointer 的 `ult/ule/ugt/uge` -> `ptrtoint` 到 intptr 后执行 unsigned integer `icmp`
- mixed pointer/integer compare 明确不支持

Engineering v2 scalar floating point：

| IR | AArch64MovLite v2 lowering |
|----|----------------------------|
| `fadd/fsub/fmul/fdiv` over `float`/`double` | bitcast 为整数 bit-pattern，临时调用 `float32_add`/`float64_add` 等 SoftFloat primitive，并在输出前内联导入的 SoftFloat bitcode |
| `fneg` over `float`/`double` | 在 IR 中展开为 IEEE bit-pattern 的符号位 xor |
| `fcmp oeq/une/olt/ole/ogt/oge` | 临时使用 SoftFloat `eq`/`lt`/`le` primitive，并在 IR 中组合谓词；strict inline 会消除 primitive 调用 |
| `sitofp/uitofp/fptosi/fptoui/fpext/fptrunc` | 通过 `int32_to_float32`、`float32_to_int32_round_to_zero`、`float32_to_float64`、`float64_to_float32` 等 SoftFloat conversion primitive 降低后内联 |
| `llvm.fmuladd.*` | 降为 SoftFloat primitive-backed multiply 加 primitive-backed add，然后内联两个 primitive body |

v2 runtime 在 `src/runtime/softfloat/` 提交 SoftFloat-derived 源码。CMake 会构建 `build/pass/softfloat_movlite.bc`，`MovOnlyPass` 在需要 scalar FP lowering 的模块中链接该 bitcode、强制内联导入函数，并在写出 prepared IR 前删除导入函数体。可用 `MOVLITE_SOFTFLOAT_BC` 覆盖 bitcode 路径。`movlite_soft_*` wrapper 符号仍作为 runtime ABI/单测入口保留，但 `MovOnlyPass` 不再生成对它们的调用；validation runner 会拒绝 prepared AArch64MovLite IR 中残留的 `movlite_soft_*` 或 SoftFloat 函数调用/声明，并拒绝最终 binary 中的 SoftFloat 函数符号。runtime/helper/libc/ABI 代码仍属于工程 scaffolding，不要求满足 strict ARM-Lite whitelist。直接调用 `float64_*` 时，pass 会在 SoftFloat ABI 边界交换两个 32-bit word，因为 SoftFloat 的 `{high, low}` aggregate ABI 顺序与 IEEE `double` bit 顺序不同。用户程序直接调用或取址 SoftFloat API（例如 `timesoftfloat`）不属于 strict-inline 范围。

### 4.3 控制流 lowering

ARM-Lite 控制流使用 per-function block table 与 block id：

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

`br` 与 `switch` 不再转为 `__arm_lite_*dispatch` runtime helper call，而是在 pass 生成的 IR 中展开为 AArch64 inline asm。PHI 会先通过 `DemotePHIToStack` 降到 stack slot，避免 CFG 改写后破坏 SSA。

### 4.4 Mach-O blockaddress 处理

Mach-O 上如果 pass 完全删除原 CFG edge，`blockaddress` 可能被 llc 降成无效的 `.quad 1`。v1 的处理方式是：

1. pass 在 IR 中保留原始 `br`/`switch` terminator，稳定保留 CFG edge 和 block label；
2. pass 在 terminator 前插入 side-effect inline asm，不把该 call 标记为 `noreturn`，也不删除原始 terminator；
3. runner 检查 `.s` 中不得出现 `bl ___arm_lite_*dispatch` 或 unresolved `.quad 1`。

因此 `.s` 中可能仍能看到保留 CFG edge 带来的 native fallback terminator，但用户控制流实际先执行 inline asm `br`。这是 v1 的工程折中。后续更干净的方向是让 block table label 生成不依赖原 CFG edge，或者在 backend/MC 层更直接地控制 label emission。

### 4.5 明确不支持

pass 会对以下 IR 明确报错：

- LLVM SIMD vector
- scalar `float`/`double` 以外的 FP 宽度
- atomic
- inline asm
- signed 或 non-integral pointer ordered compare
- 需要完整 struct/union/bitfield ABI 语义的场景

Engineering v2 允许普通 indirect call 作为 ABI scaffolding。直接 SoftFloat API 引用和 `timesoftfloat` 这类函数指针 benchmark 不属于 strict-inline 支持范围。包含 scalar float 字段的 C aggregate struct 会按普通 ABI scaffolding 处理；这不同于 LLVM SIMD vector 支持。

## 5. runtime ABI

实现位置：

- `src/runtime/mov_stubs.c`
- `src/runtime/mov_state.c`
- `src/runtime/arm64_lite_runtime.S`
- `src/runtime/CMakeLists.txt`

### 5.1 helper ABI

`mov_state.c` 单独提供 `__dispatch_target`，避免 AArch64MovLite 最终 binary 因 dispatch state 依赖而把 helper object 一起拉入。

`mov_stubs.c` 仍保留兼容/fallback helper：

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

这些 helper 目前是 C 实现，属于 v1 runtime scaffolding，不要求自身 ARM-Lite 化。AArch64MovLite 主路径不再调用它们；runner 会检查最终 binary 不含 `__mov_*` helper 符号。

### 5.2 arm64 dispatch

当前 AArch64MovLite v1 生成的用户控制流不再调用 `__arm_lite_*dispatch`。pass 直接在 IR 中插入 AArch64 inline asm，展开原 `arm64_lite_runtime.S` 中的核心逻辑：

- 通过 Mach-O asm 符号 `___dispatch_target` 访问 C 全局 `__dispatch_target`；
- 写入或读取 block id；
- 从 per-function block table 读取目标 basic block；
- 使用 `br` 跳转到目标地址。

`arm64_lite_runtime.S` 仍保留以下强符号，作为 fallback/backcompat scaffolding：

```text
__arm_lite_dispatch_return
__arm_lite_cond_dispatch
__arm_lite_switch_dispatch
```

注意 Mach-O 下 C 符号需要三个下划线形式的汇编 label，例如 C 里的 `__dispatch_target` 对应 asm 中的 `___dispatch_target`。

此前遇到的问题是 static archive 优先抽取了 `mov_stubs.c.o` 里的 weak C fallback，导致 dispatch 以普通函数调用方式跳进基本块，破坏调用帧并触发 abort。当前修复：

- aarch64 构建默认不编译 C fallback dispatch；
- arm64 dispatch 强符号保留给 fallback/backcompat；
- 非-aarch64 或显式 `MOV_RUNTIME_FORCE_C_FALLBACK` 时才启用 C fallback。

## 6. 测试与执行比对

### 6.1 basic C suite

位置：

- `tests/cases/basic_c/control_switch_recursion.c`
- `tests/cases/basic_c/int_arith.c`
- `tests/cases/basic_c/memory_io_heap.c`
- `tests/cases/basic_c/memory_io_heap.stdin`
- `tests/cases/basic_c/pointer_order.c`
- `tests/cases/basic_c/scalar_fp.c`

覆盖点：

- signed/unsigned int
- `sdiv/srem/udiv/urem`
- if/for/while
- break/continue
- switch
- 普通函数
- 递归
- 局部/全局变量
- char/int 数组
- 指针解引用
- 指针加减
- 普通 integral pointer 的 unsigned ordered compare
- 字符串字面量
- malloc/free
- printf/getchar
- scalar `float`/`double` 算术、比较、cast，以及 strict-inline SoftFloat v2 符号检查

runner：

- `tests/run_basic_c_tests.py`

命令：

```bash
LLVM_BIN=$PWD/build-llvm/bin python3 tests/run_basic_c_tests.py -o artifacts/basic_c
```

LLVM 与 runtime build 产物齐全时的预期结果：

```text
PASS control_switch_recursion
PASS int_arith
PASS memory_io_heap
PASS pointer_order
PASS scalar_fp

all passed: 5 cases
```

### 6.2 movfuscator validation runner

runner：

- `tests/run_movfuscator_tests.py`

arm64 目标下该 runner 会走：

```text
clang -O0 -S -emit-llvm
opt -passes=aarch64-movlite-prepare
llc -march=aarch64movlite -mtriple=aarch64movlite-apple-macosx
clang -target arm64-apple-macosx link runtime
```

对 deterministic 用例比较 stdout 与 exit code。默认使用内置 ARM64 validation 子集；只有在需要主动对比外部 validation 树时才设置 `MOVFUSCATOR=/path/to/movfuscator`。

ARM64 默认 validation 集：

```text
hello, prime, arithmetic, crc32, hanoi, sudoku, nqueens, knight, e, pi, s2, mersenne, md5
```

Scalar FP v2 validation 集：

```text
float, float_reg_spill, mandelbrot, sin, ray, ray3, 3d, timesoftfloat, gen_alu_test
```

`timesoftfloat` 会直接取址 SoftFloat 函数，因此作为 strict-inline 预期排除项处理。`ray3` 同时比较 stdout 与 `image.ppm`；`3d` 是无限交互式 ncurses 程序，因此使用限时启动 smoke；`gen_alu_test` 会先生成 C，再运行第二阶段 ALU C 测试。

命令：

```bash
TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py

TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py --all-arm64 -o artifacts/movfuscator_validation
```

### 6.3 pytest

当前 pytest 覆盖 runner 默认列表、符号检查、strict assembly verifier 行为、MovLite runtime 语义、SoftFloat wrapper bit-pattern 保留，以及部分集成用例。轻量 collect-only 不需要 build 产物：

```bash
python3 -m pytest --collect-only -q tests/
```

当前收集结果：

```text
22 tests collected
```

完整 pytest 执行仍需要完整 build 产物与可运行目标环境：

```bash
python3 -m pytest tests/ -v
```

当前测试框架不依赖 Unicorn Engine。

## 7. 构建命令

完整构建：

```bash
cmake -S llvm-project-21.1.8/llvm -B build-llvm -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_PROJECTS=clang
ninja -C build-llvm clang opt llc

cmake -S src -B build -G Ninja -DLLVM_DIR=$PWD/build-llvm/lib/cmake/llvm
ninja -C build
```

产物：

```text
build-llvm/bin/clang
build-llvm/bin/opt
build-llvm/bin/llc
build/pass/MovOnlyPass.so
build/runtime/libmov_runtime_stubs.a
```

## 8. 生成产物示例

basic C suite 产物：

```text
artifacts/basic_c/int_arith/int_arith_ref
artifacts/basic_c/int_arith/int_arith_movlite
artifacts/basic_c/pointer_order/pointer_order_ref
artifacts/basic_c/pointer_order/pointer_order_movlite
artifacts/basic_c/scalar_fp/scalar_fp_ref
artifacts/basic_c/scalar_fp/scalar_fp_movlite
```

movfuscator validation 产物：

```text
artifacts/movfuscator_validation/hello/hello_ref
artifacts/movfuscator_validation/hello/hello_mov
artifacts/movfuscator_validation/prime/prime_ref
artifacts/movfuscator_validation/prime/prime_mov
artifacts/movfuscator_validation/ray3/image.ppm
artifacts/movfuscator_validation/ray3/image_mov.ppm
artifacts/movfuscator_validation/gen_alu_test/generated_alu/generated_alu.c
```

同目录通常还保留：

```text
*.ll
*_movlite.ll / *_mov.ll
*_movlite.s / *_mov.s
可用二进制
out_ref.txt / out_mov.txt
```

## 9. 当前边界

已经完成：

- `aarch64movlite` target 可被 `llc` 识别；
- `aarch64-movlite-prepare` pass 可完成基础 C 子集 lowering；
- AArch64 用户控制流位置已从 `__arm_lite_*dispatch` runtime call 改为 inline asm 展开；
- AArch64 算术/比较位置已从 `__mov_*` helper call 改为 direct IR 展开；
- `.s -> clang link -> native arm64 executable` 路径跑通；
- basic C suite 全部通过双轨执行比对；
- ARM64 默认 validation 集全部通过双轨执行比对：`hello`、`prime`、`arithmetic`、`crc32`、`hanoi`、`sudoku`、`nqueens`、`knight`、`e`、`pi`、`s2`、`mersenne`、`md5`；
- 内置 validation 子集覆盖 scalar FP v2 strict-inline 验证：`float`、`float_reg_spill`、`mandelbrot`、`sin`、`ray`、`ray3`、`3d` 与两阶段 `gen_alu_test`；`timesoftfloat` 因直接取址 SoftFloat 函数而作为预期排除项；
- runner 会检查残留 dispatch helper call、unresolved block table entry、最终 binary 中的 `__mov_*` helper 符号与 SoftFloat 函数符号。

仍未完成或属于后续阶段：

- runtime/helper 自身不是 ARM-Lite/pure-mov；
- v1 仍不是严格 pure-mov 后端；runtime/helper/libc/ABI scaffolding 仍是豁免范围；
- AArch64MovLite target 当前复用 AArch64 backend，没有自定义 SelectionDAG/GlobalISel lowering；
- `llc -filetype=obj` 只是阶段性尝试，不是 v1 硬路径；
- `-O0` 是唯一承诺路径；`-O2`/`-O3` 不作为混淆或语义正确性验收；
- 不支持 SIMD vector、atomic、inline asm、复杂 ABI 场景；
- ARM32 仅保留设计兼容，未作为 v1 硬验收。

## 10. 后续建议

优先级建议：

1. 设计 block table label emission，避免依赖保留 IR CFG edge。
2. 将当前 direct IR 算术/比较逐步替换为 ARM-Lite 查表/数据传送实现。
3. 明确 instruction allowlist 的边界：用户语义、ABI scaffolding、runtime、libc 分别检查。
4. 扩展 basic C suite：多参数函数、更多 pointer case、嵌套 switch、数组边界、递归深度。
5. 评估 `llc -filetype=obj` 作为正式路径需要补齐的 MC/Mach-O 细节。
