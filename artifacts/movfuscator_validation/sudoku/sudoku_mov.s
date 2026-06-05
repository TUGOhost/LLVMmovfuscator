	.section	__TEXT,__text,regular,pure_instructions
	.globl	_isAvailable                    ; -- Begin function isAvailable
	.p2align	2
_isAvailable:                           ; @isAvailable
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	str	x0, [sp, #32]
	str	w1, [sp, #28]
	str	w2, [sp, #24]
	str	w3, [sp, #20]
	ldr	w8, [sp, #28]
	mov	w9, #3                          ; =0x3
	sdiv	w8, w8, w9
	tst	wzr, #0x1
	csel	w8, wzr, w8, ne
	mov	w9, #3                          ; =0x3
	mul	w8, w8, w9
	str	w8, [sp, #16]
	ldr	w8, [sp, #24]
	mov	w9, #3                          ; =0x3
	sdiv	w8, w8, w9
	tst	wzr, #0x1
	csel	w8, wzr, w8, ne
	mov	w9, #3                          ; =0x3
	mul	w8, w8, w9
	str	w8, [sp, #12]
	str	wzr, [sp, #8]
	adrp	x8, l_arm_lite_block_table_isAvailable@PAGE
	add	x8, x8, l_arm_lite_block_table_isAvailable@PAGEOFF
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
LBB0_1:                                 ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #8]
	cmp	w8, #9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_isAvailable@PAGE
	add	x13, x13, l_arm_lite_block_table_isAvailable@PAGEOFF
	mov	w14, #10                        ; =0xa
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
	tbz	w8, #0, LBB0_10
Ltmp2:                                  ; Block address taken
; %bb.2:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	x8, [sp, #32]
	ldrsw	x9, [sp, #28]
	mov	x10, #36                        ; =0x24
	madd	x8, x9, x10, x8
	ldrsw	x9, [sp, #8]
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	ldr	w8, [x8]
	ldr	w9, [sp, #20]
	cmp	w8, w9
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_isAvailable@PAGE
	add	x13, x13, l_arm_lite_block_table_isAvailable@PAGEOFF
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
	str	wzr, [sp, #44]
	adrp	x8, l_arm_lite_block_table_isAvailable@PAGE
	add	x8, x8, l_arm_lite_block_table_isAvailable@PAGEOFF
	mov	w12, #11                        ; =0xb
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_11
Ltmp4:                                  ; Block address taken
LBB0_4:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldr	x8, [sp, #32]
	ldrsw	x9, [sp, #8]
	mov	x10, #36                        ; =0x24
	madd	x8, x9, x10, x8
	ldrsw	x9, [sp, #24]
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	ldr	w8, [x8]
	ldr	w9, [sp, #20]
	cmp	w8, w9
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_isAvailable@PAGE
	add	x13, x13, l_arm_lite_block_table_isAvailable@PAGEOFF
	mov	w14, #6                         ; =0x6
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
	tbz	w8, #0, LBB0_6
Ltmp5:                                  ; Block address taken
; %bb.5:
	str	wzr, [sp, #44]
	adrp	x8, l_arm_lite_block_table_isAvailable@PAGE
	add	x8, x8, l_arm_lite_block_table_isAvailable@PAGEOFF
	mov	w12, #11                        ; =0xb
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_11
Ltmp6:                                  ; Block address taken
LBB0_6:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldr	x8, [sp, #32]
	ldr	w9, [sp, #16]
	ldr	w10, [sp, #8]
	mov	w11, #3                         ; =0x3
	mov	w12, #3                         ; =0x3
	sdiv	w12, w10, w11
	msub	w10, w12, w11, w10
	tst	wzr, #0x1
	csel	w10, wzr, w10, ne
	add	w9, w9, w10
	sxtw	x9, w9
	mov	x10, #36                        ; =0x24
	madd	x8, x9, x10, x8
	ldr	w9, [sp, #12]
	ldr	w10, [sp, #8]
	mov	w11, #3                         ; =0x3
	sdiv	w10, w10, w11
	tst	wzr, #0x1
	csel	w10, wzr, w10, ne
	add	w9, w9, w10
	sxtw	x9, w9
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	ldr	w8, [x8]
	ldr	w9, [sp, #20]
	cmp	w8, w9
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_isAvailable@PAGE
	add	x13, x13, l_arm_lite_block_table_isAvailable@PAGEOFF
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
	str	wzr, [sp, #44]
	adrp	x8, l_arm_lite_block_table_isAvailable@PAGE
	add	x8, x8, l_arm_lite_block_table_isAvailable@PAGEOFF
	mov	w12, #11                        ; =0xb
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB0_11
Ltmp8:                                  ; Block address taken
LBB0_8:                                 ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_arm_lite_block_table_isAvailable@PAGE
	add	x8, x8, l_arm_lite_block_table_isAvailable@PAGEOFF
	mov	w12, #9                         ; =0x9
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp9:                                  ; Block address taken
; %bb.9:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8]
	add	w8, w8, #1
	str	w8, [sp, #8]
	adrp	x8, l_arm_lite_block_table_isAvailable@PAGE
	add	x8, x8, l_arm_lite_block_table_isAvailable@PAGEOFF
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
Ltmp10:                                 ; Block address taken
LBB0_10:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #44]
	adrp	x8, l_arm_lite_block_table_isAvailable@PAGE
	add	x8, x8, l_arm_lite_block_table_isAvailable@PAGEOFF
	mov	w12, #11                        ; =0xb
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp11:                                 ; Block address taken
LBB0_11:
	ldr	w0, [sp, #44]
	add	sp, sp, #48
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_fillSudoku                     ; -- Begin function fillSudoku
	.p2align	2
_fillSudoku:                            ; @fillSudoku
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	str	x0, [sp, #16]
	str	w1, [sp, #12]
	str	w2, [sp, #8]
	ldr	w8, [sp, #12]
	cmp	w8, #9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_fillSudoku@PAGE
	add	x13, x13, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w14, #28                        ; =0x1c
	mov	w15, #1                         ; =0x1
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
	tbz	w8, #0, LBB1_28
Ltmp12:                                 ; Block address taken
; %bb.1:
	ldr	w8, [sp, #8]
	cmp	w8, #9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_fillSudoku@PAGE
	add	x13, x13, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w14, #28                        ; =0x1c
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
	tbz	w8, #0, LBB1_28
Ltmp13:                                 ; Block address taken
; %bb.2:
	ldr	x8, [sp, #16]
	ldrsw	x9, [sp, #12]
	mov	x10, #36                        ; =0x24
	madd	x8, x9, x10, x8
	ldrsw	x9, [sp, #8]
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_fillSudoku@PAGE
	add	x13, x13, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w14, #8                         ; =0x8
	mov	w15, #3                         ; =0x3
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
	tbz	w8, #0, LBB1_8
Ltmp14:                                 ; Block address taken
; %bb.3:
	ldr	w8, [sp, #8]
	add	w8, w8, #1
	cmp	w8, #9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_fillSudoku@PAGE
	add	x13, x13, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w14, #5                         ; =0x5
	mov	w15, #4                         ; =0x4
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
	tbz	w8, #0, LBB1_5
Ltmp15:                                 ; Block address taken
; %bb.4:
	ldr	x0, [sp, #16]
	ldr	w1, [sp, #12]
	ldr	w8, [sp, #8]
	add	w2, w8, #1
	bl	_fillSudoku
	stur	w0, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #29                        ; =0x1d
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_29
Ltmp16:                                 ; Block address taken
LBB1_5:
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	cmp	w8, #9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_fillSudoku@PAGE
	add	x13, x13, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w14, #7                         ; =0x7
	mov	w15, #6                         ; =0x6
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
	tbz	w8, #0, LBB1_7
Ltmp17:                                 ; Block address taken
; %bb.6:
	ldr	x0, [sp, #16]
	ldr	w8, [sp, #12]
	add	w1, w8, #1
	mov	w2, #0                          ; =0x0
	bl	_fillSudoku
	stur	w0, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #29                        ; =0x1d
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_29
Ltmp18:                                 ; Block address taken
LBB1_7:
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #29                        ; =0x1d
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_29
Ltmp19:                                 ; Block address taken
LBB1_8:
	str	wzr, [sp, #4]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #9                         ; =0x9
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp20:                                 ; Block address taken
LBB1_9:                                 ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #4]
	cmp	w8, #9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_fillSudoku@PAGE
	add	x13, x13, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w14, #26                        ; =0x1a
	mov	w15, #10                        ; =0xa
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
	tbz	w8, #0, LBB1_26
Ltmp21:                                 ; Block address taken
; %bb.10:                               ;   in Loop: Header=BB1_9 Depth=1
	ldr	x0, [sp, #16]
	ldr	w1, [sp, #12]
	ldr	w2, [sp, #8]
	ldr	w8, [sp, #4]
	add	w3, w8, #1
	bl	_isAvailable
	cmp	w0, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_fillSudoku@PAGE
	add	x13, x13, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w14, #24                        ; =0x18
	mov	w15, #11                        ; =0xb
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
	tbz	w8, #0, LBB1_24
Ltmp22:                                 ; Block address taken
; %bb.11:                               ;   in Loop: Header=BB1_9 Depth=1
	ldr	w8, [sp, #4]
	add	w8, w8, #1
	ldr	x9, [sp, #16]
	ldrsw	x10, [sp, #12]
	mov	x11, #36                        ; =0x24
	madd	x9, x10, x11, x9
	ldrsw	x10, [sp, #8]
	mov	x11, #4                         ; =0x4
	madd	x9, x10, x11, x9
	str	w8, [x9]
	ldr	w8, [sp, #8]
	add	w8, w8, #1
	cmp	w8, #9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_fillSudoku@PAGE
	add	x13, x13, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w14, #16                        ; =0x10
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
	tbz	w8, #0, LBB1_16
Ltmp23:                                 ; Block address taken
; %bb.12:                               ;   in Loop: Header=BB1_9 Depth=1
	ldr	x0, [sp, #16]
	ldr	w1, [sp, #12]
	ldr	w8, [sp, #8]
	add	w2, w8, #1
	bl	_fillSudoku
	cmp	w0, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_fillSudoku@PAGE
	add	x13, x13, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w14, #14                        ; =0xe
	mov	w15, #13                        ; =0xd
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
	tbz	w8, #0, LBB1_14
Ltmp24:                                 ; Block address taken
; %bb.13:
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #29                        ; =0x1d
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_29
Ltmp25:                                 ; Block address taken
LBB1_14:                                ;   in Loop: Header=BB1_9 Depth=1
	ldr	x8, [sp, #16]
	ldrsw	x9, [sp, #12]
	mov	x10, #36                        ; =0x24
	madd	x8, x9, x10, x8
	ldrsw	x9, [sp, #8]
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	str	wzr, [x8]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #15                        ; =0xf
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp26:                                 ; Block address taken
; %bb.15:                               ;   in Loop: Header=BB1_9 Depth=1
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #23                        ; =0x17
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_23
Ltmp27:                                 ; Block address taken
LBB1_16:                                ;   in Loop: Header=BB1_9 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	cmp	w8, #9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_fillSudoku@PAGE
	add	x13, x13, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w14, #21                        ; =0x15
	mov	w15, #17                        ; =0x11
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
	tbz	w8, #0, LBB1_21
Ltmp28:                                 ; Block address taken
; %bb.17:                               ;   in Loop: Header=BB1_9 Depth=1
	ldr	x0, [sp, #16]
	ldr	w8, [sp, #12]
	add	w1, w8, #1
	mov	w2, #0                          ; =0x0
	bl	_fillSudoku
	cmp	w0, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_fillSudoku@PAGE
	add	x13, x13, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w14, #19                        ; =0x13
	mov	w15, #18                        ; =0x12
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
	tbz	w8, #0, LBB1_19
Ltmp29:                                 ; Block address taken
; %bb.18:
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #29                        ; =0x1d
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_29
Ltmp30:                                 ; Block address taken
LBB1_19:                                ;   in Loop: Header=BB1_9 Depth=1
	ldr	x8, [sp, #16]
	ldrsw	x9, [sp, #12]
	mov	x10, #36                        ; =0x24
	madd	x8, x9, x10, x8
	ldrsw	x9, [sp, #8]
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	str	wzr, [x8]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #20                        ; =0x14
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp31:                                 ; Block address taken
; %bb.20:                               ;   in Loop: Header=BB1_9 Depth=1
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #22                        ; =0x16
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_22
Ltmp32:                                 ; Block address taken
LBB1_21:
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #29                        ; =0x1d
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_29
Ltmp33:                                 ; Block address taken
LBB1_22:                                ;   in Loop: Header=BB1_9 Depth=1
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #23                        ; =0x17
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp34:                                 ; Block address taken
LBB1_23:                                ;   in Loop: Header=BB1_9 Depth=1
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #24                        ; =0x18
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp35:                                 ; Block address taken
LBB1_24:                                ;   in Loop: Header=BB1_9 Depth=1
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #25                        ; =0x19
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp36:                                 ; Block address taken
; %bb.25:                               ;   in Loop: Header=BB1_9 Depth=1
	ldr	w8, [sp, #4]
	add	w8, w8, #1
	str	w8, [sp, #4]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #9                         ; =0x9
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_9
Ltmp37:                                 ; Block address taken
LBB1_26:
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #27                        ; =0x1b
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp38:                                 ; Block address taken
; %bb.27:
	stur	wzr, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #29                        ; =0x1d
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB1_29
Ltmp39:                                 ; Block address taken
LBB1_28:
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	adrp	x8, l_arm_lite_block_table_fillSudoku@PAGE
	add	x8, x8, l_arm_lite_block_table_fillSudoku@PAGEOFF
	mov	w12, #29                        ; =0x1d
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp40:                                 ; Block address taken
LBB1_29:
	ldur	w0, [x29, #-4]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #384
	stp	x28, x27, [sp, #352]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #368]            ; 16-byte Folded Spill
	add	x29, sp, #368
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w27, -24
	.cfi_offset w28, -32
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	str	wzr, [sp, #16]
	adrp	x8, l___const.main.puzzle@PAGE
	add	x1, x8, l___const.main.puzzle@PAGEOFF
	add	x0, sp, #20
	mov	x2, #324                        ; =0x144
	bl	_memcpy
	add	x0, sp, #20
	mov	w1, #0                          ; =0x0
	mov	w2, #0                          ; =0x0
	bl	_fillSudoku
	cmp	w0, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #12                        ; =0xc
	mov	w15, #1                         ; =0x1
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
	tbz	w8, #0, LBB2_12
Ltmp41:                                 ; Block address taken
; %bb.1:
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #12]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp42:                                 ; Block address taken
LBB2_2:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_4 Depth 2
	ldr	w8, [sp, #12]
	cmp	w8, #10
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #11                        ; =0xb
	mov	w15, #3                         ; =0x3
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
	tbz	w8, #0, LBB2_11
Ltmp43:                                 ; Block address taken
; %bb.3:                                ;   in Loop: Header=BB2_2 Depth=1
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #8]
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
Ltmp44:                                 ; Block address taken
LBB2_4:                                 ;   Parent Loop BB2_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	w8, [sp, #8]
	cmp	w8, #10
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #7                         ; =0x7
	mov	w15, #5                         ; =0x5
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
	tbz	w8, #0, LBB2_7
Ltmp45:                                 ; Block address taken
; %bb.5:                                ;   in Loop: Header=BB2_4 Depth=2
	ldr	w8, [sp, #12]
	sub	w8, w8, #1
	sxtw	x8, w8
	add	x9, sp, #20
	mov	x10, #36                        ; =0x24
	madd	x8, x8, x10, x9
	ldr	w9, [sp, #8]
	sub	w9, w9, #1
	sxtw	x9, w9
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	ldr	w8, [x8]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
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
Ltmp46:                                 ; Block address taken
; %bb.6:                                ;   in Loop: Header=BB2_4 Depth=2
	ldr	w8, [sp, #8]
	add	w8, w8, #1
	str	w8, [sp, #8]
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
	b	LBB2_4
Ltmp47:                                 ; Block address taken
LBB2_7:                                 ;   in Loop: Header=BB2_2 Depth=1
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	ldr	w8, [sp, #12]
	mov	w9, #3                          ; =0x3
	mov	w10, #3                         ; =0x3
	sdiv	w10, w8, w9
	msub	w8, w10, w9, w8
	tst	wzr, #0x1
	csel	w8, wzr, w8, ne
	cmp	w8, #0
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #9                         ; =0x9
	mov	w15, #8                         ; =0x8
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
	tbz	w8, #0, LBB2_9
Ltmp48:                                 ; Block address taken
; %bb.8:                                ;   in Loop: Header=BB2_2 Depth=1
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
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
Ltmp49:                                 ; Block address taken
LBB2_9:                                 ;   in Loop: Header=BB2_2 Depth=1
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
Ltmp50:                                 ; Block address taken
; %bb.10:                               ;   in Loop: Header=BB2_2 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
	mov	w12, #2                         ; =0x2
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
	b	LBB2_2
Ltmp51:                                 ; Block address taken
LBB2_11:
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
	b	LBB2_13
Ltmp52:                                 ; Block address taken
LBB2_12:
	adrp	x0, l_.str.4@PAGE
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_printf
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
Ltmp53:                                 ; Block address taken
LBB2_13:
	ldur	x8, [x29, #-24]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	subs	x8, x9, x8
	b.ne	LBB2_14
	b	LBB2_15
LBB2_14:
	bl	___stack_chk_fail
LBB2_15:
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #368]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #352]            ; 16-byte Folded Reload
	add	sp, sp, #384
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__const
	.p2align	2, 0x0                          ; @__const.main.puzzle
l___const.main.puzzle:
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	9                               ; 0x9
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.long	9                               ; 0x9
	.long	0                               ; 0x0
	.long	4                               ; 0x4
	.long	7                               ; 0x7
	.long	0                               ; 0x0
	.long	6                               ; 0x6
	.long	0                               ; 0x0
	.long	8                               ; 0x8
	.long	0                               ; 0x0
	.long	5                               ; 0x5
	.long	2                               ; 0x2
	.long	8                               ; 0x8
	.long	1                               ; 0x1
	.long	9                               ; 0x9
	.long	4                               ; 0x4
	.long	0                               ; 0x0
	.long	7                               ; 0x7
	.long	2                               ; 0x2
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	4                               ; 0x4
	.long	8                               ; 0x8
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	9                               ; 0x9
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	5                               ; 0x5
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	7                               ; 0x7
	.long	5                               ; 0x5
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	9                               ; 0x9
	.long	9                               ; 0x9
	.long	0                               ; 0x0
	.long	7                               ; 0x7
	.long	3                               ; 0x3
	.long	6                               ; 0x6
	.long	4                               ; 0x4
	.long	1                               ; 0x1
	.long	8                               ; 0x8
	.long	0                               ; 0x0
	.long	5                               ; 0x5
	.long	0                               ; 0x0
	.long	6                               ; 0x6
	.long	0                               ; 0x0
	.long	8                               ; 0x8
	.long	1                               ; 0x1
	.long	0                               ; 0x0
	.long	7                               ; 0x7
	.long	4                               ; 0x4
	.long	0                               ; 0x0
	.long	8                               ; 0x8
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0
	.long	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"\n+-----+-----+-----+\n"

l_.str.1:                               ; @.str.1
	.asciz	"|%d"

l_.str.2:                               ; @.str.2
	.asciz	"|\n"

l_.str.3:                               ; @.str.3
	.asciz	"+-----+-----+-----+\n"

l_.str.4:                               ; @.str.4
	.asciz	"\n\nNO SOLUTION\n\n"

	.section	__DATA,__data
	.p2align	4, 0x0                          ; @arm_lite_block_table_isAvailable
l_arm_lite_block_table_isAvailable:
	.quad	_isAvailable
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

	.p2align	4, 0x0                          ; @arm_lite_block_table_fillSudoku
l_arm_lite_block_table_fillSudoku:
	.quad	_fillSudoku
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
	.quad	Ltmp37
	.quad	Ltmp38
	.quad	Ltmp39
	.quad	Ltmp40

	.p2align	4, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main
	.quad	Ltmp41
	.quad	Ltmp42
	.quad	Ltmp43
	.quad	Ltmp44
	.quad	Ltmp45
	.quad	Ltmp46
	.quad	Ltmp47
	.quad	Ltmp48
	.quad	Ltmp49
	.quad	Ltmp50
	.quad	Ltmp51
	.quad	Ltmp52
	.quad	Ltmp53

.subsections_via_symbols
