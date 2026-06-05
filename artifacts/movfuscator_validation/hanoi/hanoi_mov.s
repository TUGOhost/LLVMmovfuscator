	.section	__TEXT,__text,regular,pure_instructions
	.globl	_new_tower                      ; -- Begin function new_tower
	.p2align	2
_new_tower:                             ; @new_tower
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	w0, [x29, #-4]
	ldursw	x8, [x29, #-4]
	mov	x9, #16                         ; =0x10
	add	x1, x9, x8, lsl #2
	mov	x0, #1                          ; =0x1
	bl	_calloc
	str	x0, [sp]
	ldr	x8, [sp]
	add	x8, x8, #16
	ldr	x9, [sp]
	str	x8, [x9]
	ldr	x0, [sp]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #32
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_text                           ; -- Begin function text
	.p2align	2
_text:                                  ; @text
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	w0, [x29, #-4]
	stur	w1, [x29, #-8]
	stur	w2, [x29, #-12]
	str	x3, [sp, #24]
	adrp	x8, _height@PAGE
	add	x8, x8, _height@PAGEOFF
	ldr	w8, [x8]
	ldur	w9, [x29, #-4]
	sub	w8, w8, w9
	add	w8, w8, #1
	adrp	x9, _height@PAGE
	add	x9, x9, _height@PAGEOFF
	ldr	w9, [x9]
	add	w9, w9, #1
	ldur	w10, [x29, #-8]
	mov	w11, #1                         ; =0x1
	add	w10, w11, w10, lsl #1
	ldur	w11, [x29, #-12]
	neg	w11, w11
	madd	w9, w9, w10, w11
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	adrp	x8, l_arm_lite_block_table_text@PAGE
	add	x8, x8, l_arm_lite_block_table_text@PAGEOFF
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
LBB1_1:                                 ; =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-12]
	sub	w9, w8, #1
	stur	w9, [x29, #-12]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_text@PAGE
	add	x13, x13, l_arm_lite_block_table_text@PAGEOFF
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
	tbz	w8, #0, LBB1_3
Ltmp1:                                  ; Block address taken
; %bb.2:                                ;   in Loop: Header=BB1_1 Depth=1
	ldr	x8, [sp, #24]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	adrp	x8, l_arm_lite_block_table_text@PAGE
	add	x8, x8, l_arm_lite_block_table_text@PAGEOFF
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
Ltmp2:                                  ; Block address taken
LBB1_3:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #64
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_add_disk                       ; -- Begin function add_disk
	.p2align	2
_add_disk:                              ; @add_disk
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	w0, [x29, #-4]
	str	w1, [sp, #8]
	ldr	w8, [sp, #8]
	ldursw	x9, [x29, #-4]
	adrp	x10, _t@PAGE
	add	x10, x10, _t@PAGEOFF
	mov	x11, #8                         ; =0x8
	madd	x9, x9, x11, x10
	ldr	x9, [x9]
	ldr	x9, [x9]
	ldursw	x10, [x29, #-4]
	adrp	x11, _t@PAGE
	add	x11, x11, _t@PAGEOFF
	mov	x12, #8                         ; =0x8
	madd	x10, x10, x12, x11
	ldr	x10, [x10]
	ldr	w11, [x10, #8]
	add	w12, w11, #1
	str	w12, [x10, #8]
	sxtw	x10, w11
	mov	x11, #4                         ; =0x4
	madd	x9, x10, x11, x9
	str	w8, [x9]
	ldursw	x8, [x29, #-4]
	adrp	x9, _t@PAGE
	add	x9, x9, _t@PAGEOFF
	mov	x10, #8                         ; =0x8
	madd	x8, x8, x10, x9
	ldr	x8, [x8]
	ldr	w0, [x8, #8]
	ldur	w1, [x29, #-4]
	ldr	w2, [sp, #8]
	adrp	x8, l_.str.2@PAGE
	add	x3, x8, l_.str.2@PAGEOFF
	bl	_text
	mov	w0, #34464                      ; =0x86a0
	movk	w0, #1, lsl #16
	bl	_usleep
	adrp	x8, ___stdoutp@GOTPAGE
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
	ldr	x0, [x8]
	bl	_fflush
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #32
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_remove_disk                    ; -- Begin function remove_disk
	.p2align	2
_remove_disk:                           ; @remove_disk
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	w0, [x29, #-4]
	ldursw	x8, [x29, #-4]
	adrp	x9, _t@PAGE
	add	x9, x9, _t@PAGEOFF
	mov	x10, #8                         ; =0x8
	madd	x8, x8, x10, x9
	ldr	x8, [x8]
	ldr	x8, [x8]
	ldursw	x9, [x29, #-4]
	adrp	x10, _t@PAGE
	add	x10, x10, _t@PAGEOFF
	mov	x11, #8                         ; =0x8
	madd	x9, x9, x11, x10
	ldr	x9, [x9]
	ldr	w10, [x9, #8]
	sub	w10, w10, #1
	str	w10, [x9, #8]
	sxtw	x9, w10
	mov	x10, #4                         ; =0x4
	madd	x8, x9, x10, x8
	ldr	w8, [x8]
	str	w8, [sp, #8]
	ldursw	x8, [x29, #-4]
	adrp	x9, _t@PAGE
	add	x9, x9, _t@PAGEOFF
	mov	x10, #8                         ; =0x8
	madd	x8, x8, x10, x9
	ldr	x8, [x8]
	ldr	w8, [x8, #8]
	add	w0, w8, #1
	ldur	w1, [x29, #-4]
	ldr	w2, [sp, #8]
	adrp	x8, l_.str.3@PAGE
	add	x3, x8, l_.str.3@PAGEOFF
	bl	_text
	ldr	w0, [sp, #8]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #32
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_move                           ; -- Begin function move
	.p2align	2
_move:                                  ; @move
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	str	w0, [sp, #12]
	str	w1, [sp, #8]
	str	w2, [sp, #4]
	str	w3, [sp]
	ldr	w8, [sp, #12]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_move@PAGE
	add	x13, x13, l_arm_lite_block_table_move@PAGEOFF
	mov	w14, #1                         ; =0x1
	mov	w15, #2                         ; =0x2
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
	tbnz	w8, #0, LBB4_2
Ltmp3:                                  ; Block address taken
; %bb.1:
	adrp	x8, l_arm_lite_block_table_move@PAGE
	add	x8, x8, l_arm_lite_block_table_move@PAGEOFF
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
Ltmp4:                                  ; Block address taken
LBB4_2:
	ldr	w8, [sp, #12]
	sub	w0, w8, #1
	ldr	w1, [sp, #8]
	ldr	w2, [sp]
	ldr	w3, [sp, #4]
	bl	_move
	ldr	w19, [sp, #4]
	ldr	w0, [sp, #8]
	bl	_remove_disk
	mov	x1, x0
	mov	x0, x19
	bl	_add_disk
	ldr	w8, [sp, #12]
	sub	w0, w8, #1
	ldr	w1, [sp]
	ldr	w2, [sp, #4]
	ldr	w3, [sp, #8]
	bl	_move
	adrp	x8, l_arm_lite_block_table_move@PAGE
	add	x8, x8, l_arm_lite_block_table_move@PAGEOFF
	mov	w12, #3                         ; =0x3
	; InlineAsm Start
	adrp	x9, ___dispatch_target@PAGE
	add	x9, x9, ___dispatch_target@PAGEOFF
	str	w12, [x9]
	ldr	w10, [x9]
	ldr	x11, [x8, w10, uxtw #3]
	br	x11
	; InlineAsm End
Ltmp5:                                  ; Block address taken
LBB4_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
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
	str	w0, [sp, #8]
	str	x1, [sp]
	adrp	x8, l_.str.4@PAGE
	add	x0, x8, l_.str.4@PAGEOFF
	bl	_puts
	ldr	w8, [sp, #8]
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
	tbnz	w8, #0, LBB5_2
Ltmp6:                                  ; Block address taken
; %bb.1:
	ldr	x8, [sp]
	ldr	x0, [x8, #8]
	bl	_atoi
	adrp	x8, _height@PAGE
	add	x8, x8, _height@PAGEOFF
	str	w0, [x8]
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
	tbz	w8, #0, LBB5_3
Ltmp7:                                  ; Block address taken
LBB5_2:
	mov	w8, #8                          ; =0x8
	adrp	x9, _height@PAGE
	add	x9, x9, _height@PAGEOFF
	str	w8, [x9]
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
Ltmp8:                                  ; Block address taken
LBB5_3:
	str	wzr, [sp, #8]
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
Ltmp9:                                  ; Block address taken
LBB5_4:                                 ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #8]
	cmp	w8, #3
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
	tbz	w8, #0, LBB5_7
Ltmp10:                                 ; Block address taken
; %bb.5:                                ;   in Loop: Header=BB5_4 Depth=1
	adrp	x8, _height@PAGE
	add	x8, x8, _height@PAGEOFF
	ldr	w0, [x8]
	bl	_new_tower
	ldrsw	x8, [sp, #8]
	adrp	x9, _t@PAGE
	add	x9, x9, _t@PAGEOFF
	mov	x10, #8                         ; =0x8
	madd	x8, x8, x10, x9
	str	x0, [x8]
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
Ltmp11:                                 ; Block address taken
; %bb.6:                                ;   in Loop: Header=BB5_4 Depth=1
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
	b	LBB5_4
Ltmp12:                                 ; Block address taken
LBB5_7:
	adrp	x8, _height@PAGE
	add	x8, x8, _height@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #8]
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
Ltmp13:                                 ; Block address taken
LBB5_8:                                 ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #8]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #11                        ; =0xb
	mov	w15, #9                         ; =0x9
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
	tbz	w8, #0, LBB5_11
Ltmp14:                                 ; Block address taken
; %bb.9:                                ;   in Loop: Header=BB5_8 Depth=1
	ldr	w1, [sp, #8]
	mov	w0, #0                          ; =0x0
	bl	_add_disk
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
Ltmp15:                                 ; Block address taken
; %bb.10:                               ;   in Loop: Header=BB5_8 Depth=1
	ldr	w8, [sp, #8]
	sub	w8, w8, #1
	str	w8, [sp, #8]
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
	b	LBB5_8
Ltmp16:                                 ; Block address taken
LBB5_11:
	adrp	x8, _height@PAGE
	add	x8, x8, _height@PAGEOFF
	ldr	w0, [x8]
	mov	w1, #0                          ; =0x0
	mov	w2, #2                          ; =0x2
	mov	w3, #1                          ; =0x1
	bl	_move
	adrp	x8, l_.str.5@PAGE
	add	x3, x8, l_.str.5@PAGEOFF
	mov	w0, #1                          ; =0x1
	mov	w1, #0                          ; =0x0
	mov	w2, #1                          ; =0x1
	bl	_text
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #32
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"\033[%d;%dH"

	.globl	_height                         ; @height
.zerofill __DATA,__common,_height,4,2
l_.str.1:                               ; @.str.1
	.asciz	"%s"

	.globl	_t                              ; @t
.zerofill __DATA,__common,_t,24,3
l_.str.2:                               ; @.str.2
	.asciz	"=="

l_.str.3:                               ; @.str.3
	.asciz	"  "

l_.str.4:                               ; @.str.4
	.asciz	"\033[H\033[J"

l_.str.5:                               ; @.str.5
	.asciz	"\n"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @arm_lite_block_table_new_tower
l_arm_lite_block_table_new_tower:
	.quad	_new_tower

	.p2align	4, 0x0                          ; @arm_lite_block_table_text
l_arm_lite_block_table_text:
	.quad	_text
	.quad	Ltmp0
	.quad	Ltmp1
	.quad	Ltmp2

	.p2align	3, 0x0                          ; @arm_lite_block_table_add_disk
l_arm_lite_block_table_add_disk:
	.quad	_add_disk

	.p2align	3, 0x0                          ; @arm_lite_block_table_remove_disk
l_arm_lite_block_table_remove_disk:
	.quad	_remove_disk

	.p2align	4, 0x0                          ; @arm_lite_block_table_move
l_arm_lite_block_table_move:
	.quad	_move
	.quad	Ltmp3
	.quad	Ltmp4
	.quad	Ltmp5

	.p2align	4, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main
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

.subsections_via_symbols
