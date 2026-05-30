// ARM32 arm-lite 运行时 — 调度循环实现
// 设计见 docs/DESIGN.md 第 8.7 节
// __dispatch_target 由 mov_stubs.c 定义

#if defined(__arm__) && !defined(__aarch64__)

.syntax unified
.text
.align 2
.global __arm_lite_dispatch_return
.global __arm_lite_cond_dispatch

// void __arm_lite_dispatch_return(void **block_table)
// r0 = block_table
.thumb_func
__arm_lite_dispatch_return:
    ldr     r1, .Ldispatch_target_ptr
    ldr     r1, [r1]                    // r1 = __dispatch_target
    ldr     r2, [r0, r1, lsl #2]        // r2 = block_table[id]
    bx      r2                          // 跳转到目标 block

// void __arm_lite_cond_dispatch(void **block_table, int cond, int false_id, int true_id)
// r0=block_table, r1=cond, r2=false_id, r3=true_id
.thumb_func
__arm_lite_cond_dispatch:
    ldr     r12, .Ldispatch_target_ptr
    cmp     r1, #0
    beq     .Lcond_false
    str     r3, [r12]
    b       .Lcond_done
.Lcond_false:
    str     r2, [r12]
.Lcond_done:
    ldr     r1, [r12]
    ldr     r2, [r0, r1, lsl #2]
    bx      r2

.align 2
.Ldispatch_target_ptr:
    .word   __dispatch_target

#endif // __arm__ && !__aarch64__
