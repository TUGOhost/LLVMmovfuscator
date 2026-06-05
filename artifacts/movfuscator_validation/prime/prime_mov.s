	.section	__TEXT,__text,regular,pure_instructions
	.globl	_is_prime                       ; -- Begin function is_prime
	.p2align	2
_is_prime:                              ; @is_prime
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	w0, [sp, #8]
	ldr	w8, [sp, #8]
	cmp	w8, #1
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_is_prime@PAGE
	add	x13, x13, l_arm_lite_block_table_is_prime@PAGEOFF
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
	str	wzr, [sp, #12]
	adrp	x8, l_arm_lite_block_table_is_prime@PAGE
	add	x8, x8, l_arm_lite_block_table_is_prime@PAGEOFF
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
Ltmp2:                                  ; Block address taken
LBB0_2:
	ldr	w8, [sp, #8]
	cmp	w8, #2
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_is_prime@PAGE
	add	x13, x13, l_arm_lite_block_table_is_prime@PAGEOFF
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
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #12]
	adrp	x8, l_arm_lite_block_table_is_prime@PAGE
	add	x8, x8, l_arm_lite_block_table_is_prime@PAGEOFF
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
LBB0_4:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #4]
	adrp	x8, l_arm_lite_block_table_is_prime@PAGE
	add	x8, x8, l_arm_lite_block_table_is_prime@PAGEOFF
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
	adrp	x13, l_arm_lite_block_table_is_prime@PAGE
	add	x13, x13, l_arm_lite_block_table_is_prime@PAGEOFF
	mov	w14, #10                        ; =0xa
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
	tbz	w8, #0, LBB0_10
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
	adrp	x13, l_arm_lite_block_table_is_prime@PAGE
	add	x13, x13, l_arm_lite_block_table_is_prime@PAGEOFF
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
	adrp	x8, l_arm_lite_block_table_is_prime@PAGE
	add	x8, x8, l_arm_lite_block_table_is_prime@PAGEOFF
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
LBB0_8:                                 ;   in Loop: Header=BB0_5 Depth=1
	adrp	x8, l_arm_lite_block_table_is_prime@PAGE
	add	x8, x8, l_arm_lite_block_table_is_prime@PAGEOFF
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
; %bb.9:                                ;   in Loop: Header=BB0_5 Depth=1
	ldr	w8, [sp, #4]
	add	w8, w8, #1
	str	w8, [sp, #4]
	adrp	x8, l_arm_lite_block_table_is_prime@PAGE
	add	x8, x8, l_arm_lite_block_table_is_prime@PAGEOFF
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
Ltmp10:                                 ; Block address taken
LBB0_10:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #12]
	adrp	x8, l_arm_lite_block_table_is_prime@PAGE
	add	x8, x8, l_arm_lite_block_table_is_prime@PAGEOFF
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
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	wzr, [x29, #-4]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #8]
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
Ltmp12:                                 ; Block address taken
LBB1_1:                                 ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #8]
	mov	w9, #10000                      ; =0x2710
	cmp	w8, w9
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #6                         ; =0x6
	mov	w15, #2                         ; =0x2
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
	tbz	w8, #0, LBB1_6
Ltmp13:                                 ; Block address taken
; %bb.2:                                ;   in Loop: Header=BB1_1 Depth=1
	ldr	w0, [sp, #8]
	bl	_is_prime
	cmp	w0, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #4                         ; =0x4
	mov	w15, #3                         ; =0x3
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
	tbz	w8, #0, LBB1_4
Ltmp14:                                 ; Block address taken
; %bb.3:                                ;   in Loop: Header=BB1_1 Depth=1
	ldr	w8, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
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
Ltmp15:                                 ; Block address taken
LBB1_4:                                 ;   in Loop: Header=BB1_1 Depth=1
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
Ltmp16:                                 ; Block address taken
; %bb.5:                                ;   in Loop: Header=BB1_1 Depth=1
	ldr	w8, [sp, #8]
	add	w8, w8, #1
	str	w8, [sp, #8]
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
	b	LBB1_1
Ltmp17:                                 ; Block address taken
LBB1_6:
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #32
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"primes, 1-100000: \n"

l_.str.1:                               ; @.str.1
	.asciz	"%d "

l_.str.2:                               ; @.str.2
	.asciz	"\n"

	.section	__DATA,__data
	.p2align	4, 0x0                          ; @arm_lite_block_table_is_prime
l_arm_lite_block_table_is_prime:
	.quad	_is_prime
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

	.p2align	4, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main
	.quad	Ltmp12
	.quad	Ltmp13
	.quad	Ltmp14
	.quad	Ltmp15
	.quad	Ltmp16
	.quad	Ltmp17

.subsections_via_symbols
