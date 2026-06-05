	.section	__TEXT,__text,regular,pure_instructions
	.globl	_isPrime                        ; -- Begin function isPrime
	.p2align	2
_isPrime:                               ; @isPrime
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, #8]
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #4]
	ldr	w8, [sp, #8]
	mov	w9, #2                          ; =0x2
	mov	w10, #2                         ; =0x2
	sdiv	w10, w8, w9
	msub	w8, w10, w9, w8
	tst	wzr, #0x1
	csel	w8, wzr, w8, ne
	cmp	w8, #0
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_isPrime@PAGE
	add	x13, x13, l_arm_lite_block_table_isPrime@PAGEOFF
	mov	w14, #2                         ; =0x2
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
	tbz	w8, #0, LBB0_2
Ltmp1:                                  ; Block address taken
; %bb.1:
	ldr	w8, [sp, #8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #12]
	adrp	x8, l_arm_lite_block_table_isPrime@PAGE
	add	x8, x8, l_arm_lite_block_table_isPrime@PAGEOFF
	mov	w12, #12                        ; =0xc
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_12
Ltmp2:                                  ; Block address taken
LBB0_2:
	ldr	w8, [sp, #8]
	mov	w9, #3                          ; =0x3
	mov	w10, #3                         ; =0x3
	sdiv	w10, w8, w9
	msub	w8, w10, w9, w8
	tst	wzr, #0x1
	csel	w8, wzr, w8, ne
	cmp	w8, #0
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_isPrime@PAGE
	add	x13, x13, l_arm_lite_block_table_isPrime@PAGEOFF
	mov	w14, #4                         ; =0x4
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
	tbz	w8, #0, LBB0_4
Ltmp3:                                  ; Block address taken
; %bb.3:
	ldr	w8, [sp, #8]
	cmp	w8, #3
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #12]
	adrp	x8, l_arm_lite_block_table_isPrime@PAGE
	add	x8, x8, l_arm_lite_block_table_isPrime@PAGEOFF
	mov	w12, #12                        ; =0xc
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_12
Ltmp4:                                  ; Block address taken
LBB0_4:
	adrp	x8, l_arm_lite_block_table_isPrime@PAGE
	add	x8, x8, l_arm_lite_block_table_isPrime@PAGEOFF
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
LBB0_5:                                 ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #4]
	ldr	w9, [sp, #4]
	mul	w8, w8, w9
	ldr	w9, [sp, #8]
	cmp	w8, w9
	cset	w8, le
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_isPrime@PAGE
	add	x13, x13, l_arm_lite_block_table_isPrime@PAGEOFF
	mov	w14, #11                        ; =0xb
	mov	w15, #6                         ; =0x6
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
	tbz	w8, #0, LBB0_11
Ltmp6:                                  ; Block address taken
; %bb.6:                                ;   in Loop: Header=BB0_5 Depth=1
	ldr	w8, [sp, #8]
	ldr	w9, [sp, #4]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	cmp	w8, #0
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_isPrime@PAGE
	add	x13, x13, l_arm_lite_block_table_isPrime@PAGEOFF
	mov	w14, #8                         ; =0x8
	mov	w15, #7                         ; =0x7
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
	tbz	w8, #0, LBB0_8
Ltmp7:                                  ; Block address taken
; %bb.7:
	str	wzr, [sp, #12]
	adrp	x8, l_arm_lite_block_table_isPrime@PAGE
	add	x8, x8, l_arm_lite_block_table_isPrime@PAGEOFF
	mov	w12, #12                        ; =0xc
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_12
Ltmp8:                                  ; Block address taken
LBB0_8:                                 ;   in Loop: Header=BB0_5 Depth=1
	ldr	w8, [sp, #4]
	add	w8, w8, #2
	str	w8, [sp, #4]
	ldr	w8, [sp, #8]
	ldr	w9, [sp, #4]
	cmp	w9, #0
	cset	w10, eq
	mov	w11, #1                         ; =0x1
	tst	w10, #0x1
	csel	w9, w11, w9, ne
	sdiv	w11, w8, w9
	msub	w8, w11, w9, w8
	tst	w10, #0x1
	csel	w8, wzr, w8, ne
	cmp	w8, #0
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_isPrime@PAGE
	add	x13, x13, l_arm_lite_block_table_isPrime@PAGEOFF
	mov	w14, #10                        ; =0xa
	mov	w15, #9                         ; =0x9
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
	tbz	w8, #0, LBB0_10
Ltmp9:                                  ; Block address taken
; %bb.9:
	str	wzr, [sp, #12]
	adrp	x8, l_arm_lite_block_table_isPrime@PAGE
	add	x8, x8, l_arm_lite_block_table_isPrime@PAGEOFF
	mov	w12, #12                        ; =0xc
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_12
Ltmp10:                                 ; Block address taken
LBB0_10:                                ;   in Loop: Header=BB0_5 Depth=1
	ldr	w8, [sp, #4]
	add	w8, w8, #4
	str	w8, [sp, #4]
	adrp	x8, l_arm_lite_block_table_isPrime@PAGE
	add	x8, x8, l_arm_lite_block_table_isPrime@PAGEOFF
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
LBB0_11:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #12]
	adrp	x8, l_arm_lite_block_table_isPrime@PAGE
	add	x8, x8, l_arm_lite_block_table_isPrime@PAGEOFF
	mov	w12, #12                        ; =0xc
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp12:                                 ; Block address taken
LBB0_12:
	ldr	w0, [sp, #12]
	add	sp, sp, #16
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	wzr, [x29, #-4]
	mov	w8, #929                        ; =0x3a1
	str	w8, [sp, #24]
	ldr	w0, [sp, #24]
	bl	_isPrime
	cmp	w0, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #1                         ; =0x1
	mov	w15, #2                         ; =0x2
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
	tbnz	w8, #0, LBB1_2
Ltmp13:                                 ; Block address taken
; %bb.1:
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #20                        ; =0x14
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_20
Ltmp14:                                 ; Block address taken
LBB1_2:
	ldr	w8, [sp, #24]
	stur	w8, [x29, #-20]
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
Ltmp15:                                 ; Block address taken
LBB1_3:                                 ; =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-20]
	cmp	w8, #0
	cset	w8, gt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #5                         ; =0x5
	mov	w15, #4                         ; =0x4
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
	tbz	w8, #0, LBB1_5
Ltmp16:                                 ; Block address taken
; %bb.4:                                ;   in Loop: Header=BB1_3 Depth=1
	ldur	w8, [x29, #-20]
	lsl	w8, w8, #1
	stur	w8, [x29, #-20]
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
	b	LBB1_3
Ltmp17:                                 ; Block address taken
LBB1_5:
	ldr	w8, [sp, #24]
	mov	w9, #1                          ; =0x1
	add	w8, w9, w8, lsl #1
	stur	w8, [x29, #-12]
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
Ltmp18:                                 ; Block address taken
LBB1_6:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_7 Depth 2
	ldur	w8, [x29, #-20]
	stur	w8, [x29, #-16]
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-8]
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
Ltmp19:                                 ; Block address taken
LBB1_7:                                 ;   Parent Loop BB1_6 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldur	w8, [x29, #-16]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #14                        ; =0xe
	mov	w15, #8                         ; =0x8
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
	tbz	w8, #0, LBB1_14
Ltmp20:                                 ; Block address taken
; %bb.8:                                ;   in Loop: Header=BB1_7 Depth=2
	ldursw	x8, [x29, #-8]
	ldursw	x9, [x29, #-8]
	mul	x8, x8, x9
	ldursw	x9, [x29, #-12]
	sdiv	x10, x8, x9
	msub	x8, x10, x9, x8
	stur	w8, [x29, #-8]
	ldur	w8, [x29, #-16]
	cmp	w8, #0
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #10                        ; =0xa
	mov	w15, #9                         ; =0x9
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
	tbz	w8, #0, LBB1_10
Ltmp21:                                 ; Block address taken
; %bb.9:                                ;   in Loop: Header=BB1_7 Depth=2
	ldur	w8, [x29, #-8]
	lsl	w8, w8, #1
	stur	w8, [x29, #-8]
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
Ltmp22:                                 ; Block address taken
LBB1_10:                                ;   in Loop: Header=BB1_7 Depth=2
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-12]
	cmp	w8, w9
	cset	w8, gt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #12                        ; =0xc
	mov	w15, #11                        ; =0xb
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
	tbz	w8, #0, LBB1_12
Ltmp23:                                 ; Block address taken
; %bb.11:                               ;   in Loop: Header=BB1_7 Depth=2
	ldur	w8, [x29, #-12]
	ldur	w9, [x29, #-8]
	sub	w8, w9, w8
	stur	w8, [x29, #-8]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #12                        ; =0xc
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp24:                                 ; Block address taken
LBB1_12:                                ;   in Loop: Header=BB1_7 Depth=2
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #13                        ; =0xd
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp25:                                 ; Block address taken
; %bb.13:                               ;   in Loop: Header=BB1_7 Depth=2
	ldur	w8, [x29, #-16]
	lsl	w8, w8, #1
	stur	w8, [x29, #-16]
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
	b	LBB1_7
Ltmp26:                                 ; Block address taken
LBB1_14:                                ;   in Loop: Header=BB1_6 Depth=1
	ldur	w8, [x29, #-8]
	cmp	w8, #1
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #16                        ; =0x10
	mov	w15, #15                        ; =0xf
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
	tbz	w8, #0, LBB1_16
Ltmp27:                                 ; Block address taken
; %bb.15:                               ;   in Loop: Header=BB1_6 Depth=1
	ldr	w8, [sp, #24]
	ldur	w9, [x29, #-12]
	add	w8, w9, w8, lsl #1
	stur	w8, [x29, #-12]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #17                        ; =0x11
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_17
Ltmp28:                                 ; Block address taken
LBB1_16:
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #19                        ; =0x13
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_19
Ltmp29:                                 ; Block address taken
LBB1_17:                                ;   in Loop: Header=BB1_6 Depth=1
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #18                        ; =0x12
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp30:                                 ; Block address taken
; %bb.18:                               ;   in Loop: Header=BB1_6 Depth=1
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #1                         ; =0x1
	mov	w13, #19                        ; =0x13
	mov	w14, #6                         ; =0x6
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	cmp	w12, #0
	b.eq	Lmovlite_false_11
	str	w14, [x9]
	b	Lmovlite_done_11
Lmovlite_false_11:
	str	w13, [x9]
Lmovlite_done_11:
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_6
Ltmp31:                                 ; Block address taken
LBB1_19:
	ldr	w8, [sp, #24]
	ldur	w9, [x29, #-12]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #20                        ; =0x14
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp32:                                 ; Block address taken
LBB1_20:
	ldur	w0, [x29, #-4]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #64
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"2^%d - 1 = 0 (mod %d)\n"

	.section	__DATA,__data
	.p2align	4, 0x0                          ; @arm_lite_block_table_isPrime
l_arm_lite_block_table_isPrime:
	.quad	_isPrime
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

	.p2align	4, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main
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
	.quad	Ltmp27
	.quad	Ltmp28
	.quad	Ltmp29
	.quad	Ltmp30
	.quad	Ltmp31
	.quad	Ltmp32

.subsections_via_symbols
