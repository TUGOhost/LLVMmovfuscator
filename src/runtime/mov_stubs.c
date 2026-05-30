// mov-only 运行时桩：供 MVP 阶段链接与测试用。
// 正式 mov-only 实现应由手写汇编或原版 movfuscator 的 data_setup + crt 提供（仅 mov）。
// 设计见 docs/DESIGN.md

#include <stdlib.h>

int __mov_add(int a, int b) { return a + b; }
int __mov_sub(int a, int b) { return a - b; }
int __mov_mul(int a, int b) { return a * b; }
int __mov_udiv(int a, int b) { return b ? (int)((unsigned)a / (unsigned)b) : 0; }
int __mov_urem(int a, int b) { return b ? (int)((unsigned)a % (unsigned)b) : 0; }
int __mov_sdiv(int a, int b) { return b ? a / b : 0; }
int __mov_srem(int a, int b) { return b ? a % b : 0; }

int __mov_icmp_eq(int a, int b)  { return (a == b) ? 1 : 0; }
int __mov_icmp_ne(int a, int b)  { return (a != b) ? 1 : 0; }
int __mov_icmp_ugt(int a, int b) { return ((unsigned)a > (unsigned)b) ? 1 : 0; }
int __mov_icmp_uge(int a, int b) { return ((unsigned)a >= (unsigned)b) ? 1 : 0; }
int __mov_icmp_ult(int a, int b) { return ((unsigned)a < (unsigned)b) ? 1 : 0; }
int __mov_icmp_ule(int a, int b) { return ((unsigned)a <= (unsigned)b) ? 1 : 0; }
int __mov_icmp_sgt(int a, int b) { return (a > b) ? 1 : 0; }
int __mov_icmp_sge(int a, int b) { return (a >= b) ? 1 : 0; }
int __mov_icmp_slt(int a, int b) { return (a < b) ? 1 : 0; }
int __mov_icmp_sle(int a, int b) { return (a <= b) ? 1 : 0; }
int __mov_icmp_ptr_eq(const void *a, const void *b) { return (a == b) ? 1 : 0; }
int __mov_icmp_ptr_ne(const void *a, const void *b) { return (a != b) ? 1 : 0; }

void *volatile __mov_br_target;
void *volatile __mov_cond_br_true_target;
void *volatile __mov_cond_br_false_target;

void __mov_br(void) {
  void *target = __mov_br_target;
  if (!target) abort();
  void (*fn)(void) = (void (*)(void))target;
  fn();
}

void __mov_cond_br(int cond) {  /* cond: 0 or 1 (i1)；目标由全局 __mov_cond_br_*_target 提供 */
  void *target = cond ? __mov_cond_br_true_target : __mov_cond_br_false_target;
  if (!target) abort();
  void (*fn)(void) = (void (*)(void))target;
  fn();
}

/* ARM arm-lite 调度：通过 block ID 跳转表分派，避免 BlockAddress */
extern int __dispatch_target;

#if !defined(__aarch64__) || defined(MOV_RUNTIME_FORCE_C_FALLBACK)
__attribute__((weak))
void __arm_lite_dispatch_return(void **block_table) {
  int id = __dispatch_target;
  void (*target)(void) = (void (*)(void))block_table[id];
  target();
}

__attribute__((weak))
void __arm_lite_cond_dispatch(void **block_table, int cond, int false_id, int true_id) {
  __dispatch_target = cond ? true_id : false_id;
  __arm_lite_dispatch_return(block_table);
}

__attribute__((weak))
void __arm_lite_switch_dispatch(void **block_table, int value, int default_id,
                                const int *case_values, const int *case_ids,
                                int count) {
  int target = default_id;
  for (int i = 0; i < count; ++i) {
    if (value == case_values[i]) {
      target = case_ids[i];
      break;
    }
  }
  __dispatch_target = target;
  __arm_lite_dispatch_return(block_table);
}
#endif
