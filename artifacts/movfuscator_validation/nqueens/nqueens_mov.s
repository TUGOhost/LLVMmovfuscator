	.section	__TEXT,__text,regular,pure_instructions
	.globl	_solve                          ; -- Begin function solve
	.p2align	2
_solve:                                 ; @solve
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	w0, [x29, #-12]
	stur	w1, [x29, #-16]
	str	x2, [sp, #24]
	ldur	w8, [x29, #-16]
	ldur	w9, [x29, #-12]
	cmp	w8, w9
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #13                        ; =0xd
	mov	w15, #1                         ; =0x1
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
	tbz	w8, #0, LBB0_13
Ltmp0:                                  ; Block address taken
; %bb.1:
	adrp	x8, _count@PAGE
	add	x8, x8, _count@PAGEOFF
	ldr	w8, [x8]
	add	w8, w8, #1
	adrp	x9, _count@PAGE
	add	x9, x9, _count@PAGEOFF
	str	w8, [x9]
	str	x8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	str	wzr, [sp, #20]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp1:                                  ; Block address taken
LBB0_2:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_4 Depth 2
	ldr	w8, [sp, #20]
	ldur	w9, [x29, #-12]
	cmp	w8, w9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #12                        ; =0xc
	mov	w15, #3                         ; =0x3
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
Ltmp2:                                  ; Block address taken
; %bb.3:                                ;   in Loop: Header=BB0_2 Depth=1
	str	wzr, [sp, #16]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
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
LBB0_4:                                 ;   Parent Loop BB0_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	w8, [sp, #16]
	ldur	w9, [x29, #-12]
	cmp	w8, w9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #10                        ; =0xa
	mov	w15, #5                         ; =0x5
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
Ltmp4:                                  ; Block address taken
; %bb.5:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	w8, [sp, #16]
	ldr	x9, [sp, #24]
	ldrsw	x10, [sp, #20]
	mov	x11, #4                         ; =0x4
	madd	x9, x10, x11, x9
	ldr	w9, [x9]
	cmp	w8, w9
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #7                         ; =0x7
	mov	w15, #6                         ; =0x6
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
	tbz	w8, #0, LBB0_7
Ltmp5:                                  ; Block address taken
; %bb.6:                                ;   in Loop: Header=BB0_4 Depth=2
	mov	w8, #81                         ; =0x51
	stur	w8, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #8                         ; =0x8
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_8
Ltmp6:                                  ; Block address taken
LBB0_7:                                 ;   in Loop: Header=BB0_4 Depth=2
	ldr	w8, [sp, #20]
	ldr	w9, [sp, #16]
	add	w8, w8, w9
	and	w8, w8, #0x1
	cmp	w8, #0
	cset	w8, ne
	mov	w9, #32                         ; =0x20
	mov	w10, #46                        ; =0x2e
	tst	w8, #0x1
	csel	w8, w9, w10, ne
	stur	w8, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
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
LBB0_8:                                 ;   in Loop: Header=BB0_4 Depth=2
	ldur	w0, [x29, #-4]
	bl	_putchar
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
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
; %bb.9:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	w8, [sp, #16]
	add	w8, w8, #1
	str	w8, [sp, #16]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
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
Ltmp9:                                  ; Block address taken
LBB0_10:                                ;   in Loop: Header=BB0_2 Depth=1
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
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
; %bb.11:                               ;   in Loop: Header=BB0_2 Depth=1
	ldr	w8, [sp, #20]
	add	w8, w8, #1
	str	w8, [sp, #20]
	mov	w0, #10                         ; =0xa
	bl	_putchar
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_2
Ltmp11:                                 ; Block address taken
LBB0_12:
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #27                        ; =0x1b
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_28
Ltmp12:                                 ; Block address taken
LBB0_13:
	str	wzr, [sp, #20]
	str	wzr, [sp, #16]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #14                        ; =0xe
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp13:                                 ; Block address taken
LBB0_14:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_16 Depth 2
	ldr	w8, [sp, #20]
	ldur	w9, [x29, #-12]
	cmp	w8, w9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #27                        ; =0x1b
	mov	w15, #15                        ; =0xf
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
	tbz	w8, #0, LBB0_27
Ltmp14:                                 ; Block address taken
; %bb.15:                               ;   in Loop: Header=BB0_14 Depth=1
	str	wzr, [sp, #16]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #16                        ; =0x10
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp15:                                 ; Block address taken
LBB0_16:                                ;   Parent Loop BB0_14 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	w8, [sp, #16]
	ldur	w9, [x29, #-16]
	cmp	w8, w9
	cset	w8, lt
	sturb	wzr, [x29, #-6]
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #20                        ; =0x14
	mov	w15, #17                        ; =0x11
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
	tbz	w8, #0, LBB0_20
Ltmp16:                                 ; Block address taken
; %bb.17:                               ;   in Loop: Header=BB0_16 Depth=2
	ldr	x8, [sp, #24]
	ldrsw	x9, [sp, #16]
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	ldr	w8, [x8]
	ldr	w9, [sp, #20]
	cmp	w8, w9
	cset	w8, eq
	mov	w9, #1                          ; =0x1
	and	w9, w9, #0x1
	sturb	w9, [x29, #-5]
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #18                        ; =0x12
	mov	w15, #19                        ; =0x13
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
	tbnz	w8, #0, LBB0_19
Ltmp17:                                 ; Block address taken
; %bb.18:                               ;   in Loop: Header=BB0_16 Depth=2
	ldr	x8, [sp, #24]
	ldrsw	x9, [sp, #16]
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	ldr	w8, [x8]
	ldr	w9, [sp, #20]
	sub	w8, w8, w9
	subs	w9, w8, #0
	cneg	w8, w8, mi
	ldur	w9, [x29, #-16]
	ldr	w10, [sp, #16]
	sub	w9, w9, w10
	cmp	w8, w9
	cset	w8, eq
	and	w8, w8, #0x1
	sturb	w8, [x29, #-5]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #19                        ; =0x13
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp18:                                 ; Block address taken
LBB0_19:                                ;   in Loop: Header=BB0_16 Depth=2
	ldurb	w8, [x29, #-5]
	and	w8, w8, #0x1
	eor	w8, w8, #0x1
	and	w8, w8, #0x1
	sturb	w8, [x29, #-6]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #20                        ; =0x14
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp19:                                 ; Block address taken
LBB0_20:                                ;   in Loop: Header=BB0_16 Depth=2
	ldurb	w8, [x29, #-6]
	and	w8, w8, #0x1
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #23                        ; =0x17
	mov	w15, #21                        ; =0x15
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
	tbz	w8, #0, LBB0_23
Ltmp20:                                 ; Block address taken
; %bb.21:                               ;   in Loop: Header=BB0_16 Depth=2
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #22                        ; =0x16
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp21:                                 ; Block address taken
; %bb.22:                               ;   in Loop: Header=BB0_16 Depth=2
	ldr	w8, [sp, #16]
	add	w8, w8, #1
	str	w8, [sp, #16]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #16                        ; =0x10
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_16
Ltmp22:                                 ; Block address taken
LBB0_23:                                ;   in Loop: Header=BB0_14 Depth=1
	ldr	w8, [sp, #16]
	ldur	w9, [x29, #-16]
	cmp	w8, w9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #25                        ; =0x19
	mov	w15, #24                        ; =0x18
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
	tbz	w8, #0, LBB0_25
Ltmp23:                                 ; Block address taken
; %bb.24:                               ;   in Loop: Header=BB0_14 Depth=1
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #26                        ; =0x1a
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_26
Ltmp24:                                 ; Block address taken
LBB0_25:                                ;   in Loop: Header=BB0_14 Depth=1
	ldr	w8, [sp, #20]
	ldr	x9, [sp, #24]
	ldursw	x10, [x29, #-16]
	mov	x11, #4                         ; =0x4
	madd	x9, x10, x11, x9
	str	w8, [x9]
	ldur	w0, [x29, #-12]
	ldur	w8, [x29, #-16]
	add	w1, w8, #1
	ldr	x2, [sp, #24]
	bl	_solve
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #26                        ; =0x1a
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp25:                                 ; Block address taken
LBB0_26:                                ;   in Loop: Header=BB0_14 Depth=1
	ldr	w8, [sp, #20]
	add	w8, w8, #1
	str	w8, [sp, #20]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #14                        ; =0xe
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_14
LBB0_27:                                ; %.loopexit
	b	LBB0_28
Ltmp26:                                 ; Block address taken
LBB0_28:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #64
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #464
	stp	x28, x27, [sp, #432]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #448]            ; 16-byte Folded Spill
	add	x29, sp, #448
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w27, -24
	.cfi_offset w28, -32
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	str	wzr, [sp, #20]
	str	w0, [sp, #16]
	str	x1, [sp, #8]
	ldr	w8, [sp, #16]
	cmp	w8, #1
	cset	w8, le
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #1                         ; =0x1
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
	tbnz	w8, #0, LBB1_2
Ltmp27:                                 ; Block address taken
; %bb.1:
	ldr	x8, [sp, #8]
	ldr	x0, [x8, #8]
	bl	_atoi
	str	w0, [sp, #16]
	cmp	w0, #0
	cset	w8, le
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #3                         ; =0x3
	mov	w15, #2                         ; =0x2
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
	tbz	w8, #0, LBB1_3
Ltmp28:                                 ; Block address taken
LBB1_2:
	mov	w8, #8                          ; =0x8
	str	w8, [sp, #16]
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
Ltmp29:                                 ; Block address taken
LBB1_3:
	ldr	w0, [sp, #16]
	mov	w1, #0                          ; =0x0
	add	x2, sp, #24
	bl	_solve
	ldr	w0, [sp, #20]
	ldur	x8, [x29, #-24]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	subs	x8, x9, x8
	b.ne	LBB1_4
	b	LBB1_5
LBB1_4:
	bl	___stack_chk_fail
LBB1_5:
	ldp	x29, x30, [sp, #448]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #432]            ; 16-byte Folded Reload
	add	sp, sp, #464
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_count                          ; @count
.zerofill __DATA,__common,_count,4,2
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"\nNo. %d\n-----\n"

	.section	__DATA,__data
	.p2align	4, 0x0                          ; @arm_lite_block_table_solve
l_arm_lite_block_table_solve:
	.quad	_solve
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
	.quad	Ltmp26

	.p2align	4, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main
	.quad	Ltmp27
	.quad	Ltmp28
	.quad	Ltmp29

.subsections_via_symbols
