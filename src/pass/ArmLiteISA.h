// ArmLiteISA.h — ARM-Lite 最小图灵完备指令集定义
// 用于 ARM32/ARM64 平台的 mov-only 风格混淆，设计见 docs/DESIGN.md 第 8.7 节

#ifndef ARM_LITE_ISA_H
#define ARM_LITE_ISA_H

// ARM-Lite 指令集：允许的指令形式枚举
// 所有算术与比较通过内存查表完成，仅调度循环使用 CMP+B 控制流
//
// ARM32 arm-lite:
//   MOV Rd, Rm / MOV Rd, #imm
//   MOVW Rd, #imm16 / MOVT Rd, #imm16
//   LDR Rd, [Rn, #off] / LDR Rd, [Rn, Rm]
//   STR Rd, [Rn, #off] / STR Rd, [Rn, Rm]
//   LDRB Rd, [Rn, Rm]
//   STRB Rd, [Rn, Rm]
//   CMP Rn, #0  (仅调度循环)
//   BNE label   (仅调度循环)
//
// ARM64 arm-lite:
//   MOV Xd, Xm / MOV Xd, #imm
//   MOVZ Xd, #imm16, LSL #N / MOVK Xd, #imm16, LSL #N
//   LDR Xd, [Xn, #off] / LDR Xd, [Xn, Xm]
//   STR Xd, [Xn, #off] / STR Xd, [Xn, Xm]
//   LDRB Wd, [Xn, Xm]
//   STRB Wd, [Xn, Xm]
//   CMP Xn, #0  (仅调度循环)
//   B.NE label  (仅调度循环)

namespace arm_lite {

// 查表数据段布局（与原版 movfuscator data_setup 兼容）
constexpr unsigned ADD8_TABLE_SIZE = 256 * 256;   // 8 位加法结果表
constexpr unsigned ADD8_CARRY_SIZE = 256 * 256;   // 8 位加法进位表
constexpr unsigned SUB8_TABLE_SIZE = 256 * 256;   // 8 位减法结果表
constexpr unsigned SUB8_BORROW_SIZE = 256 * 256;  // 8 位减法借位表

// 调度循环全局变量名
inline constexpr const char *DISPATCH_TARGET = "__dispatch_target";
inline constexpr const char *BLOCK_TABLE = "__arm_lite_block_table";
inline constexpr const char *DISPATCH_RETURN = "__arm_lite_dispatch_return";
inline constexpr const char *DISPATCH_LOOP = "__arm_lite_dispatch_loop";

// 条件分支选择表：select_table[0]=false_target_id, select_table[1]=true_target_id
inline constexpr const char *SELECT_TABLE_PREFIX = "__arm_lite_select_";

// v1 semantic core contract markers. 反汇编 verifier 只检查 begin/end
// 之间的 pure/engineering core；runtime/ABI/harness 不纳入 strict whitelist。
inline constexpr const char *CORE_BEGIN = "__movlite_core_begin";
inline constexpr const char *CORE_END = "__movlite_core_end";

// v1 encoded value ABI: BoolOff = 0/8, ByteOff = raw_byte * 8.
inline constexpr unsigned BOOL_FALSE_OFF = 0;
inline constexpr unsigned BOOL_TRUE_OFF = 8;
inline constexpr unsigned BYTE_STRIDE = 8;

} // namespace arm_lite

#endif // ARM_LITE_ISA_H
