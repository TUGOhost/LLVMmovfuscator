	.section	__TEXT,__text,regular,pure_instructions
	.globl	_init_board                     ; -- Begin function init_board
	.p2align	2
_init_board:                            ; @init_board
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	w0, [x29, #-8]
	stur	w1, [x29, #-12]
	stur	x2, [x29, #-24]
	str	x3, [sp, #32]
	ldur	w8, [x29, #-8]
	add	w8, w8, #4
	str	w8, [sp, #8]
	ldur	w8, [x29, #-12]
	add	w8, w8, #4
	str	w8, [sp, #4]
	ldur	x8, [x29, #-24]
	ldrsw	x9, [sp, #4]
	mov	x10, #8                         ; =0x8
	madd	x8, x9, x10, x8
	ldur	x9, [x29, #-24]
	str	x8, [x9]
	ldur	x8, [x29, #-24]
	ldr	x8, [x8]
	add	x8, x8, #2
	ldr	x9, [sp, #32]
	str	x8, [x9]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #28]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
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
	ldr	w8, [sp, #28]
	ldr	w9, [sp, #4]
	cmp	w8, w9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_init_board@PAGE
	add	x13, x13, l_arm_lite_block_table_init_board@PAGEOFF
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
	ldur	x8, [x29, #-24]
	ldr	w9, [sp, #28]
	sub	w9, w9, #1
	sxtw	x9, w9
	mov	x10, #8                         ; =0x8
	madd	x8, x9, x10, x8
	ldr	x8, [x8]
	ldrsw	x9, [sp, #8]
	add	x8, x8, x9
	ldur	x9, [x29, #-24]
	ldrsw	x10, [sp, #28]
	mov	x11, #8                         ; =0x8
	madd	x9, x10, x11, x9
	str	x8, [x9]
	ldur	x8, [x29, #-24]
	ldrsw	x9, [sp, #28]
	mov	x10, #8                         ; =0x8
	madd	x8, x9, x10, x8
	ldr	x8, [x8]
	add	x8, x8, #2
	ldr	x9, [sp, #32]
	ldrsw	x10, [sp, #28]
	mov	x11, #8                         ; =0x8
	madd	x9, x10, x11, x9
	str	x8, [x9]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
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
	ldr	w8, [sp, #28]
	add	w8, w8, #1
	str	w8, [sp, #28]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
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
	ldur	x8, [x29, #-24]
	ldr	x0, [x8]
	ldr	w8, [sp, #8]
	ldr	w9, [sp, #4]
	mul	w8, w8, w9
	sxtw	x2, w8
	mov	w1, #255                        ; =0xff
	mov	x3, #-1                         ; =0xffffffffffffffff
	bl	___memset_chk
	str	wzr, [sp, #28]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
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
                                        ;       Child Loop BB0_9 Depth 3
	ldr	w8, [sp, #28]
	ldur	w9, [x29, #-12]
	cmp	w8, w9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_init_board@PAGE
	add	x13, x13, l_arm_lite_block_table_init_board@PAGEOFF
	mov	w14, #22                        ; =0x16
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
	tbz	w8, #0, LBB0_22
Ltmp5:                                  ; Block address taken
; %bb.6:                                ;   in Loop: Header=BB0_5 Depth=1
	str	wzr, [sp, #24]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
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
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_9 Depth 3
	ldr	w8, [sp, #24]
	ldur	w9, [x29, #-8]
	cmp	w8, w9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_init_board@PAGE
	add	x13, x13, l_arm_lite_block_table_init_board@PAGEOFF
	mov	w14, #20                        ; =0x14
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
	tbz	w8, #0, LBB0_20
Ltmp7:                                  ; Block address taken
; %bb.8:                                ;   in Loop: Header=BB0_7 Depth=2
	str	wzr, [sp, #20]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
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
LBB0_9:                                 ;   Parent Loop BB0_5 Depth=1
                                        ;     Parent Loop BB0_7 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	w8, [sp, #20]
	cmp	w8, #8
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_init_board@PAGE
	add	x13, x13, l_arm_lite_block_table_init_board@PAGEOFF
	mov	w14, #18                        ; =0x12
	mov	w15, #10                        ; =0xa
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
	tbz	w8, #0, LBB0_18
Ltmp9:                                  ; Block address taken
; %bb.10:                               ;   in Loop: Header=BB0_9 Depth=3
	ldr	w8, [sp, #24]
	ldrsw	x9, [sp, #20]
	adrp	x10, _dx@PAGE
	add	x10, x10, _dx@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	add	w8, w8, w9
	str	w8, [sp, #16]
	ldr	w8, [sp, #28]
	ldrsw	x9, [sp, #20]
	adrp	x10, _dy@PAGE
	add	x10, x10, _dy@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	add	w8, w8, w9
	str	w8, [sp, #12]
	ldr	x8, [sp, #32]
	ldr	w9, [sp, #28]
	add	w9, w9, #2
	sxtw	x9, w9
	mov	x10, #8                         ; =0x8
	madd	x8, x9, x10, x8
	ldr	x8, [x8]
	ldrsw	x9, [sp, #24]
	add	x8, x8, x9
	ldrb	w8, [x8]
	cmp	w8, #255
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_init_board@PAGE
	add	x13, x13, l_arm_lite_block_table_init_board@PAGEOFF
	mov	w14, #12                        ; =0xc
	mov	w15, #11                        ; =0xb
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
	tbz	w8, #0, LBB0_12
Ltmp10:                                 ; Block address taken
; %bb.11:                               ;   in Loop: Header=BB0_9 Depth=3
	ldr	x8, [sp, #32]
	ldr	w9, [sp, #28]
	add	w9, w9, #2
	sxtw	x9, w9
	mov	x10, #8                         ; =0x8
	madd	x8, x9, x10, x8
	ldr	x8, [x8]
	ldrsw	x9, [sp, #24]
	add	x8, x8, x9
	strb	wzr, [x8]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
	mov	w12, #12                        ; =0xc
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp11:                                 ; Block address taken
LBB0_12:                                ;   in Loop: Header=BB0_9 Depth=3
	ldr	w8, [sp, #16]
	cmp	w8, #0
	cset	w8, ge
	sturb	wzr, [x29, #-1]
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_init_board@PAGE
	add	x13, x13, l_arm_lite_block_table_init_board@PAGEOFF
	mov	w14, #16                        ; =0x10
	mov	w15, #13                        ; =0xd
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
	tbz	w8, #0, LBB0_16
Ltmp12:                                 ; Block address taken
; %bb.13:                               ;   in Loop: Header=BB0_9 Depth=3
	ldr	w8, [sp, #16]
	ldur	w9, [x29, #-8]
	cmp	w8, w9
	cset	w8, lt
	sturb	wzr, [x29, #-1]
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_init_board@PAGE
	add	x13, x13, l_arm_lite_block_table_init_board@PAGEOFF
	mov	w14, #16                        ; =0x10
	mov	w15, #14                        ; =0xe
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
	tbz	w8, #0, LBB0_16
Ltmp13:                                 ; Block address taken
; %bb.14:                               ;   in Loop: Header=BB0_9 Depth=3
	ldr	w8, [sp, #12]
	cmp	w8, #0
	cset	w8, ge
	sturb	wzr, [x29, #-1]
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_init_board@PAGE
	add	x13, x13, l_arm_lite_block_table_init_board@PAGEOFF
	mov	w14, #16                        ; =0x10
	mov	w15, #15                        ; =0xf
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
	tbz	w8, #0, LBB0_16
Ltmp14:                                 ; Block address taken
; %bb.15:                               ;   in Loop: Header=BB0_9 Depth=3
	ldr	w8, [sp, #12]
	ldur	w9, [x29, #-12]
	cmp	w8, w9
	cset	w8, lt
	and	w8, w8, #0x1
	sturb	w8, [x29, #-1]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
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
LBB0_16:                                ;   in Loop: Header=BB0_9 Depth=3
	ldurb	w8, [x29, #-1]
	and	w8, w8, #0x1
	ldr	x9, [sp, #32]
	ldr	w10, [sp, #28]
	add	w10, w10, #2
	sxtw	x10, w10
	mov	x11, #8                         ; =0x8
	madd	x9, x10, x11, x9
	ldr	x9, [x9]
	ldrsw	x10, [sp, #24]
	add	x9, x9, x10
	ldrb	w10, [x9]
	add	w8, w10, w8
	strb	w8, [x9]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
	mov	w12, #17                        ; =0x11
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp16:                                 ; Block address taken
; %bb.17:                               ;   in Loop: Header=BB0_9 Depth=3
	ldr	w8, [sp, #20]
	add	w8, w8, #1
	str	w8, [sp, #20]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
	mov	w12, #9                         ; =0x9
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_9
Ltmp17:                                 ; Block address taken
LBB0_18:                                ;   in Loop: Header=BB0_7 Depth=2
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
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
; %bb.19:                               ;   in Loop: Header=BB0_7 Depth=2
	ldr	w8, [sp, #24]
	add	w8, w8, #1
	str	w8, [sp, #24]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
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
Ltmp19:                                 ; Block address taken
LBB0_20:                                ;   in Loop: Header=BB0_5 Depth=1
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
	mov	w12, #21                        ; =0x15
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp20:                                 ; Block address taken
; %bb.21:                               ;   in Loop: Header=BB0_5 Depth=1
	ldr	w8, [sp, #28]
	add	w8, w8, #1
	str	w8, [sp, #28]
	adrp	x8, l_arm_lite_block_table_init_board@PAGE
	add	x8, x8, l_arm_lite_block_table_init_board@PAGEOFF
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
Ltmp21:                                 ; Block address taken
LBB0_22:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_walk_board                     ; -- Begin function walk_board
	.p2align	2
_walk_board:                            ; @walk_board
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	w0, [x29, #-4]
	stur	w1, [x29, #-8]
	stur	w2, [x29, #-12]
	stur	w3, [x29, #-16]
	stur	x4, [x29, #-24]
	str	wzr, [sp, #20]
	ldur	w8, [x29, #-16]
	add	w8, w8, #1
	ldur	w9, [x29, #-12]
	mov	w10, #1                         ; =0x1
	add	w9, w10, w9, lsl #1
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	adrp	x8, l_arm_lite_block_table_walk_board@PAGE
	add	x8, x8, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w12, #1                         ; =0x1
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp22:                                 ; Block address taken
LBB1_1:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_2 Depth 2
                                        ;     Child Loop BB1_6 Depth 2
	ldur	x8, [x29, #-24]
	ldursw	x9, [x29, #-16]
	mov	x10, #8                         ; =0x8
	madd	x8, x9, x10, x8
	ldr	x8, [x8]
	ldursw	x9, [x29, #-12]
	add	x8, x8, x9
	mov	w9, #255                        ; =0xff
	strb	w9, [x8]
	stur	wzr, [x29, #-28]
	adrp	x8, l_arm_lite_block_table_walk_board@PAGE
	add	x8, x8, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w12, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp23:                                 ; Block address taken
LBB1_2:                                 ;   Parent Loop BB1_1 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldur	w8, [x29, #-28]
	cmp	w8, #8
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_walk_board@PAGE
	add	x13, x13, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w14, #5                         ; =0x5
	mov	w15, #3                         ; =0x3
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
	tbz	w8, #0, LBB1_5
Ltmp24:                                 ; Block address taken
; %bb.3:                                ;   in Loop: Header=BB1_2 Depth=2
	ldur	x8, [x29, #-24]
	ldur	w9, [x29, #-16]
	ldursw	x10, [x29, #-28]
	adrp	x11, _dy@PAGE
	add	x11, x11, _dy@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	add	w9, w9, w10
	sxtw	x9, w9
	mov	x10, #8                         ; =0x8
	madd	x8, x9, x10, x8
	ldr	x8, [x8]
	ldur	w9, [x29, #-12]
	ldursw	x10, [x29, #-28]
	adrp	x11, _dx@PAGE
	add	x11, x11, _dx@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	add	w9, w9, w10
	sxtw	x9, w9
	add	x8, x8, x9
	ldrb	w9, [x8]
	sxtb	w9, w9
	sub	w9, w9, #1
	strb	w9, [x8]
	adrp	x8, l_arm_lite_block_table_walk_board@PAGE
	add	x8, x8, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w12, #4                         ; =0x4
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp25:                                 ; Block address taken
; %bb.4:                                ;   in Loop: Header=BB1_2 Depth=2
	ldur	w8, [x29, #-28]
	add	w8, w8, #1
	stur	w8, [x29, #-28]
	adrp	x8, l_arm_lite_block_table_walk_board@PAGE
	add	x8, x8, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w12, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_2
Ltmp26:                                 ; Block address taken
LBB1_5:                                 ;   in Loop: Header=BB1_1 Depth=1
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #24]
	stur	wzr, [x29, #-28]
	adrp	x8, l_arm_lite_block_table_walk_board@PAGE
	add	x8, x8, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w12, #6                         ; =0x6
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp27:                                 ; Block address taken
LBB1_6:                                 ;   Parent Loop BB1_1 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldur	w8, [x29, #-28]
	cmp	w8, #8
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_walk_board@PAGE
	add	x13, x13, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w14, #11                        ; =0xb
	mov	w15, #7                         ; =0x7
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
	tbz	w8, #0, LBB1_11
Ltmp28:                                 ; Block address taken
; %bb.7:                                ;   in Loop: Header=BB1_6 Depth=2
	ldur	x8, [x29, #-24]
	ldur	w9, [x29, #-16]
	ldursw	x10, [x29, #-28]
	adrp	x11, _dy@PAGE
	add	x11, x11, _dy@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	add	w9, w9, w10
	sxtw	x9, w9
	mov	x10, #8                         ; =0x8
	madd	x8, x9, x10, x8
	ldr	x8, [x8]
	ldur	w9, [x29, #-12]
	ldursw	x10, [x29, #-28]
	adrp	x11, _dx@PAGE
	add	x11, x11, _dx@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	add	w9, w9, w10
	sxtw	x9, w9
	add	x8, x8, x9
	ldrb	w8, [x8]
	ldr	w9, [sp, #24]
	cmp	w8, w9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_walk_board@PAGE
	add	x13, x13, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w14, #9                         ; =0x9
	mov	w15, #8                         ; =0x8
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
	tbz	w8, #0, LBB1_9
Ltmp29:                                 ; Block address taken
; %bb.8:                                ;   in Loop: Header=BB1_6 Depth=2
	ldur	w8, [x29, #-12]
	ldursw	x9, [x29, #-28]
	adrp	x10, _dx@PAGE
	add	x10, x10, _dx@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	add	w8, w8, w9
	str	w8, [sp, #32]
	ldur	w8, [x29, #-16]
	ldursw	x9, [x29, #-28]
	adrp	x10, _dy@PAGE
	add	x10, x10, _dy@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	add	w8, w8, w9
	str	w8, [sp, #28]
	ldur	x8, [x29, #-24]
	ldrsw	x9, [sp, #28]
	mov	x10, #8                         ; =0x8
	madd	x8, x9, x10, x8
	ldr	x8, [x8]
	ldrsw	x9, [sp, #32]
	add	x8, x8, x9
	ldrb	w8, [x8]
	str	w8, [sp, #24]
	adrp	x8, l_arm_lite_block_table_walk_board@PAGE
	add	x8, x8, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w12, #9                         ; =0x9
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp30:                                 ; Block address taken
LBB1_9:                                 ;   in Loop: Header=BB1_6 Depth=2
	adrp	x8, l_arm_lite_block_table_walk_board@PAGE
	add	x8, x8, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w12, #10                        ; =0xa
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp31:                                 ; Block address taken
; %bb.10:                               ;   in Loop: Header=BB1_6 Depth=2
	ldur	w8, [x29, #-28]
	add	w8, w8, #1
	stur	w8, [x29, #-28]
	adrp	x8, l_arm_lite_block_table_walk_board@PAGE
	add	x8, x8, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w12, #6                         ; =0x6
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_6
Ltmp32:                                 ; Block address taken
LBB1_11:                                ;   in Loop: Header=BB1_1 Depth=1
	ldr	w8, [sp, #24]
	cmp	w8, #7
	cset	w8, gt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_walk_board@PAGE
	add	x13, x13, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w14, #13                        ; =0xd
	mov	w15, #12                        ; =0xc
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
	tbz	w8, #0, LBB1_13
Ltmp33:                                 ; Block address taken
; %bb.12:
	ldur	w8, [x29, #-8]
	add	w8, w8, #2
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	ldr	w8, [sp, #20]
	ldur	w9, [x29, #-4]
	ldur	w10, [x29, #-8]
	mov	w11, #-1                        ; =0xffffffff
	madd	w9, w9, w10, w11
	cmp	w8, w9
	cset	w8, eq
	and	w0, w8, #0x1
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
Ltmp34:                                 ; Block address taken
LBB1_13:                                ;   in Loop: Header=BB1_1 Depth=1
	ldr	w8, [sp, #20]
	add	w9, w8, #1
	str	w9, [sp, #20]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_walk_board@PAGE
	add	x13, x13, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w14, #15                        ; =0xf
	mov	w15, #14                        ; =0xe
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_12
	str	w15, [x9]
	b	Lmovlite_done_12
Lmovlite_false_12:
	str	w14, [x9]
Lmovlite_done_12:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB1_15
Ltmp35:                                 ; Block address taken
; %bb.14:                               ;   in Loop: Header=BB1_1 Depth=1
	ldur	w8, [x29, #-16]
	add	w8, w8, #1
	ldur	w9, [x29, #-12]
	mov	w10, #1                         ; =0x1
	add	w9, w10, w9, lsl #1
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	adrp	x8, l_arm_lite_block_table_walk_board@PAGE
	add	x8, x8, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w12, #15                        ; =0xf
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp36:                                 ; Block address taken
LBB1_15:                                ;   in Loop: Header=BB1_1 Depth=1
	ldr	w8, [sp, #32]
	stur	w8, [x29, #-12]
	ldr	w8, [sp, #28]
	stur	w8, [x29, #-16]
	ldur	w8, [x29, #-16]
	add	w8, w8, #1
	ldur	w9, [x29, #-12]
	mov	w10, #1                         ; =0x1
	add	w9, w10, w9, lsl #1
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	adrp	x8, ___stdoutp@GOTPAGE
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
	ldr	x0, [x8]
	bl	_fflush
	mov	w0, #54464                      ; =0xd4c0
	movk	w0, #1, lsl #16
	bl	_usleep
	adrp	x8, l_arm_lite_block_table_walk_board@PAGE
	add	x8, x8, l_arm_lite_block_table_walk_board@PAGEOFF
	mov	w12, #1                         ; =0x1
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_1
	.cfi_endproc
                                        ; -- End function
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
	stur	w0, [x29, #-8]
	stur	w1, [x29, #-12]
	stur	wzr, [x29, #-16]
	stur	wzr, [x29, #-20]
	ldur	w8, [x29, #-8]
	add	w8, w8, #4
	ldur	w9, [x29, #-12]
	add	w9, w9, #4
	mul	w8, w8, w9
	sxtw	x8, w8
	ldur	w9, [x29, #-12]
	add	w9, w9, #4
	sxtw	x9, w9
	add	x0, x8, x9, lsl #3
	bl	_malloc
	str	x0, [sp, #16]
	ldur	w8, [x29, #-12]
	add	w8, w8, #4
	sbfiz	x0, x8, #3, #32
	bl	_malloc
	str	x0, [sp, #8]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #1                         ; =0x1
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp37:                                 ; Block address taken
LBB2_1:                                 ; =>This Inner Loop Header: Depth=1
	ldur	w0, [x29, #-8]
	ldur	w1, [x29, #-12]
	ldr	x2, [sp, #16]
	ldr	x3, [sp, #8]
	bl	_init_board
	ldur	w0, [x29, #-8]
	ldur	w1, [x29, #-12]
	ldur	w2, [x29, #-16]
	ldur	w3, [x29, #-20]
	ldr	x8, [sp, #8]
	add	x4, x8, #16
	bl	_walk_board
	cmp	w0, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #3                         ; =0x3
	mov	w15, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_13
	str	w15, [x9]
	b	Lmovlite_done_13
Lmovlite_false_13:
	str	w14, [x9]
Lmovlite_done_13:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB2_3
Ltmp38:                                 ; Block address taken
; %bb.2:
	adrp	x0, l_.str.4@PAGE
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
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
	b	LBB2_8
Ltmp39:                                 ; Block address taken
LBB2_3:                                 ;   in Loop: Header=BB2_1 Depth=1
	ldur	w8, [x29, #-16]
	add	w8, w8, #1
	stur	w8, [x29, #-16]
	ldur	w9, [x29, #-8]
	cmp	w8, w9
	cset	w8, ge
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #5                         ; =0x5
	mov	w15, #4                         ; =0x4
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_14
	str	w15, [x9]
	b	Lmovlite_done_14
Lmovlite_false_14:
	str	w14, [x9]
Lmovlite_done_14:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB2_5
Ltmp40:                                 ; Block address taken
; %bb.4:                                ;   in Loop: Header=BB2_1 Depth=1
	stur	wzr, [x29, #-16]
	ldur	w8, [x29, #-20]
	add	w8, w8, #1
	stur	w8, [x29, #-20]
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #5                         ; =0x5
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp41:                                 ; Block address taken
LBB2_5:                                 ;   in Loop: Header=BB2_1 Depth=1
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-12]
	cmp	w8, w9
	cset	w8, ge
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_solve@PAGE
	add	x13, x13, l_arm_lite_block_table_solve@PAGEOFF
	mov	w14, #7                         ; =0x7
	mov	w15, #6                         ; =0x6
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_15
	str	w15, [x9]
	b	Lmovlite_done_15
Lmovlite_false_15:
	str	w14, [x9]
Lmovlite_done_15:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB2_7
Ltmp42:                                 ; Block address taken
; %bb.6:
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	stur	wzr, [x29, #-4]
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
	b	LBB2_8
Ltmp43:                                 ; Block address taken
LBB2_7:                                 ;   in Loop: Header=BB2_1 Depth=1
	adrp	x0, l_.str.6@PAGE
	add	x0, x0, l_.str.6@PAGEOFF
	bl	_printf
	bl	_getchar
	adrp	x8, l_arm_lite_block_table_solve@PAGE
	add	x8, x8, l_arm_lite_block_table_solve@PAGEOFF
	mov	w12, #1                         ; =0x1
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB2_1
Ltmp44:                                 ; Block address taken
LBB2_8:
	ldur	w0, [x29, #-4]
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
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	wzr, [x29, #-4]
	stur	w0, [x29, #-8]
	str	x1, [sp, #16]
	ldur	w8, [x29, #-8]
	cmp	w8, #2
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #1                         ; =0x1
	mov	w15, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_16
	str	w15, [x9]
	b	Lmovlite_done_16
Lmovlite_false_16:
	str	w14, [x9]
Lmovlite_done_16:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbnz	w8, #0, LBB3_2
Ltmp45:                                 ; Block address taken
; %bb.1:
	ldr	x8, [sp, #16]
	ldr	x0, [x8, #8]
	bl	_atoi
	str	w0, [sp, #12]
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
	b.eq	Lmovlite_false_17
	str	w15, [x9]
	b	Lmovlite_done_17
Lmovlite_false_17:
	str	w14, [x9]
Lmovlite_done_17:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB3_3
Ltmp46:                                 ; Block address taken
LBB3_2:
	mov	w8, #8                          ; =0x8
	str	w8, [sp, #12]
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
Ltmp47:                                 ; Block address taken
LBB3_3:
	ldur	w8, [x29, #-8]
	cmp	w8, #3
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #4                         ; =0x4
	mov	w15, #5                         ; =0x5
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_18
	str	w15, [x9]
	b	Lmovlite_done_18
Lmovlite_false_18:
	str	w14, [x9]
Lmovlite_done_18:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbnz	w8, #0, LBB3_5
Ltmp48:                                 ; Block address taken
; %bb.4:
	ldr	x8, [sp, #16]
	ldr	x0, [x8, #16]
	bl	_atoi
	str	w0, [sp, #8]
	cmp	w0, #0
	cset	w8, le
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #6                         ; =0x6
	mov	w15, #5                         ; =0x5
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_19
	str	w15, [x9]
	b	Lmovlite_done_19
Lmovlite_false_19:
	str	w14, [x9]
Lmovlite_done_19:
	ldr	w10, [x9]
	ldr	x11, [x13, w10, uxtw #3]
	br	x11
	; InlineAsm End
	tbz	w8, #0, LBB3_6
Ltmp49:                                 ; Block address taken
LBB3_5:
	ldr	w8, [sp, #12]
	str	w8, [sp, #8]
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
Ltmp50:                                 ; Block address taken
LBB3_6:
	ldr	w0, [sp, #12]
	ldr	w1, [sp, #8]
	bl	_solve
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__data
	.globl	_dx                             ; @dx
	.p2align	2, 0x0
_dx:
	.long	4294967294                      ; 0xfffffffe
	.long	4294967294                      ; 0xfffffffe
	.long	4294967295                      ; 0xffffffff
	.long	1                               ; 0x1
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	1                               ; 0x1
	.long	4294967295                      ; 0xffffffff

	.globl	_dy                             ; @dy
	.p2align	2, 0x0
_dy:
	.long	4294967295                      ; 0xffffffff
	.long	1                               ; 0x1
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	1                               ; 0x1
	.long	4294967295                      ; 0xffffffff
	.long	4294967294                      ; 0xfffffffe
	.long	4294967294                      ; 0xfffffffe

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"\033[H\033[J\033[%d;%dH\033[32m[]\033[m"

l_.str.1:                               ; @.str.1
	.asciz	"\033[%dH"

l_.str.2:                               ; @.str.2
	.asciz	"\033[%d;%dH[]"

l_.str.3:                               ; @.str.3
	.asciz	"\033[%d;%dH\033[31m[]\033[m"

l_.str.4:                               ; @.str.4
	.asciz	"Success!\n"

l_.str.5:                               ; @.str.5
	.asciz	"Failed to find a solution\n"

l_.str.6:                               ; @.str.6
	.asciz	"Any key to try next start position"

	.section	__DATA,__data
	.p2align	4, 0x0                          ; @arm_lite_block_table_init_board
l_arm_lite_block_table_init_board:
	.quad	_init_board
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

	.p2align	4, 0x0                          ; @arm_lite_block_table_walk_board
l_arm_lite_block_table_walk_board:
	.quad	_walk_board
	.quad	Ltmp22
	.quad	Ltmp23
	.quad	Ltmp24
	.quad	Ltmp25
	.quad	Ltmp26
	.quad	Ltmp27
	.quad	Ltmp28
	.quad	Ltmp29
	.quad	Ltmp30
	.quad	Ltmp31
	.quad	Ltmp32
	.quad	Ltmp33
	.quad	Ltmp34
	.quad	Ltmp35
	.quad	Ltmp36

	.p2align	4, 0x0                          ; @arm_lite_block_table_solve
l_arm_lite_block_table_solve:
	.quad	_solve
	.quad	Ltmp37
	.quad	Ltmp38
	.quad	Ltmp39
	.quad	Ltmp40
	.quad	Ltmp41
	.quad	Ltmp42
	.quad	Ltmp43
	.quad	Ltmp44

	.p2align	4, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main
	.quad	Ltmp45
	.quad	Ltmp46
	.quad	Ltmp47
	.quad	Ltmp48
	.quad	Ltmp49
	.quad	Ltmp50

.subsections_via_symbols
