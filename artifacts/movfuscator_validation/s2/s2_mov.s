	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	sub	sp, sp, #1, lsl #12             ; =4096
	sub	sp, sp, #1616
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w27, -24
	.cfi_offset w28, -32
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	str	wzr, [sp, #44]
	mov	w8, #1000                       ; =0x3e8
	str	w8, [sp, #40]
	str	wzr, [sp, #36]
	mov	w8, #1413                       ; =0x585
	str	w8, [sp, #32]
	mov	w8, #800                        ; =0x320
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
Ltmp0:                                  ; Block address taken
LBB0_1:                                 ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	cmp	w8, w9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #4                         ; =0x4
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
	tbz	w8, #0, LBB0_4
Ltmp1:                                  ; Block address taken
; %bb.2:                                ;   in Loop: Header=BB0_1 Depth=1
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
Ltmp2:                                  ; Block address taken
; %bb.3:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #36]
	add	w9, w8, #1
	str	w9, [sp, #36]
	sxtw	x8, w8
	add	x9, sp, #48
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	mov	w9, #14                         ; =0xe
	str	w9, [x8]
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
Ltmp3:                                  ; Block address taken
LBB0_4:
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
Ltmp4:                                  ; Block address taken
LBB0_5:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_7 Depth 2
	ldr	w8, [sp, #24]
	sub	w9, w8, #1
	str	w9, [sp, #24]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #12                        ; =0xc
	mov	w15, #6                         ; =0x6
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
	tbz	w8, #0, LBB0_12
Ltmp5:                                  ; Block address taken
; %bb.6:                                ;   in Loop: Header=BB0_5 Depth=1
	str	wzr, [sp, #28]
	ldr	w8, [sp, #32]
	str	w8, [sp, #20]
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
Ltmp6:                                  ; Block address taken
LBB0_7:                                 ;   Parent Loop BB0_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	w8, [sp, #20]
	sub	w8, w8, #1
	str	w8, [sp, #20]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #10                        ; =0xa
	mov	w15, #8                         ; =0x8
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
	tbz	w8, #0, LBB0_10
Ltmp7:                                  ; Block address taken
; %bb.8:                                ;   in Loop: Header=BB0_7 Depth=2
	ldrsw	x8, [sp, #20]
	add	x9, sp, #48
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #40]
	ldr	w10, [sp, #28]
	madd	w8, w8, w9, w10
	str	w8, [sp, #28]
	ldr	w9, [sp, #20]
	mov	w10, #100                       ; =0x64
	mul	w9, w10, w9
	str	w9, [sp, #36]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	ldrsw	x9, [sp, #20]
	add	x10, sp, #48
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	str	w8, [x9]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #9                         ; =0x9
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp8:                                  ; Block address taken
; %bb.9:                                ;   in Loop: Header=BB0_7 Depth=2
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #28]
	cmp	w8, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w8, w11, w8, ne
	sdiv	w8, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	str	w8, [sp, #28]
	ldr	w8, [sp, #20]
	lsl	w8, w8, #1
	sub	w8, w8, #1
	ldr	w9, [sp, #28]
	mul	w8, w9, w8
	str	w8, [sp, #28]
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
	b	LBB0_7
Ltmp9:                                  ; Block address taken
LBB0_10:                                ;   in Loop: Header=BB0_5 Depth=1
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #11                        ; =0xb
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp10:                                 ; Block address taken
; %bb.11:                               ;   in Loop: Header=BB0_5 Depth=1
	ldr	w8, [sp, #48]
	ldr	w9, [sp, #40]
	ldr	w10, [sp, #28]
	madd	w8, w8, w9, w10
	str	w8, [sp, #28]
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #40]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w8, w8, w9
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	str	x8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #40]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	str	w8, [sp, #48]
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
	b	LBB0_5
Ltmp11:                                 ; Block address taken
LBB0_12:
	ldr	w0, [sp, #44]
	ldur	x8, [x29, #-24]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	subs	x8, x9, x8
	b.ne	LBB0_13
	b	LBB0_14
LBB0_13:
	bl	___stack_chk_fail
LBB0_14:
	add	sp, sp, #1, lsl #12             ; =4096
	add	sp, sp, #1616
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #32             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"%.3d\n"

	.section	__DATA,__data
	.p2align	4, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main
	.quad	Ltmp0
	.quad	Ltmp1
	.quad	Ltmp2
	.quad	Ltmp3
	.quad	Ltmp4
	.quad	Ltmp5
	.quad	Ltmp6
	.quad	Ltmp7
	.quad	Ltmp8
	.quad	Ltmp9
	.quad	Ltmp10
	.quad	Ltmp11

.subsections_via_symbols
