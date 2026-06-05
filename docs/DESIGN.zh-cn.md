# 基于 LLVM 实现 M/o/Vfuscator 功能 — 设计说明

English version: [DESIGN.md](DESIGN.md)

## 1. 目标

借助 **LLVM** 实现 [M/o/Vfuscator](https://github.com/xoreaxeaxeax/movfuscator) 思路的 mov-style 混淆能力。当前工程主线已经转向 ARM：在 Apple Silicon macOS 上实现 **AArch64MovLite**，把 C 程序中的用户语义算术/比较直接展开，把控制流降到 ARM-Lite dispatch，再输出可原生运行的 arm64 Mach-O 可执行文件。

历史 x86 目标仍作为参考背景：原版 M/o/Vfuscator 证明了 “mov is Turing-complete”，本仓库中的 `movfuscator/` 子树继续作为参考实现和 validation case 来源。但在 ARM 语境中，“mov-only” 指受限数据传送模型（MOV/LDR/STR families + 当前 dispatch scaffolding），不是字面 x86 `mov`。

本仓库保留原版 `movfuscator/` 作为参考与测试用例来源；新增的 LLVM 实现与原有 LCC 实现可并存。

---

## 2. 原版 M/o/Vfuscator 要点回顾

### 2.1 架构

- **前端**：LCC（C89），语法/语义由 LCC 负责。
- **后端**：
  - `mov.md`：LCC lburg 语法，将 DAG 节点映射到 `# emit2` 等模板。
  - `movfuscator.c`：实际代码生成；所有“指令”最终由 `emit2_nt()` 根据节点类型生成**仅含 mov** 的汇编序列。
- **运行时**：`crt0.c` / `crtf.c` / `crtd.c` 提供启动、栈、数据表；`data_setup()` 在 `.data` 中生成查表（如 `or`/`and`/`xor`、`alu_add8l`、`alu_eq` 等），算术与比较通过 **mov + 查表** 实现。
- **控制流**：
  - 无传统 jmp：通过 `store_target`、`store_jmp_regs`、`execution_off` 将下一条“逻辑块”地址与软寄存器状态存好，然后依赖后续 **fault**（如 `movw %ax, %cs`）进入信号处理函数（如 `master_loop`），再根据 `target` 与 `on` 恢复执行。
  - 可选 `-Wf--no-mov-flow`：使用真实 `jmp`/`cmp`，便于调试，但不再“纯 mov”。

### 2.2 关键机制（便于在 LLVM 中复现）

| 机制         | 原版实现要点 |
|--------------|--------------|
| 软寄存器     | R0–R7 等整型、F0–F7 浮点、D0–D7 双精度，均为全局符号；用 eax/ecx/edx/ebx 做“搬运”。 |
| 算术/逻辑    | 例如 `alu_add`：把操作数 mov 到 `alu_x`/`alu_y`，调用 `alu_add32`（内部用 8bit 查表 `alu_add8l`/`alu_add8h` 等），结果 mov 到目标。 |
| 比较与分支   | `jmp_eqi` 等：用 `alu_eq` 等得到条件，再 `alu_bool`、`store_target`、`store_jmp_regs`、`execution_off`，后续由 fault 统一调度。 |
| 跳转         | `jmp_jumpv(addr)`：把 `addr` 写入 `branch_temp`，`store_target(..., on)`，保存软寄存器，`execution_off`。 |
| 外部调用     | `jmp_extern`：恢复 esp，把目标写进 `external`，通过 fault 到 `dispatch`，再 `jmp *external`（此处有一条非 mov 的 jmp）。 |

这些在 LLVM 侧都需要有对应设计：要么在 IR/MI 层用“伪操作 + 运行时表”表达，要么在自定义后端里直接生成与上述约定一致的 mov 序列。

---

## 3. 为何用 LLVM

- **前端**：使用 Clang，支持 C99/C11/C++，无需维护 LCC 补丁与 C89 限制。
- **中间表示**：统一的 LLVM IR，便于做多种优化和多种“mov-only” lowering 实验。
- **可维护性**：不依赖 LCC 的 lburg 与大量针对 gen.c/bind.c 的 patch，逻辑集中在少量 Pass 或自定义后端中。
- **可扩展性**：可先做“仅整数 + 简单控制流”的 MVP，再逐步加入浮点、外部调用、与原有 post/ 脚本的兼容。

---

## 4. 实现路径（方案对比）

### 4.1 方案 A：新 LLVM Target（如 `X86MovOnly`）

- **做法**：新建 Target，指令集仅包含一类“mov”指令（或若干种 mov 寻址形式）；所有算术/比较/分支在 SelectionDAG 或 GlobalISel 中 lower 成“mov + 访问固定全局符号（表 + 软寄存器）”。
- **优点**：与 LLVM 代码生成管线完全一致，可复用寄存器分配、栈帧等逻辑（若定义为软寄存器则分配为虚拟寄存器映射到 R0–RN）。
- **缺点**：工作量极大（TableGen、AsmPrinter、MCTargetDesc、SelectionDAG 等），且需要把原版大量“查表 + mov 序列”写成 TableGen 或 C++ 的 lowering 规则。

### 4.2 方案 B：IR 层替换 + 运行时库（推荐作为第一阶段）

- **做法**：
  - 在 LLVM IR 上做 Pass：将 `add`/`sub`/`icmp`/`br`/`call` 等替换为对**约定好的运行时函数**的调用（如 `@__mov_add(i32, i32) -> i32`、`@__mov_br(ptr block)` 等）。
  - 这些运行时函数由“手写汇编 + 与原版兼容的查表与软寄存器”实现（仅 mov），或由本项目的“mov 代码生成器”生成。
  - 最后用**现有 X86 后端**编译该 IR 时，仅编译这些运行时函数为 mov-only；对“用户代码”而言，看起来像是用“mov 抽象”写的程序。
- **更彻底做法**：不保留 `call`/`ret`，而是用“全局状态 + 间接跳转”模拟控制流（类似原版 `jmp_jumpv` + fault），这样整个程序可做到二进制中无 call/ret，只有 mov + 一条 fault 路径。这需要在 IR/后端约定好 ABI（返回地址、参数、软寄存器保存/恢复）。
- **优点**：实现快，可先验证“算术 + 简单分支”的正确性；运行时可与原版 movfuscator 的 `data_setup` 与 crt 对齐，便于复用 `post/`、`validation/`。
- **缺点**：若仍用普通 `call`/`ret` 调用运行时，二进制中会带 call/ret；要“纯 mov”需额外做控制流替换与运行时入口约定。

### 4.3 方案 C：MachineInstr 层 Pass + 自定义 AsmPrinter

- **做法**：在 X86 的 MachineInstr 上跑 Pass，把每条算术/比较/分支替换为一串“仅 mov”的伪指令或自定义 MI；再扩展/替换 AsmPrinter，使这些 MI 只输出 mov 汇编。
- **优点**：不新做完整 Target，复用 X86 的指令选择与大部分后端；输出严格“仅 mov”。
- **缺点**：需要深入 X86 后端、理解 MI 与 AsmPrinter 的扩展方式，以及如何与 crt/数据表布局兼容。

### 4.4 方案 D：独立“mov 代码生成器” + Clang 驱动

- **做法**：Clang 只做前端，生成 LLVM IR（或 bitcode）；单独的可执行程序或库读取 IR，按“基本块 + 操作”遍历，对每种操作调用类似原版 `alu_*`/`jmp_*` 的 C++ 发射器，直接写 `.s` 文件；再调用 gas + ld 与 crt 链接。
- **优点**：与 movfuscator.c 的架构最接近，逻辑清晰；易于和原版 `movfuscator/` 的 crt、data 表、post 脚本兼容。
- **缺点**：需要自己维护“IR → 块/操作”的映射和栈/调用约定，不直接复用 LLVM 的代码生成与优化。

---

## 5. 推荐路线与阶段

- **阶段 1（MVP）**
  - 采用 **方案 B 或 D**：
    - B：IR Pass 初期可把简单运算和分支变成对 `@__mov_*` 的调用，提供一个小型 mov-only 运行时库；当前 AArch64MovLite 已先把算术/比较 helper call 消掉，保留 runtime helper 作为兼容/fallback scaffold。
    - D：写一个“IR → mov-only asm”的生成器，直接调用原版风格的 `alu_*`/`jmp_*` 逻辑（可把 movfuscator.c 中关键函数抽成 C++ 或脚本可调用的接口），输出 .s，与现有 crt/数据表链接。
  - 目标：能对“整数加减、比较、条件分支、简单函数调用”的 C 程序，生成可运行且仅含 mov（或 mov + 约定的一条 jmp）的可执行文件。

- **阶段 2**
  - 与 movfuscator 的 **crt / data 表 / 软寄存器布局** 对齐，使生成的 .s 可与 `movfuscator/crt0.o`、`crtf.o`、`crtd.o` 以及 `data_setup` 的数据段一起链接；支持 `post/` 脚本（如 xor、shuffle）对输出的 .s 做后处理。

- **阶段 3**
  - 视需求选择：
    - 引入 **方案 C**（MI 层 + 自定义 AsmPrinter），在 LLVM 管线内做到“只输出 mov”；或
    - 扩展 **方案 D**，支持浮点（复用或重写 softfloat）、更多 C 特性、64 位等。

---

## 6. 与原版组件的兼容与复用

| 组件        | 建议 |
|-------------|------|
| **crt0/crtf/crtd** | 优先复用原版；若 LLVM 生成代码的入口、栈、软寄存器、fault 约定与之一致，可直接链接。 |
| **data 表** | 与 movfuscator 的 `data_setup()` 输出保持一致（符号名、布局），这样 `alu_*` 等逻辑可共用。 |
| **softfloat** | 原版为 mov-only 实现；可继续用其 .o，或后续用 LLVM IR 重写再经 mov 后端生成。 |
| **post/**   | 保持输出 asm 的格式与符号（如 `REQ`、软寄存器名）与原版兼容，以便现有 Python 脚本无缝处理。 |
| **validation/** | 用作回归：用 LLVM-mov 编译器编译同源 C，运行并与原 movcc 结果对比。 |

---

## 7. 小结

- **目标**：优先实现 LLVM-based mov-style obfuscation 的 ARM/AArch64MovLite 路径，同时把原版 x86 M/o/Vfuscator 的行为、CRT、数据表与 post 脚本作为兼容参考。
- **首选起步**：方案 B（IR 替换 + 运行时）或方案 D（独立 mov 代码生成器 + Clang），先实现整数与控制流，再对齐运行时与数据布局。
- **后续**：视需要引入 MachineInstr 层 + 自定义 AsmPrinter（方案 C）或新 Target（方案 A），以更好融入 LLVM 生态并更严格保证 mov/data-transfer-style 输出。

当前仓库中的 `movfuscator/` 目录作为参考实现与测试来源保留；LLVM active prototype 位于 `src/`，vendored LLVM target patch 位于 `llvm-project-21.1.8/llvm`。

---

## 8. 向 ARM 平台迁移（ARM32 / ARM64 兼容）

### 8.1 目标与约束

将“仅数据传送 + 查表”的混淆能力迁移到 **ARM**，并同时支持 **AArch32（ARM32）** 与 **AArch64（ARM64）**：

- **指令集等价定义**：在 ARM 上不使用 x86 的 `mov`，而是定义“**仅数据传送**”为：**MOV**（ reg↔reg）、**LDR** / **STR**（及 LDRB/STRB、LDRH/STRH 等按需）。不做任何算术/比较/分支指令，算术与比较仍通过**内存中的查表**完成（与 x86 版一致）。
- **控制流**：与 x86 的 fault 机制对应，在 ARM 上需要一种“**单点调度**”方式（见下），其余控制流均用“存目标地址 + 触发异常”实现。

### 8.2 “mov-only”在 ARM 上的等价指令集

| 用途           | x86 原版         | ARM32 / ARM64 等价 |
|----------------|------------------|-----------------------------------|
| 立即数→寄存器  | `mov reg, #imm`  | `MOV reg, #imm`（或 LDR pc-relative） |
| 内存→寄存器   | `mov reg, [addr]`| `LDR reg, [addr]` / `LDR reg, =symbol` |
| 寄存器→内存   | `mov [addr], reg`| `STR reg, [addr]` |
| 寄存器→寄存器 | `mov dst, src`   | `MOV dst, src`（AArch64 中 MOV 多为 ORR/ADD 别名，需限定为“可描述为数据传送”的编码） |
| 字节/半字      | movb / movw      | LDRB/STRB、LDRH/STRH |

- **ARM32**：可使用 ARM 与 Thumb 中的 MOV/LDR/STR 及变体；寻址方式与 x86 不同，但“基址 + 偏移/索引”的 LDR/STR 足以实现查表与软寄存器访问。
- **ARM64**：MOV 在指令集中多为 `ORR Xd, XZR, Xm` 或立即数形式；为保持“仅数据传送”的纯粹性，可约定：只使用 **LDR/STR/LDRB/STRB/LDRH/STRH** 以及**不改变语义的 MOV**（寄存器拷贝、立即数加载），禁止 ADD/SUB/ORR 等用于运算的指令，运算一律通过查表完成。

这样，**数据与算法层面**（软寄存器、查表、执行 on/off、target 存储）可与 x86 设计共用；**仅代码生成与 CRT 按目标架构分叉**。

### 8.3 控制流：fault 在 ARM 上的替代

x86 上通过 `movw %ax, %cs` 等触发 fault，再由信号处理函数回到“主循环”并根据 `target` 跳转。在 ARM 上可采用以下之一（需同时兼容 ARM32 与 ARM64）：

| 方案 | 做法 | ARM32 | ARM64 | 说明 |
|------|------|-------|-------|------|
| **A. 未定义指令 (UDF)** | 在“逻辑块”末尾放 `UDF #0`（或固定立即数）；用户态触发 Undefined Instruction → 内核发 SIGILL → 注册的 handler 读 `target`、恢复软寄存器，再跳转到 `target`。 | ✓ 支持 | ✓ 支持 | 与 x86 的“fault + 信号”模型最接近；不引入额外 ISA 语义。 |
| **B. 单条间接跳转 (BR/BLX)** | 允许**唯一**一条“分支”指令：例如 `BR Xt` / `BLX Rt`，仅用于“从全局 `target` 读地址并跳转”的调度；其余控制流仍为“存 target + 写 on/off + 执行 UDF”。 | ✓ 支持 | ✓ 支持 | 实现简单，但“纯数据传送”需放宽为“数据传送 + 一条 BR”；可与 `--no-mov-loop` 类比。 |
| **C. SVC / 软中断** | 用 `SVC #imm` 进内核再返回指定地址；需改内核或仅限特权/嵌入式环境，一般用户态不采用。 | 可行但重 | 可行但重 | 不推荐作为通用迁移方案。 |

**推荐**：**默认采用方案 A（UDF + 信号）**，与 x86 行为一致；可选提供“方案 B”作为 `--no-mov-loop` 式的快速/调试模式（一条 BR 做调度）。

### 8.4 ARM32 与 ARM64 的差异与统一抽象

- **字长与软寄存器**
  - ARM32：32 位；软寄存器 R0–RN、F0–FN 等与 x86 版类似，用 4 字节单元。
  - ARM64：64 位；可选 32 位（Wn）或 64 位（Xn）软寄存器；为与现有数据表兼容，可先做 **32 位 ABI**（软寄存器与表项仍 32 位），与 movfuscator 的 32 位布局一致，ARM64 上只生成 32 位 LDR/STR/MOV。

- **CRT 与 ABI**
  - 每个架构一套 crt：`crt0_arm32.c` / `crt0_arm64.c`（或 asm），负责栈、信号注册（UDF → handler）、`_start` 与对 `main` 的调用；handler 内读 `target`、恢复 jmp_r0/jmp_f0/…、再跳转。
  - 数据段（查表、软寄存器、on/target/sel_*）**与架构无关**，可复用同一套 `data_setup` 输出或按需为 ARM 生成相同布局。

- **外部调用**
  - 与 x86 类似：可允许“一条 BR”跳到 libc 等（类似 `--no-mov-extern`），或通过 UDF + handler 内根据 `external` 做跳转（需在 handler 里用一条 BR/BLX），实现“尽量少非 mov”的外部调用。

### 8.5 在 LLVM 侧的实现策略

- **IR 与算法共用**：同一套“mov-only”IR Pass（或独立代码生成器）可**按目标 Triple** 分派到不同后端：
  - `Triple.isX86()` → 现有 x86 mov 序列（及 x86 fault）；
  - `Triple.isARM()` / `Triple.isAArch64()` → 生成 ARM 的 MOV/LDR/STR 序列 + 块末 **UDF**（或可选的单 BR 调度）。

- **代码生成**：
  - 若采用**方案 D**（独立“IR → asm”生成器）：为 ARM32/ARM64 各实现一个“发射器”（类似 movfuscator.c 的 `emit2_nt`），输出 ARM 汇编（.s）；`alu_*`、`jmp_*` 的**逻辑**（查表、store_target、execution_off）不变，只把其中的“mov”换成 LDR/STR/MOV。
  - 若采用**方案 B/C**（IR 替换或 MI 层）：在 Lowering 时根据 `Triple` 选择 x86 或 ARM 的 mov-only 运行时/内联序列，并统一“fault”为 UDF 或单 BR。

- **构建与测试**：
  - 为 ARM 提供单独或参数化的 crt 与链接脚本（如 `movfuscator/crt0_arm.o`、`crtf_arm64.o`）；
  - 用 `validation/` 中同一批 C 源在 ARM32/ARM64 上编译并跑回归，与 x86 或原版 movcc 结果对比。

### 8.6 小结（ARM 迁移）

- **指令等价**：ARM 上的“mov-only” = **MOV + LDR + STR**（及 LDRB/STRB/LDRH/STRH）；算术与比较全部用**查表**，与 x86 一致。
- **控制流**：用 **UDF + 信号 handler** 实现与 x86 fault 等价的调度（推荐）；可选一条 **BR** 作“非 mov 调度”模式。
- **兼容 ARM32/ARM64**：通过 **Triple 分派** 同一套 IR/算法到不同 asm 发射器；数据表与软寄存器布局统一（如先统一 32 位）；仅 CRT 与故障指令按架构区分。
- 这样即可在**不改变混淆思路**的前提下，将“仅数据传送 + 查表”的能力迁移到 ARM32 与 ARM64，并与现有 LLVM 实现路径（方案 B/D/C）兼容。

### 8.7 ARM-Lite 指令集（最小图灵完备子集）

为解决 ARM 平台上 prime 等测试失败问题，定义 **arm-lite** 指令集：抽取 ARM 指令集的极小子集，构成图灵完备，用于生成程序。

#### 设计原则

- 指令数量尽可能少（约 6–8 种形式）
- 足够图灵完备：数据传送 + 内存访问 + 最小控制流
- 所有算术/比较通过**内存查表**完成（与 x86 movfuscator 一致）
- 控制流通过**调度循环 + 跳转表**实现，仅允许极少量控制指令

#### ARM32 arm-lite 指令集

| 指令 | 形式 | 用途 |
|------|------|------|
| MOV | `MOV Rd, Rm` / `MOV Rd, #imm` | 寄存器拷贝、立即数加载 |
| MOVW/MOVT | `MOVW Rd, #imm16` / `MOVT Rd, #imm16` | 32 位立即数加载 |
| LDR | `LDR Rd, [Rn, #off]` / `LDR Rd, [Rn, Rm]` | 内存读（字） |
| STR | `STR Rd, [Rn, #off]` / `STR Rd, [Rn, Rm]` | 内存写（字） |
| LDRB | `LDRB Rd, [Rn, Rm]` | 内存读（字节）— 查表必需 |
| STRB | `STRB Rd, [Rn, Rm]` | 内存写（字节） |
| CMP | `CMP Rn, #0` | 比较（仅调度循环判零） |
| B | `BNE label` | 条件跳转（仅调度循环） |

#### ARM64 arm-lite 指令集

| 指令 | 形式 | 用途 |
|------|------|------|
| MOV | `MOV Xd, Xm` / `MOV Xd, #imm` | 寄存器拷贝、立即数加载 |
| MOVZ/MOVK | `MOVZ Xd, #imm16, LSL #N` | 64 位立即数分段加载 |
| LDR | `LDR Xd, [Xn, #off]` / `LDR Xd, [Xn, Xm]` | 内存读 |
| STR | `STR Xd, [Xn, #off]` / `STR Xd, [Xn, Xm]` | 内存写 |
| LDRB | `LDRB Wd, [Xn, Xm]` | 内存读（字节） |
| STRB | `STRB Wd, [Xn, Xm]` | 内存写（字节） |
| CMP | `CMP Xn, #0` | 比较（仅调度循环） |
| B.NE | `B.NE label` | 条件跳转（仅调度循环） |

#### 图灵完备性

- LDR/STR 提供任意内存读写 → 通过查表实现所有算术与逻辑
- MOV 提供寄存器间数据传送
- CMP+BNE 提供最小控制流（仅调度循环）
- 用户逻辑的条件分支通过查表选择下一个块 ID 实现，无额外分支指令

#### 调度循环模型

```
dispatch_loop:  LDR state_id -> 查跳转表 -> 跳转到 block
block_0..N:     (arm-lite 指令) -> STR next_id -> B dispatch_loop
```

---

## 9. AArch64MovLite v1 实现闭环

### 9.1 Target 与流水线

v1 在 vendored LLVM 中注册隔离的 experimental target：

- target name：`aarch64movlite`
- display name：`AArch64MovLite (little endian)`
- triple：`aarch64movlite-apple-macosx`

`llc --version` 应列出该 target。当前实现复用 AArch64 backend 的汇编输出能力；v1 硬路径是输出 `.s`，再交给系统 clang/assembler/linker：

```bash
clang -O0 -S -emit-llvm -target arm64-apple-macosx case.c -o case.ll
opt -load-pass-plugin build/pass/MovOnlyPass.so \
  -passes=aarch64-movlite-prepare case.ll -S -o case_movlite.ll
llc -march=aarch64movlite -mtriple=aarch64movlite-apple-macosx \
  case_movlite.ll -o case_movlite.s
clang -target arm64-apple-macosx case_movlite.s build/runtime/libmov_runtime_stubs.a -o case_movlite
```

`llc -filetype=obj` 会作为阶段目标尝试生成 `.o`，但 v1 验收以 `.s -> clang` 为准。

### 9.2 target-prep pass

pass 名称固定为 `aarch64-movlite-prepare`。`mov-only` 仍作为兼容 alias 保留。

v1 只承诺 `-O0` LLVM IR，转换范围如下：

| IR | v1 lowering |
|----|-------------|
| i32 `add/sub/mul` | AArch64MovLite 直接展开为 IR 算术 |
| i32 `sdiv/srem/udiv/urem` | AArch64MovLite 直接展开为带 zero-divisor guard 的 IR 算术 |
| signed/unsigned integer `icmp` | AArch64MovLite 直接展开为 IR `icmp` |
| pointer `eq/ne` | AArch64MovLite 直接展开为 IR `icmp` |
| 普通 integral pointer `ult/ule/ugt/uge` | AArch64MovLite 先 `ptrtoint` 到 intptr，再执行 unsigned integer `icmp` |
| scalar `float`/`double` 算术 | engineering v2 将操作数 bitcast 为整数 bit-pattern，临时通过 `float32_add`/`float64_add` 等 SoftFloat primitive 降低，在 `llc` 前严格内联导入的 SoftFloat bitcode；`fneg` 展开为符号位 xor |
| scalar FP cast/compare | engineering v2 通过 `float32_to_int32_round_to_zero`、`float32_to_float64`、`float32_eq/lt/le` 等 SoftFloat primitive 降低，再通过 strict inline 消除这些函数调用；外部 ABI materialization 仍使用 native scaffolding |
| `br` | AArch64MovLite inline asm block-id dispatch |
| `switch` | AArch64MovLite inline asm block-id dispatch |

`br`/`switch` lowering 使用 per-function block table 和 block id。Mach-O 上如果完全删除 CFG edge，`blockaddress` 可能退化为 `.quad 1`；因此 pass 保留 IR CFG edge 以稳定生成 label，runner 在 llc 输出后删除紧跟 dispatch call 的 native fallback branch，并检查 block table 不含 unresolved `.quad 1`。

### 9.3 runtime ABI

`src/runtime/mov_state.c` 提供独立的 dispatch state；`src/runtime/mov_stubs.c` 保留兼容/fallback helper ABI：

- 算术：`__mov_add/__mov_sub/__mov_mul/__mov_udiv/__mov_urem/__mov_sdiv/__mov_srem`
- 比较：`__mov_icmp_eq/ne/ugt/uge/ult/ule/sgt/sge/slt/sle`
- 指针等值：`__mov_icmp_ptr_eq/__mov_icmp_ptr_ne`
- dispatch state：`__dispatch_target`（由 `mov_state.c` 提供，避免 AArch64MovLite 主路径拉入 helper object）

Apple Silicon arm64 使用 `src/runtime/arm64_lite_runtime.S` 中的强符号：

- `__arm_lite_dispatch_return`
- `__arm_lite_cond_dispatch`
- `__arm_lite_switch_dispatch`

C fallback 仅用于非-aarch64 或显式 fallback 构建，避免 Mach-O static archive 优先解析 weak C dispatch 后破坏调用帧。

### 9.4 支持与限制

v1 硬目标：

- Apple Silicon macOS arm64 原生运行。
- 基础 ANSI C 子集，重点是 32-bit signed/unsigned int、条件/循环/switch、普通函数、递归、局部/全局变量、char/int 数组、指针解引用、指针加减、普通 integral pointer 的 unsigned ordered compare、字符串字面量、malloc/free、printf/puts/putchar/getchar。
- 外部 libc 调用使用原生 ARM ABI，不要求 libc 本身 ARM-Lite 化。
- 函数 ABI scaffolding、栈帧、call/return、符号取址、runtime helper 和 dispatch 桩属于 v1 豁免范围。

v1 明确不支持并在 pass 中报错：

- LLVM SIMD vector
- scalar `float`/`double` 以外的 FP 宽度
- atomic
- inline asm
- signed 或 non-integral pointer ordered compare
- 需要完整 struct/union/bitfield ABI 语义的场景

Engineering v2 允许普通 indirect call 作为 ABI scaffolding。直接 SoftFloat API 引用和 `timesoftfloat` 这类函数指针 benchmark 不属于 strict-inline 范围。包含 scalar float 字段的 C aggregate struct（例如 `ray`/`ray3`/`3d` validation 中的 `vector` struct）按普通 ABI/内存语义支持；这不表示支持 LLVM SIMD vector。

### 9.5 执行比对

执行比对是硬验收。每个 case 走双轨流水线：

- reference：`clang -O0 case.c -o case_ref`
- MovLite：`clang -O0 -S -emit-llvm -> opt -passes=aarch64-movlite-prepare -> llc -march=aarch64movlite -> clang -target arm64-apple-macosx`

runner 使用相同 argv/stdin fixture，并严格比较：

- stdout 完全一致
- process exit code 完全一致

stderr v1 不作为硬验收，除非 case 明确声明。

当前命令：

```bash
LLVM_BIN=$PWD/build-llvm/bin python3 tests/run_basic_c_tests.py -o artifacts/basic_c
MOVFUSCATOR=$PWD/movfuscator TARGET=arm64-apple-macosx LLVM_BIN=$PWD/build-llvm/bin \
  python3 tests/run_movfuscator_tests.py hello prime arithmetic
```
