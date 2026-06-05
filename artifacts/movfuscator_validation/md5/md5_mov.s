	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #176
	stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
	add	x29, sp, #160
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	str	wzr, [sp, #28]
	str	wzr, [sp, #24]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #1                         ; =0x1
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp1:                                  ; Block address taken
LBB0_1:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_3 Depth 2
	ldr	w8, [sp, #24]
	cmp	w8, #7
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #8                         ; =0x8
	mov	w15, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_0
	str	w15, [x9]
	b	Lmovlite_done_0
Lmovlite_false_0:
	str	w14, [x9]
Lmovlite_done_0:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB0_8
Ltmp2:                                  ; Block address taken
; %bb.2:                                ;   in Loop: Header=BB0_1 Depth=1
	add	x0, sp, #48
	bl	_md5_init
	ldrsw	x8, [sp, #24]
	adrp	x9, _main.test@PAGE
	add	x9, x9, _main.test@PAGEOFF
	mov	x10, #8                         ; =0x8
	madd	x8, x8, x10, x9
	ldr	x19, [x8]
	ldrsw	x8, [sp, #24]
	adrp	x9, _main.test@PAGE
	add	x9, x9, _main.test@PAGEOFF
	mov	x10, #8                         ; =0x8
	madd	x8, x8, x10, x9
	ldr	x0, [x8]
	bl	_strlen
	mov	x2, x0
	add	x0, sp, #48
	mov	x1, x19
                                        ; kill: def $w2 killed $w2 killed $x2
	bl	_md5_append
	add	x0, sp, #48
	add	x1, sp, #32
	bl	_md5_finish
	ldrsw	x8, [sp, #24]
	adrp	x9, _main.test@PAGE
	add	x9, x9, _main.test@PAGEOFF
	mov	x10, #8                         ; =0x8
	madd	x8, x8, x10, x9
	ldr	x8, [x8]
	str	x8, [sp]
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	str	wzr, [sp, #20]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #3                         ; =0x3
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp3:                                  ; Block address taken
LBB0_3:                                 ;   Parent Loop BB0_1 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	w8, [sp, #20]
	cmp	w8, #16
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #6                         ; =0x6
	mov	w15, #4                         ; =0x4
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_1
	str	w15, [x9]
	b	Lmovlite_done_1
Lmovlite_false_1:
	str	w14, [x9]
Lmovlite_done_1:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB0_6
Ltmp4:                                  ; Block address taken
; %bb.4:                                ;   in Loop: Header=BB0_3 Depth=2
	ldrsw	x8, [sp, #20]
	add	x9, sp, #32
	add	x8, x9, x8
	ldrb	w8, [x8]
	str	x8, [sp]
	adrp	x0, l_.str.8@PAGE
	add	x0, x0, l_.str.8@PAGEOFF
	bl	_printf
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #5                         ; =0x5
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp5:                                  ; Block address taken
; %bb.5:                                ;   in Loop: Header=BB0_3 Depth=2
	ldr	w8, [sp, #20]
	add	w8, w8, #1
	str	w8, [sp, #20]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #3                         ; =0x3
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_3
Ltmp6:                                  ; Block address taken
LBB0_6:                                 ;   in Loop: Header=BB0_1 Depth=1
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #7                         ; =0x7
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp7:                                  ; Block address taken
; %bb.7:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #24]
	add	w8, w8, #1
	str	w8, [sp, #24]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #1                         ; =0x1
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_1
Ltmp8:                                  ; Block address taken
LBB0_8:
	ldur	x8, [x29, #-24]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	subs	x8, x9, x8
	b.ne	LBB0_9
	b	LBB0_10
LBB0_9:
	bl	___stack_chk_fail
LBB0_10:
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	add	sp, sp, #176
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_md5_init                       ; -- Begin function md5_init
	.p2align	2
_md5_init:                              ; @md5_init
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	ldr	x8, [sp, #8]
	str	wzr, [x8, #4]
	ldr	x8, [sp, #8]
	str	wzr, [x8]
	ldr	x8, [sp, #8]
	mov	w9, #8961                       ; =0x2301
	movk	w9, #26437, lsl #16
	str	w9, [x8, #8]
	ldr	x8, [sp, #8]
	mov	w9, #43913                      ; =0xab89
	movk	w9, #61389, lsl #16
	str	w9, [x8, #12]
	ldr	x8, [sp, #8]
	mov	w9, #56574                      ; =0xdcfe
	movk	w9, #39098, lsl #16
	str	w9, [x8, #16]
	ldr	x8, [sp, #8]
	mov	w9, #21622                      ; =0x5476
	movk	w9, #4146, lsl #16
	str	w9, [x8, #20]
	add	sp, sp, #16
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_md5_append                     ; -- Begin function md5_append
	.p2align	2
_md5_append:                            ; @md5_append
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-16]
	stur	x1, [x29, #-24]
	stur	w2, [x29, #-28]
	ldur	x8, [x29, #-24]
	str	x8, [sp, #24]
	ldur	w8, [x29, #-28]
	str	w8, [sp, #20]
	ldur	x8, [x29, #-16]
	ldr	w8, [x8]
	lsr	w8, w8, #3
	and	w8, w8, #0x3f
	str	w8, [sp, #16]
	ldur	w8, [x29, #-28]
	lsl	w8, w8, #3
	str	w8, [sp, #12]
	ldur	w8, [x29, #-28]
	cmp	w8, #0
	cset	w8, le
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_md5_append@PAGE
	add	x13, x13, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w14, #2                         ; =0x2
	mov	w15, #1                         ; =0x1
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_2
	str	w15, [x9]
	b	Lmovlite_done_2
Lmovlite_false_2:
	str	w14, [x9]
Lmovlite_done_2:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB2_2
Ltmp9:                                  ; Block address taken
; %bb.1:
	adrp	x8, l_arm_lite_block_table_md5_append@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w12, #17                        ; =0x11
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB2_17
Ltmp10:                                 ; Block address taken
LBB2_2:
	ldur	w8, [x29, #-28]
	ldur	x9, [x29, #-16]
	ldr	w10, [x9, #4]
	add	w8, w10, w8, asr #29
	str	w8, [x9, #4]
	ldr	w8, [sp, #12]
	ldur	x9, [x29, #-16]
	ldr	w10, [x9]
	add	w8, w10, w8
	str	w8, [x9]
	ldur	x8, [x29, #-16]
	ldr	w8, [x8]
	ldr	w9, [sp, #12]
	cmp	w8, w9
	cset	w8, lo
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_md5_append@PAGE
	add	x13, x13, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w14, #4                         ; =0x4
	mov	w15, #3                         ; =0x3
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_3
	str	w15, [x9]
	b	Lmovlite_done_3
Lmovlite_false_3:
	str	w14, [x9]
Lmovlite_done_3:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB2_4
Ltmp11:                                 ; Block address taken
; %bb.3:
	ldur	x8, [x29, #-16]
	ldr	w9, [x8, #4]
	add	w9, w9, #1
	str	w9, [x8, #4]
	adrp	x8, l_arm_lite_block_table_md5_append@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w12, #4                         ; =0x4
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp12:                                 ; Block address taken
LBB2_4:
	ldr	w8, [sp, #16]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_md5_append@PAGE
	add	x13, x13, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w14, #11                        ; =0xb
	mov	w15, #5                         ; =0x5
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_4
	str	w15, [x9]
	b	Lmovlite_done_4
Lmovlite_false_4:
	str	w14, [x9]
Lmovlite_done_4:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB2_11
Ltmp13:                                 ; Block address taken
; %bb.5:
	ldr	w8, [sp, #16]
	ldur	w9, [x29, #-28]
	add	w8, w8, w9
	cmp	w8, #64
	cset	w8, gt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_md5_append@PAGE
	add	x13, x13, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w14, #7                         ; =0x7
	mov	w15, #6                         ; =0x6
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_5
	str	w15, [x9]
	b	Lmovlite_done_5
Lmovlite_false_5:
	str	w14, [x9]
Lmovlite_done_5:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB2_7
Ltmp14:                                 ; Block address taken
; %bb.6:
	ldr	w8, [sp, #16]
	mov	w9, #64                         ; =0x40
	sub	w8, w9, w8
	stur	w8, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_md5_append@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w12, #8                         ; =0x8
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB2_8
Ltmp15:                                 ; Block address taken
LBB2_7:
	ldur	w8, [x29, #-28]
	stur	w8, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_md5_append@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w12, #8                         ; =0x8
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp16:                                 ; Block address taken
LBB2_8:
	ldur	w8, [x29, #-4]
	str	w8, [sp, #8]
	ldur	x8, [x29, #-16]
	add	x8, x8, #24
	ldrsw	x9, [sp, #16]
	add	x0, x8, x9
	ldr	x1, [sp, #24]
	ldrsw	x2, [sp, #8]
	mov	x3, #-1                         ; =0xffffffffffffffff
	bl	___memcpy_chk
	ldr	w8, [sp, #16]
	ldr	w9, [sp, #8]
	add	w8, w8, w9
	cmp	w8, #64
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_md5_append@PAGE
	add	x13, x13, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w14, #10                        ; =0xa
	mov	w15, #9                         ; =0x9
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_6
	str	w15, [x9]
	b	Lmovlite_done_6
Lmovlite_false_6:
	str	w14, [x9]
Lmovlite_done_6:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB2_10
Ltmp17:                                 ; Block address taken
; %bb.9:
	adrp	x8, l_arm_lite_block_table_md5_append@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w12, #17                        ; =0x11
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB2_17
Ltmp18:                                 ; Block address taken
LBB2_10:
	ldrsw	x8, [sp, #8]
	ldr	x9, [sp, #24]
	add	x8, x9, x8
	str	x8, [sp, #24]
	ldr	w8, [sp, #8]
	ldr	w9, [sp, #20]
	sub	w8, w9, w8
	str	w8, [sp, #20]
	ldur	x0, [x29, #-16]
	ldur	x8, [x29, #-16]
	add	x1, x8, #24
	bl	_md5_process
	adrp	x8, l_arm_lite_block_table_md5_append@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w12, #11                        ; =0xb
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp19:                                 ; Block address taken
LBB2_11:
	adrp	x8, l_arm_lite_block_table_md5_append@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w12, #12                        ; =0xc
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp20:                                 ; Block address taken
LBB2_12:                                ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #20]
	cmp	w8, #64
	cset	w8, ge
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_md5_append@PAGE
	add	x13, x13, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w14, #15                        ; =0xf
	mov	w15, #13                        ; =0xd
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_7
	str	w15, [x9]
	b	Lmovlite_done_7
Lmovlite_false_7:
	str	w14, [x9]
Lmovlite_done_7:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB2_15
Ltmp21:                                 ; Block address taken
; %bb.13:                               ;   in Loop: Header=BB2_12 Depth=1
	ldur	x0, [x29, #-16]
	ldr	x1, [sp, #24]
	bl	_md5_process
	adrp	x8, l_arm_lite_block_table_md5_append@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w12, #14                        ; =0xe
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp22:                                 ; Block address taken
; %bb.14:                               ;   in Loop: Header=BB2_12 Depth=1
	ldr	x8, [sp, #24]
	add	x8, x8, #64
	str	x8, [sp, #24]
	ldr	w8, [sp, #20]
	sub	w8, w8, #64
	str	w8, [sp, #20]
	adrp	x8, l_arm_lite_block_table_md5_append@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w12, #12                        ; =0xc
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB2_12
Ltmp23:                                 ; Block address taken
LBB2_15:
	ldr	w8, [sp, #20]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_md5_append@PAGE
	add	x13, x13, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w14, #17                        ; =0x11
	mov	w15, #16                        ; =0x10
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_8
	str	w15, [x9]
	b	Lmovlite_done_8
Lmovlite_false_8:
	str	w14, [x9]
Lmovlite_done_8:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB2_17
Ltmp24:                                 ; Block address taken
; %bb.16:
	ldur	x8, [x29, #-16]
	add	x0, x8, #24
	ldr	x1, [sp, #24]
	ldrsw	x2, [sp, #20]
	mov	x3, #-1                         ; =0xffffffffffffffff
	bl	___memcpy_chk
	adrp	x8, l_arm_lite_block_table_md5_append@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_append@PAGEOFF
	mov	w12, #17                        ; =0x11
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp25:                                 ; Block address taken
LBB2_17:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_md5_finish                     ; -- Begin function md5_finish
	.p2align	2
_md5_finish:                            ; @md5_finish
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-8]
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	wzr, [sp, #12]
	adrp	x8, l_arm_lite_block_table_md5_finish@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_finish@PAGEOFF
	mov	w12, #1                         ; =0x1
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp26:                                 ; Block address taken
LBB3_1:                                 ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #12]
	cmp	w8, #8
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_md5_finish@PAGE
	add	x13, x13, l_arm_lite_block_table_md5_finish@PAGEOFF
	mov	w14, #4                         ; =0x4
	mov	w15, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_9
	str	w15, [x9]
	b	Lmovlite_done_9
Lmovlite_false_9:
	str	w14, [x9]
Lmovlite_done_9:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB3_4
Ltmp27:                                 ; Block address taken
; %bb.2:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	x8, [sp, #24]
	ldr	w9, [sp, #12]
	asr	w9, w9, #2
	sxtw	x9, w9
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	ldr	w8, [x8]
	ldr	w9, [sp, #12]
	and	w9, w9, #0x3
	lsl	w9, w9, #3
	lsr	w8, w8, w9
	ldrsw	x9, [sp, #12]
	sub	x10, x29, #16
	add	x9, x10, x9
	strb	w8, [x9]
	adrp	x8, l_arm_lite_block_table_md5_finish@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_finish@PAGEOFF
	mov	w12, #3                         ; =0x3
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp28:                                 ; Block address taken
; %bb.3:                                ;   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	adrp	x8, l_arm_lite_block_table_md5_finish@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_finish@PAGEOFF
	mov	w12, #1                         ; =0x1
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB3_1
Ltmp29:                                 ; Block address taken
LBB3_4:
	ldr	x0, [sp, #24]
	ldr	x8, [sp, #24]
	ldr	w8, [x8]
	mov	w9, #55                         ; =0x37
	sub	w8, w9, w8, lsr #3
	and	w8, w8, #0x3f
	add	w2, w8, #1
	adrp	x8, _md5_finish.pad@PAGE
	add	x1, x8, _md5_finish.pad@PAGEOFF
	bl	_md5_append
	ldr	x0, [sp, #24]
	sub	x1, x29, #16
	mov	w2, #8                          ; =0x8
	bl	_md5_append
	str	wzr, [sp, #12]
	adrp	x8, l_arm_lite_block_table_md5_finish@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_finish@PAGEOFF
	mov	w12, #5                         ; =0x5
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp30:                                 ; Block address taken
LBB3_5:                                 ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #12]
	cmp	w8, #16
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_md5_finish@PAGE
	add	x13, x13, l_arm_lite_block_table_md5_finish@PAGEOFF
	mov	w14, #8                         ; =0x8
	mov	w15, #6                         ; =0x6
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_10
	str	w15, [x9]
	b	Lmovlite_done_10
Lmovlite_false_10:
	str	w14, [x9]
Lmovlite_done_10:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB3_8
Ltmp31:                                 ; Block address taken
; %bb.6:                                ;   in Loop: Header=BB3_5 Depth=1
	ldr	x8, [sp, #24]
	add	x8, x8, #8
	ldr	w9, [sp, #12]
	asr	w9, w9, #2
	sxtw	x9, w9
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	ldr	w8, [x8]
	ldr	w9, [sp, #12]
	and	w9, w9, #0x3
	lsl	w9, w9, #3
	lsr	w8, w8, w9
	ldr	x9, [sp, #16]
	ldrsw	x10, [sp, #12]
	add	x9, x9, x10
	strb	w8, [x9]
	adrp	x8, l_arm_lite_block_table_md5_finish@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_finish@PAGEOFF
	mov	w12, #7                         ; =0x7
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp32:                                 ; Block address taken
; %bb.7:                                ;   in Loop: Header=BB3_5 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	adrp	x8, l_arm_lite_block_table_md5_finish@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_finish@PAGEOFF
	mov	w12, #5                         ; =0x5
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB3_5
Ltmp33:                                 ; Block address taken
LBB3_8:
	ldur	x8, [x29, #-8]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	subs	x8, x9, x8
	b.ne	LBB3_9
	b	LBB3_10
LBB3_9:
	bl	___stack_chk_fail
LBB3_10:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #64
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function md5_process
_md5_process:                           ; @md5_process
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #144
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-8]
	str	x0, [sp, #48]
	str	x1, [sp, #40]
	ldr	x8, [sp, #48]
	ldr	w8, [x8, #8]
	str	w8, [sp, #36]
	ldr	x8, [sp, #48]
	ldr	w8, [x8, #12]
	str	w8, [sp, #32]
	ldr	x8, [sp, #48]
	ldr	w8, [x8, #16]
	str	w8, [sp, #28]
	ldr	x8, [sp, #48]
	ldr	w8, [x8, #20]
	str	w8, [sp, #24]
	ldr	x8, [sp, #40]
	sub	x8, x8, #0
	and	x8, x8, #0x3
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_md5_process@PAGE
	add	x13, x13, l_arm_lite_block_table_md5_process@PAGEOFF
	mov	w14, #1                         ; =0x1
	mov	w15, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_11
	str	w15, [x9]
	b	Lmovlite_done_11
Lmovlite_false_11:
	str	w14, [x9]
Lmovlite_done_11:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbnz	w8, #0, LBB4_2
Ltmp34:                                 ; Block address taken
; %bb.1:
	ldr	x8, [sp, #40]
	str	x8, [sp, #8]
	adrp	x8, l_arm_lite_block_table_md5_process@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_process@PAGEOFF
	mov	w12, #3                         ; =0x3
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB4_3
Ltmp35:                                 ; Block address taken
LBB4_2:
	ldr	x1, [sp, #40]
	add	x0, sp, #56
	mov	x2, #64                         ; =0x40
	bl	_memcpy
	add	x8, sp, #56
	str	x8, [sp, #8]
	adrp	x8, l_arm_lite_block_table_md5_process@PAGE
	add	x8, x8, l_arm_lite_block_table_md5_process@PAGEOFF
	mov	w12, #3                         ; =0x3
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp36:                                 ; Block address taken
LBB4_3:
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #28]
	and	w9, w9, w10
	ldr	w10, [sp, #32]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #24]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9]
	add	w8, w8, w9
	mov	w9, #42104                      ; =0xa478
	movk	w9, #55146, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #25
	orr	w8, w9, w8, lsl #7
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #32]
	and	w9, w9, w10
	ldr	w10, [sp, #36]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #28]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #4]
	add	w8, w8, w9
	mov	w9, #46934                      ; =0xb756
	movk	w9, #59591, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #20
	orr	w8, w9, w8, lsl #12
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #36]
	and	w9, w9, w10
	ldr	w10, [sp, #24]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #32]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #8]
	add	w8, w8, w9
	mov	w9, #28891                      ; =0x70db
	movk	w9, #9248, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #15
	orr	w8, w9, w8, lsl #17
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #24]
	and	w9, w9, w10
	ldr	w10, [sp, #28]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #36]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #12]
	add	w8, w8, w9
	mov	w9, #52974                      ; =0xceee
	movk	w9, #49597, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #10
	orr	w8, w9, w8, lsl #22
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #28]
	and	w9, w9, w10
	ldr	w10, [sp, #32]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #24]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #16]
	add	w8, w8, w9
	mov	w9, #4015                       ; =0xfaf
	movk	w9, #62844, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #25
	orr	w8, w9, w8, lsl #7
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #32]
	and	w9, w9, w10
	ldr	w10, [sp, #36]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #28]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #20]
	add	w8, w8, w9
	mov	w9, #50730                      ; =0xc62a
	movk	w9, #18311, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #20
	orr	w8, w9, w8, lsl #12
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #36]
	and	w9, w9, w10
	ldr	w10, [sp, #24]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #32]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #24]
	add	w8, w8, w9
	mov	w9, #17939                      ; =0x4613
	movk	w9, #43056, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #15
	orr	w8, w9, w8, lsl #17
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #24]
	and	w9, w9, w10
	ldr	w10, [sp, #28]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #36]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #28]
	add	w8, w8, w9
	mov	w9, #38145                      ; =0x9501
	movk	w9, #64838, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #10
	orr	w8, w9, w8, lsl #22
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #28]
	and	w9, w9, w10
	ldr	w10, [sp, #32]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #24]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #32]
	add	w8, w8, w9
	mov	w9, #39128                      ; =0x98d8
	movk	w9, #27008, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #25
	orr	w8, w9, w8, lsl #7
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #32]
	and	w9, w9, w10
	ldr	w10, [sp, #36]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #28]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #36]
	add	w8, w8, w9
	mov	w9, #63407                      ; =0xf7af
	movk	w9, #35652, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #20
	orr	w8, w9, w8, lsl #12
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #36]
	and	w9, w9, w10
	ldr	w10, [sp, #24]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #32]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #40]
	add	w8, w8, w9
	mov	w9, #-42063                     ; =0xffff5bb1
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #15
	orr	w8, w9, w8, lsl #17
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #24]
	and	w9, w9, w10
	ldr	w10, [sp, #28]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #36]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #44]
	add	w8, w8, w9
	mov	w9, #55230                      ; =0xd7be
	movk	w9, #35164, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #10
	orr	w8, w9, w8, lsl #22
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #28]
	and	w9, w9, w10
	ldr	w10, [sp, #32]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #24]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #48]
	add	w8, w8, w9
	mov	w9, #4386                       ; =0x1122
	movk	w9, #27536, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #25
	orr	w8, w9, w8, lsl #7
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #32]
	and	w9, w9, w10
	ldr	w10, [sp, #36]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #28]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #52]
	add	w8, w8, w9
	mov	w9, #29075                      ; =0x7193
	movk	w9, #64920, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #20
	orr	w8, w9, w8, lsl #12
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #36]
	and	w9, w9, w10
	ldr	w10, [sp, #24]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #32]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #56]
	add	w8, w8, w9
	mov	w9, #17294                      ; =0x438e
	movk	w9, #42617, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #15
	orr	w8, w9, w8, lsl #17
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #24]
	and	w9, w9, w10
	ldr	w10, [sp, #28]
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #36]
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #60]
	add	w8, w8, w9
	mov	w9, #2081                       ; =0x821
	movk	w9, #18868, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #10
	orr	w8, w9, w8, lsl #22
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #24]
	and	w9, w9, w10
	ldr	w10, [sp, #28]
	ldr	w11, [sp, #24]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #4]
	add	w8, w8, w9
	mov	w9, #9570                       ; =0x2562
	movk	w9, #63006, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #27
	orr	w8, w9, w8, lsl #5
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #28]
	and	w9, w9, w10
	ldr	w10, [sp, #32]
	ldr	w11, [sp, #28]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #24]
	add	w8, w8, w9
	mov	w9, #45888                      ; =0xb340
	movk	w9, #49216, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #23
	orr	w8, w9, w8, lsl #9
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #32]
	and	w9, w9, w10
	ldr	w10, [sp, #36]
	ldr	w11, [sp, #32]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #44]
	add	w8, w8, w9
	mov	w9, #23121                      ; =0x5a51
	movk	w9, #9822, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #18
	orr	w8, w9, w8, lsl #14
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #36]
	and	w9, w9, w10
	ldr	w10, [sp, #24]
	ldr	w11, [sp, #36]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9]
	add	w8, w8, w9
	mov	w9, #51114                      ; =0xc7aa
	movk	w9, #59830, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #12
	orr	w8, w9, w8, lsl #20
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #24]
	and	w9, w9, w10
	ldr	w10, [sp, #28]
	ldr	w11, [sp, #24]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #20]
	add	w8, w8, w9
	mov	w9, #4189                       ; =0x105d
	movk	w9, #54831, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #27
	orr	w8, w9, w8, lsl #5
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #28]
	and	w9, w9, w10
	ldr	w10, [sp, #32]
	ldr	w11, [sp, #28]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #40]
	add	w8, w8, w9
	mov	w9, #5203                       ; =0x1453
	movk	w9, #580, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #23
	orr	w8, w9, w8, lsl #9
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #32]
	and	w9, w9, w10
	ldr	w10, [sp, #36]
	ldr	w11, [sp, #32]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #60]
	add	w8, w8, w9
	mov	w9, #59009                      ; =0xe681
	movk	w9, #55457, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #18
	orr	w8, w9, w8, lsl #14
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #36]
	and	w9, w9, w10
	ldr	w10, [sp, #24]
	ldr	w11, [sp, #36]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #16]
	add	w8, w8, w9
	mov	w9, #64456                      ; =0xfbc8
	movk	w9, #59347, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #12
	orr	w8, w9, w8, lsl #20
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #24]
	and	w9, w9, w10
	ldr	w10, [sp, #28]
	ldr	w11, [sp, #24]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #36]
	add	w8, w8, w9
	mov	w9, #52710                      ; =0xcde6
	movk	w9, #8673, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #27
	orr	w8, w9, w8, lsl #5
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #28]
	and	w9, w9, w10
	ldr	w10, [sp, #32]
	ldr	w11, [sp, #28]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #56]
	add	w8, w8, w9
	mov	w9, #2006                       ; =0x7d6
	movk	w9, #49975, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #23
	orr	w8, w9, w8, lsl #9
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #32]
	and	w9, w9, w10
	ldr	w10, [sp, #36]
	ldr	w11, [sp, #32]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #12]
	add	w8, w8, w9
	mov	w9, #3463                       ; =0xd87
	movk	w9, #62677, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #18
	orr	w8, w9, w8, lsl #14
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #36]
	and	w9, w9, w10
	ldr	w10, [sp, #24]
	ldr	w11, [sp, #36]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #32]
	add	w8, w8, w9
	mov	w9, #5357                       ; =0x14ed
	movk	w9, #17754, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #12
	orr	w8, w9, w8, lsl #20
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #24]
	and	w9, w9, w10
	ldr	w10, [sp, #28]
	ldr	w11, [sp, #24]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #52]
	add	w8, w8, w9
	mov	w9, #59653                      ; =0xe905
	movk	w9, #43491, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #27
	orr	w8, w9, w8, lsl #5
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #28]
	and	w9, w9, w10
	ldr	w10, [sp, #32]
	ldr	w11, [sp, #28]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #8]
	add	w8, w8, w9
	mov	w9, #41976                      ; =0xa3f8
	movk	w9, #64751, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #23
	orr	w8, w9, w8, lsl #9
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #32]
	and	w9, w9, w10
	ldr	w10, [sp, #36]
	ldr	w11, [sp, #32]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #28]
	add	w8, w8, w9
	mov	w9, #729                        ; =0x2d9
	movk	w9, #26479, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #18
	orr	w8, w9, w8, lsl #14
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #36]
	and	w9, w9, w10
	ldr	w10, [sp, #24]
	ldr	w11, [sp, #36]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	and	w10, w10, w11
	orr	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #48]
	add	w8, w8, w9
	mov	w9, #19594                      ; =0x4c8a
	movk	w9, #36138, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #12
	orr	w8, w9, w8, lsl #20
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #28]
	eor	w9, w9, w10
	ldr	w10, [sp, #24]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #20]
	mov	w10, #14658                     ; =0x3942
	movk	w10, #65530, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #28
	orr	w8, w9, w8, lsl #4
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #32]
	eor	w9, w9, w10
	ldr	w10, [sp, #28]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #32]
	mov	w10, #63105                     ; =0xf681
	movk	w10, #34673, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #21
	orr	w8, w9, w8, lsl #11
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #36]
	eor	w9, w9, w10
	ldr	w10, [sp, #32]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #44]
	mov	w10, #24866                     ; =0x6122
	movk	w10, #28061, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #16
	orr	w8, w9, w8, lsl #16
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #24]
	eor	w9, w9, w10
	ldr	w10, [sp, #36]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #56]
	mov	w10, #14348                     ; =0x380c
	movk	w10, #64997, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #9
	orr	w8, w9, w8, lsl #23
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #28]
	eor	w9, w9, w10
	ldr	w10, [sp, #24]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #4]
	mov	w10, #59972                     ; =0xea44
	movk	w10, #42174, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #28
	orr	w8, w9, w8, lsl #4
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #32]
	eor	w9, w9, w10
	ldr	w10, [sp, #28]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #16]
	mov	w10, #53161                     ; =0xcfa9
	movk	w10, #19422, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #21
	orr	w8, w9, w8, lsl #11
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #36]
	eor	w9, w9, w10
	ldr	w10, [sp, #32]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #28]
	mov	w10, #19296                     ; =0x4b60
	movk	w10, #63163, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #16
	orr	w8, w9, w8, lsl #16
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #24]
	eor	w9, w9, w10
	ldr	w10, [sp, #36]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #40]
	mov	w10, #48240                     ; =0xbc70
	movk	w10, #48831, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #9
	orr	w8, w9, w8, lsl #23
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #28]
	eor	w9, w9, w10
	ldr	w10, [sp, #24]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #52]
	mov	w10, #32454                     ; =0x7ec6
	movk	w10, #10395, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #28
	orr	w8, w9, w8, lsl #4
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #32]
	eor	w9, w9, w10
	ldr	w10, [sp, #28]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9]
	mov	w10, #10234                     ; =0x27fa
	movk	w10, #60065, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #21
	orr	w8, w9, w8, lsl #11
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #36]
	eor	w9, w9, w10
	ldr	w10, [sp, #32]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #12]
	mov	w10, #12421                     ; =0x3085
	movk	w10, #54511, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #16
	orr	w8, w9, w8, lsl #16
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #24]
	eor	w9, w9, w10
	ldr	w10, [sp, #36]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #24]
	mov	w10, #7429                      ; =0x1d05
	movk	w10, #1160, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #9
	orr	w8, w9, w8, lsl #23
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #28]
	eor	w9, w9, w10
	ldr	w10, [sp, #24]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #36]
	mov	w10, #53305                     ; =0xd039
	movk	w10, #55764, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #28
	orr	w8, w9, w8, lsl #4
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #32]
	eor	w9, w9, w10
	ldr	w10, [sp, #28]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #48]
	mov	w10, #39397                     ; =0x99e5
	movk	w10, #59099, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #21
	orr	w8, w9, w8, lsl #11
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #36]
	eor	w9, w9, w10
	ldr	w10, [sp, #32]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #60]
	mov	w10, #31992                     ; =0x7cf8
	movk	w10, #8098, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #16
	orr	w8, w9, w8, lsl #16
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #24]
	eor	w9, w9, w10
	ldr	w10, [sp, #36]
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #8]
	mov	w10, #22117                     ; =0x5665
	movk	w10, #50348, lsl #16
	add	w8, w8, w10
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #9
	orr	w8, w9, w8, lsl #23
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #32]
	ldr	w11, [sp, #24]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9]
	add	w8, w8, w9
	mov	w9, #8772                       ; =0x2244
	movk	w9, #62505, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #26
	orr	w8, w9, w8, lsl #6
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #36]
	ldr	w11, [sp, #28]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #28]
	add	w8, w8, w9
	mov	w9, #65431                      ; =0xff97
	movk	w9, #17194, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #22
	orr	w8, w9, w8, lsl #10
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #24]
	ldr	w11, [sp, #32]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #56]
	add	w8, w8, w9
	mov	w9, #9127                       ; =0x23a7
	movk	w9, #43924, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #17
	orr	w8, w9, w8, lsl #15
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #28]
	ldr	w11, [sp, #36]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #20]
	add	w8, w8, w9
	mov	w9, #41017                      ; =0xa039
	movk	w9, #64659, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #11
	orr	w8, w9, w8, lsl #21
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #32]
	ldr	w11, [sp, #24]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #48]
	add	w8, w8, w9
	mov	w9, #22979                      ; =0x59c3
	movk	w9, #25947, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #26
	orr	w8, w9, w8, lsl #6
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #36]
	ldr	w11, [sp, #28]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #12]
	add	w8, w8, w9
	mov	w9, #52370                      ; =0xcc92
	movk	w9, #36620, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #22
	orr	w8, w9, w8, lsl #10
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #24]
	ldr	w11, [sp, #32]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #40]
	add	w8, w8, w9
	mov	w9, #62589                      ; =0xf47d
	movk	w9, #65519, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #17
	orr	w8, w9, w8, lsl #15
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #28]
	ldr	w11, [sp, #36]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #4]
	add	w8, w8, w9
	mov	w9, #24017                      ; =0x5dd1
	movk	w9, #34180, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #11
	orr	w8, w9, w8, lsl #21
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #32]
	ldr	w11, [sp, #24]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #32]
	add	w8, w8, w9
	mov	w9, #32335                      ; =0x7e4f
	movk	w9, #28584, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #26
	orr	w8, w9, w8, lsl #6
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #36]
	ldr	w11, [sp, #28]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #60]
	add	w8, w8, w9
	mov	w9, #59104                      ; =0xe6e0
	movk	w9, #65068, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #22
	orr	w8, w9, w8, lsl #10
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #24]
	ldr	w11, [sp, #32]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #24]
	add	w8, w8, w9
	mov	w9, #17172                      ; =0x4314
	movk	w9, #41729, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #17
	orr	w8, w9, w8, lsl #15
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #28]
	ldr	w11, [sp, #36]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #52]
	add	w8, w8, w9
	mov	w9, #4513                       ; =0x11a1
	movk	w9, #19976, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #11
	orr	w8, w9, w8, lsl #21
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #28]
	ldr	w10, [sp, #32]
	ldr	w11, [sp, #24]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #16]
	add	w8, w8, w9
	mov	w9, #32386                      ; =0x7e82
	movk	w9, #63315, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #26
	orr	w8, w9, w8, lsl #6
	ldr	w9, [sp, #32]
	add	w8, w8, w9
	str	w8, [sp, #36]
	ldr	w8, [sp, #24]
	ldr	w9, [sp, #32]
	ldr	w10, [sp, #36]
	ldr	w11, [sp, #28]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #44]
	add	w8, w8, w9
	mov	w9, #62005                      ; =0xf235
	movk	w9, #48442, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #22
	orr	w8, w9, w8, lsl #10
	ldr	w9, [sp, #36]
	add	w8, w8, w9
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #36]
	ldr	w10, [sp, #24]
	ldr	w11, [sp, #32]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #8]
	add	w8, w8, w9
	mov	w9, #53947                      ; =0xd2bb
	movk	w9, #10967, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #17
	orr	w8, w9, w8, lsl #15
	ldr	w9, [sp, #24]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #24]
	ldr	w10, [sp, #28]
	ldr	w11, [sp, #36]
	mov	w12, #-1                        ; =0xffffffff
	eor	w11, w11, w12
	orr	w10, w10, w11
	eor	w9, w9, w10
	add	w8, w8, w9
	ldr	x9, [sp, #8]
	ldr	w9, [x9, #36]
	add	w8, w8, w9
	mov	w9, #54161                      ; =0xd391
	movk	w9, #60294, lsl #16
	add	w8, w8, w9
	str	w8, [sp, #20]
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #20]
	lsr	w9, w9, #11
	orr	w8, w9, w8, lsl #21
	ldr	w9, [sp, #28]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	x9, [sp, #48]
	ldr	w10, [x9, #8]
	add	w8, w10, w8
	str	w8, [x9, #8]
	ldr	w8, [sp, #32]
	ldr	x9, [sp, #48]
	ldr	w10, [x9, #12]
	add	w8, w10, w8
	str	w8, [x9, #12]
	ldr	w8, [sp, #28]
	ldr	x9, [sp, #48]
	ldr	w10, [x9, #16]
	add	w8, w10, w8
	str	w8, [x9, #16]
	ldr	w8, [sp, #24]
	ldr	x9, [sp, #48]
	ldr	w10, [x9, #20]
	add	w8, w10, w8
	str	w8, [x9, #20]
	ldur	x8, [x29, #-8]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	subs	x8, x9, x8
	b.ne	LBB4_4
	b	LBB4_5
LBB4_4:
	bl	___stack_chk_fail
LBB4_5:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #144
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @main.test
_main.test:
	.quad	l_.str
	.quad	l_.str.1
	.quad	l_.str.2
	.quad	l_.str.3
	.quad	l_.str.4
	.quad	l_.str.5
	.quad	l_.str.6

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.space	1

l_.str.1:                               ; @.str.1
	.asciz	"945399884.61923487334tuvga"

l_.str.2:                               ; @.str.2
	.asciz	"abc"

l_.str.3:                               ; @.str.3
	.asciz	"message digest"

l_.str.4:                               ; @.str.4
	.asciz	"abcdefghijklmnopqrstuvwxyz"

l_.str.5:                               ; @.str.5
	.asciz	"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"

l_.str.6:                               ; @.str.6
	.asciz	"12345678901234567890123456789012345678901234567890123456789012345678901234567890"

l_.str.7:                               ; @.str.7
	.asciz	"MD5 (\"%s\") = "

l_.str.8:                               ; @.str.8
	.asciz	"%02x"

l_.str.9:                               ; @.str.9
	.asciz	"\n"

	.section	__TEXT,__const
_md5_finish.pad:                        ; @md5_finish.pad
	.byte	128                             ; 0x80
	.space	63

	.section	__DATA,__data
	.p2align	4, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main
	.quad	Ltmp1
	.quad	Ltmp2
	.quad	Ltmp3
	.quad	Ltmp4
	.quad	Ltmp5
	.quad	Ltmp6
	.quad	Ltmp7
	.quad	Ltmp8

	.p2align	3, 0x0                          ; @arm_lite_block_table_md5_init
l_arm_lite_block_table_md5_init:
	.quad	_md5_init

	.p2align	4, 0x0                          ; @arm_lite_block_table_md5_append
l_arm_lite_block_table_md5_append:
	.quad	_md5_append
	.quad	Ltmp9
	.quad	Ltmp10
	.quad	Ltmp11
	.quad	Ltmp12
	.quad	Ltmp13
	.quad	Ltmp14
	.quad	Ltmp15
	.quad	Ltmp16
	.quad	Ltmp17
	.quad	Ltmp18
	.quad	Ltmp19
	.quad	Ltmp20
	.quad	Ltmp21
	.quad	Ltmp22
	.quad	Ltmp23
	.quad	Ltmp24
	.quad	Ltmp25

	.p2align	4, 0x0                          ; @arm_lite_block_table_md5_finish
l_arm_lite_block_table_md5_finish:
	.quad	_md5_finish
	.quad	Ltmp26
	.quad	Ltmp27
	.quad	Ltmp28
	.quad	Ltmp29
	.quad	Ltmp30
	.quad	Ltmp31
	.quad	Ltmp32
	.quad	Ltmp33

	.p2align	4, 0x0                          ; @arm_lite_block_table_md5_process
l_arm_lite_block_table_md5_process:
	.quad	_md5_process
	.quad	Ltmp34
	.quad	Ltmp35
	.quad	Ltmp36

.subsections_via_symbols
