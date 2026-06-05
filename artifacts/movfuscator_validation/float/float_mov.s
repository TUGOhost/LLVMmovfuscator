	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	sub	sp, sp, #2960
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w27, -24
	.cfi_offset w28, -32
	str	wzr, [sp, #48]
	fmov	s0, #10.00000000
	str	s0, [sp, #44]
	fmov	s0, #3.00000000
	str	s0, [sp, #40]
	ldr	s0, [sp, #44]
	ldr	s1, [sp, #40]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #2196]
	str	w9, [sp, #2192]
	ldr	w8, [sp, #2196]
	stur	w8, [x29, #-20]
	ldur	w8, [x29, #-20]
	lsr	w8, w8, #31
	str	w8, [sp, #2188]
	ldr	w8, [sp, #2192]
	stur	w8, [x29, #-24]
	ldur	w8, [x29, #-24]
	lsr	w8, w8, #31
	str	w8, [sp, #2184]
	ldr	w8, [sp, #2188]
	ldr	w9, [sp, #2184]
	cmp	w8, w9
	b.ne	LBB0_158
; %bb.1:
	ldr	w8, [sp, #2196]
	ldr	w9, [sp, #2192]
	ldr	w10, [sp, #2188]
	str	w8, [sp, #2632]
	str	w9, [sp, #2628]
	str	w10, [sp, #2624]
	ldr	w8, [sp, #2632]
	stur	w8, [x29, #-28]
	ldur	w8, [x29, #-28]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2608]
	ldr	w8, [sp, #2632]
	stur	w8, [x29, #-32]
	ldur	w8, [x29, #-32]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2620]
	ldr	w8, [sp, #2628]
	stur	w8, [x29, #-36]
	ldur	w8, [x29, #-36]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2604]
	ldr	w8, [sp, #2628]
	stur	w8, [x29, #-40]
	ldur	w8, [x29, #-40]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2616]
	ldr	w8, [sp, #2620]
	ldr	w9, [sp, #2616]
	sub	w8, w8, w9
	str	w8, [sp, #2596]
	ldr	w8, [sp, #2608]
	lsl	w8, w8, #6
	str	w8, [sp, #2608]
	ldr	w8, [sp, #2604]
	lsl	w8, w8, #6
	str	w8, [sp, #2604]
	ldr	w8, [sp, #2596]
	cmp	wzr, w8
	b.ge	LBB0_42
; %bb.2:
	ldr	w8, [sp, #2620]
	cmp	w8, #255
	b.ne	LBB0_32
; %bb.3:
	ldr	w8, [sp, #2608]
	cbz	w8, LBB0_31
; %bb.4:
	ldr	w8, [sp, #2632]
	ldr	w9, [sp, #2628]
	stur	w8, [x29, #-68]
	stur	w9, [x29, #-72]
	ldur	w8, [x29, #-68]
	stur	w8, [x29, #-44]
	ldur	w8, [x29, #-44]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	stur	w8, [x29, #-76]
	ldur	w8, [x29, #-68]
	stur	w8, [x29, #-48]
	ldur	w8, [x29, #-48]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_6
; %bb.5:
	ldur	w8, [x29, #-48]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_6:                                 ; %float32_is_signaling_nan.exit77
	and	w8, w8, #0x1
	stur	w8, [x29, #-80]
	ldur	w8, [x29, #-72]
	stur	w8, [x29, #-52]
	ldur	w8, [x29, #-52]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	stur	w8, [x29, #-84]
	ldur	w8, [x29, #-72]
	stur	w8, [x29, #-56]
	ldur	w8, [x29, #-56]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_8
; %bb.7:
	ldur	w8, [x29, #-56]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_8:                                 ; %float32_is_signaling_nan.exit76
	and	w8, w8, #0x1
	stur	w8, [x29, #-88]
	ldur	w8, [x29, #-68]
	orr	w8, w8, #0x400000
	stur	w8, [x29, #-68]
	ldur	w8, [x29, #-72]
	orr	w8, w8, #0x400000
	stur	w8, [x29, #-72]
	ldur	w8, [x29, #-80]
	ldur	w9, [x29, #-88]
	orr	w8, w8, w9
	cbz	w8, LBB0_10
; %bb.9:
	mov	w8, #16                         ; =0x10
	stur	w8, [x29, #-60]
	ldur	w8, [x29, #-60]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_10:
	ldur	w8, [x29, #-80]
	cbz	w8, LBB0_17
; %bb.11:
	ldur	w8, [x29, #-88]
	cbz	w8, LBB0_13
; %bb.12:
	b	LBB0_21
LBB0_13:
	ldur	w8, [x29, #-84]
	cbz	w8, LBB0_15
; %bb.14:
	ldur	w8, [x29, #-72]
	b	LBB0_16
LBB0_15:
	ldur	w8, [x29, #-68]
LBB0_16:
	stur	w8, [x29, #-64]
	b	LBB0_30
LBB0_17:
	ldur	w8, [x29, #-76]
	cbz	w8, LBB0_29
; %bb.18:
	ldur	w8, [x29, #-88]
	ldur	w9, [x29, #-84]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_20
; %bb.19:
	ldur	w8, [x29, #-68]
	stur	w8, [x29, #-64]
	b	LBB0_30
LBB0_20:
	b	LBB0_21
LBB0_21:
	ldur	w8, [x29, #-68]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-72]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_23
; %bb.22:
	ldur	w8, [x29, #-72]
	stur	w8, [x29, #-64]
	b	LBB0_30
LBB0_23:
	ldur	w8, [x29, #-72]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-68]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_25
; %bb.24:
	ldur	w8, [x29, #-68]
	stur	w8, [x29, #-64]
	b	LBB0_30
LBB0_25:
	ldur	w8, [x29, #-68]
	ldur	w9, [x29, #-72]
	cmp	w8, w9
	b.hs	LBB0_27
; %bb.26:
	ldur	w8, [x29, #-68]
	b	LBB0_28
LBB0_27:
	ldur	w8, [x29, #-72]
LBB0_28:
	stur	w8, [x29, #-64]
	b	LBB0_30
LBB0_29:
	ldur	w8, [x29, #-72]
	stur	w8, [x29, #-64]
LBB0_30:                                ; %propagateFloat32NaN.exit75
	ldur	w8, [x29, #-64]
	str	w8, [sp, #2636]
	b	LBB0_157
LBB0_31:
	ldr	w8, [sp, #2632]
	str	w8, [sp, #2636]
	b	LBB0_157
LBB0_32:
	ldr	w8, [sp, #2616]
	cbnz	w8, LBB0_34
; %bb.33:
	ldr	w8, [sp, #2596]
	sub	w8, w8, #1
	str	w8, [sp, #2596]
	b	LBB0_35
LBB0_34:
	ldr	w8, [sp, #2604]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #2604]
LBB0_35:
	ldr	w8, [sp, #2604]
	ldr	w9, [sp, #2596]
	stur	w8, [x29, #-92]
	stur	w9, [x29, #-96]
	add	x8, sp, #2604
	stur	x8, [x29, #-104]
	ldur	w8, [x29, #-96]
	cbnz	w8, LBB0_37
; %bb.36:
	ldur	w8, [x29, #-92]
	stur	w8, [x29, #-108]
	b	LBB0_41
LBB0_37:
	ldur	w8, [x29, #-96]
	cmp	w8, #32
	b.ge	LBB0_39
; %bb.38:
	ldur	w8, [x29, #-92]
	ldur	w9, [x29, #-96]
	lsr	w8, w8, w9
	ldur	w9, [x29, #-92]
	ldur	w10, [x29, #-96]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	stur	w8, [x29, #-108]
	b	LBB0_40
LBB0_39:
	ldur	w8, [x29, #-92]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	stur	w8, [x29, #-108]
LBB0_40:
	b	LBB0_41
LBB0_41:                                ; %shift32RightJamming.exit74
	ldur	w8, [x29, #-108]
	ldur	x9, [x29, #-104]
	str	w8, [x9]
	ldr	w8, [sp, #2620]
	str	w8, [sp, #2612]
	b	LBB0_116
LBB0_42:
	ldr	w8, [sp, #2596]
	tbz	w8, #31, LBB0_83
; %bb.43:
	ldr	w8, [sp, #2616]
	cmp	w8, #255
	b.ne	LBB0_73
; %bb.44:
	ldr	w8, [sp, #2604]
	cbz	w8, LBB0_72
; %bb.45:
	ldr	w8, [sp, #2632]
	ldr	w9, [sp, #2628]
	stur	w8, [x29, #-136]
	stur	w9, [x29, #-140]
	ldur	w8, [x29, #-136]
	stur	w8, [x29, #-112]
	ldur	w8, [x29, #-112]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	stur	w8, [x29, #-144]
	ldur	w8, [x29, #-136]
	stur	w8, [x29, #-116]
	ldur	w8, [x29, #-116]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_47
; %bb.46:
	ldur	w8, [x29, #-116]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_47:                                ; %float32_is_signaling_nan.exit73
	and	w8, w8, #0x1
	stur	w8, [x29, #-148]
	ldur	w8, [x29, #-140]
	stur	w8, [x29, #-120]
	ldur	w8, [x29, #-120]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	stur	w8, [x29, #-152]
	ldur	w8, [x29, #-140]
	stur	w8, [x29, #-124]
	ldur	w8, [x29, #-124]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_49
; %bb.48:
	ldur	w8, [x29, #-124]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_49:                                ; %float32_is_signaling_nan.exit72
	and	w8, w8, #0x1
	stur	w8, [x29, #-156]
	ldur	w8, [x29, #-136]
	orr	w8, w8, #0x400000
	stur	w8, [x29, #-136]
	ldur	w8, [x29, #-140]
	orr	w8, w8, #0x400000
	stur	w8, [x29, #-140]
	ldur	w8, [x29, #-148]
	ldur	w9, [x29, #-156]
	orr	w8, w8, w9
	cbz	w8, LBB0_51
; %bb.50:
	mov	w8, #16                         ; =0x10
	stur	w8, [x29, #-128]
	ldur	w8, [x29, #-128]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_51:
	ldur	w8, [x29, #-148]
	cbz	w8, LBB0_58
; %bb.52:
	ldur	w8, [x29, #-156]
	cbz	w8, LBB0_54
; %bb.53:
	b	LBB0_62
LBB0_54:
	ldur	w8, [x29, #-152]
	cbz	w8, LBB0_56
; %bb.55:
	ldur	w8, [x29, #-140]
	b	LBB0_57
LBB0_56:
	ldur	w8, [x29, #-136]
LBB0_57:
	stur	w8, [x29, #-132]
	b	LBB0_71
LBB0_58:
	ldur	w8, [x29, #-144]
	cbz	w8, LBB0_70
; %bb.59:
	ldur	w8, [x29, #-156]
	ldur	w9, [x29, #-152]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_61
; %bb.60:
	ldur	w8, [x29, #-136]
	stur	w8, [x29, #-132]
	b	LBB0_71
LBB0_61:
	b	LBB0_62
LBB0_62:
	ldur	w8, [x29, #-136]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-140]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_64
; %bb.63:
	ldur	w8, [x29, #-140]
	stur	w8, [x29, #-132]
	b	LBB0_71
LBB0_64:
	ldur	w8, [x29, #-140]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-136]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_66
; %bb.65:
	ldur	w8, [x29, #-136]
	stur	w8, [x29, #-132]
	b	LBB0_71
LBB0_66:
	ldur	w8, [x29, #-136]
	ldur	w9, [x29, #-140]
	cmp	w8, w9
	b.hs	LBB0_68
; %bb.67:
	ldur	w8, [x29, #-136]
	b	LBB0_69
LBB0_68:
	ldur	w8, [x29, #-140]
LBB0_69:
	stur	w8, [x29, #-132]
	b	LBB0_71
LBB0_70:
	ldur	w8, [x29, #-140]
	stur	w8, [x29, #-132]
LBB0_71:                                ; %propagateFloat32NaN.exit71
	ldur	w8, [x29, #-132]
	str	w8, [sp, #2636]
	b	LBB0_157
LBB0_72:
	ldr	w8, [sp, #2624]
	stur	w8, [x29, #-160]
	mov	w8, #255                        ; =0xff
	stur	w8, [x29, #-164]
	stur	wzr, [x29, #-168]
	ldur	w8, [x29, #-160]
	ldur	w9, [x29, #-164]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-168]
	add	w8, w8, w9
	str	w8, [sp, #2636]
	b	LBB0_157
LBB0_73:
	ldr	w8, [sp, #2620]
	cbnz	w8, LBB0_75
; %bb.74:
	ldr	w8, [sp, #2596]
	add	w8, w8, #1
	str	w8, [sp, #2596]
	b	LBB0_76
LBB0_75:
	ldr	w8, [sp, #2608]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #2608]
LBB0_76:
	ldr	w8, [sp, #2608]
	ldr	w9, [sp, #2596]
	neg	w9, w9
	stur	w8, [x29, #-172]
	stur	w9, [x29, #-176]
	add	x8, sp, #2608
	stur	x8, [x29, #-184]
	ldur	w8, [x29, #-176]
	cbnz	w8, LBB0_78
; %bb.77:
	ldur	w8, [x29, #-172]
	stur	w8, [x29, #-188]
	b	LBB0_82
LBB0_78:
	ldur	w8, [x29, #-176]
	cmp	w8, #32
	b.ge	LBB0_80
; %bb.79:
	ldur	w8, [x29, #-172]
	ldur	w9, [x29, #-176]
	lsr	w8, w8, w9
	ldur	w9, [x29, #-172]
	ldur	w10, [x29, #-176]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	stur	w8, [x29, #-188]
	b	LBB0_81
LBB0_80:
	ldur	w8, [x29, #-172]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	stur	w8, [x29, #-188]
LBB0_81:
	b	LBB0_82
LBB0_82:                                ; %shift32RightJamming.exit70
	ldur	w8, [x29, #-188]
	ldur	x9, [x29, #-184]
	str	w8, [x9]
	ldr	w8, [sp, #2616]
	str	w8, [sp, #2612]
	b	LBB0_116
LBB0_83:
	ldr	w8, [sp, #2620]
	cmp	w8, #255
	b.ne	LBB0_113
; %bb.84:
	ldr	w8, [sp, #2608]
	ldr	w9, [sp, #2604]
	orr	w8, w8, w9
	cbz	w8, LBB0_112
; %bb.85:
	ldr	w8, [sp, #2632]
	ldr	w9, [sp, #2628]
	stur	w8, [x29, #-216]
	stur	w9, [x29, #-220]
	ldur	w8, [x29, #-216]
	stur	w8, [x29, #-192]
	ldur	w8, [x29, #-192]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	stur	w8, [x29, #-224]
	ldur	w8, [x29, #-216]
	stur	w8, [x29, #-196]
	ldur	w8, [x29, #-196]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_87
; %bb.86:
	ldur	w8, [x29, #-196]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_87:                                ; %float32_is_signaling_nan.exit69
	and	w8, w8, #0x1
	stur	w8, [x29, #-228]
	ldur	w8, [x29, #-220]
	stur	w8, [x29, #-200]
	ldur	w8, [x29, #-200]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	stur	w8, [x29, #-232]
	ldur	w8, [x29, #-220]
	stur	w8, [x29, #-204]
	ldur	w8, [x29, #-204]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_89
; %bb.88:
	ldur	w8, [x29, #-204]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_89:                                ; %float32_is_signaling_nan.exit68
	and	w8, w8, #0x1
	stur	w8, [x29, #-236]
	ldur	w8, [x29, #-216]
	orr	w8, w8, #0x400000
	stur	w8, [x29, #-216]
	ldur	w8, [x29, #-220]
	orr	w8, w8, #0x400000
	stur	w8, [x29, #-220]
	ldur	w8, [x29, #-228]
	ldur	w9, [x29, #-236]
	orr	w8, w8, w9
	cbz	w8, LBB0_91
; %bb.90:
	mov	w8, #16                         ; =0x10
	stur	w8, [x29, #-208]
	ldur	w8, [x29, #-208]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_91:
	ldur	w8, [x29, #-228]
	cbz	w8, LBB0_98
; %bb.92:
	ldur	w8, [x29, #-236]
	cbz	w8, LBB0_94
; %bb.93:
	b	LBB0_102
LBB0_94:
	ldur	w8, [x29, #-232]
	cbz	w8, LBB0_96
; %bb.95:
	ldur	w8, [x29, #-220]
	b	LBB0_97
LBB0_96:
	ldur	w8, [x29, #-216]
LBB0_97:
	stur	w8, [x29, #-212]
	b	LBB0_111
LBB0_98:
	ldur	w8, [x29, #-224]
	cbz	w8, LBB0_110
; %bb.99:
	ldur	w8, [x29, #-236]
	ldur	w9, [x29, #-232]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_101
; %bb.100:
	ldur	w8, [x29, #-216]
	stur	w8, [x29, #-212]
	b	LBB0_111
LBB0_101:
	b	LBB0_102
LBB0_102:
	ldur	w8, [x29, #-216]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-220]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_104
; %bb.103:
	ldur	w8, [x29, #-220]
	stur	w8, [x29, #-212]
	b	LBB0_111
LBB0_104:
	ldur	w8, [x29, #-220]
	lsl	w8, w8, #1
	ldur	w9, [x29, #-216]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_106
; %bb.105:
	ldur	w8, [x29, #-216]
	stur	w8, [x29, #-212]
	b	LBB0_111
LBB0_106:
	ldur	w8, [x29, #-216]
	ldur	w9, [x29, #-220]
	cmp	w8, w9
	b.hs	LBB0_108
; %bb.107:
	ldur	w8, [x29, #-216]
	b	LBB0_109
LBB0_108:
	ldur	w8, [x29, #-220]
LBB0_109:
	stur	w8, [x29, #-212]
	b	LBB0_111
LBB0_110:
	ldur	w8, [x29, #-220]
	stur	w8, [x29, #-212]
LBB0_111:                               ; %propagateFloat32NaN.exit67
	ldur	w8, [x29, #-212]
	str	w8, [sp, #2636]
	b	LBB0_157
LBB0_112:
	ldr	w8, [sp, #2632]
	str	w8, [sp, #2636]
	b	LBB0_157
LBB0_113:
	ldr	w8, [sp, #2620]
	cbnz	w8, LBB0_115
; %bb.114:
	ldr	w8, [sp, #2624]
	ldr	w9, [sp, #2608]
	ldr	w10, [sp, #2604]
	add	w9, w9, w10
	lsr	w9, w9, #6
	stur	w8, [x29, #-240]
	stur	wzr, [x29, #-244]
	stur	w9, [x29, #-248]
	ldur	w8, [x29, #-240]
	ldur	w9, [x29, #-244]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-248]
	add	w8, w8, w9
	str	w8, [sp, #2636]
	b	LBB0_157
LBB0_115:
	ldr	w8, [sp, #2608]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #2604]
	add	w8, w8, w9
	str	w8, [sp, #2600]
	ldr	w8, [sp, #2620]
	str	w8, [sp, #2612]
	b	LBB0_119
LBB0_116:
	ldr	w8, [sp, #2608]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #2608]
	ldr	w8, [sp, #2608]
	ldr	w9, [sp, #2604]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #2600]
	ldr	w8, [sp, #2612]
	sub	w8, w8, #1
	str	w8, [sp, #2612]
	ldr	w8, [sp, #2600]
	tbz	w8, #31, LBB0_118
; %bb.117:
	ldr	w8, [sp, #2608]
	ldr	w9, [sp, #2604]
	add	w8, w8, w9
	str	w8, [sp, #2600]
	ldr	w8, [sp, #2612]
	add	w8, w8, #1
	str	w8, [sp, #2612]
LBB0_118:
	b	LBB0_119
LBB0_119:
	ldr	w8, [sp, #2624]
	ldr	w9, [sp, #2612]
	ldr	w10, [sp, #2600]
	str	w8, [sp, #2668]
	str	w9, [sp, #2664]
	str	w10, [sp, #2660]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #2656]
	ldr	w8, [sp, #2656]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2652]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #2648]
	ldr	w8, [sp, #2652]
	cbnz	w8, LBB0_131
; %bb.120:
	ldr	w8, [sp, #2656]
	cmp	w8, #1
	b.ne	LBB0_122
; %bb.121:
	str	wzr, [sp, #2648]
	b	LBB0_130
LBB0_122:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #2648]
	ldr	w8, [sp, #2668]
	cbz	w8, LBB0_126
; %bb.123:
	ldr	w8, [sp, #2656]
	cmp	w8, #3
	b.ne	LBB0_125
; %bb.124:
	str	wzr, [sp, #2648]
LBB0_125:
	b	LBB0_129
LBB0_126:
	ldr	w8, [sp, #2656]
	cmp	w8, #2
	b.ne	LBB0_128
; %bb.127:
	str	wzr, [sp, #2648]
LBB0_128:
	b	LBB0_129
LBB0_129:
	b	LBB0_130
LBB0_130:
	b	LBB0_131
LBB0_131:
	ldr	w8, [sp, #2660]
	and	w8, w8, #0x7f
	str	w8, [sp, #2644]
	ldr	w8, [sp, #2664]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_151
; %bb.132:
	ldr	w8, [sp, #2664]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_135
; %bb.133:
	ldr	w8, [sp, #2664]
	cmp	w8, #253
	b.ne	LBB0_136
; %bb.134:
	ldr	w8, [sp, #2660]
	ldr	w9, [sp, #2648]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_136
LBB0_135:
	mov	w8, #5                          ; =0x5
	stur	w8, [x29, #-252]
	ldur	w8, [x29, #-252]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #2668]
	stur	w8, [x29, #-256]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2716]
	str	wzr, [sp, #2712]
	ldur	w8, [x29, #-256]
	ldr	w9, [sp, #2716]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2712]
	add	w8, w8, w9
	ldr	w9, [sp, #2648]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #2672]
	b	LBB0_156
LBB0_136:
	ldr	w8, [sp, #2664]
	tbz	w8, #31, LBB0_150
; %bb.137:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_140
; %bb.138:
	ldr	w9, [sp, #2664]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_140
; %bb.139:
	ldr	w8, [sp, #2660]
	ldr	w9, [sp, #2648]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_140:
	and	w8, w8, #0x1
	str	w8, [sp, #2640]
	ldr	w8, [sp, #2660]
	ldr	w9, [sp, #2664]
	neg	w9, w9
	str	w8, [sp, #2708]
	str	w9, [sp, #2704]
	add	x8, sp, #2660
	str	x8, [sp, #2696]
	ldr	w8, [sp, #2704]
	cbnz	w8, LBB0_142
; %bb.141:
	ldr	w8, [sp, #2708]
	str	w8, [sp, #2692]
	b	LBB0_146
LBB0_142:
	ldr	w8, [sp, #2704]
	cmp	w8, #32
	b.ge	LBB0_144
; %bb.143:
	ldr	w8, [sp, #2708]
	ldr	w9, [sp, #2704]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2708]
	ldr	w10, [sp, #2704]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2692]
	b	LBB0_145
LBB0_144:
	ldr	w8, [sp, #2708]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2692]
LBB0_145:
	b	LBB0_146
LBB0_146:                               ; %shift32RightJamming.exit66
	ldr	w8, [sp, #2692]
	ldr	x9, [sp, #2696]
	str	w8, [x9]
	str	wzr, [sp, #2664]
	ldr	w8, [sp, #2660]
	and	w8, w8, #0x7f
	str	w8, [sp, #2644]
	ldr	w8, [sp, #2640]
	cbz	w8, LBB0_149
; %bb.147:
	ldr	w8, [sp, #2644]
	cbz	w8, LBB0_149
; %bb.148:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #2688]
	ldr	w8, [sp, #2688]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_149:
	b	LBB0_150
LBB0_150:
	b	LBB0_151
LBB0_151:
	ldr	w8, [sp, #2644]
	cbz	w8, LBB0_153
; %bb.152:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_153:
	ldr	w8, [sp, #2660]
	ldr	w9, [sp, #2648]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #2660]
	ldr	w8, [sp, #2644]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #2652]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #2660]
	and	w8, w9, w8
	str	w8, [sp, #2660]
	ldr	w8, [sp, #2660]
	cbnz	w8, LBB0_155
; %bb.154:
	str	wzr, [sp, #2664]
LBB0_155:
	ldr	w8, [sp, #2668]
	ldr	w9, [sp, #2664]
	ldr	w10, [sp, #2660]
	str	w8, [sp, #2684]
	str	w9, [sp, #2680]
	str	w10, [sp, #2676]
	ldr	w8, [sp, #2684]
	ldr	w9, [sp, #2680]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2676]
	add	w8, w8, w9
	str	w8, [sp, #2672]
LBB0_156:                               ; %roundAndPackFloat32.exit65
	ldr	w8, [sp, #2672]
	str	w8, [sp, #2636]
LBB0_157:                               ; %addFloat32Sigs.exit64
	ldr	w8, [sp, #2636]
	str	w8, [sp, #2200]
	b	LBB0_322
LBB0_158:
	ldr	w8, [sp, #2196]
	ldr	w9, [sp, #2192]
	ldr	w10, [sp, #2188]
	str	w8, [sp, #2240]
	str	w9, [sp, #2236]
	str	w10, [sp, #2232]
	ldr	w8, [sp, #2240]
	str	w8, [sp, #2592]
	ldr	w8, [sp, #2592]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2216]
	ldr	w8, [sp, #2240]
	str	w8, [sp, #2588]
	ldr	w8, [sp, #2588]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2228]
	ldr	w8, [sp, #2236]
	str	w8, [sp, #2584]
	ldr	w8, [sp, #2584]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #2212]
	ldr	w8, [sp, #2236]
	str	w8, [sp, #2580]
	ldr	w8, [sp, #2580]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #2224]
	ldr	w8, [sp, #2228]
	ldr	w9, [sp, #2224]
	sub	w8, w8, w9
	str	w8, [sp, #2204]
	ldr	w8, [sp, #2216]
	lsl	w8, w8, #7
	str	w8, [sp, #2216]
	ldr	w8, [sp, #2212]
	lsl	w8, w8, #7
	str	w8, [sp, #2212]
	ldr	w8, [sp, #2204]
	cmp	wzr, w8
	b.ge	LBB0_160
; %bb.159:
	ldr	w8, [sp, #2228]
	cmp	w8, #255
	b.eq	LBB0_239
	b	LBB0_268
LBB0_160:
	ldr	w8, [sp, #2204]
	tbz	w8, #31, LBB0_162
; %bb.161:
	ldr	w8, [sp, #2224]
	cmp	w8, #255
	b.eq	LBB0_199
	b	LBB0_228
LBB0_162:
	ldr	w8, [sp, #2228]
	cmp	w8, #255
	b.ne	LBB0_192
; %bb.163:
	ldr	w8, [sp, #2216]
	ldr	w9, [sp, #2212]
	orr	w8, w8, w9
	cbz	w8, LBB0_191
; %bb.164:
	ldr	w8, [sp, #2240]
	ldr	w9, [sp, #2236]
	str	w8, [sp, #2552]
	str	w9, [sp, #2548]
	ldr	w8, [sp, #2552]
	str	w8, [sp, #2576]
	ldr	w8, [sp, #2576]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2544]
	ldr	w8, [sp, #2552]
	str	w8, [sp, #2572]
	ldr	w8, [sp, #2572]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_166
; %bb.165:
	ldr	w8, [sp, #2572]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_166:                               ; %float32_is_signaling_nan.exit63
	and	w8, w8, #0x1
	str	w8, [sp, #2540]
	ldr	w8, [sp, #2548]
	str	w8, [sp, #2568]
	ldr	w8, [sp, #2568]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2536]
	ldr	w8, [sp, #2548]
	str	w8, [sp, #2564]
	ldr	w8, [sp, #2564]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_168
; %bb.167:
	ldr	w8, [sp, #2564]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_168:                               ; %float32_is_signaling_nan.exit62
	and	w8, w8, #0x1
	str	w8, [sp, #2532]
	ldr	w8, [sp, #2552]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2552]
	ldr	w8, [sp, #2548]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2548]
	ldr	w8, [sp, #2540]
	ldr	w9, [sp, #2532]
	orr	w8, w8, w9
	cbz	w8, LBB0_170
; %bb.169:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2560]
	ldr	w8, [sp, #2560]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_170:
	ldr	w8, [sp, #2540]
	cbz	w8, LBB0_177
; %bb.171:
	ldr	w8, [sp, #2532]
	cbz	w8, LBB0_173
; %bb.172:
	b	LBB0_181
LBB0_173:
	ldr	w8, [sp, #2536]
	cbz	w8, LBB0_175
; %bb.174:
	ldr	w8, [sp, #2548]
	b	LBB0_176
LBB0_175:
	ldr	w8, [sp, #2552]
LBB0_176:
	str	w8, [sp, #2556]
	b	LBB0_190
LBB0_177:
	ldr	w8, [sp, #2544]
	cbz	w8, LBB0_189
; %bb.178:
	ldr	w8, [sp, #2532]
	ldr	w9, [sp, #2536]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_180
; %bb.179:
	ldr	w8, [sp, #2552]
	str	w8, [sp, #2556]
	b	LBB0_190
LBB0_180:
	b	LBB0_181
LBB0_181:
	ldr	w8, [sp, #2552]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2548]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_183
; %bb.182:
	ldr	w8, [sp, #2548]
	str	w8, [sp, #2556]
	b	LBB0_190
LBB0_183:
	ldr	w8, [sp, #2548]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2552]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_185
; %bb.184:
	ldr	w8, [sp, #2552]
	str	w8, [sp, #2556]
	b	LBB0_190
LBB0_185:
	ldr	w8, [sp, #2552]
	ldr	w9, [sp, #2548]
	cmp	w8, w9
	b.hs	LBB0_187
; %bb.186:
	ldr	w8, [sp, #2552]
	b	LBB0_188
LBB0_187:
	ldr	w8, [sp, #2548]
LBB0_188:
	str	w8, [sp, #2556]
	b	LBB0_190
LBB0_189:
	ldr	w8, [sp, #2548]
	str	w8, [sp, #2556]
LBB0_190:                               ; %propagateFloat32NaN.exit61
	ldr	w8, [sp, #2556]
	str	w8, [sp, #2244]
	b	LBB0_321
LBB0_191:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2528]
	ldr	w8, [sp, #2528]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #2244]
	b	LBB0_321
LBB0_192:
	ldr	w8, [sp, #2228]
	cbnz	w8, LBB0_194
; %bb.193:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #2228]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #2224]
LBB0_194:
	ldr	w8, [sp, #2212]
	ldr	w9, [sp, #2216]
	cmp	w8, w9
	b.hs	LBB0_196
; %bb.195:
	b	LBB0_278
LBB0_196:
	ldr	w8, [sp, #2216]
	ldr	w9, [sp, #2212]
	cmp	w8, w9
	b.hs	LBB0_198
; %bb.197:
	b	LBB0_238
LBB0_198:
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2524]
	str	wzr, [sp, #2520]
	str	wzr, [sp, #2516]
	ldr	w8, [sp, #2524]
	ldr	w9, [sp, #2520]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2516]
	add	w8, w8, w9
	str	w8, [sp, #2244]
	b	LBB0_321
LBB0_199:
	ldr	w8, [sp, #2212]
	cbz	w8, LBB0_227
; %bb.200:
	ldr	w8, [sp, #2240]
	ldr	w9, [sp, #2236]
	str	w8, [sp, #2488]
	str	w9, [sp, #2484]
	ldr	w8, [sp, #2488]
	str	w8, [sp, #2512]
	ldr	w8, [sp, #2512]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2480]
	ldr	w8, [sp, #2488]
	str	w8, [sp, #2508]
	ldr	w8, [sp, #2508]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_202
; %bb.201:
	ldr	w8, [sp, #2508]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_202:                               ; %float32_is_signaling_nan.exit60
	and	w8, w8, #0x1
	str	w8, [sp, #2476]
	ldr	w8, [sp, #2484]
	str	w8, [sp, #2504]
	ldr	w8, [sp, #2504]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2472]
	ldr	w8, [sp, #2484]
	str	w8, [sp, #2500]
	ldr	w8, [sp, #2500]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_204
; %bb.203:
	ldr	w8, [sp, #2500]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_204:                               ; %float32_is_signaling_nan.exit59
	and	w8, w8, #0x1
	str	w8, [sp, #2468]
	ldr	w8, [sp, #2488]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2488]
	ldr	w8, [sp, #2484]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2484]
	ldr	w8, [sp, #2476]
	ldr	w9, [sp, #2468]
	orr	w8, w8, w9
	cbz	w8, LBB0_206
; %bb.205:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2496]
	ldr	w8, [sp, #2496]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_206:
	ldr	w8, [sp, #2476]
	cbz	w8, LBB0_213
; %bb.207:
	ldr	w8, [sp, #2468]
	cbz	w8, LBB0_209
; %bb.208:
	b	LBB0_217
LBB0_209:
	ldr	w8, [sp, #2472]
	cbz	w8, LBB0_211
; %bb.210:
	ldr	w8, [sp, #2484]
	b	LBB0_212
LBB0_211:
	ldr	w8, [sp, #2488]
LBB0_212:
	str	w8, [sp, #2492]
	b	LBB0_226
LBB0_213:
	ldr	w8, [sp, #2480]
	cbz	w8, LBB0_225
; %bb.214:
	ldr	w8, [sp, #2468]
	ldr	w9, [sp, #2472]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_216
; %bb.215:
	ldr	w8, [sp, #2488]
	str	w8, [sp, #2492]
	b	LBB0_226
LBB0_216:
	b	LBB0_217
LBB0_217:
	ldr	w8, [sp, #2488]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2484]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_219
; %bb.218:
	ldr	w8, [sp, #2484]
	str	w8, [sp, #2492]
	b	LBB0_226
LBB0_219:
	ldr	w8, [sp, #2484]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2488]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_221
; %bb.220:
	ldr	w8, [sp, #2488]
	str	w8, [sp, #2492]
	b	LBB0_226
LBB0_221:
	ldr	w8, [sp, #2488]
	ldr	w9, [sp, #2484]
	cmp	w8, w9
	b.hs	LBB0_223
; %bb.222:
	ldr	w8, [sp, #2488]
	b	LBB0_224
LBB0_223:
	ldr	w8, [sp, #2484]
LBB0_224:
	str	w8, [sp, #2492]
	b	LBB0_226
LBB0_225:
	ldr	w8, [sp, #2484]
	str	w8, [sp, #2492]
LBB0_226:                               ; %propagateFloat32NaN.exit58
	ldr	w8, [sp, #2492]
	str	w8, [sp, #2244]
	b	LBB0_321
LBB0_227:
	ldr	w8, [sp, #2232]
	eor	w8, w8, #0x1
	str	w8, [sp, #2464]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2460]
	str	wzr, [sp, #2456]
	ldr	w8, [sp, #2464]
	ldr	w9, [sp, #2460]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2456]
	add	w8, w8, w9
	str	w8, [sp, #2244]
	b	LBB0_321
LBB0_228:
	ldr	w8, [sp, #2228]
	cbnz	w8, LBB0_230
; %bb.229:
	ldr	w8, [sp, #2204]
	add	w8, w8, #1
	str	w8, [sp, #2204]
	b	LBB0_231
LBB0_230:
	ldr	w8, [sp, #2216]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2216]
LBB0_231:
	ldr	w8, [sp, #2216]
	ldr	w9, [sp, #2204]
	neg	w9, w9
	str	w8, [sp, #2452]
	str	w9, [sp, #2448]
	add	x8, sp, #2216
	str	x8, [sp, #2440]
	ldr	w8, [sp, #2448]
	cbnz	w8, LBB0_233
; %bb.232:
	ldr	w8, [sp, #2452]
	str	w8, [sp, #2436]
	b	LBB0_237
LBB0_233:
	ldr	w8, [sp, #2448]
	cmp	w8, #32
	b.ge	LBB0_235
; %bb.234:
	ldr	w8, [sp, #2452]
	ldr	w9, [sp, #2448]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2452]
	ldr	w10, [sp, #2448]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2436]
	b	LBB0_236
LBB0_235:
	ldr	w8, [sp, #2452]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2436]
LBB0_236:
	b	LBB0_237
LBB0_237:                               ; %shift32RightJamming.exit57
	ldr	w8, [sp, #2436]
	ldr	x9, [sp, #2440]
	str	w8, [x9]
	ldr	w8, [sp, #2212]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2212]
LBB0_238:
	ldr	w8, [sp, #2212]
	ldr	w9, [sp, #2216]
	sub	w8, w8, w9
	str	w8, [sp, #2208]
	ldr	w8, [sp, #2224]
	str	w8, [sp, #2220]
	ldr	w8, [sp, #2232]
	eor	w8, w8, #0x1
	str	w8, [sp, #2232]
	b	LBB0_279
LBB0_239:
	ldr	w8, [sp, #2216]
	cbz	w8, LBB0_267
; %bb.240:
	ldr	w8, [sp, #2240]
	ldr	w9, [sp, #2236]
	str	w8, [sp, #2408]
	str	w9, [sp, #2404]
	ldr	w8, [sp, #2408]
	str	w8, [sp, #2432]
	ldr	w8, [sp, #2432]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2400]
	ldr	w8, [sp, #2408]
	str	w8, [sp, #2428]
	ldr	w8, [sp, #2428]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_242
; %bb.241:
	ldr	w8, [sp, #2428]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_242:                               ; %float32_is_signaling_nan.exit56
	and	w8, w8, #0x1
	str	w8, [sp, #2396]
	ldr	w8, [sp, #2404]
	str	w8, [sp, #2424]
	ldr	w8, [sp, #2424]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2392]
	ldr	w8, [sp, #2404]
	str	w8, [sp, #2420]
	ldr	w8, [sp, #2420]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_244
; %bb.243:
	ldr	w8, [sp, #2420]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_244:                               ; %float32_is_signaling_nan.exit55
	and	w8, w8, #0x1
	str	w8, [sp, #2388]
	ldr	w8, [sp, #2408]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2408]
	ldr	w8, [sp, #2404]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2404]
	ldr	w8, [sp, #2396]
	ldr	w9, [sp, #2388]
	orr	w8, w8, w9
	cbz	w8, LBB0_246
; %bb.245:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2416]
	ldr	w8, [sp, #2416]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_246:
	ldr	w8, [sp, #2396]
	cbz	w8, LBB0_253
; %bb.247:
	ldr	w8, [sp, #2388]
	cbz	w8, LBB0_249
; %bb.248:
	b	LBB0_257
LBB0_249:
	ldr	w8, [sp, #2392]
	cbz	w8, LBB0_251
; %bb.250:
	ldr	w8, [sp, #2404]
	b	LBB0_252
LBB0_251:
	ldr	w8, [sp, #2408]
LBB0_252:
	str	w8, [sp, #2412]
	b	LBB0_266
LBB0_253:
	ldr	w8, [sp, #2400]
	cbz	w8, LBB0_265
; %bb.254:
	ldr	w8, [sp, #2388]
	ldr	w9, [sp, #2392]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_256
; %bb.255:
	ldr	w8, [sp, #2408]
	str	w8, [sp, #2412]
	b	LBB0_266
LBB0_256:
	b	LBB0_257
LBB0_257:
	ldr	w8, [sp, #2408]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2404]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_259
; %bb.258:
	ldr	w8, [sp, #2404]
	str	w8, [sp, #2412]
	b	LBB0_266
LBB0_259:
	ldr	w8, [sp, #2404]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2408]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_261
; %bb.260:
	ldr	w8, [sp, #2408]
	str	w8, [sp, #2412]
	b	LBB0_266
LBB0_261:
	ldr	w8, [sp, #2408]
	ldr	w9, [sp, #2404]
	cmp	w8, w9
	b.hs	LBB0_263
; %bb.262:
	ldr	w8, [sp, #2408]
	b	LBB0_264
LBB0_263:
	ldr	w8, [sp, #2404]
LBB0_264:
	str	w8, [sp, #2412]
	b	LBB0_266
LBB0_265:
	ldr	w8, [sp, #2404]
	str	w8, [sp, #2412]
LBB0_266:                               ; %propagateFloat32NaN.exit54
	ldr	w8, [sp, #2412]
	str	w8, [sp, #2244]
	b	LBB0_321
LBB0_267:
	ldr	w8, [sp, #2240]
	str	w8, [sp, #2244]
	b	LBB0_321
LBB0_268:
	ldr	w8, [sp, #2224]
	cbnz	w8, LBB0_270
; %bb.269:
	ldr	w8, [sp, #2204]
	sub	w8, w8, #1
	str	w8, [sp, #2204]
	b	LBB0_271
LBB0_270:
	ldr	w8, [sp, #2212]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2212]
LBB0_271:
	ldr	w8, [sp, #2212]
	ldr	w9, [sp, #2204]
	str	w8, [sp, #2384]
	str	w9, [sp, #2380]
	add	x8, sp, #2212
	str	x8, [sp, #2368]
	ldr	w8, [sp, #2380]
	cbnz	w8, LBB0_273
; %bb.272:
	ldr	w8, [sp, #2384]
	str	w8, [sp, #2364]
	b	LBB0_277
LBB0_273:
	ldr	w8, [sp, #2380]
	cmp	w8, #32
	b.ge	LBB0_275
; %bb.274:
	ldr	w8, [sp, #2384]
	ldr	w9, [sp, #2380]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2384]
	ldr	w10, [sp, #2380]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2364]
	b	LBB0_276
LBB0_275:
	ldr	w8, [sp, #2384]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2364]
LBB0_276:
	b	LBB0_277
LBB0_277:                               ; %shift32RightJamming.exit53
	ldr	w8, [sp, #2364]
	ldr	x9, [sp, #2368]
	str	w8, [x9]
	ldr	w8, [sp, #2216]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #2216]
LBB0_278:
	ldr	w8, [sp, #2216]
	ldr	w9, [sp, #2212]
	sub	w8, w8, w9
	str	w8, [sp, #2208]
	ldr	w8, [sp, #2228]
	str	w8, [sp, #2220]
LBB0_279:
	ldr	w8, [sp, #2220]
	sub	w8, w8, #1
	str	w8, [sp, #2220]
	ldr	w8, [sp, #2232]
	ldr	w9, [sp, #2220]
	ldr	w10, [sp, #2208]
	str	w8, [sp, #2260]
	str	w9, [sp, #2256]
	str	w10, [sp, #2252]
	ldr	w8, [sp, #2252]
	str	w8, [sp, #2360]
	str	wzr, [sp, #2356]
	ldr	w8, [sp, #2360]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_281
; %bb.280:
	ldr	w8, [sp, #2356]
	add	w8, w8, #16
	str	w8, [sp, #2356]
	ldr	w8, [sp, #2360]
	lsl	w8, w8, #16
	str	w8, [sp, #2360]
LBB0_281:
	ldr	w8, [sp, #2360]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_283
; %bb.282:
	ldr	w8, [sp, #2356]
	add	w8, w8, #8
	str	w8, [sp, #2356]
	ldr	w8, [sp, #2360]
	lsl	w8, w8, #8
	str	w8, [sp, #2360]
LBB0_283:                               ; %countLeadingZeros32.exit52
	ldr	w8, [sp, #2360]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #2356]
	add	w8, w9, w8
	str	w8, [sp, #2356]
	ldr	w8, [sp, #2356]
	sub	w8, w8, #1
	str	w8, [sp, #2248]
	ldr	w8, [sp, #2260]
	ldr	w9, [sp, #2256]
	ldr	w10, [sp, #2248]
	sub	w9, w9, w10
	ldr	w10, [sp, #2252]
	ldr	w11, [sp, #2248]
	lsl	w10, w10, w11
	str	w8, [sp, #2292]
	str	w9, [sp, #2288]
	str	w10, [sp, #2284]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #2280]
	ldr	w8, [sp, #2280]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2276]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #2272]
	ldr	w8, [sp, #2276]
	cbnz	w8, LBB0_295
; %bb.284:
	ldr	w8, [sp, #2280]
	cmp	w8, #1
	b.ne	LBB0_286
; %bb.285:
	str	wzr, [sp, #2272]
	b	LBB0_294
LBB0_286:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #2272]
	ldr	w8, [sp, #2292]
	cbz	w8, LBB0_290
; %bb.287:
	ldr	w8, [sp, #2280]
	cmp	w8, #3
	b.ne	LBB0_289
; %bb.288:
	str	wzr, [sp, #2272]
LBB0_289:
	b	LBB0_293
LBB0_290:
	ldr	w8, [sp, #2280]
	cmp	w8, #2
	b.ne	LBB0_292
; %bb.291:
	str	wzr, [sp, #2272]
LBB0_292:
	b	LBB0_293
LBB0_293:
	b	LBB0_294
LBB0_294:
	b	LBB0_295
LBB0_295:
	ldr	w8, [sp, #2284]
	and	w8, w8, #0x7f
	str	w8, [sp, #2268]
	ldr	w8, [sp, #2288]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_315
; %bb.296:
	ldr	w8, [sp, #2288]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_299
; %bb.297:
	ldr	w8, [sp, #2288]
	cmp	w8, #253
	b.ne	LBB0_300
; %bb.298:
	ldr	w8, [sp, #2284]
	ldr	w9, [sp, #2272]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_300
LBB0_299:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #2352]
	ldr	w8, [sp, #2352]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #2292]
	str	w8, [sp, #2348]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2344]
	str	wzr, [sp, #2340]
	ldr	w8, [sp, #2348]
	ldr	w9, [sp, #2344]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2340]
	add	w8, w8, w9
	ldr	w9, [sp, #2272]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #2296]
	b	LBB0_320
LBB0_300:
	ldr	w8, [sp, #2288]
	tbz	w8, #31, LBB0_314
; %bb.301:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_304
; %bb.302:
	ldr	w9, [sp, #2288]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_304
; %bb.303:
	ldr	w8, [sp, #2284]
	ldr	w9, [sp, #2272]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_304:
	and	w8, w8, #0x1
	str	w8, [sp, #2264]
	ldr	w8, [sp, #2284]
	ldr	w9, [sp, #2288]
	neg	w9, w9
	str	w8, [sp, #2336]
	str	w9, [sp, #2332]
	add	x8, sp, #2284
	str	x8, [sp, #2320]
	ldr	w8, [sp, #2332]
	cbnz	w8, LBB0_306
; %bb.305:
	ldr	w8, [sp, #2336]
	str	w8, [sp, #2316]
	b	LBB0_310
LBB0_306:
	ldr	w8, [sp, #2332]
	cmp	w8, #32
	b.ge	LBB0_308
; %bb.307:
	ldr	w8, [sp, #2336]
	ldr	w9, [sp, #2332]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2336]
	ldr	w10, [sp, #2332]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2316]
	b	LBB0_309
LBB0_308:
	ldr	w8, [sp, #2336]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2316]
LBB0_309:
	b	LBB0_310
LBB0_310:                               ; %shift32RightJamming.exit51
	ldr	w8, [sp, #2316]
	ldr	x9, [sp, #2320]
	str	w8, [x9]
	str	wzr, [sp, #2288]
	ldr	w8, [sp, #2284]
	and	w8, w8, #0x7f
	str	w8, [sp, #2268]
	ldr	w8, [sp, #2264]
	cbz	w8, LBB0_313
; %bb.311:
	ldr	w8, [sp, #2268]
	cbz	w8, LBB0_313
; %bb.312:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #2312]
	ldr	w8, [sp, #2312]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_313:
	b	LBB0_314
LBB0_314:
	b	LBB0_315
LBB0_315:
	ldr	w8, [sp, #2268]
	cbz	w8, LBB0_317
; %bb.316:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_317:
	ldr	w8, [sp, #2284]
	ldr	w9, [sp, #2272]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #2284]
	ldr	w8, [sp, #2268]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #2276]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #2284]
	and	w8, w9, w8
	str	w8, [sp, #2284]
	ldr	w8, [sp, #2284]
	cbnz	w8, LBB0_319
; %bb.318:
	str	wzr, [sp, #2288]
LBB0_319:
	ldr	w8, [sp, #2292]
	ldr	w9, [sp, #2288]
	ldr	w10, [sp, #2284]
	str	w8, [sp, #2308]
	str	w9, [sp, #2304]
	str	w10, [sp, #2300]
	ldr	w8, [sp, #2308]
	ldr	w9, [sp, #2304]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2300]
	add	w8, w8, w9
	str	w8, [sp, #2296]
LBB0_320:                               ; %roundAndPackFloat32.exit50
	ldr	w8, [sp, #2296]
	str	w8, [sp, #2244]
LBB0_321:                               ; %subFloat32Sigs.exit49
	ldr	w8, [sp, #2244]
	str	w8, [sp, #2200]
LBB0_322:                               ; %float32_add.exit
	ldr	w8, [sp, #2200]
	fmov	s0, w8
	str	s0, [sp, #36]
	ldr	w8, [sp, #44]
	ldr	w9, [sp, #40]
	ldr	w10, [sp, #36]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	ldr	s0, [sp, #44]
	ldr	s1, [sp, #40]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #1412]
	str	w9, [sp, #1408]
	ldr	w8, [sp, #1412]
	str	w8, [sp, #2180]
	ldr	w8, [sp, #2180]
	lsr	w8, w8, #31
	str	w8, [sp, #1404]
	ldr	w8, [sp, #1408]
	str	w8, [sp, #2176]
	ldr	w8, [sp, #2176]
	lsr	w8, w8, #31
	str	w8, [sp, #1400]
	ldr	w8, [sp, #1404]
	ldr	w9, [sp, #1400]
	cmp	w8, w9
	b.ne	LBB0_487
; %bb.323:
	ldr	w8, [sp, #1412]
	ldr	w9, [sp, #1408]
	ldr	w10, [sp, #1404]
	str	w8, [sp, #1816]
	str	w9, [sp, #1812]
	str	w10, [sp, #1808]
	ldr	w8, [sp, #1816]
	str	w8, [sp, #2172]
	ldr	w8, [sp, #2172]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1792]
	ldr	w8, [sp, #1816]
	str	w8, [sp, #2168]
	ldr	w8, [sp, #2168]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1804]
	ldr	w8, [sp, #1812]
	str	w8, [sp, #2164]
	ldr	w8, [sp, #2164]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1788]
	ldr	w8, [sp, #1812]
	str	w8, [sp, #2160]
	ldr	w8, [sp, #2160]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1800]
	ldr	w8, [sp, #1804]
	ldr	w9, [sp, #1800]
	sub	w8, w8, w9
	str	w8, [sp, #1780]
	ldr	w8, [sp, #1792]
	lsl	w8, w8, #7
	str	w8, [sp, #1792]
	ldr	w8, [sp, #1788]
	lsl	w8, w8, #7
	str	w8, [sp, #1788]
	ldr	w8, [sp, #1780]
	cmp	wzr, w8
	b.ge	LBB0_325
; %bb.324:
	ldr	w8, [sp, #1804]
	cmp	w8, #255
	b.eq	LBB0_404
	b	LBB0_433
LBB0_325:
	ldr	w8, [sp, #1780]
	tbz	w8, #31, LBB0_327
; %bb.326:
	ldr	w8, [sp, #1800]
	cmp	w8, #255
	b.eq	LBB0_364
	b	LBB0_393
LBB0_327:
	ldr	w8, [sp, #1804]
	cmp	w8, #255
	b.ne	LBB0_357
; %bb.328:
	ldr	w8, [sp, #1792]
	ldr	w9, [sp, #1788]
	orr	w8, w8, w9
	cbz	w8, LBB0_356
; %bb.329:
	ldr	w8, [sp, #1816]
	ldr	w9, [sp, #1812]
	str	w8, [sp, #2132]
	str	w9, [sp, #2128]
	ldr	w8, [sp, #2132]
	str	w8, [sp, #2156]
	ldr	w8, [sp, #2156]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2124]
	ldr	w8, [sp, #2132]
	str	w8, [sp, #2152]
	ldr	w8, [sp, #2152]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_331
; %bb.330:
	ldr	w8, [sp, #2152]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_331:                               ; %float32_is_signaling_nan.exit48
	and	w8, w8, #0x1
	str	w8, [sp, #2120]
	ldr	w8, [sp, #2128]
	str	w8, [sp, #2148]
	ldr	w8, [sp, #2148]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2116]
	ldr	w8, [sp, #2128]
	str	w8, [sp, #2144]
	ldr	w8, [sp, #2144]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_333
; %bb.332:
	ldr	w8, [sp, #2144]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_333:                               ; %float32_is_signaling_nan.exit47
	and	w8, w8, #0x1
	str	w8, [sp, #2112]
	ldr	w8, [sp, #2132]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2132]
	ldr	w8, [sp, #2128]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2128]
	ldr	w8, [sp, #2120]
	ldr	w9, [sp, #2112]
	orr	w8, w8, w9
	cbz	w8, LBB0_335
; %bb.334:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2140]
	ldr	w8, [sp, #2140]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_335:
	ldr	w8, [sp, #2120]
	cbz	w8, LBB0_342
; %bb.336:
	ldr	w8, [sp, #2112]
	cbz	w8, LBB0_338
; %bb.337:
	b	LBB0_346
LBB0_338:
	ldr	w8, [sp, #2116]
	cbz	w8, LBB0_340
; %bb.339:
	ldr	w8, [sp, #2128]
	b	LBB0_341
LBB0_340:
	ldr	w8, [sp, #2132]
LBB0_341:
	str	w8, [sp, #2136]
	b	LBB0_355
LBB0_342:
	ldr	w8, [sp, #2124]
	cbz	w8, LBB0_354
; %bb.343:
	ldr	w8, [sp, #2112]
	ldr	w9, [sp, #2116]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_345
; %bb.344:
	ldr	w8, [sp, #2132]
	str	w8, [sp, #2136]
	b	LBB0_355
LBB0_345:
	b	LBB0_346
LBB0_346:
	ldr	w8, [sp, #2132]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2128]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_348
; %bb.347:
	ldr	w8, [sp, #2128]
	str	w8, [sp, #2136]
	b	LBB0_355
LBB0_348:
	ldr	w8, [sp, #2128]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2132]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_350
; %bb.349:
	ldr	w8, [sp, #2132]
	str	w8, [sp, #2136]
	b	LBB0_355
LBB0_350:
	ldr	w8, [sp, #2132]
	ldr	w9, [sp, #2128]
	cmp	w8, w9
	b.hs	LBB0_352
; %bb.351:
	ldr	w8, [sp, #2132]
	b	LBB0_353
LBB0_352:
	ldr	w8, [sp, #2128]
LBB0_353:
	str	w8, [sp, #2136]
	b	LBB0_355
LBB0_354:
	ldr	w8, [sp, #2128]
	str	w8, [sp, #2136]
LBB0_355:                               ; %propagateFloat32NaN.exit46
	ldr	w8, [sp, #2136]
	str	w8, [sp, #1820]
	b	LBB0_486
LBB0_356:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2108]
	ldr	w8, [sp, #2108]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #1820]
	b	LBB0_486
LBB0_357:
	ldr	w8, [sp, #1804]
	cbnz	w8, LBB0_359
; %bb.358:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #1804]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #1800]
LBB0_359:
	ldr	w8, [sp, #1788]
	ldr	w9, [sp, #1792]
	cmp	w8, w9
	b.hs	LBB0_361
; %bb.360:
	b	LBB0_443
LBB0_361:
	ldr	w8, [sp, #1792]
	ldr	w9, [sp, #1788]
	cmp	w8, w9
	b.hs	LBB0_363
; %bb.362:
	b	LBB0_403
LBB0_363:
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #2104]
	str	wzr, [sp, #2100]
	str	wzr, [sp, #2096]
	ldr	w8, [sp, #2104]
	ldr	w9, [sp, #2100]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2096]
	add	w8, w8, w9
	str	w8, [sp, #1820]
	b	LBB0_486
LBB0_364:
	ldr	w8, [sp, #1788]
	cbz	w8, LBB0_392
; %bb.365:
	ldr	w8, [sp, #1816]
	ldr	w9, [sp, #1812]
	str	w8, [sp, #2068]
	str	w9, [sp, #2064]
	ldr	w8, [sp, #2068]
	str	w8, [sp, #2092]
	ldr	w8, [sp, #2092]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2060]
	ldr	w8, [sp, #2068]
	str	w8, [sp, #2088]
	ldr	w8, [sp, #2088]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_367
; %bb.366:
	ldr	w8, [sp, #2088]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_367:                               ; %float32_is_signaling_nan.exit45
	and	w8, w8, #0x1
	str	w8, [sp, #2056]
	ldr	w8, [sp, #2064]
	str	w8, [sp, #2084]
	ldr	w8, [sp, #2084]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2052]
	ldr	w8, [sp, #2064]
	str	w8, [sp, #2080]
	ldr	w8, [sp, #2080]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_369
; %bb.368:
	ldr	w8, [sp, #2080]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_369:                               ; %float32_is_signaling_nan.exit44
	and	w8, w8, #0x1
	str	w8, [sp, #2048]
	ldr	w8, [sp, #2068]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2068]
	ldr	w8, [sp, #2064]
	orr	w8, w8, #0x400000
	str	w8, [sp, #2064]
	ldr	w8, [sp, #2056]
	ldr	w9, [sp, #2048]
	orr	w8, w8, w9
	cbz	w8, LBB0_371
; %bb.370:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #2076]
	ldr	w8, [sp, #2076]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_371:
	ldr	w8, [sp, #2056]
	cbz	w8, LBB0_378
; %bb.372:
	ldr	w8, [sp, #2048]
	cbz	w8, LBB0_374
; %bb.373:
	b	LBB0_382
LBB0_374:
	ldr	w8, [sp, #2052]
	cbz	w8, LBB0_376
; %bb.375:
	ldr	w8, [sp, #2064]
	b	LBB0_377
LBB0_376:
	ldr	w8, [sp, #2068]
LBB0_377:
	str	w8, [sp, #2072]
	b	LBB0_391
LBB0_378:
	ldr	w8, [sp, #2060]
	cbz	w8, LBB0_390
; %bb.379:
	ldr	w8, [sp, #2048]
	ldr	w9, [sp, #2052]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_381
; %bb.380:
	ldr	w8, [sp, #2068]
	str	w8, [sp, #2072]
	b	LBB0_391
LBB0_381:
	b	LBB0_382
LBB0_382:
	ldr	w8, [sp, #2068]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2064]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_384
; %bb.383:
	ldr	w8, [sp, #2064]
	str	w8, [sp, #2072]
	b	LBB0_391
LBB0_384:
	ldr	w8, [sp, #2064]
	lsl	w8, w8, #1
	ldr	w9, [sp, #2068]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_386
; %bb.385:
	ldr	w8, [sp, #2068]
	str	w8, [sp, #2072]
	b	LBB0_391
LBB0_386:
	ldr	w8, [sp, #2068]
	ldr	w9, [sp, #2064]
	cmp	w8, w9
	b.hs	LBB0_388
; %bb.387:
	ldr	w8, [sp, #2068]
	b	LBB0_389
LBB0_388:
	ldr	w8, [sp, #2064]
LBB0_389:
	str	w8, [sp, #2072]
	b	LBB0_391
LBB0_390:
	ldr	w8, [sp, #2064]
	str	w8, [sp, #2072]
LBB0_391:                               ; %propagateFloat32NaN.exit43
	ldr	w8, [sp, #2072]
	str	w8, [sp, #1820]
	b	LBB0_486
LBB0_392:
	ldr	w8, [sp, #1808]
	eor	w8, w8, #0x1
	str	w8, [sp, #2044]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #2040]
	str	wzr, [sp, #2036]
	ldr	w8, [sp, #2044]
	ldr	w9, [sp, #2040]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #2036]
	add	w8, w8, w9
	str	w8, [sp, #1820]
	b	LBB0_486
LBB0_393:
	ldr	w8, [sp, #1804]
	cbnz	w8, LBB0_395
; %bb.394:
	ldr	w8, [sp, #1780]
	add	w8, w8, #1
	str	w8, [sp, #1780]
	b	LBB0_396
LBB0_395:
	ldr	w8, [sp, #1792]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1792]
LBB0_396:
	ldr	w8, [sp, #1792]
	ldr	w9, [sp, #1780]
	neg	w9, w9
	str	w8, [sp, #2032]
	str	w9, [sp, #2028]
	add	x8, sp, #1792
	str	x8, [sp, #2016]
	ldr	w8, [sp, #2028]
	cbnz	w8, LBB0_398
; %bb.397:
	ldr	w8, [sp, #2032]
	str	w8, [sp, #2012]
	b	LBB0_402
LBB0_398:
	ldr	w8, [sp, #2028]
	cmp	w8, #32
	b.ge	LBB0_400
; %bb.399:
	ldr	w8, [sp, #2032]
	ldr	w9, [sp, #2028]
	lsr	w8, w8, w9
	ldr	w9, [sp, #2032]
	ldr	w10, [sp, #2028]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #2012]
	b	LBB0_401
LBB0_400:
	ldr	w8, [sp, #2032]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #2012]
LBB0_401:
	b	LBB0_402
LBB0_402:                               ; %shift32RightJamming.exit42
	ldr	w8, [sp, #2012]
	ldr	x9, [sp, #2016]
	str	w8, [x9]
	ldr	w8, [sp, #1788]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1788]
LBB0_403:
	ldr	w8, [sp, #1788]
	ldr	w9, [sp, #1792]
	sub	w8, w8, w9
	str	w8, [sp, #1784]
	ldr	w8, [sp, #1800]
	str	w8, [sp, #1796]
	ldr	w8, [sp, #1808]
	eor	w8, w8, #0x1
	str	w8, [sp, #1808]
	b	LBB0_444
LBB0_404:
	ldr	w8, [sp, #1792]
	cbz	w8, LBB0_432
; %bb.405:
	ldr	w8, [sp, #1816]
	ldr	w9, [sp, #1812]
	str	w8, [sp, #1984]
	str	w9, [sp, #1980]
	ldr	w8, [sp, #1984]
	str	w8, [sp, #2008]
	ldr	w8, [sp, #2008]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1976]
	ldr	w8, [sp, #1984]
	str	w8, [sp, #2004]
	ldr	w8, [sp, #2004]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_407
; %bb.406:
	ldr	w8, [sp, #2004]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_407:                               ; %float32_is_signaling_nan.exit41
	and	w8, w8, #0x1
	str	w8, [sp, #1972]
	ldr	w8, [sp, #1980]
	str	w8, [sp, #2000]
	ldr	w8, [sp, #2000]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1968]
	ldr	w8, [sp, #1980]
	str	w8, [sp, #1996]
	ldr	w8, [sp, #1996]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_409
; %bb.408:
	ldr	w8, [sp, #1996]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_409:                               ; %float32_is_signaling_nan.exit40
	and	w8, w8, #0x1
	str	w8, [sp, #1964]
	ldr	w8, [sp, #1984]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1984]
	ldr	w8, [sp, #1980]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1980]
	ldr	w8, [sp, #1972]
	ldr	w9, [sp, #1964]
	orr	w8, w8, w9
	cbz	w8, LBB0_411
; %bb.410:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1992]
	ldr	w8, [sp, #1992]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_411:
	ldr	w8, [sp, #1972]
	cbz	w8, LBB0_418
; %bb.412:
	ldr	w8, [sp, #1964]
	cbz	w8, LBB0_414
; %bb.413:
	b	LBB0_422
LBB0_414:
	ldr	w8, [sp, #1968]
	cbz	w8, LBB0_416
; %bb.415:
	ldr	w8, [sp, #1980]
	b	LBB0_417
LBB0_416:
	ldr	w8, [sp, #1984]
LBB0_417:
	str	w8, [sp, #1988]
	b	LBB0_431
LBB0_418:
	ldr	w8, [sp, #1976]
	cbz	w8, LBB0_430
; %bb.419:
	ldr	w8, [sp, #1964]
	ldr	w9, [sp, #1968]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_421
; %bb.420:
	ldr	w8, [sp, #1984]
	str	w8, [sp, #1988]
	b	LBB0_431
LBB0_421:
	b	LBB0_422
LBB0_422:
	ldr	w8, [sp, #1984]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1980]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_424
; %bb.423:
	ldr	w8, [sp, #1980]
	str	w8, [sp, #1988]
	b	LBB0_431
LBB0_424:
	ldr	w8, [sp, #1980]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1984]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_426
; %bb.425:
	ldr	w8, [sp, #1984]
	str	w8, [sp, #1988]
	b	LBB0_431
LBB0_426:
	ldr	w8, [sp, #1984]
	ldr	w9, [sp, #1980]
	cmp	w8, w9
	b.hs	LBB0_428
; %bb.427:
	ldr	w8, [sp, #1984]
	b	LBB0_429
LBB0_428:
	ldr	w8, [sp, #1980]
LBB0_429:
	str	w8, [sp, #1988]
	b	LBB0_431
LBB0_430:
	ldr	w8, [sp, #1980]
	str	w8, [sp, #1988]
LBB0_431:                               ; %propagateFloat32NaN.exit39
	ldr	w8, [sp, #1988]
	str	w8, [sp, #1820]
	b	LBB0_486
LBB0_432:
	ldr	w8, [sp, #1816]
	str	w8, [sp, #1820]
	b	LBB0_486
LBB0_433:
	ldr	w8, [sp, #1800]
	cbnz	w8, LBB0_435
; %bb.434:
	ldr	w8, [sp, #1780]
	sub	w8, w8, #1
	str	w8, [sp, #1780]
	b	LBB0_436
LBB0_435:
	ldr	w8, [sp, #1788]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1788]
LBB0_436:
	ldr	w8, [sp, #1788]
	ldr	w9, [sp, #1780]
	str	w8, [sp, #1960]
	str	w9, [sp, #1956]
	add	x8, sp, #1788
	str	x8, [sp, #1944]
	ldr	w8, [sp, #1956]
	cbnz	w8, LBB0_438
; %bb.437:
	ldr	w8, [sp, #1960]
	str	w8, [sp, #1940]
	b	LBB0_442
LBB0_438:
	ldr	w8, [sp, #1956]
	cmp	w8, #32
	b.ge	LBB0_440
; %bb.439:
	ldr	w8, [sp, #1960]
	ldr	w9, [sp, #1956]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1960]
	ldr	w10, [sp, #1956]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1940]
	b	LBB0_441
LBB0_440:
	ldr	w8, [sp, #1960]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1940]
LBB0_441:
	b	LBB0_442
LBB0_442:                               ; %shift32RightJamming.exit38
	ldr	w8, [sp, #1940]
	ldr	x9, [sp, #1944]
	str	w8, [x9]
	ldr	w8, [sp, #1792]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #1792]
LBB0_443:
	ldr	w8, [sp, #1792]
	ldr	w9, [sp, #1788]
	sub	w8, w8, w9
	str	w8, [sp, #1784]
	ldr	w8, [sp, #1804]
	str	w8, [sp, #1796]
LBB0_444:
	ldr	w8, [sp, #1796]
	sub	w8, w8, #1
	str	w8, [sp, #1796]
	ldr	w8, [sp, #1808]
	ldr	w9, [sp, #1796]
	ldr	w10, [sp, #1784]
	str	w8, [sp, #1836]
	str	w9, [sp, #1832]
	str	w10, [sp, #1828]
	ldr	w8, [sp, #1828]
	str	w8, [sp, #1936]
	str	wzr, [sp, #1932]
	ldr	w8, [sp, #1936]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_446
; %bb.445:
	ldr	w8, [sp, #1932]
	add	w8, w8, #16
	str	w8, [sp, #1932]
	ldr	w8, [sp, #1936]
	lsl	w8, w8, #16
	str	w8, [sp, #1936]
LBB0_446:
	ldr	w8, [sp, #1936]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_448
; %bb.447:
	ldr	w8, [sp, #1932]
	add	w8, w8, #8
	str	w8, [sp, #1932]
	ldr	w8, [sp, #1936]
	lsl	w8, w8, #8
	str	w8, [sp, #1936]
LBB0_448:                               ; %countLeadingZeros32.exit37
	ldr	w8, [sp, #1936]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1932]
	add	w8, w9, w8
	str	w8, [sp, #1932]
	ldr	w8, [sp, #1932]
	sub	w8, w8, #1
	str	w8, [sp, #1824]
	ldr	w8, [sp, #1836]
	ldr	w9, [sp, #1832]
	ldr	w10, [sp, #1824]
	sub	w9, w9, w10
	ldr	w10, [sp, #1828]
	ldr	w11, [sp, #1824]
	lsl	w10, w10, w11
	str	w8, [sp, #1868]
	str	w9, [sp, #1864]
	str	w10, [sp, #1860]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1856]
	ldr	w8, [sp, #1856]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1852]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1848]
	ldr	w8, [sp, #1852]
	cbnz	w8, LBB0_460
; %bb.449:
	ldr	w8, [sp, #1856]
	cmp	w8, #1
	b.ne	LBB0_451
; %bb.450:
	str	wzr, [sp, #1848]
	b	LBB0_459
LBB0_451:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1848]
	ldr	w8, [sp, #1868]
	cbz	w8, LBB0_455
; %bb.452:
	ldr	w8, [sp, #1856]
	cmp	w8, #3
	b.ne	LBB0_454
; %bb.453:
	str	wzr, [sp, #1848]
LBB0_454:
	b	LBB0_458
LBB0_455:
	ldr	w8, [sp, #1856]
	cmp	w8, #2
	b.ne	LBB0_457
; %bb.456:
	str	wzr, [sp, #1848]
LBB0_457:
	b	LBB0_458
LBB0_458:
	b	LBB0_459
LBB0_459:
	b	LBB0_460
LBB0_460:
	ldr	w8, [sp, #1860]
	and	w8, w8, #0x7f
	str	w8, [sp, #1844]
	ldr	w8, [sp, #1864]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_480
; %bb.461:
	ldr	w8, [sp, #1864]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_464
; %bb.462:
	ldr	w8, [sp, #1864]
	cmp	w8, #253
	b.ne	LBB0_465
; %bb.463:
	ldr	w8, [sp, #1860]
	ldr	w9, [sp, #1848]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_465
LBB0_464:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1928]
	ldr	w8, [sp, #1928]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1868]
	str	w8, [sp, #1924]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1920]
	str	wzr, [sp, #1916]
	ldr	w8, [sp, #1924]
	ldr	w9, [sp, #1920]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1916]
	add	w8, w8, w9
	ldr	w9, [sp, #1848]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1872]
	b	LBB0_485
LBB0_465:
	ldr	w8, [sp, #1864]
	tbz	w8, #31, LBB0_479
; %bb.466:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_469
; %bb.467:
	ldr	w9, [sp, #1864]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_469
; %bb.468:
	ldr	w8, [sp, #1860]
	ldr	w9, [sp, #1848]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_469:
	and	w8, w8, #0x1
	str	w8, [sp, #1840]
	ldr	w8, [sp, #1860]
	ldr	w9, [sp, #1864]
	neg	w9, w9
	str	w8, [sp, #1912]
	str	w9, [sp, #1908]
	add	x8, sp, #1860
	str	x8, [sp, #1896]
	ldr	w8, [sp, #1908]
	cbnz	w8, LBB0_471
; %bb.470:
	ldr	w8, [sp, #1912]
	str	w8, [sp, #1892]
	b	LBB0_475
LBB0_471:
	ldr	w8, [sp, #1908]
	cmp	w8, #32
	b.ge	LBB0_473
; %bb.472:
	ldr	w8, [sp, #1912]
	ldr	w9, [sp, #1908]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1912]
	ldr	w10, [sp, #1908]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1892]
	b	LBB0_474
LBB0_473:
	ldr	w8, [sp, #1912]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1892]
LBB0_474:
	b	LBB0_475
LBB0_475:                               ; %shift32RightJamming.exit36
	ldr	w8, [sp, #1892]
	ldr	x9, [sp, #1896]
	str	w8, [x9]
	str	wzr, [sp, #1864]
	ldr	w8, [sp, #1860]
	and	w8, w8, #0x7f
	str	w8, [sp, #1844]
	ldr	w8, [sp, #1840]
	cbz	w8, LBB0_478
; %bb.476:
	ldr	w8, [sp, #1844]
	cbz	w8, LBB0_478
; %bb.477:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1888]
	ldr	w8, [sp, #1888]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_478:
	b	LBB0_479
LBB0_479:
	b	LBB0_480
LBB0_480:
	ldr	w8, [sp, #1844]
	cbz	w8, LBB0_482
; %bb.481:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_482:
	ldr	w8, [sp, #1860]
	ldr	w9, [sp, #1848]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1860]
	ldr	w8, [sp, #1844]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1852]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1860]
	and	w8, w9, w8
	str	w8, [sp, #1860]
	ldr	w8, [sp, #1860]
	cbnz	w8, LBB0_484
; %bb.483:
	str	wzr, [sp, #1864]
LBB0_484:
	ldr	w8, [sp, #1868]
	ldr	w9, [sp, #1864]
	ldr	w10, [sp, #1860]
	str	w8, [sp, #1884]
	str	w9, [sp, #1880]
	str	w10, [sp, #1876]
	ldr	w8, [sp, #1884]
	ldr	w9, [sp, #1880]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1876]
	add	w8, w8, w9
	str	w8, [sp, #1872]
LBB0_485:                               ; %roundAndPackFloat32.exit35
	ldr	w8, [sp, #1872]
	str	w8, [sp, #1820]
LBB0_486:                               ; %subFloat32Sigs.exit
	ldr	w8, [sp, #1820]
	str	w8, [sp, #1416]
	b	LBB0_644
LBB0_487:
	ldr	w8, [sp, #1412]
	ldr	w9, [sp, #1408]
	ldr	w10, [sp, #1404]
	str	w8, [sp, #1456]
	str	w9, [sp, #1452]
	str	w10, [sp, #1448]
	ldr	w8, [sp, #1456]
	str	w8, [sp, #1776]
	ldr	w8, [sp, #1776]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1432]
	ldr	w8, [sp, #1456]
	str	w8, [sp, #1772]
	ldr	w8, [sp, #1772]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1444]
	ldr	w8, [sp, #1452]
	str	w8, [sp, #1768]
	ldr	w8, [sp, #1768]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1428]
	ldr	w8, [sp, #1452]
	str	w8, [sp, #1764]
	ldr	w8, [sp, #1764]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1440]
	ldr	w8, [sp, #1444]
	ldr	w9, [sp, #1440]
	sub	w8, w8, w9
	str	w8, [sp, #1420]
	ldr	w8, [sp, #1432]
	lsl	w8, w8, #6
	str	w8, [sp, #1432]
	ldr	w8, [sp, #1428]
	lsl	w8, w8, #6
	str	w8, [sp, #1428]
	ldr	w8, [sp, #1420]
	cmp	wzr, w8
	b.ge	LBB0_528
; %bb.488:
	ldr	w8, [sp, #1444]
	cmp	w8, #255
	b.ne	LBB0_518
; %bb.489:
	ldr	w8, [sp, #1432]
	cbz	w8, LBB0_517
; %bb.490:
	ldr	w8, [sp, #1456]
	ldr	w9, [sp, #1452]
	str	w8, [sp, #1736]
	str	w9, [sp, #1732]
	ldr	w8, [sp, #1736]
	str	w8, [sp, #1760]
	ldr	w8, [sp, #1760]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1728]
	ldr	w8, [sp, #1736]
	str	w8, [sp, #1756]
	ldr	w8, [sp, #1756]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_492
; %bb.491:
	ldr	w8, [sp, #1756]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_492:                               ; %float32_is_signaling_nan.exit34
	and	w8, w8, #0x1
	str	w8, [sp, #1724]
	ldr	w8, [sp, #1732]
	str	w8, [sp, #1752]
	ldr	w8, [sp, #1752]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1720]
	ldr	w8, [sp, #1732]
	str	w8, [sp, #1748]
	ldr	w8, [sp, #1748]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_494
; %bb.493:
	ldr	w8, [sp, #1748]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_494:                               ; %float32_is_signaling_nan.exit33
	and	w8, w8, #0x1
	str	w8, [sp, #1716]
	ldr	w8, [sp, #1736]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1736]
	ldr	w8, [sp, #1732]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1732]
	ldr	w8, [sp, #1724]
	ldr	w9, [sp, #1716]
	orr	w8, w8, w9
	cbz	w8, LBB0_496
; %bb.495:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1744]
	ldr	w8, [sp, #1744]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_496:
	ldr	w8, [sp, #1724]
	cbz	w8, LBB0_503
; %bb.497:
	ldr	w8, [sp, #1716]
	cbz	w8, LBB0_499
; %bb.498:
	b	LBB0_507
LBB0_499:
	ldr	w8, [sp, #1720]
	cbz	w8, LBB0_501
; %bb.500:
	ldr	w8, [sp, #1732]
	b	LBB0_502
LBB0_501:
	ldr	w8, [sp, #1736]
LBB0_502:
	str	w8, [sp, #1740]
	b	LBB0_516
LBB0_503:
	ldr	w8, [sp, #1728]
	cbz	w8, LBB0_515
; %bb.504:
	ldr	w8, [sp, #1716]
	ldr	w9, [sp, #1720]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_506
; %bb.505:
	ldr	w8, [sp, #1736]
	str	w8, [sp, #1740]
	b	LBB0_516
LBB0_506:
	b	LBB0_507
LBB0_507:
	ldr	w8, [sp, #1736]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1732]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_509
; %bb.508:
	ldr	w8, [sp, #1732]
	str	w8, [sp, #1740]
	b	LBB0_516
LBB0_509:
	ldr	w8, [sp, #1732]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1736]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_511
; %bb.510:
	ldr	w8, [sp, #1736]
	str	w8, [sp, #1740]
	b	LBB0_516
LBB0_511:
	ldr	w8, [sp, #1736]
	ldr	w9, [sp, #1732]
	cmp	w8, w9
	b.hs	LBB0_513
; %bb.512:
	ldr	w8, [sp, #1736]
	b	LBB0_514
LBB0_513:
	ldr	w8, [sp, #1732]
LBB0_514:
	str	w8, [sp, #1740]
	b	LBB0_516
LBB0_515:
	ldr	w8, [sp, #1732]
	str	w8, [sp, #1740]
LBB0_516:                               ; %propagateFloat32NaN.exit32
	ldr	w8, [sp, #1740]
	str	w8, [sp, #1460]
	b	LBB0_643
LBB0_517:
	ldr	w8, [sp, #1456]
	str	w8, [sp, #1460]
	b	LBB0_643
LBB0_518:
	ldr	w8, [sp, #1440]
	cbnz	w8, LBB0_520
; %bb.519:
	ldr	w8, [sp, #1420]
	sub	w8, w8, #1
	str	w8, [sp, #1420]
	b	LBB0_521
LBB0_520:
	ldr	w8, [sp, #1428]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1428]
LBB0_521:
	ldr	w8, [sp, #1428]
	ldr	w9, [sp, #1420]
	str	w8, [sp, #1712]
	str	w9, [sp, #1708]
	add	x8, sp, #1428
	str	x8, [sp, #1696]
	ldr	w8, [sp, #1708]
	cbnz	w8, LBB0_523
; %bb.522:
	ldr	w8, [sp, #1712]
	str	w8, [sp, #1692]
	b	LBB0_527
LBB0_523:
	ldr	w8, [sp, #1708]
	cmp	w8, #32
	b.ge	LBB0_525
; %bb.524:
	ldr	w8, [sp, #1712]
	ldr	w9, [sp, #1708]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1712]
	ldr	w10, [sp, #1708]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1692]
	b	LBB0_526
LBB0_525:
	ldr	w8, [sp, #1712]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1692]
LBB0_526:
	b	LBB0_527
LBB0_527:                               ; %shift32RightJamming.exit31
	ldr	w8, [sp, #1692]
	ldr	x9, [sp, #1696]
	str	w8, [x9]
	ldr	w8, [sp, #1444]
	str	w8, [sp, #1436]
	b	LBB0_602
LBB0_528:
	ldr	w8, [sp, #1420]
	tbz	w8, #31, LBB0_569
; %bb.529:
	ldr	w8, [sp, #1440]
	cmp	w8, #255
	b.ne	LBB0_559
; %bb.530:
	ldr	w8, [sp, #1428]
	cbz	w8, LBB0_558
; %bb.531:
	ldr	w8, [sp, #1456]
	ldr	w9, [sp, #1452]
	str	w8, [sp, #1664]
	str	w9, [sp, #1660]
	ldr	w8, [sp, #1664]
	str	w8, [sp, #1688]
	ldr	w8, [sp, #1688]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1656]
	ldr	w8, [sp, #1664]
	str	w8, [sp, #1684]
	ldr	w8, [sp, #1684]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_533
; %bb.532:
	ldr	w8, [sp, #1684]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_533:                               ; %float32_is_signaling_nan.exit30
	and	w8, w8, #0x1
	str	w8, [sp, #1652]
	ldr	w8, [sp, #1660]
	str	w8, [sp, #1680]
	ldr	w8, [sp, #1680]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1648]
	ldr	w8, [sp, #1660]
	str	w8, [sp, #1676]
	ldr	w8, [sp, #1676]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_535
; %bb.534:
	ldr	w8, [sp, #1676]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_535:                               ; %float32_is_signaling_nan.exit29
	and	w8, w8, #0x1
	str	w8, [sp, #1644]
	ldr	w8, [sp, #1664]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1664]
	ldr	w8, [sp, #1660]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1660]
	ldr	w8, [sp, #1652]
	ldr	w9, [sp, #1644]
	orr	w8, w8, w9
	cbz	w8, LBB0_537
; %bb.536:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1672]
	ldr	w8, [sp, #1672]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_537:
	ldr	w8, [sp, #1652]
	cbz	w8, LBB0_544
; %bb.538:
	ldr	w8, [sp, #1644]
	cbz	w8, LBB0_540
; %bb.539:
	b	LBB0_548
LBB0_540:
	ldr	w8, [sp, #1648]
	cbz	w8, LBB0_542
; %bb.541:
	ldr	w8, [sp, #1660]
	b	LBB0_543
LBB0_542:
	ldr	w8, [sp, #1664]
LBB0_543:
	str	w8, [sp, #1668]
	b	LBB0_557
LBB0_544:
	ldr	w8, [sp, #1656]
	cbz	w8, LBB0_556
; %bb.545:
	ldr	w8, [sp, #1644]
	ldr	w9, [sp, #1648]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_547
; %bb.546:
	ldr	w8, [sp, #1664]
	str	w8, [sp, #1668]
	b	LBB0_557
LBB0_547:
	b	LBB0_548
LBB0_548:
	ldr	w8, [sp, #1664]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1660]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_550
; %bb.549:
	ldr	w8, [sp, #1660]
	str	w8, [sp, #1668]
	b	LBB0_557
LBB0_550:
	ldr	w8, [sp, #1660]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1664]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_552
; %bb.551:
	ldr	w8, [sp, #1664]
	str	w8, [sp, #1668]
	b	LBB0_557
LBB0_552:
	ldr	w8, [sp, #1664]
	ldr	w9, [sp, #1660]
	cmp	w8, w9
	b.hs	LBB0_554
; %bb.553:
	ldr	w8, [sp, #1664]
	b	LBB0_555
LBB0_554:
	ldr	w8, [sp, #1660]
LBB0_555:
	str	w8, [sp, #1668]
	b	LBB0_557
LBB0_556:
	ldr	w8, [sp, #1660]
	str	w8, [sp, #1668]
LBB0_557:                               ; %propagateFloat32NaN.exit28
	ldr	w8, [sp, #1668]
	str	w8, [sp, #1460]
	b	LBB0_643
LBB0_558:
	ldr	w8, [sp, #1448]
	str	w8, [sp, #1640]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1636]
	str	wzr, [sp, #1632]
	ldr	w8, [sp, #1640]
	ldr	w9, [sp, #1636]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1632]
	add	w8, w8, w9
	str	w8, [sp, #1460]
	b	LBB0_643
LBB0_559:
	ldr	w8, [sp, #1444]
	cbnz	w8, LBB0_561
; %bb.560:
	ldr	w8, [sp, #1420]
	add	w8, w8, #1
	str	w8, [sp, #1420]
	b	LBB0_562
LBB0_561:
	ldr	w8, [sp, #1432]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1432]
LBB0_562:
	ldr	w8, [sp, #1432]
	ldr	w9, [sp, #1420]
	neg	w9, w9
	str	w8, [sp, #1628]
	str	w9, [sp, #1624]
	add	x8, sp, #1432
	str	x8, [sp, #1616]
	ldr	w8, [sp, #1624]
	cbnz	w8, LBB0_564
; %bb.563:
	ldr	w8, [sp, #1628]
	str	w8, [sp, #1612]
	b	LBB0_568
LBB0_564:
	ldr	w8, [sp, #1624]
	cmp	w8, #32
	b.ge	LBB0_566
; %bb.565:
	ldr	w8, [sp, #1628]
	ldr	w9, [sp, #1624]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1628]
	ldr	w10, [sp, #1624]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1612]
	b	LBB0_567
LBB0_566:
	ldr	w8, [sp, #1628]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1612]
LBB0_567:
	b	LBB0_568
LBB0_568:                               ; %shift32RightJamming.exit27
	ldr	w8, [sp, #1612]
	ldr	x9, [sp, #1616]
	str	w8, [x9]
	ldr	w8, [sp, #1440]
	str	w8, [sp, #1436]
	b	LBB0_602
LBB0_569:
	ldr	w8, [sp, #1444]
	cmp	w8, #255
	b.ne	LBB0_599
; %bb.570:
	ldr	w8, [sp, #1432]
	ldr	w9, [sp, #1428]
	orr	w8, w8, w9
	cbz	w8, LBB0_598
; %bb.571:
	ldr	w8, [sp, #1456]
	ldr	w9, [sp, #1452]
	str	w8, [sp, #1584]
	str	w9, [sp, #1580]
	ldr	w8, [sp, #1584]
	str	w8, [sp, #1608]
	ldr	w8, [sp, #1608]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1576]
	ldr	w8, [sp, #1584]
	str	w8, [sp, #1604]
	ldr	w8, [sp, #1604]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_573
; %bb.572:
	ldr	w8, [sp, #1604]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_573:                               ; %float32_is_signaling_nan.exit26
	and	w8, w8, #0x1
	str	w8, [sp, #1572]
	ldr	w8, [sp, #1580]
	str	w8, [sp, #1600]
	ldr	w8, [sp, #1600]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1568]
	ldr	w8, [sp, #1580]
	str	w8, [sp, #1596]
	ldr	w8, [sp, #1596]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_575
; %bb.574:
	ldr	w8, [sp, #1596]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_575:                               ; %float32_is_signaling_nan.exit25
	and	w8, w8, #0x1
	str	w8, [sp, #1564]
	ldr	w8, [sp, #1584]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1584]
	ldr	w8, [sp, #1580]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1580]
	ldr	w8, [sp, #1572]
	ldr	w9, [sp, #1564]
	orr	w8, w8, w9
	cbz	w8, LBB0_577
; %bb.576:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1592]
	ldr	w8, [sp, #1592]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_577:
	ldr	w8, [sp, #1572]
	cbz	w8, LBB0_584
; %bb.578:
	ldr	w8, [sp, #1564]
	cbz	w8, LBB0_580
; %bb.579:
	b	LBB0_588
LBB0_580:
	ldr	w8, [sp, #1568]
	cbz	w8, LBB0_582
; %bb.581:
	ldr	w8, [sp, #1580]
	b	LBB0_583
LBB0_582:
	ldr	w8, [sp, #1584]
LBB0_583:
	str	w8, [sp, #1588]
	b	LBB0_597
LBB0_584:
	ldr	w8, [sp, #1576]
	cbz	w8, LBB0_596
; %bb.585:
	ldr	w8, [sp, #1564]
	ldr	w9, [sp, #1568]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_587
; %bb.586:
	ldr	w8, [sp, #1584]
	str	w8, [sp, #1588]
	b	LBB0_597
LBB0_587:
	b	LBB0_588
LBB0_588:
	ldr	w8, [sp, #1584]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1580]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_590
; %bb.589:
	ldr	w8, [sp, #1580]
	str	w8, [sp, #1588]
	b	LBB0_597
LBB0_590:
	ldr	w8, [sp, #1580]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1584]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_592
; %bb.591:
	ldr	w8, [sp, #1584]
	str	w8, [sp, #1588]
	b	LBB0_597
LBB0_592:
	ldr	w8, [sp, #1584]
	ldr	w9, [sp, #1580]
	cmp	w8, w9
	b.hs	LBB0_594
; %bb.593:
	ldr	w8, [sp, #1584]
	b	LBB0_595
LBB0_594:
	ldr	w8, [sp, #1580]
LBB0_595:
	str	w8, [sp, #1588]
	b	LBB0_597
LBB0_596:
	ldr	w8, [sp, #1580]
	str	w8, [sp, #1588]
LBB0_597:                               ; %propagateFloat32NaN.exit24
	ldr	w8, [sp, #1588]
	str	w8, [sp, #1460]
	b	LBB0_643
LBB0_598:
	ldr	w8, [sp, #1456]
	str	w8, [sp, #1460]
	b	LBB0_643
LBB0_599:
	ldr	w8, [sp, #1444]
	cbnz	w8, LBB0_601
; %bb.600:
	ldr	w8, [sp, #1448]
	ldr	w9, [sp, #1432]
	ldr	w10, [sp, #1428]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #1560]
	str	wzr, [sp, #1556]
	str	w9, [sp, #1552]
	ldr	w8, [sp, #1560]
	ldr	w9, [sp, #1556]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1552]
	add	w8, w8, w9
	str	w8, [sp, #1460]
	b	LBB0_643
LBB0_601:
	ldr	w8, [sp, #1432]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #1428]
	add	w8, w8, w9
	str	w8, [sp, #1424]
	ldr	w8, [sp, #1444]
	str	w8, [sp, #1436]
	b	LBB0_605
LBB0_602:
	ldr	w8, [sp, #1432]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #1432]
	ldr	w8, [sp, #1432]
	ldr	w9, [sp, #1428]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #1424]
	ldr	w8, [sp, #1436]
	sub	w8, w8, #1
	str	w8, [sp, #1436]
	ldr	w8, [sp, #1424]
	tbz	w8, #31, LBB0_604
; %bb.603:
	ldr	w8, [sp, #1432]
	ldr	w9, [sp, #1428]
	add	w8, w8, w9
	str	w8, [sp, #1424]
	ldr	w8, [sp, #1436]
	add	w8, w8, #1
	str	w8, [sp, #1436]
LBB0_604:
	b	LBB0_605
LBB0_605:
	ldr	w8, [sp, #1448]
	ldr	w9, [sp, #1436]
	ldr	w10, [sp, #1424]
	str	w8, [sp, #1492]
	str	w9, [sp, #1488]
	str	w10, [sp, #1484]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1480]
	ldr	w8, [sp, #1480]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1476]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1472]
	ldr	w8, [sp, #1476]
	cbnz	w8, LBB0_617
; %bb.606:
	ldr	w8, [sp, #1480]
	cmp	w8, #1
	b.ne	LBB0_608
; %bb.607:
	str	wzr, [sp, #1472]
	b	LBB0_616
LBB0_608:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1472]
	ldr	w8, [sp, #1492]
	cbz	w8, LBB0_612
; %bb.609:
	ldr	w8, [sp, #1480]
	cmp	w8, #3
	b.ne	LBB0_611
; %bb.610:
	str	wzr, [sp, #1472]
LBB0_611:
	b	LBB0_615
LBB0_612:
	ldr	w8, [sp, #1480]
	cmp	w8, #2
	b.ne	LBB0_614
; %bb.613:
	str	wzr, [sp, #1472]
LBB0_614:
	b	LBB0_615
LBB0_615:
	b	LBB0_616
LBB0_616:
	b	LBB0_617
LBB0_617:
	ldr	w8, [sp, #1484]
	and	w8, w8, #0x7f
	str	w8, [sp, #1468]
	ldr	w8, [sp, #1488]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_637
; %bb.618:
	ldr	w8, [sp, #1488]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_621
; %bb.619:
	ldr	w8, [sp, #1488]
	cmp	w8, #253
	b.ne	LBB0_622
; %bb.620:
	ldr	w8, [sp, #1484]
	ldr	w9, [sp, #1472]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_622
LBB0_621:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1548]
	ldr	w8, [sp, #1548]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1492]
	str	w8, [sp, #1544]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1540]
	str	wzr, [sp, #1536]
	ldr	w8, [sp, #1544]
	ldr	w9, [sp, #1540]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1536]
	add	w8, w8, w9
	ldr	w9, [sp, #1472]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1496]
	b	LBB0_642
LBB0_622:
	ldr	w8, [sp, #1488]
	tbz	w8, #31, LBB0_636
; %bb.623:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_626
; %bb.624:
	ldr	w9, [sp, #1488]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_626
; %bb.625:
	ldr	w8, [sp, #1484]
	ldr	w9, [sp, #1472]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_626:
	and	w8, w8, #0x1
	str	w8, [sp, #1464]
	ldr	w8, [sp, #1484]
	ldr	w9, [sp, #1488]
	neg	w9, w9
	str	w8, [sp, #1532]
	str	w9, [sp, #1528]
	add	x8, sp, #1484
	str	x8, [sp, #1520]
	ldr	w8, [sp, #1528]
	cbnz	w8, LBB0_628
; %bb.627:
	ldr	w8, [sp, #1532]
	str	w8, [sp, #1516]
	b	LBB0_632
LBB0_628:
	ldr	w8, [sp, #1528]
	cmp	w8, #32
	b.ge	LBB0_630
; %bb.629:
	ldr	w8, [sp, #1532]
	ldr	w9, [sp, #1528]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1532]
	ldr	w10, [sp, #1528]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1516]
	b	LBB0_631
LBB0_630:
	ldr	w8, [sp, #1532]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1516]
LBB0_631:
	b	LBB0_632
LBB0_632:                               ; %shift32RightJamming.exit23
	ldr	w8, [sp, #1516]
	ldr	x9, [sp, #1520]
	str	w8, [x9]
	str	wzr, [sp, #1488]
	ldr	w8, [sp, #1484]
	and	w8, w8, #0x7f
	str	w8, [sp, #1468]
	ldr	w8, [sp, #1464]
	cbz	w8, LBB0_635
; %bb.633:
	ldr	w8, [sp, #1468]
	cbz	w8, LBB0_635
; %bb.634:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1512]
	ldr	w8, [sp, #1512]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_635:
	b	LBB0_636
LBB0_636:
	b	LBB0_637
LBB0_637:
	ldr	w8, [sp, #1468]
	cbz	w8, LBB0_639
; %bb.638:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_639:
	ldr	w8, [sp, #1484]
	ldr	w9, [sp, #1472]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1484]
	ldr	w8, [sp, #1468]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1476]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1484]
	and	w8, w9, w8
	str	w8, [sp, #1484]
	ldr	w8, [sp, #1484]
	cbnz	w8, LBB0_641
; %bb.640:
	str	wzr, [sp, #1488]
LBB0_641:
	ldr	w8, [sp, #1492]
	ldr	w9, [sp, #1488]
	ldr	w10, [sp, #1484]
	str	w8, [sp, #1508]
	str	w9, [sp, #1504]
	str	w10, [sp, #1500]
	ldr	w8, [sp, #1508]
	ldr	w9, [sp, #1504]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1500]
	add	w8, w8, w9
	str	w8, [sp, #1496]
LBB0_642:                               ; %roundAndPackFloat32.exit22
	ldr	w8, [sp, #1496]
	str	w8, [sp, #1460]
LBB0_643:                               ; %addFloat32Sigs.exit
	ldr	w8, [sp, #1460]
	str	w8, [sp, #1416]
LBB0_644:                               ; %float32_sub.exit
	ldr	w8, [sp, #1416]
	fmov	s0, w8
	str	s0, [sp, #36]
	ldr	w8, [sp, #44]
	ldr	w9, [sp, #40]
	ldr	w10, [sp, #36]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	ldr	s0, [sp, #44]
	ldr	s1, [sp, #40]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #1008]
	str	w9, [sp, #1004]
	ldr	w8, [sp, #1008]
	str	w8, [sp, #1396]
	ldr	w8, [sp, #1396]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #976]
	ldr	w8, [sp, #1008]
	str	w8, [sp, #1392]
	ldr	w8, [sp, #1392]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #988]
	ldr	w8, [sp, #1008]
	str	w8, [sp, #1388]
	ldr	w8, [sp, #1388]
	lsr	w8, w8, #31
	str	w8, [sp, #1000]
	ldr	w8, [sp, #1004]
	str	w8, [sp, #1384]
	ldr	w8, [sp, #1384]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #972]
	ldr	w8, [sp, #1004]
	str	w8, [sp, #1380]
	ldr	w8, [sp, #1380]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #984]
	ldr	w8, [sp, #1004]
	str	w8, [sp, #1376]
	ldr	w8, [sp, #1376]
	lsr	w8, w8, #31
	str	w8, [sp, #996]
	ldr	w8, [sp, #1000]
	ldr	w9, [sp, #996]
	eor	w8, w8, w9
	str	w8, [sp, #992]
	ldr	w8, [sp, #988]
	cmp	w8, #255
	b.ne	LBB0_678
; %bb.645:
	ldr	w8, [sp, #976]
	cbnz	w8, LBB0_648
; %bb.646:
	ldr	w8, [sp, #984]
	cmp	w8, #255
	b.ne	LBB0_675
; %bb.647:
	ldr	w8, [sp, #972]
	cbz	w8, LBB0_675
LBB0_648:
	ldr	w8, [sp, #1008]
	ldr	w9, [sp, #1004]
	str	w8, [sp, #1348]
	str	w9, [sp, #1344]
	ldr	w8, [sp, #1348]
	str	w8, [sp, #1372]
	ldr	w8, [sp, #1372]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1340]
	ldr	w8, [sp, #1348]
	str	w8, [sp, #1368]
	ldr	w8, [sp, #1368]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_650
; %bb.649:
	ldr	w8, [sp, #1368]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_650:                               ; %float32_is_signaling_nan.exit21
	and	w8, w8, #0x1
	str	w8, [sp, #1336]
	ldr	w8, [sp, #1344]
	str	w8, [sp, #1364]
	ldr	w8, [sp, #1364]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1332]
	ldr	w8, [sp, #1344]
	str	w8, [sp, #1360]
	ldr	w8, [sp, #1360]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_652
; %bb.651:
	ldr	w8, [sp, #1360]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_652:                               ; %float32_is_signaling_nan.exit20
	and	w8, w8, #0x1
	str	w8, [sp, #1328]
	ldr	w8, [sp, #1348]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1348]
	ldr	w8, [sp, #1344]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1344]
	ldr	w8, [sp, #1336]
	ldr	w9, [sp, #1328]
	orr	w8, w8, w9
	cbz	w8, LBB0_654
; %bb.653:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1356]
	ldr	w8, [sp, #1356]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_654:
	ldr	w8, [sp, #1336]
	cbz	w8, LBB0_661
; %bb.655:
	ldr	w8, [sp, #1328]
	cbz	w8, LBB0_657
; %bb.656:
	b	LBB0_665
LBB0_657:
	ldr	w8, [sp, #1332]
	cbz	w8, LBB0_659
; %bb.658:
	ldr	w8, [sp, #1344]
	b	LBB0_660
LBB0_659:
	ldr	w8, [sp, #1348]
LBB0_660:
	str	w8, [sp, #1352]
	b	LBB0_674
LBB0_661:
	ldr	w8, [sp, #1340]
	cbz	w8, LBB0_673
; %bb.662:
	ldr	w8, [sp, #1328]
	ldr	w9, [sp, #1332]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_664
; %bb.663:
	ldr	w8, [sp, #1348]
	str	w8, [sp, #1352]
	b	LBB0_674
LBB0_664:
	b	LBB0_665
LBB0_665:
	ldr	w8, [sp, #1348]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1344]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_667
; %bb.666:
	ldr	w8, [sp, #1344]
	str	w8, [sp, #1352]
	b	LBB0_674
LBB0_667:
	ldr	w8, [sp, #1344]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1348]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_669
; %bb.668:
	ldr	w8, [sp, #1348]
	str	w8, [sp, #1352]
	b	LBB0_674
LBB0_669:
	ldr	w8, [sp, #1348]
	ldr	w9, [sp, #1344]
	cmp	w8, w9
	b.hs	LBB0_671
; %bb.670:
	ldr	w8, [sp, #1348]
	b	LBB0_672
LBB0_671:
	ldr	w8, [sp, #1344]
LBB0_672:
	str	w8, [sp, #1352]
	b	LBB0_674
LBB0_673:
	ldr	w8, [sp, #1344]
	str	w8, [sp, #1352]
LBB0_674:                               ; %propagateFloat32NaN.exit19
	ldr	w8, [sp, #1352]
	str	w8, [sp, #1012]
	b	LBB0_766
LBB0_675:
	ldr	w8, [sp, #984]
	ldr	w9, [sp, #972]
	orr	w8, w8, w9
	cbnz	w8, LBB0_677
; %bb.676:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1324]
	ldr	w8, [sp, #1324]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #1012]
	b	LBB0_766
LBB0_677:
	ldr	w8, [sp, #992]
	str	w8, [sp, #1320]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1316]
	str	wzr, [sp, #1312]
	ldr	w8, [sp, #1320]
	ldr	w9, [sp, #1316]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1312]
	add	w8, w8, w9
	str	w8, [sp, #1012]
	b	LBB0_766
LBB0_678:
	ldr	w8, [sp, #984]
	cmp	w8, #255
	b.ne	LBB0_710
; %bb.679:
	ldr	w8, [sp, #972]
	cbz	w8, LBB0_707
; %bb.680:
	ldr	w8, [sp, #1008]
	ldr	w9, [sp, #1004]
	str	w8, [sp, #1284]
	str	w9, [sp, #1280]
	ldr	w8, [sp, #1284]
	str	w8, [sp, #1308]
	ldr	w8, [sp, #1308]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1276]
	ldr	w8, [sp, #1284]
	str	w8, [sp, #1304]
	ldr	w8, [sp, #1304]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_682
; %bb.681:
	ldr	w8, [sp, #1304]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_682:                               ; %float32_is_signaling_nan.exit18
	and	w8, w8, #0x1
	str	w8, [sp, #1272]
	ldr	w8, [sp, #1280]
	str	w8, [sp, #1300]
	ldr	w8, [sp, #1300]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #1268]
	ldr	w8, [sp, #1280]
	str	w8, [sp, #1296]
	ldr	w8, [sp, #1296]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_684
; %bb.683:
	ldr	w8, [sp, #1296]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_684:                               ; %float32_is_signaling_nan.exit17
	and	w8, w8, #0x1
	str	w8, [sp, #1264]
	ldr	w8, [sp, #1284]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1284]
	ldr	w8, [sp, #1280]
	orr	w8, w8, #0x400000
	str	w8, [sp, #1280]
	ldr	w8, [sp, #1272]
	ldr	w9, [sp, #1264]
	orr	w8, w8, w9
	cbz	w8, LBB0_686
; %bb.685:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1292]
	ldr	w8, [sp, #1292]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_686:
	ldr	w8, [sp, #1272]
	cbz	w8, LBB0_693
; %bb.687:
	ldr	w8, [sp, #1264]
	cbz	w8, LBB0_689
; %bb.688:
	b	LBB0_697
LBB0_689:
	ldr	w8, [sp, #1268]
	cbz	w8, LBB0_691
; %bb.690:
	ldr	w8, [sp, #1280]
	b	LBB0_692
LBB0_691:
	ldr	w8, [sp, #1284]
LBB0_692:
	str	w8, [sp, #1288]
	b	LBB0_706
LBB0_693:
	ldr	w8, [sp, #1276]
	cbz	w8, LBB0_705
; %bb.694:
	ldr	w8, [sp, #1264]
	ldr	w9, [sp, #1268]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_696
; %bb.695:
	ldr	w8, [sp, #1284]
	str	w8, [sp, #1288]
	b	LBB0_706
LBB0_696:
	b	LBB0_697
LBB0_697:
	ldr	w8, [sp, #1284]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1280]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_699
; %bb.698:
	ldr	w8, [sp, #1280]
	str	w8, [sp, #1288]
	b	LBB0_706
LBB0_699:
	ldr	w8, [sp, #1280]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1284]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_701
; %bb.700:
	ldr	w8, [sp, #1284]
	str	w8, [sp, #1288]
	b	LBB0_706
LBB0_701:
	ldr	w8, [sp, #1284]
	ldr	w9, [sp, #1280]
	cmp	w8, w9
	b.hs	LBB0_703
; %bb.702:
	ldr	w8, [sp, #1284]
	b	LBB0_704
LBB0_703:
	ldr	w8, [sp, #1280]
LBB0_704:
	str	w8, [sp, #1288]
	b	LBB0_706
LBB0_705:
	ldr	w8, [sp, #1280]
	str	w8, [sp, #1288]
LBB0_706:                               ; %propagateFloat32NaN.exit16
	ldr	w8, [sp, #1288]
	str	w8, [sp, #1012]
	b	LBB0_766
LBB0_707:
	ldr	w8, [sp, #988]
	ldr	w9, [sp, #976]
	orr	w8, w8, w9
	cbnz	w8, LBB0_709
; %bb.708:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1260]
	ldr	w8, [sp, #1260]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #1012]
	b	LBB0_766
LBB0_709:
	ldr	w8, [sp, #992]
	str	w8, [sp, #1256]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1252]
	str	wzr, [sp, #1248]
	ldr	w8, [sp, #1256]
	ldr	w9, [sp, #1252]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1248]
	add	w8, w8, w9
	str	w8, [sp, #1012]
	b	LBB0_766
LBB0_710:
	ldr	w8, [sp, #988]
	cbnz	w8, LBB0_718
; %bb.711:
	ldr	w8, [sp, #976]
	cbnz	w8, LBB0_713
; %bb.712:
	ldr	w8, [sp, #992]
	str	w8, [sp, #1244]
	str	wzr, [sp, #1240]
	str	wzr, [sp, #1236]
	ldr	w8, [sp, #1244]
	ldr	w9, [sp, #1240]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1236]
	add	w8, w8, w9
	str	w8, [sp, #1012]
	b	LBB0_766
LBB0_713:
	ldr	w8, [sp, #976]
	str	w8, [sp, #1224]
	add	x8, sp, #988
	str	x8, [sp, #1216]
	add	x8, sp, #976
	str	x8, [sp, #1208]
	ldr	w8, [sp, #1224]
	str	w8, [sp, #1232]
	str	wzr, [sp, #1228]
	ldr	w8, [sp, #1232]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_715
; %bb.714:
	ldr	w8, [sp, #1228]
	add	w8, w8, #16
	str	w8, [sp, #1228]
	ldr	w8, [sp, #1232]
	lsl	w8, w8, #16
	str	w8, [sp, #1232]
LBB0_715:
	ldr	w8, [sp, #1232]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_717
; %bb.716:
	ldr	w8, [sp, #1228]
	add	w8, w8, #8
	str	w8, [sp, #1228]
	ldr	w8, [sp, #1232]
	lsl	w8, w8, #8
	str	w8, [sp, #1232]
LBB0_717:                               ; %countLeadingZeros32.exit15
	ldr	w8, [sp, #1232]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1228]
	add	w8, w9, w8
	str	w8, [sp, #1228]
	ldr	w8, [sp, #1228]
	sub	w8, w8, #8
	str	w8, [sp, #1204]
	ldr	w8, [sp, #1224]
	ldr	w9, [sp, #1204]
	lsl	w8, w8, w9
	ldr	x9, [sp, #1208]
	str	w8, [x9]
	ldr	w8, [sp, #1204]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #1216]
	str	w8, [x9]
LBB0_718:
	ldr	w8, [sp, #984]
	cbnz	w8, LBB0_726
; %bb.719:
	ldr	w8, [sp, #972]
	cbnz	w8, LBB0_721
; %bb.720:
	ldr	w8, [sp, #992]
	str	w8, [sp, #1200]
	str	wzr, [sp, #1196]
	str	wzr, [sp, #1192]
	ldr	w8, [sp, #1200]
	ldr	w9, [sp, #1196]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1192]
	add	w8, w8, w9
	str	w8, [sp, #1012]
	b	LBB0_766
LBB0_721:
	ldr	w8, [sp, #972]
	str	w8, [sp, #1180]
	add	x8, sp, #984
	str	x8, [sp, #1168]
	add	x8, sp, #972
	str	x8, [sp, #1160]
	ldr	w8, [sp, #1180]
	str	w8, [sp, #1188]
	str	wzr, [sp, #1184]
	ldr	w8, [sp, #1188]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_723
; %bb.722:
	ldr	w8, [sp, #1184]
	add	w8, w8, #16
	str	w8, [sp, #1184]
	ldr	w8, [sp, #1188]
	lsl	w8, w8, #16
	str	w8, [sp, #1188]
LBB0_723:
	ldr	w8, [sp, #1188]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_725
; %bb.724:
	ldr	w8, [sp, #1184]
	add	w8, w8, #8
	str	w8, [sp, #1184]
	ldr	w8, [sp, #1188]
	lsl	w8, w8, #8
	str	w8, [sp, #1188]
LBB0_725:                               ; %countLeadingZeros32.exit14
	ldr	w8, [sp, #1188]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1184]
	add	w8, w9, w8
	str	w8, [sp, #1184]
	ldr	w8, [sp, #1184]
	sub	w8, w8, #8
	str	w8, [sp, #1156]
	ldr	w8, [sp, #1180]
	ldr	w9, [sp, #1156]
	lsl	w8, w8, w9
	ldr	x9, [sp, #1160]
	str	w8, [x9]
	ldr	w8, [sp, #1156]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #1168]
	str	w8, [x9]
LBB0_726:
	ldr	w8, [sp, #988]
	ldr	w9, [sp, #984]
	add	w8, w8, w9
	sub	w8, w8, #127
	str	w8, [sp, #980]
	ldr	w8, [sp, #976]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #976]
	ldr	w8, [sp, #972]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #972]
	ldr	w8, [sp, #976]
	ldr	w9, [sp, #972]
	str	w8, [sp, #1152]
	str	w9, [sp, #1148]
	add	x8, sp, #968
	str	x8, [sp, #1136]
	add	x8, sp, #964
	str	x8, [sp, #1128]
	ldr	w8, [sp, #1152]
	strh	w8, [sp, #1124]
	ldr	w8, [sp, #1152]
	lsr	w8, w8, #16
	strh	w8, [sp, #1126]
	ldr	w8, [sp, #1148]
	strh	w8, [sp, #1120]
	ldr	w8, [sp, #1148]
	lsr	w8, w8, #16
	strh	w8, [sp, #1122]
	ldrh	w8, [sp, #1124]
	ldrh	w9, [sp, #1120]
	mul	w8, w8, w9
	str	w8, [sp, #1104]
	ldrh	w8, [sp, #1124]
	ldrh	w9, [sp, #1122]
	mul	w8, w8, w9
	str	w8, [sp, #1112]
	ldrh	w8, [sp, #1126]
	ldrh	w9, [sp, #1120]
	mul	w8, w8, w9
	str	w8, [sp, #1108]
	ldrh	w8, [sp, #1126]
	ldrh	w9, [sp, #1122]
	mul	w8, w8, w9
	str	w8, [sp, #1116]
	ldr	w8, [sp, #1108]
	ldr	w9, [sp, #1112]
	add	w8, w9, w8
	str	w8, [sp, #1112]
	ldr	w8, [sp, #1112]
	ldr	w9, [sp, #1108]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #1112]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #1116]
	add	w8, w9, w8
	str	w8, [sp, #1116]
	ldr	w8, [sp, #1112]
	lsl	w8, w8, #16
	str	w8, [sp, #1112]
	ldr	w8, [sp, #1112]
	ldr	w9, [sp, #1104]
	add	w8, w9, w8
	str	w8, [sp, #1104]
	ldr	w8, [sp, #1104]
	ldr	w9, [sp, #1112]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #1116]
	add	w8, w9, w8
	str	w8, [sp, #1116]
	ldr	w8, [sp, #1104]
	ldr	x9, [sp, #1128]
	str	w8, [x9]
	ldr	w8, [sp, #1116]
	ldr	x9, [sp, #1136]
	str	w8, [x9]
	ldr	w8, [sp, #964]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #968]
	orr	w8, w9, w8
	str	w8, [sp, #968]
	ldr	w8, [sp, #968]
	cmp	wzr, w8, lsl #1
	b.gt	LBB0_728
; %bb.727:
	ldr	w8, [sp, #968]
	lsl	w8, w8, #1
	str	w8, [sp, #968]
	ldr	w8, [sp, #980]
	sub	w8, w8, #1
	str	w8, [sp, #980]
LBB0_728:
	ldr	w8, [sp, #992]
	ldr	w9, [sp, #980]
	ldr	w10, [sp, #968]
	str	w8, [sp, #1044]
	str	w9, [sp, #1040]
	str	w10, [sp, #1036]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1032]
	ldr	w8, [sp, #1032]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1028]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #1024]
	ldr	w8, [sp, #1028]
	cbnz	w8, LBB0_740
; %bb.729:
	ldr	w8, [sp, #1032]
	cmp	w8, #1
	b.ne	LBB0_731
; %bb.730:
	str	wzr, [sp, #1024]
	b	LBB0_739
LBB0_731:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #1024]
	ldr	w8, [sp, #1044]
	cbz	w8, LBB0_735
; %bb.732:
	ldr	w8, [sp, #1032]
	cmp	w8, #3
	b.ne	LBB0_734
; %bb.733:
	str	wzr, [sp, #1024]
LBB0_734:
	b	LBB0_738
LBB0_735:
	ldr	w8, [sp, #1032]
	cmp	w8, #2
	b.ne	LBB0_737
; %bb.736:
	str	wzr, [sp, #1024]
LBB0_737:
	b	LBB0_738
LBB0_738:
	b	LBB0_739
LBB0_739:
	b	LBB0_740
LBB0_740:
	ldr	w8, [sp, #1036]
	and	w8, w8, #0x7f
	str	w8, [sp, #1020]
	ldr	w8, [sp, #1040]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_760
; %bb.741:
	ldr	w8, [sp, #1040]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_744
; %bb.742:
	ldr	w8, [sp, #1040]
	cmp	w8, #253
	b.ne	LBB0_745
; %bb.743:
	ldr	w8, [sp, #1036]
	ldr	w9, [sp, #1024]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_745
LBB0_744:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1100]
	ldr	w8, [sp, #1100]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1044]
	str	w8, [sp, #1096]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #1092]
	str	wzr, [sp, #1088]
	ldr	w8, [sp, #1096]
	ldr	w9, [sp, #1092]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1088]
	add	w8, w8, w9
	ldr	w9, [sp, #1024]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #1048]
	b	LBB0_765
LBB0_745:
	ldr	w8, [sp, #1040]
	tbz	w8, #31, LBB0_759
; %bb.746:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_749
; %bb.747:
	ldr	w9, [sp, #1040]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_749
; %bb.748:
	ldr	w8, [sp, #1036]
	ldr	w9, [sp, #1024]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_749:
	and	w8, w8, #0x1
	str	w8, [sp, #1016]
	ldr	w8, [sp, #1036]
	ldr	w9, [sp, #1040]
	neg	w9, w9
	str	w8, [sp, #1084]
	str	w9, [sp, #1080]
	add	x8, sp, #1036
	str	x8, [sp, #1072]
	ldr	w8, [sp, #1080]
	cbnz	w8, LBB0_751
; %bb.750:
	ldr	w8, [sp, #1084]
	str	w8, [sp, #1068]
	b	LBB0_755
LBB0_751:
	ldr	w8, [sp, #1080]
	cmp	w8, #32
	b.ge	LBB0_753
; %bb.752:
	ldr	w8, [sp, #1084]
	ldr	w9, [sp, #1080]
	lsr	w8, w8, w9
	ldr	w9, [sp, #1084]
	ldr	w10, [sp, #1080]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #1068]
	b	LBB0_754
LBB0_753:
	ldr	w8, [sp, #1084]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #1068]
LBB0_754:
	b	LBB0_755
LBB0_755:                               ; %shift32RightJamming.exit13
	ldr	w8, [sp, #1068]
	ldr	x9, [sp, #1072]
	str	w8, [x9]
	str	wzr, [sp, #1040]
	ldr	w8, [sp, #1036]
	and	w8, w8, #0x7f
	str	w8, [sp, #1020]
	ldr	w8, [sp, #1016]
	cbz	w8, LBB0_758
; %bb.756:
	ldr	w8, [sp, #1020]
	cbz	w8, LBB0_758
; %bb.757:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1064]
	ldr	w8, [sp, #1064]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_758:
	b	LBB0_759
LBB0_759:
	b	LBB0_760
LBB0_760:
	ldr	w8, [sp, #1020]
	cbz	w8, LBB0_762
; %bb.761:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_762:
	ldr	w8, [sp, #1036]
	ldr	w9, [sp, #1024]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #1036]
	ldr	w8, [sp, #1020]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1028]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1036]
	and	w8, w9, w8
	str	w8, [sp, #1036]
	ldr	w8, [sp, #1036]
	cbnz	w8, LBB0_764
; %bb.763:
	str	wzr, [sp, #1040]
LBB0_764:
	ldr	w8, [sp, #1044]
	ldr	w9, [sp, #1040]
	ldr	w10, [sp, #1036]
	str	w8, [sp, #1060]
	str	w9, [sp, #1056]
	str	w10, [sp, #1052]
	ldr	w8, [sp, #1060]
	ldr	w9, [sp, #1056]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1052]
	add	w8, w8, w9
	str	w8, [sp, #1048]
LBB0_765:                               ; %roundAndPackFloat32.exit12
	ldr	w8, [sp, #1048]
	str	w8, [sp, #1012]
LBB0_766:                               ; %float32_mul.exit
	ldr	w8, [sp, #1012]
	fmov	s0, w8
	str	s0, [sp, #36]
	ldr	w8, [sp, #44]
	ldr	w9, [sp, #40]
	ldr	w10, [sp, #36]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	ldr	s0, [sp, #44]
	ldr	s1, [sp, #40]
	fmov	w8, s0
	fmov	w9, s1
	str	w8, [sp, #288]
	str	w9, [sp, #284]
	ldr	w8, [sp, #288]
	str	w8, [sp, #960]
	ldr	w8, [sp, #960]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #256]
	ldr	w8, [sp, #288]
	str	w8, [sp, #956]
	ldr	w8, [sp, #956]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #268]
	ldr	w8, [sp, #288]
	str	w8, [sp, #952]
	ldr	w8, [sp, #952]
	lsr	w8, w8, #31
	str	w8, [sp, #280]
	ldr	w8, [sp, #284]
	str	w8, [sp, #948]
	ldr	w8, [sp, #948]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #252]
	ldr	w8, [sp, #284]
	str	w8, [sp, #944]
	ldr	w8, [sp, #944]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #264]
	ldr	w8, [sp, #284]
	str	w8, [sp, #940]
	ldr	w8, [sp, #940]
	lsr	w8, w8, #31
	str	w8, [sp, #276]
	ldr	w8, [sp, #280]
	ldr	w9, [sp, #276]
	eor	w8, w8, w9
	str	w8, [sp, #272]
	ldr	w8, [sp, #268]
	cmp	w8, #255
	b.ne	LBB0_826
; %bb.767:
	ldr	w8, [sp, #256]
	cbz	w8, LBB0_795
; %bb.768:
	ldr	w8, [sp, #288]
	ldr	w9, [sp, #284]
	str	w8, [sp, #912]
	str	w9, [sp, #908]
	ldr	w8, [sp, #912]
	str	w8, [sp, #936]
	ldr	w8, [sp, #936]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #904]
	ldr	w8, [sp, #912]
	str	w8, [sp, #932]
	ldr	w8, [sp, #932]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_770
; %bb.769:
	ldr	w8, [sp, #932]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_770:                               ; %float32_is_signaling_nan.exit11
	and	w8, w8, #0x1
	str	w8, [sp, #900]
	ldr	w8, [sp, #908]
	str	w8, [sp, #928]
	ldr	w8, [sp, #928]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #896]
	ldr	w8, [sp, #908]
	str	w8, [sp, #924]
	ldr	w8, [sp, #924]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_772
; %bb.771:
	ldr	w8, [sp, #924]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_772:                               ; %float32_is_signaling_nan.exit10
	and	w8, w8, #0x1
	str	w8, [sp, #892]
	ldr	w8, [sp, #912]
	orr	w8, w8, #0x400000
	str	w8, [sp, #912]
	ldr	w8, [sp, #908]
	orr	w8, w8, #0x400000
	str	w8, [sp, #908]
	ldr	w8, [sp, #900]
	ldr	w9, [sp, #892]
	orr	w8, w8, w9
	cbz	w8, LBB0_774
; %bb.773:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #920]
	ldr	w8, [sp, #920]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_774:
	ldr	w8, [sp, #900]
	cbz	w8, LBB0_781
; %bb.775:
	ldr	w8, [sp, #892]
	cbz	w8, LBB0_777
; %bb.776:
	b	LBB0_785
LBB0_777:
	ldr	w8, [sp, #896]
	cbz	w8, LBB0_779
; %bb.778:
	ldr	w8, [sp, #908]
	b	LBB0_780
LBB0_779:
	ldr	w8, [sp, #912]
LBB0_780:
	str	w8, [sp, #916]
	b	LBB0_794
LBB0_781:
	ldr	w8, [sp, #904]
	cbz	w8, LBB0_793
; %bb.782:
	ldr	w8, [sp, #892]
	ldr	w9, [sp, #896]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_784
; %bb.783:
	ldr	w8, [sp, #912]
	str	w8, [sp, #916]
	b	LBB0_794
LBB0_784:
	b	LBB0_785
LBB0_785:
	ldr	w8, [sp, #912]
	lsl	w8, w8, #1
	ldr	w9, [sp, #908]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_787
; %bb.786:
	ldr	w8, [sp, #908]
	str	w8, [sp, #916]
	b	LBB0_794
LBB0_787:
	ldr	w8, [sp, #908]
	lsl	w8, w8, #1
	ldr	w9, [sp, #912]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_789
; %bb.788:
	ldr	w8, [sp, #912]
	str	w8, [sp, #916]
	b	LBB0_794
LBB0_789:
	ldr	w8, [sp, #912]
	ldr	w9, [sp, #908]
	cmp	w8, w9
	b.hs	LBB0_791
; %bb.790:
	ldr	w8, [sp, #912]
	b	LBB0_792
LBB0_791:
	ldr	w8, [sp, #908]
LBB0_792:
	str	w8, [sp, #916]
	b	LBB0_794
LBB0_793:
	ldr	w8, [sp, #908]
	str	w8, [sp, #916]
LBB0_794:                               ; %propagateFloat32NaN.exit9
	ldr	w8, [sp, #916]
	str	w8, [sp, #292]
	b	LBB0_931
LBB0_795:
	ldr	w8, [sp, #264]
	cmp	w8, #255
	b.ne	LBB0_825
; %bb.796:
	ldr	w8, [sp, #252]
	cbz	w8, LBB0_824
; %bb.797:
	ldr	w8, [sp, #288]
	ldr	w9, [sp, #284]
	str	w8, [sp, #864]
	str	w9, [sp, #860]
	ldr	w8, [sp, #864]
	str	w8, [sp, #888]
	ldr	w8, [sp, #888]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #856]
	ldr	w8, [sp, #864]
	str	w8, [sp, #884]
	ldr	w8, [sp, #884]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_799
; %bb.798:
	ldr	w8, [sp, #884]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_799:                               ; %float32_is_signaling_nan.exit8
	and	w8, w8, #0x1
	str	w8, [sp, #852]
	ldr	w8, [sp, #860]
	str	w8, [sp, #880]
	ldr	w8, [sp, #880]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #848]
	ldr	w8, [sp, #860]
	str	w8, [sp, #876]
	ldr	w8, [sp, #876]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_801
; %bb.800:
	ldr	w8, [sp, #876]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_801:                               ; %float32_is_signaling_nan.exit7
	and	w8, w8, #0x1
	str	w8, [sp, #844]
	ldr	w8, [sp, #864]
	orr	w8, w8, #0x400000
	str	w8, [sp, #864]
	ldr	w8, [sp, #860]
	orr	w8, w8, #0x400000
	str	w8, [sp, #860]
	ldr	w8, [sp, #852]
	ldr	w9, [sp, #844]
	orr	w8, w8, w9
	cbz	w8, LBB0_803
; %bb.802:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #872]
	ldr	w8, [sp, #872]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_803:
	ldr	w8, [sp, #852]
	cbz	w8, LBB0_810
; %bb.804:
	ldr	w8, [sp, #844]
	cbz	w8, LBB0_806
; %bb.805:
	b	LBB0_814
LBB0_806:
	ldr	w8, [sp, #848]
	cbz	w8, LBB0_808
; %bb.807:
	ldr	w8, [sp, #860]
	b	LBB0_809
LBB0_808:
	ldr	w8, [sp, #864]
LBB0_809:
	str	w8, [sp, #868]
	b	LBB0_823
LBB0_810:
	ldr	w8, [sp, #856]
	cbz	w8, LBB0_822
; %bb.811:
	ldr	w8, [sp, #844]
	ldr	w9, [sp, #848]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_813
; %bb.812:
	ldr	w8, [sp, #864]
	str	w8, [sp, #868]
	b	LBB0_823
LBB0_813:
	b	LBB0_814
LBB0_814:
	ldr	w8, [sp, #864]
	lsl	w8, w8, #1
	ldr	w9, [sp, #860]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_816
; %bb.815:
	ldr	w8, [sp, #860]
	str	w8, [sp, #868]
	b	LBB0_823
LBB0_816:
	ldr	w8, [sp, #860]
	lsl	w8, w8, #1
	ldr	w9, [sp, #864]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_818
; %bb.817:
	ldr	w8, [sp, #864]
	str	w8, [sp, #868]
	b	LBB0_823
LBB0_818:
	ldr	w8, [sp, #864]
	ldr	w9, [sp, #860]
	cmp	w8, w9
	b.hs	LBB0_820
; %bb.819:
	ldr	w8, [sp, #864]
	b	LBB0_821
LBB0_820:
	ldr	w8, [sp, #860]
LBB0_821:
	str	w8, [sp, #868]
	b	LBB0_823
LBB0_822:
	ldr	w8, [sp, #860]
	str	w8, [sp, #868]
LBB0_823:                               ; %propagateFloat32NaN.exit6
	ldr	w8, [sp, #868]
	str	w8, [sp, #292]
	b	LBB0_931
LBB0_824:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #840]
	ldr	w8, [sp, #840]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #292]
	b	LBB0_931
LBB0_825:
	ldr	w8, [sp, #272]
	str	w8, [sp, #836]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #832]
	str	wzr, [sp, #828]
	ldr	w8, [sp, #836]
	ldr	w9, [sp, #832]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #828]
	add	w8, w8, w9
	str	w8, [sp, #292]
	b	LBB0_931
LBB0_826:
	ldr	w8, [sp, #264]
	cmp	w8, #255
	b.ne	LBB0_856
; %bb.827:
	ldr	w8, [sp, #252]
	cbz	w8, LBB0_855
; %bb.828:
	ldr	w8, [sp, #288]
	ldr	w9, [sp, #284]
	str	w8, [sp, #800]
	str	w9, [sp, #796]
	ldr	w8, [sp, #800]
	str	w8, [sp, #824]
	ldr	w8, [sp, #824]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #792]
	ldr	w8, [sp, #800]
	str	w8, [sp, #820]
	ldr	w8, [sp, #820]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_830
; %bb.829:
	ldr	w8, [sp, #820]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_830:                               ; %float32_is_signaling_nan.exit5
	and	w8, w8, #0x1
	str	w8, [sp, #788]
	ldr	w8, [sp, #796]
	str	w8, [sp, #816]
	ldr	w8, [sp, #816]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #784]
	ldr	w8, [sp, #796]
	str	w8, [sp, #812]
	ldr	w8, [sp, #812]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_832
; %bb.831:
	ldr	w8, [sp, #812]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_832:                               ; %float32_is_signaling_nan.exit
	and	w8, w8, #0x1
	str	w8, [sp, #780]
	ldr	w8, [sp, #800]
	orr	w8, w8, #0x400000
	str	w8, [sp, #800]
	ldr	w8, [sp, #796]
	orr	w8, w8, #0x400000
	str	w8, [sp, #796]
	ldr	w8, [sp, #788]
	ldr	w9, [sp, #780]
	orr	w8, w8, w9
	cbz	w8, LBB0_834
; %bb.833:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #808]
	ldr	w8, [sp, #808]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_834:
	ldr	w8, [sp, #788]
	cbz	w8, LBB0_841
; %bb.835:
	ldr	w8, [sp, #780]
	cbz	w8, LBB0_837
; %bb.836:
	b	LBB0_845
LBB0_837:
	ldr	w8, [sp, #784]
	cbz	w8, LBB0_839
; %bb.838:
	ldr	w8, [sp, #796]
	b	LBB0_840
LBB0_839:
	ldr	w8, [sp, #800]
LBB0_840:
	str	w8, [sp, #804]
	b	LBB0_854
LBB0_841:
	ldr	w8, [sp, #792]
	cbz	w8, LBB0_853
; %bb.842:
	ldr	w8, [sp, #780]
	ldr	w9, [sp, #784]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_844
; %bb.843:
	ldr	w8, [sp, #800]
	str	w8, [sp, #804]
	b	LBB0_854
LBB0_844:
	b	LBB0_845
LBB0_845:
	ldr	w8, [sp, #800]
	lsl	w8, w8, #1
	ldr	w9, [sp, #796]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_847
; %bb.846:
	ldr	w8, [sp, #796]
	str	w8, [sp, #804]
	b	LBB0_854
LBB0_847:
	ldr	w8, [sp, #796]
	lsl	w8, w8, #1
	ldr	w9, [sp, #800]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_849
; %bb.848:
	ldr	w8, [sp, #800]
	str	w8, [sp, #804]
	b	LBB0_854
LBB0_849:
	ldr	w8, [sp, #800]
	ldr	w9, [sp, #796]
	cmp	w8, w9
	b.hs	LBB0_851
; %bb.850:
	ldr	w8, [sp, #800]
	b	LBB0_852
LBB0_851:
	ldr	w8, [sp, #796]
LBB0_852:
	str	w8, [sp, #804]
	b	LBB0_854
LBB0_853:
	ldr	w8, [sp, #796]
	str	w8, [sp, #804]
LBB0_854:                               ; %propagateFloat32NaN.exit
	ldr	w8, [sp, #804]
	str	w8, [sp, #292]
	b	LBB0_931
LBB0_855:
	ldr	w8, [sp, #272]
	str	w8, [sp, #776]
	str	wzr, [sp, #772]
	str	wzr, [sp, #768]
	ldr	w8, [sp, #776]
	ldr	w9, [sp, #772]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #768]
	add	w8, w8, w9
	str	w8, [sp, #292]
	b	LBB0_931
LBB0_856:
	ldr	w8, [sp, #264]
	cbnz	w8, LBB0_866
; %bb.857:
	ldr	w8, [sp, #252]
	cbnz	w8, LBB0_861
; %bb.858:
	ldr	w8, [sp, #268]
	ldr	w9, [sp, #256]
	orr	w8, w8, w9
	cbnz	w8, LBB0_860
; %bb.859:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #764]
	ldr	w8, [sp, #764]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #292]
	b	LBB0_931
LBB0_860:
	mov	w8, #8                          ; =0x8
	str	w8, [sp, #760]
	ldr	w8, [sp, #760]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #272]
	str	w8, [sp, #756]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #752]
	str	wzr, [sp, #748]
	ldr	w8, [sp, #756]
	ldr	w9, [sp, #752]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #748]
	add	w8, w8, w9
	str	w8, [sp, #292]
	b	LBB0_931
LBB0_861:
	ldr	w8, [sp, #252]
	str	w8, [sp, #736]
	add	x8, sp, #264
	str	x8, [sp, #728]
	add	x8, sp, #252
	str	x8, [sp, #720]
	ldr	w8, [sp, #736]
	str	w8, [sp, #744]
	str	wzr, [sp, #740]
	ldr	w8, [sp, #744]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_863
; %bb.862:
	ldr	w8, [sp, #740]
	add	w8, w8, #16
	str	w8, [sp, #740]
	ldr	w8, [sp, #744]
	lsl	w8, w8, #16
	str	w8, [sp, #744]
LBB0_863:
	ldr	w8, [sp, #744]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_865
; %bb.864:
	ldr	w8, [sp, #740]
	add	w8, w8, #8
	str	w8, [sp, #740]
	ldr	w8, [sp, #744]
	lsl	w8, w8, #8
	str	w8, [sp, #744]
LBB0_865:                               ; %countLeadingZeros32.exit4
	ldr	w8, [sp, #744]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #740]
	add	w8, w9, w8
	str	w8, [sp, #740]
	ldr	w8, [sp, #740]
	sub	w8, w8, #8
	str	w8, [sp, #716]
	ldr	w8, [sp, #736]
	ldr	w9, [sp, #716]
	lsl	w8, w8, w9
	ldr	x9, [sp, #720]
	str	w8, [x9]
	ldr	w8, [sp, #716]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #728]
	str	w8, [x9]
LBB0_866:
	ldr	w8, [sp, #268]
	cbnz	w8, LBB0_874
; %bb.867:
	ldr	w8, [sp, #256]
	cbnz	w8, LBB0_869
; %bb.868:
	ldr	w8, [sp, #272]
	str	w8, [sp, #712]
	str	wzr, [sp, #708]
	str	wzr, [sp, #704]
	ldr	w8, [sp, #712]
	ldr	w9, [sp, #708]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #704]
	add	w8, w8, w9
	str	w8, [sp, #292]
	b	LBB0_931
LBB0_869:
	ldr	w8, [sp, #256]
	str	w8, [sp, #692]
	add	x8, sp, #268
	str	x8, [sp, #680]
	add	x8, sp, #256
	str	x8, [sp, #672]
	ldr	w8, [sp, #692]
	str	w8, [sp, #700]
	str	wzr, [sp, #696]
	ldr	w8, [sp, #700]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_871
; %bb.870:
	ldr	w8, [sp, #696]
	add	w8, w8, #16
	str	w8, [sp, #696]
	ldr	w8, [sp, #700]
	lsl	w8, w8, #16
	str	w8, [sp, #700]
LBB0_871:
	ldr	w8, [sp, #700]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_873
; %bb.872:
	ldr	w8, [sp, #696]
	add	w8, w8, #8
	str	w8, [sp, #696]
	ldr	w8, [sp, #700]
	lsl	w8, w8, #8
	str	w8, [sp, #700]
LBB0_873:                               ; %countLeadingZeros32.exit3
	ldr	w8, [sp, #700]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #696]
	add	w8, w9, w8
	str	w8, [sp, #696]
	ldr	w8, [sp, #696]
	sub	w8, w8, #8
	str	w8, [sp, #668]
	ldr	w8, [sp, #692]
	ldr	w9, [sp, #668]
	lsl	w8, w8, w9
	ldr	x9, [sp, #672]
	str	w8, [x9]
	ldr	w8, [sp, #668]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #680]
	str	w8, [x9]
LBB0_874:
	ldr	w8, [sp, #268]
	ldr	w9, [sp, #264]
	sub	w8, w8, w9
	add	w8, w8, #125
	str	w8, [sp, #260]
	ldr	w8, [sp, #256]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #7
	str	w8, [sp, #256]
	ldr	w8, [sp, #252]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #252]
	ldr	w8, [sp, #252]
	ldr	w9, [sp, #256]
	ldr	w10, [sp, #256]
	add	w9, w9, w10
	cmp	w8, w9
	b.hi	LBB0_876
; %bb.875:
	ldr	w8, [sp, #256]
	lsr	w8, w8, #1
	str	w8, [sp, #256]
	ldr	w8, [sp, #260]
	add	w8, w8, #1
	str	w8, [sp, #260]
LBB0_876:
	ldr	w8, [sp, #256]
	ldr	w9, [sp, #252]
	str	w8, [sp, #540]
	str	wzr, [sp, #536]
	str	w9, [sp, #532]
	ldr	w8, [sp, #532]
	ldr	w9, [sp, #540]
	cmp	w8, w9
	b.hi	LBB0_878
; %bb.877:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #544]
	b	LBB0_888
LBB0_878:
	ldr	w8, [sp, #532]
	lsr	w8, w8, #16
	str	w8, [sp, #528]
	ldr	w8, [sp, #528]
	lsl	w8, w8, #16
	ldr	w9, [sp, #540]
	cmp	w8, w9
	b.hi	LBB0_880
; %bb.879:
	mov	w8, #-65536                     ; =0xffff0000
	b	LBB0_881
LBB0_880:
	ldr	w8, [sp, #540]
	ldr	w9, [sp, #528]
	udiv	w8, w8, w9
	lsl	w8, w8, #16
LBB0_881:
	str	w8, [sp, #504]
	ldr	w8, [sp, #532]
	ldr	w9, [sp, #504]
	str	w8, [sp, #664]
	str	w9, [sp, #660]
	add	x8, sp, #512
	str	x8, [sp, #648]
	add	x8, sp, #508
	str	x8, [sp, #640]
	ldr	w8, [sp, #664]
	strh	w8, [sp, #636]
	ldr	w8, [sp, #664]
	lsr	w8, w8, #16
	strh	w8, [sp, #638]
	ldr	w8, [sp, #660]
	strh	w8, [sp, #632]
	ldr	w8, [sp, #660]
	lsr	w8, w8, #16
	strh	w8, [sp, #634]
	ldrh	w8, [sp, #636]
	ldrh	w9, [sp, #632]
	mul	w8, w8, w9
	str	w8, [sp, #616]
	ldrh	w8, [sp, #636]
	ldrh	w9, [sp, #634]
	mul	w8, w8, w9
	str	w8, [sp, #624]
	ldrh	w8, [sp, #638]
	ldrh	w9, [sp, #632]
	mul	w8, w8, w9
	str	w8, [sp, #620]
	ldrh	w8, [sp, #638]
	ldrh	w9, [sp, #634]
	mul	w8, w8, w9
	str	w8, [sp, #628]
	ldr	w8, [sp, #620]
	ldr	w9, [sp, #624]
	add	w8, w9, w8
	str	w8, [sp, #624]
	ldr	w8, [sp, #624]
	ldr	w9, [sp, #620]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #624]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #628]
	add	w8, w9, w8
	str	w8, [sp, #628]
	ldr	w8, [sp, #624]
	lsl	w8, w8, #16
	str	w8, [sp, #624]
	ldr	w8, [sp, #624]
	ldr	w9, [sp, #616]
	add	w8, w9, w8
	str	w8, [sp, #616]
	ldr	w8, [sp, #616]
	ldr	w9, [sp, #624]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #628]
	add	w8, w9, w8
	str	w8, [sp, #628]
	ldr	w8, [sp, #616]
	ldr	x9, [sp, #640]
	str	w8, [x9]
	ldr	w8, [sp, #628]
	ldr	x9, [sp, #648]
	str	w8, [x9]
	ldr	w8, [sp, #540]
	ldr	w9, [sp, #536]
	ldr	w10, [sp, #512]
	ldr	w11, [sp, #508]
	str	w8, [sp, #612]
	str	w9, [sp, #608]
	str	w10, [sp, #604]
	str	w11, [sp, #600]
	add	x8, sp, #520
	str	x8, [sp, #592]
	add	x8, sp, #516
	str	x8, [sp, #584]
	ldr	w8, [sp, #608]
	ldr	w9, [sp, #600]
	sub	w8, w8, w9
	ldr	x9, [sp, #584]
	str	w8, [x9]
	ldr	w8, [sp, #612]
	ldr	w9, [sp, #604]
	sub	w8, w8, w9
	ldr	w9, [sp, #608]
	ldr	w10, [sp, #600]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	sub	w8, w8, w9
	ldr	x9, [sp, #592]
	str	w8, [x9]
LBB0_882:                               ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #520]
	tbz	w8, #31, LBB0_884
; %bb.883:                              ;   in Loop: Header=BB0_882 Depth=1
	ldr	w8, [sp, #504]
	sub	w8, w8, #16, lsl #12            ; =65536
	str	w8, [sp, #504]
	ldr	w8, [sp, #532]
	lsl	w8, w8, #16
	str	w8, [sp, #524]
	ldr	w8, [sp, #520]
	ldr	w9, [sp, #516]
	ldr	w10, [sp, #528]
	ldr	w11, [sp, #524]
	str	w8, [sp, #580]
	str	w9, [sp, #576]
	str	w10, [sp, #572]
	str	w11, [sp, #568]
	add	x8, sp, #520
	str	x8, [sp, #560]
	add	x8, sp, #516
	str	x8, [sp, #552]
	ldr	w8, [sp, #576]
	ldr	w9, [sp, #568]
	add	w8, w8, w9
	str	w8, [sp, #548]
	ldr	w8, [sp, #548]
	ldr	x9, [sp, #552]
	str	w8, [x9]
	ldr	w8, [sp, #580]
	ldr	w9, [sp, #572]
	add	w8, w8, w9
	ldr	w9, [sp, #548]
	ldr	w10, [sp, #576]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #560]
	str	w8, [x9]
	b	LBB0_882
LBB0_884:
	ldr	w8, [sp, #520]
	ldr	w9, [sp, #516]
	lsr	w9, w9, #16
	orr	w8, w9, w8, lsl #16
	str	w8, [sp, #520]
	ldr	w8, [sp, #528]
	lsl	w8, w8, #16
	ldr	w9, [sp, #520]
	cmp	w8, w9
	b.hi	LBB0_886
; %bb.885:
	mov	w8, #65535                      ; =0xffff
	b	LBB0_887
LBB0_886:
	ldr	w8, [sp, #520]
	ldr	w9, [sp, #528]
	udiv	w8, w8, w9
LBB0_887:
	ldr	w9, [sp, #504]
	orr	w8, w9, w8
	str	w8, [sp, #504]
	ldr	w8, [sp, #504]
	str	w8, [sp, #544]
LBB0_888:                               ; %estimateDiv64To32.exit
	ldr	w8, [sp, #544]
	str	w8, [sp, #248]
	ldr	w8, [sp, #248]
	and	w8, w8, #0x3f
	cmp	w8, #2
	b.hi	LBB0_893
; %bb.889:
	ldr	w8, [sp, #252]
	ldr	w9, [sp, #248]
	str	w8, [sp, #500]
	str	w9, [sp, #496]
	add	x8, sp, #236
	str	x8, [sp, #488]
	add	x8, sp, #232
	str	x8, [sp, #480]
	ldr	w8, [sp, #500]
	strh	w8, [sp, #476]
	ldr	w8, [sp, #500]
	lsr	w8, w8, #16
	strh	w8, [sp, #478]
	ldr	w8, [sp, #496]
	strh	w8, [sp, #472]
	ldr	w8, [sp, #496]
	lsr	w8, w8, #16
	strh	w8, [sp, #474]
	ldrh	w8, [sp, #476]
	ldrh	w9, [sp, #472]
	mul	w8, w8, w9
	str	w8, [sp, #456]
	ldrh	w8, [sp, #476]
	ldrh	w9, [sp, #474]
	mul	w8, w8, w9
	str	w8, [sp, #464]
	ldrh	w8, [sp, #478]
	ldrh	w9, [sp, #472]
	mul	w8, w8, w9
	str	w8, [sp, #460]
	ldrh	w8, [sp, #478]
	ldrh	w9, [sp, #474]
	mul	w8, w8, w9
	str	w8, [sp, #468]
	ldr	w8, [sp, #460]
	ldr	w9, [sp, #464]
	add	w8, w9, w8
	str	w8, [sp, #464]
	ldr	w8, [sp, #464]
	ldr	w9, [sp, #460]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #464]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #468]
	add	w8, w9, w8
	str	w8, [sp, #468]
	ldr	w8, [sp, #464]
	lsl	w8, w8, #16
	str	w8, [sp, #464]
	ldr	w8, [sp, #464]
	ldr	w9, [sp, #456]
	add	w8, w9, w8
	str	w8, [sp, #456]
	ldr	w8, [sp, #456]
	ldr	w9, [sp, #464]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #468]
	add	w8, w9, w8
	str	w8, [sp, #468]
	ldr	w8, [sp, #456]
	ldr	x9, [sp, #480]
	str	w8, [x9]
	ldr	w8, [sp, #468]
	ldr	x9, [sp, #488]
	str	w8, [x9]
	ldr	w8, [sp, #256]
	ldr	w9, [sp, #236]
	ldr	w10, [sp, #232]
	str	w8, [sp, #452]
	str	wzr, [sp, #448]
	str	w9, [sp, #444]
	str	w10, [sp, #440]
	add	x8, sp, #244
	str	x8, [sp, #432]
	add	x8, sp, #240
	str	x8, [sp, #424]
	ldr	w8, [sp, #448]
	ldr	w9, [sp, #440]
	sub	w8, w8, w9
	ldr	x9, [sp, #424]
	str	w8, [x9]
	ldr	w8, [sp, #452]
	ldr	w9, [sp, #444]
	sub	w8, w8, w9
	ldr	w9, [sp, #448]
	ldr	w10, [sp, #440]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	sub	w8, w8, w9
	ldr	x9, [sp, #432]
	str	w8, [x9]
LBB0_890:                               ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #244]
	tbz	w8, #31, LBB0_892
; %bb.891:                              ;   in Loop: Header=BB0_890 Depth=1
	ldr	w8, [sp, #248]
	sub	w8, w8, #1
	str	w8, [sp, #248]
	ldr	w8, [sp, #244]
	ldr	w9, [sp, #240]
	ldr	w10, [sp, #252]
	str	w8, [sp, #420]
	str	w9, [sp, #416]
	str	wzr, [sp, #412]
	str	w10, [sp, #408]
	add	x8, sp, #244
	str	x8, [sp, #400]
	add	x8, sp, #240
	str	x8, [sp, #392]
	ldr	w8, [sp, #416]
	ldr	w9, [sp, #408]
	add	w8, w8, w9
	str	w8, [sp, #388]
	ldr	w8, [sp, #388]
	ldr	x9, [sp, #392]
	str	w8, [x9]
	ldr	w8, [sp, #420]
	ldr	w9, [sp, #412]
	add	w8, w8, w9
	ldr	w9, [sp, #388]
	ldr	w10, [sp, #416]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #400]
	str	w8, [x9]
	b	LBB0_890
LBB0_892:
	ldr	w8, [sp, #240]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #248]
	orr	w8, w9, w8
	str	w8, [sp, #248]
LBB0_893:
	ldr	w8, [sp, #272]
	ldr	w9, [sp, #260]
	ldr	w10, [sp, #248]
	str	w8, [sp, #324]
	str	w9, [sp, #320]
	str	w10, [sp, #316]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #312]
	ldr	w8, [sp, #312]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #308]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #304]
	ldr	w8, [sp, #308]
	cbnz	w8, LBB0_905
; %bb.894:
	ldr	w8, [sp, #312]
	cmp	w8, #1
	b.ne	LBB0_896
; %bb.895:
	str	wzr, [sp, #304]
	b	LBB0_904
LBB0_896:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #304]
	ldr	w8, [sp, #324]
	cbz	w8, LBB0_900
; %bb.897:
	ldr	w8, [sp, #312]
	cmp	w8, #3
	b.ne	LBB0_899
; %bb.898:
	str	wzr, [sp, #304]
LBB0_899:
	b	LBB0_903
LBB0_900:
	ldr	w8, [sp, #312]
	cmp	w8, #2
	b.ne	LBB0_902
; %bb.901:
	str	wzr, [sp, #304]
LBB0_902:
	b	LBB0_903
LBB0_903:
	b	LBB0_904
LBB0_904:
	b	LBB0_905
LBB0_905:
	ldr	w8, [sp, #316]
	and	w8, w8, #0x7f
	str	w8, [sp, #300]
	ldr	w8, [sp, #320]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_925
; %bb.906:
	ldr	w8, [sp, #320]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_909
; %bb.907:
	ldr	w8, [sp, #320]
	cmp	w8, #253
	b.ne	LBB0_910
; %bb.908:
	ldr	w8, [sp, #316]
	ldr	w9, [sp, #304]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_910
LBB0_909:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #384]
	ldr	w8, [sp, #384]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #324]
	str	w8, [sp, #380]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #376]
	str	wzr, [sp, #372]
	ldr	w8, [sp, #380]
	ldr	w9, [sp, #376]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #372]
	add	w8, w8, w9
	ldr	w9, [sp, #304]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #328]
	b	LBB0_930
LBB0_910:
	ldr	w8, [sp, #320]
	tbz	w8, #31, LBB0_924
; %bb.911:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_914
; %bb.912:
	ldr	w9, [sp, #320]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_914
; %bb.913:
	ldr	w8, [sp, #316]
	ldr	w9, [sp, #304]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_914:
	and	w8, w8, #0x1
	str	w8, [sp, #296]
	ldr	w8, [sp, #316]
	ldr	w9, [sp, #320]
	neg	w9, w9
	str	w8, [sp, #368]
	str	w9, [sp, #364]
	add	x8, sp, #316
	str	x8, [sp, #352]
	ldr	w8, [sp, #364]
	cbnz	w8, LBB0_916
; %bb.915:
	ldr	w8, [sp, #368]
	str	w8, [sp, #348]
	b	LBB0_920
LBB0_916:
	ldr	w8, [sp, #364]
	cmp	w8, #32
	b.ge	LBB0_918
; %bb.917:
	ldr	w8, [sp, #368]
	ldr	w9, [sp, #364]
	lsr	w8, w8, w9
	ldr	w9, [sp, #368]
	ldr	w10, [sp, #364]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #348]
	b	LBB0_919
LBB0_918:
	ldr	w8, [sp, #368]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #348]
LBB0_919:
	b	LBB0_920
LBB0_920:                               ; %shift32RightJamming.exit2
	ldr	w8, [sp, #348]
	ldr	x9, [sp, #352]
	str	w8, [x9]
	str	wzr, [sp, #320]
	ldr	w8, [sp, #316]
	and	w8, w8, #0x7f
	str	w8, [sp, #300]
	ldr	w8, [sp, #296]
	cbz	w8, LBB0_923
; %bb.921:
	ldr	w8, [sp, #300]
	cbz	w8, LBB0_923
; %bb.922:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #344]
	ldr	w8, [sp, #344]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_923:
	b	LBB0_924
LBB0_924:
	b	LBB0_925
LBB0_925:
	ldr	w8, [sp, #300]
	cbz	w8, LBB0_927
; %bb.926:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_927:
	ldr	w8, [sp, #316]
	ldr	w9, [sp, #304]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #316]
	ldr	w8, [sp, #300]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #308]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #316]
	and	w8, w9, w8
	str	w8, [sp, #316]
	ldr	w8, [sp, #316]
	cbnz	w8, LBB0_929
; %bb.928:
	str	wzr, [sp, #320]
LBB0_929:
	ldr	w8, [sp, #324]
	ldr	w9, [sp, #320]
	ldr	w10, [sp, #316]
	str	w8, [sp, #340]
	str	w9, [sp, #336]
	str	w10, [sp, #332]
	ldr	w8, [sp, #340]
	ldr	w9, [sp, #336]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #332]
	add	w8, w8, w9
	str	w8, [sp, #328]
LBB0_930:                               ; %roundAndPackFloat32.exit1
	ldr	w8, [sp, #328]
	str	w8, [sp, #292]
LBB0_931:                               ; %float32_div.exit
	ldr	w8, [sp, #292]
	fmov	s0, w8
	str	s0, [sp, #36]
	ldr	w8, [sp, #44]
	ldr	w9, [sp, #40]
	ldr	w10, [sp, #36]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	ldr	s0, [sp, #44]
	fmov	w8, s0
	eor	w8, w8, #0x80000000
	fmov	s0, w8
	str	s0, [sp, #36]
	ldr	w8, [sp, #44]
	ldr	w9, [sp, #40]
	ldr	w10, [sp, #36]
	str	x10, [sp, #16]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	ldr	s0, [sp, #44]
	fmov	w8, s0
	str	w8, [sp, #208]
	ldr	w8, [sp, #208]
	str	w8, [sp, #228]
	ldr	w8, [sp, #228]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #192]
	ldr	w8, [sp, #208]
	str	w8, [sp, #224]
	ldr	w8, [sp, #224]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #200]
	ldr	w8, [sp, #208]
	str	w8, [sp, #220]
	ldr	w8, [sp, #220]
	lsr	w8, w8, #31
	str	w8, [sp, #204]
	ldr	w8, [sp, #200]
	sub	w8, w8, #158
	str	w8, [sp, #196]
	ldr	w8, [sp, #196]
	cmp	wzr, w8
	b.gt	LBB0_939
; %bb.932:
	ldr	w8, [sp, #208]
	mov	w9, #-822083584                 ; =0xcf000000
	cmp	w8, w9
	b.eq	LBB0_938
; %bb.933:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #216]
	ldr	w8, [sp, #216]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #204]
	cbz	w8, LBB0_936
; %bb.934:
	ldr	w8, [sp, #200]
	cmp	w8, #255
	b.ne	LBB0_937
; %bb.935:
	ldr	w8, [sp, #192]
	cbz	w8, LBB0_937
LBB0_936:
	mov	w8, #2147483647                 ; =0x7fffffff
	str	w8, [sp, #212]
	b	LBB0_948
LBB0_937:
	b	LBB0_938
LBB0_938:
	mov	w8, #-2147483648                ; =0x80000000
	str	w8, [sp, #212]
	b	LBB0_948
LBB0_939:
	ldr	w8, [sp, #200]
	cmp	w8, #126
	b.gt	LBB0_943
; %bb.940:
	ldr	w8, [sp, #200]
	ldr	w9, [sp, #192]
	orr	w8, w8, w9
	cbz	w8, LBB0_942
; %bb.941:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_942:
	str	wzr, [sp, #212]
	b	LBB0_948
LBB0_943:
	ldr	w8, [sp, #192]
	orr	w8, w8, #0x800000
	lsl	w8, w8, #8
	str	w8, [sp, #192]
	ldr	w8, [sp, #192]
	ldr	w9, [sp, #196]
	neg	w9, w9
	lsr	w8, w8, w9
	str	w8, [sp, #188]
	ldr	w8, [sp, #192]
	ldr	w9, [sp, #196]
	and	w9, w9, #0x1f
	lsl	w8, w8, w9
	cbz	w8, LBB0_945
; %bb.944:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_945:
	ldr	w8, [sp, #204]
	cbz	w8, LBB0_947
; %bb.946:
	ldr	w8, [sp, #188]
	neg	w8, w8
	str	w8, [sp, #188]
LBB0_947:
	ldr	w8, [sp, #188]
	str	w8, [sp, #212]
LBB0_948:                               ; %float32_to_int32_round_to_zero.exit
	ldr	w8, [sp, #212]
	str	w8, [sp, #32]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #44]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	ldr	w8, [sp, #32]
	str	w8, [sp, #56]
	ldr	w8, [sp, #56]
	cbnz	w8, LBB0_950
; %bb.949:
	str	wzr, [sp, #60]
	b	LBB0_997
LBB0_950:
	ldr	w8, [sp, #56]
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	b.ne	LBB0_952
; %bb.951:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #184]
	mov	w8, #158                        ; =0x9e
	str	w8, [sp, #180]
	str	wzr, [sp, #176]
	ldr	w8, [sp, #184]
	ldr	w9, [sp, #180]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #176]
	add	w8, w8, w9
	str	w8, [sp, #60]
	b	LBB0_997
LBB0_952:
	ldr	w8, [sp, #56]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #52]
	ldr	w8, [sp, #52]
	ldr	w9, [sp, #52]
	cbz	w9, LBB0_954
; %bb.953:
	ldr	w9, [sp, #56]
	neg	w9, w9
	b	LBB0_955
LBB0_954:
	ldr	w9, [sp, #56]
LBB0_955:
	str	w8, [sp, #76]
	mov	w8, #156                        ; =0x9c
	str	w8, [sp, #72]
	str	w9, [sp, #68]
	ldr	w8, [sp, #68]
	str	w8, [sp, #172]
	str	wzr, [sp, #168]
	ldr	w8, [sp, #172]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_957
; %bb.956:
	ldr	w8, [sp, #168]
	add	w8, w8, #16
	str	w8, [sp, #168]
	ldr	w8, [sp, #172]
	lsl	w8, w8, #16
	str	w8, [sp, #172]
LBB0_957:
	ldr	w8, [sp, #172]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_959
; %bb.958:
	ldr	w8, [sp, #168]
	add	w8, w8, #8
	str	w8, [sp, #168]
	ldr	w8, [sp, #172]
	lsl	w8, w8, #8
	str	w8, [sp, #172]
LBB0_959:                               ; %countLeadingZeros32.exit
	ldr	w8, [sp, #172]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #168]
	add	w8, w9, w8
	str	w8, [sp, #168]
	ldr	w8, [sp, #168]
	sub	w8, w8, #1
	str	w8, [sp, #64]
	ldr	w8, [sp, #76]
	ldr	w9, [sp, #72]
	ldr	w10, [sp, #64]
	sub	w9, w9, w10
	ldr	w10, [sp, #68]
	ldr	w11, [sp, #64]
	lsl	w10, w10, w11
	str	w8, [sp, #108]
	str	w9, [sp, #104]
	str	w10, [sp, #100]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #96]
	ldr	w8, [sp, #96]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #92]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #88]
	ldr	w8, [sp, #92]
	cbnz	w8, LBB0_971
; %bb.960:
	ldr	w8, [sp, #96]
	cmp	w8, #1
	b.ne	LBB0_962
; %bb.961:
	str	wzr, [sp, #88]
	b	LBB0_970
LBB0_962:
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #88]
	ldr	w8, [sp, #108]
	cbz	w8, LBB0_966
; %bb.963:
	ldr	w8, [sp, #96]
	cmp	w8, #3
	b.ne	LBB0_965
; %bb.964:
	str	wzr, [sp, #88]
LBB0_965:
	b	LBB0_969
LBB0_966:
	ldr	w8, [sp, #96]
	cmp	w8, #2
	b.ne	LBB0_968
; %bb.967:
	str	wzr, [sp, #88]
LBB0_968:
	b	LBB0_969
LBB0_969:
	b	LBB0_970
LBB0_970:
	b	LBB0_971
LBB0_971:
	ldr	w8, [sp, #100]
	and	w8, w8, #0x7f
	str	w8, [sp, #84]
	ldr	w8, [sp, #104]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_991
; %bb.972:
	ldr	w8, [sp, #104]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_975
; %bb.973:
	ldr	w8, [sp, #104]
	cmp	w8, #253
	b.ne	LBB0_976
; %bb.974:
	ldr	w8, [sp, #100]
	ldr	w9, [sp, #88]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_976
LBB0_975:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #164]
	ldr	w8, [sp, #164]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #108]
	str	w8, [sp, #160]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #156]
	str	wzr, [sp, #152]
	ldr	w8, [sp, #160]
	ldr	w9, [sp, #156]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #152]
	add	w8, w8, w9
	ldr	w9, [sp, #88]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #112]
	b	LBB0_996
LBB0_976:
	ldr	w8, [sp, #104]
	tbz	w8, #31, LBB0_990
; %bb.977:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_980
; %bb.978:
	ldr	w9, [sp, #104]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_980
; %bb.979:
	ldr	w8, [sp, #100]
	ldr	w9, [sp, #88]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_980:
	and	w8, w8, #0x1
	str	w8, [sp, #80]
	ldr	w8, [sp, #100]
	ldr	w9, [sp, #104]
	neg	w9, w9
	str	w8, [sp, #148]
	str	w9, [sp, #144]
	add	x8, sp, #100
	str	x8, [sp, #136]
	ldr	w8, [sp, #144]
	cbnz	w8, LBB0_982
; %bb.981:
	ldr	w8, [sp, #148]
	str	w8, [sp, #132]
	b	LBB0_986
LBB0_982:
	ldr	w8, [sp, #144]
	cmp	w8, #32
	b.ge	LBB0_984
; %bb.983:
	ldr	w8, [sp, #148]
	ldr	w9, [sp, #144]
	lsr	w8, w8, w9
	ldr	w9, [sp, #148]
	ldr	w10, [sp, #144]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #132]
	b	LBB0_985
LBB0_984:
	ldr	w8, [sp, #148]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #132]
LBB0_985:
	b	LBB0_986
LBB0_986:                               ; %shift32RightJamming.exit
	ldr	w8, [sp, #132]
	ldr	x9, [sp, #136]
	str	w8, [x9]
	str	wzr, [sp, #104]
	ldr	w8, [sp, #100]
	and	w8, w8, #0x7f
	str	w8, [sp, #84]
	ldr	w8, [sp, #80]
	cbz	w8, LBB0_989
; %bb.987:
	ldr	w8, [sp, #84]
	cbz	w8, LBB0_989
; %bb.988:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #128]
	ldr	w8, [sp, #128]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_989:
	b	LBB0_990
LBB0_990:
	b	LBB0_991
LBB0_991:
	ldr	w8, [sp, #84]
	cbz	w8, LBB0_993
; %bb.992:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_993:
	ldr	w8, [sp, #100]
	ldr	w9, [sp, #88]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #100]
	ldr	w8, [sp, #84]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #92]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #100]
	and	w8, w9, w8
	str	w8, [sp, #100]
	ldr	w8, [sp, #100]
	cbnz	w8, LBB0_995
; %bb.994:
	str	wzr, [sp, #104]
LBB0_995:
	ldr	w8, [sp, #108]
	ldr	w9, [sp, #104]
	ldr	w10, [sp, #100]
	str	w8, [sp, #124]
	str	w9, [sp, #120]
	str	w10, [sp, #116]
	ldr	w8, [sp, #124]
	ldr	w9, [sp, #120]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #116]
	add	w8, w8, w9
	str	w8, [sp, #112]
LBB0_996:                               ; %roundAndPackFloat32.exit
	ldr	w8, [sp, #112]
	str	w8, [sp, #60]
LBB0_997:                               ; %int32_to_float32.exit
	ldr	w8, [sp, #60]
	fmov	s0, w8
	str	s0, [sp, #40]
	ldr	w8, [sp, #32]
	ldr	w9, [sp, #40]
	str	x9, [sp, #8]
	str	x8, [sp]
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	mov	w0, #0                          ; =0x0
	add	sp, sp, #2960
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #32             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"%08x %08x %08x\n"

l_.str.1:                               ; @.str.1
	.asciz	"%d %08x\n"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main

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
