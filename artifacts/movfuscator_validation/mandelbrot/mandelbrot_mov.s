	.section	__TEXT,__literal4,4byte_literals
	.p2align	2, 0x0                          ; -- Begin function main
lCPI0_0:
	.long	0x3d4ccccd                      ; float 0.0500000007
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	sub	sp, sp, #2, lsl #12             ; =8192
	sub	sp, sp, #416
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	add	x19, sp, #200
	str	wzr, [sp, #84]
	mov	w8, #80                         ; =0x50
	str	w8, [sp, #72]
	mov	w8, #40                         ; =0x28
	str	w8, [sp, #68]
	fmov	s0, #-2.50000000
	str	s0, [sp, #56]
	fmov	s0, #1.50000000
	str	s0, [sp, #52]
	fmov	s0, #-1.00000000
	str	s0, [sp, #48]
	fmov	s0, #1.00000000
	str	s0, [sp, #44]
	adrp	x8, lCPI0_0@PAGE
	ldr	s0, [x8, lCPI0_0@PAGEOFF]
	str	s0, [sp, #40]
	adrp	x8, lCPI0_0@PAGE
	ldr	s0, [x8, lCPI0_0@PAGEOFF]
	str	s0, [sp, #36]
	mov	w8, #50                         ; =0x32
	str	w8, [sp, #12]
	fmov	s0, #2.00000000
	str	s0, [sp, #8]
	fmov	s0, #4.00000000
	str	s0, [sp, #4]
	str	wzr, [sp, #76]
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
LBB0_1:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_496 Depth 2
                                        ;       Child Loop BB0_1235 Depth 3
	ldr	w8, [sp, #76]
	cmp	w8, #40
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #17                        ; =0x11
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
	tbnz	w8, #0, LBB0_2
	b	LBB0_3035
Ltmp1:                                  ; Block address taken
LBB0_2:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #76]
	stur	w8, [x29, #-152]
	ldur	w8, [x29, #-152]
	cbnz	w8, LBB0_4
; %bb.3:                                ;   in Loop: Header=BB0_1 Depth=1
	stur	wzr, [x29, #-148]
	b	LBB0_51
LBB0_4:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-152]
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	b.ne	LBB0_6
; %bb.5:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-20]
	mov	w8, #158                        ; =0x9e
	stur	w8, [x29, #-24]
	stur	wzr, [x29, #-28]
	ldur	w8, [x29, #-20]
	ldur	w9, [x29, #-24]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-28]
	add	w8, w8, w9
	stur	w8, [x29, #-148]
	b	LBB0_51
LBB0_6:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-152]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	stur	w8, [x29, #-156]
	ldur	w8, [x29, #-156]
	ldur	w9, [x29, #-156]
	cbz	w9, LBB0_8
; %bb.7:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w9, [x29, #-152]
	neg	w9, w9
	b	LBB0_9
LBB0_8:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldur	w9, [x29, #-152]
LBB0_9:                                 ;   in Loop: Header=BB0_1 Depth=1
	stur	w8, [x29, #-132]
	mov	w8, #156                        ; =0x9c
	stur	w8, [x29, #-136]
	stur	w9, [x29, #-140]
	ldur	w8, [x29, #-140]
	stur	w8, [x29, #-32]
	stur	wzr, [x29, #-36]
	ldur	w8, [x29, #-32]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_11
; %bb.10:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-36]
	add	w8, w8, #16
	stur	w8, [x29, #-36]
	ldur	w8, [x29, #-32]
	lsl	w8, w8, #16
	stur	w8, [x29, #-32]
LBB0_11:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-32]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_13
; %bb.12:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-36]
	add	w8, w8, #8
	stur	w8, [x29, #-36]
	ldur	w8, [x29, #-32]
	lsl	w8, w8, #8
	stur	w8, [x29, #-32]
LBB0_13:                                ; %countLeadingZeros32.exit265
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-32]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldur	w9, [x29, #-36]
	add	w8, w9, w8
	stur	w8, [x29, #-36]
	ldur	w8, [x29, #-36]
	sub	w8, w8, #1
	stur	w8, [x29, #-144]
	ldur	w8, [x29, #-132]
	ldur	w9, [x29, #-136]
	ldur	w10, [x29, #-144]
	sub	w9, w9, w10
	ldur	w10, [x29, #-140]
	ldur	w11, [x29, #-144]
	lsl	w10, w10, w11
	stur	w8, [x29, #-100]
	stur	w9, [x29, #-104]
	stur	w10, [x29, #-108]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	stur	w8, [x29, #-112]
	ldur	w8, [x29, #-112]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	stur	w8, [x29, #-116]
	mov	w8, #64                         ; =0x40
	stur	w8, [x29, #-120]
	ldur	w8, [x29, #-116]
	cbnz	w8, LBB0_25
; %bb.14:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-112]
	cmp	w8, #1
	b.ne	LBB0_16
; %bb.15:                               ;   in Loop: Header=BB0_1 Depth=1
	stur	wzr, [x29, #-120]
	b	LBB0_24
LBB0_16:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #127                        ; =0x7f
	stur	w8, [x29, #-120]
	ldur	w8, [x29, #-100]
	cbz	w8, LBB0_20
; %bb.17:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-112]
	cmp	w8, #3
	b.ne	LBB0_19
; %bb.18:                               ;   in Loop: Header=BB0_1 Depth=1
	stur	wzr, [x29, #-120]
LBB0_19:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_23
LBB0_20:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-112]
	cmp	w8, #2
	b.ne	LBB0_22
; %bb.21:                               ;   in Loop: Header=BB0_1 Depth=1
	stur	wzr, [x29, #-120]
LBB0_22:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_23
LBB0_23:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_24
LBB0_24:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_25
LBB0_25:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-108]
	and	w8, w8, #0x7f
	stur	w8, [x29, #-124]
	ldur	w8, [x29, #-104]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_45
; %bb.26:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-104]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_29
; %bb.27:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-104]
	cmp	w8, #253
	b.ne	LBB0_30
; %bb.28:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-108]
	ldur	w9, [x29, #-120]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_30
LBB0_29:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #5                          ; =0x5
	stur	w8, [x29, #-40]
	ldur	w8, [x29, #-40]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldur	w8, [x29, #-100]
	stur	w8, [x29, #-44]
	mov	w8, #255                        ; =0xff
	stur	w8, [x29, #-48]
	stur	wzr, [x29, #-52]
	ldur	w8, [x29, #-44]
	ldur	w9, [x29, #-48]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-52]
	add	w8, w8, w9
	ldur	w9, [x29, #-120]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	stur	w8, [x29, #-96]
	b	LBB0_50
LBB0_30:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-104]
	tbz	w8, #31, LBB0_44
; %bb.31:                               ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_34
; %bb.32:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w9, [x29, #-104]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_34
; %bb.33:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-108]
	ldur	w9, [x29, #-120]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_34:                                ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	stur	w8, [x29, #-128]
	ldur	w8, [x29, #-108]
	ldur	w9, [x29, #-104]
	neg	w9, w9
	stur	w8, [x29, #-56]
	stur	w9, [x29, #-60]
	sub	x8, x29, #108
	str	x8, [x19, #8352]
	ldur	w8, [x29, #-60]
	cbnz	w8, LBB0_36
; %bb.35:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-56]
	stur	w8, [x29, #-76]
	b	LBB0_40
LBB0_36:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-60]
	cmp	w8, #32
	b.ge	LBB0_38
; %bb.37:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-56]
	ldur	w9, [x29, #-60]
	lsr	w8, w8, w9
	ldur	w9, [x29, #-56]
	ldur	w10, [x29, #-60]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	stur	w8, [x29, #-76]
	b	LBB0_39
LBB0_38:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-56]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	stur	w8, [x29, #-76]
LBB0_39:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_40
LBB0_40:                                ; %shift32RightJamming.exit264
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-76]
	ldr	x9, [x19, #8352]
	str	w8, [x9]
	stur	wzr, [x29, #-104]
	ldur	w8, [x29, #-108]
	and	w8, w8, #0x7f
	stur	w8, [x29, #-124]
	ldur	w8, [x29, #-128]
	cbz	w8, LBB0_43
; %bb.41:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-124]
	cbz	w8, LBB0_43
; %bb.42:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #2                          ; =0x2
	stur	w8, [x29, #-80]
	ldur	w8, [x29, #-80]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_43:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_44
LBB0_44:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_45
LBB0_45:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-124]
	cbz	w8, LBB0_47
; %bb.46:                               ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_47:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-108]
	ldur	w9, [x29, #-120]
	add	w8, w8, w9
	lsr	w8, w8, #7
	stur	w8, [x29, #-108]
	ldur	w8, [x29, #-124]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldur	w9, [x29, #-116]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldur	w9, [x29, #-108]
	and	w8, w9, w8
	stur	w8, [x29, #-108]
	ldur	w8, [x29, #-108]
	cbnz	w8, LBB0_49
; %bb.48:                               ;   in Loop: Header=BB0_1 Depth=1
	stur	wzr, [x29, #-104]
LBB0_49:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-100]
	ldur	w9, [x29, #-104]
	ldur	w10, [x29, #-108]
	stur	w8, [x29, #-84]
	stur	w9, [x29, #-88]
	stur	w10, [x29, #-92]
	ldur	w8, [x29, #-84]
	ldur	w9, [x29, #-88]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-92]
	add	w8, w8, w9
	stur	w8, [x29, #-96]
LBB0_50:                                ; %roundAndPackFloat32.exit263
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-96]
	stur	w8, [x29, #-148]
LBB0_51:                                ; %int32_to_float32.exit262
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-148]
	fmov	s0, w8
	ldr	s1, [sp, #36]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #8072]
	str	w9, [sp, #8068]
	ldr	w8, [sp, #8072]
	stur	w8, [x29, #-160]
	ldur	w8, [x29, #-160]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #8040]
	ldr	w8, [sp, #8072]
	stur	w8, [x29, #-164]
	ldur	w8, [x29, #-164]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #8052]
	ldr	w8, [sp, #8072]
	stur	w8, [x29, #-168]
	ldur	w8, [x29, #-168]
	lsr	w8, w8, #31
	str	w8, [sp, #8064]
	ldr	w8, [sp, #8068]
	stur	w8, [x29, #-172]
	ldur	w8, [x29, #-172]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #8036]
	ldr	w8, [sp, #8068]
	stur	w8, [x29, #-176]
	ldur	w8, [x29, #-176]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #8048]
	ldr	w8, [sp, #8068]
	stur	w8, [x29, #-180]
	ldur	w8, [x29, #-180]
	lsr	w8, w8, #31
	str	w8, [sp, #8060]
	ldr	w8, [sp, #8064]
	ldr	w9, [sp, #8060]
	eor	w8, w8, w9
	str	w8, [sp, #8056]
	ldr	w8, [sp, #8052]
	cmp	w8, #255
	b.ne	LBB0_85
; %bb.52:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8040]
	cbnz	w8, LBB0_55
; %bb.53:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8048]
	cmp	w8, #255
	b.ne	LBB0_82
; %bb.54:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8036]
	cbz	w8, LBB0_82
LBB0_55:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8072]
	ldr	w9, [sp, #8068]
	stur	w8, [x29, #-208]
	stur	w9, [x29, #-212]
	ldur	w8, [x29, #-208]
	stur	w8, [x29, #-184]
	ldur	w8, [x29, #-184]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	stur	w8, [x29, #-216]
	ldur	w8, [x29, #-208]
	stur	w8, [x29, #-188]
	ldur	w8, [x29, #-188]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_57
; %bb.56:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-188]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_57:                                ; %float32_is_signaling_nan.exit261
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	stur	w8, [x29, #-220]
	ldur	w8, [x29, #-212]
	stur	w8, [x29, #-192]
	ldur	w8, [x29, #-192]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	stur	w8, [x29, #-224]
	ldur	w8, [x29, #-212]
	stur	w8, [x29, #-196]
	ldur	w8, [x29, #-196]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_59
; %bb.58:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-196]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_59:                                ; %float32_is_signaling_nan.exit260
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	stur	w8, [x29, #-228]
	ldur	w8, [x29, #-208]
	orr	w8, w8, #0x400000
	stur	w8, [x29, #-208]
	ldur	w8, [x29, #-212]
	orr	w8, w8, #0x400000
	stur	w8, [x29, #-212]
	ldur	w8, [x29, #-220]
	ldur	w9, [x29, #-228]
	orr	w8, w8, w9
	cbz	w8, LBB0_61
; %bb.60:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	stur	w8, [x29, #-200]
	ldur	w8, [x29, #-200]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_61:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-220]
	cbz	w8, LBB0_68
; %bb.62:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-228]
	cbz	w8, LBB0_64
; %bb.63:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_72
LBB0_64:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-224]
	cbz	w8, LBB0_66
; %bb.65:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-212]
	b	LBB0_67
LBB0_66:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-208]
LBB0_67:                                ;   in Loop: Header=BB0_1 Depth=1
	stur	w8, [x29, #-204]
	b	LBB0_81
LBB0_68:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-216]
	cbz	w8, LBB0_80
; %bb.69:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-228]
	ldur	w9, [x29, #-224]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_71
; %bb.70:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-208]
	stur	w8, [x29, #-204]
	b	LBB0_81
LBB0_71:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_72
LBB0_72:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-208]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-212]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_74
; %bb.73:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-212]
	stur	w8, [x29, #-204]
	b	LBB0_81
LBB0_74:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-212]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-208]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_76
; %bb.75:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-208]
	stur	w8, [x29, #-204]
	b	LBB0_81
LBB0_76:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-208]
	ldur	w9, [x29, #-212]
	cmp	w8, w9
	b.hs	LBB0_78
; %bb.77:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-208]
	b	LBB0_79
LBB0_78:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-212]
LBB0_79:                                ;   in Loop: Header=BB0_1 Depth=1
	stur	w8, [x29, #-204]
	b	LBB0_81
LBB0_80:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-212]
	stur	w8, [x29, #-204]
LBB0_81:                                ; %propagateFloat32NaN.exit259
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-204]
	str	w8, [sp, #8076]
	b	LBB0_173
LBB0_82:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8048]
	ldr	w9, [sp, #8036]
	orr	w8, w8, w9
	cbnz	w8, LBB0_84
; %bb.83:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	stur	w8, [x29, #-232]
	ldur	w8, [x29, #-232]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #8076]
	b	LBB0_173
LBB0_84:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8056]
	stur	w8, [x29, #-236]
	mov	w8, #255                        ; =0xff
	stur	w8, [x29, #-240]
	stur	wzr, [x29, #-244]
	ldur	w8, [x29, #-236]
	ldur	w9, [x29, #-240]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-244]
	add	w8, w8, w9
	str	w8, [sp, #8076]
	b	LBB0_173
LBB0_85:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8048]
	cmp	w8, #255
	b.ne	LBB0_117
; %bb.86:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8036]
	cbz	w8, LBB0_114
; %bb.87:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8072]
	ldr	w9, [sp, #8068]
	str	w8, [sp, #8352]
	str	w9, [sp, #8348]
	ldr	w8, [sp, #8352]
	stur	w8, [x29, #-248]
	ldur	w8, [x29, #-248]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #8344]
	ldr	w8, [sp, #8352]
	stur	w8, [x29, #-252]
	ldur	w8, [x29, #-252]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_89
; %bb.88:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-252]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_89:                                ; %float32_is_signaling_nan.exit258
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #8340]
	ldr	w8, [sp, #8348]
	stur	w8, [x29, #-256]
	ldur	w8, [x29, #-256]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #8336]
	ldr	w8, [sp, #8348]
	str	w8, [sp, #8364]
	ldr	w8, [sp, #8364]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_91
; %bb.90:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8364]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_91:                                ; %float32_is_signaling_nan.exit257
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #8332]
	ldr	w8, [sp, #8352]
	orr	w8, w8, #0x400000
	str	w8, [sp, #8352]
	ldr	w8, [sp, #8348]
	orr	w8, w8, #0x400000
	str	w8, [sp, #8348]
	ldr	w8, [sp, #8340]
	ldr	w9, [sp, #8332]
	orr	w8, w8, w9
	cbz	w8, LBB0_93
; %bb.92:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #8360]
	ldr	w8, [sp, #8360]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_93:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8340]
	cbz	w8, LBB0_100
; %bb.94:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8332]
	cbz	w8, LBB0_96
; %bb.95:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_104
LBB0_96:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8336]
	cbz	w8, LBB0_98
; %bb.97:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8348]
	b	LBB0_99
LBB0_98:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8352]
LBB0_99:                                ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #8356]
	b	LBB0_113
LBB0_100:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8344]
	cbz	w8, LBB0_112
; %bb.101:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8332]
	ldr	w9, [sp, #8336]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_103
; %bb.102:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8352]
	str	w8, [sp, #8356]
	b	LBB0_113
LBB0_103:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_104
LBB0_104:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8352]
	lsl	w8, w8, #1
	ldr	w9, [sp, #8348]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_106
; %bb.105:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8348]
	str	w8, [sp, #8356]
	b	LBB0_113
LBB0_106:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8348]
	lsl	w8, w8, #1
	ldr	w9, [sp, #8352]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_108
; %bb.107:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8352]
	str	w8, [sp, #8356]
	b	LBB0_113
LBB0_108:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8352]
	ldr	w9, [sp, #8348]
	cmp	w8, w9
	b.hs	LBB0_110
; %bb.109:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8352]
	b	LBB0_111
LBB0_110:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8348]
LBB0_111:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #8356]
	b	LBB0_113
LBB0_112:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8348]
	str	w8, [sp, #8356]
LBB0_113:                               ; %propagateFloat32NaN.exit256
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8356]
	str	w8, [sp, #8076]
	b	LBB0_173
LBB0_114:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8052]
	ldr	w9, [sp, #8040]
	orr	w8, w8, w9
	cbnz	w8, LBB0_116
; %bb.115:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #8328]
	ldr	w8, [sp, #8328]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #8076]
	b	LBB0_173
LBB0_116:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8056]
	str	w8, [sp, #8324]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #8320]
	str	wzr, [sp, #8316]
	ldr	w8, [sp, #8324]
	ldr	w9, [sp, #8320]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #8316]
	add	w8, w8, w9
	str	w8, [sp, #8076]
	b	LBB0_173
LBB0_117:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8052]
	cbnz	w8, LBB0_125
; %bb.118:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8040]
	cbnz	w8, LBB0_120
; %bb.119:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8056]
	str	w8, [sp, #8312]
	str	wzr, [sp, #8308]
	str	wzr, [sp, #8304]
	ldr	w8, [sp, #8312]
	ldr	w9, [sp, #8308]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #8304]
	add	w8, w8, w9
	str	w8, [sp, #8076]
	b	LBB0_173
LBB0_120:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8040]
	str	w8, [sp, #8292]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3956
	str	x8, [x19, #8080]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3944
	str	x8, [x19, #8072]
	ldr	w8, [sp, #8292]
	str	w8, [sp, #8300]
	str	wzr, [sp, #8296]
	ldr	w8, [sp, #8300]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_122
; %bb.121:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8296]
	add	w8, w8, #16
	str	w8, [sp, #8296]
	ldr	w8, [sp, #8300]
	lsl	w8, w8, #16
	str	w8, [sp, #8300]
LBB0_122:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8300]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_124
; %bb.123:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8296]
	add	w8, w8, #8
	str	w8, [sp, #8296]
	ldr	w8, [sp, #8300]
	lsl	w8, w8, #8
	str	w8, [sp, #8300]
LBB0_124:                               ; %countLeadingZeros32.exit255
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8300]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #8296]
	add	w8, w9, w8
	str	w8, [sp, #8296]
	ldr	w8, [sp, #8296]
	sub	w8, w8, #8
	str	w8, [sp, #8268]
	ldr	w8, [sp, #8292]
	ldr	w9, [sp, #8268]
	lsl	w8, w8, w9
	ldr	x9, [x19, #8072]
	str	w8, [x9]
	ldr	w8, [sp, #8268]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #8080]
	str	w8, [x9]
LBB0_125:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8048]
	cbnz	w8, LBB0_133
; %bb.126:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8036]
	cbnz	w8, LBB0_128
; %bb.127:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8056]
	str	w8, [sp, #8264]
	str	wzr, [sp, #8260]
	str	wzr, [sp, #8256]
	ldr	w8, [sp, #8264]
	ldr	w9, [sp, #8260]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #8256]
	add	w8, w8, w9
	str	w8, [sp, #8076]
	b	LBB0_173
LBB0_128:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8036]
	str	w8, [sp, #8244]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3952
	str	x8, [x19, #8032]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3940
	str	x8, [x19, #8024]
	ldr	w8, [sp, #8244]
	str	w8, [sp, #8252]
	str	wzr, [sp, #8248]
	ldr	w8, [sp, #8252]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_130
; %bb.129:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8248]
	add	w8, w8, #16
	str	w8, [sp, #8248]
	ldr	w8, [sp, #8252]
	lsl	w8, w8, #16
	str	w8, [sp, #8252]
LBB0_130:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8252]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_132
; %bb.131:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8248]
	add	w8, w8, #8
	str	w8, [sp, #8248]
	ldr	w8, [sp, #8252]
	lsl	w8, w8, #8
	str	w8, [sp, #8252]
LBB0_132:                               ; %countLeadingZeros32.exit254
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8252]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #8248]
	add	w8, w9, w8
	str	w8, [sp, #8248]
	ldr	w8, [sp, #8248]
	sub	w8, w8, #8
	str	w8, [sp, #8220]
	ldr	w8, [sp, #8244]
	ldr	w9, [sp, #8220]
	lsl	w8, w8, w9
	ldr	x9, [x19, #8024]
	str	w8, [x9]
	ldr	w8, [sp, #8220]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #8032]
	str	w8, [x9]
LBB0_133:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8052]
	ldr	w9, [sp, #8048]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #8044]
	ldr	w8, [sp, #8040]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #8040]
	ldr	w8, [sp, #8036]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #8036]
	ldr	w8, [sp, #8040]
	ldr	w9, [sp, #8036]
	str	w8, [sp, #8216]
	str	w9, [sp, #8212]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3936
	str	x8, [x19, #8000]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3932
	str	x8, [x19, #7992]
	ldr	w8, [sp, #8216]
	strh	w8, [x19, #7988]
	ldr	w8, [sp, #8216]
	lsr	w8, w8, #16
	strh	w8, [x19, #7990]
	ldr	w8, [sp, #8212]
	strh	w8, [x19, #7984]
	ldr	w8, [sp, #8212]
	lsr	w8, w8, #16
	strh	w8, [x19, #7986]
	ldrh	w8, [x19, #7988]
	ldrh	w9, [x19, #7984]
	mul	w8, w8, w9
	str	w8, [sp, #8168]
	ldrh	w8, [x19, #7988]
	ldrh	w9, [x19, #7986]
	mul	w8, w8, w9
	str	w8, [sp, #8176]
	ldrh	w8, [x19, #7990]
	ldrh	w9, [x19, #7984]
	mul	w8, w8, w9
	str	w8, [sp, #8172]
	ldrh	w8, [x19, #7990]
	ldrh	w9, [x19, #7986]
	mul	w8, w8, w9
	str	w8, [sp, #8180]
	ldr	w8, [sp, #8172]
	ldr	w9, [sp, #8176]
	add	w8, w9, w8
	str	w8, [sp, #8176]
	ldr	w8, [sp, #8176]
	ldr	w9, [sp, #8172]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #8176]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #8180]
	add	w8, w9, w8
	str	w8, [sp, #8180]
	ldr	w8, [sp, #8176]
	lsl	w8, w8, #16
	str	w8, [sp, #8176]
	ldr	w8, [sp, #8176]
	ldr	w9, [sp, #8168]
	add	w8, w9, w8
	str	w8, [sp, #8168]
	ldr	w8, [sp, #8168]
	ldr	w9, [sp, #8176]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #8180]
	add	w8, w9, w8
	str	w8, [sp, #8180]
	ldr	w8, [sp, #8168]
	ldr	x9, [x19, #7992]
	str	w8, [x9]
	ldr	w8, [sp, #8180]
	ldr	x9, [x19, #8000]
	str	w8, [x9]
	ldr	w8, [sp, #8028]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #8032]
	orr	w8, w9, w8
	str	w8, [sp, #8032]
	ldr	w8, [sp, #8032]
	cmp	wzr, w8, lsl #1
	b.gt	LBB0_135
; %bb.134:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8032]
	lsl	w8, w8, #1
	str	w8, [sp, #8032]
	ldr	w8, [sp, #8044]
	sub	w8, w8, #1
	str	w8, [sp, #8044]
LBB0_135:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8056]
	ldr	w9, [sp, #8044]
	ldr	w10, [sp, #8032]
	str	w8, [sp, #8108]
	str	w9, [sp, #8104]
	str	w10, [sp, #8100]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #8096]
	ldr	w8, [sp, #8096]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #8092]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #8088]
	ldr	w8, [sp, #8092]
	cbnz	w8, LBB0_147
; %bb.136:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8096]
	cmp	w8, #1
	b.ne	LBB0_138
; %bb.137:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #8088]
	b	LBB0_146
LBB0_138:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #8088]
	ldr	w8, [sp, #8108]
	cbz	w8, LBB0_142
; %bb.139:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8096]
	cmp	w8, #3
	b.ne	LBB0_141
; %bb.140:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #8088]
LBB0_141:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_145
LBB0_142:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8096]
	cmp	w8, #2
	b.ne	LBB0_144
; %bb.143:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #8088]
LBB0_144:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_145
LBB0_145:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_146
LBB0_146:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_147
LBB0_147:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8100]
	and	w8, w8, #0x7f
	str	w8, [sp, #8084]
	ldr	w8, [sp, #8104]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_167
; %bb.148:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8104]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_151
; %bb.149:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8104]
	cmp	w8, #253
	b.ne	LBB0_152
; %bb.150:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8100]
	ldr	w9, [sp, #8088]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_152
LBB0_151:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #8164]
	ldr	w8, [sp, #8164]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #8108]
	str	w8, [sp, #8160]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #8156]
	str	wzr, [sp, #8152]
	ldr	w8, [sp, #8160]
	ldr	w9, [sp, #8156]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #8152]
	add	w8, w8, w9
	ldr	w9, [sp, #8088]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #8112]
	b	LBB0_172
LBB0_152:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8104]
	tbz	w8, #31, LBB0_166
; %bb.153:                              ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_156
; %bb.154:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w9, [sp, #8104]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_156
; %bb.155:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8100]
	ldr	w9, [sp, #8088]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_156:                               ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #8080]
	ldr	w8, [sp, #8100]
	ldr	w9, [sp, #8104]
	neg	w9, w9
	str	w8, [sp, #8148]
	str	w9, [sp, #8144]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #4004
	str	x8, [x19, #7936]
	ldr	w8, [sp, #8144]
	cbnz	w8, LBB0_158
; %bb.157:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8148]
	str	w8, [sp, #8132]
	b	LBB0_162
LBB0_158:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8144]
	cmp	w8, #32
	b.ge	LBB0_160
; %bb.159:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8148]
	ldr	w9, [sp, #8144]
	lsr	w8, w8, w9
	ldr	w9, [sp, #8148]
	ldr	w10, [sp, #8144]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #8132]
	b	LBB0_161
LBB0_160:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8148]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #8132]
LBB0_161:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_162
LBB0_162:                               ; %shift32RightJamming.exit253
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8132]
	ldr	x9, [x19, #7936]
	str	w8, [x9]
	str	wzr, [sp, #8104]
	ldr	w8, [sp, #8100]
	and	w8, w8, #0x7f
	str	w8, [sp, #8084]
	ldr	w8, [sp, #8080]
	cbz	w8, LBB0_165
; %bb.163:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8084]
	cbz	w8, LBB0_165
; %bb.164:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #8128]
	ldr	w8, [sp, #8128]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_165:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_166
LBB0_166:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_167
LBB0_167:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8084]
	cbz	w8, LBB0_169
; %bb.168:                              ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_169:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8100]
	ldr	w9, [sp, #8088]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #8100]
	ldr	w8, [sp, #8084]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #8092]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #8100]
	and	w8, w9, w8
	str	w8, [sp, #8100]
	ldr	w8, [sp, #8100]
	cbnz	w8, LBB0_171
; %bb.170:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #8104]
LBB0_171:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8108]
	ldr	w9, [sp, #8104]
	ldr	w10, [sp, #8100]
	str	w8, [sp, #8124]
	str	w9, [sp, #8120]
	str	w10, [sp, #8116]
	ldr	w8, [sp, #8124]
	ldr	w9, [sp, #8120]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #8116]
	add	w8, w8, w9
	str	w8, [sp, #8112]
LBB0_172:                               ; %roundAndPackFloat32.exit252
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8112]
	str	w8, [sp, #8076]
LBB0_173:                               ; %float32_mul.exit251
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8076]
	fmov	s0, w8
	fmov	w8, s0
	mov	w9, #-1082130432                ; =0xbf800000
	str	w9, [sp, #7260]
	str	w8, [sp, #7256]
	ldr	w8, [sp, #7260]
	str	w8, [sp, #8024]
	ldr	w8, [sp, #8024]
	lsr	w8, w8, #31
	str	w8, [sp, #7252]
	ldr	w8, [sp, #7256]
	str	w8, [sp, #8020]
	ldr	w8, [sp, #8020]
	lsr	w8, w8, #31
	str	w8, [sp, #7248]
	ldr	w8, [sp, #7252]
	ldr	w9, [sp, #7248]
	cmp	w8, w9
	b.ne	LBB0_331
; %bb.174:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7260]
	ldr	w9, [sp, #7256]
	ldr	w10, [sp, #7252]
	str	w8, [sp, #7696]
	str	w9, [sp, #7692]
	str	w10, [sp, #7688]
	ldr	w8, [sp, #7696]
	str	w8, [sp, #8016]
	ldr	w8, [sp, #8016]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #7672]
	ldr	w8, [sp, #7696]
	str	w8, [sp, #8012]
	ldr	w8, [sp, #8012]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #7684]
	ldr	w8, [sp, #7692]
	str	w8, [sp, #8008]
	ldr	w8, [sp, #8008]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #7668]
	ldr	w8, [sp, #7692]
	str	w8, [sp, #8004]
	ldr	w8, [sp, #8004]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #7680]
	ldr	w8, [sp, #7684]
	ldr	w9, [sp, #7680]
	sub	w8, w8, w9
	str	w8, [sp, #7660]
	ldr	w8, [sp, #7672]
	lsl	w8, w8, #6
	str	w8, [sp, #7672]
	ldr	w8, [sp, #7668]
	lsl	w8, w8, #6
	str	w8, [sp, #7668]
	ldr	w8, [sp, #7660]
	cmp	wzr, w8
	b.ge	LBB0_215
; %bb.175:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7684]
	cmp	w8, #255
	b.ne	LBB0_205
; %bb.176:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7672]
	cbz	w8, LBB0_204
; %bb.177:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7696]
	ldr	w9, [sp, #7692]
	str	w8, [sp, #7976]
	str	w9, [sp, #7972]
	ldr	w8, [sp, #7976]
	str	w8, [sp, #8000]
	ldr	w8, [sp, #8000]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7968]
	ldr	w8, [sp, #7976]
	str	w8, [sp, #7996]
	ldr	w8, [sp, #7996]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_179
; %bb.178:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7996]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_179:                               ; %float32_is_signaling_nan.exit250
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7964]
	ldr	w8, [sp, #7972]
	str	w8, [sp, #7992]
	ldr	w8, [sp, #7992]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7960]
	ldr	w8, [sp, #7972]
	str	w8, [sp, #7988]
	ldr	w8, [sp, #7988]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_181
; %bb.180:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7988]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_181:                               ; %float32_is_signaling_nan.exit249
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7956]
	ldr	w8, [sp, #7976]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7976]
	ldr	w8, [sp, #7972]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7972]
	ldr	w8, [sp, #7964]
	ldr	w9, [sp, #7956]
	orr	w8, w8, w9
	cbz	w8, LBB0_183
; %bb.182:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7984]
	ldr	w8, [sp, #7984]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_183:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7964]
	cbz	w8, LBB0_190
; %bb.184:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7956]
	cbz	w8, LBB0_186
; %bb.185:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_194
LBB0_186:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7960]
	cbz	w8, LBB0_188
; %bb.187:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7972]
	b	LBB0_189
LBB0_188:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7976]
LBB0_189:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7980]
	b	LBB0_203
LBB0_190:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7968]
	cbz	w8, LBB0_202
; %bb.191:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7956]
	ldr	w9, [sp, #7960]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_193
; %bb.192:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7976]
	str	w8, [sp, #7980]
	b	LBB0_203
LBB0_193:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_194
LBB0_194:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7976]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7972]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_196
; %bb.195:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7972]
	str	w8, [sp, #7980]
	b	LBB0_203
LBB0_196:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7972]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7976]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_198
; %bb.197:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7976]
	str	w8, [sp, #7980]
	b	LBB0_203
LBB0_198:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7976]
	ldr	w9, [sp, #7972]
	cmp	w8, w9
	b.hs	LBB0_200
; %bb.199:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7976]
	b	LBB0_201
LBB0_200:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7972]
LBB0_201:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7980]
	b	LBB0_203
LBB0_202:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7972]
	str	w8, [sp, #7980]
LBB0_203:                               ; %propagateFloat32NaN.exit248
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7980]
	str	w8, [sp, #7700]
	b	LBB0_330
LBB0_204:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7696]
	str	w8, [sp, #7700]
	b	LBB0_330
LBB0_205:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7680]
	cbnz	w8, LBB0_207
; %bb.206:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7660]
	sub	w8, w8, #1
	str	w8, [sp, #7660]
	b	LBB0_208
LBB0_207:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7668]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #7668]
LBB0_208:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7668]
	ldr	w9, [sp, #7660]
	str	w8, [sp, #7952]
	str	w9, [sp, #7948]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3572
	str	x8, [x19, #7736]
	ldr	w8, [sp, #7948]
	cbnz	w8, LBB0_210
; %bb.209:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7952]
	str	w8, [sp, #7932]
	b	LBB0_214
LBB0_210:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7948]
	cmp	w8, #32
	b.ge	LBB0_212
; %bb.211:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7952]
	ldr	w9, [sp, #7948]
	lsr	w8, w8, w9
	ldr	w9, [sp, #7952]
	ldr	w10, [sp, #7948]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #7932]
	b	LBB0_213
LBB0_212:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7952]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #7932]
LBB0_213:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_214
LBB0_214:                               ; %shift32RightJamming.exit247
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7932]
	ldr	x9, [x19, #7736]
	str	w8, [x9]
	ldr	w8, [sp, #7684]
	str	w8, [sp, #7676]
	b	LBB0_289
LBB0_215:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7660]
	tbz	w8, #31, LBB0_256
; %bb.216:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7680]
	cmp	w8, #255
	b.ne	LBB0_246
; %bb.217:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7668]
	cbz	w8, LBB0_245
; %bb.218:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7696]
	ldr	w9, [sp, #7692]
	str	w8, [sp, #7904]
	str	w9, [sp, #7900]
	ldr	w8, [sp, #7904]
	str	w8, [sp, #7928]
	ldr	w8, [sp, #7928]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7896]
	ldr	w8, [sp, #7904]
	str	w8, [sp, #7924]
	ldr	w8, [sp, #7924]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_220
; %bb.219:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7924]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_220:                               ; %float32_is_signaling_nan.exit246
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7892]
	ldr	w8, [sp, #7900]
	str	w8, [sp, #7920]
	ldr	w8, [sp, #7920]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7888]
	ldr	w8, [sp, #7900]
	str	w8, [sp, #7916]
	ldr	w8, [sp, #7916]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_222
; %bb.221:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7916]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_222:                               ; %float32_is_signaling_nan.exit245
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7884]
	ldr	w8, [sp, #7904]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7904]
	ldr	w8, [sp, #7900]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7900]
	ldr	w8, [sp, #7892]
	ldr	w9, [sp, #7884]
	orr	w8, w8, w9
	cbz	w8, LBB0_224
; %bb.223:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7912]
	ldr	w8, [sp, #7912]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_224:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7892]
	cbz	w8, LBB0_231
; %bb.225:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7884]
	cbz	w8, LBB0_227
; %bb.226:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_235
LBB0_227:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7888]
	cbz	w8, LBB0_229
; %bb.228:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7900]
	b	LBB0_230
LBB0_229:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7904]
LBB0_230:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7908]
	b	LBB0_244
LBB0_231:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7896]
	cbz	w8, LBB0_243
; %bb.232:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7884]
	ldr	w9, [sp, #7888]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_234
; %bb.233:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7904]
	str	w8, [sp, #7908]
	b	LBB0_244
LBB0_234:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_235
LBB0_235:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7904]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7900]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_237
; %bb.236:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7900]
	str	w8, [sp, #7908]
	b	LBB0_244
LBB0_237:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7900]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7904]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_239
; %bb.238:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7904]
	str	w8, [sp, #7908]
	b	LBB0_244
LBB0_239:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7904]
	ldr	w9, [sp, #7900]
	cmp	w8, w9
	b.hs	LBB0_241
; %bb.240:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7904]
	b	LBB0_242
LBB0_241:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7900]
LBB0_242:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7908]
	b	LBB0_244
LBB0_243:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7900]
	str	w8, [sp, #7908]
LBB0_244:                               ; %propagateFloat32NaN.exit244
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7908]
	str	w8, [sp, #7700]
	b	LBB0_330
LBB0_245:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7688]
	str	w8, [sp, #7880]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #7876]
	str	wzr, [sp, #7872]
	ldr	w8, [sp, #7880]
	ldr	w9, [sp, #7876]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7872]
	add	w8, w8, w9
	str	w8, [sp, #7700]
	b	LBB0_330
LBB0_246:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7684]
	cbnz	w8, LBB0_248
; %bb.247:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7660]
	add	w8, w8, #1
	str	w8, [sp, #7660]
	b	LBB0_249
LBB0_248:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7672]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #7672]
LBB0_249:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7672]
	ldr	w9, [sp, #7660]
	neg	w9, w9
	str	w8, [sp, #7868]
	str	w9, [sp, #7864]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3576
	str	x8, [x19, #7656]
	ldr	w8, [sp, #7864]
	cbnz	w8, LBB0_251
; %bb.250:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7868]
	str	w8, [sp, #7852]
	b	LBB0_255
LBB0_251:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7864]
	cmp	w8, #32
	b.ge	LBB0_253
; %bb.252:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7868]
	ldr	w9, [sp, #7864]
	lsr	w8, w8, w9
	ldr	w9, [sp, #7868]
	ldr	w10, [sp, #7864]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #7852]
	b	LBB0_254
LBB0_253:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7868]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #7852]
LBB0_254:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_255
LBB0_255:                               ; %shift32RightJamming.exit243
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7852]
	ldr	x9, [x19, #7656]
	str	w8, [x9]
	ldr	w8, [sp, #7680]
	str	w8, [sp, #7676]
	b	LBB0_289
LBB0_256:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7684]
	cmp	w8, #255
	b.ne	LBB0_286
; %bb.257:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7672]
	ldr	w9, [sp, #7668]
	orr	w8, w8, w9
	cbz	w8, LBB0_285
; %bb.258:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7696]
	ldr	w9, [sp, #7692]
	str	w8, [sp, #7824]
	str	w9, [sp, #7820]
	ldr	w8, [sp, #7824]
	str	w8, [sp, #7848]
	ldr	w8, [sp, #7848]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7816]
	ldr	w8, [sp, #7824]
	str	w8, [sp, #7844]
	ldr	w8, [sp, #7844]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_260
; %bb.259:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7844]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_260:                               ; %float32_is_signaling_nan.exit242
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7812]
	ldr	w8, [sp, #7820]
	str	w8, [sp, #7840]
	ldr	w8, [sp, #7840]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7808]
	ldr	w8, [sp, #7820]
	str	w8, [sp, #7836]
	ldr	w8, [sp, #7836]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_262
; %bb.261:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7836]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_262:                               ; %float32_is_signaling_nan.exit241
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7804]
	ldr	w8, [sp, #7824]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7824]
	ldr	w8, [sp, #7820]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7820]
	ldr	w8, [sp, #7812]
	ldr	w9, [sp, #7804]
	orr	w8, w8, w9
	cbz	w8, LBB0_264
; %bb.263:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7832]
	ldr	w8, [sp, #7832]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_264:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7812]
	cbz	w8, LBB0_271
; %bb.265:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7804]
	cbz	w8, LBB0_267
; %bb.266:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_275
LBB0_267:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7808]
	cbz	w8, LBB0_269
; %bb.268:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7820]
	b	LBB0_270
LBB0_269:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7824]
LBB0_270:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7828]
	b	LBB0_284
LBB0_271:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7816]
	cbz	w8, LBB0_283
; %bb.272:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7804]
	ldr	w9, [sp, #7808]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_274
; %bb.273:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7824]
	str	w8, [sp, #7828]
	b	LBB0_284
LBB0_274:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_275
LBB0_275:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7824]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7820]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_277
; %bb.276:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7820]
	str	w8, [sp, #7828]
	b	LBB0_284
LBB0_277:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7820]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7824]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_279
; %bb.278:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7824]
	str	w8, [sp, #7828]
	b	LBB0_284
LBB0_279:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7824]
	ldr	w9, [sp, #7820]
	cmp	w8, w9
	b.hs	LBB0_281
; %bb.280:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7824]
	b	LBB0_282
LBB0_281:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7820]
LBB0_282:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7828]
	b	LBB0_284
LBB0_283:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7820]
	str	w8, [sp, #7828]
LBB0_284:                               ; %propagateFloat32NaN.exit240
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7828]
	str	w8, [sp, #7700]
	b	LBB0_330
LBB0_285:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7696]
	str	w8, [sp, #7700]
	b	LBB0_330
LBB0_286:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7684]
	cbnz	w8, LBB0_288
; %bb.287:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7688]
	ldr	w9, [sp, #7672]
	ldr	w10, [sp, #7668]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #7800]
	str	wzr, [sp, #7796]
	str	w9, [sp, #7792]
	ldr	w8, [sp, #7800]
	ldr	w9, [sp, #7796]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7792]
	add	w8, w8, w9
	str	w8, [sp, #7700]
	b	LBB0_330
LBB0_288:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7672]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #7668]
	add	w8, w8, w9
	str	w8, [sp, #7664]
	ldr	w8, [sp, #7684]
	str	w8, [sp, #7676]
	b	LBB0_292
LBB0_289:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7672]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #7672]
	ldr	w8, [sp, #7672]
	ldr	w9, [sp, #7668]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #7664]
	ldr	w8, [sp, #7676]
	sub	w8, w8, #1
	str	w8, [sp, #7676]
	ldr	w8, [sp, #7664]
	tbz	w8, #31, LBB0_291
; %bb.290:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7672]
	ldr	w9, [sp, #7668]
	add	w8, w8, w9
	str	w8, [sp, #7664]
	ldr	w8, [sp, #7676]
	add	w8, w8, #1
	str	w8, [sp, #7676]
LBB0_291:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_292
LBB0_292:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7688]
	ldr	w9, [sp, #7676]
	ldr	w10, [sp, #7664]
	str	w8, [sp, #7732]
	str	w9, [sp, #7728]
	str	w10, [sp, #7724]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #7720]
	ldr	w8, [sp, #7720]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #7716]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #7712]
	ldr	w8, [sp, #7716]
	cbnz	w8, LBB0_304
; %bb.293:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7720]
	cmp	w8, #1
	b.ne	LBB0_295
; %bb.294:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #7712]
	b	LBB0_303
LBB0_295:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #7712]
	ldr	w8, [sp, #7732]
	cbz	w8, LBB0_299
; %bb.296:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7720]
	cmp	w8, #3
	b.ne	LBB0_298
; %bb.297:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #7712]
LBB0_298:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_302
LBB0_299:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7720]
	cmp	w8, #2
	b.ne	LBB0_301
; %bb.300:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #7712]
LBB0_301:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_302
LBB0_302:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_303
LBB0_303:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_304
LBB0_304:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7724]
	and	w8, w8, #0x7f
	str	w8, [sp, #7708]
	ldr	w8, [sp, #7728]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_324
; %bb.305:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7728]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_308
; %bb.306:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7728]
	cmp	w8, #253
	b.ne	LBB0_309
; %bb.307:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7724]
	ldr	w9, [sp, #7712]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_309
LBB0_308:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #7788]
	ldr	w8, [sp, #7788]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #7732]
	str	w8, [sp, #7784]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #7780]
	str	wzr, [sp, #7776]
	ldr	w8, [sp, #7784]
	ldr	w9, [sp, #7780]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7776]
	add	w8, w8, w9
	ldr	w9, [sp, #7712]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #7736]
	b	LBB0_329
LBB0_309:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7728]
	tbz	w8, #31, LBB0_323
; %bb.310:                              ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_313
; %bb.311:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w9, [sp, #7728]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_313
; %bb.312:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7724]
	ldr	w9, [sp, #7712]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_313:                               ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7704]
	ldr	w8, [sp, #7724]
	ldr	w9, [sp, #7728]
	neg	w9, w9
	str	w8, [sp, #7772]
	str	w9, [sp, #7768]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3628
	str	x8, [x19, #7560]
	ldr	w8, [sp, #7768]
	cbnz	w8, LBB0_315
; %bb.314:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7772]
	str	w8, [sp, #7756]
	b	LBB0_319
LBB0_315:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7768]
	cmp	w8, #32
	b.ge	LBB0_317
; %bb.316:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7772]
	ldr	w9, [sp, #7768]
	lsr	w8, w8, w9
	ldr	w9, [sp, #7772]
	ldr	w10, [sp, #7768]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #7756]
	b	LBB0_318
LBB0_317:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7772]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #7756]
LBB0_318:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_319
LBB0_319:                               ; %shift32RightJamming.exit239
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7756]
	ldr	x9, [x19, #7560]
	str	w8, [x9]
	str	wzr, [sp, #7728]
	ldr	w8, [sp, #7724]
	and	w8, w8, #0x7f
	str	w8, [sp, #7708]
	ldr	w8, [sp, #7704]
	cbz	w8, LBB0_322
; %bb.320:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7708]
	cbz	w8, LBB0_322
; %bb.321:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #7752]
	ldr	w8, [sp, #7752]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_322:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_323
LBB0_323:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_324
LBB0_324:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7708]
	cbz	w8, LBB0_326
; %bb.325:                              ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_326:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7724]
	ldr	w9, [sp, #7712]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #7724]
	ldr	w8, [sp, #7708]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #7716]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #7724]
	and	w8, w9, w8
	str	w8, [sp, #7724]
	ldr	w8, [sp, #7724]
	cbnz	w8, LBB0_328
; %bb.327:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #7728]
LBB0_328:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7732]
	ldr	w9, [sp, #7728]
	ldr	w10, [sp, #7724]
	str	w8, [sp, #7748]
	str	w9, [sp, #7744]
	str	w10, [sp, #7740]
	ldr	w8, [sp, #7748]
	ldr	w9, [sp, #7744]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7740]
	add	w8, w8, w9
	str	w8, [sp, #7736]
LBB0_329:                               ; %roundAndPackFloat32.exit238
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7736]
	str	w8, [sp, #7700]
LBB0_330:                               ; %addFloat32Sigs.exit237
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7700]
	str	w8, [sp, #7264]
	b	LBB0_495
LBB0_331:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7260]
	ldr	w9, [sp, #7256]
	ldr	w10, [sp, #7252]
	str	w8, [sp, #7304]
	str	w9, [sp, #7300]
	str	w10, [sp, #7296]
	ldr	w8, [sp, #7304]
	str	w8, [sp, #7656]
	ldr	w8, [sp, #7656]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #7280]
	ldr	w8, [sp, #7304]
	str	w8, [sp, #7652]
	ldr	w8, [sp, #7652]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #7292]
	ldr	w8, [sp, #7300]
	str	w8, [sp, #7648]
	ldr	w8, [sp, #7648]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #7276]
	ldr	w8, [sp, #7300]
	str	w8, [sp, #7644]
	ldr	w8, [sp, #7644]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #7288]
	ldr	w8, [sp, #7292]
	ldr	w9, [sp, #7288]
	sub	w8, w8, w9
	str	w8, [sp, #7268]
	ldr	w8, [sp, #7280]
	lsl	w8, w8, #7
	str	w8, [sp, #7280]
	ldr	w8, [sp, #7276]
	lsl	w8, w8, #7
	str	w8, [sp, #7276]
	ldr	w8, [sp, #7268]
	cmp	wzr, w8
	b.ge	LBB0_333
; %bb.332:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7292]
	cmp	w8, #255
	b.eq	LBB0_412
	b	LBB0_441
LBB0_333:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7268]
	tbz	w8, #31, LBB0_335
; %bb.334:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7288]
	cmp	w8, #255
	b.eq	LBB0_372
	b	LBB0_401
LBB0_335:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7292]
	cmp	w8, #255
	b.ne	LBB0_365
; %bb.336:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7280]
	ldr	w9, [sp, #7276]
	orr	w8, w8, w9
	cbz	w8, LBB0_364
; %bb.337:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7304]
	ldr	w9, [sp, #7300]
	str	w8, [sp, #7616]
	str	w9, [sp, #7612]
	ldr	w8, [sp, #7616]
	str	w8, [sp, #7640]
	ldr	w8, [sp, #7640]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7608]
	ldr	w8, [sp, #7616]
	str	w8, [sp, #7636]
	ldr	w8, [sp, #7636]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_339
; %bb.338:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7636]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_339:                               ; %float32_is_signaling_nan.exit236
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7604]
	ldr	w8, [sp, #7612]
	str	w8, [sp, #7632]
	ldr	w8, [sp, #7632]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7600]
	ldr	w8, [sp, #7612]
	str	w8, [sp, #7628]
	ldr	w8, [sp, #7628]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_341
; %bb.340:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7628]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_341:                               ; %float32_is_signaling_nan.exit235
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7596]
	ldr	w8, [sp, #7616]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7616]
	ldr	w8, [sp, #7612]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7612]
	ldr	w8, [sp, #7604]
	ldr	w9, [sp, #7596]
	orr	w8, w8, w9
	cbz	w8, LBB0_343
; %bb.342:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7624]
	ldr	w8, [sp, #7624]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_343:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7604]
	cbz	w8, LBB0_350
; %bb.344:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7596]
	cbz	w8, LBB0_346
; %bb.345:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_354
LBB0_346:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7600]
	cbz	w8, LBB0_348
; %bb.347:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7612]
	b	LBB0_349
LBB0_348:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7616]
LBB0_349:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7620]
	b	LBB0_363
LBB0_350:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7608]
	cbz	w8, LBB0_362
; %bb.351:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7596]
	ldr	w9, [sp, #7600]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_353
; %bb.352:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7616]
	str	w8, [sp, #7620]
	b	LBB0_363
LBB0_353:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_354
LBB0_354:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7616]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7612]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_356
; %bb.355:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7612]
	str	w8, [sp, #7620]
	b	LBB0_363
LBB0_356:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7612]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7616]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_358
; %bb.357:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7616]
	str	w8, [sp, #7620]
	b	LBB0_363
LBB0_358:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7616]
	ldr	w9, [sp, #7612]
	cmp	w8, w9
	b.hs	LBB0_360
; %bb.359:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7616]
	b	LBB0_361
LBB0_360:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7612]
LBB0_361:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7620]
	b	LBB0_363
LBB0_362:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7612]
	str	w8, [sp, #7620]
LBB0_363:                               ; %propagateFloat32NaN.exit234
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7620]
	str	w8, [sp, #7308]
	b	LBB0_494
LBB0_364:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7592]
	ldr	w8, [sp, #7592]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #7308]
	b	LBB0_494
LBB0_365:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7292]
	cbnz	w8, LBB0_367
; %bb.366:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #7292]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #7288]
LBB0_367:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7276]
	ldr	w9, [sp, #7280]
	cmp	w8, w9
	b.hs	LBB0_369
; %bb.368:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_451
LBB0_369:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7280]
	ldr	w9, [sp, #7276]
	cmp	w8, w9
	b.hs	LBB0_371
; %bb.370:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_411
LBB0_371:                               ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #7588]
	str	wzr, [sp, #7584]
	str	wzr, [sp, #7580]
	ldr	w8, [sp, #7588]
	ldr	w9, [sp, #7584]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7580]
	add	w8, w8, w9
	str	w8, [sp, #7308]
	b	LBB0_494
LBB0_372:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7276]
	cbz	w8, LBB0_400
; %bb.373:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7304]
	ldr	w9, [sp, #7300]
	str	w8, [sp, #7552]
	str	w9, [sp, #7548]
	ldr	w8, [sp, #7552]
	str	w8, [sp, #7576]
	ldr	w8, [sp, #7576]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7544]
	ldr	w8, [sp, #7552]
	str	w8, [sp, #7572]
	ldr	w8, [sp, #7572]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_375
; %bb.374:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7572]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_375:                               ; %float32_is_signaling_nan.exit233
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7540]
	ldr	w8, [sp, #7548]
	str	w8, [sp, #7568]
	ldr	w8, [sp, #7568]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7536]
	ldr	w8, [sp, #7548]
	str	w8, [sp, #7564]
	ldr	w8, [sp, #7564]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_377
; %bb.376:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7564]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_377:                               ; %float32_is_signaling_nan.exit232
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7532]
	ldr	w8, [sp, #7552]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7552]
	ldr	w8, [sp, #7548]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7548]
	ldr	w8, [sp, #7540]
	ldr	w9, [sp, #7532]
	orr	w8, w8, w9
	cbz	w8, LBB0_379
; %bb.378:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7560]
	ldr	w8, [sp, #7560]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_379:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7540]
	cbz	w8, LBB0_386
; %bb.380:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7532]
	cbz	w8, LBB0_382
; %bb.381:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_390
LBB0_382:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7536]
	cbz	w8, LBB0_384
; %bb.383:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7548]
	b	LBB0_385
LBB0_384:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7552]
LBB0_385:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7556]
	b	LBB0_399
LBB0_386:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7544]
	cbz	w8, LBB0_398
; %bb.387:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7532]
	ldr	w9, [sp, #7536]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_389
; %bb.388:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7552]
	str	w8, [sp, #7556]
	b	LBB0_399
LBB0_389:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_390
LBB0_390:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7552]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7548]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_392
; %bb.391:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7548]
	str	w8, [sp, #7556]
	b	LBB0_399
LBB0_392:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7548]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7552]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_394
; %bb.393:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7552]
	str	w8, [sp, #7556]
	b	LBB0_399
LBB0_394:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7552]
	ldr	w9, [sp, #7548]
	cmp	w8, w9
	b.hs	LBB0_396
; %bb.395:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7552]
	b	LBB0_397
LBB0_396:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7548]
LBB0_397:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7556]
	b	LBB0_399
LBB0_398:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7548]
	str	w8, [sp, #7556]
LBB0_399:                               ; %propagateFloat32NaN.exit231
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7556]
	str	w8, [sp, #7308]
	b	LBB0_494
LBB0_400:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7296]
	eor	w8, w8, #0x1
	str	w8, [sp, #7528]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #7524]
	str	wzr, [sp, #7520]
	ldr	w8, [sp, #7528]
	ldr	w9, [sp, #7524]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7520]
	add	w8, w8, w9
	str	w8, [sp, #7308]
	b	LBB0_494
LBB0_401:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7292]
	cbnz	w8, LBB0_403
; %bb.402:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7268]
	add	w8, w8, #1
	str	w8, [sp, #7268]
	b	LBB0_404
LBB0_403:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7280]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #7280]
LBB0_404:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7280]
	ldr	w9, [sp, #7268]
	neg	w9, w9
	str	w8, [sp, #7516]
	str	w9, [sp, #7512]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3184
	str	x8, [x19, #7304]
	ldr	w8, [sp, #7512]
	cbnz	w8, LBB0_406
; %bb.405:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7516]
	str	w8, [sp, #7500]
	b	LBB0_410
LBB0_406:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7512]
	cmp	w8, #32
	b.ge	LBB0_408
; %bb.407:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7516]
	ldr	w9, [sp, #7512]
	lsr	w8, w8, w9
	ldr	w9, [sp, #7516]
	ldr	w10, [sp, #7512]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #7500]
	b	LBB0_409
LBB0_408:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7516]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #7500]
LBB0_409:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_410
LBB0_410:                               ; %shift32RightJamming.exit230
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7500]
	ldr	x9, [x19, #7304]
	str	w8, [x9]
	ldr	w8, [sp, #7276]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #7276]
LBB0_411:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7276]
	ldr	w9, [sp, #7280]
	sub	w8, w8, w9
	str	w8, [sp, #7272]
	ldr	w8, [sp, #7288]
	str	w8, [sp, #7284]
	ldr	w8, [sp, #7296]
	eor	w8, w8, #0x1
	str	w8, [sp, #7296]
	b	LBB0_452
LBB0_412:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7280]
	cbz	w8, LBB0_440
; %bb.413:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7304]
	ldr	w9, [sp, #7300]
	str	w8, [sp, #7472]
	str	w9, [sp, #7468]
	ldr	w8, [sp, #7472]
	str	w8, [sp, #7496]
	ldr	w8, [sp, #7496]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7464]
	ldr	w8, [sp, #7472]
	str	w8, [sp, #7492]
	ldr	w8, [sp, #7492]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_415
; %bb.414:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7492]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_415:                               ; %float32_is_signaling_nan.exit229
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7460]
	ldr	w8, [sp, #7468]
	str	w8, [sp, #7488]
	ldr	w8, [sp, #7488]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7456]
	ldr	w8, [sp, #7468]
	str	w8, [sp, #7484]
	ldr	w8, [sp, #7484]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_417
; %bb.416:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7484]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_417:                               ; %float32_is_signaling_nan.exit228
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7452]
	ldr	w8, [sp, #7472]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7472]
	ldr	w8, [sp, #7468]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7468]
	ldr	w8, [sp, #7460]
	ldr	w9, [sp, #7452]
	orr	w8, w8, w9
	cbz	w8, LBB0_419
; %bb.418:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7480]
	ldr	w8, [sp, #7480]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_419:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7460]
	cbz	w8, LBB0_426
; %bb.420:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7452]
	cbz	w8, LBB0_422
; %bb.421:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_430
LBB0_422:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7456]
	cbz	w8, LBB0_424
; %bb.423:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7468]
	b	LBB0_425
LBB0_424:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7472]
LBB0_425:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7476]
	b	LBB0_439
LBB0_426:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7464]
	cbz	w8, LBB0_438
; %bb.427:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7452]
	ldr	w9, [sp, #7456]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_429
; %bb.428:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7472]
	str	w8, [sp, #7476]
	b	LBB0_439
LBB0_429:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_430
LBB0_430:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7472]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7468]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_432
; %bb.431:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7468]
	str	w8, [sp, #7476]
	b	LBB0_439
LBB0_432:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7468]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7472]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_434
; %bb.433:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7472]
	str	w8, [sp, #7476]
	b	LBB0_439
LBB0_434:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7472]
	ldr	w9, [sp, #7468]
	cmp	w8, w9
	b.hs	LBB0_436
; %bb.435:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7472]
	b	LBB0_437
LBB0_436:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7468]
LBB0_437:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #7476]
	b	LBB0_439
LBB0_438:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7468]
	str	w8, [sp, #7476]
LBB0_439:                               ; %propagateFloat32NaN.exit227
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7476]
	str	w8, [sp, #7308]
	b	LBB0_494
LBB0_440:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7304]
	str	w8, [sp, #7308]
	b	LBB0_494
LBB0_441:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7288]
	cbnz	w8, LBB0_443
; %bb.442:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7268]
	sub	w8, w8, #1
	str	w8, [sp, #7268]
	b	LBB0_444
LBB0_443:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7276]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #7276]
LBB0_444:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7276]
	ldr	w9, [sp, #7268]
	str	w8, [sp, #7448]
	str	w9, [sp, #7444]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3180
	str	x8, [x19, #7232]
	ldr	w8, [sp, #7444]
	cbnz	w8, LBB0_446
; %bb.445:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7448]
	str	w8, [sp, #7428]
	b	LBB0_450
LBB0_446:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7444]
	cmp	w8, #32
	b.ge	LBB0_448
; %bb.447:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7448]
	ldr	w9, [sp, #7444]
	lsr	w8, w8, w9
	ldr	w9, [sp, #7448]
	ldr	w10, [sp, #7444]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #7428]
	b	LBB0_449
LBB0_448:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7448]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #7428]
LBB0_449:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_450
LBB0_450:                               ; %shift32RightJamming.exit226
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7428]
	ldr	x9, [x19, #7232]
	str	w8, [x9]
	ldr	w8, [sp, #7280]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #7280]
LBB0_451:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7280]
	ldr	w9, [sp, #7276]
	sub	w8, w8, w9
	str	w8, [sp, #7272]
	ldr	w8, [sp, #7292]
	str	w8, [sp, #7284]
LBB0_452:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7284]
	sub	w8, w8, #1
	str	w8, [sp, #7284]
	ldr	w8, [sp, #7296]
	ldr	w9, [sp, #7284]
	ldr	w10, [sp, #7272]
	str	w8, [sp, #7324]
	str	w9, [sp, #7320]
	str	w10, [sp, #7316]
	ldr	w8, [sp, #7316]
	str	w8, [sp, #7424]
	str	wzr, [sp, #7420]
	ldr	w8, [sp, #7424]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_454
; %bb.453:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7420]
	add	w8, w8, #16
	str	w8, [sp, #7420]
	ldr	w8, [sp, #7424]
	lsl	w8, w8, #16
	str	w8, [sp, #7424]
LBB0_454:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7424]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_456
; %bb.455:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7420]
	add	w8, w8, #8
	str	w8, [sp, #7420]
	ldr	w8, [sp, #7424]
	lsl	w8, w8, #8
	str	w8, [sp, #7424]
LBB0_456:                               ; %countLeadingZeros32.exit225
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7424]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #7420]
	add	w8, w9, w8
	str	w8, [sp, #7420]
	ldr	w8, [sp, #7420]
	sub	w8, w8, #1
	str	w8, [sp, #7312]
	ldr	w8, [sp, #7324]
	ldr	w9, [sp, #7320]
	ldr	w10, [sp, #7312]
	sub	w9, w9, w10
	ldr	w10, [sp, #7316]
	ldr	w11, [sp, #7312]
	lsl	w10, w10, w11
	str	w8, [sp, #7356]
	str	w9, [sp, #7352]
	str	w10, [sp, #7348]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #7344]
	ldr	w8, [sp, #7344]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #7340]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #7336]
	ldr	w8, [sp, #7340]
	cbnz	w8, LBB0_468
; %bb.457:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7344]
	cmp	w8, #1
	b.ne	LBB0_459
; %bb.458:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #7336]
	b	LBB0_467
LBB0_459:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #7336]
	ldr	w8, [sp, #7356]
	cbz	w8, LBB0_463
; %bb.460:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7344]
	cmp	w8, #3
	b.ne	LBB0_462
; %bb.461:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #7336]
LBB0_462:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_466
LBB0_463:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7344]
	cmp	w8, #2
	b.ne	LBB0_465
; %bb.464:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #7336]
LBB0_465:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_466
LBB0_466:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_467
LBB0_467:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_468
LBB0_468:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7348]
	and	w8, w8, #0x7f
	str	w8, [sp, #7332]
	ldr	w8, [sp, #7352]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_488
; %bb.469:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7352]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_472
; %bb.470:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7352]
	cmp	w8, #253
	b.ne	LBB0_473
; %bb.471:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7348]
	ldr	w9, [sp, #7336]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_473
LBB0_472:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #7416]
	ldr	w8, [sp, #7416]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #7356]
	str	w8, [sp, #7412]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #7408]
	str	wzr, [sp, #7404]
	ldr	w8, [sp, #7412]
	ldr	w9, [sp, #7408]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7404]
	add	w8, w8, w9
	ldr	w9, [sp, #7336]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #7360]
	b	LBB0_493
LBB0_473:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7352]
	tbz	w8, #31, LBB0_487
; %bb.474:                              ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_477
; %bb.475:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w9, [sp, #7352]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_477
; %bb.476:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7348]
	ldr	w9, [sp, #7336]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_477:                               ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #7328]
	ldr	w8, [sp, #7348]
	ldr	w9, [sp, #7352]
	neg	w9, w9
	str	w8, [sp, #7400]
	str	w9, [sp, #7396]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3252
	str	x8, [x19, #7184]
	ldr	w8, [sp, #7396]
	cbnz	w8, LBB0_479
; %bb.478:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7400]
	str	w8, [sp, #7380]
	b	LBB0_483
LBB0_479:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7396]
	cmp	w8, #32
	b.ge	LBB0_481
; %bb.480:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7400]
	ldr	w9, [sp, #7396]
	lsr	w8, w8, w9
	ldr	w9, [sp, #7400]
	ldr	w10, [sp, #7396]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #7380]
	b	LBB0_482
LBB0_481:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7400]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #7380]
LBB0_482:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_483
LBB0_483:                               ; %shift32RightJamming.exit224
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7380]
	ldr	x9, [x19, #7184]
	str	w8, [x9]
	str	wzr, [sp, #7352]
	ldr	w8, [sp, #7348]
	and	w8, w8, #0x7f
	str	w8, [sp, #7332]
	ldr	w8, [sp, #7328]
	cbz	w8, LBB0_486
; %bb.484:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7332]
	cbz	w8, LBB0_486
; %bb.485:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #7376]
	ldr	w8, [sp, #7376]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_486:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_487
LBB0_487:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_488
LBB0_488:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7332]
	cbz	w8, LBB0_490
; %bb.489:                              ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_490:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7348]
	ldr	w9, [sp, #7336]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #7348]
	ldr	w8, [sp, #7332]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #7340]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #7348]
	and	w8, w9, w8
	str	w8, [sp, #7348]
	ldr	w8, [sp, #7348]
	cbnz	w8, LBB0_492
; %bb.491:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #7352]
LBB0_492:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7356]
	ldr	w9, [sp, #7352]
	ldr	w10, [sp, #7348]
	str	w8, [sp, #7372]
	str	w9, [sp, #7368]
	str	w10, [sp, #7364]
	ldr	w8, [sp, #7372]
	ldr	w9, [sp, #7368]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7364]
	add	w8, w8, w9
	str	w8, [sp, #7360]
LBB0_493:                               ; %roundAndPackFloat32.exit223
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7360]
	str	w8, [sp, #7308]
LBB0_494:                               ; %subFloat32Sigs.exit222
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7308]
	str	w8, [sp, #7264]
LBB0_495:                               ; %float32_add.exit221
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #7264]
	fmov	s0, w8
	str	s0, [sp, #60]
	str	wzr, [sp, #80]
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
LBB0_496:                               ;   Parent Loop BB0_1 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_1235 Depth 3
	ldr	w8, [sp, #80]
	cmp	w8, #80
	cset	w8, lt
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #15                        ; =0xf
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
	tbnz	w8, #0, LBB0_497
	b	LBB0_3033
Ltmp3:                                  ; Block address taken
LBB0_497:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #80]
	str	w8, [sp, #7112]
	ldr	w8, [sp, #7112]
	cbnz	w8, LBB0_499
; %bb.498:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #7116]
	b	LBB0_546
LBB0_499:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7112]
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	b.ne	LBB0_501
; %bb.500:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #7244]
	mov	w8, #158                        ; =0x9e
	str	w8, [sp, #7240]
	str	wzr, [sp, #7236]
	ldr	w8, [sp, #7244]
	ldr	w9, [sp, #7240]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7236]
	add	w8, w8, w9
	str	w8, [sp, #7116]
	b	LBB0_546
LBB0_501:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7112]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #7108]
	ldr	w8, [sp, #7108]
	ldr	w9, [sp, #7108]
	cbz	w9, LBB0_503
; %bb.502:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w9, [sp, #7112]
	neg	w9, w9
	b	LBB0_504
LBB0_503:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w9, [sp, #7112]
LBB0_504:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #7132]
	mov	w8, #156                        ; =0x9c
	str	w8, [sp, #7128]
	str	w9, [sp, #7124]
	ldr	w8, [sp, #7124]
	str	w8, [sp, #7232]
	str	wzr, [sp, #7228]
	ldr	w8, [sp, #7232]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_506
; %bb.505:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7228]
	add	w8, w8, #16
	str	w8, [sp, #7228]
	ldr	w8, [sp, #7232]
	lsl	w8, w8, #16
	str	w8, [sp, #7232]
LBB0_506:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7232]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_508
; %bb.507:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7228]
	add	w8, w8, #8
	str	w8, [sp, #7228]
	ldr	w8, [sp, #7232]
	lsl	w8, w8, #8
	str	w8, [sp, #7232]
LBB0_508:                               ; %countLeadingZeros32.exit220
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7232]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #7228]
	add	w8, w9, w8
	str	w8, [sp, #7228]
	ldr	w8, [sp, #7228]
	sub	w8, w8, #1
	str	w8, [sp, #7120]
	ldr	w8, [sp, #7132]
	ldr	w9, [sp, #7128]
	ldr	w10, [sp, #7120]
	sub	w9, w9, w10
	ldr	w10, [sp, #7124]
	ldr	w11, [sp, #7120]
	lsl	w10, w10, w11
	str	w8, [sp, #7164]
	str	w9, [sp, #7160]
	str	w10, [sp, #7156]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #7152]
	ldr	w8, [sp, #7152]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #7148]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #7144]
	ldr	w8, [sp, #7148]
	cbnz	w8, LBB0_520
; %bb.509:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7152]
	cmp	w8, #1
	b.ne	LBB0_511
; %bb.510:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #7144]
	b	LBB0_519
LBB0_511:                               ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #7144]
	ldr	w8, [sp, #7164]
	cbz	w8, LBB0_515
; %bb.512:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7152]
	cmp	w8, #3
	b.ne	LBB0_514
; %bb.513:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #7144]
LBB0_514:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_518
LBB0_515:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7152]
	cmp	w8, #2
	b.ne	LBB0_517
; %bb.516:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #7144]
LBB0_517:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_518
LBB0_518:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_519
LBB0_519:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_520
LBB0_520:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7156]
	and	w8, w8, #0x7f
	str	w8, [sp, #7140]
	ldr	w8, [sp, #7160]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_540
; %bb.521:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7160]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_524
; %bb.522:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7160]
	cmp	w8, #253
	b.ne	LBB0_525
; %bb.523:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7156]
	ldr	w9, [sp, #7144]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_525
LBB0_524:                               ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #7224]
	ldr	w8, [sp, #7224]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #7164]
	str	w8, [sp, #7220]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #7216]
	str	wzr, [sp, #7212]
	ldr	w8, [sp, #7220]
	ldr	w9, [sp, #7216]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7212]
	add	w8, w8, w9
	ldr	w9, [sp, #7144]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #7168]
	b	LBB0_545
LBB0_525:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7160]
	tbz	w8, #31, LBB0_539
; %bb.526:                              ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_529
; %bb.527:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w9, [sp, #7160]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_529
; %bb.528:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7156]
	ldr	w9, [sp, #7144]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_529:                               ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #7136]
	ldr	w8, [sp, #7156]
	ldr	w9, [sp, #7160]
	neg	w9, w9
	str	w8, [sp, #7208]
	str	w9, [sp, #7204]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3060
	str	x8, [x19, #6992]
	ldr	w8, [sp, #7204]
	cbnz	w8, LBB0_531
; %bb.530:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7208]
	str	w8, [sp, #7188]
	b	LBB0_535
LBB0_531:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7204]
	cmp	w8, #32
	b.ge	LBB0_533
; %bb.532:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7208]
	ldr	w9, [sp, #7204]
	lsr	w8, w8, w9
	ldr	w9, [sp, #7208]
	ldr	w10, [sp, #7204]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #7188]
	b	LBB0_534
LBB0_533:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7208]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #7188]
LBB0_534:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_535
LBB0_535:                               ; %shift32RightJamming.exit219
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7188]
	ldr	x9, [x19, #6992]
	str	w8, [x9]
	str	wzr, [sp, #7160]
	ldr	w8, [sp, #7156]
	and	w8, w8, #0x7f
	str	w8, [sp, #7140]
	ldr	w8, [sp, #7136]
	cbz	w8, LBB0_538
; %bb.536:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7140]
	cbz	w8, LBB0_538
; %bb.537:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #7184]
	ldr	w8, [sp, #7184]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_538:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_539
LBB0_539:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_540
LBB0_540:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7140]
	cbz	w8, LBB0_542
; %bb.541:                              ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_542:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7156]
	ldr	w9, [sp, #7144]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #7156]
	ldr	w8, [sp, #7140]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #7148]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #7156]
	and	w8, w9, w8
	str	w8, [sp, #7156]
	ldr	w8, [sp, #7156]
	cbnz	w8, LBB0_544
; %bb.543:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #7160]
LBB0_544:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7164]
	ldr	w9, [sp, #7160]
	ldr	w10, [sp, #7156]
	str	w8, [sp, #7180]
	str	w9, [sp, #7176]
	str	w10, [sp, #7172]
	ldr	w8, [sp, #7180]
	ldr	w9, [sp, #7176]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7172]
	add	w8, w8, w9
	str	w8, [sp, #7168]
LBB0_545:                               ; %roundAndPackFloat32.exit218
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7168]
	str	w8, [sp, #7116]
LBB0_546:                               ; %int32_to_float32.exit
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7116]
	fmov	s0, w8
	ldr	s1, [sp, #40]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #6712]
	str	w9, [sp, #6708]
	ldr	w8, [sp, #6712]
	str	w8, [sp, #7104]
	ldr	w8, [sp, #7104]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #6680]
	ldr	w8, [sp, #6712]
	str	w8, [sp, #7100]
	ldr	w8, [sp, #7100]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #6692]
	ldr	w8, [sp, #6712]
	str	w8, [sp, #7096]
	ldr	w8, [sp, #7096]
	lsr	w8, w8, #31
	str	w8, [sp, #6704]
	ldr	w8, [sp, #6708]
	str	w8, [sp, #7092]
	ldr	w8, [sp, #7092]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #6676]
	ldr	w8, [sp, #6708]
	str	w8, [sp, #7088]
	ldr	w8, [sp, #7088]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #6688]
	ldr	w8, [sp, #6708]
	str	w8, [sp, #7084]
	ldr	w8, [sp, #7084]
	lsr	w8, w8, #31
	str	w8, [sp, #6700]
	ldr	w8, [sp, #6704]
	ldr	w9, [sp, #6700]
	eor	w8, w8, w9
	str	w8, [sp, #6696]
	ldr	w8, [sp, #6692]
	cmp	w8, #255
	b.ne	LBB0_580
; %bb.547:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6680]
	cbnz	w8, LBB0_550
; %bb.548:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6688]
	cmp	w8, #255
	b.ne	LBB0_577
; %bb.549:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6676]
	cbz	w8, LBB0_577
LBB0_550:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6712]
	ldr	w9, [sp, #6708]
	str	w8, [sp, #7056]
	str	w9, [sp, #7052]
	ldr	w8, [sp, #7056]
	str	w8, [sp, #7080]
	ldr	w8, [sp, #7080]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7048]
	ldr	w8, [sp, #7056]
	str	w8, [sp, #7076]
	ldr	w8, [sp, #7076]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_552
; %bb.551:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7076]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_552:                               ; %float32_is_signaling_nan.exit217
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #7044]
	ldr	w8, [sp, #7052]
	str	w8, [sp, #7072]
	ldr	w8, [sp, #7072]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #7040]
	ldr	w8, [sp, #7052]
	str	w8, [sp, #7068]
	ldr	w8, [sp, #7068]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_554
; %bb.553:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7068]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_554:                               ; %float32_is_signaling_nan.exit216
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #7036]
	ldr	w8, [sp, #7056]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7056]
	ldr	w8, [sp, #7052]
	orr	w8, w8, #0x400000
	str	w8, [sp, #7052]
	ldr	w8, [sp, #7044]
	ldr	w9, [sp, #7036]
	orr	w8, w8, w9
	cbz	w8, LBB0_556
; %bb.555:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7064]
	ldr	w8, [sp, #7064]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_556:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7044]
	cbz	w8, LBB0_563
; %bb.557:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7036]
	cbz	w8, LBB0_559
; %bb.558:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_567
LBB0_559:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7040]
	cbz	w8, LBB0_561
; %bb.560:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7052]
	b	LBB0_562
LBB0_561:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7056]
LBB0_562:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #7060]
	b	LBB0_576
LBB0_563:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7048]
	cbz	w8, LBB0_575
; %bb.564:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7036]
	ldr	w9, [sp, #7040]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_566
; %bb.565:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7056]
	str	w8, [sp, #7060]
	b	LBB0_576
LBB0_566:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_567
LBB0_567:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7056]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7052]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_569
; %bb.568:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7052]
	str	w8, [sp, #7060]
	b	LBB0_576
LBB0_569:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7052]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7056]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_571
; %bb.570:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7056]
	str	w8, [sp, #7060]
	b	LBB0_576
LBB0_571:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7056]
	ldr	w9, [sp, #7052]
	cmp	w8, w9
	b.hs	LBB0_573
; %bb.572:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7056]
	b	LBB0_574
LBB0_573:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7052]
LBB0_574:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #7060]
	b	LBB0_576
LBB0_575:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7052]
	str	w8, [sp, #7060]
LBB0_576:                               ; %propagateFloat32NaN.exit215
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7060]
	str	w8, [sp, #6716]
	b	LBB0_668
LBB0_577:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6688]
	ldr	w9, [sp, #6676]
	orr	w8, w8, w9
	cbnz	w8, LBB0_579
; %bb.578:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7032]
	ldr	w8, [sp, #7032]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #6716]
	b	LBB0_668
LBB0_579:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6696]
	str	w8, [sp, #7028]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #7024]
	str	wzr, [sp, #7020]
	ldr	w8, [sp, #7028]
	ldr	w9, [sp, #7024]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7020]
	add	w8, w8, w9
	str	w8, [sp, #6716]
	b	LBB0_668
LBB0_580:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6688]
	cmp	w8, #255
	b.ne	LBB0_612
; %bb.581:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6676]
	cbz	w8, LBB0_609
; %bb.582:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6712]
	ldr	w9, [sp, #6708]
	str	w8, [sp, #6992]
	str	w9, [sp, #6988]
	ldr	w8, [sp, #6992]
	str	w8, [sp, #7016]
	ldr	w8, [sp, #7016]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6984]
	ldr	w8, [sp, #6992]
	str	w8, [sp, #7012]
	ldr	w8, [sp, #7012]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_584
; %bb.583:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7012]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_584:                               ; %float32_is_signaling_nan.exit214
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6980]
	ldr	w8, [sp, #6988]
	str	w8, [sp, #7008]
	ldr	w8, [sp, #7008]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6976]
	ldr	w8, [sp, #6988]
	str	w8, [sp, #7004]
	ldr	w8, [sp, #7004]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_586
; %bb.585:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #7004]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_586:                               ; %float32_is_signaling_nan.exit213
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6972]
	ldr	w8, [sp, #6992]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6992]
	ldr	w8, [sp, #6988]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6988]
	ldr	w8, [sp, #6980]
	ldr	w9, [sp, #6972]
	orr	w8, w8, w9
	cbz	w8, LBB0_588
; %bb.587:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7000]
	ldr	w8, [sp, #7000]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_588:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6980]
	cbz	w8, LBB0_595
; %bb.589:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6972]
	cbz	w8, LBB0_591
; %bb.590:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_599
LBB0_591:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6976]
	cbz	w8, LBB0_593
; %bb.592:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6988]
	b	LBB0_594
LBB0_593:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6992]
LBB0_594:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6996]
	b	LBB0_608
LBB0_595:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6984]
	cbz	w8, LBB0_607
; %bb.596:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6972]
	ldr	w9, [sp, #6976]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_598
; %bb.597:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6992]
	str	w8, [sp, #6996]
	b	LBB0_608
LBB0_598:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_599
LBB0_599:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6992]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6988]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_601
; %bb.600:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6988]
	str	w8, [sp, #6996]
	b	LBB0_608
LBB0_601:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6988]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6992]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_603
; %bb.602:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6992]
	str	w8, [sp, #6996]
	b	LBB0_608
LBB0_603:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6992]
	ldr	w9, [sp, #6988]
	cmp	w8, w9
	b.hs	LBB0_605
; %bb.604:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6992]
	b	LBB0_606
LBB0_605:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6988]
LBB0_606:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6996]
	b	LBB0_608
LBB0_607:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6988]
	str	w8, [sp, #6996]
LBB0_608:                               ; %propagateFloat32NaN.exit212
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6996]
	str	w8, [sp, #6716]
	b	LBB0_668
LBB0_609:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6692]
	ldr	w9, [sp, #6680]
	orr	w8, w8, w9
	cbnz	w8, LBB0_611
; %bb.610:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #6968]
	ldr	w8, [sp, #6968]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #6716]
	b	LBB0_668
LBB0_611:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6696]
	str	w8, [sp, #6964]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #6960]
	str	wzr, [sp, #6956]
	ldr	w8, [sp, #6964]
	ldr	w9, [sp, #6960]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6956]
	add	w8, w8, w9
	str	w8, [sp, #6716]
	b	LBB0_668
LBB0_612:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6692]
	cbnz	w8, LBB0_620
; %bb.613:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6680]
	cbnz	w8, LBB0_615
; %bb.614:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6696]
	str	w8, [sp, #6952]
	str	wzr, [sp, #6948]
	str	wzr, [sp, #6944]
	ldr	w8, [sp, #6952]
	ldr	w9, [sp, #6948]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6944]
	add	w8, w8, w9
	str	w8, [sp, #6716]
	b	LBB0_668
LBB0_615:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6680]
	str	w8, [sp, #6932]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2596
	str	x8, [x19, #6720]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2584
	str	x8, [x19, #6712]
	ldr	w8, [sp, #6932]
	str	w8, [sp, #6940]
	str	wzr, [sp, #6936]
	ldr	w8, [sp, #6940]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_617
; %bb.616:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6936]
	add	w8, w8, #16
	str	w8, [sp, #6936]
	ldr	w8, [sp, #6940]
	lsl	w8, w8, #16
	str	w8, [sp, #6940]
LBB0_617:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6940]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_619
; %bb.618:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6936]
	add	w8, w8, #8
	str	w8, [sp, #6936]
	ldr	w8, [sp, #6940]
	lsl	w8, w8, #8
	str	w8, [sp, #6940]
LBB0_619:                               ; %countLeadingZeros32.exit211
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6940]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #6936]
	add	w8, w9, w8
	str	w8, [sp, #6936]
	ldr	w8, [sp, #6936]
	sub	w8, w8, #8
	str	w8, [sp, #6908]
	ldr	w8, [sp, #6932]
	ldr	w9, [sp, #6908]
	lsl	w8, w8, w9
	ldr	x9, [x19, #6712]
	str	w8, [x9]
	ldr	w8, [sp, #6908]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #6720]
	str	w8, [x9]
LBB0_620:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6688]
	cbnz	w8, LBB0_628
; %bb.621:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6676]
	cbnz	w8, LBB0_623
; %bb.622:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6696]
	str	w8, [sp, #6904]
	str	wzr, [sp, #6900]
	str	wzr, [sp, #6896]
	ldr	w8, [sp, #6904]
	ldr	w9, [sp, #6900]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6896]
	add	w8, w8, w9
	str	w8, [sp, #6716]
	b	LBB0_668
LBB0_623:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6676]
	str	w8, [sp, #6884]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2592
	str	x8, [x19, #6672]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2580
	str	x8, [x19, #6664]
	ldr	w8, [sp, #6884]
	str	w8, [sp, #6892]
	str	wzr, [sp, #6888]
	ldr	w8, [sp, #6892]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_625
; %bb.624:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6888]
	add	w8, w8, #16
	str	w8, [sp, #6888]
	ldr	w8, [sp, #6892]
	lsl	w8, w8, #16
	str	w8, [sp, #6892]
LBB0_625:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6892]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_627
; %bb.626:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6888]
	add	w8, w8, #8
	str	w8, [sp, #6888]
	ldr	w8, [sp, #6892]
	lsl	w8, w8, #8
	str	w8, [sp, #6892]
LBB0_627:                               ; %countLeadingZeros32.exit210
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6892]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #6888]
	add	w8, w9, w8
	str	w8, [sp, #6888]
	ldr	w8, [sp, #6888]
	sub	w8, w8, #8
	str	w8, [sp, #6860]
	ldr	w8, [sp, #6884]
	ldr	w9, [sp, #6860]
	lsl	w8, w8, w9
	ldr	x9, [x19, #6664]
	str	w8, [x9]
	ldr	w8, [sp, #6860]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #6672]
	str	w8, [x9]
LBB0_628:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6692]
	ldr	w9, [sp, #6688]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #6684]
	ldr	w8, [sp, #6680]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #6680]
	ldr	w8, [sp, #6676]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #6676]
	ldr	w8, [sp, #6680]
	ldr	w9, [sp, #6676]
	str	w8, [sp, #6856]
	str	w9, [sp, #6852]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2576
	str	x8, [x19, #6640]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2572
	str	x8, [x19, #6632]
	ldr	w8, [sp, #6856]
	strh	w8, [sp, #6828]
	ldr	w8, [sp, #6856]
	lsr	w8, w8, #16
	strh	w8, [sp, #6830]
	ldr	w8, [sp, #6852]
	strh	w8, [sp, #6824]
	ldr	w8, [sp, #6852]
	lsr	w8, w8, #16
	strh	w8, [sp, #6826]
	ldrh	w8, [sp, #6828]
	ldrh	w9, [sp, #6824]
	mul	w8, w8, w9
	str	w8, [sp, #6808]
	ldrh	w8, [sp, #6828]
	ldrh	w9, [sp, #6826]
	mul	w8, w8, w9
	str	w8, [sp, #6816]
	ldrh	w8, [sp, #6830]
	ldrh	w9, [sp, #6824]
	mul	w8, w8, w9
	str	w8, [sp, #6812]
	ldrh	w8, [sp, #6830]
	ldrh	w9, [sp, #6826]
	mul	w8, w8, w9
	str	w8, [sp, #6820]
	ldr	w8, [sp, #6812]
	ldr	w9, [sp, #6816]
	add	w8, w9, w8
	str	w8, [sp, #6816]
	ldr	w8, [sp, #6816]
	ldr	w9, [sp, #6812]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6816]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #6820]
	add	w8, w9, w8
	str	w8, [sp, #6820]
	ldr	w8, [sp, #6816]
	lsl	w8, w8, #16
	str	w8, [sp, #6816]
	ldr	w8, [sp, #6816]
	ldr	w9, [sp, #6808]
	add	w8, w9, w8
	str	w8, [sp, #6808]
	ldr	w8, [sp, #6808]
	ldr	w9, [sp, #6816]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6820]
	add	w8, w9, w8
	str	w8, [sp, #6820]
	ldr	w8, [sp, #6808]
	ldr	x9, [x19, #6632]
	str	w8, [x9]
	ldr	w8, [sp, #6820]
	ldr	x9, [x19, #6640]
	str	w8, [x9]
	ldr	w8, [sp, #6668]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #6672]
	orr	w8, w9, w8
	str	w8, [sp, #6672]
	ldr	w8, [sp, #6672]
	cmp	wzr, w8, lsl #1
	b.gt	LBB0_630
; %bb.629:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6672]
	lsl	w8, w8, #1
	str	w8, [sp, #6672]
	ldr	w8, [sp, #6684]
	sub	w8, w8, #1
	str	w8, [sp, #6684]
LBB0_630:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6696]
	ldr	w9, [sp, #6684]
	ldr	w10, [sp, #6672]
	str	w8, [sp, #6748]
	str	w9, [sp, #6744]
	str	w10, [sp, #6740]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #6736]
	ldr	w8, [sp, #6736]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #6732]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #6728]
	ldr	w8, [sp, #6732]
	cbnz	w8, LBB0_642
; %bb.631:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6736]
	cmp	w8, #1
	b.ne	LBB0_633
; %bb.632:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #6728]
	b	LBB0_641
LBB0_633:                               ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #6728]
	ldr	w8, [sp, #6748]
	cbz	w8, LBB0_637
; %bb.634:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6736]
	cmp	w8, #3
	b.ne	LBB0_636
; %bb.635:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #6728]
LBB0_636:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_640
LBB0_637:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6736]
	cmp	w8, #2
	b.ne	LBB0_639
; %bb.638:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #6728]
LBB0_639:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_640
LBB0_640:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_641
LBB0_641:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_642
LBB0_642:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6740]
	and	w8, w8, #0x7f
	str	w8, [sp, #6724]
	ldr	w8, [sp, #6744]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_662
; %bb.643:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6744]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_646
; %bb.644:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6744]
	cmp	w8, #253
	b.ne	LBB0_647
; %bb.645:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6740]
	ldr	w9, [sp, #6728]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_647
LBB0_646:                               ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #6804]
	ldr	w8, [sp, #6804]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #6748]
	str	w8, [sp, #6800]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #6796]
	str	wzr, [sp, #6792]
	ldr	w8, [sp, #6800]
	ldr	w9, [sp, #6796]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6792]
	add	w8, w8, w9
	ldr	w9, [sp, #6728]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #6752]
	b	LBB0_667
LBB0_647:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6744]
	tbz	w8, #31, LBB0_661
; %bb.648:                              ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_651
; %bb.649:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w9, [sp, #6744]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_651
; %bb.650:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6740]
	ldr	w9, [sp, #6728]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_651:                               ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6720]
	ldr	w8, [sp, #6740]
	ldr	w9, [sp, #6744]
	neg	w9, w9
	str	w8, [sp, #6788]
	str	w9, [sp, #6784]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2644
	str	x8, [x19, #6576]
	ldr	w8, [sp, #6784]
	cbnz	w8, LBB0_653
; %bb.652:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6788]
	str	w8, [sp, #6772]
	b	LBB0_657
LBB0_653:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6784]
	cmp	w8, #32
	b.ge	LBB0_655
; %bb.654:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6788]
	ldr	w9, [sp, #6784]
	lsr	w8, w8, w9
	ldr	w9, [sp, #6788]
	ldr	w10, [sp, #6784]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #6772]
	b	LBB0_656
LBB0_655:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6788]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #6772]
LBB0_656:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_657
LBB0_657:                               ; %shift32RightJamming.exit209
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6772]
	ldr	x9, [x19, #6576]
	str	w8, [x9]
	str	wzr, [sp, #6744]
	ldr	w8, [sp, #6740]
	and	w8, w8, #0x7f
	str	w8, [sp, #6724]
	ldr	w8, [sp, #6720]
	cbz	w8, LBB0_660
; %bb.658:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6724]
	cbz	w8, LBB0_660
; %bb.659:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #6768]
	ldr	w8, [sp, #6768]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_660:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_661
LBB0_661:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_662
LBB0_662:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6724]
	cbz	w8, LBB0_664
; %bb.663:                              ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_664:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6740]
	ldr	w9, [sp, #6728]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #6740]
	ldr	w8, [sp, #6724]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #6732]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #6740]
	and	w8, w9, w8
	str	w8, [sp, #6740]
	ldr	w8, [sp, #6740]
	cbnz	w8, LBB0_666
; %bb.665:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #6744]
LBB0_666:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6748]
	ldr	w9, [sp, #6744]
	ldr	w10, [sp, #6740]
	str	w8, [sp, #6764]
	str	w9, [sp, #6760]
	str	w10, [sp, #6756]
	ldr	w8, [sp, #6764]
	ldr	w9, [sp, #6760]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6756]
	add	w8, w8, w9
	str	w8, [sp, #6752]
LBB0_667:                               ; %roundAndPackFloat32.exit208
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6752]
	str	w8, [sp, #6716]
LBB0_668:                               ; %float32_mul.exit207
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6716]
	fmov	s0, w8
	fmov	w8, s0
	mov	w9, #-1071644672                ; =0xc0200000
	str	w9, [sp, #5900]
	str	w8, [sp, #5896]
	ldr	w8, [sp, #5900]
	str	w8, [sp, #6664]
	ldr	w8, [sp, #6664]
	lsr	w8, w8, #31
	str	w8, [sp, #5892]
	ldr	w8, [sp, #5896]
	str	w8, [sp, #6660]
	ldr	w8, [sp, #6660]
	lsr	w8, w8, #31
	str	w8, [sp, #5888]
	ldr	w8, [sp, #5892]
	ldr	w9, [sp, #5888]
	cmp	w8, w9
	b.ne	LBB0_826
; %bb.669:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5900]
	ldr	w9, [sp, #5896]
	ldr	w10, [sp, #5892]
	str	w8, [sp, #6336]
	str	w9, [sp, #6332]
	str	w10, [sp, #6328]
	ldr	w8, [sp, #6336]
	str	w8, [sp, #6656]
	ldr	w8, [sp, #6656]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #6312]
	ldr	w8, [sp, #6336]
	str	w8, [sp, #6652]
	ldr	w8, [sp, #6652]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #6324]
	ldr	w8, [sp, #6332]
	str	w8, [sp, #6648]
	ldr	w8, [sp, #6648]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #6308]
	ldr	w8, [sp, #6332]
	str	w8, [sp, #6644]
	ldr	w8, [sp, #6644]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #6320]
	ldr	w8, [sp, #6324]
	ldr	w9, [sp, #6320]
	sub	w8, w8, w9
	str	w8, [sp, #6300]
	ldr	w8, [sp, #6312]
	lsl	w8, w8, #6
	str	w8, [sp, #6312]
	ldr	w8, [sp, #6308]
	lsl	w8, w8, #6
	str	w8, [sp, #6308]
	ldr	w8, [sp, #6300]
	cmp	wzr, w8
	b.ge	LBB0_710
; %bb.670:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6324]
	cmp	w8, #255
	b.ne	LBB0_700
; %bb.671:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6312]
	cbz	w8, LBB0_699
; %bb.672:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6336]
	ldr	w9, [sp, #6332]
	str	w8, [sp, #6616]
	str	w9, [sp, #6612]
	ldr	w8, [sp, #6616]
	str	w8, [sp, #6640]
	ldr	w8, [sp, #6640]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6608]
	ldr	w8, [sp, #6616]
	str	w8, [sp, #6636]
	ldr	w8, [sp, #6636]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_674
; %bb.673:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6636]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_674:                               ; %float32_is_signaling_nan.exit206
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6604]
	ldr	w8, [sp, #6612]
	str	w8, [sp, #6632]
	ldr	w8, [sp, #6632]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6600]
	ldr	w8, [sp, #6612]
	str	w8, [sp, #6628]
	ldr	w8, [sp, #6628]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_676
; %bb.675:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6628]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_676:                               ; %float32_is_signaling_nan.exit205
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6596]
	ldr	w8, [sp, #6616]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6616]
	ldr	w8, [sp, #6612]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6612]
	ldr	w8, [sp, #6604]
	ldr	w9, [sp, #6596]
	orr	w8, w8, w9
	cbz	w8, LBB0_678
; %bb.677:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #6624]
	ldr	w8, [sp, #6624]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_678:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6604]
	cbz	w8, LBB0_685
; %bb.679:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6596]
	cbz	w8, LBB0_681
; %bb.680:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_689
LBB0_681:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6600]
	cbz	w8, LBB0_683
; %bb.682:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6612]
	b	LBB0_684
LBB0_683:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6616]
LBB0_684:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6620]
	b	LBB0_698
LBB0_685:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6608]
	cbz	w8, LBB0_697
; %bb.686:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6596]
	ldr	w9, [sp, #6600]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_688
; %bb.687:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6616]
	str	w8, [sp, #6620]
	b	LBB0_698
LBB0_688:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_689
LBB0_689:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6616]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6612]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_691
; %bb.690:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6612]
	str	w8, [sp, #6620]
	b	LBB0_698
LBB0_691:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6612]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6616]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_693
; %bb.692:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6616]
	str	w8, [sp, #6620]
	b	LBB0_698
LBB0_693:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6616]
	ldr	w9, [sp, #6612]
	cmp	w8, w9
	b.hs	LBB0_695
; %bb.694:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6616]
	b	LBB0_696
LBB0_695:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6612]
LBB0_696:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6620]
	b	LBB0_698
LBB0_697:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6612]
	str	w8, [sp, #6620]
LBB0_698:                               ; %propagateFloat32NaN.exit204
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6620]
	str	w8, [sp, #6340]
	b	LBB0_825
LBB0_699:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6336]
	str	w8, [sp, #6340]
	b	LBB0_825
LBB0_700:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6320]
	cbnz	w8, LBB0_702
; %bb.701:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6300]
	sub	w8, w8, #1
	str	w8, [sp, #6300]
	b	LBB0_703
LBB0_702:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6308]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #6308]
LBB0_703:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6308]
	ldr	w9, [sp, #6300]
	str	w8, [sp, #6592]
	str	w9, [sp, #6588]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2212
	str	x8, [x19, #6376]
	ldr	w8, [sp, #6588]
	cbnz	w8, LBB0_705
; %bb.704:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6592]
	str	w8, [sp, #6572]
	b	LBB0_709
LBB0_705:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6588]
	cmp	w8, #32
	b.ge	LBB0_707
; %bb.706:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6592]
	ldr	w9, [sp, #6588]
	lsr	w8, w8, w9
	ldr	w9, [sp, #6592]
	ldr	w10, [sp, #6588]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #6572]
	b	LBB0_708
LBB0_707:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6592]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #6572]
LBB0_708:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_709
LBB0_709:                               ; %shift32RightJamming.exit203
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6572]
	ldr	x9, [x19, #6376]
	str	w8, [x9]
	ldr	w8, [sp, #6324]
	str	w8, [sp, #6316]
	b	LBB0_784
LBB0_710:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6300]
	tbz	w8, #31, LBB0_751
; %bb.711:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6320]
	cmp	w8, #255
	b.ne	LBB0_741
; %bb.712:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6308]
	cbz	w8, LBB0_740
; %bb.713:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6336]
	ldr	w9, [sp, #6332]
	str	w8, [sp, #6544]
	str	w9, [sp, #6540]
	ldr	w8, [sp, #6544]
	str	w8, [sp, #6568]
	ldr	w8, [sp, #6568]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6536]
	ldr	w8, [sp, #6544]
	str	w8, [sp, #6564]
	ldr	w8, [sp, #6564]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_715
; %bb.714:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6564]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_715:                               ; %float32_is_signaling_nan.exit202
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6532]
	ldr	w8, [sp, #6540]
	str	w8, [sp, #6560]
	ldr	w8, [sp, #6560]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6528]
	ldr	w8, [sp, #6540]
	str	w8, [sp, #6556]
	ldr	w8, [sp, #6556]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_717
; %bb.716:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6556]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_717:                               ; %float32_is_signaling_nan.exit201
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6524]
	ldr	w8, [sp, #6544]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6544]
	ldr	w8, [sp, #6540]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6540]
	ldr	w8, [sp, #6532]
	ldr	w9, [sp, #6524]
	orr	w8, w8, w9
	cbz	w8, LBB0_719
; %bb.718:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #6552]
	ldr	w8, [sp, #6552]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_719:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6532]
	cbz	w8, LBB0_726
; %bb.720:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6524]
	cbz	w8, LBB0_722
; %bb.721:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_730
LBB0_722:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6528]
	cbz	w8, LBB0_724
; %bb.723:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6540]
	b	LBB0_725
LBB0_724:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6544]
LBB0_725:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6548]
	b	LBB0_739
LBB0_726:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6536]
	cbz	w8, LBB0_738
; %bb.727:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6524]
	ldr	w9, [sp, #6528]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_729
; %bb.728:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6544]
	str	w8, [sp, #6548]
	b	LBB0_739
LBB0_729:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_730
LBB0_730:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6544]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6540]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_732
; %bb.731:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6540]
	str	w8, [sp, #6548]
	b	LBB0_739
LBB0_732:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6540]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6544]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_734
; %bb.733:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6544]
	str	w8, [sp, #6548]
	b	LBB0_739
LBB0_734:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6544]
	ldr	w9, [sp, #6540]
	cmp	w8, w9
	b.hs	LBB0_736
; %bb.735:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6544]
	b	LBB0_737
LBB0_736:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6540]
LBB0_737:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6548]
	b	LBB0_739
LBB0_738:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6540]
	str	w8, [sp, #6548]
LBB0_739:                               ; %propagateFloat32NaN.exit200
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6548]
	str	w8, [sp, #6340]
	b	LBB0_825
LBB0_740:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6328]
	str	w8, [sp, #6520]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #6516]
	str	wzr, [sp, #6512]
	ldr	w8, [sp, #6520]
	ldr	w9, [sp, #6516]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6512]
	add	w8, w8, w9
	str	w8, [sp, #6340]
	b	LBB0_825
LBB0_741:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6324]
	cbnz	w8, LBB0_743
; %bb.742:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6300]
	add	w8, w8, #1
	str	w8, [sp, #6300]
	b	LBB0_744
LBB0_743:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6312]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #6312]
LBB0_744:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6312]
	ldr	w9, [sp, #6300]
	neg	w9, w9
	str	w8, [sp, #6508]
	str	w9, [sp, #6504]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2216
	str	x8, [x19, #6296]
	ldr	w8, [sp, #6504]
	cbnz	w8, LBB0_746
; %bb.745:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6508]
	str	w8, [sp, #6492]
	b	LBB0_750
LBB0_746:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6504]
	cmp	w8, #32
	b.ge	LBB0_748
; %bb.747:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6508]
	ldr	w9, [sp, #6504]
	lsr	w8, w8, w9
	ldr	w9, [sp, #6508]
	ldr	w10, [sp, #6504]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #6492]
	b	LBB0_749
LBB0_748:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6508]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #6492]
LBB0_749:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_750
LBB0_750:                               ; %shift32RightJamming.exit199
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6492]
	ldr	x9, [x19, #6296]
	str	w8, [x9]
	ldr	w8, [sp, #6320]
	str	w8, [sp, #6316]
	b	LBB0_784
LBB0_751:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6324]
	cmp	w8, #255
	b.ne	LBB0_781
; %bb.752:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6312]
	ldr	w9, [sp, #6308]
	orr	w8, w8, w9
	cbz	w8, LBB0_780
; %bb.753:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6336]
	ldr	w9, [sp, #6332]
	str	w8, [sp, #6464]
	str	w9, [sp, #6460]
	ldr	w8, [sp, #6464]
	str	w8, [sp, #6488]
	ldr	w8, [sp, #6488]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6456]
	ldr	w8, [sp, #6464]
	str	w8, [sp, #6484]
	ldr	w8, [sp, #6484]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_755
; %bb.754:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6484]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_755:                               ; %float32_is_signaling_nan.exit198
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6452]
	ldr	w8, [sp, #6460]
	str	w8, [sp, #6480]
	ldr	w8, [sp, #6480]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6448]
	ldr	w8, [sp, #6460]
	str	w8, [sp, #6476]
	ldr	w8, [sp, #6476]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_757
; %bb.756:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6476]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_757:                               ; %float32_is_signaling_nan.exit197
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6444]
	ldr	w8, [sp, #6464]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6464]
	ldr	w8, [sp, #6460]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6460]
	ldr	w8, [sp, #6452]
	ldr	w9, [sp, #6444]
	orr	w8, w8, w9
	cbz	w8, LBB0_759
; %bb.758:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #6472]
	ldr	w8, [sp, #6472]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_759:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6452]
	cbz	w8, LBB0_766
; %bb.760:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6444]
	cbz	w8, LBB0_762
; %bb.761:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_770
LBB0_762:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6448]
	cbz	w8, LBB0_764
; %bb.763:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6460]
	b	LBB0_765
LBB0_764:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6464]
LBB0_765:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6468]
	b	LBB0_779
LBB0_766:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6456]
	cbz	w8, LBB0_778
; %bb.767:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6444]
	ldr	w9, [sp, #6448]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_769
; %bb.768:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6464]
	str	w8, [sp, #6468]
	b	LBB0_779
LBB0_769:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_770
LBB0_770:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6464]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6460]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_772
; %bb.771:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6460]
	str	w8, [sp, #6468]
	b	LBB0_779
LBB0_772:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6460]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6464]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_774
; %bb.773:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6464]
	str	w8, [sp, #6468]
	b	LBB0_779
LBB0_774:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6464]
	ldr	w9, [sp, #6460]
	cmp	w8, w9
	b.hs	LBB0_776
; %bb.775:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6464]
	b	LBB0_777
LBB0_776:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6460]
LBB0_777:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6468]
	b	LBB0_779
LBB0_778:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6460]
	str	w8, [sp, #6468]
LBB0_779:                               ; %propagateFloat32NaN.exit196
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6468]
	str	w8, [sp, #6340]
	b	LBB0_825
LBB0_780:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6336]
	str	w8, [sp, #6340]
	b	LBB0_825
LBB0_781:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6324]
	cbnz	w8, LBB0_783
; %bb.782:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6328]
	ldr	w9, [sp, #6312]
	ldr	w10, [sp, #6308]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #6440]
	str	wzr, [sp, #6436]
	str	w9, [sp, #6432]
	ldr	w8, [sp, #6440]
	ldr	w9, [sp, #6436]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6432]
	add	w8, w8, w9
	str	w8, [sp, #6340]
	b	LBB0_825
LBB0_783:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6312]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #6308]
	add	w8, w8, w9
	str	w8, [sp, #6304]
	ldr	w8, [sp, #6324]
	str	w8, [sp, #6316]
	b	LBB0_787
LBB0_784:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6312]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #6312]
	ldr	w8, [sp, #6312]
	ldr	w9, [sp, #6308]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #6304]
	ldr	w8, [sp, #6316]
	sub	w8, w8, #1
	str	w8, [sp, #6316]
	ldr	w8, [sp, #6304]
	tbz	w8, #31, LBB0_786
; %bb.785:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6312]
	ldr	w9, [sp, #6308]
	add	w8, w8, w9
	str	w8, [sp, #6304]
	ldr	w8, [sp, #6316]
	add	w8, w8, #1
	str	w8, [sp, #6316]
LBB0_786:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_787
LBB0_787:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6328]
	ldr	w9, [sp, #6316]
	ldr	w10, [sp, #6304]
	str	w8, [sp, #6372]
	str	w9, [sp, #6368]
	str	w10, [sp, #6364]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #6360]
	ldr	w8, [sp, #6360]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #6356]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #6352]
	ldr	w8, [sp, #6356]
	cbnz	w8, LBB0_799
; %bb.788:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6360]
	cmp	w8, #1
	b.ne	LBB0_790
; %bb.789:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #6352]
	b	LBB0_798
LBB0_790:                               ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #6352]
	ldr	w8, [sp, #6372]
	cbz	w8, LBB0_794
; %bb.791:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6360]
	cmp	w8, #3
	b.ne	LBB0_793
; %bb.792:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #6352]
LBB0_793:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_797
LBB0_794:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6360]
	cmp	w8, #2
	b.ne	LBB0_796
; %bb.795:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #6352]
LBB0_796:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_797
LBB0_797:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_798
LBB0_798:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_799
LBB0_799:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6364]
	and	w8, w8, #0x7f
	str	w8, [sp, #6348]
	ldr	w8, [sp, #6368]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_819
; %bb.800:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6368]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_803
; %bb.801:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6368]
	cmp	w8, #253
	b.ne	LBB0_804
; %bb.802:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6364]
	ldr	w9, [sp, #6352]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_804
LBB0_803:                               ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #6428]
	ldr	w8, [sp, #6428]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #6372]
	str	w8, [sp, #6424]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #6420]
	str	wzr, [sp, #6416]
	ldr	w8, [sp, #6424]
	ldr	w9, [sp, #6420]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6416]
	add	w8, w8, w9
	ldr	w9, [sp, #6352]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #6376]
	b	LBB0_824
LBB0_804:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6368]
	tbz	w8, #31, LBB0_818
; %bb.805:                              ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_808
; %bb.806:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w9, [sp, #6368]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_808
; %bb.807:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6364]
	ldr	w9, [sp, #6352]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_808:                               ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6344]
	ldr	w8, [sp, #6364]
	ldr	w9, [sp, #6368]
	neg	w9, w9
	str	w8, [sp, #6412]
	str	w9, [sp, #6408]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2268
	str	x8, [x19, #6200]
	ldr	w8, [sp, #6408]
	cbnz	w8, LBB0_810
; %bb.809:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6412]
	str	w8, [sp, #6396]
	b	LBB0_814
LBB0_810:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6408]
	cmp	w8, #32
	b.ge	LBB0_812
; %bb.811:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6412]
	ldr	w9, [sp, #6408]
	lsr	w8, w8, w9
	ldr	w9, [sp, #6412]
	ldr	w10, [sp, #6408]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #6396]
	b	LBB0_813
LBB0_812:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6412]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #6396]
LBB0_813:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_814
LBB0_814:                               ; %shift32RightJamming.exit195
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6396]
	ldr	x9, [x19, #6200]
	str	w8, [x9]
	str	wzr, [sp, #6368]
	ldr	w8, [sp, #6364]
	and	w8, w8, #0x7f
	str	w8, [sp, #6348]
	ldr	w8, [sp, #6344]
	cbz	w8, LBB0_817
; %bb.815:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6348]
	cbz	w8, LBB0_817
; %bb.816:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #6392]
	ldr	w8, [sp, #6392]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_817:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_818
LBB0_818:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_819
LBB0_819:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6348]
	cbz	w8, LBB0_821
; %bb.820:                              ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_821:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6364]
	ldr	w9, [sp, #6352]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #6364]
	ldr	w8, [sp, #6348]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #6356]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #6364]
	and	w8, w9, w8
	str	w8, [sp, #6364]
	ldr	w8, [sp, #6364]
	cbnz	w8, LBB0_823
; %bb.822:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #6368]
LBB0_823:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6372]
	ldr	w9, [sp, #6368]
	ldr	w10, [sp, #6364]
	str	w8, [sp, #6388]
	str	w9, [sp, #6384]
	str	w10, [sp, #6380]
	ldr	w8, [sp, #6388]
	ldr	w9, [sp, #6384]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6380]
	add	w8, w8, w9
	str	w8, [sp, #6376]
LBB0_824:                               ; %roundAndPackFloat32.exit194
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6376]
	str	w8, [sp, #6340]
LBB0_825:                               ; %addFloat32Sigs.exit193
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6340]
	str	w8, [sp, #5904]
	b	LBB0_990
LBB0_826:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5900]
	ldr	w9, [sp, #5896]
	ldr	w10, [sp, #5892]
	str	w8, [sp, #5944]
	str	w9, [sp, #5940]
	str	w10, [sp, #5936]
	ldr	w8, [sp, #5944]
	str	w8, [sp, #6296]
	ldr	w8, [sp, #6296]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #5920]
	ldr	w8, [sp, #5944]
	str	w8, [sp, #6292]
	ldr	w8, [sp, #6292]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #5932]
	ldr	w8, [sp, #5940]
	str	w8, [sp, #6288]
	ldr	w8, [sp, #6288]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #5916]
	ldr	w8, [sp, #5940]
	str	w8, [sp, #6284]
	ldr	w8, [sp, #6284]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #5928]
	ldr	w8, [sp, #5932]
	ldr	w9, [sp, #5928]
	sub	w8, w8, w9
	str	w8, [sp, #5908]
	ldr	w8, [sp, #5920]
	lsl	w8, w8, #7
	str	w8, [sp, #5920]
	ldr	w8, [sp, #5916]
	lsl	w8, w8, #7
	str	w8, [sp, #5916]
	ldr	w8, [sp, #5908]
	cmp	wzr, w8
	b.ge	LBB0_828
; %bb.827:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5932]
	cmp	w8, #255
	b.eq	LBB0_907
	b	LBB0_936
LBB0_828:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5908]
	tbz	w8, #31, LBB0_830
; %bb.829:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5928]
	cmp	w8, #255
	b.eq	LBB0_867
	b	LBB0_896
LBB0_830:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5932]
	cmp	w8, #255
	b.ne	LBB0_860
; %bb.831:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5920]
	ldr	w9, [sp, #5916]
	orr	w8, w8, w9
	cbz	w8, LBB0_859
; %bb.832:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5944]
	ldr	w9, [sp, #5940]
	str	w8, [sp, #6256]
	str	w9, [sp, #6252]
	ldr	w8, [sp, #6256]
	str	w8, [sp, #6280]
	ldr	w8, [sp, #6280]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6248]
	ldr	w8, [sp, #6256]
	str	w8, [sp, #6276]
	ldr	w8, [sp, #6276]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_834
; %bb.833:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6276]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_834:                               ; %float32_is_signaling_nan.exit192
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6244]
	ldr	w8, [sp, #6252]
	str	w8, [sp, #6272]
	ldr	w8, [sp, #6272]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6240]
	ldr	w8, [sp, #6252]
	str	w8, [sp, #6268]
	ldr	w8, [sp, #6268]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_836
; %bb.835:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6268]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_836:                               ; %float32_is_signaling_nan.exit191
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6236]
	ldr	w8, [sp, #6256]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6256]
	ldr	w8, [sp, #6252]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6252]
	ldr	w8, [sp, #6244]
	ldr	w9, [sp, #6236]
	orr	w8, w8, w9
	cbz	w8, LBB0_838
; %bb.837:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #6264]
	ldr	w8, [sp, #6264]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_838:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6244]
	cbz	w8, LBB0_845
; %bb.839:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6236]
	cbz	w8, LBB0_841
; %bb.840:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_849
LBB0_841:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6240]
	cbz	w8, LBB0_843
; %bb.842:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6252]
	b	LBB0_844
LBB0_843:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6256]
LBB0_844:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6260]
	b	LBB0_858
LBB0_845:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6248]
	cbz	w8, LBB0_857
; %bb.846:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6236]
	ldr	w9, [sp, #6240]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_848
; %bb.847:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6256]
	str	w8, [sp, #6260]
	b	LBB0_858
LBB0_848:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_849
LBB0_849:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6256]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6252]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_851
; %bb.850:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6252]
	str	w8, [sp, #6260]
	b	LBB0_858
LBB0_851:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6252]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6256]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_853
; %bb.852:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6256]
	str	w8, [sp, #6260]
	b	LBB0_858
LBB0_853:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6256]
	ldr	w9, [sp, #6252]
	cmp	w8, w9
	b.hs	LBB0_855
; %bb.854:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6256]
	b	LBB0_856
LBB0_855:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6252]
LBB0_856:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6260]
	b	LBB0_858
LBB0_857:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6252]
	str	w8, [sp, #6260]
LBB0_858:                               ; %propagateFloat32NaN.exit190
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6260]
	str	w8, [sp, #5948]
	b	LBB0_989
LBB0_859:                               ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #6232]
	ldr	w8, [sp, #6232]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #5948]
	b	LBB0_989
LBB0_860:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5932]
	cbnz	w8, LBB0_862
; %bb.861:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #5932]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #5928]
LBB0_862:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5916]
	ldr	w9, [sp, #5920]
	cmp	w8, w9
	b.hs	LBB0_864
; %bb.863:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_946
LBB0_864:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5920]
	ldr	w9, [sp, #5916]
	cmp	w8, w9
	b.hs	LBB0_866
; %bb.865:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_906
LBB0_866:                               ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #6228]
	str	wzr, [sp, #6224]
	str	wzr, [sp, #6220]
	ldr	w8, [sp, #6228]
	ldr	w9, [sp, #6224]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6220]
	add	w8, w8, w9
	str	w8, [sp, #5948]
	b	LBB0_989
LBB0_867:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5916]
	cbz	w8, LBB0_895
; %bb.868:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5944]
	ldr	w9, [sp, #5940]
	str	w8, [sp, #6192]
	str	w9, [sp, #6188]
	ldr	w8, [sp, #6192]
	str	w8, [sp, #6216]
	ldr	w8, [sp, #6216]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6184]
	ldr	w8, [sp, #6192]
	str	w8, [sp, #6212]
	ldr	w8, [sp, #6212]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_870
; %bb.869:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6212]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_870:                               ; %float32_is_signaling_nan.exit189
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6180]
	ldr	w8, [sp, #6188]
	str	w8, [sp, #6208]
	ldr	w8, [sp, #6208]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6176]
	ldr	w8, [sp, #6188]
	str	w8, [sp, #6204]
	ldr	w8, [sp, #6204]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_872
; %bb.871:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6204]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_872:                               ; %float32_is_signaling_nan.exit188
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6172]
	ldr	w8, [sp, #6192]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6192]
	ldr	w8, [sp, #6188]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6188]
	ldr	w8, [sp, #6180]
	ldr	w9, [sp, #6172]
	orr	w8, w8, w9
	cbz	w8, LBB0_874
; %bb.873:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #6200]
	ldr	w8, [sp, #6200]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_874:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6180]
	cbz	w8, LBB0_881
; %bb.875:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6172]
	cbz	w8, LBB0_877
; %bb.876:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_885
LBB0_877:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6176]
	cbz	w8, LBB0_879
; %bb.878:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6188]
	b	LBB0_880
LBB0_879:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6192]
LBB0_880:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6196]
	b	LBB0_894
LBB0_881:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6184]
	cbz	w8, LBB0_893
; %bb.882:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6172]
	ldr	w9, [sp, #6176]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_884
; %bb.883:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6192]
	str	w8, [sp, #6196]
	b	LBB0_894
LBB0_884:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_885
LBB0_885:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6192]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6188]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_887
; %bb.886:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6188]
	str	w8, [sp, #6196]
	b	LBB0_894
LBB0_887:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6188]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6192]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_889
; %bb.888:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6192]
	str	w8, [sp, #6196]
	b	LBB0_894
LBB0_889:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6192]
	ldr	w9, [sp, #6188]
	cmp	w8, w9
	b.hs	LBB0_891
; %bb.890:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6192]
	b	LBB0_892
LBB0_891:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6188]
LBB0_892:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6196]
	b	LBB0_894
LBB0_893:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6188]
	str	w8, [sp, #6196]
LBB0_894:                               ; %propagateFloat32NaN.exit187
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6196]
	str	w8, [sp, #5948]
	b	LBB0_989
LBB0_895:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5936]
	eor	w8, w8, #0x1
	str	w8, [sp, #6168]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #6164]
	str	wzr, [sp, #6160]
	ldr	w8, [sp, #6168]
	ldr	w9, [sp, #6164]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6160]
	add	w8, w8, w9
	str	w8, [sp, #5948]
	b	LBB0_989
LBB0_896:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5932]
	cbnz	w8, LBB0_898
; %bb.897:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5908]
	add	w8, w8, #1
	str	w8, [sp, #5908]
	b	LBB0_899
LBB0_898:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5920]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #5920]
LBB0_899:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5920]
	ldr	w9, [sp, #5908]
	neg	w9, w9
	str	w8, [sp, #6156]
	str	w9, [sp, #6152]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1824
	str	x8, [x19, #5944]
	ldr	w8, [sp, #6152]
	cbnz	w8, LBB0_901
; %bb.900:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6156]
	str	w8, [sp, #6140]
	b	LBB0_905
LBB0_901:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6152]
	cmp	w8, #32
	b.ge	LBB0_903
; %bb.902:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6156]
	ldr	w9, [sp, #6152]
	lsr	w8, w8, w9
	ldr	w9, [sp, #6156]
	ldr	w10, [sp, #6152]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #6140]
	b	LBB0_904
LBB0_903:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6156]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #6140]
LBB0_904:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_905
LBB0_905:                               ; %shift32RightJamming.exit186
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6140]
	ldr	x9, [x19, #5944]
	str	w8, [x9]
	ldr	w8, [sp, #5916]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #5916]
LBB0_906:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5916]
	ldr	w9, [sp, #5920]
	sub	w8, w8, w9
	str	w8, [sp, #5912]
	ldr	w8, [sp, #5928]
	str	w8, [sp, #5924]
	ldr	w8, [sp, #5936]
	eor	w8, w8, #0x1
	str	w8, [sp, #5936]
	b	LBB0_947
LBB0_907:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5920]
	cbz	w8, LBB0_935
; %bb.908:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5944]
	ldr	w9, [sp, #5940]
	str	w8, [sp, #6112]
	str	w9, [sp, #6108]
	ldr	w8, [sp, #6112]
	str	w8, [sp, #6136]
	ldr	w8, [sp, #6136]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6104]
	ldr	w8, [sp, #6112]
	str	w8, [sp, #6132]
	ldr	w8, [sp, #6132]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_910
; %bb.909:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6132]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_910:                               ; %float32_is_signaling_nan.exit185
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6100]
	ldr	w8, [sp, #6108]
	str	w8, [sp, #6128]
	ldr	w8, [sp, #6128]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6096]
	ldr	w8, [sp, #6108]
	str	w8, [sp, #6124]
	ldr	w8, [sp, #6124]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_912
; %bb.911:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6124]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_912:                               ; %float32_is_signaling_nan.exit184
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #6092]
	ldr	w8, [sp, #6112]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6112]
	ldr	w8, [sp, #6108]
	orr	w8, w8, #0x400000
	str	w8, [sp, #6108]
	ldr	w8, [sp, #6100]
	ldr	w9, [sp, #6092]
	orr	w8, w8, w9
	cbz	w8, LBB0_914
; %bb.913:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #6120]
	ldr	w8, [sp, #6120]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_914:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6100]
	cbz	w8, LBB0_921
; %bb.915:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6092]
	cbz	w8, LBB0_917
; %bb.916:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_925
LBB0_917:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6096]
	cbz	w8, LBB0_919
; %bb.918:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6108]
	b	LBB0_920
LBB0_919:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6112]
LBB0_920:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6116]
	b	LBB0_934
LBB0_921:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6104]
	cbz	w8, LBB0_933
; %bb.922:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6092]
	ldr	w9, [sp, #6096]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_924
; %bb.923:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6112]
	str	w8, [sp, #6116]
	b	LBB0_934
LBB0_924:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_925
LBB0_925:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6112]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6108]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_927
; %bb.926:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6108]
	str	w8, [sp, #6116]
	b	LBB0_934
LBB0_927:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6108]
	lsl	w8, w8, #1
	ldr	w9, [sp, #6112]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_929
; %bb.928:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6112]
	str	w8, [sp, #6116]
	b	LBB0_934
LBB0_929:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6112]
	ldr	w9, [sp, #6108]
	cmp	w8, w9
	b.hs	LBB0_931
; %bb.930:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6112]
	b	LBB0_932
LBB0_931:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6108]
LBB0_932:                               ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #6116]
	b	LBB0_934
LBB0_933:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6108]
	str	w8, [sp, #6116]
LBB0_934:                               ; %propagateFloat32NaN.exit183
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6116]
	str	w8, [sp, #5948]
	b	LBB0_989
LBB0_935:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5944]
	str	w8, [sp, #5948]
	b	LBB0_989
LBB0_936:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5928]
	cbnz	w8, LBB0_938
; %bb.937:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5908]
	sub	w8, w8, #1
	str	w8, [sp, #5908]
	b	LBB0_939
LBB0_938:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5916]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #5916]
LBB0_939:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5916]
	ldr	w9, [sp, #5908]
	str	w8, [sp, #6088]
	str	w9, [sp, #6084]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1820
	str	x8, [x19, #5872]
	ldr	w8, [sp, #6084]
	cbnz	w8, LBB0_941
; %bb.940:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6088]
	str	w8, [sp, #6068]
	b	LBB0_945
LBB0_941:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6084]
	cmp	w8, #32
	b.ge	LBB0_943
; %bb.942:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6088]
	ldr	w9, [sp, #6084]
	lsr	w8, w8, w9
	ldr	w9, [sp, #6088]
	ldr	w10, [sp, #6084]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #6068]
	b	LBB0_944
LBB0_943:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6088]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #6068]
LBB0_944:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_945
LBB0_945:                               ; %shift32RightJamming.exit182
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6068]
	ldr	x9, [x19, #5872]
	str	w8, [x9]
	ldr	w8, [sp, #5920]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #5920]
LBB0_946:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5920]
	ldr	w9, [sp, #5916]
	sub	w8, w8, w9
	str	w8, [sp, #5912]
	ldr	w8, [sp, #5932]
	str	w8, [sp, #5924]
LBB0_947:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5924]
	sub	w8, w8, #1
	str	w8, [sp, #5924]
	ldr	w8, [sp, #5936]
	ldr	w9, [sp, #5924]
	ldr	w10, [sp, #5912]
	str	w8, [sp, #5964]
	str	w9, [sp, #5960]
	str	w10, [sp, #5956]
	ldr	w8, [sp, #5956]
	str	w8, [sp, #6064]
	str	wzr, [sp, #6060]
	ldr	w8, [sp, #6064]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_949
; %bb.948:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6060]
	add	w8, w8, #16
	str	w8, [sp, #6060]
	ldr	w8, [sp, #6064]
	lsl	w8, w8, #16
	str	w8, [sp, #6064]
LBB0_949:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6064]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_951
; %bb.950:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6060]
	add	w8, w8, #8
	str	w8, [sp, #6060]
	ldr	w8, [sp, #6064]
	lsl	w8, w8, #8
	str	w8, [sp, #6064]
LBB0_951:                               ; %countLeadingZeros32.exit181
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6064]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #6060]
	add	w8, w9, w8
	str	w8, [sp, #6060]
	ldr	w8, [sp, #6060]
	sub	w8, w8, #1
	str	w8, [sp, #5952]
	ldr	w8, [sp, #5964]
	ldr	w9, [sp, #5960]
	ldr	w10, [sp, #5952]
	sub	w9, w9, w10
	ldr	w10, [sp, #5956]
	ldr	w11, [sp, #5952]
	lsl	w10, w10, w11
	str	w8, [sp, #5996]
	str	w9, [sp, #5992]
	str	w10, [sp, #5988]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #5984]
	ldr	w8, [sp, #5984]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #5980]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #5976]
	ldr	w8, [sp, #5980]
	cbnz	w8, LBB0_963
; %bb.952:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5984]
	cmp	w8, #1
	b.ne	LBB0_954
; %bb.953:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5976]
	b	LBB0_962
LBB0_954:                               ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #5976]
	ldr	w8, [sp, #5996]
	cbz	w8, LBB0_958
; %bb.955:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5984]
	cmp	w8, #3
	b.ne	LBB0_957
; %bb.956:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5976]
LBB0_957:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_961
LBB0_958:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5984]
	cmp	w8, #2
	b.ne	LBB0_960
; %bb.959:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5976]
LBB0_960:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_961
LBB0_961:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_962
LBB0_962:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_963
LBB0_963:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5988]
	and	w8, w8, #0x7f
	str	w8, [sp, #5972]
	ldr	w8, [sp, #5992]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_983
; %bb.964:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5992]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_967
; %bb.965:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5992]
	cmp	w8, #253
	b.ne	LBB0_968
; %bb.966:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5988]
	ldr	w9, [sp, #5976]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_968
LBB0_967:                               ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #6056]
	ldr	w8, [sp, #6056]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #5996]
	str	w8, [sp, #6052]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #6048]
	str	wzr, [sp, #6044]
	ldr	w8, [sp, #6052]
	ldr	w9, [sp, #6048]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6044]
	add	w8, w8, w9
	ldr	w9, [sp, #5976]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #6000]
	b	LBB0_988
LBB0_968:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5992]
	tbz	w8, #31, LBB0_982
; %bb.969:                              ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_972
; %bb.970:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w9, [sp, #5992]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_972
; %bb.971:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5988]
	ldr	w9, [sp, #5976]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_972:                               ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #5968]
	ldr	w8, [sp, #5988]
	ldr	w9, [sp, #5992]
	neg	w9, w9
	str	w8, [sp, #6040]
	str	w9, [sp, #6036]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1892
	str	x8, [x19, #5824]
	ldr	w8, [sp, #6036]
	cbnz	w8, LBB0_974
; %bb.973:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6040]
	str	w8, [sp, #6020]
	b	LBB0_978
LBB0_974:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6036]
	cmp	w8, #32
	b.ge	LBB0_976
; %bb.975:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6040]
	ldr	w9, [sp, #6036]
	lsr	w8, w8, w9
	ldr	w9, [sp, #6040]
	ldr	w10, [sp, #6036]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #6020]
	b	LBB0_977
LBB0_976:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6040]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #6020]
LBB0_977:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_978
LBB0_978:                               ; %shift32RightJamming.exit180
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6020]
	ldr	x9, [x19, #5824]
	str	w8, [x9]
	str	wzr, [sp, #5992]
	ldr	w8, [sp, #5988]
	and	w8, w8, #0x7f
	str	w8, [sp, #5972]
	ldr	w8, [sp, #5968]
	cbz	w8, LBB0_981
; %bb.979:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5972]
	cbz	w8, LBB0_981
; %bb.980:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #6016]
	ldr	w8, [sp, #6016]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_981:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_982
LBB0_982:                               ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_983
LBB0_983:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5972]
	cbz	w8, LBB0_985
; %bb.984:                              ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_985:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5988]
	ldr	w9, [sp, #5976]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #5988]
	ldr	w8, [sp, #5972]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #5980]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #5988]
	and	w8, w9, w8
	str	w8, [sp, #5988]
	ldr	w8, [sp, #5988]
	cbnz	w8, LBB0_987
; %bb.986:                              ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5992]
LBB0_987:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5996]
	ldr	w9, [sp, #5992]
	ldr	w10, [sp, #5988]
	str	w8, [sp, #6012]
	str	w9, [sp, #6008]
	str	w10, [sp, #6004]
	ldr	w8, [sp, #6012]
	ldr	w9, [sp, #6008]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #6004]
	add	w8, w8, w9
	str	w8, [sp, #6000]
LBB0_988:                               ; %roundAndPackFloat32.exit179
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #6000]
	str	w8, [sp, #5948]
LBB0_989:                               ; %subFloat32Sigs.exit178
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5948]
	str	w8, [sp, #5904]
LBB0_990:                               ; %float32_add.exit177
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5904]
	fmov	s0, w8
	str	s0, [sp, #64]
	str	wzr, [sp, #32]
	str	wzr, [sp, #28]
	ldr	s0, [sp, #32]
	ldr	s1, [sp, #32]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #5496]
	str	w9, [sp, #5492]
	ldr	w8, [sp, #5496]
	str	w8, [sp, #5884]
	ldr	w8, [sp, #5884]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #5464]
	ldr	w8, [sp, #5496]
	str	w8, [sp, #5880]
	ldr	w8, [sp, #5880]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #5476]
	ldr	w8, [sp, #5496]
	str	w8, [sp, #5876]
	ldr	w8, [sp, #5876]
	lsr	w8, w8, #31
	str	w8, [sp, #5488]
	ldr	w8, [sp, #5492]
	str	w8, [sp, #5872]
	ldr	w8, [sp, #5872]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #5460]
	ldr	w8, [sp, #5492]
	str	w8, [sp, #5868]
	ldr	w8, [sp, #5868]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #5472]
	ldr	w8, [sp, #5492]
	str	w8, [sp, #5864]
	ldr	w8, [sp, #5864]
	lsr	w8, w8, #31
	str	w8, [sp, #5484]
	ldr	w8, [sp, #5488]
	ldr	w9, [sp, #5484]
	eor	w8, w8, w9
	str	w8, [sp, #5480]
	ldr	w8, [sp, #5476]
	cmp	w8, #255
	b.ne	LBB0_1024
; %bb.991:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5464]
	cbnz	w8, LBB0_994
; %bb.992:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5472]
	cmp	w8, #255
	b.ne	LBB0_1021
; %bb.993:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5460]
	cbz	w8, LBB0_1021
LBB0_994:                               ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5496]
	ldr	w9, [sp, #5492]
	str	w8, [sp, #5836]
	str	w9, [sp, #5832]
	ldr	w8, [sp, #5836]
	str	w8, [sp, #5860]
	ldr	w8, [sp, #5860]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5828]
	ldr	w8, [sp, #5836]
	str	w8, [sp, #5856]
	ldr	w8, [sp, #5856]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_996
; %bb.995:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5856]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_996:                               ; %float32_is_signaling_nan.exit176
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #5824]
	ldr	w8, [sp, #5832]
	str	w8, [sp, #5852]
	ldr	w8, [sp, #5852]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5820]
	ldr	w8, [sp, #5832]
	str	w8, [sp, #5848]
	ldr	w8, [sp, #5848]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_998
; %bb.997:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5848]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_998:                               ; %float32_is_signaling_nan.exit175
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #5816]
	ldr	w8, [sp, #5836]
	orr	w8, w8, #0x400000
	str	w8, [sp, #5836]
	ldr	w8, [sp, #5832]
	orr	w8, w8, #0x400000
	str	w8, [sp, #5832]
	ldr	w8, [sp, #5824]
	ldr	w9, [sp, #5816]
	orr	w8, w8, w9
	cbz	w8, LBB0_1000
; %bb.999:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #5844]
	ldr	w8, [sp, #5844]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1000:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5824]
	cbz	w8, LBB0_1007
; %bb.1001:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5816]
	cbz	w8, LBB0_1003
; %bb.1002:                             ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1011
LBB0_1003:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5820]
	cbz	w8, LBB0_1005
; %bb.1004:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5832]
	b	LBB0_1006
LBB0_1005:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5836]
LBB0_1006:                              ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #5840]
	b	LBB0_1020
LBB0_1007:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5828]
	cbz	w8, LBB0_1019
; %bb.1008:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5816]
	ldr	w9, [sp, #5820]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1010
; %bb.1009:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5836]
	str	w8, [sp, #5840]
	b	LBB0_1020
LBB0_1010:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1011
LBB0_1011:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5836]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5832]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1013
; %bb.1012:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5832]
	str	w8, [sp, #5840]
	b	LBB0_1020
LBB0_1013:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5832]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5836]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1015
; %bb.1014:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5836]
	str	w8, [sp, #5840]
	b	LBB0_1020
LBB0_1015:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5836]
	ldr	w9, [sp, #5832]
	cmp	w8, w9
	b.hs	LBB0_1017
; %bb.1016:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5836]
	b	LBB0_1018
LBB0_1017:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5832]
LBB0_1018:                              ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #5840]
	b	LBB0_1020
LBB0_1019:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5832]
	str	w8, [sp, #5840]
LBB0_1020:                              ; %propagateFloat32NaN.exit174
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5840]
	str	w8, [sp, #5500]
	b	LBB0_1112
LBB0_1021:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5472]
	ldr	w9, [sp, #5460]
	orr	w8, w8, w9
	cbnz	w8, LBB0_1023
; %bb.1022:                             ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #5812]
	ldr	w8, [sp, #5812]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #5500]
	b	LBB0_1112
LBB0_1023:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5480]
	str	w8, [sp, #5808]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #5804]
	str	wzr, [sp, #5800]
	ldr	w8, [sp, #5808]
	ldr	w9, [sp, #5804]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5800]
	add	w8, w8, w9
	str	w8, [sp, #5500]
	b	LBB0_1112
LBB0_1024:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5472]
	cmp	w8, #255
	b.ne	LBB0_1056
; %bb.1025:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5460]
	cbz	w8, LBB0_1053
; %bb.1026:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5496]
	ldr	w9, [sp, #5492]
	str	w8, [sp, #5772]
	str	w9, [sp, #5768]
	ldr	w8, [sp, #5772]
	str	w8, [sp, #5796]
	ldr	w8, [sp, #5796]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5764]
	ldr	w8, [sp, #5772]
	str	w8, [sp, #5792]
	ldr	w8, [sp, #5792]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1028
; %bb.1027:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5792]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1028:                              ; %float32_is_signaling_nan.exit173
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #5760]
	ldr	w8, [sp, #5768]
	str	w8, [sp, #5788]
	ldr	w8, [sp, #5788]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5756]
	ldr	w8, [sp, #5768]
	str	w8, [sp, #5784]
	ldr	w8, [sp, #5784]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1030
; %bb.1029:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5784]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1030:                              ; %float32_is_signaling_nan.exit172
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #5752]
	ldr	w8, [sp, #5772]
	orr	w8, w8, #0x400000
	str	w8, [sp, #5772]
	ldr	w8, [sp, #5768]
	orr	w8, w8, #0x400000
	str	w8, [sp, #5768]
	ldr	w8, [sp, #5760]
	ldr	w9, [sp, #5752]
	orr	w8, w8, w9
	cbz	w8, LBB0_1032
; %bb.1031:                             ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #5780]
	ldr	w8, [sp, #5780]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1032:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5760]
	cbz	w8, LBB0_1039
; %bb.1033:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5752]
	cbz	w8, LBB0_1035
; %bb.1034:                             ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1043
LBB0_1035:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5756]
	cbz	w8, LBB0_1037
; %bb.1036:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5768]
	b	LBB0_1038
LBB0_1037:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5772]
LBB0_1038:                              ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #5776]
	b	LBB0_1052
LBB0_1039:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5764]
	cbz	w8, LBB0_1051
; %bb.1040:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5752]
	ldr	w9, [sp, #5756]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1042
; %bb.1041:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5772]
	str	w8, [sp, #5776]
	b	LBB0_1052
LBB0_1042:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1043
LBB0_1043:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5772]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5768]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1045
; %bb.1044:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5768]
	str	w8, [sp, #5776]
	b	LBB0_1052
LBB0_1045:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5768]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5772]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1047
; %bb.1046:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5772]
	str	w8, [sp, #5776]
	b	LBB0_1052
LBB0_1047:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5772]
	ldr	w9, [sp, #5768]
	cmp	w8, w9
	b.hs	LBB0_1049
; %bb.1048:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5772]
	b	LBB0_1050
LBB0_1049:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5768]
LBB0_1050:                              ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #5776]
	b	LBB0_1052
LBB0_1051:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5768]
	str	w8, [sp, #5776]
LBB0_1052:                              ; %propagateFloat32NaN.exit171
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5776]
	str	w8, [sp, #5500]
	b	LBB0_1112
LBB0_1053:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5476]
	ldr	w9, [sp, #5464]
	orr	w8, w8, w9
	cbnz	w8, LBB0_1055
; %bb.1054:                             ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #5748]
	ldr	w8, [sp, #5748]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #5500]
	b	LBB0_1112
LBB0_1055:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5480]
	str	w8, [sp, #5744]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #5740]
	str	wzr, [sp, #5736]
	ldr	w8, [sp, #5744]
	ldr	w9, [sp, #5740]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5736]
	add	w8, w8, w9
	str	w8, [sp, #5500]
	b	LBB0_1112
LBB0_1056:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5476]
	cbnz	w8, LBB0_1064
; %bb.1057:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5464]
	cbnz	w8, LBB0_1059
; %bb.1058:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5480]
	str	w8, [sp, #5732]
	str	wzr, [sp, #5728]
	str	wzr, [sp, #5724]
	ldr	w8, [sp, #5732]
	ldr	w9, [sp, #5728]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5724]
	add	w8, w8, w9
	str	w8, [sp, #5500]
	b	LBB0_1112
LBB0_1059:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5464]
	str	w8, [sp, #5712]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1380
	str	x8, [x19, #5504]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1368
	str	x8, [x19, #5496]
	ldr	w8, [sp, #5712]
	str	w8, [sp, #5720]
	str	wzr, [sp, #5716]
	ldr	w8, [sp, #5720]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_1061
; %bb.1060:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5716]
	add	w8, w8, #16
	str	w8, [sp, #5716]
	ldr	w8, [sp, #5720]
	lsl	w8, w8, #16
	str	w8, [sp, #5720]
LBB0_1061:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5720]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_1063
; %bb.1062:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5716]
	add	w8, w8, #8
	str	w8, [sp, #5716]
	ldr	w8, [sp, #5720]
	lsl	w8, w8, #8
	str	w8, [sp, #5720]
LBB0_1063:                              ; %countLeadingZeros32.exit170
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5720]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #5716]
	add	w8, w9, w8
	str	w8, [sp, #5716]
	ldr	w8, [sp, #5716]
	sub	w8, w8, #8
	str	w8, [sp, #5692]
	ldr	w8, [sp, #5712]
	ldr	w9, [sp, #5692]
	lsl	w8, w8, w9
	ldr	x9, [x19, #5496]
	str	w8, [x9]
	ldr	w8, [sp, #5692]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #5504]
	str	w8, [x9]
LBB0_1064:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5472]
	cbnz	w8, LBB0_1072
; %bb.1065:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5460]
	cbnz	w8, LBB0_1067
; %bb.1066:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5480]
	str	w8, [sp, #5688]
	str	wzr, [sp, #5684]
	str	wzr, [sp, #5680]
	ldr	w8, [sp, #5688]
	ldr	w9, [sp, #5684]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5680]
	add	w8, w8, w9
	str	w8, [sp, #5500]
	b	LBB0_1112
LBB0_1067:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5460]
	str	w8, [sp, #5668]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1376
	str	x8, [x19, #5456]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1364
	str	x8, [x19, #5448]
	ldr	w8, [sp, #5668]
	str	w8, [sp, #5676]
	str	wzr, [sp, #5672]
	ldr	w8, [sp, #5676]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_1069
; %bb.1068:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5672]
	add	w8, w8, #16
	str	w8, [sp, #5672]
	ldr	w8, [sp, #5676]
	lsl	w8, w8, #16
	str	w8, [sp, #5676]
LBB0_1069:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5676]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_1071
; %bb.1070:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5672]
	add	w8, w8, #8
	str	w8, [sp, #5672]
	ldr	w8, [sp, #5676]
	lsl	w8, w8, #8
	str	w8, [sp, #5676]
LBB0_1071:                              ; %countLeadingZeros32.exit169
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5676]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #5672]
	add	w8, w9, w8
	str	w8, [sp, #5672]
	ldr	w8, [sp, #5672]
	sub	w8, w8, #8
	str	w8, [sp, #5644]
	ldr	w8, [sp, #5668]
	ldr	w9, [sp, #5644]
	lsl	w8, w8, w9
	ldr	x9, [x19, #5448]
	str	w8, [x9]
	ldr	w8, [sp, #5644]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #5456]
	str	w8, [x9]
LBB0_1072:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5476]
	ldr	w9, [sp, #5472]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #5468]
	ldr	w8, [sp, #5464]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #5464]
	ldr	w8, [sp, #5460]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #5460]
	ldr	w8, [sp, #5464]
	ldr	w9, [sp, #5460]
	str	w8, [sp, #5640]
	str	w9, [sp, #5636]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1360
	str	x8, [x19, #5424]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1356
	str	x8, [x19, #5416]
	ldr	w8, [sp, #5640]
	strh	w8, [sp, #5612]
	ldr	w8, [sp, #5640]
	lsr	w8, w8, #16
	strh	w8, [sp, #5614]
	ldr	w8, [sp, #5636]
	strh	w8, [sp, #5608]
	ldr	w8, [sp, #5636]
	lsr	w8, w8, #16
	strh	w8, [sp, #5610]
	ldrh	w8, [sp, #5612]
	ldrh	w9, [sp, #5608]
	mul	w8, w8, w9
	str	w8, [sp, #5592]
	ldrh	w8, [sp, #5612]
	ldrh	w9, [sp, #5610]
	mul	w8, w8, w9
	str	w8, [sp, #5600]
	ldrh	w8, [sp, #5614]
	ldrh	w9, [sp, #5608]
	mul	w8, w8, w9
	str	w8, [sp, #5596]
	ldrh	w8, [sp, #5614]
	ldrh	w9, [sp, #5610]
	mul	w8, w8, w9
	str	w8, [sp, #5604]
	ldr	w8, [sp, #5596]
	ldr	w9, [sp, #5600]
	add	w8, w9, w8
	str	w8, [sp, #5600]
	ldr	w8, [sp, #5600]
	ldr	w9, [sp, #5596]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #5600]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #5604]
	add	w8, w9, w8
	str	w8, [sp, #5604]
	ldr	w8, [sp, #5600]
	lsl	w8, w8, #16
	str	w8, [sp, #5600]
	ldr	w8, [sp, #5600]
	ldr	w9, [sp, #5592]
	add	w8, w9, w8
	str	w8, [sp, #5592]
	ldr	w8, [sp, #5592]
	ldr	w9, [sp, #5600]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #5604]
	add	w8, w9, w8
	str	w8, [sp, #5604]
	ldr	w8, [sp, #5592]
	ldr	x9, [x19, #5416]
	str	w8, [x9]
	ldr	w8, [sp, #5604]
	ldr	x9, [x19, #5424]
	str	w8, [x9]
	ldr	w8, [sp, #5452]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #5456]
	orr	w8, w9, w8
	str	w8, [sp, #5456]
	ldr	w8, [sp, #5456]
	cmp	wzr, w8, lsl #1
	b.gt	LBB0_1074
; %bb.1073:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5456]
	lsl	w8, w8, #1
	str	w8, [sp, #5456]
	ldr	w8, [sp, #5468]
	sub	w8, w8, #1
	str	w8, [sp, #5468]
LBB0_1074:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5480]
	ldr	w9, [sp, #5468]
	ldr	w10, [sp, #5456]
	str	w8, [sp, #5532]
	str	w9, [sp, #5528]
	str	w10, [sp, #5524]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #5520]
	ldr	w8, [sp, #5520]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #5516]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #5512]
	ldr	w8, [sp, #5516]
	cbnz	w8, LBB0_1086
; %bb.1075:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5520]
	cmp	w8, #1
	b.ne	LBB0_1077
; %bb.1076:                             ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5512]
	b	LBB0_1085
LBB0_1077:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #5512]
	ldr	w8, [sp, #5532]
	cbz	w8, LBB0_1081
; %bb.1078:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5520]
	cmp	w8, #3
	b.ne	LBB0_1080
; %bb.1079:                             ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5512]
LBB0_1080:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1084
LBB0_1081:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5520]
	cmp	w8, #2
	b.ne	LBB0_1083
; %bb.1082:                             ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5512]
LBB0_1083:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1084
LBB0_1084:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1085
LBB0_1085:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1086
LBB0_1086:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5524]
	and	w8, w8, #0x7f
	str	w8, [sp, #5508]
	ldr	w8, [sp, #5528]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_1106
; %bb.1087:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5528]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_1090
; %bb.1088:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5528]
	cmp	w8, #253
	b.ne	LBB0_1091
; %bb.1089:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5524]
	ldr	w9, [sp, #5512]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_1091
LBB0_1090:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #5588]
	ldr	w8, [sp, #5588]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #5532]
	str	w8, [sp, #5584]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #5580]
	str	wzr, [sp, #5576]
	ldr	w8, [sp, #5584]
	ldr	w9, [sp, #5580]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5576]
	add	w8, w8, w9
	ldr	w9, [sp, #5512]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #5536]
	b	LBB0_1111
LBB0_1091:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5528]
	tbz	w8, #31, LBB0_1105
; %bb.1092:                             ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_1095
; %bb.1093:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w9, [sp, #5528]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_1095
; %bb.1094:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5524]
	ldr	w9, [sp, #5512]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_1095:                              ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #5504]
	ldr	w8, [sp, #5524]
	ldr	w9, [sp, #5528]
	neg	w9, w9
	str	w8, [sp, #5572]
	str	w9, [sp, #5568]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1428
	str	x8, [x19, #5360]
	ldr	w8, [sp, #5568]
	cbnz	w8, LBB0_1097
; %bb.1096:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5572]
	str	w8, [sp, #5556]
	b	LBB0_1101
LBB0_1097:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5568]
	cmp	w8, #32
	b.ge	LBB0_1099
; %bb.1098:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5572]
	ldr	w9, [sp, #5568]
	lsr	w8, w8, w9
	ldr	w9, [sp, #5572]
	ldr	w10, [sp, #5568]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #5556]
	b	LBB0_1100
LBB0_1099:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5572]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #5556]
LBB0_1100:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1101
LBB0_1101:                              ; %shift32RightJamming.exit168
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5556]
	ldr	x9, [x19, #5360]
	str	w8, [x9]
	str	wzr, [sp, #5528]
	ldr	w8, [sp, #5524]
	and	w8, w8, #0x7f
	str	w8, [sp, #5508]
	ldr	w8, [sp, #5504]
	cbz	w8, LBB0_1104
; %bb.1102:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5508]
	cbz	w8, LBB0_1104
; %bb.1103:                             ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #5552]
	ldr	w8, [sp, #5552]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1104:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1105
LBB0_1105:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1106
LBB0_1106:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5508]
	cbz	w8, LBB0_1108
; %bb.1107:                             ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1108:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5524]
	ldr	w9, [sp, #5512]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #5524]
	ldr	w8, [sp, #5508]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #5516]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #5524]
	and	w8, w9, w8
	str	w8, [sp, #5524]
	ldr	w8, [sp, #5524]
	cbnz	w8, LBB0_1110
; %bb.1109:                             ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5528]
LBB0_1110:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5532]
	ldr	w9, [sp, #5528]
	ldr	w10, [sp, #5524]
	str	w8, [sp, #5548]
	str	w9, [sp, #5544]
	str	w10, [sp, #5540]
	ldr	w8, [sp, #5548]
	ldr	w9, [sp, #5544]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5540]
	add	w8, w8, w9
	str	w8, [sp, #5536]
LBB0_1111:                              ; %roundAndPackFloat32.exit167
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5536]
	str	w8, [sp, #5500]
LBB0_1112:                              ; %float32_mul.exit166
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5500]
	fmov	s0, w8
	str	s0, [sp, #24]
	ldr	s0, [sp, #28]
	ldr	s1, [sp, #28]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #5056]
	str	w9, [sp, #5052]
	ldr	w8, [sp, #5056]
	str	w8, [sp, #5448]
	ldr	w8, [sp, #5448]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #5024]
	ldr	w8, [sp, #5056]
	str	w8, [sp, #5444]
	ldr	w8, [sp, #5444]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #5036]
	ldr	w8, [sp, #5056]
	str	w8, [sp, #5440]
	ldr	w8, [sp, #5440]
	lsr	w8, w8, #31
	str	w8, [sp, #5048]
	ldr	w8, [sp, #5052]
	str	w8, [sp, #5436]
	ldr	w8, [sp, #5436]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #5020]
	ldr	w8, [sp, #5052]
	str	w8, [sp, #5432]
	ldr	w8, [sp, #5432]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #5032]
	ldr	w8, [sp, #5052]
	str	w8, [sp, #5428]
	ldr	w8, [sp, #5428]
	lsr	w8, w8, #31
	str	w8, [sp, #5044]
	ldr	w8, [sp, #5048]
	ldr	w9, [sp, #5044]
	eor	w8, w8, w9
	str	w8, [sp, #5040]
	ldr	w8, [sp, #5036]
	cmp	w8, #255
	b.ne	LBB0_1146
; %bb.1113:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5024]
	cbnz	w8, LBB0_1116
; %bb.1114:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5032]
	cmp	w8, #255
	b.ne	LBB0_1143
; %bb.1115:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5020]
	cbz	w8, LBB0_1143
LBB0_1116:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5056]
	ldr	w9, [sp, #5052]
	str	w8, [sp, #5400]
	str	w9, [sp, #5396]
	ldr	w8, [sp, #5400]
	str	w8, [sp, #5424]
	ldr	w8, [sp, #5424]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5392]
	ldr	w8, [sp, #5400]
	str	w8, [sp, #5420]
	ldr	w8, [sp, #5420]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1118
; %bb.1117:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5420]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1118:                              ; %float32_is_signaling_nan.exit165
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #5388]
	ldr	w8, [sp, #5396]
	str	w8, [sp, #5416]
	ldr	w8, [sp, #5416]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5384]
	ldr	w8, [sp, #5396]
	str	w8, [sp, #5412]
	ldr	w8, [sp, #5412]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1120
; %bb.1119:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5412]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1120:                              ; %float32_is_signaling_nan.exit164
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #5380]
	ldr	w8, [sp, #5400]
	orr	w8, w8, #0x400000
	str	w8, [sp, #5400]
	ldr	w8, [sp, #5396]
	orr	w8, w8, #0x400000
	str	w8, [sp, #5396]
	ldr	w8, [sp, #5388]
	ldr	w9, [sp, #5380]
	orr	w8, w8, w9
	cbz	w8, LBB0_1122
; %bb.1121:                             ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #5408]
	ldr	w8, [sp, #5408]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1122:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5388]
	cbz	w8, LBB0_1129
; %bb.1123:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5380]
	cbz	w8, LBB0_1125
; %bb.1124:                             ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1133
LBB0_1125:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5384]
	cbz	w8, LBB0_1127
; %bb.1126:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5396]
	b	LBB0_1128
LBB0_1127:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5400]
LBB0_1128:                              ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #5404]
	b	LBB0_1142
LBB0_1129:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5392]
	cbz	w8, LBB0_1141
; %bb.1130:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5380]
	ldr	w9, [sp, #5384]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1132
; %bb.1131:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5400]
	str	w8, [sp, #5404]
	b	LBB0_1142
LBB0_1132:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1133
LBB0_1133:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5400]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5396]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1135
; %bb.1134:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5396]
	str	w8, [sp, #5404]
	b	LBB0_1142
LBB0_1135:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5396]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5400]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1137
; %bb.1136:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5400]
	str	w8, [sp, #5404]
	b	LBB0_1142
LBB0_1137:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5400]
	ldr	w9, [sp, #5396]
	cmp	w8, w9
	b.hs	LBB0_1139
; %bb.1138:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5400]
	b	LBB0_1140
LBB0_1139:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5396]
LBB0_1140:                              ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #5404]
	b	LBB0_1142
LBB0_1141:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5396]
	str	w8, [sp, #5404]
LBB0_1142:                              ; %propagateFloat32NaN.exit163
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5404]
	str	w8, [sp, #5060]
	b	LBB0_1234
LBB0_1143:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5032]
	ldr	w9, [sp, #5020]
	orr	w8, w8, w9
	cbnz	w8, LBB0_1145
; %bb.1144:                             ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #5376]
	ldr	w8, [sp, #5376]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #5060]
	b	LBB0_1234
LBB0_1145:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5040]
	str	w8, [sp, #5372]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #5368]
	str	wzr, [sp, #5364]
	ldr	w8, [sp, #5372]
	ldr	w9, [sp, #5368]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5364]
	add	w8, w8, w9
	str	w8, [sp, #5060]
	b	LBB0_1234
LBB0_1146:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5032]
	cmp	w8, #255
	b.ne	LBB0_1178
; %bb.1147:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5020]
	cbz	w8, LBB0_1175
; %bb.1148:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5056]
	ldr	w9, [sp, #5052]
	str	w8, [sp, #5336]
	str	w9, [sp, #5332]
	ldr	w8, [sp, #5336]
	str	w8, [sp, #5360]
	ldr	w8, [sp, #5360]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5328]
	ldr	w8, [sp, #5336]
	str	w8, [sp, #5356]
	ldr	w8, [sp, #5356]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1150
; %bb.1149:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5356]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1150:                              ; %float32_is_signaling_nan.exit162
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #5324]
	ldr	w8, [sp, #5332]
	str	w8, [sp, #5352]
	ldr	w8, [sp, #5352]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5320]
	ldr	w8, [sp, #5332]
	str	w8, [sp, #5348]
	ldr	w8, [sp, #5348]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1152
; %bb.1151:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5348]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1152:                              ; %float32_is_signaling_nan.exit161
                                        ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #5316]
	ldr	w8, [sp, #5336]
	orr	w8, w8, #0x400000
	str	w8, [sp, #5336]
	ldr	w8, [sp, #5332]
	orr	w8, w8, #0x400000
	str	w8, [sp, #5332]
	ldr	w8, [sp, #5324]
	ldr	w9, [sp, #5316]
	orr	w8, w8, w9
	cbz	w8, LBB0_1154
; %bb.1153:                             ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #5344]
	ldr	w8, [sp, #5344]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1154:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5324]
	cbz	w8, LBB0_1161
; %bb.1155:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5316]
	cbz	w8, LBB0_1157
; %bb.1156:                             ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1165
LBB0_1157:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5320]
	cbz	w8, LBB0_1159
; %bb.1158:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5332]
	b	LBB0_1160
LBB0_1159:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5336]
LBB0_1160:                              ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #5340]
	b	LBB0_1174
LBB0_1161:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5328]
	cbz	w8, LBB0_1173
; %bb.1162:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5316]
	ldr	w9, [sp, #5320]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1164
; %bb.1163:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5336]
	str	w8, [sp, #5340]
	b	LBB0_1174
LBB0_1164:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1165
LBB0_1165:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5336]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5332]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1167
; %bb.1166:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5332]
	str	w8, [sp, #5340]
	b	LBB0_1174
LBB0_1167:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5332]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5336]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1169
; %bb.1168:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5336]
	str	w8, [sp, #5340]
	b	LBB0_1174
LBB0_1169:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5336]
	ldr	w9, [sp, #5332]
	cmp	w8, w9
	b.hs	LBB0_1171
; %bb.1170:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5336]
	b	LBB0_1172
LBB0_1171:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5332]
LBB0_1172:                              ;   in Loop: Header=BB0_496 Depth=2
	str	w8, [sp, #5340]
	b	LBB0_1174
LBB0_1173:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5332]
	str	w8, [sp, #5340]
LBB0_1174:                              ; %propagateFloat32NaN.exit160
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5340]
	str	w8, [sp, #5060]
	b	LBB0_1234
LBB0_1175:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5036]
	ldr	w9, [sp, #5024]
	orr	w8, w8, w9
	cbnz	w8, LBB0_1177
; %bb.1176:                             ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #5312]
	ldr	w8, [sp, #5312]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #5060]
	b	LBB0_1234
LBB0_1177:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5040]
	str	w8, [sp, #5308]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #5304]
	str	wzr, [sp, #5300]
	ldr	w8, [sp, #5308]
	ldr	w9, [sp, #5304]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5300]
	add	w8, w8, w9
	str	w8, [sp, #5060]
	b	LBB0_1234
LBB0_1178:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5036]
	cbnz	w8, LBB0_1186
; %bb.1179:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5024]
	cbnz	w8, LBB0_1181
; %bb.1180:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5040]
	str	w8, [sp, #5296]
	str	wzr, [sp, #5292]
	str	wzr, [sp, #5288]
	ldr	w8, [sp, #5296]
	ldr	w9, [sp, #5292]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5288]
	add	w8, w8, w9
	str	w8, [sp, #5060]
	b	LBB0_1234
LBB0_1181:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5024]
	str	w8, [sp, #5276]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #940
	str	x8, [x19, #5064]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #928
	str	x8, [x19, #5056]
	ldr	w8, [sp, #5276]
	str	w8, [sp, #5284]
	str	wzr, [sp, #5280]
	ldr	w8, [sp, #5284]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_1183
; %bb.1182:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5280]
	add	w8, w8, #16
	str	w8, [sp, #5280]
	ldr	w8, [sp, #5284]
	lsl	w8, w8, #16
	str	w8, [sp, #5284]
LBB0_1183:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5284]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_1185
; %bb.1184:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5280]
	add	w8, w8, #8
	str	w8, [sp, #5280]
	ldr	w8, [sp, #5284]
	lsl	w8, w8, #8
	str	w8, [sp, #5284]
LBB0_1185:                              ; %countLeadingZeros32.exit159
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5284]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #5280]
	add	w8, w9, w8
	str	w8, [sp, #5280]
	ldr	w8, [sp, #5280]
	sub	w8, w8, #8
	str	w8, [sp, #5252]
	ldr	w8, [sp, #5276]
	ldr	w9, [sp, #5252]
	lsl	w8, w8, w9
	ldr	x9, [x19, #5056]
	str	w8, [x9]
	ldr	w8, [sp, #5252]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #5064]
	str	w8, [x9]
LBB0_1186:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5032]
	cbnz	w8, LBB0_1194
; %bb.1187:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5020]
	cbnz	w8, LBB0_1189
; %bb.1188:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5040]
	str	w8, [sp, #5248]
	str	wzr, [sp, #5244]
	str	wzr, [sp, #5240]
	ldr	w8, [sp, #5248]
	ldr	w9, [sp, #5244]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5240]
	add	w8, w8, w9
	str	w8, [sp, #5060]
	b	LBB0_1234
LBB0_1189:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5020]
	str	w8, [sp, #5228]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #936
	str	x8, [x19, #5016]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #924
	str	x8, [x19, #5008]
	ldr	w8, [sp, #5228]
	str	w8, [sp, #5236]
	str	wzr, [sp, #5232]
	ldr	w8, [sp, #5236]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_1191
; %bb.1190:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5232]
	add	w8, w8, #16
	str	w8, [sp, #5232]
	ldr	w8, [sp, #5236]
	lsl	w8, w8, #16
	str	w8, [sp, #5236]
LBB0_1191:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5236]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_1193
; %bb.1192:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5232]
	add	w8, w8, #8
	str	w8, [sp, #5232]
	ldr	w8, [sp, #5236]
	lsl	w8, w8, #8
	str	w8, [sp, #5236]
LBB0_1193:                              ; %countLeadingZeros32.exit158
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5236]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #5232]
	add	w8, w9, w8
	str	w8, [sp, #5232]
	ldr	w8, [sp, #5232]
	sub	w8, w8, #8
	str	w8, [sp, #5204]
	ldr	w8, [sp, #5228]
	ldr	w9, [sp, #5204]
	lsl	w8, w8, w9
	ldr	x9, [x19, #5008]
	str	w8, [x9]
	ldr	w8, [sp, #5204]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #5016]
	str	w8, [x9]
LBB0_1194:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5036]
	ldr	w9, [sp, #5032]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #5028]
	ldr	w8, [sp, #5024]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #5024]
	ldr	w8, [sp, #5020]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #5020]
	ldr	w8, [sp, #5024]
	ldr	w9, [sp, #5020]
	str	w8, [sp, #5200]
	str	w9, [sp, #5196]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #920
	str	x8, [x19, #4984]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #916
	str	x8, [x19, #4976]
	ldr	w8, [sp, #5200]
	strh	w8, [sp, #5172]
	ldr	w8, [sp, #5200]
	lsr	w8, w8, #16
	strh	w8, [sp, #5174]
	ldr	w8, [sp, #5196]
	strh	w8, [sp, #5168]
	ldr	w8, [sp, #5196]
	lsr	w8, w8, #16
	strh	w8, [sp, #5170]
	ldrh	w8, [sp, #5172]
	ldrh	w9, [sp, #5168]
	mul	w8, w8, w9
	str	w8, [sp, #5152]
	ldrh	w8, [sp, #5172]
	ldrh	w9, [sp, #5170]
	mul	w8, w8, w9
	str	w8, [sp, #5160]
	ldrh	w8, [sp, #5174]
	ldrh	w9, [sp, #5168]
	mul	w8, w8, w9
	str	w8, [sp, #5156]
	ldrh	w8, [sp, #5174]
	ldrh	w9, [sp, #5170]
	mul	w8, w8, w9
	str	w8, [sp, #5164]
	ldr	w8, [sp, #5156]
	ldr	w9, [sp, #5160]
	add	w8, w9, w8
	str	w8, [sp, #5160]
	ldr	w8, [sp, #5160]
	ldr	w9, [sp, #5156]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #5160]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #5164]
	add	w8, w9, w8
	str	w8, [sp, #5164]
	ldr	w8, [sp, #5160]
	lsl	w8, w8, #16
	str	w8, [sp, #5160]
	ldr	w8, [sp, #5160]
	ldr	w9, [sp, #5152]
	add	w8, w9, w8
	str	w8, [sp, #5152]
	ldr	w8, [sp, #5152]
	ldr	w9, [sp, #5160]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #5164]
	add	w8, w9, w8
	str	w8, [sp, #5164]
	ldr	w8, [sp, #5152]
	ldr	x9, [x19, #4976]
	str	w8, [x9]
	ldr	w8, [sp, #5164]
	ldr	x9, [x19, #4984]
	str	w8, [x9]
	ldr	w8, [sp, #5012]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #5016]
	orr	w8, w9, w8
	str	w8, [sp, #5016]
	ldr	w8, [sp, #5016]
	cmp	wzr, w8, lsl #1
	b.gt	LBB0_1196
; %bb.1195:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5016]
	lsl	w8, w8, #1
	str	w8, [sp, #5016]
	ldr	w8, [sp, #5028]
	sub	w8, w8, #1
	str	w8, [sp, #5028]
LBB0_1196:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5040]
	ldr	w9, [sp, #5028]
	ldr	w10, [sp, #5016]
	str	w8, [sp, #5092]
	str	w9, [sp, #5088]
	str	w10, [sp, #5084]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #5080]
	ldr	w8, [sp, #5080]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #5076]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #5072]
	ldr	w8, [sp, #5076]
	cbnz	w8, LBB0_1208
; %bb.1197:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5080]
	cmp	w8, #1
	b.ne	LBB0_1199
; %bb.1198:                             ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5072]
	b	LBB0_1207
LBB0_1199:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #5072]
	ldr	w8, [sp, #5092]
	cbz	w8, LBB0_1203
; %bb.1200:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5080]
	cmp	w8, #3
	b.ne	LBB0_1202
; %bb.1201:                             ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5072]
LBB0_1202:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1206
LBB0_1203:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5080]
	cmp	w8, #2
	b.ne	LBB0_1205
; %bb.1204:                             ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5072]
LBB0_1205:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1206
LBB0_1206:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1207
LBB0_1207:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1208
LBB0_1208:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5084]
	and	w8, w8, #0x7f
	str	w8, [sp, #5068]
	ldr	w8, [sp, #5088]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_1228
; %bb.1209:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5088]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_1212
; %bb.1210:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5088]
	cmp	w8, #253
	b.ne	LBB0_1213
; %bb.1211:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5084]
	ldr	w9, [sp, #5072]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_1213
LBB0_1212:                              ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #5148]
	ldr	w8, [sp, #5148]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #5092]
	str	w8, [sp, #5144]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #5140]
	str	wzr, [sp, #5136]
	ldr	w8, [sp, #5144]
	ldr	w9, [sp, #5140]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5136]
	add	w8, w8, w9
	ldr	w9, [sp, #5072]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #5096]
	b	LBB0_1233
LBB0_1213:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5088]
	tbz	w8, #31, LBB0_1227
; %bb.1214:                             ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_1217
; %bb.1215:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w9, [sp, #5088]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_1217
; %bb.1216:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5084]
	ldr	w9, [sp, #5072]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_1217:                              ;   in Loop: Header=BB0_496 Depth=2
	and	w8, w8, #0x1
	str	w8, [sp, #5064]
	ldr	w8, [sp, #5084]
	ldr	w9, [sp, #5088]
	neg	w9, w9
	str	w8, [sp, #5132]
	str	w9, [sp, #5128]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #988
	str	x8, [x19, #4920]
	ldr	w8, [sp, #5128]
	cbnz	w8, LBB0_1219
; %bb.1218:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5132]
	str	w8, [sp, #5116]
	b	LBB0_1223
LBB0_1219:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5128]
	cmp	w8, #32
	b.ge	LBB0_1221
; %bb.1220:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5132]
	ldr	w9, [sp, #5128]
	lsr	w8, w8, w9
	ldr	w9, [sp, #5132]
	ldr	w10, [sp, #5128]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #5116]
	b	LBB0_1222
LBB0_1221:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5132]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #5116]
LBB0_1222:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1223
LBB0_1223:                              ; %shift32RightJamming.exit157
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5116]
	ldr	x9, [x19, #4920]
	str	w8, [x9]
	str	wzr, [sp, #5088]
	ldr	w8, [sp, #5084]
	and	w8, w8, #0x7f
	str	w8, [sp, #5068]
	ldr	w8, [sp, #5064]
	cbz	w8, LBB0_1226
; %bb.1224:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5068]
	cbz	w8, LBB0_1226
; %bb.1225:                             ;   in Loop: Header=BB0_496 Depth=2
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #5112]
	ldr	w8, [sp, #5112]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1226:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1227
LBB0_1227:                              ;   in Loop: Header=BB0_496 Depth=2
	b	LBB0_1228
LBB0_1228:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5068]
	cbz	w8, LBB0_1230
; %bb.1229:                             ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1230:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5084]
	ldr	w9, [sp, #5072]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #5084]
	ldr	w8, [sp, #5068]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #5076]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #5084]
	and	w8, w9, w8
	str	w8, [sp, #5084]
	ldr	w8, [sp, #5084]
	cbnz	w8, LBB0_1232
; %bb.1231:                             ;   in Loop: Header=BB0_496 Depth=2
	str	wzr, [sp, #5088]
LBB0_1232:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5092]
	ldr	w9, [sp, #5088]
	ldr	w10, [sp, #5084]
	str	w8, [sp, #5108]
	str	w9, [sp, #5104]
	str	w10, [sp, #5100]
	ldr	w8, [sp, #5108]
	ldr	w9, [sp, #5104]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5100]
	add	w8, w8, w9
	str	w8, [sp, #5096]
LBB0_1233:                              ; %roundAndPackFloat32.exit156
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5096]
	str	w8, [sp, #5060]
LBB0_1234:                              ; %float32_mul.exit155
                                        ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #5060]
	fmov	s0, w8
	str	s0, [sp, #20]
	str	wzr, [sp, #16]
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
LBB0_1235:                              ;   Parent Loop BB0_1 Depth=1
                                        ;     Parent Loop BB0_496 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	w8, [sp, #16]
	cmp	w8, #50
	cset	w8, lt
	strb	wzr, [sp, #91]
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #7                         ; =0x7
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
	tbz	w8, #0, LBB0_1571
Ltmp5:                                  ; Block address taken
; %bb.1236:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	s0, [sp, #24]
	ldr	s1, [sp, #20]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #4244]
	str	w9, [sp, #4240]
	ldr	w8, [sp, #4244]
	str	w8, [sp, #5008]
	ldr	w8, [sp, #5008]
	lsr	w8, w8, #31
	str	w8, [sp, #4236]
	ldr	w8, [sp, #4240]
	str	w8, [sp, #5004]
	ldr	w8, [sp, #5004]
	lsr	w8, w8, #31
	str	w8, [sp, #4232]
	ldr	w8, [sp, #4236]
	ldr	w9, [sp, #4232]
	cmp	w8, w9
	b.ne	LBB0_1394
; %bb.1237:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4244]
	ldr	w9, [sp, #4240]
	ldr	w10, [sp, #4236]
	str	w8, [sp, #4680]
	str	w9, [sp, #4676]
	str	w10, [sp, #4672]
	ldr	w8, [sp, #4680]
	str	w8, [sp, #5000]
	ldr	w8, [sp, #5000]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #4656]
	ldr	w8, [sp, #4680]
	str	w8, [sp, #4996]
	ldr	w8, [sp, #4996]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #4668]
	ldr	w8, [sp, #4676]
	str	w8, [sp, #4992]
	ldr	w8, [sp, #4992]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #4652]
	ldr	w8, [sp, #4676]
	str	w8, [sp, #4988]
	ldr	w8, [sp, #4988]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #4664]
	ldr	w8, [sp, #4668]
	ldr	w9, [sp, #4664]
	sub	w8, w8, w9
	str	w8, [sp, #4644]
	ldr	w8, [sp, #4656]
	lsl	w8, w8, #6
	str	w8, [sp, #4656]
	ldr	w8, [sp, #4652]
	lsl	w8, w8, #6
	str	w8, [sp, #4652]
	ldr	w8, [sp, #4644]
	cmp	wzr, w8
	b.ge	LBB0_1278
; %bb.1238:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4668]
	cmp	w8, #255
	b.ne	LBB0_1268
; %bb.1239:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4656]
	cbz	w8, LBB0_1267
; %bb.1240:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4680]
	ldr	w9, [sp, #4676]
	str	w8, [sp, #4960]
	str	w9, [sp, #4956]
	ldr	w8, [sp, #4960]
	str	w8, [sp, #4984]
	ldr	w8, [sp, #4984]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4952]
	ldr	w8, [sp, #4960]
	str	w8, [sp, #4980]
	ldr	w8, [sp, #4980]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1242
; %bb.1241:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4980]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1242:                              ; %float32_is_signaling_nan.exit154
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4948]
	ldr	w8, [sp, #4956]
	str	w8, [sp, #4976]
	ldr	w8, [sp, #4976]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4944]
	ldr	w8, [sp, #4956]
	str	w8, [sp, #4972]
	ldr	w8, [sp, #4972]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1244
; %bb.1243:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4972]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1244:                              ; %float32_is_signaling_nan.exit153
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4940]
	ldr	w8, [sp, #4960]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4960]
	ldr	w8, [sp, #4956]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4956]
	ldr	w8, [sp, #4948]
	ldr	w9, [sp, #4940]
	orr	w8, w8, w9
	cbz	w8, LBB0_1246
; %bb.1245:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4968]
	ldr	w8, [sp, #4968]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1246:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4948]
	cbz	w8, LBB0_1253
; %bb.1247:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4940]
	cbz	w8, LBB0_1249
; %bb.1248:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1257
LBB0_1249:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4944]
	cbz	w8, LBB0_1251
; %bb.1250:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4956]
	b	LBB0_1252
LBB0_1251:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4960]
LBB0_1252:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4964]
	b	LBB0_1266
LBB0_1253:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4952]
	cbz	w8, LBB0_1265
; %bb.1254:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4940]
	ldr	w9, [sp, #4944]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1256
; %bb.1255:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4960]
	str	w8, [sp, #4964]
	b	LBB0_1266
LBB0_1256:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1257
LBB0_1257:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4960]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4956]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1259
; %bb.1258:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4956]
	str	w8, [sp, #4964]
	b	LBB0_1266
LBB0_1259:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4956]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4960]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1261
; %bb.1260:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4960]
	str	w8, [sp, #4964]
	b	LBB0_1266
LBB0_1261:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4960]
	ldr	w9, [sp, #4956]
	cmp	w8, w9
	b.hs	LBB0_1263
; %bb.1262:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4960]
	b	LBB0_1264
LBB0_1263:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4956]
LBB0_1264:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4964]
	b	LBB0_1266
LBB0_1265:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4956]
	str	w8, [sp, #4964]
LBB0_1266:                              ; %propagateFloat32NaN.exit152
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4964]
	str	w8, [sp, #4684]
	b	LBB0_1393
LBB0_1267:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4680]
	str	w8, [sp, #4684]
	b	LBB0_1393
LBB0_1268:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4664]
	cbnz	w8, LBB0_1270
; %bb.1269:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4644]
	sub	w8, w8, #1
	str	w8, [sp, #4644]
	b	LBB0_1271
LBB0_1270:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4652]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #4652]
LBB0_1271:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4652]
	ldr	w9, [sp, #4644]
	str	w8, [sp, #4936]
	str	w9, [sp, #4932]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #556
	str	x8, [x19, #4720]
	ldr	w8, [sp, #4932]
	cbnz	w8, LBB0_1273
; %bb.1272:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4936]
	str	w8, [sp, #4916]
	b	LBB0_1277
LBB0_1273:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4932]
	cmp	w8, #32
	b.ge	LBB0_1275
; %bb.1274:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4936]
	ldr	w9, [sp, #4932]
	lsr	w8, w8, w9
	ldr	w9, [sp, #4936]
	ldr	w10, [sp, #4932]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #4916]
	b	LBB0_1276
LBB0_1275:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4936]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #4916]
LBB0_1276:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1277
LBB0_1277:                              ; %shift32RightJamming.exit151
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4916]
	ldr	x9, [x19, #4720]
	str	w8, [x9]
	ldr	w8, [sp, #4668]
	str	w8, [sp, #4660]
	b	LBB0_1352
LBB0_1278:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4644]
	tbz	w8, #31, LBB0_1319
; %bb.1279:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4664]
	cmp	w8, #255
	b.ne	LBB0_1309
; %bb.1280:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4652]
	cbz	w8, LBB0_1308
; %bb.1281:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4680]
	ldr	w9, [sp, #4676]
	str	w8, [sp, #4888]
	str	w9, [sp, #4884]
	ldr	w8, [sp, #4888]
	str	w8, [sp, #4912]
	ldr	w8, [sp, #4912]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4880]
	ldr	w8, [sp, #4888]
	str	w8, [sp, #4908]
	ldr	w8, [sp, #4908]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1283
; %bb.1282:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4908]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1283:                              ; %float32_is_signaling_nan.exit150
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4876]
	ldr	w8, [sp, #4884]
	str	w8, [sp, #4904]
	ldr	w8, [sp, #4904]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4872]
	ldr	w8, [sp, #4884]
	str	w8, [sp, #4900]
	ldr	w8, [sp, #4900]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1285
; %bb.1284:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4900]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1285:                              ; %float32_is_signaling_nan.exit149
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4868]
	ldr	w8, [sp, #4888]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4888]
	ldr	w8, [sp, #4884]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4884]
	ldr	w8, [sp, #4876]
	ldr	w9, [sp, #4868]
	orr	w8, w8, w9
	cbz	w8, LBB0_1287
; %bb.1286:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4896]
	ldr	w8, [sp, #4896]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1287:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4876]
	cbz	w8, LBB0_1294
; %bb.1288:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4868]
	cbz	w8, LBB0_1290
; %bb.1289:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1298
LBB0_1290:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4872]
	cbz	w8, LBB0_1292
; %bb.1291:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4884]
	b	LBB0_1293
LBB0_1292:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4888]
LBB0_1293:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4892]
	b	LBB0_1307
LBB0_1294:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4880]
	cbz	w8, LBB0_1306
; %bb.1295:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4868]
	ldr	w9, [sp, #4872]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1297
; %bb.1296:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4888]
	str	w8, [sp, #4892]
	b	LBB0_1307
LBB0_1297:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1298
LBB0_1298:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4888]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4884]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1300
; %bb.1299:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4884]
	str	w8, [sp, #4892]
	b	LBB0_1307
LBB0_1300:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4884]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4888]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1302
; %bb.1301:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4888]
	str	w8, [sp, #4892]
	b	LBB0_1307
LBB0_1302:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4888]
	ldr	w9, [sp, #4884]
	cmp	w8, w9
	b.hs	LBB0_1304
; %bb.1303:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4888]
	b	LBB0_1305
LBB0_1304:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4884]
LBB0_1305:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4892]
	b	LBB0_1307
LBB0_1306:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4884]
	str	w8, [sp, #4892]
LBB0_1307:                              ; %propagateFloat32NaN.exit148
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4892]
	str	w8, [sp, #4684]
	b	LBB0_1393
LBB0_1308:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4672]
	str	w8, [sp, #4864]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #4860]
	str	wzr, [sp, #4856]
	ldr	w8, [sp, #4864]
	ldr	w9, [sp, #4860]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4856]
	add	w8, w8, w9
	str	w8, [sp, #4684]
	b	LBB0_1393
LBB0_1309:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4668]
	cbnz	w8, LBB0_1311
; %bb.1310:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4644]
	add	w8, w8, #1
	str	w8, [sp, #4644]
	b	LBB0_1312
LBB0_1311:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4656]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #4656]
LBB0_1312:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4656]
	ldr	w9, [sp, #4644]
	neg	w9, w9
	str	w8, [sp, #4852]
	str	w9, [sp, #4848]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #560
	str	x8, [x19, #4640]
	ldr	w8, [sp, #4848]
	cbnz	w8, LBB0_1314
; %bb.1313:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4852]
	str	w8, [sp, #4836]
	b	LBB0_1318
LBB0_1314:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4848]
	cmp	w8, #32
	b.ge	LBB0_1316
; %bb.1315:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4852]
	ldr	w9, [sp, #4848]
	lsr	w8, w8, w9
	ldr	w9, [sp, #4852]
	ldr	w10, [sp, #4848]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #4836]
	b	LBB0_1317
LBB0_1316:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4852]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #4836]
LBB0_1317:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1318
LBB0_1318:                              ; %shift32RightJamming.exit147
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4836]
	ldr	x9, [x19, #4640]
	str	w8, [x9]
	ldr	w8, [sp, #4664]
	str	w8, [sp, #4660]
	b	LBB0_1352
LBB0_1319:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4668]
	cmp	w8, #255
	b.ne	LBB0_1349
; %bb.1320:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4656]
	ldr	w9, [sp, #4652]
	orr	w8, w8, w9
	cbz	w8, LBB0_1348
; %bb.1321:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4680]
	ldr	w9, [sp, #4676]
	str	w8, [sp, #4808]
	str	w9, [sp, #4804]
	ldr	w8, [sp, #4808]
	str	w8, [sp, #4832]
	ldr	w8, [sp, #4832]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4800]
	ldr	w8, [sp, #4808]
	str	w8, [sp, #4828]
	ldr	w8, [sp, #4828]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1323
; %bb.1322:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4828]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1323:                              ; %float32_is_signaling_nan.exit146
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4796]
	ldr	w8, [sp, #4804]
	str	w8, [sp, #4824]
	ldr	w8, [sp, #4824]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4792]
	ldr	w8, [sp, #4804]
	str	w8, [sp, #4820]
	ldr	w8, [sp, #4820]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1325
; %bb.1324:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4820]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1325:                              ; %float32_is_signaling_nan.exit145
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4788]
	ldr	w8, [sp, #4808]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4808]
	ldr	w8, [sp, #4804]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4804]
	ldr	w8, [sp, #4796]
	ldr	w9, [sp, #4788]
	orr	w8, w8, w9
	cbz	w8, LBB0_1327
; %bb.1326:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4816]
	ldr	w8, [sp, #4816]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1327:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4796]
	cbz	w8, LBB0_1334
; %bb.1328:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4788]
	cbz	w8, LBB0_1330
; %bb.1329:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1338
LBB0_1330:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4792]
	cbz	w8, LBB0_1332
; %bb.1331:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4804]
	b	LBB0_1333
LBB0_1332:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4808]
LBB0_1333:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4812]
	b	LBB0_1347
LBB0_1334:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4800]
	cbz	w8, LBB0_1346
; %bb.1335:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4788]
	ldr	w9, [sp, #4792]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1337
; %bb.1336:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4808]
	str	w8, [sp, #4812]
	b	LBB0_1347
LBB0_1337:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1338
LBB0_1338:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4808]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4804]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1340
; %bb.1339:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4804]
	str	w8, [sp, #4812]
	b	LBB0_1347
LBB0_1340:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4804]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4808]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1342
; %bb.1341:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4808]
	str	w8, [sp, #4812]
	b	LBB0_1347
LBB0_1342:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4808]
	ldr	w9, [sp, #4804]
	cmp	w8, w9
	b.hs	LBB0_1344
; %bb.1343:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4808]
	b	LBB0_1345
LBB0_1344:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4804]
LBB0_1345:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4812]
	b	LBB0_1347
LBB0_1346:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4804]
	str	w8, [sp, #4812]
LBB0_1347:                              ; %propagateFloat32NaN.exit144
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4812]
	str	w8, [sp, #4684]
	b	LBB0_1393
LBB0_1348:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4680]
	str	w8, [sp, #4684]
	b	LBB0_1393
LBB0_1349:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4668]
	cbnz	w8, LBB0_1351
; %bb.1350:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4672]
	ldr	w9, [sp, #4656]
	ldr	w10, [sp, #4652]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #4784]
	str	wzr, [sp, #4780]
	str	w9, [sp, #4776]
	ldr	w8, [sp, #4784]
	ldr	w9, [sp, #4780]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4776]
	add	w8, w8, w9
	str	w8, [sp, #4684]
	b	LBB0_1393
LBB0_1351:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4656]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #4652]
	add	w8, w8, w9
	str	w8, [sp, #4648]
	ldr	w8, [sp, #4668]
	str	w8, [sp, #4660]
	b	LBB0_1355
LBB0_1352:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4656]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #4656]
	ldr	w8, [sp, #4656]
	ldr	w9, [sp, #4652]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #4648]
	ldr	w8, [sp, #4660]
	sub	w8, w8, #1
	str	w8, [sp, #4660]
	ldr	w8, [sp, #4648]
	tbz	w8, #31, LBB0_1354
; %bb.1353:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4656]
	ldr	w9, [sp, #4652]
	add	w8, w8, w9
	str	w8, [sp, #4648]
	ldr	w8, [sp, #4660]
	add	w8, w8, #1
	str	w8, [sp, #4660]
LBB0_1354:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1355
LBB0_1355:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4672]
	ldr	w9, [sp, #4660]
	ldr	w10, [sp, #4648]
	str	w8, [sp, #4716]
	str	w9, [sp, #4712]
	str	w10, [sp, #4708]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #4704]
	ldr	w8, [sp, #4704]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #4700]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #4696]
	ldr	w8, [sp, #4700]
	cbnz	w8, LBB0_1367
; %bb.1356:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4704]
	cmp	w8, #1
	b.ne	LBB0_1358
; %bb.1357:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #4696]
	b	LBB0_1366
LBB0_1358:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #4696]
	ldr	w8, [sp, #4716]
	cbz	w8, LBB0_1362
; %bb.1359:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4704]
	cmp	w8, #3
	b.ne	LBB0_1361
; %bb.1360:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #4696]
LBB0_1361:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1365
LBB0_1362:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4704]
	cmp	w8, #2
	b.ne	LBB0_1364
; %bb.1363:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #4696]
LBB0_1364:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1365
LBB0_1365:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1366
LBB0_1366:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1367
LBB0_1367:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4708]
	and	w8, w8, #0x7f
	str	w8, [sp, #4692]
	ldr	w8, [sp, #4712]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_1387
; %bb.1368:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4712]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_1371
; %bb.1369:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4712]
	cmp	w8, #253
	b.ne	LBB0_1372
; %bb.1370:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4708]
	ldr	w9, [sp, #4696]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_1372
LBB0_1371:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #4772]
	ldr	w8, [sp, #4772]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #4716]
	str	w8, [sp, #4768]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #4764]
	str	wzr, [sp, #4760]
	ldr	w8, [sp, #4768]
	ldr	w9, [sp, #4764]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4760]
	add	w8, w8, w9
	ldr	w9, [sp, #4696]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #4720]
	b	LBB0_1392
LBB0_1372:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4712]
	tbz	w8, #31, LBB0_1386
; %bb.1373:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_1376
; %bb.1374:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #4712]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_1376
; %bb.1375:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4708]
	ldr	w9, [sp, #4696]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_1376:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4688]
	ldr	w8, [sp, #4708]
	ldr	w9, [sp, #4712]
	neg	w9, w9
	str	w8, [sp, #4756]
	str	w9, [sp, #4752]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #612
	str	x8, [x19, #4544]
	ldr	w8, [sp, #4752]
	cbnz	w8, LBB0_1378
; %bb.1377:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4756]
	str	w8, [sp, #4740]
	b	LBB0_1382
LBB0_1378:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4752]
	cmp	w8, #32
	b.ge	LBB0_1380
; %bb.1379:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4756]
	ldr	w9, [sp, #4752]
	lsr	w8, w8, w9
	ldr	w9, [sp, #4756]
	ldr	w10, [sp, #4752]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #4740]
	b	LBB0_1381
LBB0_1380:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4756]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #4740]
LBB0_1381:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1382
LBB0_1382:                              ; %shift32RightJamming.exit143
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4740]
	ldr	x9, [x19, #4544]
	str	w8, [x9]
	str	wzr, [sp, #4712]
	ldr	w8, [sp, #4708]
	and	w8, w8, #0x7f
	str	w8, [sp, #4692]
	ldr	w8, [sp, #4688]
	cbz	w8, LBB0_1385
; %bb.1383:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4692]
	cbz	w8, LBB0_1385
; %bb.1384:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #4736]
	ldr	w8, [sp, #4736]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1385:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1386
LBB0_1386:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1387
LBB0_1387:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4692]
	cbz	w8, LBB0_1389
; %bb.1388:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1389:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4708]
	ldr	w9, [sp, #4696]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #4708]
	ldr	w8, [sp, #4692]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #4700]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #4708]
	and	w8, w9, w8
	str	w8, [sp, #4708]
	ldr	w8, [sp, #4708]
	cbnz	w8, LBB0_1391
; %bb.1390:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #4712]
LBB0_1391:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4716]
	ldr	w9, [sp, #4712]
	ldr	w10, [sp, #4708]
	str	w8, [sp, #4732]
	str	w9, [sp, #4728]
	str	w10, [sp, #4724]
	ldr	w8, [sp, #4732]
	ldr	w9, [sp, #4728]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4724]
	add	w8, w8, w9
	str	w8, [sp, #4720]
LBB0_1392:                              ; %roundAndPackFloat32.exit142
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4720]
	str	w8, [sp, #4684]
LBB0_1393:                              ; %addFloat32Sigs.exit141
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4684]
	str	w8, [sp, #4248]
	b	LBB0_1558
LBB0_1394:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4244]
	ldr	w9, [sp, #4240]
	ldr	w10, [sp, #4236]
	str	w8, [sp, #4288]
	str	w9, [sp, #4284]
	str	w10, [sp, #4280]
	ldr	w8, [sp, #4288]
	str	w8, [sp, #4640]
	ldr	w8, [sp, #4640]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #4264]
	ldr	w8, [sp, #4288]
	str	w8, [sp, #4636]
	ldr	w8, [sp, #4636]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #4276]
	ldr	w8, [sp, #4284]
	str	w8, [sp, #4632]
	ldr	w8, [sp, #4632]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #4260]
	ldr	w8, [sp, #4284]
	str	w8, [sp, #4628]
	ldr	w8, [sp, #4628]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #4272]
	ldr	w8, [sp, #4276]
	ldr	w9, [sp, #4272]
	sub	w8, w8, w9
	str	w8, [sp, #4252]
	ldr	w8, [sp, #4264]
	lsl	w8, w8, #7
	str	w8, [sp, #4264]
	ldr	w8, [sp, #4260]
	lsl	w8, w8, #7
	str	w8, [sp, #4260]
	ldr	w8, [sp, #4252]
	cmp	wzr, w8
	b.ge	LBB0_1396
; %bb.1395:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4276]
	cmp	w8, #255
	b.eq	LBB0_1475
	b	LBB0_1504
LBB0_1396:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4252]
	tbz	w8, #31, LBB0_1398
; %bb.1397:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4272]
	cmp	w8, #255
	b.eq	LBB0_1435
	b	LBB0_1464
LBB0_1398:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4276]
	cmp	w8, #255
	b.ne	LBB0_1428
; %bb.1399:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4264]
	ldr	w9, [sp, #4260]
	orr	w8, w8, w9
	cbz	w8, LBB0_1427
; %bb.1400:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4288]
	ldr	w9, [sp, #4284]
	str	w8, [sp, #4600]
	str	w9, [sp, #4596]
	ldr	w8, [sp, #4600]
	str	w8, [sp, #4624]
	ldr	w8, [sp, #4624]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4592]
	ldr	w8, [sp, #4600]
	str	w8, [sp, #4620]
	ldr	w8, [sp, #4620]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1402
; %bb.1401:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4620]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1402:                              ; %float32_is_signaling_nan.exit140
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4588]
	ldr	w8, [sp, #4596]
	str	w8, [sp, #4616]
	ldr	w8, [sp, #4616]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4584]
	ldr	w8, [sp, #4596]
	str	w8, [sp, #4612]
	ldr	w8, [sp, #4612]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1404
; %bb.1403:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4612]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1404:                              ; %float32_is_signaling_nan.exit139
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4580]
	ldr	w8, [sp, #4600]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4600]
	ldr	w8, [sp, #4596]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4596]
	ldr	w8, [sp, #4588]
	ldr	w9, [sp, #4580]
	orr	w8, w8, w9
	cbz	w8, LBB0_1406
; %bb.1405:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4608]
	ldr	w8, [sp, #4608]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1406:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4588]
	cbz	w8, LBB0_1413
; %bb.1407:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4580]
	cbz	w8, LBB0_1409
; %bb.1408:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1417
LBB0_1409:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4584]
	cbz	w8, LBB0_1411
; %bb.1410:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4596]
	b	LBB0_1412
LBB0_1411:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4600]
LBB0_1412:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4604]
	b	LBB0_1426
LBB0_1413:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4592]
	cbz	w8, LBB0_1425
; %bb.1414:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4580]
	ldr	w9, [sp, #4584]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1416
; %bb.1415:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4600]
	str	w8, [sp, #4604]
	b	LBB0_1426
LBB0_1416:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1417
LBB0_1417:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4600]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4596]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1419
; %bb.1418:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4596]
	str	w8, [sp, #4604]
	b	LBB0_1426
LBB0_1419:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4596]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4600]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1421
; %bb.1420:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4600]
	str	w8, [sp, #4604]
	b	LBB0_1426
LBB0_1421:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4600]
	ldr	w9, [sp, #4596]
	cmp	w8, w9
	b.hs	LBB0_1423
; %bb.1422:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4600]
	b	LBB0_1424
LBB0_1423:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4596]
LBB0_1424:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4604]
	b	LBB0_1426
LBB0_1425:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4596]
	str	w8, [sp, #4604]
LBB0_1426:                              ; %propagateFloat32NaN.exit138
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4604]
	str	w8, [sp, #4292]
	b	LBB0_1557
LBB0_1427:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4576]
	ldr	w8, [sp, #4576]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #4292]
	b	LBB0_1557
LBB0_1428:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4276]
	cbnz	w8, LBB0_1430
; %bb.1429:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #4276]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #4272]
LBB0_1430:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4260]
	ldr	w9, [sp, #4264]
	cmp	w8, w9
	b.hs	LBB0_1432
; %bb.1431:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1514
LBB0_1432:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4264]
	ldr	w9, [sp, #4260]
	cmp	w8, w9
	b.hs	LBB0_1434
; %bb.1433:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1474
LBB0_1434:                              ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #4572]
	str	wzr, [sp, #4568]
	str	wzr, [sp, #4564]
	ldr	w8, [sp, #4572]
	ldr	w9, [sp, #4568]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4564]
	add	w8, w8, w9
	str	w8, [sp, #4292]
	b	LBB0_1557
LBB0_1435:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4260]
	cbz	w8, LBB0_1463
; %bb.1436:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4288]
	ldr	w9, [sp, #4284]
	str	w8, [sp, #4536]
	str	w9, [sp, #4532]
	ldr	w8, [sp, #4536]
	str	w8, [sp, #4560]
	ldr	w8, [sp, #4560]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4528]
	ldr	w8, [sp, #4536]
	str	w8, [sp, #4556]
	ldr	w8, [sp, #4556]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1438
; %bb.1437:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4556]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1438:                              ; %float32_is_signaling_nan.exit137
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4524]
	ldr	w8, [sp, #4532]
	str	w8, [sp, #4552]
	ldr	w8, [sp, #4552]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4520]
	ldr	w8, [sp, #4532]
	str	w8, [sp, #4548]
	ldr	w8, [sp, #4548]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1440
; %bb.1439:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4548]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1440:                              ; %float32_is_signaling_nan.exit136
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4516]
	ldr	w8, [sp, #4536]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4536]
	ldr	w8, [sp, #4532]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4532]
	ldr	w8, [sp, #4524]
	ldr	w9, [sp, #4516]
	orr	w8, w8, w9
	cbz	w8, LBB0_1442
; %bb.1441:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4544]
	ldr	w8, [sp, #4544]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1442:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4524]
	cbz	w8, LBB0_1449
; %bb.1443:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4516]
	cbz	w8, LBB0_1445
; %bb.1444:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1453
LBB0_1445:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4520]
	cbz	w8, LBB0_1447
; %bb.1446:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4532]
	b	LBB0_1448
LBB0_1447:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4536]
LBB0_1448:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4540]
	b	LBB0_1462
LBB0_1449:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4528]
	cbz	w8, LBB0_1461
; %bb.1450:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4516]
	ldr	w9, [sp, #4520]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1452
; %bb.1451:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4536]
	str	w8, [sp, #4540]
	b	LBB0_1462
LBB0_1452:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1453
LBB0_1453:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4536]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4532]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1455
; %bb.1454:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4532]
	str	w8, [sp, #4540]
	b	LBB0_1462
LBB0_1455:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4532]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4536]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1457
; %bb.1456:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4536]
	str	w8, [sp, #4540]
	b	LBB0_1462
LBB0_1457:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4536]
	ldr	w9, [sp, #4532]
	cmp	w8, w9
	b.hs	LBB0_1459
; %bb.1458:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4536]
	b	LBB0_1460
LBB0_1459:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4532]
LBB0_1460:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4540]
	b	LBB0_1462
LBB0_1461:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4532]
	str	w8, [sp, #4540]
LBB0_1462:                              ; %propagateFloat32NaN.exit135
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4540]
	str	w8, [sp, #4292]
	b	LBB0_1557
LBB0_1463:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4280]
	eor	w8, w8, #0x1
	str	w8, [sp, #4512]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #4508]
	str	wzr, [sp, #4504]
	ldr	w8, [sp, #4512]
	ldr	w9, [sp, #4508]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4504]
	add	w8, w8, w9
	str	w8, [sp, #4292]
	b	LBB0_1557
LBB0_1464:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4276]
	cbnz	w8, LBB0_1466
; %bb.1465:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4252]
	add	w8, w8, #1
	str	w8, [sp, #4252]
	b	LBB0_1467
LBB0_1466:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4264]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #4264]
LBB0_1467:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4264]
	ldr	w9, [sp, #4252]
	neg	w9, w9
	str	w8, [sp, #4500]
	str	w9, [sp, #4496]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #168
	str	x8, [x19, #4288]
	ldr	w8, [sp, #4496]
	cbnz	w8, LBB0_1469
; %bb.1468:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4500]
	str	w8, [sp, #4484]
	b	LBB0_1473
LBB0_1469:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4496]
	cmp	w8, #32
	b.ge	LBB0_1471
; %bb.1470:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4500]
	ldr	w9, [sp, #4496]
	lsr	w8, w8, w9
	ldr	w9, [sp, #4500]
	ldr	w10, [sp, #4496]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #4484]
	b	LBB0_1472
LBB0_1471:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4500]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #4484]
LBB0_1472:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1473
LBB0_1473:                              ; %shift32RightJamming.exit134
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4484]
	ldr	x9, [x19, #4288]
	str	w8, [x9]
	ldr	w8, [sp, #4260]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #4260]
LBB0_1474:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4260]
	ldr	w9, [sp, #4264]
	sub	w8, w8, w9
	str	w8, [sp, #4256]
	ldr	w8, [sp, #4272]
	str	w8, [sp, #4268]
	ldr	w8, [sp, #4280]
	eor	w8, w8, #0x1
	str	w8, [sp, #4280]
	b	LBB0_1515
LBB0_1475:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4264]
	cbz	w8, LBB0_1503
; %bb.1476:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4288]
	ldr	w9, [sp, #4284]
	str	w8, [sp, #4456]
	str	w9, [sp, #4452]
	ldr	w8, [sp, #4456]
	str	w8, [sp, #4480]
	ldr	w8, [sp, #4480]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4448]
	ldr	w8, [sp, #4456]
	str	w8, [sp, #4476]
	ldr	w8, [sp, #4476]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1478
; %bb.1477:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4476]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1478:                              ; %float32_is_signaling_nan.exit133
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4444]
	ldr	w8, [sp, #4452]
	str	w8, [sp, #4472]
	ldr	w8, [sp, #4472]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4440]
	ldr	w8, [sp, #4452]
	str	w8, [sp, #4468]
	ldr	w8, [sp, #4468]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1480
; %bb.1479:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4468]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1480:                              ; %float32_is_signaling_nan.exit132
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4436]
	ldr	w8, [sp, #4456]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4456]
	ldr	w8, [sp, #4452]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4452]
	ldr	w8, [sp, #4444]
	ldr	w9, [sp, #4436]
	orr	w8, w8, w9
	cbz	w8, LBB0_1482
; %bb.1481:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4464]
	ldr	w8, [sp, #4464]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1482:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4444]
	cbz	w8, LBB0_1489
; %bb.1483:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4436]
	cbz	w8, LBB0_1485
; %bb.1484:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1493
LBB0_1485:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4440]
	cbz	w8, LBB0_1487
; %bb.1486:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4452]
	b	LBB0_1488
LBB0_1487:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4456]
LBB0_1488:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4460]
	b	LBB0_1502
LBB0_1489:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4448]
	cbz	w8, LBB0_1501
; %bb.1490:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4436]
	ldr	w9, [sp, #4440]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1492
; %bb.1491:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4456]
	str	w8, [sp, #4460]
	b	LBB0_1502
LBB0_1492:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1493
LBB0_1493:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4456]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4452]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1495
; %bb.1494:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4452]
	str	w8, [sp, #4460]
	b	LBB0_1502
LBB0_1495:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4452]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4456]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1497
; %bb.1496:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4456]
	str	w8, [sp, #4460]
	b	LBB0_1502
LBB0_1497:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4456]
	ldr	w9, [sp, #4452]
	cmp	w8, w9
	b.hs	LBB0_1499
; %bb.1498:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4456]
	b	LBB0_1500
LBB0_1499:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4452]
LBB0_1500:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4460]
	b	LBB0_1502
LBB0_1501:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4452]
	str	w8, [sp, #4460]
LBB0_1502:                              ; %propagateFloat32NaN.exit131
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4460]
	str	w8, [sp, #4292]
	b	LBB0_1557
LBB0_1503:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4288]
	str	w8, [sp, #4292]
	b	LBB0_1557
LBB0_1504:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4272]
	cbnz	w8, LBB0_1506
; %bb.1505:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4252]
	sub	w8, w8, #1
	str	w8, [sp, #4252]
	b	LBB0_1507
LBB0_1506:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4260]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #4260]
LBB0_1507:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4260]
	ldr	w9, [sp, #4252]
	str	w8, [sp, #4432]
	str	w9, [sp, #4428]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #164
	str	x8, [x19, #4216]
	ldr	w8, [sp, #4428]
	cbnz	w8, LBB0_1509
; %bb.1508:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4432]
	str	w8, [sp, #4412]
	b	LBB0_1513
LBB0_1509:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4428]
	cmp	w8, #32
	b.ge	LBB0_1511
; %bb.1510:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4432]
	ldr	w9, [sp, #4428]
	lsr	w8, w8, w9
	ldr	w9, [sp, #4432]
	ldr	w10, [sp, #4428]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #4412]
	b	LBB0_1512
LBB0_1511:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4432]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #4412]
LBB0_1512:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1513
LBB0_1513:                              ; %shift32RightJamming.exit130
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4412]
	ldr	x9, [x19, #4216]
	str	w8, [x9]
	ldr	w8, [sp, #4264]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #4264]
LBB0_1514:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4264]
	ldr	w9, [sp, #4260]
	sub	w8, w8, w9
	str	w8, [sp, #4256]
	ldr	w8, [sp, #4276]
	str	w8, [sp, #4268]
LBB0_1515:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4268]
	sub	w8, w8, #1
	str	w8, [sp, #4268]
	ldr	w8, [sp, #4280]
	ldr	w9, [sp, #4268]
	ldr	w10, [sp, #4256]
	str	w8, [sp, #4308]
	str	w9, [sp, #4304]
	str	w10, [sp, #4300]
	ldr	w8, [sp, #4300]
	str	w8, [sp, #4408]
	str	wzr, [sp, #4404]
	ldr	w8, [sp, #4408]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_1517
; %bb.1516:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4404]
	add	w8, w8, #16
	str	w8, [sp, #4404]
	ldr	w8, [sp, #4408]
	lsl	w8, w8, #16
	str	w8, [sp, #4408]
LBB0_1517:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4408]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_1519
; %bb.1518:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4404]
	add	w8, w8, #8
	str	w8, [sp, #4404]
	ldr	w8, [sp, #4408]
	lsl	w8, w8, #8
	str	w8, [sp, #4408]
LBB0_1519:                              ; %countLeadingZeros32.exit129
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4408]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #4404]
	add	w8, w9, w8
	str	w8, [sp, #4404]
	ldr	w8, [sp, #4404]
	sub	w8, w8, #1
	str	w8, [sp, #4296]
	ldr	w8, [sp, #4308]
	ldr	w9, [sp, #4304]
	ldr	w10, [sp, #4296]
	sub	w9, w9, w10
	ldr	w10, [sp, #4300]
	ldr	w11, [sp, #4296]
	lsl	w10, w10, w11
	str	w8, [sp, #4340]
	str	w9, [sp, #4336]
	str	w10, [sp, #4332]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #4328]
	ldr	w8, [sp, #4328]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #4324]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #4320]
	ldr	w8, [sp, #4324]
	cbnz	w8, LBB0_1531
; %bb.1520:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4328]
	cmp	w8, #1
	b.ne	LBB0_1522
; %bb.1521:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #4320]
	b	LBB0_1530
LBB0_1522:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #4320]
	ldr	w8, [sp, #4340]
	cbz	w8, LBB0_1526
; %bb.1523:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4328]
	cmp	w8, #3
	b.ne	LBB0_1525
; %bb.1524:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #4320]
LBB0_1525:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1529
LBB0_1526:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4328]
	cmp	w8, #2
	b.ne	LBB0_1528
; %bb.1527:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #4320]
LBB0_1528:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1529
LBB0_1529:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1530
LBB0_1530:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1531
LBB0_1531:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4332]
	and	w8, w8, #0x7f
	str	w8, [sp, #4316]
	ldr	w8, [sp, #4336]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_1551
; %bb.1532:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4336]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_1535
; %bb.1533:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4336]
	cmp	w8, #253
	b.ne	LBB0_1536
; %bb.1534:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4332]
	ldr	w9, [sp, #4320]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_1536
LBB0_1535:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #4400]
	ldr	w8, [sp, #4400]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #4340]
	str	w8, [sp, #4396]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #4392]
	str	wzr, [sp, #4388]
	ldr	w8, [sp, #4396]
	ldr	w9, [sp, #4392]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4388]
	add	w8, w8, w9
	ldr	w9, [sp, #4320]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #4344]
	b	LBB0_1556
LBB0_1536:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4336]
	tbz	w8, #31, LBB0_1550
; %bb.1537:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_1540
; %bb.1538:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #4336]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_1540
; %bb.1539:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4332]
	ldr	w9, [sp, #4320]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_1540:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4312]
	ldr	w8, [sp, #4332]
	ldr	w9, [sp, #4336]
	neg	w9, w9
	str	w8, [sp, #4384]
	str	w9, [sp, #4380]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #236
	str	x8, [x19, #4168]
	ldr	w8, [sp, #4380]
	cbnz	w8, LBB0_1542
; %bb.1541:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4384]
	str	w8, [sp, #4364]
	b	LBB0_1546
LBB0_1542:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4380]
	cmp	w8, #32
	b.ge	LBB0_1544
; %bb.1543:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4384]
	ldr	w9, [sp, #4380]
	lsr	w8, w8, w9
	ldr	w9, [sp, #4384]
	ldr	w10, [sp, #4380]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #4364]
	b	LBB0_1545
LBB0_1544:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4384]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #4364]
LBB0_1545:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1546
LBB0_1546:                              ; %shift32RightJamming.exit128
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4364]
	ldr	x9, [x19, #4168]
	str	w8, [x9]
	str	wzr, [sp, #4336]
	ldr	w8, [sp, #4332]
	and	w8, w8, #0x7f
	str	w8, [sp, #4316]
	ldr	w8, [sp, #4312]
	cbz	w8, LBB0_1549
; %bb.1547:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4316]
	cbz	w8, LBB0_1549
; %bb.1548:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #4360]
	ldr	w8, [sp, #4360]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1549:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1550
LBB0_1550:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1551
LBB0_1551:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4316]
	cbz	w8, LBB0_1553
; %bb.1552:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1553:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4332]
	ldr	w9, [sp, #4320]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #4332]
	ldr	w8, [sp, #4316]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #4324]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #4332]
	and	w8, w9, w8
	str	w8, [sp, #4332]
	ldr	w8, [sp, #4332]
	cbnz	w8, LBB0_1555
; %bb.1554:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #4336]
LBB0_1555:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4340]
	ldr	w9, [sp, #4336]
	ldr	w10, [sp, #4332]
	str	w8, [sp, #4356]
	str	w9, [sp, #4352]
	str	w10, [sp, #4348]
	ldr	w8, [sp, #4356]
	ldr	w9, [sp, #4352]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4348]
	add	w8, w8, w9
	str	w8, [sp, #4344]
LBB0_1556:                              ; %roundAndPackFloat32.exit127
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4344]
	str	w8, [sp, #4292]
LBB0_1557:                              ; %subFloat32Sigs.exit126
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4292]
	str	w8, [sp, #4248]
LBB0_1558:                              ; %float32_add.exit125
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4248]
	fmov	s0, w8
	ldr	s1, [sp, #4]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #4196]
	str	w9, [sp, #4192]
	ldr	w8, [sp, #4196]
	str	w8, [sp, #4228]
	ldr	w8, [sp, #4228]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	cmp	w8, #255
	b.ne	LBB0_1560
; %bb.1559:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4196]
	str	w8, [sp, #4224]
	ldr	w8, [sp, #4224]
	and	w8, w8, #0x7fffff
	cbnz	w8, LBB0_1562
LBB0_1560:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4192]
	str	w8, [sp, #4220]
	ldr	w8, [sp, #4220]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	cmp	w8, #255
	b.ne	LBB0_1563
; %bb.1561:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4192]
	str	w8, [sp, #4216]
	ldr	w8, [sp, #4216]
	and	w8, w8, #0x7fffff
	cbz	w8, LBB0_1563
LBB0_1562:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4212]
	ldr	w8, [sp, #4212]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	str	wzr, [sp, #4200]
	b	LBB0_1570
LBB0_1563:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4196]
	str	w8, [sp, #4208]
	ldr	w8, [sp, #4208]
	lsr	w8, w8, #31
	str	w8, [sp, #4188]
	ldr	w8, [sp, #4192]
	str	w8, [sp, #4204]
	ldr	w8, [sp, #4204]
	lsr	w8, w8, #31
	str	w8, [sp, #4184]
	ldr	w8, [sp, #4188]
	ldr	w9, [sp, #4184]
	cmp	w8, w9
	b.eq	LBB0_1567
; %bb.1564:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #4188]
	mov	w8, #0                          ; =0x0
	cbz	w9, LBB0_1566
; %bb.1565:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4196]
	ldr	w9, [sp, #4192]
	orr	w8, w8, w9
	lsl	w8, w8, #1
	cmp	w8, #0
	cset	w8, ne
LBB0_1566:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4200]
	b	LBB0_1570
LBB0_1567:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4196]
	ldr	w9, [sp, #4192]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.eq	LBB0_1569
; %bb.1568:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4188]
	ldr	w9, [sp, #4196]
	ldr	w10, [sp, #4192]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	eor	w8, w8, w9
	cmp	w8, #0
	cset	w8, ne
LBB0_1569:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4200]
LBB0_1570:                              ; %float32_lt.exit
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4200]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	strb	w8, [sp, #91]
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
LBB0_1571:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldrb	w8, [sp, #91]
	and	w8, w8, #0x1
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
	mov	w14, #10                        ; =0xa
	mov	w15, #8                         ; =0x8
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
	tbnz	w8, #0, LBB0_1572
	b	LBB0_3028
Ltmp7:                                  ; Block address taken
LBB0_1572:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	s0, [sp, #32]
	fmov	w8, s0
	mov	w9, #1073741824                 ; =0x40000000
	str	w9, [sp, #3792]
	str	w8, [sp, #3788]
	ldr	w8, [sp, #3792]
	str	w8, [sp, #4180]
	ldr	w8, [sp, #4180]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #3760]
	ldr	w8, [sp, #3792]
	str	w8, [sp, #4176]
	ldr	w8, [sp, #4176]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #3772]
	ldr	w8, [sp, #3792]
	str	w8, [sp, #4172]
	ldr	w8, [sp, #4172]
	lsr	w8, w8, #31
	str	w8, [sp, #3784]
	ldr	w8, [sp, #3788]
	str	w8, [sp, #4168]
	ldr	w8, [sp, #4168]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #3756]
	ldr	w8, [sp, #3788]
	str	w8, [sp, #4164]
	ldr	w8, [sp, #4164]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #3768]
	ldr	w8, [sp, #3788]
	str	w8, [sp, #4160]
	ldr	w8, [sp, #4160]
	lsr	w8, w8, #31
	str	w8, [sp, #3780]
	ldr	w8, [sp, #3784]
	ldr	w9, [sp, #3780]
	eor	w8, w8, w9
	str	w8, [sp, #3776]
	ldr	w8, [sp, #3772]
	cmp	w8, #255
	b.ne	LBB0_1606
; %bb.1573:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3760]
	cbnz	w8, LBB0_1576
; %bb.1574:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3768]
	cmp	w8, #255
	b.ne	LBB0_1603
; %bb.1575:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3756]
	cbz	w8, LBB0_1603
LBB0_1576:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3792]
	ldr	w9, [sp, #3788]
	str	w8, [sp, #4132]
	str	w9, [sp, #4128]
	ldr	w8, [sp, #4132]
	str	w8, [sp, #4156]
	ldr	w8, [sp, #4156]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4124]
	ldr	w8, [sp, #4132]
	str	w8, [sp, #4152]
	ldr	w8, [sp, #4152]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1578
; %bb.1577:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4152]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1578:                              ; %float32_is_signaling_nan.exit124
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4120]
	ldr	w8, [sp, #4128]
	str	w8, [sp, #4148]
	ldr	w8, [sp, #4148]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4116]
	ldr	w8, [sp, #4128]
	str	w8, [sp, #4144]
	ldr	w8, [sp, #4144]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1580
; %bb.1579:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4144]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1580:                              ; %float32_is_signaling_nan.exit123
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4112]
	ldr	w8, [sp, #4132]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4132]
	ldr	w8, [sp, #4128]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4128]
	ldr	w8, [sp, #4120]
	ldr	w9, [sp, #4112]
	orr	w8, w8, w9
	cbz	w8, LBB0_1582
; %bb.1581:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4140]
	ldr	w8, [sp, #4140]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1582:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4120]
	cbz	w8, LBB0_1589
; %bb.1583:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4112]
	cbz	w8, LBB0_1585
; %bb.1584:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1593
LBB0_1585:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4116]
	cbz	w8, LBB0_1587
; %bb.1586:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4128]
	b	LBB0_1588
LBB0_1587:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4132]
LBB0_1588:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4136]
	b	LBB0_1602
LBB0_1589:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4124]
	cbz	w8, LBB0_1601
; %bb.1590:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4112]
	ldr	w9, [sp, #4116]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1592
; %bb.1591:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4132]
	str	w8, [sp, #4136]
	b	LBB0_1602
LBB0_1592:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1593
LBB0_1593:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4132]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4128]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1595
; %bb.1594:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4128]
	str	w8, [sp, #4136]
	b	LBB0_1602
LBB0_1595:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4128]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4132]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1597
; %bb.1596:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4132]
	str	w8, [sp, #4136]
	b	LBB0_1602
LBB0_1597:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4132]
	ldr	w9, [sp, #4128]
	cmp	w8, w9
	b.hs	LBB0_1599
; %bb.1598:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4132]
	b	LBB0_1600
LBB0_1599:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4128]
LBB0_1600:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4136]
	b	LBB0_1602
LBB0_1601:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4128]
	str	w8, [sp, #4136]
LBB0_1602:                              ; %propagateFloat32NaN.exit122
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4136]
	str	w8, [sp, #3796]
	b	LBB0_1694
LBB0_1603:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3768]
	ldr	w9, [sp, #3756]
	orr	w8, w8, w9
	cbnz	w8, LBB0_1605
; %bb.1604:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4108]
	ldr	w8, [sp, #4108]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #3796]
	b	LBB0_1694
LBB0_1605:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3776]
	str	w8, [sp, #4104]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #4100]
	str	wzr, [sp, #4096]
	ldr	w8, [sp, #4104]
	ldr	w9, [sp, #4100]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4096]
	add	w8, w8, w9
	str	w8, [sp, #3796]
	b	LBB0_1694
LBB0_1606:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3768]
	cmp	w8, #255
	b.ne	LBB0_1638
; %bb.1607:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3756]
	cbz	w8, LBB0_1635
; %bb.1608:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3792]
	ldr	w9, [sp, #3788]
	str	w8, [sp, #4068]
	str	w9, [sp, #4064]
	ldr	w8, [sp, #4068]
	str	w8, [sp, #4092]
	ldr	w8, [sp, #4092]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4060]
	ldr	w8, [sp, #4068]
	str	w8, [sp, #4088]
	ldr	w8, [sp, #4088]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1610
; %bb.1609:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4088]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1610:                              ; %float32_is_signaling_nan.exit121
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4056]
	ldr	w8, [sp, #4064]
	str	w8, [sp, #4084]
	ldr	w8, [sp, #4084]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #4052]
	ldr	w8, [sp, #4064]
	str	w8, [sp, #4080]
	ldr	w8, [sp, #4080]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1612
; %bb.1611:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4080]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1612:                              ; %float32_is_signaling_nan.exit120
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #4048]
	ldr	w8, [sp, #4068]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4068]
	ldr	w8, [sp, #4064]
	orr	w8, w8, #0x400000
	str	w8, [sp, #4064]
	ldr	w8, [sp, #4056]
	ldr	w9, [sp, #4048]
	orr	w8, w8, w9
	cbz	w8, LBB0_1614
; %bb.1613:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4076]
	ldr	w8, [sp, #4076]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1614:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4056]
	cbz	w8, LBB0_1621
; %bb.1615:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4048]
	cbz	w8, LBB0_1617
; %bb.1616:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1625
LBB0_1617:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4052]
	cbz	w8, LBB0_1619
; %bb.1618:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4064]
	b	LBB0_1620
LBB0_1619:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4068]
LBB0_1620:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4072]
	b	LBB0_1634
LBB0_1621:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4060]
	cbz	w8, LBB0_1633
; %bb.1622:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4048]
	ldr	w9, [sp, #4052]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1624
; %bb.1623:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4068]
	str	w8, [sp, #4072]
	b	LBB0_1634
LBB0_1624:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1625
LBB0_1625:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4068]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4064]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1627
; %bb.1626:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4064]
	str	w8, [sp, #4072]
	b	LBB0_1634
LBB0_1627:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4064]
	lsl	w8, w8, #1
	ldr	w9, [sp, #4068]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1629
; %bb.1628:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4068]
	str	w8, [sp, #4072]
	b	LBB0_1634
LBB0_1629:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4068]
	ldr	w9, [sp, #4064]
	cmp	w8, w9
	b.hs	LBB0_1631
; %bb.1630:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4068]
	b	LBB0_1632
LBB0_1631:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4064]
LBB0_1632:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #4072]
	b	LBB0_1634
LBB0_1633:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4064]
	str	w8, [sp, #4072]
LBB0_1634:                              ; %propagateFloat32NaN.exit119
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4072]
	str	w8, [sp, #3796]
	b	LBB0_1694
LBB0_1635:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3772]
	ldr	w9, [sp, #3760]
	orr	w8, w8, w9
	cbnz	w8, LBB0_1637
; %bb.1636:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #4044]
	ldr	w8, [sp, #4044]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #3796]
	b	LBB0_1694
LBB0_1637:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3776]
	str	w8, [sp, #4040]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #4036]
	str	wzr, [sp, #4032]
	ldr	w8, [sp, #4040]
	ldr	w9, [sp, #4036]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4032]
	add	w8, w8, w9
	str	w8, [sp, #3796]
	b	LBB0_1694
LBB0_1638:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3772]
	cbnz	w8, LBB0_1646
; %bb.1639:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3760]
	cbnz	w8, LBB0_1641
; %bb.1640:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3776]
	str	w8, [sp, #4028]
	str	wzr, [sp, #4024]
	str	wzr, [sp, #4020]
	ldr	w8, [sp, #4028]
	ldr	w9, [sp, #4024]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4020]
	add	w8, w8, w9
	str	w8, [sp, #3796]
	b	LBB0_1694
LBB0_1641:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3760]
	str	w8, [sp, #4008]
	add	x8, sp, #3772
	str	x8, [x19, #3800]
	add	x8, sp, #3760
	str	x8, [x19, #3792]
	ldr	w8, [sp, #4008]
	str	w8, [sp, #4016]
	str	wzr, [sp, #4012]
	ldr	w8, [sp, #4016]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_1643
; %bb.1642:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4012]
	add	w8, w8, #16
	str	w8, [sp, #4012]
	ldr	w8, [sp, #4016]
	lsl	w8, w8, #16
	str	w8, [sp, #4016]
LBB0_1643:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4016]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_1645
; %bb.1644:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4012]
	add	w8, w8, #8
	str	w8, [sp, #4012]
	ldr	w8, [sp, #4016]
	lsl	w8, w8, #8
	str	w8, [sp, #4016]
LBB0_1645:                              ; %countLeadingZeros32.exit118
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #4016]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #4012]
	add	w8, w9, w8
	str	w8, [sp, #4012]
	ldr	w8, [sp, #4012]
	sub	w8, w8, #8
	str	w8, [sp, #3988]
	ldr	w8, [sp, #4008]
	ldr	w9, [sp, #3988]
	lsl	w8, w8, w9
	ldr	x9, [x19, #3792]
	str	w8, [x9]
	ldr	w8, [sp, #3988]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #3800]
	str	w8, [x9]
LBB0_1646:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3768]
	cbnz	w8, LBB0_1654
; %bb.1647:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3756]
	cbnz	w8, LBB0_1649
; %bb.1648:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3776]
	str	w8, [sp, #3984]
	str	wzr, [sp, #3980]
	str	wzr, [sp, #3976]
	ldr	w8, [sp, #3984]
	ldr	w9, [sp, #3980]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3976]
	add	w8, w8, w9
	str	w8, [sp, #3796]
	b	LBB0_1694
LBB0_1649:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3756]
	str	w8, [sp, #3964]
	add	x8, sp, #3768
	str	x8, [x19, #3752]
	add	x8, sp, #3756
	str	x8, [x19, #3744]
	ldr	w8, [sp, #3964]
	str	w8, [sp, #3972]
	str	wzr, [sp, #3968]
	ldr	w8, [sp, #3972]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_1651
; %bb.1650:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3968]
	add	w8, w8, #16
	str	w8, [sp, #3968]
	ldr	w8, [sp, #3972]
	lsl	w8, w8, #16
	str	w8, [sp, #3972]
LBB0_1651:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3972]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_1653
; %bb.1652:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3968]
	add	w8, w8, #8
	str	w8, [sp, #3968]
	ldr	w8, [sp, #3972]
	lsl	w8, w8, #8
	str	w8, [sp, #3972]
LBB0_1653:                              ; %countLeadingZeros32.exit117
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3972]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #3968]
	add	w8, w9, w8
	str	w8, [sp, #3968]
	ldr	w8, [sp, #3968]
	sub	w8, w8, #8
	str	w8, [sp, #3940]
	ldr	w8, [sp, #3964]
	ldr	w9, [sp, #3940]
	lsl	w8, w8, w9
	ldr	x9, [x19, #3744]
	str	w8, [x9]
	ldr	w8, [sp, #3940]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #3752]
	str	w8, [x9]
LBB0_1654:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3772]
	ldr	w9, [sp, #3768]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #3764]
	ldr	w8, [sp, #3760]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #3760]
	ldr	w8, [sp, #3756]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #3756]
	ldr	w8, [sp, #3760]
	ldr	w9, [sp, #3756]
	str	w8, [sp, #3936]
	str	w9, [sp, #3932]
	add	x8, sp, #3752
	str	x8, [x19, #3720]
	add	x8, sp, #3748
	str	x8, [x19, #3712]
	ldr	w8, [sp, #3936]
	strh	w8, [sp, #3908]
	ldr	w8, [sp, #3936]
	lsr	w8, w8, #16
	strh	w8, [sp, #3910]
	ldr	w8, [sp, #3932]
	strh	w8, [sp, #3904]
	ldr	w8, [sp, #3932]
	lsr	w8, w8, #16
	strh	w8, [sp, #3906]
	ldrh	w8, [sp, #3908]
	ldrh	w9, [sp, #3904]
	mul	w8, w8, w9
	str	w8, [sp, #3888]
	ldrh	w8, [sp, #3908]
	ldrh	w9, [sp, #3906]
	mul	w8, w8, w9
	str	w8, [sp, #3896]
	ldrh	w8, [sp, #3910]
	ldrh	w9, [sp, #3904]
	mul	w8, w8, w9
	str	w8, [sp, #3892]
	ldrh	w8, [sp, #3910]
	ldrh	w9, [sp, #3906]
	mul	w8, w8, w9
	str	w8, [sp, #3900]
	ldr	w8, [sp, #3892]
	ldr	w9, [sp, #3896]
	add	w8, w9, w8
	str	w8, [sp, #3896]
	ldr	w8, [sp, #3896]
	ldr	w9, [sp, #3892]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #3896]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #3900]
	add	w8, w9, w8
	str	w8, [sp, #3900]
	ldr	w8, [sp, #3896]
	lsl	w8, w8, #16
	str	w8, [sp, #3896]
	ldr	w8, [sp, #3896]
	ldr	w9, [sp, #3888]
	add	w8, w9, w8
	str	w8, [sp, #3888]
	ldr	w8, [sp, #3888]
	ldr	w9, [sp, #3896]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #3900]
	add	w8, w9, w8
	str	w8, [sp, #3900]
	ldr	w8, [sp, #3888]
	ldr	x9, [x19, #3712]
	str	w8, [x9]
	ldr	w8, [sp, #3900]
	ldr	x9, [x19, #3720]
	str	w8, [x9]
	ldr	w8, [sp, #3748]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #3752]
	orr	w8, w9, w8
	str	w8, [sp, #3752]
	ldr	w8, [sp, #3752]
	cmp	wzr, w8, lsl #1
	b.gt	LBB0_1656
; %bb.1655:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3752]
	lsl	w8, w8, #1
	str	w8, [sp, #3752]
	ldr	w8, [sp, #3764]
	sub	w8, w8, #1
	str	w8, [sp, #3764]
LBB0_1656:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3776]
	ldr	w9, [sp, #3764]
	ldr	w10, [sp, #3752]
	str	w8, [sp, #3828]
	str	w9, [sp, #3824]
	str	w10, [sp, #3820]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #3816]
	ldr	w8, [sp, #3816]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #3812]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #3808]
	ldr	w8, [sp, #3812]
	cbnz	w8, LBB0_1668
; %bb.1657:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3816]
	cmp	w8, #1
	b.ne	LBB0_1659
; %bb.1658:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #3808]
	b	LBB0_1667
LBB0_1659:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #3808]
	ldr	w8, [sp, #3828]
	cbz	w8, LBB0_1663
; %bb.1660:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3816]
	cmp	w8, #3
	b.ne	LBB0_1662
; %bb.1661:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #3808]
LBB0_1662:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1666
LBB0_1663:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3816]
	cmp	w8, #2
	b.ne	LBB0_1665
; %bb.1664:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #3808]
LBB0_1665:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1666
LBB0_1666:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1667
LBB0_1667:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1668
LBB0_1668:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3820]
	and	w8, w8, #0x7f
	str	w8, [sp, #3804]
	ldr	w8, [sp, #3824]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_1688
; %bb.1669:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3824]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_1672
; %bb.1670:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3824]
	cmp	w8, #253
	b.ne	LBB0_1673
; %bb.1671:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3820]
	ldr	w9, [sp, #3808]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_1673
LBB0_1672:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #3884]
	ldr	w8, [sp, #3884]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #3828]
	str	w8, [sp, #3880]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #3876]
	str	wzr, [sp, #3872]
	ldr	w8, [sp, #3880]
	ldr	w9, [sp, #3876]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3872]
	add	w8, w8, w9
	ldr	w9, [sp, #3808]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #3832]
	b	LBB0_1693
LBB0_1673:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3824]
	tbz	w8, #31, LBB0_1687
; %bb.1674:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_1677
; %bb.1675:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #3824]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_1677
; %bb.1676:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3820]
	ldr	w9, [sp, #3808]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_1677:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3800]
	ldr	w8, [sp, #3820]
	ldr	w9, [sp, #3824]
	neg	w9, w9
	str	w8, [sp, #3868]
	str	w9, [sp, #3864]
	add	x8, sp, #3820
	str	x8, [x19, #3656]
	ldr	w8, [sp, #3864]
	cbnz	w8, LBB0_1679
; %bb.1678:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3868]
	str	w8, [sp, #3852]
	b	LBB0_1683
LBB0_1679:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3864]
	cmp	w8, #32
	b.ge	LBB0_1681
; %bb.1680:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3868]
	ldr	w9, [sp, #3864]
	lsr	w8, w8, w9
	ldr	w9, [sp, #3868]
	ldr	w10, [sp, #3864]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #3852]
	b	LBB0_1682
LBB0_1681:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3868]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #3852]
LBB0_1682:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1683
LBB0_1683:                              ; %shift32RightJamming.exit116
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3852]
	ldr	x9, [x19, #3656]
	str	w8, [x9]
	str	wzr, [sp, #3824]
	ldr	w8, [sp, #3820]
	and	w8, w8, #0x7f
	str	w8, [sp, #3804]
	ldr	w8, [sp, #3800]
	cbz	w8, LBB0_1686
; %bb.1684:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3804]
	cbz	w8, LBB0_1686
; %bb.1685:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #3848]
	ldr	w8, [sp, #3848]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1686:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1687
LBB0_1687:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1688
LBB0_1688:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3804]
	cbz	w8, LBB0_1690
; %bb.1689:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1690:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3820]
	ldr	w9, [sp, #3808]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #3820]
	ldr	w8, [sp, #3804]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #3812]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #3820]
	and	w8, w9, w8
	str	w8, [sp, #3820]
	ldr	w8, [sp, #3820]
	cbnz	w8, LBB0_1692
; %bb.1691:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #3824]
LBB0_1692:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3828]
	ldr	w9, [sp, #3824]
	ldr	w10, [sp, #3820]
	str	w8, [sp, #3844]
	str	w9, [sp, #3840]
	str	w10, [sp, #3836]
	ldr	w8, [sp, #3844]
	ldr	w9, [sp, #3840]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3836]
	add	w8, w8, w9
	str	w8, [sp, #3832]
LBB0_1693:                              ; %roundAndPackFloat32.exit115
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3832]
	str	w8, [sp, #3796]
LBB0_1694:                              ; %float32_mul.exit114
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3796]
	fmov	s0, w8
	ldr	s1, [sp, #28]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #3352]
	str	w9, [sp, #3348]
	ldr	w8, [sp, #3352]
	str	w8, [sp, #3744]
	ldr	w8, [sp, #3744]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #3320]
	ldr	w8, [sp, #3352]
	str	w8, [sp, #3740]
	ldr	w8, [sp, #3740]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #3332]
	ldr	w8, [sp, #3352]
	str	w8, [sp, #3736]
	ldr	w8, [sp, #3736]
	lsr	w8, w8, #31
	str	w8, [sp, #3344]
	ldr	w8, [sp, #3348]
	str	w8, [sp, #3732]
	ldr	w8, [sp, #3732]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #3316]
	ldr	w8, [sp, #3348]
	str	w8, [sp, #3728]
	ldr	w8, [sp, #3728]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #3328]
	ldr	w8, [sp, #3348]
	str	w8, [sp, #3724]
	ldr	w8, [sp, #3724]
	lsr	w8, w8, #31
	str	w8, [sp, #3340]
	ldr	w8, [sp, #3344]
	ldr	w9, [sp, #3340]
	eor	w8, w8, w9
	str	w8, [sp, #3336]
	ldr	w8, [sp, #3332]
	cmp	w8, #255
	b.ne	LBB0_1728
; %bb.1695:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3320]
	cbnz	w8, LBB0_1698
; %bb.1696:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3328]
	cmp	w8, #255
	b.ne	LBB0_1725
; %bb.1697:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3316]
	cbz	w8, LBB0_1725
LBB0_1698:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3352]
	ldr	w9, [sp, #3348]
	str	w8, [sp, #3696]
	str	w9, [sp, #3692]
	ldr	w8, [sp, #3696]
	str	w8, [sp, #3720]
	ldr	w8, [sp, #3720]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3688]
	ldr	w8, [sp, #3696]
	str	w8, [sp, #3716]
	ldr	w8, [sp, #3716]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1700
; %bb.1699:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3716]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1700:                              ; %float32_is_signaling_nan.exit113
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3684]
	ldr	w8, [sp, #3692]
	str	w8, [sp, #3712]
	ldr	w8, [sp, #3712]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3680]
	ldr	w8, [sp, #3692]
	str	w8, [sp, #3708]
	ldr	w8, [sp, #3708]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1702
; %bb.1701:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3708]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1702:                              ; %float32_is_signaling_nan.exit112
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3676]
	ldr	w8, [sp, #3696]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3696]
	ldr	w8, [sp, #3692]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3692]
	ldr	w8, [sp, #3684]
	ldr	w9, [sp, #3676]
	orr	w8, w8, w9
	cbz	w8, LBB0_1704
; %bb.1703:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3704]
	ldr	w8, [sp, #3704]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1704:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3684]
	cbz	w8, LBB0_1711
; %bb.1705:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3676]
	cbz	w8, LBB0_1707
; %bb.1706:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1715
LBB0_1707:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3680]
	cbz	w8, LBB0_1709
; %bb.1708:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3692]
	b	LBB0_1710
LBB0_1709:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3696]
LBB0_1710:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #3700]
	b	LBB0_1724
LBB0_1711:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3688]
	cbz	w8, LBB0_1723
; %bb.1712:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3676]
	ldr	w9, [sp, #3680]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1714
; %bb.1713:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3696]
	str	w8, [sp, #3700]
	b	LBB0_1724
LBB0_1714:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1715
LBB0_1715:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3696]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3692]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1717
; %bb.1716:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3692]
	str	w8, [sp, #3700]
	b	LBB0_1724
LBB0_1717:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3692]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3696]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1719
; %bb.1718:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3696]
	str	w8, [sp, #3700]
	b	LBB0_1724
LBB0_1719:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3696]
	ldr	w9, [sp, #3692]
	cmp	w8, w9
	b.hs	LBB0_1721
; %bb.1720:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3696]
	b	LBB0_1722
LBB0_1721:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3692]
LBB0_1722:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #3700]
	b	LBB0_1724
LBB0_1723:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3692]
	str	w8, [sp, #3700]
LBB0_1724:                              ; %propagateFloat32NaN.exit111
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3700]
	str	w8, [sp, #3356]
	b	LBB0_1816
LBB0_1725:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3328]
	ldr	w9, [sp, #3316]
	orr	w8, w8, w9
	cbnz	w8, LBB0_1727
; %bb.1726:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3672]
	ldr	w8, [sp, #3672]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #3356]
	b	LBB0_1816
LBB0_1727:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3336]
	str	w8, [sp, #3668]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #3664]
	str	wzr, [sp, #3660]
	ldr	w8, [sp, #3668]
	ldr	w9, [sp, #3664]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3660]
	add	w8, w8, w9
	str	w8, [sp, #3356]
	b	LBB0_1816
LBB0_1728:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3328]
	cmp	w8, #255
	b.ne	LBB0_1760
; %bb.1729:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3316]
	cbz	w8, LBB0_1757
; %bb.1730:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3352]
	ldr	w9, [sp, #3348]
	str	w8, [sp, #3632]
	str	w9, [sp, #3628]
	ldr	w8, [sp, #3632]
	str	w8, [sp, #3656]
	ldr	w8, [sp, #3656]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3624]
	ldr	w8, [sp, #3632]
	str	w8, [sp, #3652]
	ldr	w8, [sp, #3652]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1732
; %bb.1731:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3652]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1732:                              ; %float32_is_signaling_nan.exit110
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3620]
	ldr	w8, [sp, #3628]
	str	w8, [sp, #3648]
	ldr	w8, [sp, #3648]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3616]
	ldr	w8, [sp, #3628]
	str	w8, [sp, #3644]
	ldr	w8, [sp, #3644]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1734
; %bb.1733:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3644]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1734:                              ; %float32_is_signaling_nan.exit109
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3612]
	ldr	w8, [sp, #3632]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3632]
	ldr	w8, [sp, #3628]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3628]
	ldr	w8, [sp, #3620]
	ldr	w9, [sp, #3612]
	orr	w8, w8, w9
	cbz	w8, LBB0_1736
; %bb.1735:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3640]
	ldr	w8, [sp, #3640]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1736:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3620]
	cbz	w8, LBB0_1743
; %bb.1737:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3612]
	cbz	w8, LBB0_1739
; %bb.1738:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1747
LBB0_1739:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3616]
	cbz	w8, LBB0_1741
; %bb.1740:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3628]
	b	LBB0_1742
LBB0_1741:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3632]
LBB0_1742:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #3636]
	b	LBB0_1756
LBB0_1743:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3624]
	cbz	w8, LBB0_1755
; %bb.1744:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3612]
	ldr	w9, [sp, #3616]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1746
; %bb.1745:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3632]
	str	w8, [sp, #3636]
	b	LBB0_1756
LBB0_1746:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1747
LBB0_1747:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3632]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3628]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1749
; %bb.1748:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3628]
	str	w8, [sp, #3636]
	b	LBB0_1756
LBB0_1749:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3628]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3632]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1751
; %bb.1750:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3632]
	str	w8, [sp, #3636]
	b	LBB0_1756
LBB0_1751:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3632]
	ldr	w9, [sp, #3628]
	cmp	w8, w9
	b.hs	LBB0_1753
; %bb.1752:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3632]
	b	LBB0_1754
LBB0_1753:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3628]
LBB0_1754:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #3636]
	b	LBB0_1756
LBB0_1755:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3628]
	str	w8, [sp, #3636]
LBB0_1756:                              ; %propagateFloat32NaN.exit108
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3636]
	str	w8, [sp, #3356]
	b	LBB0_1816
LBB0_1757:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3332]
	ldr	w9, [sp, #3320]
	orr	w8, w8, w9
	cbnz	w8, LBB0_1759
; %bb.1758:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3608]
	ldr	w8, [sp, #3608]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #3356]
	b	LBB0_1816
LBB0_1759:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3336]
	str	w8, [sp, #3604]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #3600]
	str	wzr, [sp, #3596]
	ldr	w8, [sp, #3604]
	ldr	w9, [sp, #3600]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3596]
	add	w8, w8, w9
	str	w8, [sp, #3356]
	b	LBB0_1816
LBB0_1760:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3332]
	cbnz	w8, LBB0_1768
; %bb.1761:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3320]
	cbnz	w8, LBB0_1763
; %bb.1762:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3336]
	str	w8, [sp, #3592]
	str	wzr, [sp, #3588]
	str	wzr, [sp, #3584]
	ldr	w8, [sp, #3592]
	ldr	w9, [sp, #3588]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3584]
	add	w8, w8, w9
	str	w8, [sp, #3356]
	b	LBB0_1816
LBB0_1763:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3320]
	str	w8, [sp, #3572]
	add	x8, sp, #3332
	str	x8, [x19, #3360]
	add	x8, sp, #3320
	str	x8, [x19, #3352]
	ldr	w8, [sp, #3572]
	str	w8, [sp, #3580]
	str	wzr, [sp, #3576]
	ldr	w8, [sp, #3580]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_1765
; %bb.1764:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3576]
	add	w8, w8, #16
	str	w8, [sp, #3576]
	ldr	w8, [sp, #3580]
	lsl	w8, w8, #16
	str	w8, [sp, #3580]
LBB0_1765:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3580]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_1767
; %bb.1766:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3576]
	add	w8, w8, #8
	str	w8, [sp, #3576]
	ldr	w8, [sp, #3580]
	lsl	w8, w8, #8
	str	w8, [sp, #3580]
LBB0_1767:                              ; %countLeadingZeros32.exit107
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3580]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #3576]
	add	w8, w9, w8
	str	w8, [sp, #3576]
	ldr	w8, [sp, #3576]
	sub	w8, w8, #8
	str	w8, [sp, #3548]
	ldr	w8, [sp, #3572]
	ldr	w9, [sp, #3548]
	lsl	w8, w8, w9
	ldr	x9, [x19, #3352]
	str	w8, [x9]
	ldr	w8, [sp, #3548]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #3360]
	str	w8, [x9]
LBB0_1768:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3328]
	cbnz	w8, LBB0_1776
; %bb.1769:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3316]
	cbnz	w8, LBB0_1771
; %bb.1770:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3336]
	str	w8, [sp, #3544]
	str	wzr, [sp, #3540]
	str	wzr, [sp, #3536]
	ldr	w8, [sp, #3544]
	ldr	w9, [sp, #3540]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3536]
	add	w8, w8, w9
	str	w8, [sp, #3356]
	b	LBB0_1816
LBB0_1771:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3316]
	str	w8, [sp, #3524]
	add	x8, sp, #3328
	str	x8, [x19, #3312]
	add	x8, sp, #3316
	str	x8, [x19, #3304]
	ldr	w8, [sp, #3524]
	str	w8, [sp, #3532]
	str	wzr, [sp, #3528]
	ldr	w8, [sp, #3532]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_1773
; %bb.1772:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3528]
	add	w8, w8, #16
	str	w8, [sp, #3528]
	ldr	w8, [sp, #3532]
	lsl	w8, w8, #16
	str	w8, [sp, #3532]
LBB0_1773:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3532]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_1775
; %bb.1774:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3528]
	add	w8, w8, #8
	str	w8, [sp, #3528]
	ldr	w8, [sp, #3532]
	lsl	w8, w8, #8
	str	w8, [sp, #3532]
LBB0_1775:                              ; %countLeadingZeros32.exit106
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3532]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #3528]
	add	w8, w9, w8
	str	w8, [sp, #3528]
	ldr	w8, [sp, #3528]
	sub	w8, w8, #8
	str	w8, [sp, #3500]
	ldr	w8, [sp, #3524]
	ldr	w9, [sp, #3500]
	lsl	w8, w8, w9
	ldr	x9, [x19, #3304]
	str	w8, [x9]
	ldr	w8, [sp, #3500]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #3312]
	str	w8, [x9]
LBB0_1776:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3332]
	ldr	w9, [sp, #3328]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #3324]
	ldr	w8, [sp, #3320]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #3320]
	ldr	w8, [sp, #3316]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #3316]
	ldr	w8, [sp, #3320]
	ldr	w9, [sp, #3316]
	str	w8, [sp, #3496]
	str	w9, [sp, #3492]
	add	x8, sp, #3312
	str	x8, [x19, #3280]
	add	x8, sp, #3308
	str	x8, [x19, #3272]
	ldr	w8, [sp, #3496]
	strh	w8, [sp, #3468]
	ldr	w8, [sp, #3496]
	lsr	w8, w8, #16
	strh	w8, [sp, #3470]
	ldr	w8, [sp, #3492]
	strh	w8, [sp, #3464]
	ldr	w8, [sp, #3492]
	lsr	w8, w8, #16
	strh	w8, [sp, #3466]
	ldrh	w8, [sp, #3468]
	ldrh	w9, [sp, #3464]
	mul	w8, w8, w9
	str	w8, [sp, #3448]
	ldrh	w8, [sp, #3468]
	ldrh	w9, [sp, #3466]
	mul	w8, w8, w9
	str	w8, [sp, #3456]
	ldrh	w8, [sp, #3470]
	ldrh	w9, [sp, #3464]
	mul	w8, w8, w9
	str	w8, [sp, #3452]
	ldrh	w8, [sp, #3470]
	ldrh	w9, [sp, #3466]
	mul	w8, w8, w9
	str	w8, [sp, #3460]
	ldr	w8, [sp, #3452]
	ldr	w9, [sp, #3456]
	add	w8, w9, w8
	str	w8, [sp, #3456]
	ldr	w8, [sp, #3456]
	ldr	w9, [sp, #3452]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #3456]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #3460]
	add	w8, w9, w8
	str	w8, [sp, #3460]
	ldr	w8, [sp, #3456]
	lsl	w8, w8, #16
	str	w8, [sp, #3456]
	ldr	w8, [sp, #3456]
	ldr	w9, [sp, #3448]
	add	w8, w9, w8
	str	w8, [sp, #3448]
	ldr	w8, [sp, #3448]
	ldr	w9, [sp, #3456]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #3460]
	add	w8, w9, w8
	str	w8, [sp, #3460]
	ldr	w8, [sp, #3448]
	ldr	x9, [x19, #3272]
	str	w8, [x9]
	ldr	w8, [sp, #3460]
	ldr	x9, [x19, #3280]
	str	w8, [x9]
	ldr	w8, [sp, #3308]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #3312]
	orr	w8, w9, w8
	str	w8, [sp, #3312]
	ldr	w8, [sp, #3312]
	cmp	wzr, w8, lsl #1
	b.gt	LBB0_1778
; %bb.1777:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3312]
	lsl	w8, w8, #1
	str	w8, [sp, #3312]
	ldr	w8, [sp, #3324]
	sub	w8, w8, #1
	str	w8, [sp, #3324]
LBB0_1778:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3336]
	ldr	w9, [sp, #3324]
	ldr	w10, [sp, #3312]
	str	w8, [sp, #3388]
	str	w9, [sp, #3384]
	str	w10, [sp, #3380]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #3376]
	ldr	w8, [sp, #3376]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #3372]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #3368]
	ldr	w8, [sp, #3372]
	cbnz	w8, LBB0_1790
; %bb.1779:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3376]
	cmp	w8, #1
	b.ne	LBB0_1781
; %bb.1780:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #3368]
	b	LBB0_1789
LBB0_1781:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #3368]
	ldr	w8, [sp, #3388]
	cbz	w8, LBB0_1785
; %bb.1782:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3376]
	cmp	w8, #3
	b.ne	LBB0_1784
; %bb.1783:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #3368]
LBB0_1784:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1788
LBB0_1785:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3376]
	cmp	w8, #2
	b.ne	LBB0_1787
; %bb.1786:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #3368]
LBB0_1787:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1788
LBB0_1788:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1789
LBB0_1789:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1790
LBB0_1790:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3380]
	and	w8, w8, #0x7f
	str	w8, [sp, #3364]
	ldr	w8, [sp, #3384]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_1810
; %bb.1791:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3384]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_1794
; %bb.1792:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3384]
	cmp	w8, #253
	b.ne	LBB0_1795
; %bb.1793:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3380]
	ldr	w9, [sp, #3368]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_1795
LBB0_1794:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #3444]
	ldr	w8, [sp, #3444]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #3388]
	str	w8, [sp, #3440]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #3436]
	str	wzr, [sp, #3432]
	ldr	w8, [sp, #3440]
	ldr	w9, [sp, #3436]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3432]
	add	w8, w8, w9
	ldr	w9, [sp, #3368]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #3392]
	b	LBB0_1815
LBB0_1795:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3384]
	tbz	w8, #31, LBB0_1809
; %bb.1796:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_1799
; %bb.1797:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #3384]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_1799
; %bb.1798:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3380]
	ldr	w9, [sp, #3368]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_1799:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3360]
	ldr	w8, [sp, #3380]
	ldr	w9, [sp, #3384]
	neg	w9, w9
	str	w8, [sp, #3428]
	str	w9, [sp, #3424]
	add	x8, sp, #3380
	str	x8, [x19, #3216]
	ldr	w8, [sp, #3424]
	cbnz	w8, LBB0_1801
; %bb.1800:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3428]
	str	w8, [sp, #3412]
	b	LBB0_1805
LBB0_1801:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3424]
	cmp	w8, #32
	b.ge	LBB0_1803
; %bb.1802:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3428]
	ldr	w9, [sp, #3424]
	lsr	w8, w8, w9
	ldr	w9, [sp, #3428]
	ldr	w10, [sp, #3424]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #3412]
	b	LBB0_1804
LBB0_1803:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3428]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #3412]
LBB0_1804:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1805
LBB0_1805:                              ; %shift32RightJamming.exit105
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3412]
	ldr	x9, [x19, #3216]
	str	w8, [x9]
	str	wzr, [sp, #3384]
	ldr	w8, [sp, #3380]
	and	w8, w8, #0x7f
	str	w8, [sp, #3364]
	ldr	w8, [sp, #3360]
	cbz	w8, LBB0_1808
; %bb.1806:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3364]
	cbz	w8, LBB0_1808
; %bb.1807:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #3408]
	ldr	w8, [sp, #3408]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1808:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1809
LBB0_1809:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1810
LBB0_1810:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3364]
	cbz	w8, LBB0_1812
; %bb.1811:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1812:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3380]
	ldr	w9, [sp, #3368]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #3380]
	ldr	w8, [sp, #3364]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #3372]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #3380]
	and	w8, w9, w8
	str	w8, [sp, #3380]
	ldr	w8, [sp, #3380]
	cbnz	w8, LBB0_1814
; %bb.1813:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #3384]
LBB0_1814:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3388]
	ldr	w9, [sp, #3384]
	ldr	w10, [sp, #3380]
	str	w8, [sp, #3404]
	str	w9, [sp, #3400]
	str	w10, [sp, #3396]
	ldr	w8, [sp, #3404]
	ldr	w9, [sp, #3400]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3396]
	add	w8, w8, w9
	str	w8, [sp, #3392]
LBB0_1815:                              ; %roundAndPackFloat32.exit104
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3392]
	str	w8, [sp, #3356]
LBB0_1816:                              ; %float32_mul.exit103
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3356]
	fmov	s0, w8
	ldr	s1, [sp, #60]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #2540]
	str	w9, [sp, #2536]
	ldr	w8, [sp, #2540]
	str	w8, [sp, #3304]
	ldr	w8, [sp, #3304]
	lsr	w8, w8, #31
	str	w8, [sp, #2532]
	ldr	w8, [sp, #2536]
	str	w8, [sp, #3300]
	ldr	w8, [sp, #3300]
	lsr	w8, w8, #31
	str	w8, [sp, #2528]
	ldr	w8, [sp, #2532]
	ldr	w9, [sp, #2528]
	cmp	w8, w9
	b.ne	LBB0_1974
; %bb.1817:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2540]
	ldr	w9, [sp, #2536]
	ldr	w10, [sp, #2532]
	str	w8, [sp, #2976]
	str	w9, [sp, #2972]
	str	w10, [sp, #2968]
	ldr	w8, [sp, #2976]
	str	w8, [sp, #3296]
	ldr	w8, [sp, #3296]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2952]
	ldr	w8, [sp, #2976]
	str	w8, [sp, #3292]
	ldr	w8, [sp, #3292]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2964]
	ldr	w8, [sp, #2972]
	str	w8, [sp, #3288]
	ldr	w8, [sp, #3288]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2948]
	ldr	w8, [sp, #2972]
	str	w8, [sp, #3284]
	ldr	w8, [sp, #3284]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2960]
	ldr	w8, [sp, #2964]
	ldr	w9, [sp, #2960]
	sub	w8, w8, w9
	str	w8, [sp, #2940]
	ldr	w8, [sp, #2952]
	lsl	w8, w8, #6
	str	w8, [sp, #2952]
	ldr	w8, [sp, #2948]
	lsl	w8, w8, #6
	str	w8, [sp, #2948]
	ldr	w8, [sp, #2940]
	cmp	wzr, w8
	b.ge	LBB0_1858
; %bb.1818:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2964]
	cmp	w8, #255
	b.ne	LBB0_1848
; %bb.1819:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2952]
	cbz	w8, LBB0_1847
; %bb.1820:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2976]
	ldr	w9, [sp, #2972]
	str	w8, [sp, #3256]
	str	w9, [sp, #3252]
	ldr	w8, [sp, #3256]
	str	w8, [sp, #3280]
	ldr	w8, [sp, #3280]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3248]
	ldr	w8, [sp, #3256]
	str	w8, [sp, #3276]
	ldr	w8, [sp, #3276]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1822
; %bb.1821:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3276]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1822:                              ; %float32_is_signaling_nan.exit102
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3244]
	ldr	w8, [sp, #3252]
	str	w8, [sp, #3272]
	ldr	w8, [sp, #3272]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3240]
	ldr	w8, [sp, #3252]
	str	w8, [sp, #3268]
	ldr	w8, [sp, #3268]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1824
; %bb.1823:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3268]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1824:                              ; %float32_is_signaling_nan.exit101
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3236]
	ldr	w8, [sp, #3256]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3256]
	ldr	w8, [sp, #3252]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3252]
	ldr	w8, [sp, #3244]
	ldr	w9, [sp, #3236]
	orr	w8, w8, w9
	cbz	w8, LBB0_1826
; %bb.1825:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3264]
	ldr	w8, [sp, #3264]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1826:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3244]
	cbz	w8, LBB0_1833
; %bb.1827:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3236]
	cbz	w8, LBB0_1829
; %bb.1828:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1837
LBB0_1829:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3240]
	cbz	w8, LBB0_1831
; %bb.1830:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3252]
	b	LBB0_1832
LBB0_1831:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3256]
LBB0_1832:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #3260]
	b	LBB0_1846
LBB0_1833:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3248]
	cbz	w8, LBB0_1845
; %bb.1834:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3236]
	ldr	w9, [sp, #3240]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1836
; %bb.1835:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3256]
	str	w8, [sp, #3260]
	b	LBB0_1846
LBB0_1836:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1837
LBB0_1837:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3256]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3252]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1839
; %bb.1838:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3252]
	str	w8, [sp, #3260]
	b	LBB0_1846
LBB0_1839:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3252]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3256]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1841
; %bb.1840:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3256]
	str	w8, [sp, #3260]
	b	LBB0_1846
LBB0_1841:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3256]
	ldr	w9, [sp, #3252]
	cmp	w8, w9
	b.hs	LBB0_1843
; %bb.1842:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3256]
	b	LBB0_1844
LBB0_1843:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3252]
LBB0_1844:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #3260]
	b	LBB0_1846
LBB0_1845:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3252]
	str	w8, [sp, #3260]
LBB0_1846:                              ; %propagateFloat32NaN.exit100
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3260]
	str	w8, [sp, #2980]
	b	LBB0_1973
LBB0_1847:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2976]
	str	w8, [sp, #2980]
	b	LBB0_1973
LBB0_1848:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2960]
	cbnz	w8, LBB0_1850
; %bb.1849:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2940]
	sub	w8, w8, #1
	str	w8, [sp, #2940]
	b	LBB0_1851
LBB0_1850:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2948]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #2948]
LBB0_1851:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2948]
	ldr	w9, [sp, #2940]
	str	w8, [sp, #3232]
	str	w9, [sp, #3228]
	add	x8, sp, #2948
	str	x8, [x19, #3016]
	ldr	w8, [sp, #3228]
	cbnz	w8, LBB0_1853
; %bb.1852:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3232]
	str	w8, [sp, #3212]
	b	LBB0_1857
LBB0_1853:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3228]
	cmp	w8, #32
	b.ge	LBB0_1855
; %bb.1854:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3232]
	ldr	w9, [sp, #3228]
	lsr	w8, w8, w9
	ldr	w9, [sp, #3232]
	ldr	w10, [sp, #3228]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #3212]
	b	LBB0_1856
LBB0_1855:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3232]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #3212]
LBB0_1856:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1857
LBB0_1857:                              ; %shift32RightJamming.exit99
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3212]
	ldr	x9, [x19, #3016]
	str	w8, [x9]
	ldr	w8, [sp, #2964]
	str	w8, [sp, #2956]
	b	LBB0_1932
LBB0_1858:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2940]
	tbz	w8, #31, LBB0_1899
; %bb.1859:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2960]
	cmp	w8, #255
	b.ne	LBB0_1889
; %bb.1860:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2948]
	cbz	w8, LBB0_1888
; %bb.1861:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2976]
	ldr	w9, [sp, #2972]
	str	w8, [sp, #3184]
	str	w9, [sp, #3180]
	ldr	w8, [sp, #3184]
	str	w8, [sp, #3208]
	ldr	w8, [sp, #3208]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3176]
	ldr	w8, [sp, #3184]
	str	w8, [sp, #3204]
	ldr	w8, [sp, #3204]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1863
; %bb.1862:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3204]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1863:                              ; %float32_is_signaling_nan.exit98
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3172]
	ldr	w8, [sp, #3180]
	str	w8, [sp, #3200]
	ldr	w8, [sp, #3200]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3168]
	ldr	w8, [sp, #3180]
	str	w8, [sp, #3196]
	ldr	w8, [sp, #3196]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1865
; %bb.1864:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3196]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1865:                              ; %float32_is_signaling_nan.exit97
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3164]
	ldr	w8, [sp, #3184]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3184]
	ldr	w8, [sp, #3180]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3180]
	ldr	w8, [sp, #3172]
	ldr	w9, [sp, #3164]
	orr	w8, w8, w9
	cbz	w8, LBB0_1867
; %bb.1866:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3192]
	ldr	w8, [sp, #3192]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1867:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3172]
	cbz	w8, LBB0_1874
; %bb.1868:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3164]
	cbz	w8, LBB0_1870
; %bb.1869:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1878
LBB0_1870:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3168]
	cbz	w8, LBB0_1872
; %bb.1871:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3180]
	b	LBB0_1873
LBB0_1872:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3184]
LBB0_1873:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #3188]
	b	LBB0_1887
LBB0_1874:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3176]
	cbz	w8, LBB0_1886
; %bb.1875:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3164]
	ldr	w9, [sp, #3168]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1877
; %bb.1876:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3184]
	str	w8, [sp, #3188]
	b	LBB0_1887
LBB0_1877:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1878
LBB0_1878:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3184]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3180]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1880
; %bb.1879:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3180]
	str	w8, [sp, #3188]
	b	LBB0_1887
LBB0_1880:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3180]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3184]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1882
; %bb.1881:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3184]
	str	w8, [sp, #3188]
	b	LBB0_1887
LBB0_1882:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3184]
	ldr	w9, [sp, #3180]
	cmp	w8, w9
	b.hs	LBB0_1884
; %bb.1883:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3184]
	b	LBB0_1885
LBB0_1884:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3180]
LBB0_1885:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #3188]
	b	LBB0_1887
LBB0_1886:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3180]
	str	w8, [sp, #3188]
LBB0_1887:                              ; %propagateFloat32NaN.exit96
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3188]
	str	w8, [sp, #2980]
	b	LBB0_1973
LBB0_1888:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2968]
	str	w8, [sp, #3160]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #3156]
	str	wzr, [sp, #3152]
	ldr	w8, [sp, #3160]
	ldr	w9, [sp, #3156]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3152]
	add	w8, w8, w9
	str	w8, [sp, #2980]
	b	LBB0_1973
LBB0_1889:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2964]
	cbnz	w8, LBB0_1891
; %bb.1890:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2940]
	add	w8, w8, #1
	str	w8, [sp, #2940]
	b	LBB0_1892
LBB0_1891:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2952]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #2952]
LBB0_1892:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2952]
	ldr	w9, [sp, #2940]
	neg	w9, w9
	str	w8, [sp, #3148]
	str	w9, [sp, #3144]
	add	x8, sp, #2952
	str	x8, [x19, #2936]
	ldr	w8, [sp, #3144]
	cbnz	w8, LBB0_1894
; %bb.1893:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3148]
	str	w8, [sp, #3132]
	b	LBB0_1898
LBB0_1894:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3144]
	cmp	w8, #32
	b.ge	LBB0_1896
; %bb.1895:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3148]
	ldr	w9, [sp, #3144]
	lsr	w8, w8, w9
	ldr	w9, [sp, #3148]
	ldr	w10, [sp, #3144]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #3132]
	b	LBB0_1897
LBB0_1896:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3148]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #3132]
LBB0_1897:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1898
LBB0_1898:                              ; %shift32RightJamming.exit95
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3132]
	ldr	x9, [x19, #2936]
	str	w8, [x9]
	ldr	w8, [sp, #2960]
	str	w8, [sp, #2956]
	b	LBB0_1932
LBB0_1899:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2964]
	cmp	w8, #255
	b.ne	LBB0_1929
; %bb.1900:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2952]
	ldr	w9, [sp, #2948]
	orr	w8, w8, w9
	cbz	w8, LBB0_1928
; %bb.1901:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2976]
	ldr	w9, [sp, #2972]
	str	w8, [sp, #3104]
	str	w9, [sp, #3100]
	ldr	w8, [sp, #3104]
	str	w8, [sp, #3128]
	ldr	w8, [sp, #3128]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3096]
	ldr	w8, [sp, #3104]
	str	w8, [sp, #3124]
	ldr	w8, [sp, #3124]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1903
; %bb.1902:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3124]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1903:                              ; %float32_is_signaling_nan.exit94
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3092]
	ldr	w8, [sp, #3100]
	str	w8, [sp, #3120]
	ldr	w8, [sp, #3120]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #3088]
	ldr	w8, [sp, #3100]
	str	w8, [sp, #3116]
	ldr	w8, [sp, #3116]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1905
; %bb.1904:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3116]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1905:                              ; %float32_is_signaling_nan.exit93
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #3084]
	ldr	w8, [sp, #3104]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3104]
	ldr	w8, [sp, #3100]
	orr	w8, w8, #0x400000
	str	w8, [sp, #3100]
	ldr	w8, [sp, #3092]
	ldr	w9, [sp, #3084]
	orr	w8, w8, w9
	cbz	w8, LBB0_1907
; %bb.1906:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3112]
	ldr	w8, [sp, #3112]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1907:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3092]
	cbz	w8, LBB0_1914
; %bb.1908:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3084]
	cbz	w8, LBB0_1910
; %bb.1909:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1918
LBB0_1910:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3088]
	cbz	w8, LBB0_1912
; %bb.1911:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3100]
	b	LBB0_1913
LBB0_1912:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3104]
LBB0_1913:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #3108]
	b	LBB0_1927
LBB0_1914:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3096]
	cbz	w8, LBB0_1926
; %bb.1915:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3084]
	ldr	w9, [sp, #3088]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1917
; %bb.1916:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3104]
	str	w8, [sp, #3108]
	b	LBB0_1927
LBB0_1917:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1918
LBB0_1918:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3104]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3100]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1920
; %bb.1919:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3100]
	str	w8, [sp, #3108]
	b	LBB0_1927
LBB0_1920:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3100]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3104]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1922
; %bb.1921:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3104]
	str	w8, [sp, #3108]
	b	LBB0_1927
LBB0_1922:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3104]
	ldr	w9, [sp, #3100]
	cmp	w8, w9
	b.hs	LBB0_1924
; %bb.1923:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3104]
	b	LBB0_1925
LBB0_1924:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3100]
LBB0_1925:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #3108]
	b	LBB0_1927
LBB0_1926:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3100]
	str	w8, [sp, #3108]
LBB0_1927:                              ; %propagateFloat32NaN.exit92
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3108]
	str	w8, [sp, #2980]
	b	LBB0_1973
LBB0_1928:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2976]
	str	w8, [sp, #2980]
	b	LBB0_1973
LBB0_1929:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2964]
	cbnz	w8, LBB0_1931
; %bb.1930:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2968]
	ldr	w9, [sp, #2952]
	ldr	w10, [sp, #2948]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #3080]
	str	wzr, [sp, #3076]
	str	w9, [sp, #3072]
	ldr	w8, [sp, #3080]
	ldr	w9, [sp, #3076]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3072]
	add	w8, w8, w9
	str	w8, [sp, #2980]
	b	LBB0_1973
LBB0_1931:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2952]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #2948]
	add	w8, w8, w9
	str	w8, [sp, #2944]
	ldr	w8, [sp, #2964]
	str	w8, [sp, #2956]
	b	LBB0_1935
LBB0_1932:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2952]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #2952]
	ldr	w8, [sp, #2952]
	ldr	w9, [sp, #2948]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #2944]
	ldr	w8, [sp, #2956]
	sub	w8, w8, #1
	str	w8, [sp, #2956]
	ldr	w8, [sp, #2944]
	tbz	w8, #31, LBB0_1934
; %bb.1933:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2952]
	ldr	w9, [sp, #2948]
	add	w8, w8, w9
	str	w8, [sp, #2944]
	ldr	w8, [sp, #2956]
	add	w8, w8, #1
	str	w8, [sp, #2956]
LBB0_1934:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1935
LBB0_1935:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2968]
	ldr	w9, [sp, #2956]
	ldr	w10, [sp, #2944]
	str	w8, [sp, #3012]
	str	w9, [sp, #3008]
	str	w10, [sp, #3004]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #3000]
	ldr	w8, [sp, #3000]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2996]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #2992]
	ldr	w8, [sp, #2996]
	cbnz	w8, LBB0_1947
; %bb.1936:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3000]
	cmp	w8, #1
	b.ne	LBB0_1938
; %bb.1937:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #2992]
	b	LBB0_1946
LBB0_1938:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #2992]
	ldr	w8, [sp, #3012]
	cbz	w8, LBB0_1942
; %bb.1939:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3000]
	cmp	w8, #3
	b.ne	LBB0_1941
; %bb.1940:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #2992]
LBB0_1941:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1945
LBB0_1942:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3000]
	cmp	w8, #2
	b.ne	LBB0_1944
; %bb.1943:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #2992]
LBB0_1944:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1945
LBB0_1945:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1946
LBB0_1946:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1947
LBB0_1947:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3004]
	and	w8, w8, #0x7f
	str	w8, [sp, #2988]
	ldr	w8, [sp, #3008]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_1967
; %bb.1948:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3008]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_1951
; %bb.1949:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3008]
	cmp	w8, #253
	b.ne	LBB0_1952
; %bb.1950:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3004]
	ldr	w9, [sp, #2992]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_1952
LBB0_1951:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #3068]
	ldr	w8, [sp, #3068]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #3012]
	str	w8, [sp, #3064]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #3060]
	str	wzr, [sp, #3056]
	ldr	w8, [sp, #3064]
	ldr	w9, [sp, #3060]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3056]
	add	w8, w8, w9
	ldr	w9, [sp, #2992]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #3016]
	b	LBB0_1972
LBB0_1952:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3008]
	tbz	w8, #31, LBB0_1966
; %bb.1953:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_1956
; %bb.1954:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #3008]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_1956
; %bb.1955:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3004]
	ldr	w9, [sp, #2992]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_1956:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2984]
	ldr	w8, [sp, #3004]
	ldr	w9, [sp, #3008]
	neg	w9, w9
	str	w8, [sp, #3052]
	str	w9, [sp, #3048]
	add	x8, sp, #3004
	str	x8, [x19, #2840]
	ldr	w8, [sp, #3048]
	cbnz	w8, LBB0_1958
; %bb.1957:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3052]
	str	w8, [sp, #3036]
	b	LBB0_1962
LBB0_1958:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3048]
	cmp	w8, #32
	b.ge	LBB0_1960
; %bb.1959:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3052]
	ldr	w9, [sp, #3048]
	lsr	w8, w8, w9
	ldr	w9, [sp, #3052]
	ldr	w10, [sp, #3048]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #3036]
	b	LBB0_1961
LBB0_1960:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3052]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #3036]
LBB0_1961:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1962
LBB0_1962:                              ; %shift32RightJamming.exit91
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3036]
	ldr	x9, [x19, #2840]
	str	w8, [x9]
	str	wzr, [sp, #3008]
	ldr	w8, [sp, #3004]
	and	w8, w8, #0x7f
	str	w8, [sp, #2988]
	ldr	w8, [sp, #2984]
	cbz	w8, LBB0_1965
; %bb.1963:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2988]
	cbz	w8, LBB0_1965
; %bb.1964:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #3032]
	ldr	w8, [sp, #3032]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1965:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1966
LBB0_1966:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1967
LBB0_1967:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2988]
	cbz	w8, LBB0_1969
; %bb.1968:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1969:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3004]
	ldr	w9, [sp, #2992]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #3004]
	ldr	w8, [sp, #2988]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #2996]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #3004]
	and	w8, w9, w8
	str	w8, [sp, #3004]
	ldr	w8, [sp, #3004]
	cbnz	w8, LBB0_1971
; %bb.1970:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #3008]
LBB0_1971:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3012]
	ldr	w9, [sp, #3008]
	ldr	w10, [sp, #3004]
	str	w8, [sp, #3028]
	str	w9, [sp, #3024]
	str	w10, [sp, #3020]
	ldr	w8, [sp, #3028]
	ldr	w9, [sp, #3024]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3020]
	add	w8, w8, w9
	str	w8, [sp, #3016]
LBB0_1972:                              ; %roundAndPackFloat32.exit90
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #3016]
	str	w8, [sp, #2980]
LBB0_1973:                              ; %addFloat32Sigs.exit89
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2980]
	str	w8, [sp, #2544]
	b	LBB0_2138
LBB0_1974:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2540]
	ldr	w9, [sp, #2536]
	ldr	w10, [sp, #2532]
	str	w8, [sp, #2584]
	str	w9, [sp, #2580]
	str	w10, [sp, #2576]
	ldr	w8, [sp, #2584]
	str	w8, [sp, #2936]
	ldr	w8, [sp, #2936]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2560]
	ldr	w8, [sp, #2584]
	str	w8, [sp, #2932]
	ldr	w8, [sp, #2932]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2572]
	ldr	w8, [sp, #2580]
	str	w8, [sp, #2928]
	ldr	w8, [sp, #2928]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2556]
	ldr	w8, [sp, #2580]
	str	w8, [sp, #2924]
	ldr	w8, [sp, #2924]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2568]
	ldr	w8, [sp, #2572]
	ldr	w9, [sp, #2568]
	sub	w8, w8, w9
	str	w8, [sp, #2548]
	ldr	w8, [sp, #2560]
	lsl	w8, w8, #7
	str	w8, [sp, #2560]
	ldr	w8, [sp, #2556]
	lsl	w8, w8, #7
	str	w8, [sp, #2556]
	ldr	w8, [sp, #2548]
	cmp	wzr, w8
	b.ge	LBB0_1976
; %bb.1975:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2572]
	cmp	w8, #255
	b.eq	LBB0_2055
	b	LBB0_2084
LBB0_1976:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2548]
	tbz	w8, #31, LBB0_1978
; %bb.1977:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2568]
	cmp	w8, #255
	b.eq	LBB0_2015
	b	LBB0_2044
LBB0_1978:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2572]
	cmp	w8, #255
	b.ne	LBB0_2008
; %bb.1979:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2560]
	ldr	w9, [sp, #2556]
	orr	w8, w8, w9
	cbz	w8, LBB0_2007
; %bb.1980:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2584]
	ldr	w9, [sp, #2580]
	str	w8, [sp, #2896]
	str	w9, [sp, #2892]
	ldr	w8, [sp, #2896]
	str	w8, [sp, #2920]
	ldr	w8, [sp, #2920]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2888]
	ldr	w8, [sp, #2896]
	str	w8, [sp, #2916]
	ldr	w8, [sp, #2916]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1982
; %bb.1981:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2916]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1982:                              ; %float32_is_signaling_nan.exit88
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2884]
	ldr	w8, [sp, #2892]
	str	w8, [sp, #2912]
	ldr	w8, [sp, #2912]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2880]
	ldr	w8, [sp, #2892]
	str	w8, [sp, #2908]
	ldr	w8, [sp, #2908]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_1984
; %bb.1983:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2908]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_1984:                              ; %float32_is_signaling_nan.exit87
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2876]
	ldr	w8, [sp, #2896]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2896]
	ldr	w8, [sp, #2892]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2892]
	ldr	w8, [sp, #2884]
	ldr	w9, [sp, #2876]
	orr	w8, w8, w9
	cbz	w8, LBB0_1986
; %bb.1985:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2904]
	ldr	w8, [sp, #2904]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_1986:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2884]
	cbz	w8, LBB0_1993
; %bb.1987:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2876]
	cbz	w8, LBB0_1989
; %bb.1988:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1997
LBB0_1989:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2880]
	cbz	w8, LBB0_1991
; %bb.1990:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2892]
	b	LBB0_1992
LBB0_1991:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2896]
LBB0_1992:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2900]
	b	LBB0_2006
LBB0_1993:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2888]
	cbz	w8, LBB0_2005
; %bb.1994:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2876]
	ldr	w9, [sp, #2880]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_1996
; %bb.1995:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2896]
	str	w8, [sp, #2900]
	b	LBB0_2006
LBB0_1996:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_1997
LBB0_1997:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2896]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2892]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_1999
; %bb.1998:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2892]
	str	w8, [sp, #2900]
	b	LBB0_2006
LBB0_1999:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2892]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2896]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2001
; %bb.2000:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2896]
	str	w8, [sp, #2900]
	b	LBB0_2006
LBB0_2001:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2896]
	ldr	w9, [sp, #2892]
	cmp	w8, w9
	b.hs	LBB0_2003
; %bb.2002:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2896]
	b	LBB0_2004
LBB0_2003:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2892]
LBB0_2004:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2900]
	b	LBB0_2006
LBB0_2005:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2892]
	str	w8, [sp, #2900]
LBB0_2006:                              ; %propagateFloat32NaN.exit86
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2900]
	str	w8, [sp, #2588]
	b	LBB0_2137
LBB0_2007:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2872]
	ldr	w8, [sp, #2872]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #2588]
	b	LBB0_2137
LBB0_2008:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2572]
	cbnz	w8, LBB0_2010
; %bb.2009:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #2572]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #2568]
LBB0_2010:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2556]
	ldr	w9, [sp, #2560]
	cmp	w8, w9
	b.hs	LBB0_2012
; %bb.2011:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2094
LBB0_2012:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2560]
	ldr	w9, [sp, #2556]
	cmp	w8, w9
	b.hs	LBB0_2014
; %bb.2013:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2054
LBB0_2014:                              ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2868]
	str	wzr, [sp, #2864]
	str	wzr, [sp, #2860]
	ldr	w8, [sp, #2868]
	ldr	w9, [sp, #2864]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2860]
	add	w8, w8, w9
	str	w8, [sp, #2588]
	b	LBB0_2137
LBB0_2015:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2556]
	cbz	w8, LBB0_2043
; %bb.2016:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2584]
	ldr	w9, [sp, #2580]
	str	w8, [sp, #2832]
	str	w9, [sp, #2828]
	ldr	w8, [sp, #2832]
	str	w8, [sp, #2856]
	ldr	w8, [sp, #2856]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2824]
	ldr	w8, [sp, #2832]
	str	w8, [sp, #2852]
	ldr	w8, [sp, #2852]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2018
; %bb.2017:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2852]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2018:                              ; %float32_is_signaling_nan.exit85
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2820]
	ldr	w8, [sp, #2828]
	str	w8, [sp, #2848]
	ldr	w8, [sp, #2848]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2816]
	ldr	w8, [sp, #2828]
	str	w8, [sp, #2844]
	ldr	w8, [sp, #2844]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2020
; %bb.2019:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2844]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2020:                              ; %float32_is_signaling_nan.exit84
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2812]
	ldr	w8, [sp, #2832]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2832]
	ldr	w8, [sp, #2828]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2828]
	ldr	w8, [sp, #2820]
	ldr	w9, [sp, #2812]
	orr	w8, w8, w9
	cbz	w8, LBB0_2022
; %bb.2021:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2840]
	ldr	w8, [sp, #2840]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2022:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2820]
	cbz	w8, LBB0_2029
; %bb.2023:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2812]
	cbz	w8, LBB0_2025
; %bb.2024:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2033
LBB0_2025:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2816]
	cbz	w8, LBB0_2027
; %bb.2026:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2828]
	b	LBB0_2028
LBB0_2027:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2832]
LBB0_2028:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2836]
	b	LBB0_2042
LBB0_2029:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2824]
	cbz	w8, LBB0_2041
; %bb.2030:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2812]
	ldr	w9, [sp, #2816]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2032
; %bb.2031:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2832]
	str	w8, [sp, #2836]
	b	LBB0_2042
LBB0_2032:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2033
LBB0_2033:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2832]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2828]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2035
; %bb.2034:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2828]
	str	w8, [sp, #2836]
	b	LBB0_2042
LBB0_2035:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2828]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2832]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2037
; %bb.2036:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2832]
	str	w8, [sp, #2836]
	b	LBB0_2042
LBB0_2037:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2832]
	ldr	w9, [sp, #2828]
	cmp	w8, w9
	b.hs	LBB0_2039
; %bb.2038:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2832]
	b	LBB0_2040
LBB0_2039:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2828]
LBB0_2040:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2836]
	b	LBB0_2042
LBB0_2041:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2828]
	str	w8, [sp, #2836]
LBB0_2042:                              ; %propagateFloat32NaN.exit83
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2836]
	str	w8, [sp, #2588]
	b	LBB0_2137
LBB0_2043:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2576]
	eor	w8, w8, #0x1
	str	w8, [sp, #2808]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2804]
	str	wzr, [sp, #2800]
	ldr	w8, [sp, #2808]
	ldr	w9, [sp, #2804]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2800]
	add	w8, w8, w9
	str	w8, [sp, #2588]
	b	LBB0_2137
LBB0_2044:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2572]
	cbnz	w8, LBB0_2046
; %bb.2045:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2548]
	add	w8, w8, #1
	str	w8, [sp, #2548]
	b	LBB0_2047
LBB0_2046:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2560]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2560]
LBB0_2047:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2560]
	ldr	w9, [sp, #2548]
	neg	w9, w9
	str	w8, [sp, #2796]
	str	w9, [sp, #2792]
	add	x8, sp, #2560
	str	x8, [x19, #2584]
	ldr	w8, [sp, #2792]
	cbnz	w8, LBB0_2049
; %bb.2048:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2796]
	str	w8, [sp, #2780]
	b	LBB0_2053
LBB0_2049:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2792]
	cmp	w8, #32
	b.ge	LBB0_2051
; %bb.2050:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2796]
	ldr	w9, [sp, #2792]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2796]
	ldr	w10, [sp, #2792]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2780]
	b	LBB0_2052
LBB0_2051:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2796]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2780]
LBB0_2052:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2053
LBB0_2053:                              ; %shift32RightJamming.exit82
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2780]
	ldr	x9, [x19, #2584]
	str	w8, [x9]
	ldr	w8, [sp, #2556]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2556]
LBB0_2054:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2556]
	ldr	w9, [sp, #2560]
	sub	w8, w8, w9
	str	w8, [sp, #2552]
	ldr	w8, [sp, #2568]
	str	w8, [sp, #2564]
	ldr	w8, [sp, #2576]
	eor	w8, w8, #0x1
	str	w8, [sp, #2576]
	b	LBB0_2095
LBB0_2055:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2560]
	cbz	w8, LBB0_2083
; %bb.2056:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2584]
	ldr	w9, [sp, #2580]
	str	w8, [sp, #2752]
	str	w9, [sp, #2748]
	ldr	w8, [sp, #2752]
	str	w8, [sp, #2776]
	ldr	w8, [sp, #2776]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2744]
	ldr	w8, [sp, #2752]
	str	w8, [sp, #2772]
	ldr	w8, [sp, #2772]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2058
; %bb.2057:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2772]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2058:                              ; %float32_is_signaling_nan.exit81
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2740]
	ldr	w8, [sp, #2748]
	str	w8, [sp, #2768]
	ldr	w8, [sp, #2768]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2736]
	ldr	w8, [sp, #2748]
	str	w8, [sp, #2764]
	ldr	w8, [sp, #2764]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2060
; %bb.2059:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2764]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2060:                              ; %float32_is_signaling_nan.exit80
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2732]
	ldr	w8, [sp, #2752]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2752]
	ldr	w8, [sp, #2748]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2748]
	ldr	w8, [sp, #2740]
	ldr	w9, [sp, #2732]
	orr	w8, w8, w9
	cbz	w8, LBB0_2062
; %bb.2061:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2760]
	ldr	w8, [sp, #2760]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2062:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2740]
	cbz	w8, LBB0_2069
; %bb.2063:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2732]
	cbz	w8, LBB0_2065
; %bb.2064:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2073
LBB0_2065:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2736]
	cbz	w8, LBB0_2067
; %bb.2066:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2748]
	b	LBB0_2068
LBB0_2067:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2752]
LBB0_2068:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2756]
	b	LBB0_2082
LBB0_2069:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2744]
	cbz	w8, LBB0_2081
; %bb.2070:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2732]
	ldr	w9, [sp, #2736]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2072
; %bb.2071:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2752]
	str	w8, [sp, #2756]
	b	LBB0_2082
LBB0_2072:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2073
LBB0_2073:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2752]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2748]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2075
; %bb.2074:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2748]
	str	w8, [sp, #2756]
	b	LBB0_2082
LBB0_2075:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2748]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2752]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2077
; %bb.2076:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2752]
	str	w8, [sp, #2756]
	b	LBB0_2082
LBB0_2077:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2752]
	ldr	w9, [sp, #2748]
	cmp	w8, w9
	b.hs	LBB0_2079
; %bb.2078:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2752]
	b	LBB0_2080
LBB0_2079:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2748]
LBB0_2080:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2756]
	b	LBB0_2082
LBB0_2081:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2748]
	str	w8, [sp, #2756]
LBB0_2082:                              ; %propagateFloat32NaN.exit79
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2756]
	str	w8, [sp, #2588]
	b	LBB0_2137
LBB0_2083:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2584]
	str	w8, [sp, #2588]
	b	LBB0_2137
LBB0_2084:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2568]
	cbnz	w8, LBB0_2086
; %bb.2085:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2548]
	sub	w8, w8, #1
	str	w8, [sp, #2548]
	b	LBB0_2087
LBB0_2086:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2556]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2556]
LBB0_2087:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2556]
	ldr	w9, [sp, #2548]
	str	w8, [sp, #2728]
	str	w9, [sp, #2724]
	add	x8, sp, #2556
	str	x8, [x19, #2512]
	ldr	w8, [sp, #2724]
	cbnz	w8, LBB0_2089
; %bb.2088:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2728]
	str	w8, [sp, #2708]
	b	LBB0_2093
LBB0_2089:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2724]
	cmp	w8, #32
	b.ge	LBB0_2091
; %bb.2090:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2728]
	ldr	w9, [sp, #2724]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2728]
	ldr	w10, [sp, #2724]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2708]
	b	LBB0_2092
LBB0_2091:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2728]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2708]
LBB0_2092:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2093
LBB0_2093:                              ; %shift32RightJamming.exit78
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2708]
	ldr	x9, [x19, #2512]
	str	w8, [x9]
	ldr	w8, [sp, #2560]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2560]
LBB0_2094:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2560]
	ldr	w9, [sp, #2556]
	sub	w8, w8, w9
	str	w8, [sp, #2552]
	ldr	w8, [sp, #2572]
	str	w8, [sp, #2564]
LBB0_2095:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2564]
	sub	w8, w8, #1
	str	w8, [sp, #2564]
	ldr	w8, [sp, #2576]
	ldr	w9, [sp, #2564]
	ldr	w10, [sp, #2552]
	str	w8, [sp, #2604]
	str	w9, [sp, #2600]
	str	w10, [sp, #2596]
	ldr	w8, [sp, #2596]
	str	w8, [sp, #2704]
	str	wzr, [sp, #2700]
	ldr	w8, [sp, #2704]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_2097
; %bb.2096:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2700]
	add	w8, w8, #16
	str	w8, [sp, #2700]
	ldr	w8, [sp, #2704]
	lsl	w8, w8, #16
	str	w8, [sp, #2704]
LBB0_2097:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2704]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_2099
; %bb.2098:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2700]
	add	w8, w8, #8
	str	w8, [sp, #2700]
	ldr	w8, [sp, #2704]
	lsl	w8, w8, #8
	str	w8, [sp, #2704]
LBB0_2099:                              ; %countLeadingZeros32.exit77
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2704]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #2700]
	add	w8, w9, w8
	str	w8, [sp, #2700]
	ldr	w8, [sp, #2700]
	sub	w8, w8, #1
	str	w8, [sp, #2592]
	ldr	w8, [sp, #2604]
	ldr	w9, [sp, #2600]
	ldr	w10, [sp, #2592]
	sub	w9, w9, w10
	ldr	w10, [sp, #2596]
	ldr	w11, [sp, #2592]
	lsl	w10, w10, w11
	str	w8, [sp, #2636]
	str	w9, [sp, #2632]
	str	w10, [sp, #2628]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #2624]
	ldr	w8, [sp, #2624]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2620]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #2616]
	ldr	w8, [sp, #2620]
	cbnz	w8, LBB0_2111
; %bb.2100:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2624]
	cmp	w8, #1
	b.ne	LBB0_2102
; %bb.2101:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #2616]
	b	LBB0_2110
LBB0_2102:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #2616]
	ldr	w8, [sp, #2636]
	cbz	w8, LBB0_2106
; %bb.2103:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2624]
	cmp	w8, #3
	b.ne	LBB0_2105
; %bb.2104:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #2616]
LBB0_2105:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2109
LBB0_2106:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2624]
	cmp	w8, #2
	b.ne	LBB0_2108
; %bb.2107:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #2616]
LBB0_2108:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2109
LBB0_2109:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2110
LBB0_2110:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2111
LBB0_2111:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2628]
	and	w8, w8, #0x7f
	str	w8, [sp, #2612]
	ldr	w8, [sp, #2632]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_2131
; %bb.2112:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2632]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_2115
; %bb.2113:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2632]
	cmp	w8, #253
	b.ne	LBB0_2116
; %bb.2114:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2628]
	ldr	w9, [sp, #2616]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_2116
LBB0_2115:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #2696]
	ldr	w8, [sp, #2696]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #2636]
	str	w8, [sp, #2692]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2688]
	str	wzr, [sp, #2684]
	ldr	w8, [sp, #2692]
	ldr	w9, [sp, #2688]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2684]
	add	w8, w8, w9
	ldr	w9, [sp, #2616]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #2640]
	b	LBB0_2136
LBB0_2116:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2632]
	tbz	w8, #31, LBB0_2130
; %bb.2117:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_2120
; %bb.2118:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #2632]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_2120
; %bb.2119:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2628]
	ldr	w9, [sp, #2616]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_2120:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2608]
	ldr	w8, [sp, #2628]
	ldr	w9, [sp, #2632]
	neg	w9, w9
	str	w8, [sp, #2680]
	str	w9, [sp, #2676]
	add	x8, sp, #2628
	str	x8, [x19, #2464]
	ldr	w8, [sp, #2676]
	cbnz	w8, LBB0_2122
; %bb.2121:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2680]
	str	w8, [sp, #2660]
	b	LBB0_2126
LBB0_2122:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2676]
	cmp	w8, #32
	b.ge	LBB0_2124
; %bb.2123:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2680]
	ldr	w9, [sp, #2676]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2680]
	ldr	w10, [sp, #2676]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2660]
	b	LBB0_2125
LBB0_2124:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2680]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2660]
LBB0_2125:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2126
LBB0_2126:                              ; %shift32RightJamming.exit76
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2660]
	ldr	x9, [x19, #2464]
	str	w8, [x9]
	str	wzr, [sp, #2632]
	ldr	w8, [sp, #2628]
	and	w8, w8, #0x7f
	str	w8, [sp, #2612]
	ldr	w8, [sp, #2608]
	cbz	w8, LBB0_2129
; %bb.2127:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2612]
	cbz	w8, LBB0_2129
; %bb.2128:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #2656]
	ldr	w8, [sp, #2656]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2129:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2130
LBB0_2130:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2131
LBB0_2131:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2612]
	cbz	w8, LBB0_2133
; %bb.2132:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2133:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2628]
	ldr	w9, [sp, #2616]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #2628]
	ldr	w8, [sp, #2612]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #2620]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #2628]
	and	w8, w9, w8
	str	w8, [sp, #2628]
	ldr	w8, [sp, #2628]
	cbnz	w8, LBB0_2135
; %bb.2134:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #2632]
LBB0_2135:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2636]
	ldr	w9, [sp, #2632]
	ldr	w10, [sp, #2628]
	str	w8, [sp, #2652]
	str	w9, [sp, #2648]
	str	w10, [sp, #2644]
	ldr	w8, [sp, #2652]
	ldr	w9, [sp, #2648]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2644]
	add	w8, w8, w9
	str	w8, [sp, #2640]
LBB0_2136:                              ; %roundAndPackFloat32.exit75
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2640]
	str	w8, [sp, #2588]
LBB0_2137:                              ; %subFloat32Sigs.exit74
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2588]
	str	w8, [sp, #2544]
LBB0_2138:                              ; %float32_add.exit73
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2544]
	fmov	s0, w8
	str	s0, [sp, #28]
	ldr	s0, [sp, #24]
	ldr	s1, [sp, #20]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #1756]
	str	w9, [sp, #1752]
	ldr	w8, [sp, #1756]
	str	w8, [sp, #2524]
	ldr	w8, [sp, #2524]
	lsr	w8, w8, #31
	str	w8, [sp, #1748]
	ldr	w8, [sp, #1752]
	str	w8, [sp, #2520]
	ldr	w8, [sp, #2520]
	lsr	w8, w8, #31
	str	w8, [sp, #1744]
	ldr	w8, [sp, #1748]
	ldr	w9, [sp, #1744]
	cmp	w8, w9
	b.ne	LBB0_2303
; %bb.2139:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1756]
	ldr	w9, [sp, #1752]
	ldr	w10, [sp, #1748]
	str	w8, [sp, #2160]
	str	w9, [sp, #2156]
	str	w10, [sp, #2152]
	ldr	w8, [sp, #2160]
	str	w8, [sp, #2516]
	ldr	w8, [sp, #2516]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2136]
	ldr	w8, [sp, #2160]
	str	w8, [sp, #2512]
	ldr	w8, [sp, #2512]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2148]
	ldr	w8, [sp, #2156]
	str	w8, [sp, #2508]
	ldr	w8, [sp, #2508]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2132]
	ldr	w8, [sp, #2156]
	str	w8, [sp, #2504]
	ldr	w8, [sp, #2504]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2144]
	ldr	w8, [sp, #2148]
	ldr	w9, [sp, #2144]
	sub	w8, w8, w9
	str	w8, [sp, #2124]
	ldr	w8, [sp, #2136]
	lsl	w8, w8, #7
	str	w8, [sp, #2136]
	ldr	w8, [sp, #2132]
	lsl	w8, w8, #7
	str	w8, [sp, #2132]
	ldr	w8, [sp, #2124]
	cmp	wzr, w8
	b.ge	LBB0_2141
; %bb.2140:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2148]
	cmp	w8, #255
	b.eq	LBB0_2220
	b	LBB0_2249
LBB0_2141:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2124]
	tbz	w8, #31, LBB0_2143
; %bb.2142:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2144]
	cmp	w8, #255
	b.eq	LBB0_2180
	b	LBB0_2209
LBB0_2143:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2148]
	cmp	w8, #255
	b.ne	LBB0_2173
; %bb.2144:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2136]
	ldr	w9, [sp, #2132]
	orr	w8, w8, w9
	cbz	w8, LBB0_2172
; %bb.2145:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2160]
	ldr	w9, [sp, #2156]
	str	w8, [sp, #2476]
	str	w9, [sp, #2472]
	ldr	w8, [sp, #2476]
	str	w8, [sp, #2500]
	ldr	w8, [sp, #2500]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2468]
	ldr	w8, [sp, #2476]
	str	w8, [sp, #2496]
	ldr	w8, [sp, #2496]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2147
; %bb.2146:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2496]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2147:                              ; %float32_is_signaling_nan.exit72
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2464]
	ldr	w8, [sp, #2472]
	str	w8, [sp, #2492]
	ldr	w8, [sp, #2492]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2460]
	ldr	w8, [sp, #2472]
	str	w8, [sp, #2488]
	ldr	w8, [sp, #2488]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2149
; %bb.2148:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2488]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2149:                              ; %float32_is_signaling_nan.exit71
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2456]
	ldr	w8, [sp, #2476]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2476]
	ldr	w8, [sp, #2472]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2472]
	ldr	w8, [sp, #2464]
	ldr	w9, [sp, #2456]
	orr	w8, w8, w9
	cbz	w8, LBB0_2151
; %bb.2150:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2484]
	ldr	w8, [sp, #2484]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2151:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2464]
	cbz	w8, LBB0_2158
; %bb.2152:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2456]
	cbz	w8, LBB0_2154
; %bb.2153:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2162
LBB0_2154:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2460]
	cbz	w8, LBB0_2156
; %bb.2155:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2472]
	b	LBB0_2157
LBB0_2156:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2476]
LBB0_2157:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2480]
	b	LBB0_2171
LBB0_2158:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2468]
	cbz	w8, LBB0_2170
; %bb.2159:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2456]
	ldr	w9, [sp, #2460]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2161
; %bb.2160:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2476]
	str	w8, [sp, #2480]
	b	LBB0_2171
LBB0_2161:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2162
LBB0_2162:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2476]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2472]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2164
; %bb.2163:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2472]
	str	w8, [sp, #2480]
	b	LBB0_2171
LBB0_2164:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2472]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2476]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2166
; %bb.2165:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2476]
	str	w8, [sp, #2480]
	b	LBB0_2171
LBB0_2166:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2476]
	ldr	w9, [sp, #2472]
	cmp	w8, w9
	b.hs	LBB0_2168
; %bb.2167:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2476]
	b	LBB0_2169
LBB0_2168:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2472]
LBB0_2169:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2480]
	b	LBB0_2171
LBB0_2170:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2472]
	str	w8, [sp, #2480]
LBB0_2171:                              ; %propagateFloat32NaN.exit70
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2480]
	str	w8, [sp, #2164]
	b	LBB0_2302
LBB0_2172:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2452]
	ldr	w8, [sp, #2452]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #2164]
	b	LBB0_2302
LBB0_2173:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2148]
	cbnz	w8, LBB0_2175
; %bb.2174:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #2148]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #2144]
LBB0_2175:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2132]
	ldr	w9, [sp, #2136]
	cmp	w8, w9
	b.hs	LBB0_2177
; %bb.2176:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2259
LBB0_2177:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2136]
	ldr	w9, [sp, #2132]
	cmp	w8, w9
	b.hs	LBB0_2179
; %bb.2178:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2219
LBB0_2179:                              ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2448]
	str	wzr, [sp, #2444]
	str	wzr, [sp, #2440]
	ldr	w8, [sp, #2448]
	ldr	w9, [sp, #2444]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2440]
	add	w8, w8, w9
	str	w8, [sp, #2164]
	b	LBB0_2302
LBB0_2180:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2132]
	cbz	w8, LBB0_2208
; %bb.2181:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2160]
	ldr	w9, [sp, #2156]
	str	w8, [sp, #2412]
	str	w9, [sp, #2408]
	ldr	w8, [sp, #2412]
	str	w8, [sp, #2436]
	ldr	w8, [sp, #2436]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2404]
	ldr	w8, [sp, #2412]
	str	w8, [sp, #2432]
	ldr	w8, [sp, #2432]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2183
; %bb.2182:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2432]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2183:                              ; %float32_is_signaling_nan.exit69
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2400]
	ldr	w8, [sp, #2408]
	str	w8, [sp, #2428]
	ldr	w8, [sp, #2428]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2396]
	ldr	w8, [sp, #2408]
	str	w8, [sp, #2424]
	ldr	w8, [sp, #2424]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2185
; %bb.2184:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2424]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2185:                              ; %float32_is_signaling_nan.exit68
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2392]
	ldr	w8, [sp, #2412]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2412]
	ldr	w8, [sp, #2408]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2408]
	ldr	w8, [sp, #2400]
	ldr	w9, [sp, #2392]
	orr	w8, w8, w9
	cbz	w8, LBB0_2187
; %bb.2186:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2420]
	ldr	w8, [sp, #2420]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2187:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2400]
	cbz	w8, LBB0_2194
; %bb.2188:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2392]
	cbz	w8, LBB0_2190
; %bb.2189:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2198
LBB0_2190:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2396]
	cbz	w8, LBB0_2192
; %bb.2191:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2408]
	b	LBB0_2193
LBB0_2192:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2412]
LBB0_2193:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2416]
	b	LBB0_2207
LBB0_2194:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2404]
	cbz	w8, LBB0_2206
; %bb.2195:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2392]
	ldr	w9, [sp, #2396]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2197
; %bb.2196:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2412]
	str	w8, [sp, #2416]
	b	LBB0_2207
LBB0_2197:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2198
LBB0_2198:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2412]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2408]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2200
; %bb.2199:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2408]
	str	w8, [sp, #2416]
	b	LBB0_2207
LBB0_2200:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2408]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2412]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2202
; %bb.2201:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2412]
	str	w8, [sp, #2416]
	b	LBB0_2207
LBB0_2202:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2412]
	ldr	w9, [sp, #2408]
	cmp	w8, w9
	b.hs	LBB0_2204
; %bb.2203:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2412]
	b	LBB0_2205
LBB0_2204:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2408]
LBB0_2205:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2416]
	b	LBB0_2207
LBB0_2206:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2408]
	str	w8, [sp, #2416]
LBB0_2207:                              ; %propagateFloat32NaN.exit67
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2416]
	str	w8, [sp, #2164]
	b	LBB0_2302
LBB0_2208:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2152]
	eor	w8, w8, #0x1
	str	w8, [sp, #2388]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2384]
	str	wzr, [sp, #2380]
	ldr	w8, [sp, #2388]
	ldr	w9, [sp, #2384]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2380]
	add	w8, w8, w9
	str	w8, [sp, #2164]
	b	LBB0_2302
LBB0_2209:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2148]
	cbnz	w8, LBB0_2211
; %bb.2210:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2124]
	add	w8, w8, #1
	str	w8, [sp, #2124]
	b	LBB0_2212
LBB0_2211:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2136]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2136]
LBB0_2212:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2136]
	ldr	w9, [sp, #2124]
	neg	w9, w9
	str	w8, [sp, #2376]
	str	w9, [sp, #2372]
	add	x8, sp, #2136
	str	x8, [x19, #2160]
	ldr	w8, [sp, #2372]
	cbnz	w8, LBB0_2214
; %bb.2213:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2376]
	str	w8, [sp, #2356]
	b	LBB0_2218
LBB0_2214:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2372]
	cmp	w8, #32
	b.ge	LBB0_2216
; %bb.2215:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2376]
	ldr	w9, [sp, #2372]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2376]
	ldr	w10, [sp, #2372]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2356]
	b	LBB0_2217
LBB0_2216:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2376]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2356]
LBB0_2217:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2218
LBB0_2218:                              ; %shift32RightJamming.exit66
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2356]
	ldr	x9, [x19, #2160]
	str	w8, [x9]
	ldr	w8, [sp, #2132]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2132]
LBB0_2219:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2132]
	ldr	w9, [sp, #2136]
	sub	w8, w8, w9
	str	w8, [sp, #2128]
	ldr	w8, [sp, #2144]
	str	w8, [sp, #2140]
	ldr	w8, [sp, #2152]
	eor	w8, w8, #0x1
	str	w8, [sp, #2152]
	b	LBB0_2260
LBB0_2220:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2136]
	cbz	w8, LBB0_2248
; %bb.2221:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2160]
	ldr	w9, [sp, #2156]
	str	w8, [sp, #2328]
	str	w9, [sp, #2324]
	ldr	w8, [sp, #2328]
	str	w8, [sp, #2352]
	ldr	w8, [sp, #2352]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2320]
	ldr	w8, [sp, #2328]
	str	w8, [sp, #2348]
	ldr	w8, [sp, #2348]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2223
; %bb.2222:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2348]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2223:                              ; %float32_is_signaling_nan.exit65
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2316]
	ldr	w8, [sp, #2324]
	str	w8, [sp, #2344]
	ldr	w8, [sp, #2344]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2312]
	ldr	w8, [sp, #2324]
	str	w8, [sp, #2340]
	ldr	w8, [sp, #2340]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2225
; %bb.2224:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2340]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2225:                              ; %float32_is_signaling_nan.exit64
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2308]
	ldr	w8, [sp, #2328]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2328]
	ldr	w8, [sp, #2324]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2324]
	ldr	w8, [sp, #2316]
	ldr	w9, [sp, #2308]
	orr	w8, w8, w9
	cbz	w8, LBB0_2227
; %bb.2226:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2336]
	ldr	w8, [sp, #2336]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2227:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2316]
	cbz	w8, LBB0_2234
; %bb.2228:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2308]
	cbz	w8, LBB0_2230
; %bb.2229:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2238
LBB0_2230:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2312]
	cbz	w8, LBB0_2232
; %bb.2231:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2324]
	b	LBB0_2233
LBB0_2232:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2328]
LBB0_2233:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2332]
	b	LBB0_2247
LBB0_2234:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2320]
	cbz	w8, LBB0_2246
; %bb.2235:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2308]
	ldr	w9, [sp, #2312]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2237
; %bb.2236:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2328]
	str	w8, [sp, #2332]
	b	LBB0_2247
LBB0_2237:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2238
LBB0_2238:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2328]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2324]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2240
; %bb.2239:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2324]
	str	w8, [sp, #2332]
	b	LBB0_2247
LBB0_2240:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2324]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2328]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2242
; %bb.2241:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2328]
	str	w8, [sp, #2332]
	b	LBB0_2247
LBB0_2242:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2328]
	ldr	w9, [sp, #2324]
	cmp	w8, w9
	b.hs	LBB0_2244
; %bb.2243:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2328]
	b	LBB0_2245
LBB0_2244:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2324]
LBB0_2245:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2332]
	b	LBB0_2247
LBB0_2246:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2324]
	str	w8, [sp, #2332]
LBB0_2247:                              ; %propagateFloat32NaN.exit63
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2332]
	str	w8, [sp, #2164]
	b	LBB0_2302
LBB0_2248:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2160]
	str	w8, [sp, #2164]
	b	LBB0_2302
LBB0_2249:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2144]
	cbnz	w8, LBB0_2251
; %bb.2250:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2124]
	sub	w8, w8, #1
	str	w8, [sp, #2124]
	b	LBB0_2252
LBB0_2251:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2132]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2132]
LBB0_2252:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2132]
	ldr	w9, [sp, #2124]
	str	w8, [sp, #2304]
	str	w9, [sp, #2300]
	add	x8, sp, #2132
	str	x8, [x19, #2088]
	ldr	w8, [sp, #2300]
	cbnz	w8, LBB0_2254
; %bb.2253:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2304]
	str	w8, [sp, #2284]
	b	LBB0_2258
LBB0_2254:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2300]
	cmp	w8, #32
	b.ge	LBB0_2256
; %bb.2255:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2304]
	ldr	w9, [sp, #2300]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2304]
	ldr	w10, [sp, #2300]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2284]
	b	LBB0_2257
LBB0_2256:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2304]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2284]
LBB0_2257:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2258
LBB0_2258:                              ; %shift32RightJamming.exit62
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2284]
	ldr	x9, [x19, #2088]
	str	w8, [x9]
	ldr	w8, [sp, #2136]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2136]
LBB0_2259:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2136]
	ldr	w9, [sp, #2132]
	sub	w8, w8, w9
	str	w8, [sp, #2128]
	ldr	w8, [sp, #2148]
	str	w8, [sp, #2140]
LBB0_2260:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2140]
	sub	w8, w8, #1
	str	w8, [sp, #2140]
	ldr	w8, [sp, #2152]
	ldr	w9, [sp, #2140]
	ldr	w10, [sp, #2128]
	str	w8, [sp, #2180]
	str	w9, [sp, #2176]
	str	w10, [sp, #2172]
	ldr	w8, [sp, #2172]
	str	w8, [sp, #2280]
	str	wzr, [sp, #2276]
	ldr	w8, [sp, #2280]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_2262
; %bb.2261:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2276]
	add	w8, w8, #16
	str	w8, [sp, #2276]
	ldr	w8, [sp, #2280]
	lsl	w8, w8, #16
	str	w8, [sp, #2280]
LBB0_2262:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2280]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_2264
; %bb.2263:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2276]
	add	w8, w8, #8
	str	w8, [sp, #2276]
	ldr	w8, [sp, #2280]
	lsl	w8, w8, #8
	str	w8, [sp, #2280]
LBB0_2264:                              ; %countLeadingZeros32.exit61
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2280]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #2276]
	add	w8, w9, w8
	str	w8, [sp, #2276]
	ldr	w8, [sp, #2276]
	sub	w8, w8, #1
	str	w8, [sp, #2168]
	ldr	w8, [sp, #2180]
	ldr	w9, [sp, #2176]
	ldr	w10, [sp, #2168]
	sub	w9, w9, w10
	ldr	w10, [sp, #2172]
	ldr	w11, [sp, #2168]
	lsl	w10, w10, w11
	str	w8, [sp, #2212]
	str	w9, [sp, #2208]
	str	w10, [sp, #2204]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #2200]
	ldr	w8, [sp, #2200]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2196]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #2192]
	ldr	w8, [sp, #2196]
	cbnz	w8, LBB0_2276
; %bb.2265:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2200]
	cmp	w8, #1
	b.ne	LBB0_2267
; %bb.2266:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #2192]
	b	LBB0_2275
LBB0_2267:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #2192]
	ldr	w8, [sp, #2212]
	cbz	w8, LBB0_2271
; %bb.2268:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2200]
	cmp	w8, #3
	b.ne	LBB0_2270
; %bb.2269:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #2192]
LBB0_2270:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2274
LBB0_2271:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2200]
	cmp	w8, #2
	b.ne	LBB0_2273
; %bb.2272:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #2192]
LBB0_2273:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2274
LBB0_2274:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2275
LBB0_2275:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2276
LBB0_2276:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2204]
	and	w8, w8, #0x7f
	str	w8, [sp, #2188]
	ldr	w8, [sp, #2208]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_2296
; %bb.2277:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2208]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_2280
; %bb.2278:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2208]
	cmp	w8, #253
	b.ne	LBB0_2281
; %bb.2279:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2204]
	ldr	w9, [sp, #2192]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_2281
LBB0_2280:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #2272]
	ldr	w8, [sp, #2272]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #2212]
	str	w8, [sp, #2268]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2264]
	str	wzr, [sp, #2260]
	ldr	w8, [sp, #2268]
	ldr	w9, [sp, #2264]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2260]
	add	w8, w8, w9
	ldr	w9, [sp, #2192]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #2216]
	b	LBB0_2301
LBB0_2281:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2208]
	tbz	w8, #31, LBB0_2295
; %bb.2282:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_2285
; %bb.2283:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #2208]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_2285
; %bb.2284:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2204]
	ldr	w9, [sp, #2192]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_2285:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2184]
	ldr	w8, [sp, #2204]
	ldr	w9, [sp, #2208]
	neg	w9, w9
	str	w8, [sp, #2256]
	str	w9, [sp, #2252]
	add	x8, sp, #2204
	str	x8, [x19, #2040]
	ldr	w8, [sp, #2252]
	cbnz	w8, LBB0_2287
; %bb.2286:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2256]
	str	w8, [sp, #2236]
	b	LBB0_2291
LBB0_2287:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2252]
	cmp	w8, #32
	b.ge	LBB0_2289
; %bb.2288:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2256]
	ldr	w9, [sp, #2252]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2256]
	ldr	w10, [sp, #2252]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2236]
	b	LBB0_2290
LBB0_2289:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2256]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2236]
LBB0_2290:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2291
LBB0_2291:                              ; %shift32RightJamming.exit60
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2236]
	ldr	x9, [x19, #2040]
	str	w8, [x9]
	str	wzr, [sp, #2208]
	ldr	w8, [sp, #2204]
	and	w8, w8, #0x7f
	str	w8, [sp, #2188]
	ldr	w8, [sp, #2184]
	cbz	w8, LBB0_2294
; %bb.2292:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2188]
	cbz	w8, LBB0_2294
; %bb.2293:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #2232]
	ldr	w8, [sp, #2232]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2294:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2295
LBB0_2295:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2296
LBB0_2296:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2188]
	cbz	w8, LBB0_2298
; %bb.2297:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2298:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2204]
	ldr	w9, [sp, #2192]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #2204]
	ldr	w8, [sp, #2188]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #2196]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #2204]
	and	w8, w9, w8
	str	w8, [sp, #2204]
	ldr	w8, [sp, #2204]
	cbnz	w8, LBB0_2300
; %bb.2299:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #2208]
LBB0_2300:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2212]
	ldr	w9, [sp, #2208]
	ldr	w10, [sp, #2204]
	str	w8, [sp, #2228]
	str	w9, [sp, #2224]
	str	w10, [sp, #2220]
	ldr	w8, [sp, #2228]
	ldr	w9, [sp, #2224]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2220]
	add	w8, w8, w9
	str	w8, [sp, #2216]
LBB0_2301:                              ; %roundAndPackFloat32.exit59
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2216]
	str	w8, [sp, #2164]
LBB0_2302:                              ; %subFloat32Sigs.exit58
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2164]
	str	w8, [sp, #1760]
	b	LBB0_2460
LBB0_2303:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1756]
	ldr	w9, [sp, #1752]
	ldr	w10, [sp, #1748]
	str	w8, [sp, #1800]
	str	w9, [sp, #1796]
	str	w10, [sp, #1792]
	ldr	w8, [sp, #1800]
	str	w8, [sp, #2120]
	ldr	w8, [sp, #2120]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1776]
	ldr	w8, [sp, #1800]
	str	w8, [sp, #2116]
	ldr	w8, [sp, #2116]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1788]
	ldr	w8, [sp, #1796]
	str	w8, [sp, #2112]
	ldr	w8, [sp, #2112]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1772]
	ldr	w8, [sp, #1796]
	str	w8, [sp, #2108]
	ldr	w8, [sp, #2108]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1784]
	ldr	w8, [sp, #1788]
	ldr	w9, [sp, #1784]
	sub	w8, w8, w9
	str	w8, [sp, #1764]
	ldr	w8, [sp, #1776]
	lsl	w8, w8, #6
	str	w8, [sp, #1776]
	ldr	w8, [sp, #1772]
	lsl	w8, w8, #6
	str	w8, [sp, #1772]
	ldr	w8, [sp, #1764]
	cmp	wzr, w8
	b.ge	LBB0_2344
; %bb.2304:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1788]
	cmp	w8, #255
	b.ne	LBB0_2334
; %bb.2305:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1776]
	cbz	w8, LBB0_2333
; %bb.2306:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1800]
	ldr	w9, [sp, #1796]
	str	w8, [sp, #2080]
	str	w9, [sp, #2076]
	ldr	w8, [sp, #2080]
	str	w8, [sp, #2104]
	ldr	w8, [sp, #2104]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2072]
	ldr	w8, [sp, #2080]
	str	w8, [sp, #2100]
	ldr	w8, [sp, #2100]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2308
; %bb.2307:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2100]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2308:                              ; %float32_is_signaling_nan.exit57
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2068]
	ldr	w8, [sp, #2076]
	str	w8, [sp, #2096]
	ldr	w8, [sp, #2096]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2064]
	ldr	w8, [sp, #2076]
	str	w8, [sp, #2092]
	ldr	w8, [sp, #2092]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2310
; %bb.2309:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2092]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2310:                              ; %float32_is_signaling_nan.exit56
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #2060]
	ldr	w8, [sp, #2080]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2080]
	ldr	w8, [sp, #2076]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2076]
	ldr	w8, [sp, #2068]
	ldr	w9, [sp, #2060]
	orr	w8, w8, w9
	cbz	w8, LBB0_2312
; %bb.2311:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2088]
	ldr	w8, [sp, #2088]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2312:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2068]
	cbz	w8, LBB0_2319
; %bb.2313:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2060]
	cbz	w8, LBB0_2315
; %bb.2314:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2323
LBB0_2315:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2064]
	cbz	w8, LBB0_2317
; %bb.2316:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2076]
	b	LBB0_2318
LBB0_2317:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2080]
LBB0_2318:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2084]
	b	LBB0_2332
LBB0_2319:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2072]
	cbz	w8, LBB0_2331
; %bb.2320:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2060]
	ldr	w9, [sp, #2064]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2322
; %bb.2321:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2080]
	str	w8, [sp, #2084]
	b	LBB0_2332
LBB0_2322:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2323
LBB0_2323:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2080]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2076]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2325
; %bb.2324:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2076]
	str	w8, [sp, #2084]
	b	LBB0_2332
LBB0_2325:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2076]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2080]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2327
; %bb.2326:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2080]
	str	w8, [sp, #2084]
	b	LBB0_2332
LBB0_2327:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2080]
	ldr	w9, [sp, #2076]
	cmp	w8, w9
	b.hs	LBB0_2329
; %bb.2328:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2080]
	b	LBB0_2330
LBB0_2329:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2076]
LBB0_2330:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2084]
	b	LBB0_2332
LBB0_2331:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2076]
	str	w8, [sp, #2084]
LBB0_2332:                              ; %propagateFloat32NaN.exit55
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2084]
	str	w8, [sp, #1804]
	b	LBB0_2459
LBB0_2333:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1800]
	str	w8, [sp, #1804]
	b	LBB0_2459
LBB0_2334:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1784]
	cbnz	w8, LBB0_2336
; %bb.2335:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1764]
	sub	w8, w8, #1
	str	w8, [sp, #1764]
	b	LBB0_2337
LBB0_2336:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1772]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1772]
LBB0_2337:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1772]
	ldr	w9, [sp, #1764]
	str	w8, [sp, #2056]
	str	w9, [sp, #2052]
	add	x8, sp, #1772
	str	x8, [x19, #1840]
	ldr	w8, [sp, #2052]
	cbnz	w8, LBB0_2339
; %bb.2338:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2056]
	str	w8, [sp, #2036]
	b	LBB0_2343
LBB0_2339:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2052]
	cmp	w8, #32
	b.ge	LBB0_2341
; %bb.2340:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2056]
	ldr	w9, [sp, #2052]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2056]
	ldr	w10, [sp, #2052]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2036]
	b	LBB0_2342
LBB0_2341:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2056]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2036]
LBB0_2342:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2343
LBB0_2343:                              ; %shift32RightJamming.exit54
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2036]
	ldr	x9, [x19, #1840]
	str	w8, [x9]
	ldr	w8, [sp, #1788]
	str	w8, [sp, #1780]
	b	LBB0_2418
LBB0_2344:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1764]
	tbz	w8, #31, LBB0_2385
; %bb.2345:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1784]
	cmp	w8, #255
	b.ne	LBB0_2375
; %bb.2346:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1772]
	cbz	w8, LBB0_2374
; %bb.2347:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1800]
	ldr	w9, [sp, #1796]
	str	w8, [sp, #2008]
	str	w9, [sp, #2004]
	ldr	w8, [sp, #2008]
	str	w8, [sp, #2032]
	ldr	w8, [sp, #2032]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2000]
	ldr	w8, [sp, #2008]
	str	w8, [sp, #2028]
	ldr	w8, [sp, #2028]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2349
; %bb.2348:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2028]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2349:                              ; %float32_is_signaling_nan.exit53
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1996]
	ldr	w8, [sp, #2004]
	str	w8, [sp, #2024]
	ldr	w8, [sp, #2024]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1992]
	ldr	w8, [sp, #2004]
	str	w8, [sp, #2020]
	ldr	w8, [sp, #2020]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2351
; %bb.2350:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2020]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2351:                              ; %float32_is_signaling_nan.exit52
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1988]
	ldr	w8, [sp, #2008]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2008]
	ldr	w8, [sp, #2004]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2004]
	ldr	w8, [sp, #1996]
	ldr	w9, [sp, #1988]
	orr	w8, w8, w9
	cbz	w8, LBB0_2353
; %bb.2352:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2016]
	ldr	w8, [sp, #2016]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2353:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1996]
	cbz	w8, LBB0_2360
; %bb.2354:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1988]
	cbz	w8, LBB0_2356
; %bb.2355:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2364
LBB0_2356:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1992]
	cbz	w8, LBB0_2358
; %bb.2357:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2004]
	b	LBB0_2359
LBB0_2358:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2008]
LBB0_2359:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2012]
	b	LBB0_2373
LBB0_2360:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2000]
	cbz	w8, LBB0_2372
; %bb.2361:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1988]
	ldr	w9, [sp, #1992]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2363
; %bb.2362:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2008]
	str	w8, [sp, #2012]
	b	LBB0_2373
LBB0_2363:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2364
LBB0_2364:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2008]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2004]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2366
; %bb.2365:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2004]
	str	w8, [sp, #2012]
	b	LBB0_2373
LBB0_2366:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2004]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2008]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2368
; %bb.2367:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2008]
	str	w8, [sp, #2012]
	b	LBB0_2373
LBB0_2368:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2008]
	ldr	w9, [sp, #2004]
	cmp	w8, w9
	b.hs	LBB0_2370
; %bb.2369:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2008]
	b	LBB0_2371
LBB0_2370:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2004]
LBB0_2371:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #2012]
	b	LBB0_2373
LBB0_2372:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2004]
	str	w8, [sp, #2012]
LBB0_2373:                              ; %propagateFloat32NaN.exit51
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #2012]
	str	w8, [sp, #1804]
	b	LBB0_2459
LBB0_2374:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1792]
	str	w8, [sp, #1984]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1980]
	str	wzr, [sp, #1976]
	ldr	w8, [sp, #1984]
	ldr	w9, [sp, #1980]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1976]
	add	w8, w8, w9
	str	w8, [sp, #1804]
	b	LBB0_2459
LBB0_2375:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1788]
	cbnz	w8, LBB0_2377
; %bb.2376:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1764]
	add	w8, w8, #1
	str	w8, [sp, #1764]
	b	LBB0_2378
LBB0_2377:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1776]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1776]
LBB0_2378:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1776]
	ldr	w9, [sp, #1764]
	neg	w9, w9
	str	w8, [sp, #1972]
	str	w9, [sp, #1968]
	add	x8, sp, #1776
	str	x8, [x19, #1760]
	ldr	w8, [sp, #1968]
	cbnz	w8, LBB0_2380
; %bb.2379:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1972]
	str	w8, [sp, #1956]
	b	LBB0_2384
LBB0_2380:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1968]
	cmp	w8, #32
	b.ge	LBB0_2382
; %bb.2381:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1972]
	ldr	w9, [sp, #1968]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1972]
	ldr	w10, [sp, #1968]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1956]
	b	LBB0_2383
LBB0_2382:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1972]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1956]
LBB0_2383:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2384
LBB0_2384:                              ; %shift32RightJamming.exit50
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1956]
	ldr	x9, [x19, #1760]
	str	w8, [x9]
	ldr	w8, [sp, #1784]
	str	w8, [sp, #1780]
	b	LBB0_2418
LBB0_2385:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1788]
	cmp	w8, #255
	b.ne	LBB0_2415
; %bb.2386:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1776]
	ldr	w9, [sp, #1772]
	orr	w8, w8, w9
	cbz	w8, LBB0_2414
; %bb.2387:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1800]
	ldr	w9, [sp, #1796]
	str	w8, [sp, #1928]
	str	w9, [sp, #1924]
	ldr	w8, [sp, #1928]
	str	w8, [sp, #1952]
	ldr	w8, [sp, #1952]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1920]
	ldr	w8, [sp, #1928]
	str	w8, [sp, #1948]
	ldr	w8, [sp, #1948]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2389
; %bb.2388:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1948]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2389:                              ; %float32_is_signaling_nan.exit49
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1916]
	ldr	w8, [sp, #1924]
	str	w8, [sp, #1944]
	ldr	w8, [sp, #1944]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1912]
	ldr	w8, [sp, #1924]
	str	w8, [sp, #1940]
	ldr	w8, [sp, #1940]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2391
; %bb.2390:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1940]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2391:                              ; %float32_is_signaling_nan.exit48
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1908]
	ldr	w8, [sp, #1928]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1928]
	ldr	w8, [sp, #1924]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1924]
	ldr	w8, [sp, #1916]
	ldr	w9, [sp, #1908]
	orr	w8, w8, w9
	cbz	w8, LBB0_2393
; %bb.2392:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1936]
	ldr	w8, [sp, #1936]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2393:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1916]
	cbz	w8, LBB0_2400
; %bb.2394:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1908]
	cbz	w8, LBB0_2396
; %bb.2395:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2404
LBB0_2396:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1912]
	cbz	w8, LBB0_2398
; %bb.2397:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1924]
	b	LBB0_2399
LBB0_2398:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1928]
LBB0_2399:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1932]
	b	LBB0_2413
LBB0_2400:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1920]
	cbz	w8, LBB0_2412
; %bb.2401:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1908]
	ldr	w9, [sp, #1912]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2403
; %bb.2402:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1928]
	str	w8, [sp, #1932]
	b	LBB0_2413
LBB0_2403:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2404
LBB0_2404:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1928]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1924]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2406
; %bb.2405:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1924]
	str	w8, [sp, #1932]
	b	LBB0_2413
LBB0_2406:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1924]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1928]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2408
; %bb.2407:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1928]
	str	w8, [sp, #1932]
	b	LBB0_2413
LBB0_2408:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1928]
	ldr	w9, [sp, #1924]
	cmp	w8, w9
	b.hs	LBB0_2410
; %bb.2409:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1928]
	b	LBB0_2411
LBB0_2410:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1924]
LBB0_2411:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1932]
	b	LBB0_2413
LBB0_2412:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1924]
	str	w8, [sp, #1932]
LBB0_2413:                              ; %propagateFloat32NaN.exit47
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1932]
	str	w8, [sp, #1804]
	b	LBB0_2459
LBB0_2414:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1800]
	str	w8, [sp, #1804]
	b	LBB0_2459
LBB0_2415:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1788]
	cbnz	w8, LBB0_2417
; %bb.2416:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1792]
	ldr	w9, [sp, #1776]
	ldr	w10, [sp, #1772]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #1904]
	str	wzr, [sp, #1900]
	str	w9, [sp, #1896]
	ldr	w8, [sp, #1904]
	ldr	w9, [sp, #1900]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1896]
	add	w8, w8, w9
	str	w8, [sp, #1804]
	b	LBB0_2459
LBB0_2417:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1776]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #1772]
	add	w8, w8, w9
	str	w8, [sp, #1768]
	ldr	w8, [sp, #1788]
	str	w8, [sp, #1780]
	b	LBB0_2421
LBB0_2418:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1776]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1776]
	ldr	w8, [sp, #1776]
	ldr	w9, [sp, #1772]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #1768]
	ldr	w8, [sp, #1780]
	sub	w8, w8, #1
	str	w8, [sp, #1780]
	ldr	w8, [sp, #1768]
	tbz	w8, #31, LBB0_2420
; %bb.2419:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1776]
	ldr	w9, [sp, #1772]
	add	w8, w8, w9
	str	w8, [sp, #1768]
	ldr	w8, [sp, #1780]
	add	w8, w8, #1
	str	w8, [sp, #1780]
LBB0_2420:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2421
LBB0_2421:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1792]
	ldr	w9, [sp, #1780]
	ldr	w10, [sp, #1768]
	str	w8, [sp, #1836]
	str	w9, [sp, #1832]
	str	w10, [sp, #1828]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1824]
	ldr	w8, [sp, #1824]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1820]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1816]
	ldr	w8, [sp, #1820]
	cbnz	w8, LBB0_2433
; %bb.2422:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1824]
	cmp	w8, #1
	b.ne	LBB0_2424
; %bb.2423:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1816]
	b	LBB0_2432
LBB0_2424:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1816]
	ldr	w8, [sp, #1836]
	cbz	w8, LBB0_2428
; %bb.2425:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1824]
	cmp	w8, #3
	b.ne	LBB0_2427
; %bb.2426:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1816]
LBB0_2427:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2431
LBB0_2428:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1824]
	cmp	w8, #2
	b.ne	LBB0_2430
; %bb.2429:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1816]
LBB0_2430:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2431
LBB0_2431:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2432
LBB0_2432:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2433
LBB0_2433:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1828]
	and	w8, w8, #0x7f
	str	w8, [sp, #1812]
	ldr	w8, [sp, #1832]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_2453
; %bb.2434:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1832]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_2437
; %bb.2435:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1832]
	cmp	w8, #253
	b.ne	LBB0_2438
; %bb.2436:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1828]
	ldr	w9, [sp, #1816]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_2438
LBB0_2437:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1892]
	ldr	w8, [sp, #1892]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1836]
	str	w8, [sp, #1888]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1884]
	str	wzr, [sp, #1880]
	ldr	w8, [sp, #1888]
	ldr	w9, [sp, #1884]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1880]
	add	w8, w8, w9
	ldr	w9, [sp, #1816]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1840]
	b	LBB0_2458
LBB0_2438:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1832]
	tbz	w8, #31, LBB0_2452
; %bb.2439:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_2442
; %bb.2440:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #1832]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_2442
; %bb.2441:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1828]
	ldr	w9, [sp, #1816]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_2442:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1808]
	ldr	w8, [sp, #1828]
	ldr	w9, [sp, #1832]
	neg	w9, w9
	str	w8, [sp, #1876]
	str	w9, [sp, #1872]
	add	x8, sp, #1828
	str	x8, [x19, #1664]
	ldr	w8, [sp, #1872]
	cbnz	w8, LBB0_2444
; %bb.2443:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1876]
	str	w8, [sp, #1860]
	b	LBB0_2448
LBB0_2444:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1872]
	cmp	w8, #32
	b.ge	LBB0_2446
; %bb.2445:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1876]
	ldr	w9, [sp, #1872]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1876]
	ldr	w10, [sp, #1872]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1860]
	b	LBB0_2447
LBB0_2446:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1876]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1860]
LBB0_2447:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2448
LBB0_2448:                              ; %shift32RightJamming.exit46
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1860]
	ldr	x9, [x19, #1664]
	str	w8, [x9]
	str	wzr, [sp, #1832]
	ldr	w8, [sp, #1828]
	and	w8, w8, #0x7f
	str	w8, [sp, #1812]
	ldr	w8, [sp, #1808]
	cbz	w8, LBB0_2451
; %bb.2449:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1812]
	cbz	w8, LBB0_2451
; %bb.2450:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1856]
	ldr	w8, [sp, #1856]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2451:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2452
LBB0_2452:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2453
LBB0_2453:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1812]
	cbz	w8, LBB0_2455
; %bb.2454:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2455:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1828]
	ldr	w9, [sp, #1816]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1828]
	ldr	w8, [sp, #1812]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1820]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1828]
	and	w8, w9, w8
	str	w8, [sp, #1828]
	ldr	w8, [sp, #1828]
	cbnz	w8, LBB0_2457
; %bb.2456:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1832]
LBB0_2457:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1836]
	ldr	w9, [sp, #1832]
	ldr	w10, [sp, #1828]
	str	w8, [sp, #1852]
	str	w9, [sp, #1848]
	str	w10, [sp, #1844]
	ldr	w8, [sp, #1852]
	ldr	w9, [sp, #1848]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1844]
	add	w8, w8, w9
	str	w8, [sp, #1840]
LBB0_2458:                              ; %roundAndPackFloat32.exit45
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1840]
	str	w8, [sp, #1804]
LBB0_2459:                              ; %addFloat32Sigs.exit44
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1804]
	str	w8, [sp, #1760]
LBB0_2460:                              ; %float32_sub.exit
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1760]
	fmov	s0, w8
	ldr	s1, [sp, #64]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #980]
	str	w9, [sp, #976]
	ldr	w8, [sp, #980]
	str	w8, [sp, #1740]
	ldr	w8, [sp, #1740]
	lsr	w8, w8, #31
	str	w8, [sp, #972]
	ldr	w8, [sp, #976]
	str	w8, [sp, #1736]
	ldr	w8, [sp, #1736]
	lsr	w8, w8, #31
	str	w8, [sp, #968]
	ldr	w8, [sp, #972]
	ldr	w9, [sp, #968]
	cmp	w8, w9
	b.ne	LBB0_2618
; %bb.2461:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #980]
	ldr	w9, [sp, #976]
	ldr	w10, [sp, #972]
	str	w8, [sp, #1416]
	str	w9, [sp, #1412]
	str	w10, [sp, #1408]
	ldr	w8, [sp, #1416]
	str	w8, [sp, #1732]
	ldr	w8, [sp, #1732]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1392]
	ldr	w8, [sp, #1416]
	str	w8, [sp, #1728]
	ldr	w8, [sp, #1728]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1404]
	ldr	w8, [sp, #1412]
	str	w8, [sp, #1724]
	ldr	w8, [sp, #1724]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1388]
	ldr	w8, [sp, #1412]
	str	w8, [sp, #1720]
	ldr	w8, [sp, #1720]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1400]
	ldr	w8, [sp, #1404]
	ldr	w9, [sp, #1400]
	sub	w8, w8, w9
	str	w8, [sp, #1380]
	ldr	w8, [sp, #1392]
	lsl	w8, w8, #6
	str	w8, [sp, #1392]
	ldr	w8, [sp, #1388]
	lsl	w8, w8, #6
	str	w8, [sp, #1388]
	ldr	w8, [sp, #1380]
	cmp	wzr, w8
	b.ge	LBB0_2502
; %bb.2462:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1404]
	cmp	w8, #255
	b.ne	LBB0_2492
; %bb.2463:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1392]
	cbz	w8, LBB0_2491
; %bb.2464:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1416]
	ldr	w9, [sp, #1412]
	str	w8, [sp, #1692]
	str	w9, [sp, #1688]
	ldr	w8, [sp, #1692]
	str	w8, [sp, #1716]
	ldr	w8, [sp, #1716]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1684]
	ldr	w8, [sp, #1692]
	str	w8, [sp, #1712]
	ldr	w8, [sp, #1712]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2466
; %bb.2465:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1712]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2466:                              ; %float32_is_signaling_nan.exit43
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1680]
	ldr	w8, [sp, #1688]
	str	w8, [sp, #1708]
	ldr	w8, [sp, #1708]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1676]
	ldr	w8, [sp, #1688]
	str	w8, [sp, #1704]
	ldr	w8, [sp, #1704]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2468
; %bb.2467:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1704]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2468:                              ; %float32_is_signaling_nan.exit42
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1672]
	ldr	w8, [sp, #1692]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1692]
	ldr	w8, [sp, #1688]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1688]
	ldr	w8, [sp, #1680]
	ldr	w9, [sp, #1672]
	orr	w8, w8, w9
	cbz	w8, LBB0_2470
; %bb.2469:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1700]
	ldr	w8, [sp, #1700]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2470:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1680]
	cbz	w8, LBB0_2477
; %bb.2471:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1672]
	cbz	w8, LBB0_2473
; %bb.2472:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2481
LBB0_2473:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1676]
	cbz	w8, LBB0_2475
; %bb.2474:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1688]
	b	LBB0_2476
LBB0_2475:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1692]
LBB0_2476:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1696]
	b	LBB0_2490
LBB0_2477:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1684]
	cbz	w8, LBB0_2489
; %bb.2478:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1672]
	ldr	w9, [sp, #1676]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2480
; %bb.2479:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1692]
	str	w8, [sp, #1696]
	b	LBB0_2490
LBB0_2480:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2481
LBB0_2481:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1692]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1688]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2483
; %bb.2482:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1688]
	str	w8, [sp, #1696]
	b	LBB0_2490
LBB0_2483:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1688]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1692]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2485
; %bb.2484:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1692]
	str	w8, [sp, #1696]
	b	LBB0_2490
LBB0_2485:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1692]
	ldr	w9, [sp, #1688]
	cmp	w8, w9
	b.hs	LBB0_2487
; %bb.2486:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1692]
	b	LBB0_2488
LBB0_2487:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1688]
LBB0_2488:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1696]
	b	LBB0_2490
LBB0_2489:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1688]
	str	w8, [sp, #1696]
LBB0_2490:                              ; %propagateFloat32NaN.exit41
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1696]
	str	w8, [sp, #1420]
	b	LBB0_2617
LBB0_2491:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1416]
	str	w8, [sp, #1420]
	b	LBB0_2617
LBB0_2492:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1400]
	cbnz	w8, LBB0_2494
; %bb.2493:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1380]
	sub	w8, w8, #1
	str	w8, [sp, #1380]
	b	LBB0_2495
LBB0_2494:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1388]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1388]
LBB0_2495:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1388]
	ldr	w9, [sp, #1380]
	str	w8, [sp, #1668]
	str	w9, [sp, #1664]
	add	x8, sp, #1388
	str	x8, [x19, #1456]
	ldr	w8, [sp, #1664]
	cbnz	w8, LBB0_2497
; %bb.2496:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1668]
	str	w8, [sp, #1652]
	b	LBB0_2501
LBB0_2497:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1664]
	cmp	w8, #32
	b.ge	LBB0_2499
; %bb.2498:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1668]
	ldr	w9, [sp, #1664]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1668]
	ldr	w10, [sp, #1664]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1652]
	b	LBB0_2500
LBB0_2499:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1668]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1652]
LBB0_2500:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2501
LBB0_2501:                              ; %shift32RightJamming.exit40
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1652]
	ldr	x9, [x19, #1456]
	str	w8, [x9]
	ldr	w8, [sp, #1404]
	str	w8, [sp, #1396]
	b	LBB0_2576
LBB0_2502:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1380]
	tbz	w8, #31, LBB0_2543
; %bb.2503:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1400]
	cmp	w8, #255
	b.ne	LBB0_2533
; %bb.2504:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1388]
	cbz	w8, LBB0_2532
; %bb.2505:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1416]
	ldr	w9, [sp, #1412]
	str	w8, [sp, #1624]
	str	w9, [sp, #1620]
	ldr	w8, [sp, #1624]
	str	w8, [sp, #1648]
	ldr	w8, [sp, #1648]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1616]
	ldr	w8, [sp, #1624]
	str	w8, [sp, #1644]
	ldr	w8, [sp, #1644]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2507
; %bb.2506:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1644]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2507:                              ; %float32_is_signaling_nan.exit39
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1612]
	ldr	w8, [sp, #1620]
	str	w8, [sp, #1640]
	ldr	w8, [sp, #1640]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1608]
	ldr	w8, [sp, #1620]
	str	w8, [sp, #1636]
	ldr	w8, [sp, #1636]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2509
; %bb.2508:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1636]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2509:                              ; %float32_is_signaling_nan.exit38
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1604]
	ldr	w8, [sp, #1624]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1624]
	ldr	w8, [sp, #1620]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1620]
	ldr	w8, [sp, #1612]
	ldr	w9, [sp, #1604]
	orr	w8, w8, w9
	cbz	w8, LBB0_2511
; %bb.2510:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1632]
	ldr	w8, [sp, #1632]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2511:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1612]
	cbz	w8, LBB0_2518
; %bb.2512:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1604]
	cbz	w8, LBB0_2514
; %bb.2513:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2522
LBB0_2514:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1608]
	cbz	w8, LBB0_2516
; %bb.2515:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1620]
	b	LBB0_2517
LBB0_2516:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1624]
LBB0_2517:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1628]
	b	LBB0_2531
LBB0_2518:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1616]
	cbz	w8, LBB0_2530
; %bb.2519:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1604]
	ldr	w9, [sp, #1608]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2521
; %bb.2520:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1624]
	str	w8, [sp, #1628]
	b	LBB0_2531
LBB0_2521:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2522
LBB0_2522:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1624]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1620]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2524
; %bb.2523:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1620]
	str	w8, [sp, #1628]
	b	LBB0_2531
LBB0_2524:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1620]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1624]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2526
; %bb.2525:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1624]
	str	w8, [sp, #1628]
	b	LBB0_2531
LBB0_2526:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1624]
	ldr	w9, [sp, #1620]
	cmp	w8, w9
	b.hs	LBB0_2528
; %bb.2527:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1624]
	b	LBB0_2529
LBB0_2528:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1620]
LBB0_2529:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1628]
	b	LBB0_2531
LBB0_2530:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1620]
	str	w8, [sp, #1628]
LBB0_2531:                              ; %propagateFloat32NaN.exit37
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1628]
	str	w8, [sp, #1420]
	b	LBB0_2617
LBB0_2532:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1408]
	str	w8, [sp, #1600]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1596]
	str	wzr, [sp, #1592]
	ldr	w8, [sp, #1600]
	ldr	w9, [sp, #1596]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1592]
	add	w8, w8, w9
	str	w8, [sp, #1420]
	b	LBB0_2617
LBB0_2533:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1404]
	cbnz	w8, LBB0_2535
; %bb.2534:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1380]
	add	w8, w8, #1
	str	w8, [sp, #1380]
	b	LBB0_2536
LBB0_2535:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1392]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1392]
LBB0_2536:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1392]
	ldr	w9, [sp, #1380]
	neg	w9, w9
	str	w8, [sp, #1588]
	str	w9, [sp, #1584]
	add	x8, sp, #1392
	str	x8, [x19, #1376]
	ldr	w8, [sp, #1584]
	cbnz	w8, LBB0_2538
; %bb.2537:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1588]
	str	w8, [sp, #1572]
	b	LBB0_2542
LBB0_2538:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1584]
	cmp	w8, #32
	b.ge	LBB0_2540
; %bb.2539:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1588]
	ldr	w9, [sp, #1584]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1588]
	ldr	w10, [sp, #1584]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1572]
	b	LBB0_2541
LBB0_2540:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1588]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1572]
LBB0_2541:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2542
LBB0_2542:                              ; %shift32RightJamming.exit36
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1572]
	ldr	x9, [x19, #1376]
	str	w8, [x9]
	ldr	w8, [sp, #1400]
	str	w8, [sp, #1396]
	b	LBB0_2576
LBB0_2543:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1404]
	cmp	w8, #255
	b.ne	LBB0_2573
; %bb.2544:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1392]
	ldr	w9, [sp, #1388]
	orr	w8, w8, w9
	cbz	w8, LBB0_2572
; %bb.2545:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1416]
	ldr	w9, [sp, #1412]
	str	w8, [sp, #1544]
	str	w9, [sp, #1540]
	ldr	w8, [sp, #1544]
	str	w8, [sp, #1568]
	ldr	w8, [sp, #1568]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1536]
	ldr	w8, [sp, #1544]
	str	w8, [sp, #1564]
	ldr	w8, [sp, #1564]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2547
; %bb.2546:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1564]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2547:                              ; %float32_is_signaling_nan.exit35
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1532]
	ldr	w8, [sp, #1540]
	str	w8, [sp, #1560]
	ldr	w8, [sp, #1560]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1528]
	ldr	w8, [sp, #1540]
	str	w8, [sp, #1556]
	ldr	w8, [sp, #1556]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2549
; %bb.2548:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1556]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2549:                              ; %float32_is_signaling_nan.exit34
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1524]
	ldr	w8, [sp, #1544]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1544]
	ldr	w8, [sp, #1540]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1540]
	ldr	w8, [sp, #1532]
	ldr	w9, [sp, #1524]
	orr	w8, w8, w9
	cbz	w8, LBB0_2551
; %bb.2550:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1552]
	ldr	w8, [sp, #1552]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2551:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1532]
	cbz	w8, LBB0_2558
; %bb.2552:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1524]
	cbz	w8, LBB0_2554
; %bb.2553:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2562
LBB0_2554:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1528]
	cbz	w8, LBB0_2556
; %bb.2555:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1540]
	b	LBB0_2557
LBB0_2556:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1544]
LBB0_2557:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1548]
	b	LBB0_2571
LBB0_2558:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1536]
	cbz	w8, LBB0_2570
; %bb.2559:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1524]
	ldr	w9, [sp, #1528]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2561
; %bb.2560:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1544]
	str	w8, [sp, #1548]
	b	LBB0_2571
LBB0_2561:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2562
LBB0_2562:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1544]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1540]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2564
; %bb.2563:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1540]
	str	w8, [sp, #1548]
	b	LBB0_2571
LBB0_2564:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1540]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1544]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2566
; %bb.2565:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1544]
	str	w8, [sp, #1548]
	b	LBB0_2571
LBB0_2566:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1544]
	ldr	w9, [sp, #1540]
	cmp	w8, w9
	b.hs	LBB0_2568
; %bb.2567:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1544]
	b	LBB0_2569
LBB0_2568:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1540]
LBB0_2569:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1548]
	b	LBB0_2571
LBB0_2570:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1540]
	str	w8, [sp, #1548]
LBB0_2571:                              ; %propagateFloat32NaN.exit33
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1548]
	str	w8, [sp, #1420]
	b	LBB0_2617
LBB0_2572:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1416]
	str	w8, [sp, #1420]
	b	LBB0_2617
LBB0_2573:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1404]
	cbnz	w8, LBB0_2575
; %bb.2574:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1408]
	ldr	w9, [sp, #1392]
	ldr	w10, [sp, #1388]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #1520]
	str	wzr, [sp, #1516]
	str	w9, [sp, #1512]
	ldr	w8, [sp, #1520]
	ldr	w9, [sp, #1516]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1512]
	add	w8, w8, w9
	str	w8, [sp, #1420]
	b	LBB0_2617
LBB0_2575:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1392]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #1388]
	add	w8, w8, w9
	str	w8, [sp, #1384]
	ldr	w8, [sp, #1404]
	str	w8, [sp, #1396]
	b	LBB0_2579
LBB0_2576:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1392]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1392]
	ldr	w8, [sp, #1392]
	ldr	w9, [sp, #1388]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #1384]
	ldr	w8, [sp, #1396]
	sub	w8, w8, #1
	str	w8, [sp, #1396]
	ldr	w8, [sp, #1384]
	tbz	w8, #31, LBB0_2578
; %bb.2577:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1392]
	ldr	w9, [sp, #1388]
	add	w8, w8, w9
	str	w8, [sp, #1384]
	ldr	w8, [sp, #1396]
	add	w8, w8, #1
	str	w8, [sp, #1396]
LBB0_2578:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2579
LBB0_2579:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1408]
	ldr	w9, [sp, #1396]
	ldr	w10, [sp, #1384]
	str	w8, [sp, #1452]
	str	w9, [sp, #1448]
	str	w10, [sp, #1444]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1440]
	ldr	w8, [sp, #1440]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1436]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1432]
	ldr	w8, [sp, #1436]
	cbnz	w8, LBB0_2591
; %bb.2580:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1440]
	cmp	w8, #1
	b.ne	LBB0_2582
; %bb.2581:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1432]
	b	LBB0_2590
LBB0_2582:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1432]
	ldr	w8, [sp, #1452]
	cbz	w8, LBB0_2586
; %bb.2583:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1440]
	cmp	w8, #3
	b.ne	LBB0_2585
; %bb.2584:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1432]
LBB0_2585:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2589
LBB0_2586:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1440]
	cmp	w8, #2
	b.ne	LBB0_2588
; %bb.2587:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1432]
LBB0_2588:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2589
LBB0_2589:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2590
LBB0_2590:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2591
LBB0_2591:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1444]
	and	w8, w8, #0x7f
	str	w8, [sp, #1428]
	ldr	w8, [sp, #1448]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_2611
; %bb.2592:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1448]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_2595
; %bb.2593:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1448]
	cmp	w8, #253
	b.ne	LBB0_2596
; %bb.2594:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1444]
	ldr	w9, [sp, #1432]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_2596
LBB0_2595:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1508]
	ldr	w8, [sp, #1508]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1452]
	str	w8, [sp, #1504]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1500]
	str	wzr, [sp, #1496]
	ldr	w8, [sp, #1504]
	ldr	w9, [sp, #1500]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1496]
	add	w8, w8, w9
	ldr	w9, [sp, #1432]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1456]
	b	LBB0_2616
LBB0_2596:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1448]
	tbz	w8, #31, LBB0_2610
; %bb.2597:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_2600
; %bb.2598:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #1448]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_2600
; %bb.2599:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1444]
	ldr	w9, [sp, #1432]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_2600:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1424]
	ldr	w8, [sp, #1444]
	ldr	w9, [sp, #1448]
	neg	w9, w9
	str	w8, [sp, #1492]
	str	w9, [sp, #1488]
	add	x8, sp, #1444
	str	x8, [x19, #1280]
	ldr	w8, [sp, #1488]
	cbnz	w8, LBB0_2602
; %bb.2601:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1492]
	str	w8, [sp, #1476]
	b	LBB0_2606
LBB0_2602:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1488]
	cmp	w8, #32
	b.ge	LBB0_2604
; %bb.2603:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1492]
	ldr	w9, [sp, #1488]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1492]
	ldr	w10, [sp, #1488]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1476]
	b	LBB0_2605
LBB0_2604:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1492]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1476]
LBB0_2605:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2606
LBB0_2606:                              ; %shift32RightJamming.exit32
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1476]
	ldr	x9, [x19, #1280]
	str	w8, [x9]
	str	wzr, [sp, #1448]
	ldr	w8, [sp, #1444]
	and	w8, w8, #0x7f
	str	w8, [sp, #1428]
	ldr	w8, [sp, #1424]
	cbz	w8, LBB0_2609
; %bb.2607:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1428]
	cbz	w8, LBB0_2609
; %bb.2608:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1472]
	ldr	w8, [sp, #1472]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2609:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2610
LBB0_2610:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2611
LBB0_2611:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1428]
	cbz	w8, LBB0_2613
; %bb.2612:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2613:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1444]
	ldr	w9, [sp, #1432]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1444]
	ldr	w8, [sp, #1428]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1436]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1444]
	and	w8, w9, w8
	str	w8, [sp, #1444]
	ldr	w8, [sp, #1444]
	cbnz	w8, LBB0_2615
; %bb.2614:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1448]
LBB0_2615:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1452]
	ldr	w9, [sp, #1448]
	ldr	w10, [sp, #1444]
	str	w8, [sp, #1468]
	str	w9, [sp, #1464]
	str	w10, [sp, #1460]
	ldr	w8, [sp, #1468]
	ldr	w9, [sp, #1464]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1460]
	add	w8, w8, w9
	str	w8, [sp, #1456]
LBB0_2616:                              ; %roundAndPackFloat32.exit31
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1456]
	str	w8, [sp, #1420]
LBB0_2617:                              ; %addFloat32Sigs.exit
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1420]
	str	w8, [sp, #984]
	b	LBB0_2782
LBB0_2618:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #980]
	ldr	w9, [sp, #976]
	ldr	w10, [sp, #972]
	str	w8, [sp, #1024]
	str	w9, [sp, #1020]
	str	w10, [sp, #1016]
	ldr	w8, [sp, #1024]
	str	w8, [sp, #1376]
	ldr	w8, [sp, #1376]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1000]
	ldr	w8, [sp, #1024]
	str	w8, [sp, #1372]
	ldr	w8, [sp, #1372]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1012]
	ldr	w8, [sp, #1020]
	str	w8, [sp, #1368]
	ldr	w8, [sp, #1368]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #996]
	ldr	w8, [sp, #1020]
	str	w8, [sp, #1364]
	ldr	w8, [sp, #1364]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1008]
	ldr	w8, [sp, #1012]
	ldr	w9, [sp, #1008]
	sub	w8, w8, w9
	str	w8, [sp, #988]
	ldr	w8, [sp, #1000]
	lsl	w8, w8, #7
	str	w8, [sp, #1000]
	ldr	w8, [sp, #996]
	lsl	w8, w8, #7
	str	w8, [sp, #996]
	ldr	w8, [sp, #988]
	cmp	wzr, w8
	b.ge	LBB0_2620
; %bb.2619:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1012]
	cmp	w8, #255
	b.eq	LBB0_2699
	b	LBB0_2728
LBB0_2620:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #988]
	tbz	w8, #31, LBB0_2622
; %bb.2621:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1008]
	cmp	w8, #255
	b.eq	LBB0_2659
	b	LBB0_2688
LBB0_2622:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1012]
	cmp	w8, #255
	b.ne	LBB0_2652
; %bb.2623:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1000]
	ldr	w9, [sp, #996]
	orr	w8, w8, w9
	cbz	w8, LBB0_2651
; %bb.2624:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1024]
	ldr	w9, [sp, #1020]
	str	w8, [sp, #1336]
	str	w9, [sp, #1332]
	ldr	w8, [sp, #1336]
	str	w8, [sp, #1360]
	ldr	w8, [sp, #1360]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1328]
	ldr	w8, [sp, #1336]
	str	w8, [sp, #1356]
	ldr	w8, [sp, #1356]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2626
; %bb.2625:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1356]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2626:                              ; %float32_is_signaling_nan.exit30
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1324]
	ldr	w8, [sp, #1332]
	str	w8, [sp, #1352]
	ldr	w8, [sp, #1352]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1320]
	ldr	w8, [sp, #1332]
	str	w8, [sp, #1348]
	ldr	w8, [sp, #1348]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2628
; %bb.2627:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1348]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2628:                              ; %float32_is_signaling_nan.exit29
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1316]
	ldr	w8, [sp, #1336]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1336]
	ldr	w8, [sp, #1332]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1332]
	ldr	w8, [sp, #1324]
	ldr	w9, [sp, #1316]
	orr	w8, w8, w9
	cbz	w8, LBB0_2630
; %bb.2629:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1344]
	ldr	w8, [sp, #1344]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2630:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1324]
	cbz	w8, LBB0_2637
; %bb.2631:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1316]
	cbz	w8, LBB0_2633
; %bb.2632:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2641
LBB0_2633:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1320]
	cbz	w8, LBB0_2635
; %bb.2634:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1332]
	b	LBB0_2636
LBB0_2635:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1336]
LBB0_2636:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1340]
	b	LBB0_2650
LBB0_2637:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1328]
	cbz	w8, LBB0_2649
; %bb.2638:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1316]
	ldr	w9, [sp, #1320]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2640
; %bb.2639:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1336]
	str	w8, [sp, #1340]
	b	LBB0_2650
LBB0_2640:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2641
LBB0_2641:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1336]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1332]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2643
; %bb.2642:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1332]
	str	w8, [sp, #1340]
	b	LBB0_2650
LBB0_2643:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1332]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1336]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2645
; %bb.2644:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1336]
	str	w8, [sp, #1340]
	b	LBB0_2650
LBB0_2645:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1336]
	ldr	w9, [sp, #1332]
	cmp	w8, w9
	b.hs	LBB0_2647
; %bb.2646:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1336]
	b	LBB0_2648
LBB0_2647:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1332]
LBB0_2648:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1340]
	b	LBB0_2650
LBB0_2649:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1332]
	str	w8, [sp, #1340]
LBB0_2650:                              ; %propagateFloat32NaN.exit28
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1340]
	str	w8, [sp, #1028]
	b	LBB0_2781
LBB0_2651:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1312]
	ldr	w8, [sp, #1312]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #1028]
	b	LBB0_2781
LBB0_2652:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1012]
	cbnz	w8, LBB0_2654
; %bb.2653:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #1012]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #1008]
LBB0_2654:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #996]
	ldr	w9, [sp, #1000]
	cmp	w8, w9
	b.hs	LBB0_2656
; %bb.2655:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2738
LBB0_2656:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1000]
	ldr	w9, [sp, #996]
	cmp	w8, w9
	b.hs	LBB0_2658
; %bb.2657:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2698
LBB0_2658:                              ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1308]
	str	wzr, [sp, #1304]
	str	wzr, [sp, #1300]
	ldr	w8, [sp, #1308]
	ldr	w9, [sp, #1304]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1300]
	add	w8, w8, w9
	str	w8, [sp, #1028]
	b	LBB0_2781
LBB0_2659:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #996]
	cbz	w8, LBB0_2687
; %bb.2660:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1024]
	ldr	w9, [sp, #1020]
	str	w8, [sp, #1272]
	str	w9, [sp, #1268]
	ldr	w8, [sp, #1272]
	str	w8, [sp, #1296]
	ldr	w8, [sp, #1296]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1264]
	ldr	w8, [sp, #1272]
	str	w8, [sp, #1292]
	ldr	w8, [sp, #1292]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2662
; %bb.2661:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1292]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2662:                              ; %float32_is_signaling_nan.exit27
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1260]
	ldr	w8, [sp, #1268]
	str	w8, [sp, #1288]
	ldr	w8, [sp, #1288]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1256]
	ldr	w8, [sp, #1268]
	str	w8, [sp, #1284]
	ldr	w8, [sp, #1284]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2664
; %bb.2663:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1284]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2664:                              ; %float32_is_signaling_nan.exit26
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1252]
	ldr	w8, [sp, #1272]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1272]
	ldr	w8, [sp, #1268]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1268]
	ldr	w8, [sp, #1260]
	ldr	w9, [sp, #1252]
	orr	w8, w8, w9
	cbz	w8, LBB0_2666
; %bb.2665:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1280]
	ldr	w8, [sp, #1280]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2666:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1260]
	cbz	w8, LBB0_2673
; %bb.2667:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1252]
	cbz	w8, LBB0_2669
; %bb.2668:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2677
LBB0_2669:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1256]
	cbz	w8, LBB0_2671
; %bb.2670:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1268]
	b	LBB0_2672
LBB0_2671:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1272]
LBB0_2672:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1276]
	b	LBB0_2686
LBB0_2673:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1264]
	cbz	w8, LBB0_2685
; %bb.2674:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1252]
	ldr	w9, [sp, #1256]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2676
; %bb.2675:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1272]
	str	w8, [sp, #1276]
	b	LBB0_2686
LBB0_2676:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2677
LBB0_2677:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1272]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1268]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2679
; %bb.2678:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1268]
	str	w8, [sp, #1276]
	b	LBB0_2686
LBB0_2679:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1268]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1272]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2681
; %bb.2680:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1272]
	str	w8, [sp, #1276]
	b	LBB0_2686
LBB0_2681:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1272]
	ldr	w9, [sp, #1268]
	cmp	w8, w9
	b.hs	LBB0_2683
; %bb.2682:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1272]
	b	LBB0_2684
LBB0_2683:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1268]
LBB0_2684:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1276]
	b	LBB0_2686
LBB0_2685:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1268]
	str	w8, [sp, #1276]
LBB0_2686:                              ; %propagateFloat32NaN.exit25
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1276]
	str	w8, [sp, #1028]
	b	LBB0_2781
LBB0_2687:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1016]
	eor	w8, w8, #0x1
	str	w8, [sp, #1248]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1244]
	str	wzr, [sp, #1240]
	ldr	w8, [sp, #1248]
	ldr	w9, [sp, #1244]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1240]
	add	w8, w8, w9
	str	w8, [sp, #1028]
	b	LBB0_2781
LBB0_2688:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1012]
	cbnz	w8, LBB0_2690
; %bb.2689:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #988]
	add	w8, w8, #1
	str	w8, [sp, #988]
	b	LBB0_2691
LBB0_2690:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1000]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1000]
LBB0_2691:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1000]
	ldr	w9, [sp, #988]
	neg	w9, w9
	str	w8, [sp, #1236]
	str	w9, [sp, #1232]
	add	x8, sp, #1000
	str	x8, [x19, #1024]
	ldr	w8, [sp, #1232]
	cbnz	w8, LBB0_2693
; %bb.2692:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1236]
	str	w8, [sp, #1220]
	b	LBB0_2697
LBB0_2693:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1232]
	cmp	w8, #32
	b.ge	LBB0_2695
; %bb.2694:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1236]
	ldr	w9, [sp, #1232]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1236]
	ldr	w10, [sp, #1232]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1220]
	b	LBB0_2696
LBB0_2695:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1236]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1220]
LBB0_2696:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2697
LBB0_2697:                              ; %shift32RightJamming.exit24
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1220]
	ldr	x9, [x19, #1024]
	str	w8, [x9]
	ldr	w8, [sp, #996]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #996]
LBB0_2698:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #996]
	ldr	w9, [sp, #1000]
	sub	w8, w8, w9
	str	w8, [sp, #992]
	ldr	w8, [sp, #1008]
	str	w8, [sp, #1004]
	ldr	w8, [sp, #1016]
	eor	w8, w8, #0x1
	str	w8, [sp, #1016]
	b	LBB0_2739
LBB0_2699:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1000]
	cbz	w8, LBB0_2727
; %bb.2700:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1024]
	ldr	w9, [sp, #1020]
	str	w8, [sp, #1192]
	str	w9, [sp, #1188]
	ldr	w8, [sp, #1192]
	str	w8, [sp, #1216]
	ldr	w8, [sp, #1216]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1184]
	ldr	w8, [sp, #1192]
	str	w8, [sp, #1212]
	ldr	w8, [sp, #1212]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2702
; %bb.2701:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1212]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2702:                              ; %float32_is_signaling_nan.exit23
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1180]
	ldr	w8, [sp, #1188]
	str	w8, [sp, #1208]
	ldr	w8, [sp, #1208]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1176]
	ldr	w8, [sp, #1188]
	str	w8, [sp, #1204]
	ldr	w8, [sp, #1204]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2704
; %bb.2703:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1204]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2704:                              ; %float32_is_signaling_nan.exit22
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1172]
	ldr	w8, [sp, #1192]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1192]
	ldr	w8, [sp, #1188]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1188]
	ldr	w8, [sp, #1180]
	ldr	w9, [sp, #1172]
	orr	w8, w8, w9
	cbz	w8, LBB0_2706
; %bb.2705:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1200]
	ldr	w8, [sp, #1200]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2706:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1180]
	cbz	w8, LBB0_2713
; %bb.2707:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1172]
	cbz	w8, LBB0_2709
; %bb.2708:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2717
LBB0_2709:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1176]
	cbz	w8, LBB0_2711
; %bb.2710:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1188]
	b	LBB0_2712
LBB0_2711:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1192]
LBB0_2712:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1196]
	b	LBB0_2726
LBB0_2713:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1184]
	cbz	w8, LBB0_2725
; %bb.2714:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1172]
	ldr	w9, [sp, #1176]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2716
; %bb.2715:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1192]
	str	w8, [sp, #1196]
	b	LBB0_2726
LBB0_2716:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2717
LBB0_2717:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1192]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1188]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2719
; %bb.2718:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1188]
	str	w8, [sp, #1196]
	b	LBB0_2726
LBB0_2719:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1188]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1192]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2721
; %bb.2720:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1192]
	str	w8, [sp, #1196]
	b	LBB0_2726
LBB0_2721:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1192]
	ldr	w9, [sp, #1188]
	cmp	w8, w9
	b.hs	LBB0_2723
; %bb.2722:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1192]
	b	LBB0_2724
LBB0_2723:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1188]
LBB0_2724:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #1196]
	b	LBB0_2726
LBB0_2725:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1188]
	str	w8, [sp, #1196]
LBB0_2726:                              ; %propagateFloat32NaN.exit21
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1196]
	str	w8, [sp, #1028]
	b	LBB0_2781
LBB0_2727:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1024]
	str	w8, [sp, #1028]
	b	LBB0_2781
LBB0_2728:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1008]
	cbnz	w8, LBB0_2730
; %bb.2729:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #988]
	sub	w8, w8, #1
	str	w8, [sp, #988]
	b	LBB0_2731
LBB0_2730:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #996]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #996]
LBB0_2731:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #996]
	ldr	w9, [sp, #988]
	str	w8, [sp, #1168]
	str	w9, [sp, #1164]
	add	x8, sp, #996
	str	x8, [x19, #952]
	ldr	w8, [sp, #1164]
	cbnz	w8, LBB0_2733
; %bb.2732:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1168]
	str	w8, [sp, #1148]
	b	LBB0_2737
LBB0_2733:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1164]
	cmp	w8, #32
	b.ge	LBB0_2735
; %bb.2734:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1168]
	ldr	w9, [sp, #1164]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1168]
	ldr	w10, [sp, #1164]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1148]
	b	LBB0_2736
LBB0_2735:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1168]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1148]
LBB0_2736:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2737
LBB0_2737:                              ; %shift32RightJamming.exit20
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1148]
	ldr	x9, [x19, #952]
	str	w8, [x9]
	ldr	w8, [sp, #1000]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1000]
LBB0_2738:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1000]
	ldr	w9, [sp, #996]
	sub	w8, w8, w9
	str	w8, [sp, #992]
	ldr	w8, [sp, #1012]
	str	w8, [sp, #1004]
LBB0_2739:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1004]
	sub	w8, w8, #1
	str	w8, [sp, #1004]
	ldr	w8, [sp, #1016]
	ldr	w9, [sp, #1004]
	ldr	w10, [sp, #992]
	str	w8, [sp, #1044]
	str	w9, [sp, #1040]
	str	w10, [sp, #1036]
	ldr	w8, [sp, #1036]
	str	w8, [sp, #1144]
	str	wzr, [sp, #1140]
	ldr	w8, [sp, #1144]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_2741
; %bb.2740:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1140]
	add	w8, w8, #16
	str	w8, [sp, #1140]
	ldr	w8, [sp, #1144]
	lsl	w8, w8, #16
	str	w8, [sp, #1144]
LBB0_2741:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1144]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_2743
; %bb.2742:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1140]
	add	w8, w8, #8
	str	w8, [sp, #1140]
	ldr	w8, [sp, #1144]
	lsl	w8, w8, #8
	str	w8, [sp, #1144]
LBB0_2743:                              ; %countLeadingZeros32.exit19
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1144]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1140]
	add	w8, w9, w8
	str	w8, [sp, #1140]
	ldr	w8, [sp, #1140]
	sub	w8, w8, #1
	str	w8, [sp, #1032]
	ldr	w8, [sp, #1044]
	ldr	w9, [sp, #1040]
	ldr	w10, [sp, #1032]
	sub	w9, w9, w10
	ldr	w10, [sp, #1036]
	ldr	w11, [sp, #1032]
	lsl	w10, w10, w11
	str	w8, [sp, #1076]
	str	w9, [sp, #1072]
	str	w10, [sp, #1068]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1064]
	ldr	w8, [sp, #1064]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1060]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1056]
	ldr	w8, [sp, #1060]
	cbnz	w8, LBB0_2755
; %bb.2744:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1064]
	cmp	w8, #1
	b.ne	LBB0_2746
; %bb.2745:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1056]
	b	LBB0_2754
LBB0_2746:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1056]
	ldr	w8, [sp, #1076]
	cbz	w8, LBB0_2750
; %bb.2747:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1064]
	cmp	w8, #3
	b.ne	LBB0_2749
; %bb.2748:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1056]
LBB0_2749:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2753
LBB0_2750:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1064]
	cmp	w8, #2
	b.ne	LBB0_2752
; %bb.2751:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1056]
LBB0_2752:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2753
LBB0_2753:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2754
LBB0_2754:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2755
LBB0_2755:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1068]
	and	w8, w8, #0x7f
	str	w8, [sp, #1052]
	ldr	w8, [sp, #1072]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_2775
; %bb.2756:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1072]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_2759
; %bb.2757:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1072]
	cmp	w8, #253
	b.ne	LBB0_2760
; %bb.2758:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1068]
	ldr	w9, [sp, #1056]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_2760
LBB0_2759:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1136]
	ldr	w8, [sp, #1136]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1076]
	str	w8, [sp, #1132]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1128]
	str	wzr, [sp, #1124]
	ldr	w8, [sp, #1132]
	ldr	w9, [sp, #1128]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1124]
	add	w8, w8, w9
	ldr	w9, [sp, #1056]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1080]
	b	LBB0_2780
LBB0_2760:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1072]
	tbz	w8, #31, LBB0_2774
; %bb.2761:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_2764
; %bb.2762:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #1072]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_2764
; %bb.2763:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1068]
	ldr	w9, [sp, #1056]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_2764:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #1048]
	ldr	w8, [sp, #1068]
	ldr	w9, [sp, #1072]
	neg	w9, w9
	str	w8, [sp, #1120]
	str	w9, [sp, #1116]
	add	x8, sp, #1068
	str	x8, [x19, #904]
	ldr	w8, [sp, #1116]
	cbnz	w8, LBB0_2766
; %bb.2765:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1120]
	str	w8, [sp, #1100]
	b	LBB0_2770
LBB0_2766:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1116]
	cmp	w8, #32
	b.ge	LBB0_2768
; %bb.2767:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1120]
	ldr	w9, [sp, #1116]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1120]
	ldr	w10, [sp, #1116]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1100]
	b	LBB0_2769
LBB0_2768:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1120]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1100]
LBB0_2769:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2770
LBB0_2770:                              ; %shift32RightJamming.exit18
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1100]
	ldr	x9, [x19, #904]
	str	w8, [x9]
	str	wzr, [sp, #1072]
	ldr	w8, [sp, #1068]
	and	w8, w8, #0x7f
	str	w8, [sp, #1052]
	ldr	w8, [sp, #1048]
	cbz	w8, LBB0_2773
; %bb.2771:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1052]
	cbz	w8, LBB0_2773
; %bb.2772:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1096]
	ldr	w8, [sp, #1096]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2773:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2774
LBB0_2774:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2775
LBB0_2775:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1052]
	cbz	w8, LBB0_2777
; %bb.2776:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2777:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1068]
	ldr	w9, [sp, #1056]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1068]
	ldr	w8, [sp, #1052]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1060]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1068]
	and	w8, w9, w8
	str	w8, [sp, #1068]
	ldr	w8, [sp, #1068]
	cbnz	w8, LBB0_2779
; %bb.2778:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #1072]
LBB0_2779:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1076]
	ldr	w9, [sp, #1072]
	ldr	w10, [sp, #1068]
	str	w8, [sp, #1092]
	str	w9, [sp, #1088]
	str	w10, [sp, #1084]
	ldr	w8, [sp, #1092]
	ldr	w9, [sp, #1088]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1084]
	add	w8, w8, w9
	str	w8, [sp, #1080]
LBB0_2780:                              ; %roundAndPackFloat32.exit17
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1080]
	str	w8, [sp, #1028]
LBB0_2781:                              ; %subFloat32Sigs.exit
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #1028]
	str	w8, [sp, #984]
LBB0_2782:                              ; %float32_add.exit
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #984]
	fmov	s0, w8
	str	s0, [sp, #32]
	ldr	s0, [sp, #32]
	ldr	s1, [sp, #32]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #576]
	str	w9, [sp, #572]
	ldr	w8, [sp, #576]
	str	w8, [sp, #964]
	ldr	w8, [sp, #964]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #544]
	ldr	w8, [sp, #576]
	str	w8, [sp, #960]
	ldr	w8, [sp, #960]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #556]
	ldr	w8, [sp, #576]
	str	w8, [sp, #956]
	ldr	w8, [sp, #956]
	lsr	w8, w8, #31
	str	w8, [sp, #568]
	ldr	w8, [sp, #572]
	str	w8, [sp, #952]
	ldr	w8, [sp, #952]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #540]
	ldr	w8, [sp, #572]
	str	w8, [sp, #948]
	ldr	w8, [sp, #948]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #552]
	ldr	w8, [sp, #572]
	str	w8, [sp, #944]
	ldr	w8, [sp, #944]
	lsr	w8, w8, #31
	str	w8, [sp, #564]
	ldr	w8, [sp, #568]
	ldr	w9, [sp, #564]
	eor	w8, w8, w9
	str	w8, [sp, #560]
	ldr	w8, [sp, #556]
	cmp	w8, #255
	b.ne	LBB0_2816
; %bb.2783:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #544]
	cbnz	w8, LBB0_2786
; %bb.2784:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #552]
	cmp	w8, #255
	b.ne	LBB0_2813
; %bb.2785:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #540]
	cbz	w8, LBB0_2813
LBB0_2786:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #576]
	ldr	w9, [sp, #572]
	str	w8, [sp, #916]
	str	w9, [sp, #912]
	ldr	w8, [sp, #916]
	str	w8, [sp, #940]
	ldr	w8, [sp, #940]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #908]
	ldr	w8, [sp, #916]
	str	w8, [sp, #936]
	ldr	w8, [sp, #936]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2788
; %bb.2787:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #936]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2788:                              ; %float32_is_signaling_nan.exit16
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #904]
	ldr	w8, [sp, #912]
	str	w8, [sp, #932]
	ldr	w8, [sp, #932]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #900]
	ldr	w8, [sp, #912]
	str	w8, [sp, #928]
	ldr	w8, [sp, #928]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2790
; %bb.2789:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #928]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2790:                              ; %float32_is_signaling_nan.exit15
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #896]
	ldr	w8, [sp, #916]
	orr	w8, w8, #0x400000
	str	w8, [sp, #916]
	ldr	w8, [sp, #912]
	orr	w8, w8, #0x400000
	str	w8, [sp, #912]
	ldr	w8, [sp, #904]
	ldr	w9, [sp, #896]
	orr	w8, w8, w9
	cbz	w8, LBB0_2792
; %bb.2791:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #924]
	ldr	w8, [sp, #924]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2792:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #904]
	cbz	w8, LBB0_2799
; %bb.2793:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #896]
	cbz	w8, LBB0_2795
; %bb.2794:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2803
LBB0_2795:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #900]
	cbz	w8, LBB0_2797
; %bb.2796:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #912]
	b	LBB0_2798
LBB0_2797:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #916]
LBB0_2798:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #920]
	b	LBB0_2812
LBB0_2799:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #908]
	cbz	w8, LBB0_2811
; %bb.2800:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #896]
	ldr	w9, [sp, #900]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2802
; %bb.2801:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #916]
	str	w8, [sp, #920]
	b	LBB0_2812
LBB0_2802:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2803
LBB0_2803:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #916]
	lsl	w8, w8, #1
	ldr	w9, [sp, #912]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2805
; %bb.2804:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #912]
	str	w8, [sp, #920]
	b	LBB0_2812
LBB0_2805:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #912]
	lsl	w8, w8, #1
	ldr	w9, [sp, #916]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2807
; %bb.2806:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #916]
	str	w8, [sp, #920]
	b	LBB0_2812
LBB0_2807:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #916]
	ldr	w9, [sp, #912]
	cmp	w8, w9
	b.hs	LBB0_2809
; %bb.2808:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #916]
	b	LBB0_2810
LBB0_2809:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #912]
LBB0_2810:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #920]
	b	LBB0_2812
LBB0_2811:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #912]
	str	w8, [sp, #920]
LBB0_2812:                              ; %propagateFloat32NaN.exit14
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #920]
	str	w8, [sp, #580]
	b	LBB0_2904
LBB0_2813:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #552]
	ldr	w9, [sp, #540]
	orr	w8, w8, w9
	cbnz	w8, LBB0_2815
; %bb.2814:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #892]
	ldr	w8, [sp, #892]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #580]
	b	LBB0_2904
LBB0_2815:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #560]
	str	w8, [sp, #888]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #884]
	str	wzr, [sp, #880]
	ldr	w8, [sp, #888]
	ldr	w9, [sp, #884]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #880]
	add	w8, w8, w9
	str	w8, [sp, #580]
	b	LBB0_2904
LBB0_2816:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #552]
	cmp	w8, #255
	b.ne	LBB0_2848
; %bb.2817:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #540]
	cbz	w8, LBB0_2845
; %bb.2818:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #576]
	ldr	w9, [sp, #572]
	str	w8, [sp, #852]
	str	w9, [sp, #848]
	ldr	w8, [sp, #852]
	str	w8, [sp, #876]
	ldr	w8, [sp, #876]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #844]
	ldr	w8, [sp, #852]
	str	w8, [sp, #872]
	ldr	w8, [sp, #872]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2820
; %bb.2819:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #872]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2820:                              ; %float32_is_signaling_nan.exit13
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #840]
	ldr	w8, [sp, #848]
	str	w8, [sp, #868]
	ldr	w8, [sp, #868]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #836]
	ldr	w8, [sp, #848]
	str	w8, [sp, #864]
	ldr	w8, [sp, #864]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2822
; %bb.2821:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #864]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2822:                              ; %float32_is_signaling_nan.exit12
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #832]
	ldr	w8, [sp, #852]
	orr	w8, w8, #0x400000
	str	w8, [sp, #852]
	ldr	w8, [sp, #848]
	orr	w8, w8, #0x400000
	str	w8, [sp, #848]
	ldr	w8, [sp, #840]
	ldr	w9, [sp, #832]
	orr	w8, w8, w9
	cbz	w8, LBB0_2824
; %bb.2823:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #860]
	ldr	w8, [sp, #860]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2824:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #840]
	cbz	w8, LBB0_2831
; %bb.2825:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #832]
	cbz	w8, LBB0_2827
; %bb.2826:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2835
LBB0_2827:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #836]
	cbz	w8, LBB0_2829
; %bb.2828:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #848]
	b	LBB0_2830
LBB0_2829:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #852]
LBB0_2830:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #856]
	b	LBB0_2844
LBB0_2831:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #844]
	cbz	w8, LBB0_2843
; %bb.2832:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #832]
	ldr	w9, [sp, #836]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2834
; %bb.2833:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #852]
	str	w8, [sp, #856]
	b	LBB0_2844
LBB0_2834:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2835
LBB0_2835:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #852]
	lsl	w8, w8, #1
	ldr	w9, [sp, #848]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2837
; %bb.2836:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #848]
	str	w8, [sp, #856]
	b	LBB0_2844
LBB0_2837:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #848]
	lsl	w8, w8, #1
	ldr	w9, [sp, #852]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2839
; %bb.2838:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #852]
	str	w8, [sp, #856]
	b	LBB0_2844
LBB0_2839:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #852]
	ldr	w9, [sp, #848]
	cmp	w8, w9
	b.hs	LBB0_2841
; %bb.2840:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #852]
	b	LBB0_2842
LBB0_2841:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #848]
LBB0_2842:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #856]
	b	LBB0_2844
LBB0_2843:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #848]
	str	w8, [sp, #856]
LBB0_2844:                              ; %propagateFloat32NaN.exit11
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #856]
	str	w8, [sp, #580]
	b	LBB0_2904
LBB0_2845:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #556]
	ldr	w9, [sp, #544]
	orr	w8, w8, w9
	cbnz	w8, LBB0_2847
; %bb.2846:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #828]
	ldr	w8, [sp, #828]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #580]
	b	LBB0_2904
LBB0_2847:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #560]
	str	w8, [sp, #824]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #820]
	str	wzr, [sp, #816]
	ldr	w8, [sp, #824]
	ldr	w9, [sp, #820]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #816]
	add	w8, w8, w9
	str	w8, [sp, #580]
	b	LBB0_2904
LBB0_2848:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #556]
	cbnz	w8, LBB0_2856
; %bb.2849:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #544]
	cbnz	w8, LBB0_2851
; %bb.2850:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #560]
	str	w8, [sp, #812]
	str	wzr, [sp, #808]
	str	wzr, [sp, #804]
	ldr	w8, [sp, #812]
	ldr	w9, [sp, #808]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #804]
	add	w8, w8, w9
	str	w8, [sp, #580]
	b	LBB0_2904
LBB0_2851:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #544]
	str	w8, [sp, #792]
	add	x8, sp, #556
	str	x8, [x19, #584]
	add	x8, sp, #544
	str	x8, [x19, #576]
	ldr	w8, [sp, #792]
	str	w8, [sp, #800]
	str	wzr, [sp, #796]
	ldr	w8, [sp, #800]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_2853
; %bb.2852:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #796]
	add	w8, w8, #16
	str	w8, [sp, #796]
	ldr	w8, [sp, #800]
	lsl	w8, w8, #16
	str	w8, [sp, #800]
LBB0_2853:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #800]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_2855
; %bb.2854:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #796]
	add	w8, w8, #8
	str	w8, [sp, #796]
	ldr	w8, [sp, #800]
	lsl	w8, w8, #8
	str	w8, [sp, #800]
LBB0_2855:                              ; %countLeadingZeros32.exit10
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #800]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #796]
	add	w8, w9, w8
	str	w8, [sp, #796]
	ldr	w8, [sp, #796]
	sub	w8, w8, #8
	str	w8, [sp, #772]
	ldr	w8, [sp, #792]
	ldr	w9, [sp, #772]
	lsl	w8, w8, w9
	ldr	x9, [x19, #576]
	str	w8, [x9]
	ldr	w8, [sp, #772]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #584]
	str	w8, [x9]
LBB0_2856:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #552]
	cbnz	w8, LBB0_2864
; %bb.2857:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #540]
	cbnz	w8, LBB0_2859
; %bb.2858:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #560]
	str	w8, [sp, #768]
	str	wzr, [sp, #764]
	str	wzr, [sp, #760]
	ldr	w8, [sp, #768]
	ldr	w9, [sp, #764]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #760]
	add	w8, w8, w9
	str	w8, [sp, #580]
	b	LBB0_2904
LBB0_2859:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #540]
	str	w8, [sp, #748]
	add	x8, sp, #552
	str	x8, [x19, #536]
	add	x8, sp, #540
	str	x8, [x19, #528]
	ldr	w8, [sp, #748]
	str	w8, [sp, #756]
	str	wzr, [sp, #752]
	ldr	w8, [sp, #756]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_2861
; %bb.2860:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #752]
	add	w8, w8, #16
	str	w8, [sp, #752]
	ldr	w8, [sp, #756]
	lsl	w8, w8, #16
	str	w8, [sp, #756]
LBB0_2861:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #756]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_2863
; %bb.2862:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #752]
	add	w8, w8, #8
	str	w8, [sp, #752]
	ldr	w8, [sp, #756]
	lsl	w8, w8, #8
	str	w8, [sp, #756]
LBB0_2863:                              ; %countLeadingZeros32.exit9
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #756]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #752]
	add	w8, w9, w8
	str	w8, [sp, #752]
	ldr	w8, [sp, #752]
	sub	w8, w8, #8
	str	w8, [sp, #724]
	ldr	w8, [sp, #748]
	ldr	w9, [sp, #724]
	lsl	w8, w8, w9
	ldr	x9, [x19, #528]
	str	w8, [x9]
	ldr	w8, [sp, #724]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #536]
	str	w8, [x9]
LBB0_2864:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #556]
	ldr	w9, [sp, #552]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #548]
	ldr	w8, [sp, #544]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #544]
	ldr	w8, [sp, #540]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #540]
	ldr	w8, [sp, #544]
	ldr	w9, [sp, #540]
	str	w8, [sp, #720]
	str	w9, [sp, #716]
	add	x8, sp, #536
	str	x8, [x19, #504]
	add	x8, sp, #532
	str	x8, [x19, #496]
	ldr	w8, [sp, #720]
	strh	w8, [sp, #692]
	ldr	w8, [sp, #720]
	lsr	w8, w8, #16
	strh	w8, [sp, #694]
	ldr	w8, [sp, #716]
	strh	w8, [sp, #688]
	ldr	w8, [sp, #716]
	lsr	w8, w8, #16
	strh	w8, [sp, #690]
	ldrh	w8, [sp, #692]
	ldrh	w9, [sp, #688]
	mul	w8, w8, w9
	str	w8, [sp, #672]
	ldrh	w8, [sp, #692]
	ldrh	w9, [sp, #690]
	mul	w8, w8, w9
	str	w8, [sp, #680]
	ldrh	w8, [sp, #694]
	ldrh	w9, [sp, #688]
	mul	w8, w8, w9
	str	w8, [sp, #676]
	ldrh	w8, [sp, #694]
	ldrh	w9, [sp, #690]
	mul	w8, w8, w9
	str	w8, [sp, #684]
	ldr	w8, [sp, #676]
	ldr	w9, [sp, #680]
	add	w8, w9, w8
	str	w8, [sp, #680]
	ldr	w8, [sp, #680]
	ldr	w9, [sp, #676]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #680]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #684]
	add	w8, w9, w8
	str	w8, [sp, #684]
	ldr	w8, [sp, #680]
	lsl	w8, w8, #16
	str	w8, [sp, #680]
	ldr	w8, [sp, #680]
	ldr	w9, [sp, #672]
	add	w8, w9, w8
	str	w8, [sp, #672]
	ldr	w8, [sp, #672]
	ldr	w9, [sp, #680]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #684]
	add	w8, w9, w8
	str	w8, [sp, #684]
	ldr	w8, [sp, #672]
	ldr	x9, [x19, #496]
	str	w8, [x9]
	ldr	w8, [sp, #684]
	ldr	x9, [x19, #504]
	str	w8, [x9]
	ldr	w8, [sp, #532]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #536]
	orr	w8, w9, w8
	str	w8, [sp, #536]
	ldr	w8, [sp, #536]
	cmp	wzr, w8, lsl #1
	b.gt	LBB0_2866
; %bb.2865:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #536]
	lsl	w8, w8, #1
	str	w8, [sp, #536]
	ldr	w8, [sp, #548]
	sub	w8, w8, #1
	str	w8, [sp, #548]
LBB0_2866:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #560]
	ldr	w9, [sp, #548]
	ldr	w10, [sp, #536]
	str	w8, [sp, #612]
	str	w9, [sp, #608]
	str	w10, [sp, #604]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #600]
	ldr	w8, [sp, #600]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #596]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #592]
	ldr	w8, [sp, #596]
	cbnz	w8, LBB0_2878
; %bb.2867:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #600]
	cmp	w8, #1
	b.ne	LBB0_2869
; %bb.2868:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #592]
	b	LBB0_2877
LBB0_2869:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #592]
	ldr	w8, [sp, #612]
	cbz	w8, LBB0_2873
; %bb.2870:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #600]
	cmp	w8, #3
	b.ne	LBB0_2872
; %bb.2871:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #592]
LBB0_2872:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2876
LBB0_2873:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #600]
	cmp	w8, #2
	b.ne	LBB0_2875
; %bb.2874:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #592]
LBB0_2875:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2876
LBB0_2876:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2877
LBB0_2877:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2878
LBB0_2878:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #604]
	and	w8, w8, #0x7f
	str	w8, [sp, #588]
	ldr	w8, [sp, #608]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_2898
; %bb.2879:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #608]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_2882
; %bb.2880:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #608]
	cmp	w8, #253
	b.ne	LBB0_2883
; %bb.2881:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #604]
	ldr	w9, [sp, #592]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_2883
LBB0_2882:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #668]
	ldr	w8, [sp, #668]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #612]
	str	w8, [sp, #664]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #660]
	str	wzr, [sp, #656]
	ldr	w8, [sp, #664]
	ldr	w9, [sp, #660]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #656]
	add	w8, w8, w9
	ldr	w9, [sp, #592]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #616]
	b	LBB0_2903
LBB0_2883:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #608]
	tbz	w8, #31, LBB0_2897
; %bb.2884:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_2887
; %bb.2885:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #608]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_2887
; %bb.2886:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #604]
	ldr	w9, [sp, #592]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_2887:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #584]
	ldr	w8, [sp, #604]
	ldr	w9, [sp, #608]
	neg	w9, w9
	str	w8, [sp, #652]
	str	w9, [sp, #648]
	add	x8, sp, #604
	str	x8, [x19, #440]
	ldr	w8, [sp, #648]
	cbnz	w8, LBB0_2889
; %bb.2888:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #652]
	str	w8, [sp, #636]
	b	LBB0_2893
LBB0_2889:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #648]
	cmp	w8, #32
	b.ge	LBB0_2891
; %bb.2890:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #652]
	ldr	w9, [sp, #648]
	lsr	w8, w8, w9
	ldr	w9, [sp, #652]
	ldr	w10, [sp, #648]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #636]
	b	LBB0_2892
LBB0_2891:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #652]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #636]
LBB0_2892:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2893
LBB0_2893:                              ; %shift32RightJamming.exit8
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #636]
	ldr	x9, [x19, #440]
	str	w8, [x9]
	str	wzr, [sp, #608]
	ldr	w8, [sp, #604]
	and	w8, w8, #0x7f
	str	w8, [sp, #588]
	ldr	w8, [sp, #584]
	cbz	w8, LBB0_2896
; %bb.2894:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #588]
	cbz	w8, LBB0_2896
; %bb.2895:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #632]
	ldr	w8, [sp, #632]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2896:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2897
LBB0_2897:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2898
LBB0_2898:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #588]
	cbz	w8, LBB0_2900
; %bb.2899:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2900:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #604]
	ldr	w9, [sp, #592]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #604]
	ldr	w8, [sp, #588]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #596]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #604]
	and	w8, w9, w8
	str	w8, [sp, #604]
	ldr	w8, [sp, #604]
	cbnz	w8, LBB0_2902
; %bb.2901:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #608]
LBB0_2902:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #612]
	ldr	w9, [sp, #608]
	ldr	w10, [sp, #604]
	str	w8, [sp, #628]
	str	w9, [sp, #624]
	str	w10, [sp, #620]
	ldr	w8, [sp, #628]
	ldr	w9, [sp, #624]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #620]
	add	w8, w8, w9
	str	w8, [sp, #616]
LBB0_2903:                              ; %roundAndPackFloat32.exit7
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #616]
	str	w8, [sp, #580]
LBB0_2904:                              ; %float32_mul.exit6
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #580]
	fmov	s0, w8
	str	s0, [sp, #24]
	ldr	s0, [sp, #28]
	ldr	s1, [sp, #28]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #136]
	str	w9, [sp, #132]
	ldr	w8, [sp, #136]
	str	w8, [sp, #528]
	ldr	w8, [sp, #528]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #104]
	ldr	w8, [sp, #136]
	str	w8, [sp, #524]
	ldr	w8, [sp, #524]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #116]
	ldr	w8, [sp, #136]
	str	w8, [sp, #520]
	ldr	w8, [sp, #520]
	lsr	w8, w8, #31
	str	w8, [sp, #128]
	ldr	w8, [sp, #132]
	str	w8, [sp, #516]
	ldr	w8, [sp, #516]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #100]
	ldr	w8, [sp, #132]
	str	w8, [sp, #512]
	ldr	w8, [sp, #512]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #112]
	ldr	w8, [sp, #132]
	str	w8, [sp, #508]
	ldr	w8, [sp, #508]
	lsr	w8, w8, #31
	str	w8, [sp, #124]
	ldr	w8, [sp, #128]
	ldr	w9, [sp, #124]
	eor	w8, w8, w9
	str	w8, [sp, #120]
	ldr	w8, [sp, #116]
	cmp	w8, #255
	b.ne	LBB0_2938
; %bb.2905:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #104]
	cbnz	w8, LBB0_2908
; %bb.2906:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #112]
	cmp	w8, #255
	b.ne	LBB0_2935
; %bb.2907:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #100]
	cbz	w8, LBB0_2935
LBB0_2908:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #136]
	ldr	w9, [sp, #132]
	str	w8, [sp, #480]
	str	w9, [sp, #476]
	ldr	w8, [sp, #480]
	str	w8, [sp, #504]
	ldr	w8, [sp, #504]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #472]
	ldr	w8, [sp, #480]
	str	w8, [sp, #500]
	ldr	w8, [sp, #500]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2910
; %bb.2909:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #500]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2910:                              ; %float32_is_signaling_nan.exit5
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #468]
	ldr	w8, [sp, #476]
	str	w8, [sp, #496]
	ldr	w8, [sp, #496]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #464]
	ldr	w8, [sp, #476]
	str	w8, [sp, #492]
	ldr	w8, [sp, #492]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2912
; %bb.2911:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #492]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2912:                              ; %float32_is_signaling_nan.exit4
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #460]
	ldr	w8, [sp, #480]
	orr	w8, w8, #0x400000
	str	w8, [sp, #480]
	ldr	w8, [sp, #476]
	orr	w8, w8, #0x400000
	str	w8, [sp, #476]
	ldr	w8, [sp, #468]
	ldr	w9, [sp, #460]
	orr	w8, w8, w9
	cbz	w8, LBB0_2914
; %bb.2913:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #488]
	ldr	w8, [sp, #488]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2914:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #468]
	cbz	w8, LBB0_2921
; %bb.2915:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #460]
	cbz	w8, LBB0_2917
; %bb.2916:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2925
LBB0_2917:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #464]
	cbz	w8, LBB0_2919
; %bb.2918:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #476]
	b	LBB0_2920
LBB0_2919:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #480]
LBB0_2920:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #484]
	b	LBB0_2934
LBB0_2921:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #472]
	cbz	w8, LBB0_2933
; %bb.2922:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #460]
	ldr	w9, [sp, #464]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2924
; %bb.2923:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #480]
	str	w8, [sp, #484]
	b	LBB0_2934
LBB0_2924:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2925
LBB0_2925:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #480]
	lsl	w8, w8, #1
	ldr	w9, [sp, #476]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2927
; %bb.2926:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #476]
	str	w8, [sp, #484]
	b	LBB0_2934
LBB0_2927:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #476]
	lsl	w8, w8, #1
	ldr	w9, [sp, #480]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2929
; %bb.2928:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #480]
	str	w8, [sp, #484]
	b	LBB0_2934
LBB0_2929:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #480]
	ldr	w9, [sp, #476]
	cmp	w8, w9
	b.hs	LBB0_2931
; %bb.2930:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #480]
	b	LBB0_2932
LBB0_2931:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #476]
LBB0_2932:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #484]
	b	LBB0_2934
LBB0_2933:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #476]
	str	w8, [sp, #484]
LBB0_2934:                              ; %propagateFloat32NaN.exit3
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #484]
	str	w8, [sp, #140]
	b	LBB0_3026
LBB0_2935:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #112]
	ldr	w9, [sp, #100]
	orr	w8, w8, w9
	cbnz	w8, LBB0_2937
; %bb.2936:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #456]
	ldr	w8, [sp, #456]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #140]
	b	LBB0_3026
LBB0_2937:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #120]
	str	w8, [sp, #452]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #448]
	str	wzr, [sp, #444]
	ldr	w8, [sp, #452]
	ldr	w9, [sp, #448]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #444]
	add	w8, w8, w9
	str	w8, [sp, #140]
	b	LBB0_3026
LBB0_2938:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #112]
	cmp	w8, #255
	b.ne	LBB0_2970
; %bb.2939:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #100]
	cbz	w8, LBB0_2967
; %bb.2940:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #136]
	ldr	w9, [sp, #132]
	str	w8, [sp, #416]
	str	w9, [sp, #412]
	ldr	w8, [sp, #416]
	str	w8, [sp, #440]
	ldr	w8, [sp, #440]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #408]
	ldr	w8, [sp, #416]
	str	w8, [sp, #436]
	ldr	w8, [sp, #436]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2942
; %bb.2941:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #436]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2942:                              ; %float32_is_signaling_nan.exit2
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #404]
	ldr	w8, [sp, #412]
	str	w8, [sp, #432]
	ldr	w8, [sp, #432]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #400]
	ldr	w8, [sp, #412]
	str	w8, [sp, #428]
	ldr	w8, [sp, #428]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_2944
; %bb.2943:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #428]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_2944:                              ; %float32_is_signaling_nan.exit
                                        ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #396]
	ldr	w8, [sp, #416]
	orr	w8, w8, #0x400000
	str	w8, [sp, #416]
	ldr	w8, [sp, #412]
	orr	w8, w8, #0x400000
	str	w8, [sp, #412]
	ldr	w8, [sp, #404]
	ldr	w9, [sp, #396]
	orr	w8, w8, w9
	cbz	w8, LBB0_2946
; %bb.2945:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #424]
	ldr	w8, [sp, #424]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_2946:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #404]
	cbz	w8, LBB0_2953
; %bb.2947:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #396]
	cbz	w8, LBB0_2949
; %bb.2948:                             ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2957
LBB0_2949:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #400]
	cbz	w8, LBB0_2951
; %bb.2950:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #412]
	b	LBB0_2952
LBB0_2951:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #416]
LBB0_2952:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #420]
	b	LBB0_2966
LBB0_2953:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #408]
	cbz	w8, LBB0_2965
; %bb.2954:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #396]
	ldr	w9, [sp, #400]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_2956
; %bb.2955:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #416]
	str	w8, [sp, #420]
	b	LBB0_2966
LBB0_2956:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2957
LBB0_2957:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #416]
	lsl	w8, w8, #1
	ldr	w9, [sp, #412]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2959
; %bb.2958:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #412]
	str	w8, [sp, #420]
	b	LBB0_2966
LBB0_2959:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #412]
	lsl	w8, w8, #1
	ldr	w9, [sp, #416]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_2961
; %bb.2960:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #416]
	str	w8, [sp, #420]
	b	LBB0_2966
LBB0_2961:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #416]
	ldr	w9, [sp, #412]
	cmp	w8, w9
	b.hs	LBB0_2963
; %bb.2962:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #416]
	b	LBB0_2964
LBB0_2963:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #412]
LBB0_2964:                              ;   in Loop: Header=BB0_1235 Depth=3
	str	w8, [sp, #420]
	b	LBB0_2966
LBB0_2965:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #412]
	str	w8, [sp, #420]
LBB0_2966:                              ; %propagateFloat32NaN.exit
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #420]
	str	w8, [sp, #140]
	b	LBB0_3026
LBB0_2967:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #116]
	ldr	w9, [sp, #104]
	orr	w8, w8, w9
	cbnz	w8, LBB0_2969
; %bb.2968:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #392]
	ldr	w8, [sp, #392]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #140]
	b	LBB0_3026
LBB0_2969:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #120]
	str	w8, [sp, #388]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #384]
	str	wzr, [sp, #380]
	ldr	w8, [sp, #388]
	ldr	w9, [sp, #384]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #380]
	add	w8, w8, w9
	str	w8, [sp, #140]
	b	LBB0_3026
LBB0_2970:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #116]
	cbnz	w8, LBB0_2978
; %bb.2971:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #104]
	cbnz	w8, LBB0_2973
; %bb.2972:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #120]
	str	w8, [sp, #376]
	str	wzr, [sp, #372]
	str	wzr, [sp, #368]
	ldr	w8, [sp, #376]
	ldr	w9, [sp, #372]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #368]
	add	w8, w8, w9
	str	w8, [sp, #140]
	b	LBB0_3026
LBB0_2973:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #104]
	str	w8, [sp, #356]
	add	x8, sp, #116
	str	x8, [x19, #144]
	add	x8, sp, #104
	str	x8, [x19, #136]
	ldr	w8, [sp, #356]
	str	w8, [sp, #364]
	str	wzr, [sp, #360]
	ldr	w8, [sp, #364]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_2975
; %bb.2974:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #360]
	add	w8, w8, #16
	str	w8, [sp, #360]
	ldr	w8, [sp, #364]
	lsl	w8, w8, #16
	str	w8, [sp, #364]
LBB0_2975:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #364]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_2977
; %bb.2976:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #360]
	add	w8, w8, #8
	str	w8, [sp, #360]
	ldr	w8, [sp, #364]
	lsl	w8, w8, #8
	str	w8, [sp, #364]
LBB0_2977:                              ; %countLeadingZeros32.exit1
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #364]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #360]
	add	w8, w9, w8
	str	w8, [sp, #360]
	ldr	w8, [sp, #360]
	sub	w8, w8, #8
	str	w8, [sp, #332]
	ldr	w8, [sp, #356]
	ldr	w9, [sp, #332]
	lsl	w8, w8, w9
	ldr	x9, [x19, #136]
	str	w8, [x9]
	ldr	w8, [sp, #332]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #144]
	str	w8, [x9]
LBB0_2978:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #112]
	cbnz	w8, LBB0_2986
; %bb.2979:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #100]
	cbnz	w8, LBB0_2981
; %bb.2980:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #120]
	str	w8, [sp, #328]
	str	wzr, [sp, #324]
	str	wzr, [sp, #320]
	ldr	w8, [sp, #328]
	ldr	w9, [sp, #324]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #320]
	add	w8, w8, w9
	str	w8, [sp, #140]
	b	LBB0_3026
LBB0_2981:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #100]
	str	w8, [sp, #308]
	add	x8, sp, #112
	str	x8, [x19, #96]
	add	x8, sp, #100
	str	x8, [x19, #88]
	ldr	w8, [sp, #308]
	str	w8, [sp, #316]
	str	wzr, [sp, #312]
	ldr	w8, [sp, #316]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_2983
; %bb.2982:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #312]
	add	w8, w8, #16
	str	w8, [sp, #312]
	ldr	w8, [sp, #316]
	lsl	w8, w8, #16
	str	w8, [sp, #316]
LBB0_2983:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #316]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_2985
; %bb.2984:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #312]
	add	w8, w8, #8
	str	w8, [sp, #312]
	ldr	w8, [sp, #316]
	lsl	w8, w8, #8
	str	w8, [sp, #316]
LBB0_2985:                              ; %countLeadingZeros32.exit
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #316]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #312]
	add	w8, w9, w8
	str	w8, [sp, #312]
	ldr	w8, [sp, #312]
	sub	w8, w8, #8
	str	w8, [sp, #284]
	ldr	w8, [sp, #308]
	ldr	w9, [sp, #284]
	lsl	w8, w8, w9
	ldr	x9, [x19, #88]
	str	w8, [x9]
	ldr	w8, [sp, #284]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [x19, #96]
	str	w8, [x9]
LBB0_2986:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #116]
	ldr	w9, [sp, #112]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #108]
	ldr	w8, [sp, #104]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #104]
	ldr	w8, [sp, #100]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #100]
	ldr	w8, [sp, #104]
	ldr	w9, [sp, #100]
	str	w8, [sp, #280]
	str	w9, [sp, #276]
	add	x8, sp, #96
	str	x8, [x19, #64]
	add	x8, sp, #92
	str	x8, [x19, #56]
	ldr	w8, [sp, #280]
	strh	w8, [sp, #252]
	ldr	w8, [sp, #280]
	lsr	w8, w8, #16
	strh	w8, [sp, #254]
	ldr	w8, [sp, #276]
	strh	w8, [sp, #248]
	ldr	w8, [sp, #276]
	lsr	w8, w8, #16
	strh	w8, [sp, #250]
	ldrh	w8, [sp, #252]
	ldrh	w9, [sp, #248]
	mul	w8, w8, w9
	str	w8, [sp, #232]
	ldrh	w8, [sp, #252]
	ldrh	w9, [sp, #250]
	mul	w8, w8, w9
	str	w8, [sp, #240]
	ldrh	w8, [sp, #254]
	ldrh	w9, [sp, #248]
	mul	w8, w8, w9
	str	w8, [sp, #236]
	ldrh	w8, [sp, #254]
	ldrh	w9, [sp, #250]
	mul	w8, w8, w9
	str	w8, [sp, #244]
	ldr	w8, [sp, #236]
	ldr	w9, [sp, #240]
	add	w8, w9, w8
	str	w8, [sp, #240]
	ldr	w8, [sp, #240]
	ldr	w9, [sp, #236]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #240]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #244]
	add	w8, w9, w8
	str	w8, [sp, #244]
	ldr	w8, [sp, #240]
	lsl	w8, w8, #16
	str	w8, [sp, #240]
	ldr	w8, [sp, #240]
	ldr	w9, [sp, #232]
	add	w8, w9, w8
	str	w8, [sp, #232]
	ldr	w8, [sp, #232]
	ldr	w9, [sp, #240]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #244]
	add	w8, w9, w8
	str	w8, [sp, #244]
	ldr	w8, [sp, #232]
	ldr	x9, [x19, #56]
	str	w8, [x9]
	ldr	w8, [sp, #244]
	ldr	x9, [x19, #64]
	str	w8, [x9]
	ldr	w8, [sp, #92]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #96]
	orr	w8, w9, w8
	str	w8, [sp, #96]
	ldr	w8, [sp, #96]
	cmp	wzr, w8, lsl #1
	b.gt	LBB0_2988
; %bb.2987:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #96]
	lsl	w8, w8, #1
	str	w8, [sp, #96]
	ldr	w8, [sp, #108]
	sub	w8, w8, #1
	str	w8, [sp, #108]
LBB0_2988:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #120]
	ldr	w9, [sp, #108]
	ldr	w10, [sp, #96]
	str	w8, [sp, #172]
	str	w9, [sp, #168]
	str	w10, [sp, #164]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #160]
	ldr	w8, [sp, #160]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #156]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #152]
	ldr	w8, [sp, #156]
	cbnz	w8, LBB0_3000
; %bb.2989:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #160]
	cmp	w8, #1
	b.ne	LBB0_2991
; %bb.2990:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #152]
	b	LBB0_2999
LBB0_2991:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #152]
	ldr	w8, [sp, #172]
	cbz	w8, LBB0_2995
; %bb.2992:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #160]
	cmp	w8, #3
	b.ne	LBB0_2994
; %bb.2993:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #152]
LBB0_2994:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2998
LBB0_2995:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #160]
	cmp	w8, #2
	b.ne	LBB0_2997
; %bb.2996:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #152]
LBB0_2997:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2998
LBB0_2998:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_2999
LBB0_2999:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_3000
LBB0_3000:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #164]
	and	w8, w8, #0x7f
	str	w8, [sp, #148]
	ldr	w8, [sp, #168]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_3020
; %bb.3001:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #168]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_3004
; %bb.3002:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #168]
	cmp	w8, #253
	b.ne	LBB0_3005
; %bb.3003:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #164]
	ldr	w9, [sp, #152]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_3005
LBB0_3004:                              ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #228]
	ldr	w8, [sp, #228]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #172]
	str	w8, [sp, #224]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #220]
	str	wzr, [sp, #216]
	ldr	w8, [sp, #224]
	ldr	w9, [sp, #220]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #216]
	add	w8, w8, w9
	ldr	w9, [sp, #152]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #176]
	b	LBB0_3025
LBB0_3005:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #168]
	tbz	w8, #31, LBB0_3019
; %bb.3006:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_3009
; %bb.3007:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w9, [sp, #168]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_3009
; %bb.3008:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #164]
	ldr	w9, [sp, #152]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_3009:                              ;   in Loop: Header=BB0_1235 Depth=3
	and	w8, w8, #0x1
	str	w8, [sp, #144]
	ldr	w8, [sp, #164]
	ldr	w9, [sp, #168]
	neg	w9, w9
	str	w8, [sp, #212]
	str	w9, [sp, #208]
	add	x8, sp, #164
	str	x8, [x19]
	ldr	w8, [sp, #208]
	cbnz	w8, LBB0_3011
; %bb.3010:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #212]
	str	w8, [sp, #196]
	b	LBB0_3015
LBB0_3011:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #208]
	cmp	w8, #32
	b.ge	LBB0_3013
; %bb.3012:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #212]
	ldr	w9, [sp, #208]
	lsr	w8, w8, w9
	ldr	w9, [sp, #212]
	ldr	w10, [sp, #208]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #196]
	b	LBB0_3014
LBB0_3013:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #212]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #196]
LBB0_3014:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_3015
LBB0_3015:                              ; %shift32RightJamming.exit
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #196]
	ldr	x9, [x19]
	str	w8, [x9]
	str	wzr, [sp, #168]
	ldr	w8, [sp, #164]
	and	w8, w8, #0x7f
	str	w8, [sp, #148]
	ldr	w8, [sp, #144]
	cbz	w8, LBB0_3018
; %bb.3016:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #148]
	cbz	w8, LBB0_3018
; %bb.3017:                             ;   in Loop: Header=BB0_1235 Depth=3
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #192]
	ldr	w8, [sp, #192]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_3018:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_3019
LBB0_3019:                              ;   in Loop: Header=BB0_1235 Depth=3
	b	LBB0_3020
LBB0_3020:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #148]
	cbz	w8, LBB0_3022
; %bb.3021:                             ;   in Loop: Header=BB0_1235 Depth=3
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_3022:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #164]
	ldr	w9, [sp, #152]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #164]
	ldr	w8, [sp, #148]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #156]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #164]
	and	w8, w9, w8
	str	w8, [sp, #164]
	ldr	w8, [sp, #164]
	cbnz	w8, LBB0_3024
; %bb.3023:                             ;   in Loop: Header=BB0_1235 Depth=3
	str	wzr, [sp, #168]
LBB0_3024:                              ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #172]
	ldr	w9, [sp, #168]
	ldr	w10, [sp, #164]
	str	w8, [sp, #188]
	str	w9, [sp, #184]
	str	w10, [sp, #180]
	ldr	w8, [sp, #188]
	ldr	w9, [sp, #184]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #180]
	add	w8, w8, w9
	str	w8, [sp, #176]
LBB0_3025:                              ; %roundAndPackFloat32.exit
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #176]
	str	w8, [sp, #140]
LBB0_3026:                              ; %float32_mul.exit
                                        ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #140]
	fmov	s0, w8
	str	s0, [sp, #20]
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
; %bb.3027:                             ;   in Loop: Header=BB0_1235 Depth=3
	ldr	w8, [sp, #16]
	add	w8, w8, #1
	str	w8, [sp, #16]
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
	b	LBB0_1235
Ltmp9:                                  ; Block address taken
LBB0_3028:                              ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #16]
	cmp	w8, #50
	cset	w8, eq
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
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
	tbz	w8, #0, LBB0_3030
Ltmp10:                                 ; Block address taken
; %bb.3029:                             ;   in Loop: Header=BB0_496 Depth=2
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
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
	b	LBB0_3031
Ltmp11:                                 ; Block address taken
LBB0_3030:                              ;   in Loop: Header=BB0_496 Depth=2
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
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
Ltmp12:                                 ; Block address taken
LBB0_3031:                              ;   in Loop: Header=BB0_496 Depth=2
	adrp	x8, ___stdoutp@GOTPAGE
	ldr	x8, [x8, ___stdoutp@GOTPAGEOFF]
	ldr	x0, [x8]
	bl	_fflush
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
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
; %bb.3032:                             ;   in Loop: Header=BB0_496 Depth=2
	ldr	w8, [sp, #80]
	add	w8, w8, #1
	str	w8, [sp, #80]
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
	b	LBB0_496
Ltmp14:                                 ; Block address taken
LBB0_3033:                              ;   in Loop: Header=BB0_1 Depth=1
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	adrp	x8, l_arm_lite_block_table_main@PAGE
	add	x8, x8, l_arm_lite_block_table_main@PAGEOFF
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
; %bb.3034:                             ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #76]
	add	w8, w8, #1
	str	w8, [sp, #76]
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
Ltmp16:                                 ; Block address taken
LBB0_3035:
	mov	w0, #0                          ; =0x0
	add	sp, sp, #2, lsl #12             ; =8192
	add	sp, sp, #416
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"x"

l_.str.1:                               ; @.str.1
	.asciz	"."

l_.str.2:                               ; @.str.2
	.asciz	"\n"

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
	.quad	Ltmp12
	.quad	Ltmp13
	.quad	Ltmp14
	.quad	Ltmp15
	.quad	Ltmp16

.zerofill __DATA,__bss,l_movlite_inline_float_detect_tininess,4,2 ; @movlite_inline_float_detect_tininess
.zerofill __DATA,__bss,l_movlite_inline_float_exception_flags,4,2 ; @movlite_inline_float_exception_flags
.zerofill __DATA,__bss,l_movlite_inline_float_rounding_mode,4,2 ; @movlite_inline_float_rounding_mode
	.section	__TEXT,__const
	.p2align	2, 0x0                          ; @movlite_inline_countLeadingZeros32.countLeadingZerosHigh
l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh:
	.long	8                               ; 0x8
	.long	7                               ; 0x7
	.long	6                               ; 0x6
	.long	6                               ; 0x6
	.long	5                               ; 0x5
	.long	5                               ; 0x5
	.long	5                               ; 0x5
	.long	5                               ; 0x5
	.long	4                               ; 0x4
	.long	4                               ; 0x4
	.long	4                               ; 0x4
	.long	4                               ; 0x4
	.long	4                               ; 0x4
	.long	4                               ; 0x4
	.long	4                               ; 0x4
	.long	4                               ; 0x4
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	3                               ; 0x3
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	2                               ; 0x2
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.long	1                               ; 0x1
	.space	512

	.p2align	1, 0x0                          ; @movlite_inline_estimateSqrt32.sqrtOddAdjustments
l_movlite_inline_estimateSqrt32.sqrtOddAdjustments:
	.short	4                               ; 0x4
	.short	34                              ; 0x22
	.short	93                              ; 0x5d
	.short	177                             ; 0xb1
	.short	285                             ; 0x11d
	.short	415                             ; 0x19f
	.short	566                             ; 0x236
	.short	736                             ; 0x2e0
	.short	924                             ; 0x39c
	.short	1128                            ; 0x468
	.short	1349                            ; 0x545
	.short	1585                            ; 0x631
	.short	1835                            ; 0x72b
	.short	2098                            ; 0x832
	.short	2374                            ; 0x946
	.short	2663                            ; 0xa67

	.p2align	1, 0x0                          ; @movlite_inline_estimateSqrt32.sqrtEvenAdjustments
l_movlite_inline_estimateSqrt32.sqrtEvenAdjustments:
	.short	2605                            ; 0xa2d
	.short	2223                            ; 0x8af
	.short	1882                            ; 0x75a
	.short	1577                            ; 0x629
	.short	1306                            ; 0x51a
	.short	1065                            ; 0x429
	.short	854                             ; 0x356
	.short	670                             ; 0x29e
	.short	512                             ; 0x200
	.short	377                             ; 0x179
	.short	265                             ; 0x109
	.short	175                             ; 0xaf
	.short	104                             ; 0x68
	.short	52                              ; 0x34
	.short	18                              ; 0x12
	.short	2                               ; 0x2

.subsections_via_symbols
