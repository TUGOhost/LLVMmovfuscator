	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	wzr, [x29, #-4]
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
	adrp	x8, _b@PAGE
	add	x8, x8, _b@PAGEOFF
	ldr	w8, [x8]
	adrp	x9, _c@PAGE
	add	x9, x9, _c@PAGEOFF
	ldr	w9, [x9]
	sub	w8, w8, w9
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #3                         ; =0x3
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
	tbz	w8, #0, LBB0_3
Ltmp1:                                  ; Block address taken
; %bb.2:                                ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, _a@PAGE
	add	x8, x8, _a@PAGEOFF
	ldr	w8, [x8]
	mov	w9, #5                          ; =0x5
	sdiv	w8, w8, w9
	tst	wzr, #0x1
	csel	w8, wzr, w8, ne
	adrp	x9, _b@PAGE
	add	x9, x9, _b@PAGEOFF
	ldr	w9, [x9]
	add	w10, w9, #1
	adrp	x11, _b@PAGE
	add	x11, x11, _b@PAGEOFF
	str	w10, [x11]
	sxtw	x9, w9
	adrp	x10, _f@PAGE
	add	x10, x10, _f@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	str	w8, [x9]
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
Ltmp2:                                  ; Block address taken
LBB0_3:
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #4                         ; =0x4
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp3:                                  ; Block address taken
LBB0_4:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_6 Depth 2
	adrp	x8, _d@PAGE
	add	x8, x8, _d@PAGEOFF
	str	wzr, [x8]
	adrp	x8, _c@PAGE
	add	x8, x8, _c@PAGEOFF
	ldr	w8, [x8]
	lsl	w8, w8, #1
	adrp	x9, _g@PAGE
	add	x9, x9, _g@PAGEOFF
	str	w8, [x9]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #11                        ; =0xb
	mov	w15, #5                         ; =0x5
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
	tbz	w8, #0, LBB0_11
Ltmp4:                                  ; Block address taken
; %bb.5:                                ;   in Loop: Header=BB0_4 Depth=1
	adrp	x8, _c@PAGE
	add	x8, x8, _c@PAGEOFF
	ldr	w8, [x8]
	adrp	x9, _b@PAGE
	add	x9, x9, _b@PAGEOFF
	str	w8, [x9]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #6                         ; =0x6
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp5:                                  ; Block address taken
LBB0_6:                                 ;   Parent Loop BB0_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	adrp	x8, _b@PAGE
	add	x8, x8, _b@PAGEOFF
	ldrsw	x8, [x8]
	adrp	x9, _f@PAGE
	add	x9, x9, _f@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	adrp	x9, _a@PAGE
	add	x9, x9, _a@PAGEOFF
	ldr	w9, [x9]
	adrp	x10, _d@PAGE
	add	x10, x10, _d@PAGEOFF
	ldr	w10, [x10]
	madd	w8, w8, w9, w10
	adrp	x9, _d@PAGE
	add	x9, x9, _d@PAGEOFF
	str	w8, [x9]
	adrp	x8, _d@PAGE
	add	x8, x8, _d@PAGEOFF
	ldr	w8, [x8]
	adrp	x9, _g@PAGE
	add	x9, x9, _g@PAGEOFF
	ldr	w9, [x9]
	sub	w9, w9, #1
	adrp	x10, _g@PAGE
	add	x10, x10, _g@PAGEOFF
	str	w9, [x10]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	adrp	x9, _b@PAGE
	add	x9, x9, _b@PAGEOFF
	ldrsw	x9, [x9]
	adrp	x10, _f@PAGE
	add	x10, x10, _f@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	str	w8, [x9]
	adrp	x8, _g@PAGE
	add	x8, x8, _g@PAGEOFF
	ldr	w8, [x8]
	sub	w9, w8, #1
	adrp	x10, _g@PAGE
	add	x10, x10, _g@PAGEOFF
	str	w9, [x10]
	adrp	x9, _d@PAGE
	add	x9, x9, _d@PAGEOFF
	ldr	w9, [x9]
	cmp	w8, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w8, w11, w8, ne
	sdiv	w8, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	adrp	x9, _d@PAGE
	add	x9, x9, _d@PAGEOFF
	str	w8, [x9]
	adrp	x8, _b@PAGE
	add	x8, x8, _b@PAGEOFF
	ldr	w8, [x8]
	sub	w8, w8, #1
	adrp	x9, _b@PAGE
	add	x9, x9, _b@PAGEOFF
	str	w8, [x9]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #9                         ; =0x9
	mov	w15, #7                         ; =0x7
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
	tbz	w8, #0, LBB0_9
Ltmp6:                                  ; Block address taken
; %bb.7:                                ;   in Loop: Header=BB0_6 Depth=2
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #8                         ; =0x8
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp7:                                  ; Block address taken
; %bb.8:                                ;   in Loop: Header=BB0_6 Depth=2
	adrp	x8, _b@PAGE
	add	x8, x8, _b@PAGEOFF
	ldr	w8, [x8]
	adrp	x9, _d@PAGE
	add	x9, x9, _d@PAGEOFF
	ldr	w9, [x9]
	mul	w8, w9, w8
	adrp	x9, _d@PAGE
	add	x9, x9, _d@PAGEOFF
	str	w8, [x9]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #6                         ; =0x6
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_6
Ltmp8:                                  ; Block address taken
LBB0_9:                                 ;   in Loop: Header=BB0_4 Depth=1
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #10                        ; =0xa
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp9:                                  ; Block address taken
; %bb.10:                               ;   in Loop: Header=BB0_4 Depth=1
	adrp	x8, _c@PAGE
	add	x8, x8, _c@PAGEOFF
	ldr	w8, [x8]
	sub	w8, w8, #14
	adrp	x9, _c@PAGE
	add	x9, x9, _c@PAGEOFF
	str	w8, [x9]
	adrp	x8, _e@PAGE
	add	x8, x8, _e@PAGEOFF
	ldr	w8, [x8]
	adrp	x9, _d@PAGE
	add	x9, x9, _d@PAGEOFF
	ldr	w9, [x9]
	adrp	x10, _a@PAGE
	add	x10, x10, _a@PAGEOFF
	ldr	w10, [x10]
	cmp	w10, #0
	cset	w11, eq
	mov	w12, #1                         ; =0x1
	tst	w11, #0x1
	csel	w10, w12, w10, ne
	sdiv	w9, w9, w10
	tst	w11, #0x1
	csel	w9, wzr, w9, ne
	add	w8, w8, w9
	str	x8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	adrp	x8, _d@PAGE
	add	x8, x8, _d@PAGEOFF
	ldr	w8, [x8]
	adrp	x9, _a@PAGE
	add	x9, x9, _a@PAGEOFF
	ldr	w9, [x9]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	adrp	x9, _e@PAGE
	add	x9, x9, _e@PAGEOFF
	str	w8, [x9]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #4                         ; =0x4
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_4
Ltmp10:                                 ; Block address taken
LBB0_11:
	ldur	w0, [x29, #-4]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #32
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__data
	.globl	_a                              ; @a
	.p2align	2, 0x0
_a:
	.long	10000                           ; 0x2710

	.globl	_c                              ; @c
	.p2align	2, 0x0
_c:
	.long	8400                            ; 0x20d0

	.globl	_b                              ; @b
.zerofill __DATA,__common,_b,4,2
	.globl	_f                              ; @f
.zerofill __DATA,__common,_f,33604,2
	.globl	_d                              ; @d
.zerofill __DATA,__common,_d,4,2
	.globl	_g                              ; @g
.zerofill __DATA,__common,_g,4,2
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"%.4d\n"

	.globl	_e                              ; @e
.zerofill __DATA,__common,_e,4,2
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

.subsections_via_symbols
