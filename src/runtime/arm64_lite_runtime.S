// ARM64 arm-lite 运行时 — 调度循环实现
// 设计见 docs/DESIGN.md 第 8.7 节
// __dispatch_target 由 mov_state.c 定义

#if defined(__aarch64__)

.section __TEXT,__text,regular,pure_instructions
.global ___arm_lite_dispatch_return
.global ___arm_lite_cond_dispatch
.global ___arm_lite_switch_dispatch

// void __arm_lite_dispatch_return(void **block_table)
// x0 = block_table, 读取 __dispatch_target，跳转到 block_table[id]
.align 4
___arm_lite_dispatch_return:
    adrp    x9, ___dispatch_target@PAGE
    add     x9, x9, ___dispatch_target@PAGEOFF
    ldr     w1, [x9]                    // w1 = __dispatch_target (block id)
    ldr     x2, [x0, w1, uxtw #3]       // x2 = block_table[id]
    br      x2                          // 跳转到目标 block

// void __arm_lite_cond_dispatch(void **block_table, int cond, int false_id, int true_id)
.align 4
___arm_lite_cond_dispatch:
    adrp    x9, ___dispatch_target@PAGE
    add     x9, x9, ___dispatch_target@PAGEOFF
    cmp     w1, #0
    b.eq    .Lcond_false
    str     w3, [x9]                    // cond != 0 -> true_id
    b       .Lcond_done
.Lcond_false:
    str     w2, [x9]                    // cond == 0 -> false_id
.Lcond_done:
    ldr     w1, [x9]
    ldr     x2, [x0, w1, uxtw #3]
    br      x2

// void __arm_lite_switch_dispatch(void **block_table, int value, int default_id,
//                                 const int *case_values, const int *case_ids,
//                                 int count)
.align 4
___arm_lite_switch_dispatch:
    adrp    x9, ___dispatch_target@PAGE
    add     x9, x9, ___dispatch_target@PAGEOFF
    mov     w7, w2                      // selected target id = default_id
    mov     w8, wzr                     // i = 0
    cmp     w5, #0
    b.le    .Lswitch_done
.Lswitch_loop:
    ldr     w10, [x3, w8, uxtw #2]      // case_values[i]
    cmp     w1, w10
    b.ne    .Lswitch_next
    ldr     w7, [x4, w8, uxtw #2]       // case_ids[i]
    b       .Lswitch_done
.Lswitch_next:
    add     w8, w8, #1
    cmp     w8, w5
    b.lt    .Lswitch_loop
.Lswitch_done:
    str     w7, [x9]
    ldr     x2, [x0, w7, uxtw #3]
    br      x2

#endif // __aarch64__
