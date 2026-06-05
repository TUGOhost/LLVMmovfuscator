	.section	__TEXT,__text,regular,pure_instructions
	.globl	_stub                           ; -- Begin function stub
	.p2align	2
_stub:                                  ; @stub
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	d0, [sp, #8]
	add	sp, sp, #16
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	sub	sp, sp, #1, lsl #12             ; =4096
	sub	sp, sp, #3808
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	add	x19, sp, #268
	str	wzr, [sp, #52]
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #48]
	mov	w8, #8                          ; =0x8
	str	w8, [sp, #44]
	ldr	w8, [sp, #48]
	stur	w8, [x29, #-128]
	ldur	w8, [x29, #-128]
	cbnz	w8, LBB1_2
; %bb.1:
	stur	wzr, [x29, #-28]
	stur	wzr, [x29, #-32]
	stur	wzr, [x29, #-36]
	stur	wzr, [x29, #-40]
	ldur	w8, [x29, #-40]
	stur	w8, [x29, #-20]
	ldur	w8, [x29, #-28]
	ldur	w9, [x29, #-32]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-36]
	add	w8, w8, w9
	stur	w8, [x29, #-24]
	ldur	x8, [x29, #-24]
	str	x8, [x19, #7528]
	b	LBB1_22
LBB1_2:
	ldur	w8, [x29, #-128]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	stur	w8, [x29, #-132]
	ldur	w8, [x29, #-132]
	cbz	w8, LBB1_4
; %bb.3:
	ldur	w8, [x29, #-128]
	neg	w8, w8
	b	LBB1_5
LBB1_4:
	ldur	w8, [x29, #-128]
LBB1_5:
	stur	w8, [x29, #-136]
	ldur	w8, [x29, #-136]
	stur	w8, [x29, #-44]
	stur	wzr, [x29, #-48]
	ldur	w8, [x29, #-44]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_7
; %bb.6:
	ldur	w8, [x29, #-48]
	add	w8, w8, #16
	stur	w8, [x29, #-48]
	ldur	w8, [x29, #-44]
	lsl	w8, w8, #16
	stur	w8, [x29, #-44]
LBB1_7:
	ldur	w8, [x29, #-44]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_9
; %bb.8:
	ldur	w8, [x29, #-48]
	add	w8, w8, #8
	stur	w8, [x29, #-48]
	ldur	w8, [x29, #-44]
	lsl	w8, w8, #8
	stur	w8, [x29, #-44]
LBB1_9:                                 ; %countLeadingZeros32.exit138
	ldur	w8, [x29, #-44]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldur	w9, [x29, #-48]
	add	w8, w9, w8
	stur	w8, [x29, #-48]
	ldur	w8, [x29, #-48]
	sub	w8, w8, #11
	stur	w8, [x29, #-140]
	ldur	w8, [x29, #-140]
	cmp	wzr, w8
	b.gt	LBB1_11
; %bb.10:
	ldur	w8, [x29, #-136]
	ldur	w9, [x29, #-140]
	lsl	w8, w8, w9
	stur	w8, [x29, #-144]
	stur	wzr, [x29, #-148]
	b	LBB1_21
LBB1_11:
	ldur	w8, [x29, #-136]
	ldur	w9, [x29, #-140]
	neg	w9, w9
	stur	w8, [x29, #-52]
	stur	wzr, [x29, #-56]
	stur	w9, [x29, #-60]
	sub	x8, x29, #144
	stur	x8, [x29, #-72]
	sub	x8, x29, #148
	stur	x8, [x29, #-80]
	ldur	w8, [x29, #-60]
	neg	w8, w8
	and	w8, w8, #0x1f
	stur	w8, [x29, #-92]
	ldur	w8, [x29, #-60]
	cbnz	w8, LBB1_13
; %bb.12:
	ldur	w8, [x29, #-56]
	stur	w8, [x29, #-88]
	ldur	w8, [x29, #-52]
	stur	w8, [x29, #-84]
	b	LBB1_20
LBB1_13:
	ldur	w8, [x29, #-60]
	cmp	w8, #32
	b.ge	LBB1_15
; %bb.14:
	ldur	w8, [x29, #-52]
	ldur	w9, [x29, #-92]
	lsl	w8, w8, w9
	ldur	w9, [x29, #-56]
	ldur	w10, [x29, #-60]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	stur	w8, [x29, #-88]
	ldur	w8, [x29, #-52]
	ldur	w9, [x29, #-60]
	lsr	w8, w8, w9
	stur	w8, [x29, #-84]
	b	LBB1_19
LBB1_15:
	ldur	w8, [x29, #-60]
	cmp	w8, #64
	b.ge	LBB1_17
; %bb.16:
	ldur	w8, [x29, #-52]
	ldur	w9, [x29, #-60]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	b	LBB1_18
LBB1_17:
	mov	w8, #0                          ; =0x0
	b	LBB1_18
LBB1_18:
	stur	w8, [x29, #-88]
	stur	wzr, [x29, #-84]
LBB1_19:
	b	LBB1_20
LBB1_20:                                ; %shift64Right.exit137
	ldur	w8, [x29, #-88]
	ldur	x9, [x29, #-80]
	str	w8, [x9]
	ldur	w8, [x29, #-84]
	ldur	x9, [x29, #-72]
	str	w8, [x9]
LBB1_21:
	ldur	w8, [x29, #-132]
	ldur	w9, [x29, #-140]
	mov	w10, #1042                      ; =0x412
	sub	w9, w10, w9
	ldur	w10, [x29, #-144]
	ldur	w11, [x29, #-148]
	stur	w8, [x29, #-104]
	stur	w9, [x29, #-108]
	stur	w10, [x29, #-112]
	stur	w11, [x29, #-116]
	ldur	w8, [x29, #-116]
	stur	w8, [x29, #-96]
	ldur	w8, [x29, #-104]
	ldur	w9, [x29, #-108]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-112]
	add	w8, w8, w9
	stur	w8, [x29, #-100]
	ldr	x8, [x19, #7552]
	str	x8, [x19, #7528]
LBB1_22:                                ; %int32_to_float64.exit136
	ldr	x8, [x19, #7528]
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	d0, x8
	ldr	w8, [sp, #44]
	stur	w8, [x29, #-256]
	ldur	w8, [x29, #-256]
	cbnz	w8, LBB1_24
; %bb.23:
	stur	wzr, [x29, #-160]
	stur	wzr, [x29, #-164]
	stur	wzr, [x29, #-168]
	stur	wzr, [x29, #-172]
	ldur	w8, [x29, #-172]
	stur	w8, [x29, #-152]
	ldur	w8, [x29, #-160]
	ldur	w9, [x29, #-164]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-168]
	add	w8, w8, w9
	stur	w8, [x29, #-156]
	ldr	x8, [x19, #7496]
	str	x8, [x19, #7400]
	b	LBB1_44
LBB1_24:
	ldur	w8, [x29, #-256]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #7660]
	ldr	w8, [sp, #7660]
	cbz	w8, LBB1_26
; %bb.25:
	ldur	w8, [x29, #-256]
	neg	w8, w8
	b	LBB1_27
LBB1_26:
	ldur	w8, [x29, #-256]
LBB1_27:
	str	w8, [sp, #7656]
	ldr	w8, [sp, #7656]
	stur	w8, [x29, #-176]
	stur	wzr, [x29, #-180]
	ldur	w8, [x29, #-176]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_29
; %bb.28:
	ldur	w8, [x29, #-180]
	add	w8, w8, #16
	stur	w8, [x29, #-180]
	ldur	w8, [x29, #-176]
	lsl	w8, w8, #16
	stur	w8, [x29, #-176]
LBB1_29:
	ldur	w8, [x29, #-176]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_31
; %bb.30:
	ldur	w8, [x29, #-180]
	add	w8, w8, #8
	stur	w8, [x29, #-180]
	ldur	w8, [x29, #-176]
	lsl	w8, w8, #8
	stur	w8, [x29, #-176]
LBB1_31:                                ; %countLeadingZeros32.exit135
	ldur	w8, [x29, #-176]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldur	w9, [x29, #-180]
	add	w8, w9, w8
	stur	w8, [x29, #-180]
	ldur	w8, [x29, #-180]
	sub	w8, w8, #11
	str	w8, [sp, #7652]
	ldr	w8, [sp, #7652]
	cmp	wzr, w8
	b.gt	LBB1_33
; %bb.32:
	ldr	w8, [sp, #7656]
	ldr	w9, [sp, #7652]
	lsl	w8, w8, w9
	str	w8, [sp, #7648]
	str	wzr, [sp, #7644]
	b	LBB1_43
LBB1_33:
	ldr	w8, [sp, #7656]
	ldr	w9, [sp, #7652]
	neg	w9, w9
	stur	w8, [x29, #-184]
	stur	wzr, [x29, #-188]
	stur	w9, [x29, #-192]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3552
	stur	x8, [x29, #-200]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #3548
	stur	x8, [x29, #-208]
	ldur	w8, [x29, #-192]
	neg	w8, w8
	and	w8, w8, #0x1f
	stur	w8, [x29, #-220]
	ldur	w8, [x29, #-192]
	cbnz	w8, LBB1_35
; %bb.34:
	ldur	w8, [x29, #-188]
	stur	w8, [x29, #-216]
	ldur	w8, [x29, #-184]
	stur	w8, [x29, #-212]
	b	LBB1_42
LBB1_35:
	ldur	w8, [x29, #-192]
	cmp	w8, #32
	b.ge	LBB1_37
; %bb.36:
	ldur	w8, [x29, #-184]
	ldur	w9, [x29, #-220]
	lsl	w8, w8, w9
	ldur	w9, [x29, #-188]
	ldur	w10, [x29, #-192]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	stur	w8, [x29, #-216]
	ldur	w8, [x29, #-184]
	ldur	w9, [x29, #-192]
	lsr	w8, w8, w9
	stur	w8, [x29, #-212]
	b	LBB1_41
LBB1_37:
	ldur	w8, [x29, #-192]
	cmp	w8, #64
	b.ge	LBB1_39
; %bb.38:
	ldur	w8, [x29, #-184]
	ldur	w9, [x29, #-192]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	b	LBB1_40
LBB1_39:
	mov	w8, #0                          ; =0x0
	b	LBB1_40
LBB1_40:
	stur	w8, [x29, #-216]
	stur	wzr, [x29, #-212]
LBB1_41:
	b	LBB1_42
LBB1_42:                                ; %shift64Right.exit134
	ldur	w8, [x29, #-216]
	ldur	x9, [x29, #-208]
	str	w8, [x9]
	ldur	w8, [x29, #-212]
	ldur	x9, [x29, #-200]
	str	w8, [x9]
LBB1_43:
	ldr	w8, [sp, #7660]
	ldr	w9, [sp, #7652]
	mov	w10, #1042                      ; =0x412
	sub	w9, w10, w9
	ldr	w10, [sp, #7648]
	ldr	w11, [sp, #7644]
	stur	w8, [x29, #-232]
	stur	w9, [x29, #-236]
	stur	w10, [x29, #-240]
	stur	w11, [x29, #-244]
	ldur	w8, [x29, #-244]
	stur	w8, [x29, #-224]
	ldur	w8, [x29, #-232]
	ldur	w9, [x29, #-236]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldur	w9, [x29, #-240]
	add	w8, w8, w9
	stur	w8, [x29, #-228]
	ldr	x8, [x19, #7424]
	str	x8, [x19, #7400]
LBB1_44:                                ; %int32_to_float64.exit133
	ldr	x8, [x19, #7400]
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	d1, x8
	fmov	x8, d0
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	x9, d1
	lsr	x10, x9, #32
	orr	x9, x10, x9, lsl #32
	str	x8, [sp, #5560]
	str	x9, [sp, #5552]
	ldr	x8, [sp, #5560]
	str	x8, [x19, #7368]
	ldr	w8, [sp, #7640]
	str	w8, [sp, #5520]
	ldr	x8, [sp, #5560]
	str	x8, [x19, #7360]
	ldr	w8, [sp, #7628]
	and	w8, w8, #0xfffff
	str	w8, [sp, #5524]
	ldr	x8, [sp, #5560]
	str	x8, [x19, #7352]
	ldr	w8, [sp, #7620]
	lsr	w8, w8, #20
	and	w8, w8, #0x7ff
	str	w8, [sp, #5536]
	ldr	x8, [sp, #5560]
	str	x8, [x19, #7344]
	ldr	w8, [sp, #7612]
	lsr	w8, w8, #31
	str	w8, [sp, #5548]
	ldr	x8, [sp, #5552]
	str	x8, [x19, #7336]
	ldr	w8, [sp, #7608]
	str	w8, [sp, #5512]
	ldr	x8, [sp, #5552]
	str	x8, [x19, #7328]
	ldr	w8, [sp, #7596]
	and	w8, w8, #0xfffff
	str	w8, [sp, #5516]
	ldr	x8, [sp, #5552]
	str	x8, [x19, #7320]
	ldr	w8, [sp, #7588]
	lsr	w8, w8, #20
	and	w8, w8, #0x7ff
	str	w8, [sp, #5532]
	ldr	x8, [sp, #5552]
	str	x8, [x19, #7312]
	ldr	w8, [sp, #7580]
	lsr	w8, w8, #31
	str	w8, [sp, #5544]
	ldr	w8, [sp, #5548]
	ldr	w9, [sp, #5544]
	eor	w8, w8, w9
	str	w8, [sp, #5540]
	ldr	w8, [sp, #5536]
	cmp	w8, #2047
	b.ne	LBB1_144
; %bb.45:
	ldr	w8, [sp, #5524]
	ldr	w9, [sp, #5520]
	orr	w8, w8, w9
	cbz	w8, LBB1_93
; %bb.46:
	ldr	x8, [sp, #5560]
	ldr	x9, [sp, #5552]
	str	x8, [sp, #7496]
	str	x9, [sp, #7488]
	ldr	x8, [sp, #7496]
	str	x8, [x19, #7304]
	ldr	w8, [sp, #7572]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_50
; %bb.47:
	ldr	w9, [sp, #7576]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_49
; %bb.48:
	ldr	w8, [sp, #7572]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_49:
LBB1_50:                                ; %float64_is_nan.exit132
	and	w8, w8, #0x1
	str	w8, [sp, #7484]
	ldr	x8, [sp, #7496]
	str	x8, [x19, #7296]
	ldr	w8, [sp, #7564]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_54
; %bb.51:
	ldr	w9, [sp, #7568]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_53
; %bb.52:
	ldr	w8, [sp, #7564]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_53:
LBB1_54:                                ; %float64_is_signaling_nan.exit131
	and	w8, w8, #0x1
	str	w8, [sp, #7480]
	ldr	x8, [sp, #7488]
	str	x8, [x19, #7288]
	ldr	w8, [sp, #7556]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_58
; %bb.55:
	ldr	w9, [sp, #7560]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_57
; %bb.56:
	ldr	w8, [sp, #7556]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_57:
LBB1_58:                                ; %float64_is_nan.exit130
	and	w8, w8, #0x1
	str	w8, [sp, #7476]
	ldr	x8, [sp, #7488]
	str	x8, [x19, #7280]
	ldr	w8, [sp, #7548]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_62
; %bb.59:
	ldr	w9, [sp, #7552]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_61
; %bb.60:
	ldr	w8, [sp, #7548]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_61:
LBB1_62:                                ; %float64_is_signaling_nan.exit129
	and	w8, w8, #0x1
	str	w8, [sp, #7472]
	ldr	w8, [sp, #7496]
	orr	w8, w8, #0x80000
	str	w8, [sp, #7496]
	ldr	w8, [sp, #7488]
	orr	w8, w8, #0x80000
	str	w8, [sp, #7488]
	ldr	w8, [sp, #7480]
	ldr	w9, [sp, #7472]
	orr	w8, w8, w9
	cbz	w8, LBB1_64
; %bb.63:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7544]
	ldr	w8, [sp, #7544]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_64:
	ldr	w8, [sp, #7480]
	cbz	w8, LBB1_71
; %bb.65:
	ldr	w8, [sp, #7472]
	cbz	w8, LBB1_67
; %bb.66:
	b	LBB1_75
LBB1_67:
	ldr	w8, [sp, #7476]
	cbz	w8, LBB1_69
; %bb.68:
	ldr	w8, [sp, #7488]
	str	w8, [sp, #7504]
	ldr	w8, [sp, #7492]
	str	w8, [sp, #7508]
	b	LBB1_70
LBB1_69:
	ldr	w8, [sp, #7496]
	str	w8, [sp, #7504]
	ldr	w8, [sp, #7500]
	str	w8, [sp, #7508]
LBB1_70:
	b	LBB1_92
LBB1_71:
	ldr	w8, [sp, #7484]
	cbz	w8, LBB1_91
; %bb.72:
	ldr	w8, [sp, #7472]
	ldr	w9, [sp, #7476]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_74
; %bb.73:
	ldr	w8, [sp, #7496]
	str	w8, [sp, #7504]
	ldr	w8, [sp, #7500]
	str	w8, [sp, #7508]
	b	LBB1_92
LBB1_74:
	b	LBB1_75
LBB1_75:
	ldr	w8, [sp, #7496]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7500]
	ldr	w10, [sp, #7488]
	lsl	w10, w10, #1
	ldr	w11, [sp, #7492]
	str	w8, [sp, #7540]
	str	w9, [sp, #7536]
	str	w10, [sp, #7532]
	str	w11, [sp, #7528]
	ldr	w9, [sp, #7540]
	ldr	w10, [sp, #7532]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_79
; %bb.76:
	ldr	w8, [sp, #7540]
	ldr	w9, [sp, #7532]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_78
; %bb.77:
	ldr	w8, [sp, #7536]
	ldr	w9, [sp, #7528]
	cmp	w8, w9
	cset	w8, lo
LBB1_78:
LBB1_79:                                ; %lt64.exit128
	and	w8, w8, #0x1
	cbz	w8, LBB1_81
; %bb.80:
	ldr	w8, [sp, #7488]
	str	w8, [sp, #7504]
	ldr	w8, [sp, #7492]
	str	w8, [sp, #7508]
	b	LBB1_92
LBB1_81:
	ldr	w8, [sp, #7488]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7492]
	ldr	w10, [sp, #7496]
	lsl	w10, w10, #1
	ldr	w11, [sp, #7500]
	str	w8, [sp, #7524]
	str	w9, [sp, #7520]
	str	w10, [sp, #7516]
	str	w11, [sp, #7512]
	ldr	w9, [sp, #7524]
	ldr	w10, [sp, #7516]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_85
; %bb.82:
	ldr	w8, [sp, #7524]
	ldr	w9, [sp, #7516]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_84
; %bb.83:
	ldr	w8, [sp, #7520]
	ldr	w9, [sp, #7512]
	cmp	w8, w9
	cset	w8, lo
LBB1_84:
LBB1_85:                                ; %lt64.exit127
	and	w8, w8, #0x1
	cbz	w8, LBB1_87
; %bb.86:
	ldr	w8, [sp, #7496]
	str	w8, [sp, #7504]
	ldr	w8, [sp, #7500]
	str	w8, [sp, #7508]
	b	LBB1_92
LBB1_87:
	ldr	w8, [sp, #7496]
	ldr	w9, [sp, #7488]
	cmp	w8, w9
	b.hs	LBB1_89
; %bb.88:
	ldr	w8, [sp, #7496]
	str	w8, [sp, #7504]
	ldr	w8, [sp, #7500]
	str	w8, [sp, #7508]
	b	LBB1_90
LBB1_89:
	ldr	w8, [sp, #7488]
	str	w8, [sp, #7504]
	ldr	w8, [sp, #7492]
	str	w8, [sp, #7508]
LBB1_90:
	b	LBB1_92
LBB1_91:
	ldr	w8, [sp, #7488]
	str	w8, [sp, #7504]
	ldr	w8, [sp, #7492]
	str	w8, [sp, #7508]
LBB1_92:                                ; %propagateFloat64NaN.exit126
	ldr	x8, [sp, #7504]
	str	x8, [sp, #5568]
	b	LBB1_381
LBB1_93:
	ldr	w8, [sp, #5532]
	cmp	w8, #2047
	b.ne	LBB1_143
; %bb.94:
	ldr	w8, [sp, #5516]
	ldr	w9, [sp, #5512]
	orr	w8, w8, w9
	cbz	w8, LBB1_142
; %bb.95:
	ldr	x8, [sp, #5560]
	ldr	x9, [sp, #5552]
	str	x8, [x19, #7120]
	str	x9, [x19, #7112]
	ldr	x8, [x19, #7120]
	str	x8, [sp, #7464]
	ldr	w8, [sp, #7464]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_99
; %bb.96:
	ldr	w9, [sp, #7468]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_98
; %bb.97:
	ldr	w8, [sp, #7464]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_98:
LBB1_99:                                ; %float64_is_nan.exit125
	and	w8, w8, #0x1
	str	w8, [sp, #7376]
	ldr	x8, [x19, #7120]
	str	x8, [sp, #7456]
	ldr	w8, [sp, #7456]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_103
; %bb.100:
	ldr	w9, [sp, #7460]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_102
; %bb.101:
	ldr	w8, [sp, #7456]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_102:
LBB1_103:                               ; %float64_is_signaling_nan.exit124
	and	w8, w8, #0x1
	str	w8, [sp, #7372]
	ldr	x8, [x19, #7112]
	str	x8, [sp, #7448]
	ldr	w8, [sp, #7448]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_107
; %bb.104:
	ldr	w9, [sp, #7452]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_106
; %bb.105:
	ldr	w8, [sp, #7448]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_106:
LBB1_107:                               ; %float64_is_nan.exit123
	and	w8, w8, #0x1
	str	w8, [sp, #7368]
	ldr	x8, [x19, #7112]
	str	x8, [sp, #7440]
	ldr	w8, [sp, #7440]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_111
; %bb.108:
	ldr	w9, [sp, #7444]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_110
; %bb.109:
	ldr	w8, [sp, #7440]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_110:
LBB1_111:                               ; %float64_is_signaling_nan.exit122
	and	w8, w8, #0x1
	str	w8, [sp, #7364]
	ldr	w8, [sp, #7388]
	orr	w8, w8, #0x80000
	str	w8, [sp, #7388]
	ldr	w8, [sp, #7380]
	orr	w8, w8, #0x80000
	str	w8, [sp, #7380]
	ldr	w8, [sp, #7372]
	ldr	w9, [sp, #7364]
	orr	w8, w8, w9
	cbz	w8, LBB1_113
; %bb.112:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7436]
	ldr	w8, [sp, #7436]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_113:
	ldr	w8, [sp, #7372]
	cbz	w8, LBB1_120
; %bb.114:
	ldr	w8, [sp, #7364]
	cbz	w8, LBB1_116
; %bb.115:
	b	LBB1_124
LBB1_116:
	ldr	w8, [sp, #7368]
	cbz	w8, LBB1_118
; %bb.117:
	ldr	w8, [sp, #7380]
	str	w8, [sp, #7396]
	ldr	w8, [sp, #7384]
	str	w8, [sp, #7400]
	b	LBB1_119
LBB1_118:
	ldr	w8, [sp, #7388]
	str	w8, [sp, #7396]
	ldr	w8, [sp, #7392]
	str	w8, [sp, #7400]
LBB1_119:
	b	LBB1_141
LBB1_120:
	ldr	w8, [sp, #7376]
	cbz	w8, LBB1_140
; %bb.121:
	ldr	w8, [sp, #7364]
	ldr	w9, [sp, #7368]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_123
; %bb.122:
	ldr	w8, [sp, #7388]
	str	w8, [sp, #7396]
	ldr	w8, [sp, #7392]
	str	w8, [sp, #7400]
	b	LBB1_141
LBB1_123:
	b	LBB1_124
LBB1_124:
	ldr	w8, [sp, #7388]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7392]
	ldr	w10, [sp, #7380]
	lsl	w10, w10, #1
	ldr	w11, [sp, #7384]
	str	w8, [sp, #7432]
	str	w9, [sp, #7428]
	str	w10, [sp, #7424]
	str	w11, [sp, #7420]
	ldr	w9, [sp, #7432]
	ldr	w10, [sp, #7424]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_128
; %bb.125:
	ldr	w8, [sp, #7432]
	ldr	w9, [sp, #7424]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_127
; %bb.126:
	ldr	w8, [sp, #7428]
	ldr	w9, [sp, #7420]
	cmp	w8, w9
	cset	w8, lo
LBB1_127:
LBB1_128:                               ; %lt64.exit121
	and	w8, w8, #0x1
	cbz	w8, LBB1_130
; %bb.129:
	ldr	w8, [sp, #7380]
	str	w8, [sp, #7396]
	ldr	w8, [sp, #7384]
	str	w8, [sp, #7400]
	b	LBB1_141
LBB1_130:
	ldr	w8, [sp, #7380]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7384]
	ldr	w10, [sp, #7388]
	lsl	w10, w10, #1
	ldr	w11, [sp, #7392]
	str	w8, [sp, #7416]
	str	w9, [sp, #7412]
	str	w10, [sp, #7408]
	str	w11, [sp, #7404]
	ldr	w9, [sp, #7416]
	ldr	w10, [sp, #7408]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_134
; %bb.131:
	ldr	w8, [sp, #7416]
	ldr	w9, [sp, #7408]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_133
; %bb.132:
	ldr	w8, [sp, #7412]
	ldr	w9, [sp, #7404]
	cmp	w8, w9
	cset	w8, lo
LBB1_133:
LBB1_134:                               ; %lt64.exit120
	and	w8, w8, #0x1
	cbz	w8, LBB1_136
; %bb.135:
	ldr	w8, [sp, #7388]
	str	w8, [sp, #7396]
	ldr	w8, [sp, #7392]
	str	w8, [sp, #7400]
	b	LBB1_141
LBB1_136:
	ldr	w8, [sp, #7388]
	ldr	w9, [sp, #7380]
	cmp	w8, w9
	b.hs	LBB1_138
; %bb.137:
	ldr	w8, [sp, #7388]
	str	w8, [sp, #7396]
	ldr	w8, [sp, #7392]
	str	w8, [sp, #7400]
	b	LBB1_139
LBB1_138:
	ldr	w8, [sp, #7380]
	str	w8, [sp, #7396]
	ldr	w8, [sp, #7384]
	str	w8, [sp, #7400]
LBB1_139:
	b	LBB1_141
LBB1_140:
	ldr	w8, [sp, #7380]
	str	w8, [sp, #7396]
	ldr	w8, [sp, #7384]
	str	w8, [sp, #7400]
LBB1_141:                               ; %propagateFloat64NaN.exit119
	ldr	x8, [x19, #7128]
	str	x8, [sp, #5568]
	b	LBB1_381
LBB1_142:
	b	LBB1_198
LBB1_143:
	ldr	w8, [sp, #5540]
	str	w8, [sp, #7352]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #7348]
	str	wzr, [sp, #7344]
	str	wzr, [sp, #7340]
	ldr	w8, [sp, #7340]
	str	w8, [sp, #7360]
	ldr	w8, [sp, #7352]
	ldr	w9, [sp, #7348]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7344]
	add	w8, w8, w9
	str	w8, [sp, #7356]
	ldr	x8, [x19, #7088]
	str	x8, [sp, #5568]
	b	LBB1_381
LBB1_144:
	ldr	w8, [sp, #5532]
	cmp	w8, #2047
	b.ne	LBB1_194
; %bb.145:
	ldr	w8, [sp, #5516]
	ldr	w9, [sp, #5512]
	orr	w8, w8, w9
	cbz	w8, LBB1_193
; %bb.146:
	ldr	x8, [sp, #5560]
	ldr	x9, [sp, #5552]
	str	x8, [sp, #7256]
	str	x9, [sp, #7248]
	ldr	x8, [sp, #7256]
	str	x8, [x19, #7064]
	ldr	w8, [sp, #7332]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_150
; %bb.147:
	ldr	w9, [sp, #7336]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_149
; %bb.148:
	ldr	w8, [sp, #7332]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_149:
LBB1_150:                               ; %float64_is_nan.exit118
	and	w8, w8, #0x1
	str	w8, [sp, #7244]
	ldr	x8, [sp, #7256]
	str	x8, [x19, #7056]
	ldr	w8, [sp, #7324]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_154
; %bb.151:
	ldr	w9, [sp, #7328]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_153
; %bb.152:
	ldr	w8, [sp, #7324]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_153:
LBB1_154:                               ; %float64_is_signaling_nan.exit117
	and	w8, w8, #0x1
	str	w8, [sp, #7240]
	ldr	x8, [sp, #7248]
	str	x8, [x19, #7048]
	ldr	w8, [sp, #7316]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_158
; %bb.155:
	ldr	w9, [sp, #7320]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_157
; %bb.156:
	ldr	w8, [sp, #7316]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_157:
LBB1_158:                               ; %float64_is_nan.exit116
	and	w8, w8, #0x1
	str	w8, [sp, #7236]
	ldr	x8, [sp, #7248]
	str	x8, [x19, #7040]
	ldr	w8, [sp, #7308]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_162
; %bb.159:
	ldr	w9, [sp, #7312]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_161
; %bb.160:
	ldr	w8, [sp, #7308]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_161:
LBB1_162:                               ; %float64_is_signaling_nan.exit115
	and	w8, w8, #0x1
	str	w8, [sp, #7232]
	ldr	w8, [sp, #7256]
	orr	w8, w8, #0x80000
	str	w8, [sp, #7256]
	ldr	w8, [sp, #7248]
	orr	w8, w8, #0x80000
	str	w8, [sp, #7248]
	ldr	w8, [sp, #7240]
	ldr	w9, [sp, #7232]
	orr	w8, w8, w9
	cbz	w8, LBB1_164
; %bb.163:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7304]
	ldr	w8, [sp, #7304]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_164:
	ldr	w8, [sp, #7240]
	cbz	w8, LBB1_171
; %bb.165:
	ldr	w8, [sp, #7232]
	cbz	w8, LBB1_167
; %bb.166:
	b	LBB1_175
LBB1_167:
	ldr	w8, [sp, #7236]
	cbz	w8, LBB1_169
; %bb.168:
	ldr	w8, [sp, #7248]
	str	w8, [sp, #7264]
	ldr	w8, [sp, #7252]
	str	w8, [sp, #7268]
	b	LBB1_170
LBB1_169:
	ldr	w8, [sp, #7256]
	str	w8, [sp, #7264]
	ldr	w8, [sp, #7260]
	str	w8, [sp, #7268]
LBB1_170:
	b	LBB1_192
LBB1_171:
	ldr	w8, [sp, #7244]
	cbz	w8, LBB1_191
; %bb.172:
	ldr	w8, [sp, #7232]
	ldr	w9, [sp, #7236]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_174
; %bb.173:
	ldr	w8, [sp, #7256]
	str	w8, [sp, #7264]
	ldr	w8, [sp, #7260]
	str	w8, [sp, #7268]
	b	LBB1_192
LBB1_174:
	b	LBB1_175
LBB1_175:
	ldr	w8, [sp, #7256]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7260]
	ldr	w10, [sp, #7248]
	lsl	w10, w10, #1
	ldr	w11, [sp, #7252]
	str	w8, [sp, #7300]
	str	w9, [sp, #7296]
	str	w10, [sp, #7292]
	str	w11, [sp, #7288]
	ldr	w9, [sp, #7300]
	ldr	w10, [sp, #7292]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_179
; %bb.176:
	ldr	w8, [sp, #7300]
	ldr	w9, [sp, #7292]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_178
; %bb.177:
	ldr	w8, [sp, #7296]
	ldr	w9, [sp, #7288]
	cmp	w8, w9
	cset	w8, lo
LBB1_178:
LBB1_179:                               ; %lt64.exit114
	and	w8, w8, #0x1
	cbz	w8, LBB1_181
; %bb.180:
	ldr	w8, [sp, #7248]
	str	w8, [sp, #7264]
	ldr	w8, [sp, #7252]
	str	w8, [sp, #7268]
	b	LBB1_192
LBB1_181:
	ldr	w8, [sp, #7248]
	lsl	w8, w8, #1
	ldr	w9, [sp, #7252]
	ldr	w10, [sp, #7256]
	lsl	w10, w10, #1
	ldr	w11, [sp, #7260]
	str	w8, [sp, #7284]
	str	w9, [sp, #7280]
	str	w10, [sp, #7276]
	str	w11, [sp, #7272]
	ldr	w9, [sp, #7284]
	ldr	w10, [sp, #7276]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_185
; %bb.182:
	ldr	w8, [sp, #7284]
	ldr	w9, [sp, #7276]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_184
; %bb.183:
	ldr	w8, [sp, #7280]
	ldr	w9, [sp, #7272]
	cmp	w8, w9
	cset	w8, lo
LBB1_184:
LBB1_185:                               ; %lt64.exit113
	and	w8, w8, #0x1
	cbz	w8, LBB1_187
; %bb.186:
	ldr	w8, [sp, #7256]
	str	w8, [sp, #7264]
	ldr	w8, [sp, #7260]
	str	w8, [sp, #7268]
	b	LBB1_192
LBB1_187:
	ldr	w8, [sp, #7256]
	ldr	w9, [sp, #7248]
	cmp	w8, w9
	b.hs	LBB1_189
; %bb.188:
	ldr	w8, [sp, #7256]
	str	w8, [sp, #7264]
	ldr	w8, [sp, #7260]
	str	w8, [sp, #7268]
	b	LBB1_190
LBB1_189:
	ldr	w8, [sp, #7248]
	str	w8, [sp, #7264]
	ldr	w8, [sp, #7252]
	str	w8, [sp, #7268]
LBB1_190:
	b	LBB1_192
LBB1_191:
	ldr	w8, [sp, #7248]
	str	w8, [sp, #7264]
	ldr	w8, [sp, #7252]
	str	w8, [sp, #7268]
LBB1_192:                               ; %propagateFloat64NaN.exit112
	ldr	x8, [sp, #7264]
	str	x8, [sp, #5568]
	b	LBB1_381
LBB1_193:
	ldr	w8, [sp, #5540]
	str	w8, [sp, #7220]
	str	wzr, [sp, #7216]
	str	wzr, [sp, #7212]
	str	wzr, [sp, #7208]
	ldr	w8, [sp, #7208]
	str	w8, [sp, #7228]
	ldr	w8, [sp, #7220]
	ldr	w9, [sp, #7216]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7212]
	add	w8, w8, w9
	str	w8, [sp, #7224]
	ldr	x8, [sp, #7224]
	str	x8, [sp, #5568]
	b	LBB1_381
LBB1_194:
	ldr	w8, [sp, #5532]
	cbnz	w8, LBB1_218
; %bb.195:
	ldr	w8, [sp, #5516]
	ldr	w9, [sp, #5512]
	orr	w8, w8, w9
	cbnz	w8, LBB1_200
; %bb.196:
	ldr	w8, [sp, #5536]
	ldr	w9, [sp, #5524]
	orr	w8, w8, w9
	ldr	w9, [sp, #5520]
	orr	w8, w8, w9
	cbnz	w8, LBB1_199
; %bb.197:
	b	LBB1_198
LBB1_198:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #7204]
	ldr	w8, [sp, #7204]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	str	wzr, [sp, #5464]
	mov	w8, #-524288                    ; =0xfff80000
	str	w8, [sp, #5460]
	ldr	w8, [sp, #5460]
	str	w8, [sp, #5568]
	ldr	w8, [sp, #5464]
	str	w8, [sp, #5572]
	b	LBB1_381
LBB1_199:
	mov	w8, #8                          ; =0x8
	str	w8, [sp, #7200]
	ldr	w8, [sp, #7200]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #5540]
	str	w8, [sp, #7188]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #7184]
	str	wzr, [sp, #7180]
	str	wzr, [sp, #7176]
	ldr	w8, [sp, #7176]
	str	w8, [sp, #7196]
	ldr	w8, [sp, #7188]
	ldr	w9, [sp, #7184]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7180]
	add	w8, w8, w9
	str	w8, [sp, #7192]
	ldr	x8, [sp, #7192]
	str	x8, [sp, #5568]
	b	LBB1_381
LBB1_200:
	ldr	w8, [sp, #5516]
	ldr	w9, [sp, #5512]
	str	w8, [sp, #7124]
	str	w9, [sp, #7120]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1436
	str	x8, [sp, #7112]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1420
	str	x8, [sp, #7104]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1416
	str	x8, [sp, #7096]
	ldr	w8, [sp, #7124]
	cbnz	w8, LBB1_209
; %bb.201:
	ldr	w8, [sp, #7120]
	str	w8, [sp, #7172]
	str	wzr, [sp, #7168]
	ldr	w8, [sp, #7172]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_203
; %bb.202:
	ldr	w8, [sp, #7168]
	add	w8, w8, #16
	str	w8, [sp, #7168]
	ldr	w8, [sp, #7172]
	lsl	w8, w8, #16
	str	w8, [sp, #7172]
LBB1_203:
	ldr	w8, [sp, #7172]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_205
; %bb.204:
	ldr	w8, [sp, #7168]
	add	w8, w8, #8
	str	w8, [sp, #7168]
	ldr	w8, [sp, #7172]
	lsl	w8, w8, #8
	str	w8, [sp, #7172]
LBB1_205:                               ; %countLeadingZeros32.exit111
	ldr	w8, [sp, #7172]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #7168]
	add	w8, w9, w8
	str	w8, [sp, #7168]
	ldr	w8, [sp, #7168]
	sub	w8, w8, #11
	str	w8, [sp, #7092]
	ldr	w8, [sp, #7092]
	tbz	w8, #31, LBB1_207
; %bb.206:
	ldr	w8, [sp, #7120]
	ldr	w9, [sp, #7092]
	neg	w9, w9
	lsr	w8, w8, w9
	ldr	x9, [sp, #7104]
	str	w8, [x9]
	ldr	w8, [sp, #7120]
	ldr	w9, [sp, #7092]
	and	w9, w9, #0x1f
	lsl	w8, w8, w9
	ldr	x9, [sp, #7096]
	str	w8, [x9]
	b	LBB1_208
LBB1_207:
	ldr	w8, [sp, #7120]
	ldr	w9, [sp, #7092]
	lsl	w8, w8, w9
	ldr	x9, [sp, #7104]
	str	w8, [x9]
	ldr	x8, [sp, #7096]
	str	wzr, [x8]
LBB1_208:
	ldr	w8, [sp, #7092]
	neg	w8, w8
	sub	w8, w8, #31
	ldr	x9, [sp, #7112]
	str	w8, [x9]
	b	LBB1_217
LBB1_209:
	ldr	w8, [sp, #7124]
	str	w8, [sp, #7164]
	str	wzr, [sp, #7160]
	ldr	w8, [sp, #7164]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_211
; %bb.210:
	ldr	w8, [sp, #7160]
	add	w8, w8, #16
	str	w8, [sp, #7160]
	ldr	w8, [sp, #7164]
	lsl	w8, w8, #16
	str	w8, [sp, #7164]
LBB1_211:
	ldr	w8, [sp, #7164]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_213
; %bb.212:
	ldr	w8, [sp, #7160]
	add	w8, w8, #8
	str	w8, [sp, #7160]
	ldr	w8, [sp, #7164]
	lsl	w8, w8, #8
	str	w8, [sp, #7164]
LBB1_213:                               ; %countLeadingZeros32.exit110
	ldr	w8, [sp, #7164]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #7160]
	add	w8, w9, w8
	str	w8, [sp, #7160]
	ldr	w8, [sp, #7160]
	sub	w8, w8, #11
	str	w8, [sp, #7092]
	ldr	w8, [sp, #7124]
	ldr	w9, [sp, #7120]
	ldr	w10, [sp, #7092]
	ldr	x11, [sp, #7104]
	ldr	x12, [sp, #7096]
	str	w8, [sp, #7156]
	str	w9, [sp, #7152]
	str	w10, [sp, #7148]
	str	x11, [sp, #7136]
	str	x12, [sp, #7128]
	ldr	w8, [sp, #7152]
	ldr	w9, [sp, #7148]
	lsl	w8, w8, w9
	ldr	x9, [sp, #7128]
	str	w8, [x9]
	ldr	w8, [sp, #7148]
	cbnz	w8, LBB1_215
; %bb.214:
	ldr	w8, [sp, #7156]
	b	LBB1_216
LBB1_215:
	ldr	w8, [sp, #7156]
	ldr	w9, [sp, #7148]
	lsl	w8, w8, w9
	ldr	w9, [sp, #7152]
	ldr	w10, [sp, #7148]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_216:                               ; %shortShift64Left.exit109
	ldr	x9, [sp, #7136]
	str	w8, [x9]
	ldr	w8, [sp, #7092]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #7112]
	str	w8, [x9]
LBB1_217:                               ; %normalizeFloat64Subnormal.exit108
	b	LBB1_218
LBB1_218:
	ldr	w8, [sp, #5536]
	cbnz	w8, LBB1_239
; %bb.219:
	ldr	w8, [sp, #5524]
	ldr	w9, [sp, #5520]
	orr	w8, w8, w9
	cbnz	w8, LBB1_221
; %bb.220:
	ldr	w8, [sp, #5540]
	str	w8, [sp, #7080]
	str	wzr, [sp, #7076]
	str	wzr, [sp, #7072]
	str	wzr, [sp, #7068]
	ldr	w8, [sp, #7068]
	str	w8, [sp, #7088]
	ldr	w8, [sp, #7080]
	ldr	w9, [sp, #7076]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #7072]
	add	w8, w8, w9
	str	w8, [sp, #7084]
	ldr	x8, [x19, #6816]
	str	x8, [sp, #5568]
	b	LBB1_381
LBB1_221:
	ldr	w8, [sp, #5524]
	ldr	w9, [sp, #5520]
	str	w8, [sp, #7020]
	str	w9, [sp, #7016]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1440
	str	x8, [sp, #7008]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1428
	str	x8, [sp, #7000]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1424
	str	x8, [sp, #6992]
	ldr	w8, [sp, #7020]
	cbnz	w8, LBB1_230
; %bb.222:
	ldr	w8, [sp, #7016]
	str	w8, [sp, #7064]
	str	wzr, [sp, #7060]
	ldr	w8, [sp, #7064]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_224
; %bb.223:
	ldr	w8, [sp, #7060]
	add	w8, w8, #16
	str	w8, [sp, #7060]
	ldr	w8, [sp, #7064]
	lsl	w8, w8, #16
	str	w8, [sp, #7064]
LBB1_224:
	ldr	w8, [sp, #7064]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_226
; %bb.225:
	ldr	w8, [sp, #7060]
	add	w8, w8, #8
	str	w8, [sp, #7060]
	ldr	w8, [sp, #7064]
	lsl	w8, w8, #8
	str	w8, [sp, #7064]
LBB1_226:                               ; %countLeadingZeros32.exit107
	ldr	w8, [sp, #7064]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #7060]
	add	w8, w9, w8
	str	w8, [sp, #7060]
	ldr	w8, [sp, #7060]
	sub	w8, w8, #11
	str	w8, [sp, #6988]
	ldr	w8, [sp, #6988]
	tbz	w8, #31, LBB1_228
; %bb.227:
	ldr	w8, [sp, #7016]
	ldr	w9, [sp, #6988]
	neg	w9, w9
	lsr	w8, w8, w9
	ldr	x9, [sp, #7000]
	str	w8, [x9]
	ldr	w8, [sp, #7016]
	ldr	w9, [sp, #6988]
	and	w9, w9, #0x1f
	lsl	w8, w8, w9
	ldr	x9, [sp, #6992]
	str	w8, [x9]
	b	LBB1_229
LBB1_228:
	ldr	w8, [sp, #7016]
	ldr	w9, [sp, #6988]
	lsl	w8, w8, w9
	ldr	x9, [sp, #7000]
	str	w8, [x9]
	ldr	x8, [sp, #6992]
	str	wzr, [x8]
LBB1_229:
	ldr	w8, [sp, #6988]
	neg	w8, w8
	sub	w8, w8, #31
	ldr	x9, [sp, #7008]
	str	w8, [x9]
	b	LBB1_238
LBB1_230:
	ldr	w8, [sp, #7020]
	str	w8, [sp, #7056]
	str	wzr, [sp, #7052]
	ldr	w8, [sp, #7056]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_232
; %bb.231:
	ldr	w8, [sp, #7052]
	add	w8, w8, #16
	str	w8, [sp, #7052]
	ldr	w8, [sp, #7056]
	lsl	w8, w8, #16
	str	w8, [sp, #7056]
LBB1_232:
	ldr	w8, [sp, #7056]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_234
; %bb.233:
	ldr	w8, [sp, #7052]
	add	w8, w8, #8
	str	w8, [sp, #7052]
	ldr	w8, [sp, #7056]
	lsl	w8, w8, #8
	str	w8, [sp, #7056]
LBB1_234:                               ; %countLeadingZeros32.exit106
	ldr	w8, [sp, #7056]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #7052]
	add	w8, w9, w8
	str	w8, [sp, #7052]
	ldr	w8, [sp, #7052]
	sub	w8, w8, #11
	str	w8, [sp, #6988]
	ldr	w8, [sp, #7020]
	ldr	w9, [sp, #7016]
	ldr	w10, [sp, #6988]
	ldr	x11, [sp, #7000]
	ldr	x12, [sp, #6992]
	str	w8, [sp, #7048]
	str	w9, [sp, #7044]
	str	w10, [sp, #7040]
	str	x11, [sp, #7032]
	str	x12, [sp, #7024]
	ldr	w8, [sp, #7044]
	ldr	w9, [sp, #7040]
	lsl	w8, w8, w9
	ldr	x9, [sp, #7024]
	str	w8, [x9]
	ldr	w8, [sp, #7040]
	cbnz	w8, LBB1_236
; %bb.235:
	ldr	w8, [sp, #7048]
	b	LBB1_237
LBB1_236:
	ldr	w8, [sp, #7048]
	ldr	w9, [sp, #7040]
	lsl	w8, w8, w9
	ldr	w9, [sp, #7044]
	ldr	w10, [sp, #7040]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_237:                               ; %shortShift64Left.exit105
	ldr	x9, [sp, #7032]
	str	w8, [x9]
	ldr	w8, [sp, #6988]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #7008]
	str	w8, [x9]
LBB1_238:                               ; %normalizeFloat64Subnormal.exit104
	b	LBB1_239
LBB1_239:
	ldr	w8, [sp, #5536]
	ldr	w9, [sp, #5532]
	sub	w8, w8, w9
	add	w8, w8, #1021
	str	w8, [sp, #5528]
	ldr	w8, [sp, #5524]
	orr	w8, w8, #0x100000
	ldr	w9, [sp, #5520]
	str	w8, [sp, #6984]
	str	w9, [sp, #6980]
	mov	w8, #11                         ; =0xb
	str	w8, [sp, #6976]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1428
	str	x8, [sp, #6968]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1424
	str	x8, [sp, #6960]
	ldr	w8, [sp, #6980]
	ldr	w9, [sp, #6976]
	lsl	w8, w8, w9
	ldr	x9, [sp, #6960]
	str	w8, [x9]
	ldr	w8, [sp, #6976]
	cbnz	w8, LBB1_241
; %bb.240:
	ldr	w8, [sp, #6984]
	b	LBB1_242
LBB1_241:
	ldr	w8, [sp, #6984]
	ldr	w9, [sp, #6976]
	lsl	w8, w8, w9
	ldr	w9, [sp, #6980]
	ldr	w10, [sp, #6976]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_242:                               ; %shortShift64Left.exit103
	ldr	x9, [sp, #6968]
	str	w8, [x9]
	ldr	w8, [sp, #5516]
	orr	w8, w8, #0x100000
	ldr	w9, [sp, #5512]
	str	w8, [sp, #6956]
	str	w9, [sp, #6952]
	mov	w8, #11                         ; =0xb
	str	w8, [sp, #6948]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1420
	str	x8, [sp, #6936]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1416
	str	x8, [sp, #6928]
	ldr	w8, [sp, #6952]
	ldr	w9, [sp, #6948]
	lsl	w8, w8, w9
	ldr	x9, [sp, #6928]
	str	w8, [x9]
	ldr	w8, [sp, #6948]
	cbnz	w8, LBB1_244
; %bb.243:
	ldr	w8, [sp, #6956]
	b	LBB1_245
LBB1_244:
	ldr	w8, [sp, #6956]
	ldr	w9, [sp, #6948]
	lsl	w8, w8, w9
	ldr	w9, [sp, #6952]
	ldr	w10, [sp, #6948]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_245:                               ; %shortShift64Left.exit102
	ldr	x9, [sp, #6936]
	str	w8, [x9]
	ldr	w8, [sp, #5516]
	ldr	w9, [sp, #5512]
	ldr	w10, [sp, #5524]
	ldr	w11, [sp, #5520]
	str	w8, [sp, #6924]
	str	w9, [sp, #6920]
	str	w10, [sp, #6916]
	str	w11, [sp, #6912]
	ldr	w9, [sp, #6924]
	ldr	w10, [sp, #6916]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_249
; %bb.246:
	ldr	w8, [sp, #6924]
	ldr	w9, [sp, #6916]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_248
; %bb.247:
	ldr	w8, [sp, #6920]
	ldr	w9, [sp, #6912]
	cmp	w8, w9
	cset	w8, ls
LBB1_248:
LBB1_249:                               ; %le64.exit101
	and	w8, w8, #0x1
	cbz	w8, LBB1_260
; %bb.250:
	ldr	w8, [sp, #5524]
	ldr	w9, [sp, #5520]
	str	w8, [sp, #6908]
	str	w9, [sp, #6904]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #6900]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1428
	str	x8, [sp, #6888]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1424
	str	x8, [sp, #6880]
	ldr	w8, [sp, #6900]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #6868]
	ldr	w8, [sp, #6900]
	cbnz	w8, LBB1_252
; %bb.251:
	ldr	w8, [sp, #6904]
	str	w8, [sp, #6872]
	ldr	w8, [sp, #6908]
	str	w8, [sp, #6876]
	b	LBB1_259
LBB1_252:
	ldr	w8, [sp, #6900]
	cmp	w8, #32
	b.ge	LBB1_254
; %bb.253:
	ldr	w8, [sp, #6908]
	ldr	w9, [sp, #6868]
	lsl	w8, w8, w9
	ldr	w9, [sp, #6904]
	ldr	w10, [sp, #6900]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #6872]
	ldr	w8, [sp, #6908]
	ldr	w9, [sp, #6900]
	lsr	w8, w8, w9
	str	w8, [sp, #6876]
	b	LBB1_258
LBB1_254:
	ldr	w8, [sp, #6900]
	cmp	w8, #64
	b.ge	LBB1_256
; %bb.255:
	ldr	w8, [sp, #6908]
	ldr	w9, [sp, #6900]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	b	LBB1_257
LBB1_256:
	mov	w8, #0                          ; =0x0
	b	LBB1_257
LBB1_257:
	str	w8, [sp, #6872]
	str	wzr, [sp, #6876]
LBB1_258:
	b	LBB1_259
LBB1_259:                               ; %shift64Right.exit100
	ldr	w8, [sp, #6872]
	ldr	x9, [sp, #6880]
	str	w8, [x9]
	ldr	w8, [sp, #6876]
	ldr	x9, [sp, #6888]
	str	w8, [x9]
	ldr	w8, [sp, #5528]
	add	w8, w8, #1
	str	w8, [sp, #5528]
LBB1_260:
	ldr	w8, [sp, #5524]
	ldr	w9, [sp, #5520]
	ldr	w10, [sp, #5516]
	str	w8, [sp, #6740]
	str	w9, [sp, #6736]
	str	w10, [sp, #6732]
	ldr	w8, [sp, #6732]
	ldr	w9, [sp, #6740]
	cmp	w8, w9
	b.hi	LBB1_262
; %bb.261:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #6744]
	b	LBB1_272
LBB1_262:
	ldr	w8, [sp, #6732]
	lsr	w8, w8, #16
	str	w8, [sp, #6728]
	ldr	w8, [sp, #6728]
	lsl	w8, w8, #16
	ldr	w9, [sp, #6740]
	cmp	w8, w9
	b.hi	LBB1_264
; %bb.263:
	mov	w8, #-65536                     ; =0xffff0000
	b	LBB1_265
LBB1_264:
	ldr	w8, [sp, #6740]
	ldr	w9, [sp, #6728]
	udiv	w8, w8, w9
	lsl	w8, w8, #16
LBB1_265:
	str	w8, [sp, #6704]
	ldr	w8, [sp, #6732]
	ldr	w9, [sp, #6704]
	str	w8, [sp, #6864]
	str	w9, [sp, #6860]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2616
	str	x8, [sp, #6848]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2612
	str	x8, [sp, #6840]
	ldr	w8, [sp, #6864]
	strh	w8, [sp, #6836]
	ldr	w8, [sp, #6864]
	lsr	w8, w8, #16
	strh	w8, [sp, #6838]
	ldr	w8, [sp, #6860]
	strh	w8, [sp, #6832]
	ldr	w8, [sp, #6860]
	lsr	w8, w8, #16
	strh	w8, [sp, #6834]
	ldrh	w8, [sp, #6836]
	ldrh	w9, [sp, #6832]
	mul	w8, w8, w9
	str	w8, [sp, #6816]
	ldrh	w8, [sp, #6836]
	ldrh	w9, [sp, #6834]
	mul	w8, w8, w9
	str	w8, [sp, #6824]
	ldrh	w8, [sp, #6838]
	ldrh	w9, [sp, #6832]
	mul	w8, w8, w9
	str	w8, [sp, #6820]
	ldrh	w8, [sp, #6838]
	ldrh	w9, [sp, #6834]
	mul	w8, w8, w9
	str	w8, [sp, #6828]
	ldr	w8, [sp, #6820]
	ldr	w9, [sp, #6824]
	add	w8, w9, w8
	str	w8, [sp, #6824]
	ldr	w8, [sp, #6824]
	ldr	w9, [sp, #6820]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6824]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #6828]
	add	w8, w9, w8
	str	w8, [sp, #6828]
	ldr	w8, [sp, #6824]
	lsl	w8, w8, #16
	str	w8, [sp, #6824]
	ldr	w8, [sp, #6824]
	ldr	w9, [sp, #6816]
	add	w8, w9, w8
	str	w8, [sp, #6816]
	ldr	w8, [sp, #6816]
	ldr	w9, [sp, #6824]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6828]
	add	w8, w9, w8
	str	w8, [sp, #6828]
	ldr	w8, [sp, #6816]
	ldr	x9, [sp, #6840]
	str	w8, [x9]
	ldr	w8, [sp, #6828]
	ldr	x9, [sp, #6848]
	str	w8, [x9]
	ldr	w8, [sp, #6740]
	ldr	w9, [sp, #6736]
	ldr	w10, [sp, #6712]
	ldr	w11, [sp, #6708]
	str	w8, [sp, #6812]
	str	w9, [sp, #6808]
	str	w10, [sp, #6804]
	str	w11, [sp, #6800]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2624
	str	x8, [sp, #6792]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2620
	str	x8, [sp, #6784]
	ldr	w8, [sp, #6808]
	ldr	w9, [sp, #6800]
	sub	w8, w8, w9
	ldr	x9, [sp, #6784]
	str	w8, [x9]
	ldr	w8, [sp, #6812]
	ldr	w9, [sp, #6804]
	sub	w8, w8, w9
	ldr	w9, [sp, #6808]
	ldr	w10, [sp, #6800]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	sub	w8, w8, w9
	ldr	x9, [sp, #6792]
	str	w8, [x9]
LBB1_266:                               ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #6720]
	tbz	w8, #31, LBB1_268
; %bb.267:                              ;   in Loop: Header=BB1_266 Depth=1
	ldr	w8, [sp, #6704]
	sub	w8, w8, #16, lsl #12            ; =65536
	str	w8, [sp, #6704]
	ldr	w8, [sp, #6732]
	lsl	w8, w8, #16
	str	w8, [sp, #6724]
	ldr	w8, [sp, #6720]
	ldr	w9, [sp, #6716]
	ldr	w10, [sp, #6728]
	ldr	w11, [sp, #6724]
	str	w8, [sp, #6780]
	str	w9, [sp, #6776]
	str	w10, [sp, #6772]
	str	w11, [sp, #6768]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2624
	str	x8, [sp, #6760]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2620
	str	x8, [sp, #6752]
	ldr	w8, [sp, #6776]
	ldr	w9, [sp, #6768]
	add	w8, w8, w9
	str	w8, [sp, #6748]
	ldr	w8, [sp, #6748]
	ldr	x9, [sp, #6752]
	str	w8, [x9]
	ldr	w8, [sp, #6780]
	ldr	w9, [sp, #6772]
	add	w8, w8, w9
	ldr	w9, [sp, #6748]
	ldr	w10, [sp, #6776]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #6760]
	str	w8, [x9]
	b	LBB1_266
LBB1_268:
	ldr	w8, [sp, #6720]
	ldr	w9, [sp, #6716]
	lsr	w9, w9, #16
	orr	w8, w9, w8, lsl #16
	str	w8, [sp, #6720]
	ldr	w8, [sp, #6728]
	lsl	w8, w8, #16
	ldr	w9, [sp, #6720]
	cmp	w8, w9
	b.hi	LBB1_270
; %bb.269:
	mov	w8, #65535                      ; =0xffff
	b	LBB1_271
LBB1_270:
	ldr	w8, [sp, #6720]
	ldr	w9, [sp, #6728]
	udiv	w8, w8, w9
LBB1_271:
	ldr	w9, [sp, #6704]
	orr	w8, w9, w8
	str	w8, [sp, #6704]
	ldr	w8, [sp, #6704]
	str	w8, [sp, #6744]
LBB1_272:                               ; %estimateDiv64To32.exit99
	ldr	w8, [sp, #6744]
	str	w8, [sp, #5508]
	ldr	w8, [sp, #5516]
	ldr	w9, [sp, #5512]
	ldr	w10, [sp, #5508]
	str	w8, [sp, #6568]
	str	w9, [sp, #6564]
	str	w10, [sp, #6560]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1384
	str	x8, [sp, #6552]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1380
	str	x8, [sp, #6544]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1376
	str	x8, [sp, #6536]
	ldr	w8, [sp, #6564]
	ldr	w9, [sp, #6560]
	str	w8, [sp, #6700]
	str	w9, [sp, #6696]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2432
	str	x8, [sp, #6688]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2428
	str	x8, [sp, #6680]
	ldr	w8, [sp, #6700]
	strh	w8, [sp, #6676]
	ldr	w8, [sp, #6700]
	lsr	w8, w8, #16
	strh	w8, [sp, #6678]
	ldr	w8, [sp, #6696]
	strh	w8, [sp, #6672]
	ldr	w8, [sp, #6696]
	lsr	w8, w8, #16
	strh	w8, [sp, #6674]
	ldrh	w8, [sp, #6676]
	ldrh	w9, [sp, #6672]
	mul	w8, w8, w9
	str	w8, [sp, #6656]
	ldrh	w8, [sp, #6676]
	ldrh	w9, [sp, #6674]
	mul	w8, w8, w9
	str	w8, [sp, #6664]
	ldrh	w8, [sp, #6678]
	ldrh	w9, [sp, #6672]
	mul	w8, w8, w9
	str	w8, [sp, #6660]
	ldrh	w8, [sp, #6678]
	ldrh	w9, [sp, #6674]
	mul	w8, w8, w9
	str	w8, [sp, #6668]
	ldr	w8, [sp, #6660]
	ldr	w9, [sp, #6664]
	add	w8, w9, w8
	str	w8, [sp, #6664]
	ldr	w8, [sp, #6664]
	ldr	w9, [sp, #6660]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6664]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #6668]
	add	w8, w9, w8
	str	w8, [sp, #6668]
	ldr	w8, [sp, #6664]
	lsl	w8, w8, #16
	str	w8, [sp, #6664]
	ldr	w8, [sp, #6664]
	ldr	w9, [sp, #6656]
	add	w8, w9, w8
	str	w8, [sp, #6656]
	ldr	w8, [sp, #6656]
	ldr	w9, [sp, #6664]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6668]
	add	w8, w9, w8
	str	w8, [sp, #6668]
	ldr	w8, [sp, #6656]
	ldr	x9, [sp, #6680]
	str	w8, [x9]
	ldr	w8, [sp, #6668]
	ldr	x9, [sp, #6688]
	str	w8, [x9]
	ldr	w8, [sp, #6568]
	ldr	w9, [sp, #6560]
	str	w8, [sp, #6652]
	str	w9, [sp, #6648]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2436
	str	x8, [sp, #6640]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2424
	str	x8, [sp, #6632]
	ldr	w8, [sp, #6652]
	strh	w8, [sp, #6628]
	ldr	w8, [sp, #6652]
	lsr	w8, w8, #16
	strh	w8, [sp, #6630]
	ldr	w8, [sp, #6648]
	strh	w8, [sp, #6624]
	ldr	w8, [sp, #6648]
	lsr	w8, w8, #16
	strh	w8, [sp, #6626]
	ldrh	w8, [sp, #6628]
	ldrh	w9, [sp, #6624]
	mul	w8, w8, w9
	str	w8, [sp, #6608]
	ldrh	w8, [sp, #6628]
	ldrh	w9, [sp, #6626]
	mul	w8, w8, w9
	str	w8, [sp, #6616]
	ldrh	w8, [sp, #6630]
	ldrh	w9, [sp, #6624]
	mul	w8, w8, w9
	str	w8, [sp, #6612]
	ldrh	w8, [sp, #6630]
	ldrh	w9, [sp, #6626]
	mul	w8, w8, w9
	str	w8, [sp, #6620]
	ldr	w8, [sp, #6612]
	ldr	w9, [sp, #6616]
	add	w8, w9, w8
	str	w8, [sp, #6616]
	ldr	w8, [sp, #6616]
	ldr	w9, [sp, #6612]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6616]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #6620]
	add	w8, w9, w8
	str	w8, [sp, #6620]
	ldr	w8, [sp, #6616]
	lsl	w8, w8, #16
	str	w8, [sp, #6616]
	ldr	w8, [sp, #6616]
	ldr	w9, [sp, #6608]
	add	w8, w9, w8
	str	w8, [sp, #6608]
	ldr	w8, [sp, #6608]
	ldr	w9, [sp, #6616]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6620]
	add	w8, w9, w8
	str	w8, [sp, #6620]
	ldr	w8, [sp, #6608]
	ldr	x9, [sp, #6632]
	str	w8, [x9]
	ldr	w8, [sp, #6620]
	ldr	x9, [sp, #6640]
	str	w8, [x9]
	ldr	w8, [sp, #6532]
	ldr	w9, [sp, #6520]
	ldr	w10, [sp, #6528]
	str	w8, [sp, #6604]
	str	w9, [sp, #6600]
	str	wzr, [sp, #6596]
	str	w10, [sp, #6592]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2436
	str	x8, [sp, #6584]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2432
	str	x8, [sp, #6576]
	ldr	w8, [sp, #6600]
	ldr	w9, [sp, #6592]
	add	w8, w8, w9
	str	w8, [sp, #6572]
	ldr	w8, [sp, #6572]
	ldr	x9, [sp, #6576]
	str	w8, [x9]
	ldr	w8, [sp, #6604]
	ldr	w9, [sp, #6596]
	add	w8, w8, w9
	ldr	w9, [sp, #6572]
	ldr	w10, [sp, #6600]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #6584]
	str	w8, [x9]
	ldr	w8, [sp, #6524]
	ldr	x9, [sp, #6536]
	str	w8, [x9]
	ldr	w8, [sp, #6528]
	ldr	x9, [sp, #6544]
	str	w8, [x9]
	ldr	w8, [sp, #6532]
	ldr	x9, [sp, #6552]
	str	w8, [x9]
	ldr	w8, [sp, #5524]
	ldr	w9, [sp, #5520]
	ldr	w10, [sp, #5480]
	ldr	w11, [sp, #5476]
	ldr	w12, [sp, #5472]
	str	w8, [sp, #6516]
	str	w9, [sp, #6512]
	str	wzr, [sp, #6508]
	str	w10, [sp, #6504]
	str	w11, [sp, #6500]
	str	w12, [sp, #6496]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1400
	str	x8, [sp, #6488]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1396
	str	x8, [sp, #6480]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1392
	str	x8, [sp, #6472]
	ldr	w8, [sp, #6508]
	ldr	w9, [sp, #6496]
	sub	w8, w8, w9
	str	w8, [sp, #6460]
	ldr	w8, [sp, #6508]
	ldr	w9, [sp, #6496]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6452]
	ldr	w8, [sp, #6512]
	ldr	w9, [sp, #6500]
	sub	w8, w8, w9
	str	w8, [sp, #6464]
	ldr	w8, [sp, #6512]
	ldr	w9, [sp, #6500]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6456]
	ldr	w8, [sp, #6516]
	ldr	w9, [sp, #6504]
	sub	w8, w8, w9
	str	w8, [sp, #6468]
	ldr	w8, [sp, #6464]
	ldr	w9, [sp, #6452]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6468]
	sub	w8, w9, w8
	str	w8, [sp, #6468]
	ldr	w8, [sp, #6452]
	ldr	w9, [sp, #6464]
	sub	w8, w9, w8
	str	w8, [sp, #6464]
	ldr	w8, [sp, #6456]
	ldr	w9, [sp, #6468]
	sub	w8, w9, w8
	str	w8, [sp, #6468]
	ldr	w8, [sp, #6460]
	ldr	x9, [sp, #6472]
	str	w8, [x9]
	ldr	w8, [sp, #6464]
	ldr	x9, [sp, #6480]
	str	w8, [x9]
	ldr	w8, [sp, #6468]
	ldr	x9, [sp, #6488]
	str	w8, [x9]
LBB1_273:                               ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #5496]
	tbz	w8, #31, LBB1_275
; %bb.274:                              ;   in Loop: Header=BB1_273 Depth=1
	ldr	w8, [sp, #5508]
	sub	w8, w8, #1
	str	w8, [sp, #5508]
	ldr	w8, [sp, #5496]
	ldr	w9, [sp, #5492]
	ldr	w10, [sp, #5488]
	ldr	w11, [sp, #5516]
	ldr	w12, [sp, #5512]
	str	w8, [sp, #6448]
	str	w9, [sp, #6444]
	str	w10, [sp, #6440]
	str	wzr, [sp, #6436]
	str	w11, [sp, #6432]
	str	w12, [sp, #6428]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1400
	str	x8, [sp, #6416]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1396
	str	x8, [sp, #6408]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1392
	str	x8, [sp, #6400]
	ldr	w8, [sp, #6440]
	ldr	w9, [sp, #6428]
	add	w8, w8, w9
	str	w8, [sp, #6388]
	ldr	w8, [sp, #6388]
	ldr	w9, [sp, #6440]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6380]
	ldr	w8, [sp, #6444]
	ldr	w9, [sp, #6432]
	add	w8, w8, w9
	str	w8, [sp, #6392]
	ldr	w8, [sp, #6392]
	ldr	w9, [sp, #6444]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #6384]
	ldr	w8, [sp, #6448]
	ldr	w9, [sp, #6436]
	add	w8, w8, w9
	str	w8, [sp, #6396]
	ldr	w8, [sp, #6380]
	ldr	w9, [sp, #6392]
	add	w8, w9, w8
	str	w8, [sp, #6392]
	ldr	w8, [sp, #6392]
	ldr	w9, [sp, #6380]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6396]
	add	w8, w9, w8
	str	w8, [sp, #6396]
	ldr	w8, [sp, #6384]
	ldr	w9, [sp, #6396]
	add	w8, w9, w8
	str	w8, [sp, #6396]
	ldr	w8, [sp, #6388]
	ldr	x9, [sp, #6400]
	str	w8, [x9]
	ldr	w8, [sp, #6392]
	ldr	x9, [sp, #6408]
	str	w8, [x9]
	ldr	w8, [sp, #6396]
	ldr	x9, [sp, #6416]
	str	w8, [x9]
	b	LBB1_273
LBB1_275:
	ldr	w8, [sp, #5492]
	ldr	w9, [sp, #5488]
	ldr	w10, [sp, #5516]
	str	w8, [sp, #6252]
	str	w9, [sp, #6248]
	str	w10, [sp, #6244]
	ldr	w8, [sp, #6244]
	ldr	w9, [sp, #6252]
	cmp	w8, w9
	b.hi	LBB1_277
; %bb.276:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #6256]
	b	LBB1_287
LBB1_277:
	ldr	w8, [sp, #6244]
	lsr	w8, w8, #16
	str	w8, [sp, #6240]
	ldr	w8, [sp, #6240]
	lsl	w8, w8, #16
	ldr	w9, [sp, #6252]
	cmp	w8, w9
	b.hi	LBB1_279
; %bb.278:
	mov	w8, #-65536                     ; =0xffff0000
	b	LBB1_280
LBB1_279:
	ldr	w8, [sp, #6252]
	ldr	w9, [sp, #6240]
	udiv	w8, w8, w9
	lsl	w8, w8, #16
LBB1_280:
	str	w8, [sp, #6216]
	ldr	w8, [sp, #6244]
	ldr	w9, [sp, #6216]
	str	w8, [sp, #6376]
	str	w9, [sp, #6372]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2128
	str	x8, [sp, #6360]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2124
	str	x8, [sp, #6352]
	ldr	w8, [sp, #6376]
	strh	w8, [sp, #6348]
	ldr	w8, [sp, #6376]
	lsr	w8, w8, #16
	strh	w8, [sp, #6350]
	ldr	w8, [sp, #6372]
	strh	w8, [sp, #6344]
	ldr	w8, [sp, #6372]
	lsr	w8, w8, #16
	strh	w8, [sp, #6346]
	ldrh	w8, [sp, #6348]
	ldrh	w9, [sp, #6344]
	mul	w8, w8, w9
	str	w8, [sp, #6328]
	ldrh	w8, [sp, #6348]
	ldrh	w9, [sp, #6346]
	mul	w8, w8, w9
	str	w8, [sp, #6336]
	ldrh	w8, [sp, #6350]
	ldrh	w9, [sp, #6344]
	mul	w8, w8, w9
	str	w8, [sp, #6332]
	ldrh	w8, [sp, #6350]
	ldrh	w9, [sp, #6346]
	mul	w8, w8, w9
	str	w8, [sp, #6340]
	ldr	w8, [sp, #6332]
	ldr	w9, [sp, #6336]
	add	w8, w9, w8
	str	w8, [sp, #6336]
	ldr	w8, [sp, #6336]
	ldr	w9, [sp, #6332]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6336]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #6340]
	add	w8, w9, w8
	str	w8, [sp, #6340]
	ldr	w8, [sp, #6336]
	lsl	w8, w8, #16
	str	w8, [sp, #6336]
	ldr	w8, [sp, #6336]
	ldr	w9, [sp, #6328]
	add	w8, w9, w8
	str	w8, [sp, #6328]
	ldr	w8, [sp, #6328]
	ldr	w9, [sp, #6336]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6340]
	add	w8, w9, w8
	str	w8, [sp, #6340]
	ldr	w8, [sp, #6328]
	ldr	x9, [sp, #6352]
	str	w8, [x9]
	ldr	w8, [sp, #6340]
	ldr	x9, [sp, #6360]
	str	w8, [x9]
	ldr	w8, [sp, #6252]
	ldr	w9, [sp, #6248]
	ldr	w10, [sp, #6224]
	ldr	w11, [sp, #6220]
	str	w8, [sp, #6324]
	str	w9, [sp, #6320]
	str	w10, [sp, #6316]
	str	w11, [sp, #6312]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2136
	str	x8, [sp, #6304]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2132
	str	x8, [sp, #6296]
	ldr	w8, [sp, #6320]
	ldr	w9, [sp, #6312]
	sub	w8, w8, w9
	ldr	x9, [sp, #6296]
	str	w8, [x9]
	ldr	w8, [sp, #6324]
	ldr	w9, [sp, #6316]
	sub	w8, w8, w9
	ldr	w9, [sp, #6320]
	ldr	w10, [sp, #6312]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	sub	w8, w8, w9
	ldr	x9, [sp, #6304]
	str	w8, [x9]
LBB1_281:                               ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #6232]
	tbz	w8, #31, LBB1_283
; %bb.282:                              ;   in Loop: Header=BB1_281 Depth=1
	ldr	w8, [sp, #6216]
	sub	w8, w8, #16, lsl #12            ; =65536
	str	w8, [sp, #6216]
	ldr	w8, [sp, #6244]
	lsl	w8, w8, #16
	str	w8, [sp, #6236]
	ldr	w8, [sp, #6232]
	ldr	w9, [sp, #6228]
	ldr	w10, [sp, #6240]
	ldr	w11, [sp, #6236]
	str	w8, [sp, #6292]
	str	w9, [sp, #6288]
	str	w10, [sp, #6284]
	str	w11, [sp, #6280]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2136
	str	x8, [sp, #6272]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #2132
	str	x8, [sp, #6264]
	ldr	w8, [sp, #6288]
	ldr	w9, [sp, #6280]
	add	w8, w8, w9
	str	w8, [sp, #6260]
	ldr	w8, [sp, #6260]
	ldr	x9, [sp, #6264]
	str	w8, [x9]
	ldr	w8, [sp, #6292]
	ldr	w9, [sp, #6284]
	add	w8, w8, w9
	ldr	w9, [sp, #6260]
	ldr	w10, [sp, #6288]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #6272]
	str	w8, [x9]
	b	LBB1_281
LBB1_283:
	ldr	w8, [sp, #6232]
	ldr	w9, [sp, #6228]
	lsr	w9, w9, #16
	orr	w8, w9, w8, lsl #16
	str	w8, [sp, #6232]
	ldr	w8, [sp, #6240]
	lsl	w8, w8, #16
	ldr	w9, [sp, #6232]
	cmp	w8, w9
	b.hi	LBB1_285
; %bb.284:
	mov	w8, #65535                      ; =0xffff
	b	LBB1_286
LBB1_285:
	ldr	w8, [sp, #6232]
	ldr	w9, [sp, #6240]
	udiv	w8, w8, w9
LBB1_286:
	ldr	w9, [sp, #6216]
	orr	w8, w9, w8
	str	w8, [sp, #6216]
	ldr	w8, [sp, #6216]
	str	w8, [sp, #6256]
LBB1_287:                               ; %estimateDiv64To32.exit98
	ldr	w8, [sp, #6256]
	str	w8, [sp, #5504]
	ldr	w8, [sp, #5504]
	and	w8, w8, #0x3ff
	cmp	w8, #4
	b.hi	LBB1_292
; %bb.288:
	ldr	w8, [sp, #5516]
	ldr	w9, [sp, #5512]
	ldr	w10, [sp, #5504]
	str	w8, [sp, #6080]
	str	w9, [sp, #6076]
	str	w10, [sp, #6072]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1380
	str	x8, [sp, #6064]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1376
	str	x8, [sp, #6056]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1372
	str	x8, [sp, #6048]
	ldr	w8, [sp, #6076]
	ldr	w9, [sp, #6072]
	str	w8, [sp, #6212]
	str	w9, [sp, #6208]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1944
	str	x8, [sp, #6200]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1940
	str	x8, [sp, #6192]
	ldr	w8, [sp, #6212]
	strh	w8, [sp, #6188]
	ldr	w8, [sp, #6212]
	lsr	w8, w8, #16
	strh	w8, [sp, #6190]
	ldr	w8, [sp, #6208]
	strh	w8, [sp, #6184]
	ldr	w8, [sp, #6208]
	lsr	w8, w8, #16
	strh	w8, [sp, #6186]
	ldrh	w8, [sp, #6188]
	ldrh	w9, [sp, #6184]
	mul	w8, w8, w9
	str	w8, [sp, #6168]
	ldrh	w8, [sp, #6188]
	ldrh	w9, [sp, #6186]
	mul	w8, w8, w9
	str	w8, [sp, #6176]
	ldrh	w8, [sp, #6190]
	ldrh	w9, [sp, #6184]
	mul	w8, w8, w9
	str	w8, [sp, #6172]
	ldrh	w8, [sp, #6190]
	ldrh	w9, [sp, #6186]
	mul	w8, w8, w9
	str	w8, [sp, #6180]
	ldr	w8, [sp, #6172]
	ldr	w9, [sp, #6176]
	add	w8, w9, w8
	str	w8, [sp, #6176]
	ldr	w8, [sp, #6176]
	ldr	w9, [sp, #6172]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6176]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #6180]
	add	w8, w9, w8
	str	w8, [sp, #6180]
	ldr	w8, [sp, #6176]
	lsl	w8, w8, #16
	str	w8, [sp, #6176]
	ldr	w8, [sp, #6176]
	ldr	w9, [sp, #6168]
	add	w8, w9, w8
	str	w8, [sp, #6168]
	ldr	w8, [sp, #6168]
	ldr	w9, [sp, #6176]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6180]
	add	w8, w9, w8
	str	w8, [sp, #6180]
	ldr	w8, [sp, #6168]
	ldr	x9, [sp, #6192]
	str	w8, [x9]
	ldr	w8, [sp, #6180]
	ldr	x9, [sp, #6200]
	str	w8, [x9]
	ldr	w8, [sp, #6080]
	ldr	w9, [sp, #6072]
	str	w8, [sp, #6164]
	str	w9, [sp, #6160]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1948
	str	x8, [sp, #6152]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1936
	str	x8, [sp, #6144]
	ldr	w8, [sp, #6164]
	strh	w8, [sp, #6140]
	ldr	w8, [sp, #6164]
	lsr	w8, w8, #16
	strh	w8, [sp, #6142]
	ldr	w8, [sp, #6160]
	strh	w8, [sp, #6136]
	ldr	w8, [sp, #6160]
	lsr	w8, w8, #16
	strh	w8, [sp, #6138]
	ldrh	w8, [sp, #6140]
	ldrh	w9, [sp, #6136]
	mul	w8, w8, w9
	str	w8, [sp, #6120]
	ldrh	w8, [sp, #6140]
	ldrh	w9, [sp, #6138]
	mul	w8, w8, w9
	str	w8, [sp, #6128]
	ldrh	w8, [sp, #6142]
	ldrh	w9, [sp, #6136]
	mul	w8, w8, w9
	str	w8, [sp, #6124]
	ldrh	w8, [sp, #6142]
	ldrh	w9, [sp, #6138]
	mul	w8, w8, w9
	str	w8, [sp, #6132]
	ldr	w8, [sp, #6124]
	ldr	w9, [sp, #6128]
	add	w8, w9, w8
	str	w8, [sp, #6128]
	ldr	w8, [sp, #6128]
	ldr	w9, [sp, #6124]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6128]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #6132]
	add	w8, w9, w8
	str	w8, [sp, #6132]
	ldr	w8, [sp, #6128]
	lsl	w8, w8, #16
	str	w8, [sp, #6128]
	ldr	w8, [sp, #6128]
	ldr	w9, [sp, #6120]
	add	w8, w9, w8
	str	w8, [sp, #6120]
	ldr	w8, [sp, #6120]
	ldr	w9, [sp, #6128]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #6132]
	add	w8, w9, w8
	str	w8, [sp, #6132]
	ldr	w8, [sp, #6120]
	ldr	x9, [sp, #6144]
	str	w8, [x9]
	ldr	w8, [sp, #6132]
	ldr	x9, [sp, #6152]
	str	w8, [x9]
	ldr	w8, [sp, #6044]
	ldr	w9, [sp, #6032]
	ldr	w10, [sp, #6040]
	str	w8, [sp, #6116]
	str	w9, [sp, #6112]
	str	wzr, [sp, #6108]
	str	w10, [sp, #6104]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1948
	str	x8, [sp, #6096]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1944
	str	x8, [sp, #6088]
	ldr	w8, [sp, #6112]
	ldr	w9, [sp, #6104]
	add	w8, w8, w9
	str	w8, [sp, #6084]
	ldr	w8, [sp, #6084]
	ldr	x9, [sp, #6088]
	str	w8, [x9]
	ldr	w8, [sp, #6116]
	ldr	w9, [sp, #6108]
	add	w8, w8, w9
	ldr	w9, [sp, #6084]
	ldr	w10, [sp, #6112]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #6096]
	str	w8, [x9]
	ldr	w8, [sp, #6036]
	ldr	x9, [sp, #6048]
	str	w8, [x9]
	ldr	w8, [sp, #6040]
	ldr	x9, [sp, #6056]
	str	w8, [x9]
	ldr	w8, [sp, #6044]
	ldr	x9, [sp, #6064]
	str	w8, [x9]
	ldr	w8, [sp, #5492]
	ldr	w9, [sp, #5488]
	ldr	w10, [sp, #5476]
	ldr	w11, [sp, #5472]
	ldr	w12, [sp, #5468]
	str	w8, [sp, #6028]
	str	w9, [sp, #6024]
	str	wzr, [sp, #6020]
	str	w10, [sp, #6016]
	str	w11, [sp, #6012]
	str	w12, [sp, #6008]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1396
	str	x8, [sp, #6000]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1392
	str	x8, [sp, #5992]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1388
	str	x8, [sp, #5984]
	ldr	w8, [sp, #6020]
	ldr	w9, [sp, #6008]
	sub	w8, w8, w9
	str	w8, [sp, #5972]
	ldr	w8, [sp, #6020]
	ldr	w9, [sp, #6008]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5964]
	ldr	w8, [sp, #6024]
	ldr	w9, [sp, #6012]
	sub	w8, w8, w9
	str	w8, [sp, #5976]
	ldr	w8, [sp, #6024]
	ldr	w9, [sp, #6012]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5968]
	ldr	w8, [sp, #6028]
	ldr	w9, [sp, #6016]
	sub	w8, w8, w9
	str	w8, [sp, #5980]
	ldr	w8, [sp, #5976]
	ldr	w9, [sp, #5964]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #5980]
	sub	w8, w9, w8
	str	w8, [sp, #5980]
	ldr	w8, [sp, #5964]
	ldr	w9, [sp, #5976]
	sub	w8, w9, w8
	str	w8, [sp, #5976]
	ldr	w8, [sp, #5968]
	ldr	w9, [sp, #5980]
	sub	w8, w9, w8
	str	w8, [sp, #5980]
	ldr	w8, [sp, #5972]
	ldr	x9, [sp, #5984]
	str	w8, [x9]
	ldr	w8, [sp, #5976]
	ldr	x9, [sp, #5992]
	str	w8, [x9]
	ldr	w8, [sp, #5980]
	ldr	x9, [sp, #6000]
	str	w8, [x9]
LBB1_289:                               ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #5492]
	tbz	w8, #31, LBB1_291
; %bb.290:                              ;   in Loop: Header=BB1_289 Depth=1
	ldr	w8, [sp, #5504]
	sub	w8, w8, #1
	str	w8, [sp, #5504]
	ldr	w8, [sp, #5492]
	ldr	w9, [sp, #5488]
	ldr	w10, [sp, #5484]
	ldr	w11, [sp, #5516]
	ldr	w12, [sp, #5512]
	str	w8, [sp, #5960]
	str	w9, [sp, #5956]
	str	w10, [sp, #5952]
	str	wzr, [sp, #5948]
	str	w11, [sp, #5944]
	str	w12, [sp, #5940]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1396
	str	x8, [sp, #5928]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1392
	str	x8, [sp, #5920]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1388
	str	x8, [sp, #5912]
	ldr	w8, [sp, #5952]
	ldr	w9, [sp, #5940]
	add	w8, w8, w9
	str	w8, [sp, #5900]
	ldr	w8, [sp, #5900]
	ldr	w9, [sp, #5952]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5892]
	ldr	w8, [sp, #5956]
	ldr	w9, [sp, #5944]
	add	w8, w8, w9
	str	w8, [sp, #5904]
	ldr	w8, [sp, #5904]
	ldr	w9, [sp, #5956]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #5896]
	ldr	w8, [sp, #5960]
	ldr	w9, [sp, #5948]
	add	w8, w8, w9
	str	w8, [sp, #5908]
	ldr	w8, [sp, #5892]
	ldr	w9, [sp, #5904]
	add	w8, w9, w8
	str	w8, [sp, #5904]
	ldr	w8, [sp, #5904]
	ldr	w9, [sp, #5892]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #5908]
	add	w8, w9, w8
	str	w8, [sp, #5908]
	ldr	w8, [sp, #5896]
	ldr	w9, [sp, #5908]
	add	w8, w9, w8
	str	w8, [sp, #5908]
	ldr	w8, [sp, #5900]
	ldr	x9, [sp, #5912]
	str	w8, [x9]
	ldr	w8, [sp, #5904]
	ldr	x9, [sp, #5920]
	str	w8, [x9]
	ldr	w8, [sp, #5908]
	ldr	x9, [sp, #5928]
	str	w8, [x9]
	b	LBB1_289
LBB1_291:
	ldr	w8, [sp, #5492]
	ldr	w9, [sp, #5488]
	orr	w8, w8, w9
	ldr	w9, [sp, #5484]
	orr	w8, w8, w9
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #5504]
	orr	w8, w9, w8
	str	w8, [sp, #5504]
LBB1_292:
	ldr	w8, [sp, #5508]
	ldr	w9, [sp, #5504]
	str	w8, [sp, #5888]
	str	w9, [sp, #5884]
	str	wzr, [sp, #5880]
	mov	w8, #11                         ; =0xb
	str	w8, [sp, #5876]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1412
	str	x8, [sp, #5864]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1408
	str	x8, [sp, #5856]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1404
	str	x8, [sp, #5848]
	ldr	w8, [sp, #5876]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #5832]
	ldr	w8, [sp, #5876]
	cbnz	w8, LBB1_294
; %bb.293:
	ldr	w8, [sp, #5880]
	str	w8, [sp, #5836]
	ldr	w8, [sp, #5884]
	str	w8, [sp, #5840]
	ldr	w8, [sp, #5888]
	str	w8, [sp, #5844]
	b	LBB1_307
LBB1_294:
	ldr	w8, [sp, #5876]
	cmp	w8, #32
	b.ge	LBB1_296
; %bb.295:
	ldr	w8, [sp, #5884]
	ldr	w9, [sp, #5832]
	lsl	w8, w8, w9
	str	w8, [sp, #5836]
	ldr	w8, [sp, #5888]
	ldr	w9, [sp, #5832]
	lsl	w8, w8, w9
	ldr	w9, [sp, #5884]
	ldr	w10, [sp, #5876]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #5840]
	ldr	w8, [sp, #5888]
	ldr	w9, [sp, #5876]
	lsr	w8, w8, w9
	str	w8, [sp, #5844]
	b	LBB1_306
LBB1_296:
	ldr	w8, [sp, #5876]
	cmp	w8, #32
	b.ne	LBB1_298
; %bb.297:
	ldr	w8, [sp, #5884]
	str	w8, [sp, #5836]
	ldr	w8, [sp, #5888]
	str	w8, [sp, #5840]
	b	LBB1_305
LBB1_298:
	ldr	w8, [sp, #5884]
	ldr	w9, [sp, #5880]
	orr	w8, w9, w8
	str	w8, [sp, #5880]
	ldr	w8, [sp, #5876]
	cmp	w8, #64
	b.ge	LBB1_300
; %bb.299:
	ldr	w8, [sp, #5888]
	ldr	w9, [sp, #5832]
	lsl	w8, w8, w9
	str	w8, [sp, #5836]
	ldr	w8, [sp, #5888]
	ldr	w9, [sp, #5876]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	str	w8, [sp, #5840]
	b	LBB1_304
LBB1_300:
	ldr	w8, [sp, #5876]
	cmp	w8, #64
	b.ne	LBB1_302
; %bb.301:
	ldr	w8, [sp, #5888]
	b	LBB1_303
LBB1_302:
	ldr	w8, [sp, #5888]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
LBB1_303:
	str	w8, [sp, #5836]
	str	wzr, [sp, #5840]
LBB1_304:
	b	LBB1_305
LBB1_305:
	str	wzr, [sp, #5844]
LBB1_306:
	ldr	w8, [sp, #5880]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #5836]
	orr	w8, w9, w8
	str	w8, [sp, #5836]
LBB1_307:                               ; %shift64ExtraRightJamming.exit97
	ldr	w8, [sp, #5836]
	ldr	x9, [sp, #5848]
	str	w8, [x9]
	ldr	w8, [sp, #5840]
	ldr	x9, [sp, #5856]
	str	w8, [x9]
	ldr	w8, [sp, #5844]
	ldr	x9, [sp, #5864]
	str	w8, [x9]
	ldr	w8, [sp, #5540]
	ldr	w9, [sp, #5528]
	ldr	w10, [sp, #5508]
	ldr	w11, [sp, #5504]
	ldr	w12, [sp, #5500]
	str	w8, [sp, #5608]
	str	w9, [sp, #5604]
	str	w10, [sp, #5600]
	str	w11, [sp, #5596]
	str	w12, [sp, #5592]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #5588]
	ldr	w8, [sp, #5588]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #5584]
	ldr	w8, [sp, #5592]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #5580]
	ldr	w8, [sp, #5584]
	cbnz	w8, LBB1_319
; %bb.308:
	ldr	w8, [sp, #5588]
	cmp	w8, #1
	b.ne	LBB1_310
; %bb.309:
	str	wzr, [sp, #5580]
	b	LBB1_318
LBB1_310:
	ldr	w8, [sp, #5608]
	cbz	w8, LBB1_314
; %bb.311:
	ldr	w8, [sp, #5588]
	cmp	w8, #2
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_313
; %bb.312:
	ldr	w8, [sp, #5592]
	cmp	w8, #0
	cset	w8, ne
LBB1_313:
	and	w8, w8, #0x1
	str	w8, [sp, #5580]
	b	LBB1_317
LBB1_314:
	ldr	w8, [sp, #5588]
	cmp	w8, #3
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_316
; %bb.315:
	ldr	w8, [sp, #5592]
	cmp	w8, #0
	cset	w8, ne
LBB1_316:
	and	w8, w8, #0x1
	str	w8, [sp, #5580]
LBB1_317:
	b	LBB1_318
LBB1_318:
	b	LBB1_319
LBB1_319:
	ldr	w8, [sp, #5604]
	uxth	w8, w8
	mov	w9, #2045                       ; =0x7fd
	cmp	w9, w8
	b.gt	LBB1_372
; %bb.320:
	ldr	w8, [sp, #5604]
	mov	w9, #2045                       ; =0x7fd
	cmp	w9, w8
	b.lt	LBB1_326
; %bb.321:
	ldr	w8, [sp, #5604]
	cmp	w8, #2045
	b.ne	LBB1_333
; %bb.322:
	ldr	w8, [sp, #5600]
	ldr	w9, [sp, #5596]
	mov	w10, #2097151                   ; =0x1fffff
	str	w10, [sp, #5828]
	mov	w10, #-1                        ; =0xffffffff
	str	w10, [sp, #5824]
	str	w8, [sp, #5820]
	str	w9, [sp, #5816]
	ldr	w8, [sp, #5828]
	ldr	w9, [sp, #5820]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_324
; %bb.323:
	ldr	w8, [sp, #5824]
	ldr	w9, [sp, #5816]
	cmp	w8, w9
	cset	w8, eq
LBB1_324:                               ; %eq64.exit96
	and	w8, w8, #0x1
	cbz	w8, LBB1_333
; %bb.325:
	ldr	w8, [sp, #5580]
	cbz	w8, LBB1_333
LBB1_326:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #5812]
	ldr	w8, [sp, #5812]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #5588]
	cmp	w8, #1
	b.eq	LBB1_331
; %bb.327:
	ldr	w8, [sp, #5608]
	cbz	w8, LBB1_329
; %bb.328:
	ldr	w8, [sp, #5588]
	cmp	w8, #3
	b.eq	LBB1_331
LBB1_329:
	ldr	w8, [sp, #5608]
	cbnz	w8, LBB1_332
; %bb.330:
	ldr	w8, [sp, #5588]
	cmp	w8, #2
	b.ne	LBB1_332
LBB1_331:
	ldr	w8, [sp, #5608]
	str	w8, [sp, #5800]
	mov	w8, #2046                       ; =0x7fe
	str	w8, [sp, #5796]
	mov	w8, #1048575                    ; =0xfffff
	str	w8, [sp, #5792]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #5788]
	ldr	w8, [sp, #5788]
	str	w8, [sp, #5808]
	ldr	w8, [sp, #5800]
	ldr	w9, [sp, #5796]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5792]
	add	w8, w8, w9
	str	w8, [sp, #5804]
	ldr	x8, [x19, #5536]
	str	x8, [x19, #5344]
	b	LBB1_380
LBB1_332:
	ldr	w8, [sp, #5608]
	str	w8, [sp, #5776]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #5772]
	str	wzr, [sp, #5768]
	str	wzr, [sp, #5764]
	ldr	w8, [sp, #5764]
	str	w8, [sp, #5784]
	ldr	w8, [sp, #5776]
	ldr	w9, [sp, #5772]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5768]
	add	w8, w8, w9
	str	w8, [sp, #5780]
	ldr	x8, [x19, #5512]
	str	x8, [x19, #5344]
	b	LBB1_380
LBB1_333:
	ldr	w8, [sp, #5604]
	tbz	w8, #31, LBB1_371
; %bb.334:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB1_342
; %bb.335:
	ldr	w9, [sp, #5604]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB1_342
; %bb.336:
	ldr	w9, [sp, #5580]
	mov	w8, #1                          ; =0x1
	cbz	w9, LBB1_342
; %bb.337:
	ldr	w8, [sp, #5600]
	ldr	w9, [sp, #5596]
	str	w8, [sp, #5760]
	str	w9, [sp, #5756]
	mov	w8, #2097151                    ; =0x1fffff
	str	w8, [sp, #5752]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #5748]
	ldr	w9, [sp, #5760]
	ldr	w10, [sp, #5752]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_341
; %bb.338:
	ldr	w8, [sp, #5760]
	ldr	w9, [sp, #5752]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_340
; %bb.339:
	ldr	w8, [sp, #5756]
	ldr	w9, [sp, #5748]
	cmp	w8, w9
	cset	w8, lo
LBB1_340:
LBB1_341:                               ; %lt64.exit95
	and	w8, w8, #0x1
	cmp	w8, #0
	cset	w8, ne
LBB1_342:
	and	w8, w8, #0x1
	str	w8, [sp, #5576]
	ldr	w8, [sp, #5600]
	ldr	w9, [sp, #5596]
	ldr	w10, [sp, #5592]
	ldr	w11, [sp, #5604]
	neg	w11, w11
	str	w8, [sp, #5744]
	str	w9, [sp, #5740]
	str	w10, [sp, #5736]
	str	w11, [sp, #5732]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1504
	str	x8, [sp, #5720]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1500
	str	x8, [sp, #5712]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1496
	str	x8, [sp, #5704]
	ldr	w8, [sp, #5732]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #5688]
	ldr	w8, [sp, #5732]
	cbnz	w8, LBB1_344
; %bb.343:
	ldr	w8, [sp, #5736]
	str	w8, [sp, #5692]
	ldr	w8, [sp, #5740]
	str	w8, [sp, #5696]
	ldr	w8, [sp, #5744]
	str	w8, [sp, #5700]
	b	LBB1_357
LBB1_344:
	ldr	w8, [sp, #5732]
	cmp	w8, #32
	b.ge	LBB1_346
; %bb.345:
	ldr	w8, [sp, #5740]
	ldr	w9, [sp, #5688]
	lsl	w8, w8, w9
	str	w8, [sp, #5692]
	ldr	w8, [sp, #5744]
	ldr	w9, [sp, #5688]
	lsl	w8, w8, w9
	ldr	w9, [sp, #5740]
	ldr	w10, [sp, #5732]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #5696]
	ldr	w8, [sp, #5744]
	ldr	w9, [sp, #5732]
	lsr	w8, w8, w9
	str	w8, [sp, #5700]
	b	LBB1_356
LBB1_346:
	ldr	w8, [sp, #5732]
	cmp	w8, #32
	b.ne	LBB1_348
; %bb.347:
	ldr	w8, [sp, #5740]
	str	w8, [sp, #5692]
	ldr	w8, [sp, #5744]
	str	w8, [sp, #5696]
	b	LBB1_355
LBB1_348:
	ldr	w8, [sp, #5740]
	ldr	w9, [sp, #5736]
	orr	w8, w9, w8
	str	w8, [sp, #5736]
	ldr	w8, [sp, #5732]
	cmp	w8, #64
	b.ge	LBB1_350
; %bb.349:
	ldr	w8, [sp, #5744]
	ldr	w9, [sp, #5688]
	lsl	w8, w8, w9
	str	w8, [sp, #5692]
	ldr	w8, [sp, #5744]
	ldr	w9, [sp, #5732]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	str	w8, [sp, #5696]
	b	LBB1_354
LBB1_350:
	ldr	w8, [sp, #5732]
	cmp	w8, #64
	b.ne	LBB1_352
; %bb.351:
	ldr	w8, [sp, #5744]
	b	LBB1_353
LBB1_352:
	ldr	w8, [sp, #5744]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
LBB1_353:
	str	w8, [sp, #5692]
	str	wzr, [sp, #5696]
LBB1_354:
	b	LBB1_355
LBB1_355:
	str	wzr, [sp, #5700]
LBB1_356:
	ldr	w8, [sp, #5736]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #5692]
	orr	w8, w9, w8
	str	w8, [sp, #5692]
LBB1_357:                               ; %shift64ExtraRightJamming.exit94
	ldr	w8, [sp, #5692]
	ldr	x9, [sp, #5704]
	str	w8, [x9]
	ldr	w8, [sp, #5696]
	ldr	x9, [sp, #5712]
	str	w8, [x9]
	ldr	w8, [sp, #5700]
	ldr	x9, [sp, #5720]
	str	w8, [x9]
	str	wzr, [sp, #5604]
	ldr	w8, [sp, #5576]
	cbz	w8, LBB1_360
; %bb.358:
	ldr	w8, [sp, #5592]
	cbz	w8, LBB1_360
; %bb.359:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #5684]
	ldr	w8, [sp, #5684]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_360:
	ldr	w8, [sp, #5584]
	cbz	w8, LBB1_362
; %bb.361:
	ldr	w8, [sp, #5592]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #5580]
	b	LBB1_370
LBB1_362:
	ldr	w8, [sp, #5608]
	cbz	w8, LBB1_366
; %bb.363:
	ldr	w8, [sp, #5588]
	cmp	w8, #2
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_365
; %bb.364:
	ldr	w8, [sp, #5592]
	cmp	w8, #0
	cset	w8, ne
LBB1_365:
	and	w8, w8, #0x1
	str	w8, [sp, #5580]
	b	LBB1_369
LBB1_366:
	ldr	w8, [sp, #5588]
	cmp	w8, #3
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_368
; %bb.367:
	ldr	w8, [sp, #5592]
	cmp	w8, #0
	cset	w8, ne
LBB1_368:
	and	w8, w8, #0x1
	str	w8, [sp, #5580]
LBB1_369:
	b	LBB1_370
LBB1_370:
	b	LBB1_371
LBB1_371:
	b	LBB1_372
LBB1_372:
	ldr	w8, [sp, #5592]
	cbz	w8, LBB1_374
; %bb.373:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_374:
	ldr	w8, [sp, #5580]
	cbz	w8, LBB1_376
; %bb.375:
	ldr	w8, [sp, #5600]
	ldr	w9, [sp, #5596]
	str	w8, [sp, #5680]
	str	w9, [sp, #5676]
	str	wzr, [sp, #5672]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #5668]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1504
	str	x8, [sp, #5656]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #1500
	str	x8, [sp, #5648]
	ldr	w8, [sp, #5676]
	ldr	w9, [sp, #5668]
	add	w8, w8, w9
	str	w8, [sp, #5644]
	ldr	w8, [sp, #5644]
	ldr	x9, [sp, #5648]
	str	w8, [x9]
	ldr	w8, [sp, #5680]
	ldr	w9, [sp, #5672]
	add	w8, w8, w9
	ldr	w9, [sp, #5644]
	ldr	w10, [sp, #5676]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #5656]
	str	w8, [x9]
	ldr	w8, [sp, #5592]
	ldr	w9, [sp, #5592]
	add	w8, w8, w9
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #5584]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #5596]
	and	w8, w9, w8
	str	w8, [sp, #5596]
	b	LBB1_379
LBB1_376:
	ldr	w8, [sp, #5600]
	ldr	w9, [sp, #5596]
	orr	w8, w8, w9
	cbnz	w8, LBB1_378
; %bb.377:
	str	wzr, [sp, #5604]
LBB1_378:
	b	LBB1_379
LBB1_379:
	ldr	w8, [sp, #5608]
	ldr	w9, [sp, #5604]
	ldr	w10, [sp, #5600]
	ldr	w11, [sp, #5596]
	str	w8, [sp, #5632]
	str	w9, [sp, #5628]
	str	w10, [sp, #5624]
	str	w11, [sp, #5620]
	ldr	w8, [sp, #5620]
	str	w8, [sp, #5640]
	ldr	w8, [sp, #5632]
	ldr	w9, [sp, #5628]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5624]
	add	w8, w8, w9
	str	w8, [sp, #5636]
	ldr	x8, [x19, #5368]
	str	x8, [x19, #5344]
LBB1_380:                               ; %roundAndPackFloat64.exit93
	ldr	x8, [x19, #5344]
	str	x8, [sp, #5568]
LBB1_381:                               ; %float64_div.exit92
	ldr	x8, [sp, #5568]
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	d0, x8
	fmov	x8, d0
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	str	x8, [sp, #4096]
	mov	x8, #-7378697629483820647       ; =0x9999999999999999
	movk	x8, #16313, lsl #16
	movk	x8, #39322, lsl #32
	str	x8, [sp, #4088]
	ldr	x8, [sp, #4096]
	str	x8, [x19, #5184]
	ldr	w8, [sp, #5456]
	str	w8, [sp, #4056]
	ldr	x8, [sp, #4096]
	str	x8, [x19, #5176]
	ldr	w8, [sp, #5444]
	and	w8, w8, #0xfffff
	str	w8, [sp, #4060]
	ldr	x8, [sp, #4096]
	str	x8, [x19, #5168]
	ldr	w8, [sp, #5436]
	lsr	w8, w8, #20
	and	w8, w8, #0x7ff
	str	w8, [sp, #4072]
	ldr	x8, [sp, #4096]
	str	x8, [x19, #5160]
	ldr	w8, [sp, #5428]
	lsr	w8, w8, #31
	str	w8, [sp, #4084]
	ldr	x8, [sp, #4088]
	str	x8, [x19, #5152]
	ldr	w8, [sp, #5424]
	str	w8, [sp, #4048]
	ldr	x8, [sp, #4088]
	str	x8, [x19, #5144]
	ldr	w8, [sp, #5412]
	and	w8, w8, #0xfffff
	str	w8, [sp, #4052]
	ldr	x8, [sp, #4088]
	str	x8, [x19, #5136]
	ldr	w8, [sp, #5404]
	lsr	w8, w8, #20
	and	w8, w8, #0x7ff
	str	w8, [sp, #4068]
	ldr	x8, [sp, #4088]
	str	x8, [x19, #5128]
	ldr	w8, [sp, #5396]
	lsr	w8, w8, #31
	str	w8, [sp, #4080]
	ldr	w8, [sp, #4084]
	ldr	w9, [sp, #4080]
	eor	w8, w8, w9
	str	w8, [sp, #4076]
	ldr	w8, [sp, #4072]
	cmp	w8, #2047
	b.ne	LBB1_435
; %bb.382:
	ldr	w8, [sp, #4060]
	ldr	w9, [sp, #4056]
	orr	w8, w8, w9
	cbnz	w8, LBB1_385
; %bb.383:
	ldr	w8, [sp, #4068]
	cmp	w8, #2047
	b.ne	LBB1_432
; %bb.384:
	ldr	w8, [sp, #4052]
	ldr	w9, [sp, #4048]
	orr	w8, w8, w9
	cbz	w8, LBB1_432
LBB1_385:
	ldr	x8, [sp, #4096]
	ldr	x9, [sp, #4088]
	str	x8, [sp, #5312]
	str	x9, [sp, #5304]
	ldr	x8, [sp, #5312]
	str	x8, [x19, #5120]
	ldr	w8, [sp, #5388]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_389
; %bb.386:
	ldr	w9, [sp, #5392]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_388
; %bb.387:
	ldr	w8, [sp, #5388]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_388:
LBB1_389:                               ; %float64_is_nan.exit91
	and	w8, w8, #0x1
	str	w8, [sp, #5300]
	ldr	x8, [sp, #5312]
	str	x8, [x19, #5112]
	ldr	w8, [sp, #5380]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_393
; %bb.390:
	ldr	w9, [sp, #5384]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_392
; %bb.391:
	ldr	w8, [sp, #5380]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_392:
LBB1_393:                               ; %float64_is_signaling_nan.exit90
	and	w8, w8, #0x1
	str	w8, [sp, #5296]
	ldr	x8, [sp, #5304]
	str	x8, [x19, #5104]
	ldr	w8, [sp, #5372]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_397
; %bb.394:
	ldr	w9, [sp, #5376]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_396
; %bb.395:
	ldr	w8, [sp, #5372]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_396:
LBB1_397:                               ; %float64_is_nan.exit89
	and	w8, w8, #0x1
	str	w8, [sp, #5292]
	ldr	x8, [sp, #5304]
	str	x8, [x19, #5096]
	ldr	w8, [sp, #5364]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_401
; %bb.398:
	ldr	w9, [sp, #5368]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_400
; %bb.399:
	ldr	w8, [sp, #5364]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_400:
LBB1_401:                               ; %float64_is_signaling_nan.exit88
	and	w8, w8, #0x1
	str	w8, [sp, #5288]
	ldr	w8, [sp, #5312]
	orr	w8, w8, #0x80000
	str	w8, [sp, #5312]
	ldr	w8, [sp, #5304]
	orr	w8, w8, #0x80000
	str	w8, [sp, #5304]
	ldr	w8, [sp, #5296]
	ldr	w9, [sp, #5288]
	orr	w8, w8, w9
	cbz	w8, LBB1_403
; %bb.402:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #5360]
	ldr	w8, [sp, #5360]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_403:
	ldr	w8, [sp, #5296]
	cbz	w8, LBB1_410
; %bb.404:
	ldr	w8, [sp, #5288]
	cbz	w8, LBB1_406
; %bb.405:
	b	LBB1_414
LBB1_406:
	ldr	w8, [sp, #5292]
	cbz	w8, LBB1_408
; %bb.407:
	ldr	w8, [sp, #5304]
	str	w8, [sp, #5320]
	ldr	w8, [sp, #5308]
	str	w8, [sp, #5324]
	b	LBB1_409
LBB1_408:
	ldr	w8, [sp, #5312]
	str	w8, [sp, #5320]
	ldr	w8, [sp, #5316]
	str	w8, [sp, #5324]
LBB1_409:
	b	LBB1_431
LBB1_410:
	ldr	w8, [sp, #5300]
	cbz	w8, LBB1_430
; %bb.411:
	ldr	w8, [sp, #5288]
	ldr	w9, [sp, #5292]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_413
; %bb.412:
	ldr	w8, [sp, #5312]
	str	w8, [sp, #5320]
	ldr	w8, [sp, #5316]
	str	w8, [sp, #5324]
	b	LBB1_431
LBB1_413:
	b	LBB1_414
LBB1_414:
	ldr	w8, [sp, #5312]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5316]
	ldr	w10, [sp, #5304]
	lsl	w10, w10, #1
	ldr	w11, [sp, #5308]
	str	w8, [sp, #5356]
	str	w9, [sp, #5352]
	str	w10, [sp, #5348]
	str	w11, [sp, #5344]
	ldr	w9, [sp, #5356]
	ldr	w10, [sp, #5348]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_418
; %bb.415:
	ldr	w8, [sp, #5356]
	ldr	w9, [sp, #5348]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_417
; %bb.416:
	ldr	w8, [sp, #5352]
	ldr	w9, [sp, #5344]
	cmp	w8, w9
	cset	w8, lo
LBB1_417:
LBB1_418:                               ; %lt64.exit87
	and	w8, w8, #0x1
	cbz	w8, LBB1_420
; %bb.419:
	ldr	w8, [sp, #5304]
	str	w8, [sp, #5320]
	ldr	w8, [sp, #5308]
	str	w8, [sp, #5324]
	b	LBB1_431
LBB1_420:
	ldr	w8, [sp, #5304]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5308]
	ldr	w10, [sp, #5312]
	lsl	w10, w10, #1
	ldr	w11, [sp, #5316]
	str	w8, [sp, #5340]
	str	w9, [sp, #5336]
	str	w10, [sp, #5332]
	str	w11, [sp, #5328]
	ldr	w9, [sp, #5340]
	ldr	w10, [sp, #5332]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_424
; %bb.421:
	ldr	w8, [sp, #5340]
	ldr	w9, [sp, #5332]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_423
; %bb.422:
	ldr	w8, [sp, #5336]
	ldr	w9, [sp, #5328]
	cmp	w8, w9
	cset	w8, lo
LBB1_423:
LBB1_424:                               ; %lt64.exit86
	and	w8, w8, #0x1
	cbz	w8, LBB1_426
; %bb.425:
	ldr	w8, [sp, #5312]
	str	w8, [sp, #5320]
	ldr	w8, [sp, #5316]
	str	w8, [sp, #5324]
	b	LBB1_431
LBB1_426:
	ldr	w8, [sp, #5312]
	ldr	w9, [sp, #5304]
	cmp	w8, w9
	b.hs	LBB1_428
; %bb.427:
	ldr	w8, [sp, #5312]
	str	w8, [sp, #5320]
	ldr	w8, [sp, #5316]
	str	w8, [sp, #5324]
	b	LBB1_429
LBB1_428:
	ldr	w8, [sp, #5304]
	str	w8, [sp, #5320]
	ldr	w8, [sp, #5308]
	str	w8, [sp, #5324]
LBB1_429:
	b	LBB1_431
LBB1_430:
	ldr	w8, [sp, #5304]
	str	w8, [sp, #5320]
	ldr	w8, [sp, #5308]
	str	w8, [sp, #5324]
LBB1_431:                               ; %propagateFloat64NaN.exit85
	ldr	x8, [sp, #5320]
	str	x8, [sp, #4104]
	b	LBB1_624
LBB1_432:
	ldr	w8, [sp, #4068]
	ldr	w9, [sp, #4052]
	orr	w8, w8, w9
	ldr	w9, [sp, #4048]
	orr	w8, w8, w9
	cbnz	w8, LBB1_434
; %bb.433:
	b	LBB1_486
LBB1_434:
	ldr	w8, [sp, #4076]
	str	w8, [sp, #5276]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #5272]
	str	wzr, [sp, #5268]
	str	wzr, [sp, #5264]
	ldr	w8, [sp, #5264]
	str	w8, [sp, #5284]
	ldr	w8, [sp, #5276]
	ldr	w9, [sp, #5272]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5268]
	add	w8, w8, w9
	str	w8, [sp, #5280]
	ldr	x8, [sp, #5280]
	str	x8, [sp, #4104]
	b	LBB1_624
LBB1_435:
	ldr	w8, [sp, #4068]
	cmp	w8, #2047
	b.ne	LBB1_488
; %bb.436:
	ldr	w8, [sp, #4052]
	ldr	w9, [sp, #4048]
	orr	w8, w8, w9
	cbz	w8, LBB1_484
; %bb.437:
	ldr	x8, [sp, #4096]
	ldr	x9, [sp, #4088]
	str	x8, [x19, #4912]
	str	x9, [x19, #4904]
	ldr	x8, [x19, #4912]
	str	x8, [sp, #5256]
	ldr	w8, [sp, #5256]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_441
; %bb.438:
	ldr	w9, [sp, #5260]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_440
; %bb.439:
	ldr	w8, [sp, #5256]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_440:
LBB1_441:                               ; %float64_is_nan.exit84
	and	w8, w8, #0x1
	str	w8, [sp, #5168]
	ldr	x8, [x19, #4912]
	str	x8, [sp, #5248]
	ldr	w8, [sp, #5248]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_445
; %bb.442:
	ldr	w9, [sp, #5252]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_444
; %bb.443:
	ldr	w8, [sp, #5248]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_444:
LBB1_445:                               ; %float64_is_signaling_nan.exit83
	and	w8, w8, #0x1
	str	w8, [sp, #5164]
	ldr	x8, [x19, #4904]
	str	x8, [sp, #5240]
	ldr	w8, [sp, #5240]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_449
; %bb.446:
	ldr	w9, [sp, #5244]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_448
; %bb.447:
	ldr	w8, [sp, #5240]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_448:
LBB1_449:                               ; %float64_is_nan.exit82
	and	w8, w8, #0x1
	str	w8, [sp, #5160]
	ldr	x8, [x19, #4904]
	str	x8, [sp, #5232]
	ldr	w8, [sp, #5232]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_453
; %bb.450:
	ldr	w9, [sp, #5236]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_452
; %bb.451:
	ldr	w8, [sp, #5232]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_452:
LBB1_453:                               ; %float64_is_signaling_nan.exit81
	and	w8, w8, #0x1
	str	w8, [sp, #5156]
	ldr	w8, [sp, #5180]
	orr	w8, w8, #0x80000
	str	w8, [sp, #5180]
	ldr	w8, [sp, #5172]
	orr	w8, w8, #0x80000
	str	w8, [sp, #5172]
	ldr	w8, [sp, #5164]
	ldr	w9, [sp, #5156]
	orr	w8, w8, w9
	cbz	w8, LBB1_455
; %bb.454:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #5228]
	ldr	w8, [sp, #5228]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_455:
	ldr	w8, [sp, #5164]
	cbz	w8, LBB1_462
; %bb.456:
	ldr	w8, [sp, #5156]
	cbz	w8, LBB1_458
; %bb.457:
	b	LBB1_466
LBB1_458:
	ldr	w8, [sp, #5160]
	cbz	w8, LBB1_460
; %bb.459:
	ldr	w8, [sp, #5172]
	str	w8, [sp, #5188]
	ldr	w8, [sp, #5176]
	str	w8, [sp, #5192]
	b	LBB1_461
LBB1_460:
	ldr	w8, [sp, #5180]
	str	w8, [sp, #5188]
	ldr	w8, [sp, #5184]
	str	w8, [sp, #5192]
LBB1_461:
	b	LBB1_483
LBB1_462:
	ldr	w8, [sp, #5168]
	cbz	w8, LBB1_482
; %bb.463:
	ldr	w8, [sp, #5156]
	ldr	w9, [sp, #5160]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_465
; %bb.464:
	ldr	w8, [sp, #5180]
	str	w8, [sp, #5188]
	ldr	w8, [sp, #5184]
	str	w8, [sp, #5192]
	b	LBB1_483
LBB1_465:
	b	LBB1_466
LBB1_466:
	ldr	w8, [sp, #5180]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5184]
	ldr	w10, [sp, #5172]
	lsl	w10, w10, #1
	ldr	w11, [sp, #5176]
	str	w8, [sp, #5224]
	str	w9, [sp, #5220]
	str	w10, [sp, #5216]
	str	w11, [sp, #5212]
	ldr	w9, [sp, #5224]
	ldr	w10, [sp, #5216]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_470
; %bb.467:
	ldr	w8, [sp, #5224]
	ldr	w9, [sp, #5216]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_469
; %bb.468:
	ldr	w8, [sp, #5220]
	ldr	w9, [sp, #5212]
	cmp	w8, w9
	cset	w8, lo
LBB1_469:
LBB1_470:                               ; %lt64.exit80
	and	w8, w8, #0x1
	cbz	w8, LBB1_472
; %bb.471:
	ldr	w8, [sp, #5172]
	str	w8, [sp, #5188]
	ldr	w8, [sp, #5176]
	str	w8, [sp, #5192]
	b	LBB1_483
LBB1_472:
	ldr	w8, [sp, #5172]
	lsl	w8, w8, #1
	ldr	w9, [sp, #5176]
	ldr	w10, [sp, #5180]
	lsl	w10, w10, #1
	ldr	w11, [sp, #5184]
	str	w8, [sp, #5208]
	str	w9, [sp, #5204]
	str	w10, [sp, #5200]
	str	w11, [sp, #5196]
	ldr	w9, [sp, #5208]
	ldr	w10, [sp, #5200]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_476
; %bb.473:
	ldr	w8, [sp, #5208]
	ldr	w9, [sp, #5200]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_475
; %bb.474:
	ldr	w8, [sp, #5204]
	ldr	w9, [sp, #5196]
	cmp	w8, w9
	cset	w8, lo
LBB1_475:
LBB1_476:                               ; %lt64.exit79
	and	w8, w8, #0x1
	cbz	w8, LBB1_478
; %bb.477:
	ldr	w8, [sp, #5180]
	str	w8, [sp, #5188]
	ldr	w8, [sp, #5184]
	str	w8, [sp, #5192]
	b	LBB1_483
LBB1_478:
	ldr	w8, [sp, #5180]
	ldr	w9, [sp, #5172]
	cmp	w8, w9
	b.hs	LBB1_480
; %bb.479:
	ldr	w8, [sp, #5180]
	str	w8, [sp, #5188]
	ldr	w8, [sp, #5184]
	str	w8, [sp, #5192]
	b	LBB1_481
LBB1_480:
	ldr	w8, [sp, #5172]
	str	w8, [sp, #5188]
	ldr	w8, [sp, #5176]
	str	w8, [sp, #5192]
LBB1_481:
	b	LBB1_483
LBB1_482:
	ldr	w8, [sp, #5172]
	str	w8, [sp, #5188]
	ldr	w8, [sp, #5176]
	str	w8, [sp, #5192]
LBB1_483:                               ; %propagateFloat64NaN.exit78
	ldr	x8, [x19, #4920]
	str	x8, [sp, #4104]
	b	LBB1_624
LBB1_484:
	ldr	w8, [sp, #4072]
	ldr	w9, [sp, #4060]
	orr	w8, w8, w9
	ldr	w9, [sp, #4056]
	orr	w8, w8, w9
	cbnz	w8, LBB1_487
; %bb.485:
	b	LBB1_486
LBB1_486:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #5152]
	ldr	w8, [sp, #5152]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	str	wzr, [sp, #4028]
	mov	w8, #-524288                    ; =0xfff80000
	str	w8, [sp, #4024]
	ldr	w8, [sp, #4024]
	str	w8, [sp, #4104]
	ldr	w8, [sp, #4028]
	str	w8, [sp, #4108]
	b	LBB1_624
LBB1_487:
	ldr	w8, [sp, #4076]
	str	w8, [sp, #5140]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #5136]
	str	wzr, [sp, #5132]
	str	wzr, [sp, #5128]
	ldr	w8, [sp, #5128]
	str	w8, [sp, #5148]
	ldr	w8, [sp, #5140]
	ldr	w9, [sp, #5136]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5132]
	add	w8, w8, w9
	str	w8, [sp, #5144]
	ldr	x8, [sp, #5144]
	str	x8, [sp, #4104]
	b	LBB1_624
LBB1_488:
	ldr	w8, [sp, #4072]
	cbnz	w8, LBB1_509
; %bb.489:
	ldr	w8, [sp, #4060]
	ldr	w9, [sp, #4056]
	orr	w8, w8, w9
	cbnz	w8, LBB1_491
; %bb.490:
	ldr	w8, [sp, #4076]
	str	w8, [sp, #5116]
	str	wzr, [sp, #5112]
	str	wzr, [sp, #5108]
	str	wzr, [sp, #5104]
	ldr	w8, [sp, #5104]
	str	w8, [sp, #5124]
	ldr	w8, [sp, #5116]
	ldr	w9, [sp, #5112]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5108]
	add	w8, w8, w9
	str	w8, [sp, #5120]
	ldr	x8, [sp, #5120]
	str	x8, [sp, #4104]
	b	LBB1_624
LBB1_491:
	ldr	w8, [sp, #4060]
	ldr	w9, [sp, #4056]
	str	w8, [sp, #5052]
	str	w9, [sp, #5048]
	add	x8, sp, #4072
	str	x8, [sp, #5040]
	add	x8, sp, #4060
	str	x8, [sp, #5032]
	add	x8, sp, #4056
	str	x8, [sp, #5024]
	ldr	w8, [sp, #5052]
	cbnz	w8, LBB1_500
; %bb.492:
	ldr	w8, [sp, #5048]
	str	w8, [sp, #5100]
	str	wzr, [sp, #5096]
	ldr	w8, [sp, #5100]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_494
; %bb.493:
	ldr	w8, [sp, #5096]
	add	w8, w8, #16
	str	w8, [sp, #5096]
	ldr	w8, [sp, #5100]
	lsl	w8, w8, #16
	str	w8, [sp, #5100]
LBB1_494:
	ldr	w8, [sp, #5100]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_496
; %bb.495:
	ldr	w8, [sp, #5096]
	add	w8, w8, #8
	str	w8, [sp, #5096]
	ldr	w8, [sp, #5100]
	lsl	w8, w8, #8
	str	w8, [sp, #5100]
LBB1_496:                               ; %countLeadingZeros32.exit77
	ldr	w8, [sp, #5100]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #5096]
	add	w8, w9, w8
	str	w8, [sp, #5096]
	ldr	w8, [sp, #5096]
	sub	w8, w8, #11
	str	w8, [sp, #5020]
	ldr	w8, [sp, #5020]
	tbz	w8, #31, LBB1_498
; %bb.497:
	ldr	w8, [sp, #5048]
	ldr	w9, [sp, #5020]
	neg	w9, w9
	lsr	w8, w8, w9
	ldr	x9, [sp, #5032]
	str	w8, [x9]
	ldr	w8, [sp, #5048]
	ldr	w9, [sp, #5020]
	and	w9, w9, #0x1f
	lsl	w8, w8, w9
	ldr	x9, [sp, #5024]
	str	w8, [x9]
	b	LBB1_499
LBB1_498:
	ldr	w8, [sp, #5048]
	ldr	w9, [sp, #5020]
	lsl	w8, w8, w9
	ldr	x9, [sp, #5032]
	str	w8, [x9]
	ldr	x8, [sp, #5024]
	str	wzr, [x8]
LBB1_499:
	ldr	w8, [sp, #5020]
	neg	w8, w8
	sub	w8, w8, #31
	ldr	x9, [sp, #5040]
	str	w8, [x9]
	b	LBB1_508
LBB1_500:
	ldr	w8, [sp, #5052]
	str	w8, [sp, #5092]
	str	wzr, [sp, #5088]
	ldr	w8, [sp, #5092]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_502
; %bb.501:
	ldr	w8, [sp, #5088]
	add	w8, w8, #16
	str	w8, [sp, #5088]
	ldr	w8, [sp, #5092]
	lsl	w8, w8, #16
	str	w8, [sp, #5092]
LBB1_502:
	ldr	w8, [sp, #5092]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_504
; %bb.503:
	ldr	w8, [sp, #5088]
	add	w8, w8, #8
	str	w8, [sp, #5088]
	ldr	w8, [sp, #5092]
	lsl	w8, w8, #8
	str	w8, [sp, #5092]
LBB1_504:                               ; %countLeadingZeros32.exit76
	ldr	w8, [sp, #5092]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #5088]
	add	w8, w9, w8
	str	w8, [sp, #5088]
	ldr	w8, [sp, #5088]
	sub	w8, w8, #11
	str	w8, [sp, #5020]
	ldr	w8, [sp, #5052]
	ldr	w9, [sp, #5048]
	ldr	w10, [sp, #5020]
	ldr	x11, [sp, #5032]
	ldr	x12, [sp, #5024]
	str	w8, [sp, #5084]
	str	w9, [sp, #5080]
	str	w10, [sp, #5076]
	str	x11, [sp, #5064]
	str	x12, [sp, #5056]
	ldr	w8, [sp, #5080]
	ldr	w9, [sp, #5076]
	lsl	w8, w8, w9
	ldr	x9, [sp, #5056]
	str	w8, [x9]
	ldr	w8, [sp, #5076]
	cbnz	w8, LBB1_506
; %bb.505:
	ldr	w8, [sp, #5084]
	b	LBB1_507
LBB1_506:
	ldr	w8, [sp, #5084]
	ldr	w9, [sp, #5076]
	lsl	w8, w8, w9
	ldr	w9, [sp, #5080]
	ldr	w10, [sp, #5076]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_507:                               ; %shortShift64Left.exit75
	ldr	x9, [sp, #5064]
	str	w8, [x9]
	ldr	w8, [sp, #5020]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #5040]
	str	w8, [x9]
LBB1_508:                               ; %normalizeFloat64Subnormal.exit74
	b	LBB1_509
LBB1_509:
	ldr	w8, [sp, #4068]
	cbnz	w8, LBB1_530
; %bb.510:
	ldr	w8, [sp, #4052]
	ldr	w9, [sp, #4048]
	orr	w8, w8, w9
	cbnz	w8, LBB1_512
; %bb.511:
	ldr	w8, [sp, #4076]
	str	w8, [sp, #5008]
	str	wzr, [sp, #5004]
	str	wzr, [sp, #5000]
	str	wzr, [sp, #4996]
	ldr	w8, [sp, #4996]
	str	w8, [sp, #5016]
	ldr	w8, [sp, #5008]
	ldr	w9, [sp, #5004]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #5000]
	add	w8, w8, w9
	str	w8, [sp, #5012]
	ldr	x8, [x19, #4744]
	str	x8, [sp, #4104]
	b	LBB1_624
LBB1_512:
	ldr	w8, [sp, #4052]
	ldr	w9, [sp, #4048]
	str	w8, [sp, #4948]
	str	w9, [sp, #4944]
	add	x8, sp, #4068
	str	x8, [sp, #4936]
	add	x8, sp, #4052
	str	x8, [sp, #4928]
	add	x8, sp, #4048
	str	x8, [sp, #4920]
	ldr	w8, [sp, #4948]
	cbnz	w8, LBB1_521
; %bb.513:
	ldr	w8, [sp, #4944]
	str	w8, [sp, #4992]
	str	wzr, [sp, #4988]
	ldr	w8, [sp, #4992]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_515
; %bb.514:
	ldr	w8, [sp, #4988]
	add	w8, w8, #16
	str	w8, [sp, #4988]
	ldr	w8, [sp, #4992]
	lsl	w8, w8, #16
	str	w8, [sp, #4992]
LBB1_515:
	ldr	w8, [sp, #4992]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_517
; %bb.516:
	ldr	w8, [sp, #4988]
	add	w8, w8, #8
	str	w8, [sp, #4988]
	ldr	w8, [sp, #4992]
	lsl	w8, w8, #8
	str	w8, [sp, #4992]
LBB1_517:                               ; %countLeadingZeros32.exit73
	ldr	w8, [sp, #4992]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #4988]
	add	w8, w9, w8
	str	w8, [sp, #4988]
	ldr	w8, [sp, #4988]
	sub	w8, w8, #11
	str	w8, [sp, #4916]
	ldr	w8, [sp, #4916]
	tbz	w8, #31, LBB1_519
; %bb.518:
	ldr	w8, [sp, #4944]
	ldr	w9, [sp, #4916]
	neg	w9, w9
	lsr	w8, w8, w9
	ldr	x9, [sp, #4928]
	str	w8, [x9]
	ldr	w8, [sp, #4944]
	ldr	w9, [sp, #4916]
	and	w9, w9, #0x1f
	lsl	w8, w8, w9
	ldr	x9, [sp, #4920]
	str	w8, [x9]
	b	LBB1_520
LBB1_519:
	ldr	w8, [sp, #4944]
	ldr	w9, [sp, #4916]
	lsl	w8, w8, w9
	ldr	x9, [sp, #4928]
	str	w8, [x9]
	ldr	x8, [sp, #4920]
	str	wzr, [x8]
LBB1_520:
	ldr	w8, [sp, #4916]
	neg	w8, w8
	sub	w8, w8, #31
	ldr	x9, [sp, #4936]
	str	w8, [x9]
	b	LBB1_529
LBB1_521:
	ldr	w8, [sp, #4948]
	str	w8, [sp, #4984]
	str	wzr, [sp, #4980]
	ldr	w8, [sp, #4984]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_523
; %bb.522:
	ldr	w8, [sp, #4980]
	add	w8, w8, #16
	str	w8, [sp, #4980]
	ldr	w8, [sp, #4984]
	lsl	w8, w8, #16
	str	w8, [sp, #4984]
LBB1_523:
	ldr	w8, [sp, #4984]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_525
; %bb.524:
	ldr	w8, [sp, #4980]
	add	w8, w8, #8
	str	w8, [sp, #4980]
	ldr	w8, [sp, #4984]
	lsl	w8, w8, #8
	str	w8, [sp, #4984]
LBB1_525:                               ; %countLeadingZeros32.exit72
	ldr	w8, [sp, #4984]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #4980]
	add	w8, w9, w8
	str	w8, [sp, #4980]
	ldr	w8, [sp, #4980]
	sub	w8, w8, #11
	str	w8, [sp, #4916]
	ldr	w8, [sp, #4948]
	ldr	w9, [sp, #4944]
	ldr	w10, [sp, #4916]
	ldr	x11, [sp, #4928]
	ldr	x12, [sp, #4920]
	str	w8, [sp, #4976]
	str	w9, [sp, #4972]
	str	w10, [sp, #4968]
	str	x11, [sp, #4960]
	str	x12, [sp, #4952]
	ldr	w8, [sp, #4972]
	ldr	w9, [sp, #4968]
	lsl	w8, w8, w9
	ldr	x9, [sp, #4952]
	str	w8, [x9]
	ldr	w8, [sp, #4968]
	cbnz	w8, LBB1_527
; %bb.526:
	ldr	w8, [sp, #4976]
	b	LBB1_528
LBB1_527:
	ldr	w8, [sp, #4976]
	ldr	w9, [sp, #4968]
	lsl	w8, w8, w9
	ldr	w9, [sp, #4972]
	ldr	w10, [sp, #4968]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_528:                               ; %shortShift64Left.exit71
	ldr	x9, [sp, #4960]
	str	w8, [x9]
	ldr	w8, [sp, #4916]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #4936]
	str	w8, [x9]
LBB1_529:                               ; %normalizeFloat64Subnormal.exit70
	b	LBB1_530
LBB1_530:
	ldr	w8, [sp, #4072]
	ldr	w9, [sp, #4068]
	add	w8, w8, w9
	sub	w8, w8, #1024
	str	w8, [sp, #4064]
	ldr	w8, [sp, #4060]
	orr	w8, w8, #0x100000
	str	w8, [sp, #4060]
	ldr	w8, [sp, #4052]
	ldr	w9, [sp, #4048]
	str	w8, [sp, #4912]
	str	w9, [sp, #4908]
	mov	w8, #12                         ; =0xc
	str	w8, [sp, #4904]
	add	x8, sp, #4052
	str	x8, [sp, #4896]
	add	x8, sp, #4048
	str	x8, [sp, #4888]
	ldr	w8, [sp, #4908]
	ldr	w9, [sp, #4904]
	lsl	w8, w8, w9
	ldr	x9, [sp, #4888]
	str	w8, [x9]
	ldr	w8, [sp, #4904]
	cbnz	w8, LBB1_532
; %bb.531:
	ldr	w8, [sp, #4912]
	b	LBB1_533
LBB1_532:
	ldr	w8, [sp, #4912]
	ldr	w9, [sp, #4904]
	lsl	w8, w8, w9
	ldr	w9, [sp, #4908]
	ldr	w10, [sp, #4904]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_533:                               ; %shortShift64Left.exit69
	ldr	x9, [sp, #4896]
	str	w8, [x9]
	ldr	w8, [sp, #4060]
	ldr	w9, [sp, #4056]
	ldr	w10, [sp, #4052]
	ldr	w11, [sp, #4048]
	str	w8, [sp, #4536]
	str	w9, [sp, #4532]
	str	w10, [sp, #4528]
	str	w11, [sp, #4524]
	add	x8, sp, #4044
	str	x8, [sp, #4512]
	add	x8, sp, #4040
	str	x8, [sp, #4504]
	add	x8, sp, #4036
	str	x8, [sp, #4496]
	add	x8, sp, #4032
	str	x8, [sp, #4488]
	ldr	w8, [sp, #4532]
	ldr	w9, [sp, #4524]
	str	w8, [sp, #4884]
	str	w9, [sp, #4880]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #380
	str	x8, [sp, #4872]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #376
	str	x8, [sp, #4864]
	ldr	w8, [sp, #4884]
	strh	w8, [sp, #4860]
	ldr	w8, [sp, #4884]
	lsr	w8, w8, #16
	strh	w8, [sp, #4862]
	ldr	w8, [sp, #4880]
	strh	w8, [sp, #4856]
	ldr	w8, [sp, #4880]
	lsr	w8, w8, #16
	strh	w8, [sp, #4858]
	ldrh	w8, [sp, #4860]
	ldrh	w9, [sp, #4856]
	mul	w8, w8, w9
	str	w8, [sp, #4840]
	ldrh	w8, [sp, #4860]
	ldrh	w9, [sp, #4858]
	mul	w8, w8, w9
	str	w8, [sp, #4848]
	ldrh	w8, [sp, #4862]
	ldrh	w9, [sp, #4856]
	mul	w8, w8, w9
	str	w8, [sp, #4844]
	ldrh	w8, [sp, #4862]
	ldrh	w9, [sp, #4858]
	mul	w8, w8, w9
	str	w8, [sp, #4852]
	ldr	w8, [sp, #4844]
	ldr	w9, [sp, #4848]
	add	w8, w9, w8
	str	w8, [sp, #4848]
	ldr	w8, [sp, #4848]
	ldr	w9, [sp, #4844]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #4848]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #4852]
	add	w8, w9, w8
	str	w8, [sp, #4852]
	ldr	w8, [sp, #4848]
	lsl	w8, w8, #16
	str	w8, [sp, #4848]
	ldr	w8, [sp, #4848]
	ldr	w9, [sp, #4840]
	add	w8, w9, w8
	str	w8, [sp, #4840]
	ldr	w8, [sp, #4840]
	ldr	w9, [sp, #4848]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #4852]
	add	w8, w9, w8
	str	w8, [sp, #4852]
	ldr	w8, [sp, #4840]
	ldr	x9, [sp, #4864]
	str	w8, [x9]
	ldr	w8, [sp, #4852]
	ldr	x9, [sp, #4872]
	str	w8, [x9]
	ldr	w8, [sp, #4532]
	ldr	w9, [sp, #4528]
	str	w8, [sp, #4836]
	str	w9, [sp, #4832]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #384
	str	x8, [sp, #4824]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #368
	str	x8, [sp, #4816]
	ldr	w8, [sp, #4836]
	strh	w8, [sp, #4812]
	ldr	w8, [sp, #4836]
	lsr	w8, w8, #16
	strh	w8, [sp, #4814]
	ldr	w8, [sp, #4832]
	strh	w8, [sp, #4808]
	ldr	w8, [sp, #4832]
	lsr	w8, w8, #16
	strh	w8, [sp, #4810]
	ldrh	w8, [sp, #4812]
	ldrh	w9, [sp, #4808]
	mul	w8, w8, w9
	str	w8, [sp, #4792]
	ldrh	w8, [sp, #4812]
	ldrh	w9, [sp, #4810]
	mul	w8, w8, w9
	str	w8, [sp, #4800]
	ldrh	w8, [sp, #4814]
	ldrh	w9, [sp, #4808]
	mul	w8, w8, w9
	str	w8, [sp, #4796]
	ldrh	w8, [sp, #4814]
	ldrh	w9, [sp, #4810]
	mul	w8, w8, w9
	str	w8, [sp, #4804]
	ldr	w8, [sp, #4796]
	ldr	w9, [sp, #4800]
	add	w8, w9, w8
	str	w8, [sp, #4800]
	ldr	w8, [sp, #4800]
	ldr	w9, [sp, #4796]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #4800]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #4804]
	add	w8, w9, w8
	str	w8, [sp, #4804]
	ldr	w8, [sp, #4800]
	lsl	w8, w8, #16
	str	w8, [sp, #4800]
	ldr	w8, [sp, #4800]
	ldr	w9, [sp, #4792]
	add	w8, w9, w8
	str	w8, [sp, #4792]
	ldr	w8, [sp, #4792]
	ldr	w9, [sp, #4800]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #4804]
	add	w8, w9, w8
	str	w8, [sp, #4804]
	ldr	w8, [sp, #4792]
	ldr	x9, [sp, #4816]
	str	w8, [x9]
	ldr	w8, [sp, #4804]
	ldr	x9, [sp, #4824]
	str	w8, [x9]
	ldr	w8, [sp, #4480]
	ldr	w9, [sp, #4464]
	ldr	w10, [sp, #4476]
	str	w8, [sp, #4788]
	str	w9, [sp, #4784]
	str	wzr, [sp, #4780]
	str	w10, [sp, #4776]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #384
	str	x8, [sp, #4768]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #380
	str	x8, [sp, #4760]
	ldr	w8, [sp, #4784]
	ldr	w9, [sp, #4776]
	add	w8, w8, w9
	str	w8, [sp, #4756]
	ldr	w8, [sp, #4756]
	ldr	x9, [sp, #4760]
	str	w8, [x9]
	ldr	w8, [sp, #4788]
	ldr	w9, [sp, #4780]
	add	w8, w8, w9
	ldr	w9, [sp, #4756]
	ldr	w10, [sp, #4784]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #4768]
	str	w8, [x9]
	ldr	w8, [sp, #4536]
	ldr	w9, [sp, #4528]
	str	w8, [sp, #4752]
	str	w9, [sp, #4748]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #388
	str	x8, [sp, #4736]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #372
	str	x8, [sp, #4728]
	ldr	w8, [sp, #4752]
	strh	w8, [sp, #4724]
	ldr	w8, [sp, #4752]
	lsr	w8, w8, #16
	strh	w8, [sp, #4726]
	ldr	w8, [sp, #4748]
	strh	w8, [sp, #4720]
	ldr	w8, [sp, #4748]
	lsr	w8, w8, #16
	strh	w8, [sp, #4722]
	ldrh	w8, [sp, #4724]
	ldrh	w9, [sp, #4720]
	mul	w8, w8, w9
	str	w8, [sp, #4704]
	ldrh	w8, [sp, #4724]
	ldrh	w9, [sp, #4722]
	mul	w8, w8, w9
	str	w8, [sp, #4712]
	ldrh	w8, [sp, #4726]
	ldrh	w9, [sp, #4720]
	mul	w8, w8, w9
	str	w8, [sp, #4708]
	ldrh	w8, [sp, #4726]
	ldrh	w9, [sp, #4722]
	mul	w8, w8, w9
	str	w8, [sp, #4716]
	ldr	w8, [sp, #4708]
	ldr	w9, [sp, #4712]
	add	w8, w9, w8
	str	w8, [sp, #4712]
	ldr	w8, [sp, #4712]
	ldr	w9, [sp, #4708]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #4712]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #4716]
	add	w8, w9, w8
	str	w8, [sp, #4716]
	ldr	w8, [sp, #4712]
	lsl	w8, w8, #16
	str	w8, [sp, #4712]
	ldr	w8, [sp, #4712]
	ldr	w9, [sp, #4704]
	add	w8, w9, w8
	str	w8, [sp, #4704]
	ldr	w8, [sp, #4704]
	ldr	w9, [sp, #4712]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #4716]
	add	w8, w9, w8
	str	w8, [sp, #4716]
	ldr	w8, [sp, #4704]
	ldr	x9, [sp, #4728]
	str	w8, [x9]
	ldr	w8, [sp, #4716]
	ldr	x9, [sp, #4736]
	str	w8, [x9]
	ldr	w8, [sp, #4484]
	ldr	w9, [sp, #4468]
	ldr	w10, [sp, #4480]
	str	w8, [sp, #4700]
	str	w9, [sp, #4696]
	str	wzr, [sp, #4692]
	str	w10, [sp, #4688]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #388
	str	x8, [sp, #4680]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #384
	str	x8, [sp, #4672]
	ldr	w8, [sp, #4696]
	ldr	w9, [sp, #4688]
	add	w8, w8, w9
	str	w8, [sp, #4668]
	ldr	w8, [sp, #4668]
	ldr	x9, [sp, #4672]
	str	w8, [x9]
	ldr	w8, [sp, #4700]
	ldr	w9, [sp, #4692]
	add	w8, w8, w9
	ldr	w9, [sp, #4668]
	ldr	w10, [sp, #4696]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #4680]
	str	w8, [x9]
	ldr	w8, [sp, #4536]
	ldr	w9, [sp, #4524]
	str	w8, [sp, #4664]
	str	w9, [sp, #4660]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #372
	str	x8, [sp, #4648]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #368
	str	x8, [sp, #4640]
	ldr	w8, [sp, #4664]
	strh	w8, [sp, #4636]
	ldr	w8, [sp, #4664]
	lsr	w8, w8, #16
	strh	w8, [sp, #4638]
	ldr	w8, [sp, #4660]
	strh	w8, [sp, #4632]
	ldr	w8, [sp, #4660]
	lsr	w8, w8, #16
	strh	w8, [sp, #4634]
	ldrh	w8, [sp, #4636]
	ldrh	w9, [sp, #4632]
	mul	w8, w8, w9
	str	w8, [sp, #4616]
	ldrh	w8, [sp, #4636]
	ldrh	w9, [sp, #4634]
	mul	w8, w8, w9
	str	w8, [sp, #4624]
	ldrh	w8, [sp, #4638]
	ldrh	w9, [sp, #4632]
	mul	w8, w8, w9
	str	w8, [sp, #4620]
	ldrh	w8, [sp, #4638]
	ldrh	w9, [sp, #4634]
	mul	w8, w8, w9
	str	w8, [sp, #4628]
	ldr	w8, [sp, #4620]
	ldr	w9, [sp, #4624]
	add	w8, w9, w8
	str	w8, [sp, #4624]
	ldr	w8, [sp, #4624]
	ldr	w9, [sp, #4620]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #4624]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #4628]
	add	w8, w9, w8
	str	w8, [sp, #4628]
	ldr	w8, [sp, #4624]
	lsl	w8, w8, #16
	str	w8, [sp, #4624]
	ldr	w8, [sp, #4624]
	ldr	w9, [sp, #4616]
	add	w8, w9, w8
	str	w8, [sp, #4616]
	ldr	w8, [sp, #4616]
	ldr	w9, [sp, #4624]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #4628]
	add	w8, w9, w8
	str	w8, [sp, #4628]
	ldr	w8, [sp, #4616]
	ldr	x9, [sp, #4640]
	str	w8, [x9]
	ldr	w8, [sp, #4628]
	ldr	x9, [sp, #4648]
	str	w8, [x9]
	ldr	w8, [sp, #4468]
	ldr	w9, [sp, #4464]
	ldr	w10, [sp, #4476]
	str	w8, [sp, #4612]
	str	w9, [sp, #4608]
	str	wzr, [sp, #4604]
	str	w10, [sp, #4600]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #372
	str	x8, [sp, #4592]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #380
	str	x8, [sp, #4584]
	ldr	w8, [sp, #4608]
	ldr	w9, [sp, #4600]
	add	w8, w8, w9
	str	w8, [sp, #4580]
	ldr	w8, [sp, #4580]
	ldr	x9, [sp, #4584]
	str	w8, [x9]
	ldr	w8, [sp, #4612]
	ldr	w9, [sp, #4604]
	add	w8, w8, w9
	ldr	w9, [sp, #4580]
	ldr	w10, [sp, #4608]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #4592]
	str	w8, [x9]
	ldr	w8, [sp, #4484]
	ldr	w9, [sp, #4480]
	ldr	w10, [sp, #4468]
	str	w8, [sp, #4576]
	str	w9, [sp, #4572]
	str	wzr, [sp, #4568]
	str	w10, [sp, #4564]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #388
	str	x8, [sp, #4552]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #384
	str	x8, [sp, #4544]
	ldr	w8, [sp, #4572]
	ldr	w9, [sp, #4564]
	add	w8, w8, w9
	str	w8, [sp, #4540]
	ldr	w8, [sp, #4540]
	ldr	x9, [sp, #4544]
	str	w8, [x9]
	ldr	w8, [sp, #4576]
	ldr	w9, [sp, #4568]
	add	w8, w8, w9
	ldr	w9, [sp, #4540]
	ldr	w10, [sp, #4572]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #4552]
	str	w8, [x9]
	ldr	w8, [sp, #4472]
	ldr	x9, [sp, #4488]
	str	w8, [x9]
	ldr	w8, [sp, #4476]
	ldr	x9, [sp, #4496]
	str	w8, [x9]
	ldr	w8, [sp, #4480]
	ldr	x9, [sp, #4504]
	str	w8, [x9]
	ldr	w8, [sp, #4484]
	ldr	x9, [sp, #4512]
	str	w8, [x9]
	ldr	w8, [sp, #4044]
	ldr	w9, [sp, #4040]
	ldr	w10, [sp, #4060]
	ldr	w11, [sp, #4056]
	str	w8, [sp, #4460]
	str	w9, [sp, #4456]
	str	w10, [sp, #4452]
	str	w11, [sp, #4448]
	add	x8, sp, #4044
	str	x8, [sp, #4440]
	add	x8, sp, #4040
	str	x8, [sp, #4432]
	ldr	w8, [sp, #4456]
	ldr	w9, [sp, #4448]
	add	w8, w8, w9
	str	w8, [sp, #4428]
	ldr	w8, [sp, #4428]
	ldr	x9, [sp, #4432]
	str	w8, [x9]
	ldr	w8, [sp, #4460]
	ldr	w9, [sp, #4452]
	add	w8, w8, w9
	ldr	w9, [sp, #4428]
	ldr	w10, [sp, #4456]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #4440]
	str	w8, [x9]
	ldr	w8, [sp, #4032]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #4036]
	orr	w8, w9, w8
	str	w8, [sp, #4036]
	ldr	w8, [sp, #4044]
	mov	w9, #2097152                    ; =0x200000
	cmp	w9, w8
	b.hi	LBB1_550
; %bb.534:
	ldr	w8, [sp, #4044]
	ldr	w9, [sp, #4040]
	ldr	w10, [sp, #4036]
	str	w8, [sp, #4424]
	str	w9, [sp, #4420]
	str	w10, [sp, #4416]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #4412]
	add	x8, sp, #4044
	str	x8, [sp, #4400]
	add	x8, sp, #4040
	str	x8, [sp, #4392]
	add	x8, sp, #4036
	str	x8, [sp, #4384]
	ldr	w8, [sp, #4412]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #4368]
	ldr	w8, [sp, #4412]
	cbnz	w8, LBB1_536
; %bb.535:
	ldr	w8, [sp, #4416]
	str	w8, [sp, #4372]
	ldr	w8, [sp, #4420]
	str	w8, [sp, #4376]
	ldr	w8, [sp, #4424]
	str	w8, [sp, #4380]
	b	LBB1_549
LBB1_536:
	ldr	w8, [sp, #4412]
	cmp	w8, #32
	b.ge	LBB1_538
; %bb.537:
	ldr	w8, [sp, #4420]
	ldr	w9, [sp, #4368]
	lsl	w8, w8, w9
	str	w8, [sp, #4372]
	ldr	w8, [sp, #4424]
	ldr	w9, [sp, #4368]
	lsl	w8, w8, w9
	ldr	w9, [sp, #4420]
	ldr	w10, [sp, #4412]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #4376]
	ldr	w8, [sp, #4424]
	ldr	w9, [sp, #4412]
	lsr	w8, w8, w9
	str	w8, [sp, #4380]
	b	LBB1_548
LBB1_538:
	ldr	w8, [sp, #4412]
	cmp	w8, #32
	b.ne	LBB1_540
; %bb.539:
	ldr	w8, [sp, #4420]
	str	w8, [sp, #4372]
	ldr	w8, [sp, #4424]
	str	w8, [sp, #4376]
	b	LBB1_547
LBB1_540:
	ldr	w8, [sp, #4420]
	ldr	w9, [sp, #4416]
	orr	w8, w9, w8
	str	w8, [sp, #4416]
	ldr	w8, [sp, #4412]
	cmp	w8, #64
	b.ge	LBB1_542
; %bb.541:
	ldr	w8, [sp, #4424]
	ldr	w9, [sp, #4368]
	lsl	w8, w8, w9
	str	w8, [sp, #4372]
	ldr	w8, [sp, #4424]
	ldr	w9, [sp, #4412]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	str	w8, [sp, #4376]
	b	LBB1_546
LBB1_542:
	ldr	w8, [sp, #4412]
	cmp	w8, #64
	b.ne	LBB1_544
; %bb.543:
	ldr	w8, [sp, #4424]
	b	LBB1_545
LBB1_544:
	ldr	w8, [sp, #4424]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
LBB1_545:
	str	w8, [sp, #4372]
	str	wzr, [sp, #4376]
LBB1_546:
	b	LBB1_547
LBB1_547:
	str	wzr, [sp, #4380]
LBB1_548:
	ldr	w8, [sp, #4416]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #4372]
	orr	w8, w9, w8
	str	w8, [sp, #4372]
LBB1_549:                               ; %shift64ExtraRightJamming.exit68
	ldr	w8, [sp, #4372]
	ldr	x9, [sp, #4384]
	str	w8, [x9]
	ldr	w8, [sp, #4376]
	ldr	x9, [sp, #4392]
	str	w8, [x9]
	ldr	w8, [sp, #4380]
	ldr	x9, [sp, #4400]
	str	w8, [x9]
	ldr	w8, [sp, #4064]
	add	w8, w8, #1
	str	w8, [sp, #4064]
LBB1_550:
	ldr	w8, [sp, #4076]
	ldr	w9, [sp, #4064]
	ldr	w10, [sp, #4044]
	ldr	w11, [sp, #4040]
	ldr	w12, [sp, #4036]
	str	w8, [sp, #4144]
	str	w9, [sp, #4140]
	str	w10, [sp, #4136]
	str	w11, [sp, #4132]
	str	w12, [sp, #4128]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #4124]
	ldr	w8, [sp, #4124]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #4120]
	ldr	w8, [sp, #4128]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #4116]
	ldr	w8, [sp, #4120]
	cbnz	w8, LBB1_562
; %bb.551:
	ldr	w8, [sp, #4124]
	cmp	w8, #1
	b.ne	LBB1_553
; %bb.552:
	str	wzr, [sp, #4116]
	b	LBB1_561
LBB1_553:
	ldr	w8, [sp, #4144]
	cbz	w8, LBB1_557
; %bb.554:
	ldr	w8, [sp, #4124]
	cmp	w8, #2
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_556
; %bb.555:
	ldr	w8, [sp, #4128]
	cmp	w8, #0
	cset	w8, ne
LBB1_556:
	and	w8, w8, #0x1
	str	w8, [sp, #4116]
	b	LBB1_560
LBB1_557:
	ldr	w8, [sp, #4124]
	cmp	w8, #3
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_559
; %bb.558:
	ldr	w8, [sp, #4128]
	cmp	w8, #0
	cset	w8, ne
LBB1_559:
	and	w8, w8, #0x1
	str	w8, [sp, #4116]
LBB1_560:
	b	LBB1_561
LBB1_561:
	b	LBB1_562
LBB1_562:
	ldr	w8, [sp, #4140]
	uxth	w8, w8
	mov	w9, #2045                       ; =0x7fd
	cmp	w9, w8
	b.gt	LBB1_615
; %bb.563:
	ldr	w8, [sp, #4140]
	mov	w9, #2045                       ; =0x7fd
	cmp	w9, w8
	b.lt	LBB1_569
; %bb.564:
	ldr	w8, [sp, #4140]
	cmp	w8, #2045
	b.ne	LBB1_576
; %bb.565:
	ldr	w8, [sp, #4136]
	ldr	w9, [sp, #4132]
	mov	w10, #2097151                   ; =0x1fffff
	str	w10, [sp, #4364]
	mov	w10, #-1                        ; =0xffffffff
	str	w10, [sp, #4360]
	str	w8, [sp, #4356]
	str	w9, [sp, #4352]
	ldr	w8, [sp, #4364]
	ldr	w9, [sp, #4356]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_567
; %bb.566:
	ldr	w8, [sp, #4360]
	ldr	w9, [sp, #4352]
	cmp	w8, w9
	cset	w8, eq
LBB1_567:                               ; %eq64.exit67
	and	w8, w8, #0x1
	cbz	w8, LBB1_576
; %bb.568:
	ldr	w8, [sp, #4116]
	cbz	w8, LBB1_576
LBB1_569:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #4348]
	ldr	w8, [sp, #4348]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #4124]
	cmp	w8, #1
	b.eq	LBB1_574
; %bb.570:
	ldr	w8, [sp, #4144]
	cbz	w8, LBB1_572
; %bb.571:
	ldr	w8, [sp, #4124]
	cmp	w8, #3
	b.eq	LBB1_574
LBB1_572:
	ldr	w8, [sp, #4144]
	cbnz	w8, LBB1_575
; %bb.573:
	ldr	w8, [sp, #4124]
	cmp	w8, #2
	b.ne	LBB1_575
LBB1_574:
	ldr	w8, [sp, #4144]
	str	w8, [sp, #4336]
	mov	w8, #2046                       ; =0x7fe
	str	w8, [sp, #4332]
	mov	w8, #1048575                    ; =0xfffff
	str	w8, [sp, #4328]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #4324]
	ldr	w8, [sp, #4324]
	str	w8, [sp, #4344]
	ldr	w8, [sp, #4336]
	ldr	w9, [sp, #4332]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4328]
	add	w8, w8, w9
	str	w8, [sp, #4340]
	ldr	x8, [x19, #4072]
	str	x8, [x19, #3880]
	b	LBB1_623
LBB1_575:
	ldr	w8, [sp, #4144]
	str	w8, [sp, #4312]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #4308]
	str	wzr, [sp, #4304]
	str	wzr, [sp, #4300]
	ldr	w8, [sp, #4300]
	str	w8, [sp, #4320]
	ldr	w8, [sp, #4312]
	ldr	w9, [sp, #4308]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4304]
	add	w8, w8, w9
	str	w8, [sp, #4316]
	ldr	x8, [x19, #4048]
	str	x8, [x19, #3880]
	b	LBB1_623
LBB1_576:
	ldr	w8, [sp, #4140]
	tbz	w8, #31, LBB1_614
; %bb.577:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB1_585
; %bb.578:
	ldr	w9, [sp, #4140]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB1_585
; %bb.579:
	ldr	w9, [sp, #4116]
	mov	w8, #1                          ; =0x1
	cbz	w9, LBB1_585
; %bb.580:
	ldr	w8, [sp, #4136]
	ldr	w9, [sp, #4132]
	str	w8, [sp, #4296]
	str	w9, [sp, #4292]
	mov	w8, #2097151                    ; =0x1fffff
	str	w8, [sp, #4288]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #4284]
	ldr	w9, [sp, #4296]
	ldr	w10, [sp, #4288]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_584
; %bb.581:
	ldr	w8, [sp, #4296]
	ldr	w9, [sp, #4288]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_583
; %bb.582:
	ldr	w8, [sp, #4292]
	ldr	w9, [sp, #4284]
	cmp	w8, w9
	cset	w8, lo
LBB1_583:
LBB1_584:                               ; %lt64.exit66
	and	w8, w8, #0x1
	cmp	w8, #0
	cset	w8, ne
LBB1_585:
	and	w8, w8, #0x1
	str	w8, [sp, #4112]
	ldr	w8, [sp, #4136]
	ldr	w9, [sp, #4132]
	ldr	w10, [sp, #4128]
	ldr	w11, [sp, #4140]
	neg	w11, w11
	str	w8, [sp, #4280]
	str	w9, [sp, #4276]
	str	w10, [sp, #4272]
	str	w11, [sp, #4268]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #40
	str	x8, [sp, #4256]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #36
	str	x8, [sp, #4248]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #32
	str	x8, [sp, #4240]
	ldr	w8, [sp, #4268]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #4224]
	ldr	w8, [sp, #4268]
	cbnz	w8, LBB1_587
; %bb.586:
	ldr	w8, [sp, #4272]
	str	w8, [sp, #4228]
	ldr	w8, [sp, #4276]
	str	w8, [sp, #4232]
	ldr	w8, [sp, #4280]
	str	w8, [sp, #4236]
	b	LBB1_600
LBB1_587:
	ldr	w8, [sp, #4268]
	cmp	w8, #32
	b.ge	LBB1_589
; %bb.588:
	ldr	w8, [sp, #4276]
	ldr	w9, [sp, #4224]
	lsl	w8, w8, w9
	str	w8, [sp, #4228]
	ldr	w8, [sp, #4280]
	ldr	w9, [sp, #4224]
	lsl	w8, w8, w9
	ldr	w9, [sp, #4276]
	ldr	w10, [sp, #4268]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #4232]
	ldr	w8, [sp, #4280]
	ldr	w9, [sp, #4268]
	lsr	w8, w8, w9
	str	w8, [sp, #4236]
	b	LBB1_599
LBB1_589:
	ldr	w8, [sp, #4268]
	cmp	w8, #32
	b.ne	LBB1_591
; %bb.590:
	ldr	w8, [sp, #4276]
	str	w8, [sp, #4228]
	ldr	w8, [sp, #4280]
	str	w8, [sp, #4232]
	b	LBB1_598
LBB1_591:
	ldr	w8, [sp, #4276]
	ldr	w9, [sp, #4272]
	orr	w8, w9, w8
	str	w8, [sp, #4272]
	ldr	w8, [sp, #4268]
	cmp	w8, #64
	b.ge	LBB1_593
; %bb.592:
	ldr	w8, [sp, #4280]
	ldr	w9, [sp, #4224]
	lsl	w8, w8, w9
	str	w8, [sp, #4228]
	ldr	w8, [sp, #4280]
	ldr	w9, [sp, #4268]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	str	w8, [sp, #4232]
	b	LBB1_597
LBB1_593:
	ldr	w8, [sp, #4268]
	cmp	w8, #64
	b.ne	LBB1_595
; %bb.594:
	ldr	w8, [sp, #4280]
	b	LBB1_596
LBB1_595:
	ldr	w8, [sp, #4280]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
LBB1_596:
	str	w8, [sp, #4228]
	str	wzr, [sp, #4232]
LBB1_597:
	b	LBB1_598
LBB1_598:
	str	wzr, [sp, #4236]
LBB1_599:
	ldr	w8, [sp, #4272]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #4228]
	orr	w8, w9, w8
	str	w8, [sp, #4228]
LBB1_600:                               ; %shift64ExtraRightJamming.exit65
	ldr	w8, [sp, #4228]
	ldr	x9, [sp, #4240]
	str	w8, [x9]
	ldr	w8, [sp, #4232]
	ldr	x9, [sp, #4248]
	str	w8, [x9]
	ldr	w8, [sp, #4236]
	ldr	x9, [sp, #4256]
	str	w8, [x9]
	str	wzr, [sp, #4140]
	ldr	w8, [sp, #4112]
	cbz	w8, LBB1_603
; %bb.601:
	ldr	w8, [sp, #4128]
	cbz	w8, LBB1_603
; %bb.602:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #4220]
	ldr	w8, [sp, #4220]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_603:
	ldr	w8, [sp, #4120]
	cbz	w8, LBB1_605
; %bb.604:
	ldr	w8, [sp, #4128]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #4116]
	b	LBB1_613
LBB1_605:
	ldr	w8, [sp, #4144]
	cbz	w8, LBB1_609
; %bb.606:
	ldr	w8, [sp, #4124]
	cmp	w8, #2
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_608
; %bb.607:
	ldr	w8, [sp, #4128]
	cmp	w8, #0
	cset	w8, ne
LBB1_608:
	and	w8, w8, #0x1
	str	w8, [sp, #4116]
	b	LBB1_612
LBB1_609:
	ldr	w8, [sp, #4124]
	cmp	w8, #3
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_611
; %bb.610:
	ldr	w8, [sp, #4128]
	cmp	w8, #0
	cset	w8, ne
LBB1_611:
	and	w8, w8, #0x1
	str	w8, [sp, #4116]
LBB1_612:
	b	LBB1_613
LBB1_613:
	b	LBB1_614
LBB1_614:
	b	LBB1_615
LBB1_615:
	ldr	w8, [sp, #4128]
	cbz	w8, LBB1_617
; %bb.616:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_617:
	ldr	w8, [sp, #4116]
	cbz	w8, LBB1_619
; %bb.618:
	ldr	w8, [sp, #4136]
	ldr	w9, [sp, #4132]
	str	w8, [sp, #4216]
	str	w9, [sp, #4212]
	str	wzr, [sp, #4208]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #4204]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #40
	str	x8, [sp, #4192]
	add	x8, sp, #1, lsl #12             ; =4096
	add	x8, x8, #36
	str	x8, [sp, #4184]
	ldr	w8, [sp, #4212]
	ldr	w9, [sp, #4204]
	add	w8, w8, w9
	str	w8, [sp, #4180]
	ldr	w8, [sp, #4180]
	ldr	x9, [sp, #4184]
	str	w8, [x9]
	ldr	w8, [sp, #4216]
	ldr	w9, [sp, #4208]
	add	w8, w8, w9
	ldr	w9, [sp, #4180]
	ldr	w10, [sp, #4212]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #4192]
	str	w8, [x9]
	ldr	w8, [sp, #4128]
	ldr	w9, [sp, #4128]
	add	w8, w8, w9
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #4120]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #4132]
	and	w8, w9, w8
	str	w8, [sp, #4132]
	b	LBB1_622
LBB1_619:
	ldr	w8, [sp, #4136]
	ldr	w9, [sp, #4132]
	orr	w8, w8, w9
	cbnz	w8, LBB1_621
; %bb.620:
	str	wzr, [sp, #4140]
LBB1_621:
	b	LBB1_622
LBB1_622:
	ldr	w8, [sp, #4144]
	ldr	w9, [sp, #4140]
	ldr	w10, [sp, #4136]
	ldr	w11, [sp, #4132]
	str	w8, [sp, #4168]
	str	w9, [sp, #4164]
	str	w10, [sp, #4160]
	str	w11, [sp, #4156]
	ldr	w8, [sp, #4156]
	str	w8, [sp, #4176]
	ldr	w8, [sp, #4168]
	ldr	w9, [sp, #4164]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4160]
	add	w8, w8, w9
	str	w8, [sp, #4172]
	ldr	x8, [x19, #3904]
	str	x8, [x19, #3880]
LBB1_623:                               ; %roundAndPackFloat64.exit64
	ldr	x8, [x19, #3880]
	str	x8, [sp, #4104]
LBB1_624:                               ; %float64_mul.exit63
	ldr	x8, [sp, #4104]
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	d0, x8
	str	d0, [sp, #32]
	ldr	d0, [sp, #32]
	bl	_stub
	ldr	w8, [sp, #48]
	str	w8, [sp, #3912]
	ldr	w8, [sp, #3912]
	cbnz	w8, LBB1_626
; %bb.625:
	str	wzr, [sp, #4012]
	str	wzr, [sp, #4008]
	str	wzr, [sp, #4004]
	str	wzr, [sp, #4000]
	ldr	w8, [sp, #4000]
	str	w8, [sp, #4020]
	ldr	w8, [sp, #4012]
	ldr	w9, [sp, #4008]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #4004]
	add	w8, w8, w9
	str	w8, [sp, #4016]
	ldr	x8, [sp, #4016]
	str	x8, [x19, #3648]
	b	LBB1_646
LBB1_626:
	ldr	w8, [sp, #3912]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #3908]
	ldr	w8, [sp, #3908]
	cbz	w8, LBB1_628
; %bb.627:
	ldr	w8, [sp, #3912]
	neg	w8, w8
	b	LBB1_629
LBB1_628:
	ldr	w8, [sp, #3912]
LBB1_629:
	str	w8, [sp, #3904]
	ldr	w8, [sp, #3904]
	str	w8, [sp, #3996]
	str	wzr, [sp, #3992]
	ldr	w8, [sp, #3996]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_631
; %bb.630:
	ldr	w8, [sp, #3992]
	add	w8, w8, #16
	str	w8, [sp, #3992]
	ldr	w8, [sp, #3996]
	lsl	w8, w8, #16
	str	w8, [sp, #3996]
LBB1_631:
	ldr	w8, [sp, #3996]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_633
; %bb.632:
	ldr	w8, [sp, #3992]
	add	w8, w8, #8
	str	w8, [sp, #3992]
	ldr	w8, [sp, #3996]
	lsl	w8, w8, #8
	str	w8, [sp, #3996]
LBB1_633:                               ; %countLeadingZeros32.exit62
	ldr	w8, [sp, #3996]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #3992]
	add	w8, w9, w8
	str	w8, [sp, #3992]
	ldr	w8, [sp, #3992]
	sub	w8, w8, #11
	str	w8, [sp, #3900]
	ldr	w8, [sp, #3900]
	cmp	wzr, w8
	b.gt	LBB1_635
; %bb.634:
	ldr	w8, [sp, #3904]
	ldr	w9, [sp, #3900]
	lsl	w8, w8, w9
	str	w8, [sp, #3896]
	str	wzr, [sp, #3892]
	b	LBB1_645
LBB1_635:
	ldr	w8, [sp, #3904]
	ldr	w9, [sp, #3900]
	neg	w9, w9
	str	w8, [sp, #3988]
	str	wzr, [sp, #3984]
	str	w9, [sp, #3980]
	add	x8, sp, #3896
	str	x8, [sp, #3968]
	add	x8, sp, #3892
	str	x8, [sp, #3960]
	ldr	w8, [sp, #3980]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #3948]
	ldr	w8, [sp, #3980]
	cbnz	w8, LBB1_637
; %bb.636:
	ldr	w8, [sp, #3984]
	str	w8, [sp, #3952]
	ldr	w8, [sp, #3988]
	str	w8, [sp, #3956]
	b	LBB1_644
LBB1_637:
	ldr	w8, [sp, #3980]
	cmp	w8, #32
	b.ge	LBB1_639
; %bb.638:
	ldr	w8, [sp, #3988]
	ldr	w9, [sp, #3948]
	lsl	w8, w8, w9
	ldr	w9, [sp, #3984]
	ldr	w10, [sp, #3980]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #3952]
	ldr	w8, [sp, #3988]
	ldr	w9, [sp, #3980]
	lsr	w8, w8, w9
	str	w8, [sp, #3956]
	b	LBB1_643
LBB1_639:
	ldr	w8, [sp, #3980]
	cmp	w8, #64
	b.ge	LBB1_641
; %bb.640:
	ldr	w8, [sp, #3988]
	ldr	w9, [sp, #3980]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	b	LBB1_642
LBB1_641:
	mov	w8, #0                          ; =0x0
	b	LBB1_642
LBB1_642:
	str	w8, [sp, #3952]
	str	wzr, [sp, #3956]
LBB1_643:
	b	LBB1_644
LBB1_644:                               ; %shift64Right.exit61
	ldr	w8, [sp, #3952]
	ldr	x9, [sp, #3960]
	str	w8, [x9]
	ldr	w8, [sp, #3956]
	ldr	x9, [sp, #3968]
	str	w8, [x9]
LBB1_645:
	ldr	w8, [sp, #3908]
	ldr	w9, [sp, #3900]
	mov	w10, #1042                      ; =0x412
	sub	w9, w10, w9
	ldr	w10, [sp, #3896]
	ldr	w11, [sp, #3892]
	str	w8, [sp, #3936]
	str	w9, [sp, #3932]
	str	w10, [sp, #3928]
	str	w11, [sp, #3924]
	ldr	w8, [sp, #3924]
	str	w8, [sp, #3944]
	ldr	w8, [sp, #3936]
	ldr	w9, [sp, #3932]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3928]
	add	w8, w8, w9
	str	w8, [sp, #3940]
	ldr	x8, [x19, #3672]
	str	x8, [x19, #3648]
LBB1_646:                               ; %int32_to_float64.exit60
	ldr	x8, [x19, #3648]
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	d0, x8
	ldr	w8, [sp, #44]
	str	w8, [sp, #3784]
	ldr	w8, [sp, #3784]
	cbnz	w8, LBB1_648
; %bb.647:
	str	wzr, [sp, #3880]
	str	wzr, [sp, #3876]
	str	wzr, [sp, #3872]
	str	wzr, [sp, #3868]
	ldr	w8, [sp, #3868]
	str	w8, [sp, #3888]
	ldr	w8, [sp, #3880]
	ldr	w9, [sp, #3876]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3872]
	add	w8, w8, w9
	str	w8, [sp, #3884]
	ldr	x8, [x19, #3616]
	str	x8, [x19, #3520]
	b	LBB1_668
LBB1_648:
	ldr	w8, [sp, #3784]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #3780]
	ldr	w8, [sp, #3780]
	cbz	w8, LBB1_650
; %bb.649:
	ldr	w8, [sp, #3784]
	neg	w8, w8
	b	LBB1_651
LBB1_650:
	ldr	w8, [sp, #3784]
LBB1_651:
	str	w8, [sp, #3776]
	ldr	w8, [sp, #3776]
	str	w8, [sp, #3864]
	str	wzr, [sp, #3860]
	ldr	w8, [sp, #3864]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_653
; %bb.652:
	ldr	w8, [sp, #3860]
	add	w8, w8, #16
	str	w8, [sp, #3860]
	ldr	w8, [sp, #3864]
	lsl	w8, w8, #16
	str	w8, [sp, #3864]
LBB1_653:
	ldr	w8, [sp, #3864]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_655
; %bb.654:
	ldr	w8, [sp, #3860]
	add	w8, w8, #8
	str	w8, [sp, #3860]
	ldr	w8, [sp, #3864]
	lsl	w8, w8, #8
	str	w8, [sp, #3864]
LBB1_655:                               ; %countLeadingZeros32.exit59
	ldr	w8, [sp, #3864]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #3860]
	add	w8, w9, w8
	str	w8, [sp, #3860]
	ldr	w8, [sp, #3860]
	sub	w8, w8, #11
	str	w8, [sp, #3772]
	ldr	w8, [sp, #3772]
	cmp	wzr, w8
	b.gt	LBB1_657
; %bb.656:
	ldr	w8, [sp, #3776]
	ldr	w9, [sp, #3772]
	lsl	w8, w8, w9
	str	w8, [sp, #3768]
	str	wzr, [sp, #3764]
	b	LBB1_667
LBB1_657:
	ldr	w8, [sp, #3776]
	ldr	w9, [sp, #3772]
	neg	w9, w9
	str	w8, [sp, #3856]
	str	wzr, [sp, #3852]
	str	w9, [sp, #3848]
	add	x8, sp, #3768
	str	x8, [sp, #3840]
	add	x8, sp, #3764
	str	x8, [sp, #3832]
	ldr	w8, [sp, #3848]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #3820]
	ldr	w8, [sp, #3848]
	cbnz	w8, LBB1_659
; %bb.658:
	ldr	w8, [sp, #3852]
	str	w8, [sp, #3824]
	ldr	w8, [sp, #3856]
	str	w8, [sp, #3828]
	b	LBB1_666
LBB1_659:
	ldr	w8, [sp, #3848]
	cmp	w8, #32
	b.ge	LBB1_661
; %bb.660:
	ldr	w8, [sp, #3856]
	ldr	w9, [sp, #3820]
	lsl	w8, w8, w9
	ldr	w9, [sp, #3852]
	ldr	w10, [sp, #3848]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #3824]
	ldr	w8, [sp, #3856]
	ldr	w9, [sp, #3848]
	lsr	w8, w8, w9
	str	w8, [sp, #3828]
	b	LBB1_665
LBB1_661:
	ldr	w8, [sp, #3848]
	cmp	w8, #64
	b.ge	LBB1_663
; %bb.662:
	ldr	w8, [sp, #3856]
	ldr	w9, [sp, #3848]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	b	LBB1_664
LBB1_663:
	mov	w8, #0                          ; =0x0
	b	LBB1_664
LBB1_664:
	str	w8, [sp, #3824]
	str	wzr, [sp, #3828]
LBB1_665:
	b	LBB1_666
LBB1_666:                               ; %shift64Right.exit58
	ldr	w8, [sp, #3824]
	ldr	x9, [sp, #3832]
	str	w8, [x9]
	ldr	w8, [sp, #3828]
	ldr	x9, [sp, #3840]
	str	w8, [x9]
LBB1_667:
	ldr	w8, [sp, #3780]
	ldr	w9, [sp, #3772]
	mov	w10, #1042                      ; =0x412
	sub	w9, w10, w9
	ldr	w10, [sp, #3768]
	ldr	w11, [sp, #3764]
	str	w8, [sp, #3808]
	str	w9, [sp, #3804]
	str	w10, [sp, #3800]
	str	w11, [sp, #3796]
	ldr	w8, [sp, #3796]
	str	w8, [sp, #3816]
	ldr	w8, [sp, #3808]
	ldr	w9, [sp, #3804]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3800]
	add	w8, w8, w9
	str	w8, [sp, #3812]
	ldr	x8, [x19, #3544]
	str	x8, [x19, #3520]
LBB1_668:                               ; %int32_to_float64.exit
	ldr	x8, [x19, #3520]
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	d1, x8
	fmov	x8, d0
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	x9, d1
	lsr	x10, x9, #32
	orr	x9, x10, x9, lsl #32
	str	x8, [sp, #1680]
	str	x9, [sp, #1672]
	ldr	x8, [sp, #1680]
	str	x8, [x19, #3488]
	ldr	w8, [sp, #3760]
	str	w8, [sp, #1640]
	ldr	x8, [sp, #1680]
	str	x8, [x19, #3480]
	ldr	w8, [sp, #3748]
	and	w8, w8, #0xfffff
	str	w8, [sp, #1644]
	ldr	x8, [sp, #1680]
	str	x8, [x19, #3472]
	ldr	w8, [sp, #3740]
	lsr	w8, w8, #20
	and	w8, w8, #0x7ff
	str	w8, [sp, #1656]
	ldr	x8, [sp, #1680]
	str	x8, [x19, #3464]
	ldr	w8, [sp, #3732]
	lsr	w8, w8, #31
	str	w8, [sp, #1668]
	ldr	x8, [sp, #1672]
	str	x8, [x19, #3456]
	ldr	w8, [sp, #3728]
	str	w8, [sp, #1632]
	ldr	x8, [sp, #1672]
	str	x8, [x19, #3448]
	ldr	w8, [sp, #3716]
	and	w8, w8, #0xfffff
	str	w8, [sp, #1636]
	ldr	x8, [sp, #1672]
	str	x8, [x19, #3440]
	ldr	w8, [sp, #3708]
	lsr	w8, w8, #20
	and	w8, w8, #0x7ff
	str	w8, [sp, #1652]
	ldr	x8, [sp, #1672]
	str	x8, [x19, #3432]
	ldr	w8, [sp, #3700]
	lsr	w8, w8, #31
	str	w8, [sp, #1664]
	ldr	w8, [sp, #1668]
	ldr	w9, [sp, #1664]
	eor	w8, w8, w9
	str	w8, [sp, #1660]
	ldr	w8, [sp, #1656]
	cmp	w8, #2047
	b.ne	LBB1_768
; %bb.669:
	ldr	w8, [sp, #1644]
	ldr	w9, [sp, #1640]
	orr	w8, w8, w9
	cbz	w8, LBB1_717
; %bb.670:
	ldr	x8, [sp, #1680]
	ldr	x9, [sp, #1672]
	str	x8, [sp, #3616]
	str	x9, [sp, #3608]
	ldr	x8, [sp, #3616]
	str	x8, [x19, #3424]
	ldr	w8, [sp, #3692]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_674
; %bb.671:
	ldr	w9, [sp, #3696]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_673
; %bb.672:
	ldr	w8, [sp, #3692]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_673:
LBB1_674:                               ; %float64_is_nan.exit57
	and	w8, w8, #0x1
	str	w8, [sp, #3604]
	ldr	x8, [sp, #3616]
	str	x8, [x19, #3416]
	ldr	w8, [sp, #3684]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_678
; %bb.675:
	ldr	w9, [sp, #3688]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_677
; %bb.676:
	ldr	w8, [sp, #3684]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_677:
LBB1_678:                               ; %float64_is_signaling_nan.exit56
	and	w8, w8, #0x1
	str	w8, [sp, #3600]
	ldr	x8, [sp, #3608]
	str	x8, [x19, #3408]
	ldr	w8, [sp, #3676]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_682
; %bb.679:
	ldr	w9, [sp, #3680]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_681
; %bb.680:
	ldr	w8, [sp, #3676]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_681:
LBB1_682:                               ; %float64_is_nan.exit55
	and	w8, w8, #0x1
	str	w8, [sp, #3596]
	ldr	x8, [sp, #3608]
	str	x8, [x19, #3400]
	ldr	w8, [sp, #3668]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_686
; %bb.683:
	ldr	w9, [sp, #3672]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_685
; %bb.684:
	ldr	w8, [sp, #3668]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_685:
LBB1_686:                               ; %float64_is_signaling_nan.exit54
	and	w8, w8, #0x1
	str	w8, [sp, #3592]
	ldr	w8, [sp, #3616]
	orr	w8, w8, #0x80000
	str	w8, [sp, #3616]
	ldr	w8, [sp, #3608]
	orr	w8, w8, #0x80000
	str	w8, [sp, #3608]
	ldr	w8, [sp, #3600]
	ldr	w9, [sp, #3592]
	orr	w8, w8, w9
	cbz	w8, LBB1_688
; %bb.687:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3664]
	ldr	w8, [sp, #3664]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_688:
	ldr	w8, [sp, #3600]
	cbz	w8, LBB1_695
; %bb.689:
	ldr	w8, [sp, #3592]
	cbz	w8, LBB1_691
; %bb.690:
	b	LBB1_699
LBB1_691:
	ldr	w8, [sp, #3596]
	cbz	w8, LBB1_693
; %bb.692:
	ldr	w8, [sp, #3608]
	str	w8, [sp, #3624]
	ldr	w8, [sp, #3612]
	str	w8, [sp, #3628]
	b	LBB1_694
LBB1_693:
	ldr	w8, [sp, #3616]
	str	w8, [sp, #3624]
	ldr	w8, [sp, #3620]
	str	w8, [sp, #3628]
LBB1_694:
	b	LBB1_716
LBB1_695:
	ldr	w8, [sp, #3604]
	cbz	w8, LBB1_715
; %bb.696:
	ldr	w8, [sp, #3592]
	ldr	w9, [sp, #3596]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_698
; %bb.697:
	ldr	w8, [sp, #3616]
	str	w8, [sp, #3624]
	ldr	w8, [sp, #3620]
	str	w8, [sp, #3628]
	b	LBB1_716
LBB1_698:
	b	LBB1_699
LBB1_699:
	ldr	w8, [sp, #3616]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3620]
	ldr	w10, [sp, #3608]
	lsl	w10, w10, #1
	ldr	w11, [sp, #3612]
	str	w8, [sp, #3660]
	str	w9, [sp, #3656]
	str	w10, [sp, #3652]
	str	w11, [sp, #3648]
	ldr	w9, [sp, #3660]
	ldr	w10, [sp, #3652]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_703
; %bb.700:
	ldr	w8, [sp, #3660]
	ldr	w9, [sp, #3652]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_702
; %bb.701:
	ldr	w8, [sp, #3656]
	ldr	w9, [sp, #3648]
	cmp	w8, w9
	cset	w8, lo
LBB1_702:
LBB1_703:                               ; %lt64.exit53
	and	w8, w8, #0x1
	cbz	w8, LBB1_705
; %bb.704:
	ldr	w8, [sp, #3608]
	str	w8, [sp, #3624]
	ldr	w8, [sp, #3612]
	str	w8, [sp, #3628]
	b	LBB1_716
LBB1_705:
	ldr	w8, [sp, #3608]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3612]
	ldr	w10, [sp, #3616]
	lsl	w10, w10, #1
	ldr	w11, [sp, #3620]
	str	w8, [sp, #3644]
	str	w9, [sp, #3640]
	str	w10, [sp, #3636]
	str	w11, [sp, #3632]
	ldr	w9, [sp, #3644]
	ldr	w10, [sp, #3636]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_709
; %bb.706:
	ldr	w8, [sp, #3644]
	ldr	w9, [sp, #3636]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_708
; %bb.707:
	ldr	w8, [sp, #3640]
	ldr	w9, [sp, #3632]
	cmp	w8, w9
	cset	w8, lo
LBB1_708:
LBB1_709:                               ; %lt64.exit52
	and	w8, w8, #0x1
	cbz	w8, LBB1_711
; %bb.710:
	ldr	w8, [sp, #3616]
	str	w8, [sp, #3624]
	ldr	w8, [sp, #3620]
	str	w8, [sp, #3628]
	b	LBB1_716
LBB1_711:
	ldr	w8, [sp, #3616]
	ldr	w9, [sp, #3608]
	cmp	w8, w9
	b.hs	LBB1_713
; %bb.712:
	ldr	w8, [sp, #3616]
	str	w8, [sp, #3624]
	ldr	w8, [sp, #3620]
	str	w8, [sp, #3628]
	b	LBB1_714
LBB1_713:
	ldr	w8, [sp, #3608]
	str	w8, [sp, #3624]
	ldr	w8, [sp, #3612]
	str	w8, [sp, #3628]
LBB1_714:
	b	LBB1_716
LBB1_715:
	ldr	w8, [sp, #3608]
	str	w8, [sp, #3624]
	ldr	w8, [sp, #3612]
	str	w8, [sp, #3628]
LBB1_716:                               ; %propagateFloat64NaN.exit51
	ldr	x8, [sp, #3624]
	str	x8, [sp, #1688]
	b	LBB1_1005
LBB1_717:
	ldr	w8, [sp, #1652]
	cmp	w8, #2047
	b.ne	LBB1_767
; %bb.718:
	ldr	w8, [sp, #1636]
	ldr	w9, [sp, #1632]
	orr	w8, w8, w9
	cbz	w8, LBB1_766
; %bb.719:
	ldr	x8, [sp, #1680]
	ldr	x9, [sp, #1672]
	str	x8, [x19, #3240]
	str	x9, [x19, #3232]
	ldr	x8, [x19, #3240]
	str	x8, [sp, #3584]
	ldr	w8, [sp, #3584]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_723
; %bb.720:
	ldr	w9, [sp, #3588]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_722
; %bb.721:
	ldr	w8, [sp, #3584]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_722:
LBB1_723:                               ; %float64_is_nan.exit50
	and	w8, w8, #0x1
	str	w8, [sp, #3496]
	ldr	x8, [x19, #3240]
	str	x8, [sp, #3576]
	ldr	w8, [sp, #3576]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_727
; %bb.724:
	ldr	w9, [sp, #3580]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_726
; %bb.725:
	ldr	w8, [sp, #3576]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_726:
LBB1_727:                               ; %float64_is_signaling_nan.exit49
	and	w8, w8, #0x1
	str	w8, [sp, #3492]
	ldr	x8, [x19, #3232]
	str	x8, [sp, #3568]
	ldr	w8, [sp, #3568]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_731
; %bb.728:
	ldr	w9, [sp, #3572]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_730
; %bb.729:
	ldr	w8, [sp, #3568]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_730:
LBB1_731:                               ; %float64_is_nan.exit48
	and	w8, w8, #0x1
	str	w8, [sp, #3488]
	ldr	x8, [x19, #3232]
	str	x8, [sp, #3560]
	ldr	w8, [sp, #3560]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_735
; %bb.732:
	ldr	w9, [sp, #3564]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_734
; %bb.733:
	ldr	w8, [sp, #3560]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_734:
LBB1_735:                               ; %float64_is_signaling_nan.exit47
	and	w8, w8, #0x1
	str	w8, [sp, #3484]
	ldr	w8, [sp, #3508]
	orr	w8, w8, #0x80000
	str	w8, [sp, #3508]
	ldr	w8, [sp, #3500]
	orr	w8, w8, #0x80000
	str	w8, [sp, #3500]
	ldr	w8, [sp, #3492]
	ldr	w9, [sp, #3484]
	orr	w8, w8, w9
	cbz	w8, LBB1_737
; %bb.736:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3556]
	ldr	w8, [sp, #3556]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_737:
	ldr	w8, [sp, #3492]
	cbz	w8, LBB1_744
; %bb.738:
	ldr	w8, [sp, #3484]
	cbz	w8, LBB1_740
; %bb.739:
	b	LBB1_748
LBB1_740:
	ldr	w8, [sp, #3488]
	cbz	w8, LBB1_742
; %bb.741:
	ldr	w8, [sp, #3500]
	str	w8, [sp, #3516]
	ldr	w8, [sp, #3504]
	str	w8, [sp, #3520]
	b	LBB1_743
LBB1_742:
	ldr	w8, [sp, #3508]
	str	w8, [sp, #3516]
	ldr	w8, [sp, #3512]
	str	w8, [sp, #3520]
LBB1_743:
	b	LBB1_765
LBB1_744:
	ldr	w8, [sp, #3496]
	cbz	w8, LBB1_764
; %bb.745:
	ldr	w8, [sp, #3484]
	ldr	w9, [sp, #3488]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_747
; %bb.746:
	ldr	w8, [sp, #3508]
	str	w8, [sp, #3516]
	ldr	w8, [sp, #3512]
	str	w8, [sp, #3520]
	b	LBB1_765
LBB1_747:
	b	LBB1_748
LBB1_748:
	ldr	w8, [sp, #3508]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3512]
	ldr	w10, [sp, #3500]
	lsl	w10, w10, #1
	ldr	w11, [sp, #3504]
	str	w8, [sp, #3552]
	str	w9, [sp, #3548]
	str	w10, [sp, #3544]
	str	w11, [sp, #3540]
	ldr	w9, [sp, #3552]
	ldr	w10, [sp, #3544]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_752
; %bb.749:
	ldr	w8, [sp, #3552]
	ldr	w9, [sp, #3544]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_751
; %bb.750:
	ldr	w8, [sp, #3548]
	ldr	w9, [sp, #3540]
	cmp	w8, w9
	cset	w8, lo
LBB1_751:
LBB1_752:                               ; %lt64.exit46
	and	w8, w8, #0x1
	cbz	w8, LBB1_754
; %bb.753:
	ldr	w8, [sp, #3500]
	str	w8, [sp, #3516]
	ldr	w8, [sp, #3504]
	str	w8, [sp, #3520]
	b	LBB1_765
LBB1_754:
	ldr	w8, [sp, #3500]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3504]
	ldr	w10, [sp, #3508]
	lsl	w10, w10, #1
	ldr	w11, [sp, #3512]
	str	w8, [sp, #3536]
	str	w9, [sp, #3532]
	str	w10, [sp, #3528]
	str	w11, [sp, #3524]
	ldr	w9, [sp, #3536]
	ldr	w10, [sp, #3528]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_758
; %bb.755:
	ldr	w8, [sp, #3536]
	ldr	w9, [sp, #3528]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_757
; %bb.756:
	ldr	w8, [sp, #3532]
	ldr	w9, [sp, #3524]
	cmp	w8, w9
	cset	w8, lo
LBB1_757:
LBB1_758:                               ; %lt64.exit45
	and	w8, w8, #0x1
	cbz	w8, LBB1_760
; %bb.759:
	ldr	w8, [sp, #3508]
	str	w8, [sp, #3516]
	ldr	w8, [sp, #3512]
	str	w8, [sp, #3520]
	b	LBB1_765
LBB1_760:
	ldr	w8, [sp, #3508]
	ldr	w9, [sp, #3500]
	cmp	w8, w9
	b.hs	LBB1_762
; %bb.761:
	ldr	w8, [sp, #3508]
	str	w8, [sp, #3516]
	ldr	w8, [sp, #3512]
	str	w8, [sp, #3520]
	b	LBB1_763
LBB1_762:
	ldr	w8, [sp, #3500]
	str	w8, [sp, #3516]
	ldr	w8, [sp, #3504]
	str	w8, [sp, #3520]
LBB1_763:
	b	LBB1_765
LBB1_764:
	ldr	w8, [sp, #3500]
	str	w8, [sp, #3516]
	ldr	w8, [sp, #3504]
	str	w8, [sp, #3520]
LBB1_765:                               ; %propagateFloat64NaN.exit44
	ldr	x8, [x19, #3248]
	str	x8, [sp, #1688]
	b	LBB1_1005
LBB1_766:
	b	LBB1_822
LBB1_767:
	ldr	w8, [sp, #1660]
	str	w8, [sp, #3472]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #3468]
	str	wzr, [sp, #3464]
	str	wzr, [sp, #3460]
	ldr	w8, [sp, #3460]
	str	w8, [sp, #3480]
	ldr	w8, [sp, #3472]
	ldr	w9, [sp, #3468]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3464]
	add	w8, w8, w9
	str	w8, [sp, #3476]
	ldr	x8, [x19, #3208]
	str	x8, [sp, #1688]
	b	LBB1_1005
LBB1_768:
	ldr	w8, [sp, #1652]
	cmp	w8, #2047
	b.ne	LBB1_818
; %bb.769:
	ldr	w8, [sp, #1636]
	ldr	w9, [sp, #1632]
	orr	w8, w8, w9
	cbz	w8, LBB1_817
; %bb.770:
	ldr	x8, [sp, #1680]
	ldr	x9, [sp, #1672]
	str	x8, [sp, #3376]
	str	x9, [sp, #3368]
	ldr	x8, [sp, #3376]
	str	x8, [x19, #3184]
	ldr	w8, [sp, #3452]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_774
; %bb.771:
	ldr	w9, [sp, #3456]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_773
; %bb.772:
	ldr	w8, [sp, #3452]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_773:
LBB1_774:                               ; %float64_is_nan.exit43
	and	w8, w8, #0x1
	str	w8, [sp, #3364]
	ldr	x8, [sp, #3376]
	str	x8, [x19, #3176]
	ldr	w8, [sp, #3444]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_778
; %bb.775:
	ldr	w9, [sp, #3448]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_777
; %bb.776:
	ldr	w8, [sp, #3444]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_777:
LBB1_778:                               ; %float64_is_signaling_nan.exit42
	and	w8, w8, #0x1
	str	w8, [sp, #3360]
	ldr	x8, [sp, #3368]
	str	x8, [x19, #3168]
	ldr	w8, [sp, #3436]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_782
; %bb.779:
	ldr	w9, [sp, #3440]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_781
; %bb.780:
	ldr	w8, [sp, #3436]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_781:
LBB1_782:                               ; %float64_is_nan.exit41
	and	w8, w8, #0x1
	str	w8, [sp, #3356]
	ldr	x8, [sp, #3368]
	str	x8, [x19, #3160]
	ldr	w8, [sp, #3428]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_786
; %bb.783:
	ldr	w9, [sp, #3432]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_785
; %bb.784:
	ldr	w8, [sp, #3428]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_785:
LBB1_786:                               ; %float64_is_signaling_nan.exit40
	and	w8, w8, #0x1
	str	w8, [sp, #3352]
	ldr	w8, [sp, #3376]
	orr	w8, w8, #0x80000
	str	w8, [sp, #3376]
	ldr	w8, [sp, #3368]
	orr	w8, w8, #0x80000
	str	w8, [sp, #3368]
	ldr	w8, [sp, #3360]
	ldr	w9, [sp, #3352]
	orr	w8, w8, w9
	cbz	w8, LBB1_788
; %bb.787:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3424]
	ldr	w8, [sp, #3424]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_788:
	ldr	w8, [sp, #3360]
	cbz	w8, LBB1_795
; %bb.789:
	ldr	w8, [sp, #3352]
	cbz	w8, LBB1_791
; %bb.790:
	b	LBB1_799
LBB1_791:
	ldr	w8, [sp, #3356]
	cbz	w8, LBB1_793
; %bb.792:
	ldr	w8, [sp, #3368]
	str	w8, [sp, #3384]
	ldr	w8, [sp, #3372]
	str	w8, [sp, #3388]
	b	LBB1_794
LBB1_793:
	ldr	w8, [sp, #3376]
	str	w8, [sp, #3384]
	ldr	w8, [sp, #3380]
	str	w8, [sp, #3388]
LBB1_794:
	b	LBB1_816
LBB1_795:
	ldr	w8, [sp, #3364]
	cbz	w8, LBB1_815
; %bb.796:
	ldr	w8, [sp, #3352]
	ldr	w9, [sp, #3356]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_798
; %bb.797:
	ldr	w8, [sp, #3376]
	str	w8, [sp, #3384]
	ldr	w8, [sp, #3380]
	str	w8, [sp, #3388]
	b	LBB1_816
LBB1_798:
	b	LBB1_799
LBB1_799:
	ldr	w8, [sp, #3376]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3380]
	ldr	w10, [sp, #3368]
	lsl	w10, w10, #1
	ldr	w11, [sp, #3372]
	str	w8, [sp, #3420]
	str	w9, [sp, #3416]
	str	w10, [sp, #3412]
	str	w11, [sp, #3408]
	ldr	w9, [sp, #3420]
	ldr	w10, [sp, #3412]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_803
; %bb.800:
	ldr	w8, [sp, #3420]
	ldr	w9, [sp, #3412]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_802
; %bb.801:
	ldr	w8, [sp, #3416]
	ldr	w9, [sp, #3408]
	cmp	w8, w9
	cset	w8, lo
LBB1_802:
LBB1_803:                               ; %lt64.exit39
	and	w8, w8, #0x1
	cbz	w8, LBB1_805
; %bb.804:
	ldr	w8, [sp, #3368]
	str	w8, [sp, #3384]
	ldr	w8, [sp, #3372]
	str	w8, [sp, #3388]
	b	LBB1_816
LBB1_805:
	ldr	w8, [sp, #3368]
	lsl	w8, w8, #1
	ldr	w9, [sp, #3372]
	ldr	w10, [sp, #3376]
	lsl	w10, w10, #1
	ldr	w11, [sp, #3380]
	str	w8, [sp, #3404]
	str	w9, [sp, #3400]
	str	w10, [sp, #3396]
	str	w11, [sp, #3392]
	ldr	w9, [sp, #3404]
	ldr	w10, [sp, #3396]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_809
; %bb.806:
	ldr	w8, [sp, #3404]
	ldr	w9, [sp, #3396]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_808
; %bb.807:
	ldr	w8, [sp, #3400]
	ldr	w9, [sp, #3392]
	cmp	w8, w9
	cset	w8, lo
LBB1_808:
LBB1_809:                               ; %lt64.exit38
	and	w8, w8, #0x1
	cbz	w8, LBB1_811
; %bb.810:
	ldr	w8, [sp, #3376]
	str	w8, [sp, #3384]
	ldr	w8, [sp, #3380]
	str	w8, [sp, #3388]
	b	LBB1_816
LBB1_811:
	ldr	w8, [sp, #3376]
	ldr	w9, [sp, #3368]
	cmp	w8, w9
	b.hs	LBB1_813
; %bb.812:
	ldr	w8, [sp, #3376]
	str	w8, [sp, #3384]
	ldr	w8, [sp, #3380]
	str	w8, [sp, #3388]
	b	LBB1_814
LBB1_813:
	ldr	w8, [sp, #3368]
	str	w8, [sp, #3384]
	ldr	w8, [sp, #3372]
	str	w8, [sp, #3388]
LBB1_814:
	b	LBB1_816
LBB1_815:
	ldr	w8, [sp, #3368]
	str	w8, [sp, #3384]
	ldr	w8, [sp, #3372]
	str	w8, [sp, #3388]
LBB1_816:                               ; %propagateFloat64NaN.exit37
	ldr	x8, [sp, #3384]
	str	x8, [sp, #1688]
	b	LBB1_1005
LBB1_817:
	ldr	w8, [sp, #1660]
	str	w8, [sp, #3340]
	str	wzr, [sp, #3336]
	str	wzr, [sp, #3332]
	str	wzr, [sp, #3328]
	ldr	w8, [sp, #3328]
	str	w8, [sp, #3348]
	ldr	w8, [sp, #3340]
	ldr	w9, [sp, #3336]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3332]
	add	w8, w8, w9
	str	w8, [sp, #3344]
	ldr	x8, [sp, #3344]
	str	x8, [sp, #1688]
	b	LBB1_1005
LBB1_818:
	ldr	w8, [sp, #1652]
	cbnz	w8, LBB1_842
; %bb.819:
	ldr	w8, [sp, #1636]
	ldr	w9, [sp, #1632]
	orr	w8, w8, w9
	cbnz	w8, LBB1_824
; %bb.820:
	ldr	w8, [sp, #1656]
	ldr	w9, [sp, #1644]
	orr	w8, w8, w9
	ldr	w9, [sp, #1640]
	orr	w8, w8, w9
	cbnz	w8, LBB1_823
; %bb.821:
	b	LBB1_822
LBB1_822:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #3324]
	ldr	w8, [sp, #3324]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	str	wzr, [sp, #1584]
	mov	w8, #-524288                    ; =0xfff80000
	str	w8, [sp, #1580]
	ldr	w8, [sp, #1580]
	str	w8, [sp, #1688]
	ldr	w8, [sp, #1584]
	str	w8, [sp, #1692]
	b	LBB1_1005
LBB1_823:
	mov	w8, #8                          ; =0x8
	str	w8, [sp, #3320]
	ldr	w8, [sp, #3320]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1660]
	str	w8, [sp, #3308]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #3304]
	str	wzr, [sp, #3300]
	str	wzr, [sp, #3296]
	ldr	w8, [sp, #3296]
	str	w8, [sp, #3316]
	ldr	w8, [sp, #3308]
	ldr	w9, [sp, #3304]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3300]
	add	w8, w8, w9
	str	w8, [sp, #3312]
	ldr	x8, [sp, #3312]
	str	x8, [sp, #1688]
	b	LBB1_1005
LBB1_824:
	ldr	w8, [sp, #1636]
	ldr	w9, [sp, #1632]
	str	w8, [sp, #3244]
	str	w9, [sp, #3240]
	add	x8, sp, #1652
	str	x8, [sp, #3232]
	add	x8, sp, #1636
	str	x8, [sp, #3224]
	add	x8, sp, #1632
	str	x8, [sp, #3216]
	ldr	w8, [sp, #3244]
	cbnz	w8, LBB1_833
; %bb.825:
	ldr	w8, [sp, #3240]
	str	w8, [sp, #3292]
	str	wzr, [sp, #3288]
	ldr	w8, [sp, #3292]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_827
; %bb.826:
	ldr	w8, [sp, #3288]
	add	w8, w8, #16
	str	w8, [sp, #3288]
	ldr	w8, [sp, #3292]
	lsl	w8, w8, #16
	str	w8, [sp, #3292]
LBB1_827:
	ldr	w8, [sp, #3292]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_829
; %bb.828:
	ldr	w8, [sp, #3288]
	add	w8, w8, #8
	str	w8, [sp, #3288]
	ldr	w8, [sp, #3292]
	lsl	w8, w8, #8
	str	w8, [sp, #3292]
LBB1_829:                               ; %countLeadingZeros32.exit36
	ldr	w8, [sp, #3292]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #3288]
	add	w8, w9, w8
	str	w8, [sp, #3288]
	ldr	w8, [sp, #3288]
	sub	w8, w8, #11
	str	w8, [sp, #3212]
	ldr	w8, [sp, #3212]
	tbz	w8, #31, LBB1_831
; %bb.830:
	ldr	w8, [sp, #3240]
	ldr	w9, [sp, #3212]
	neg	w9, w9
	lsr	w8, w8, w9
	ldr	x9, [sp, #3224]
	str	w8, [x9]
	ldr	w8, [sp, #3240]
	ldr	w9, [sp, #3212]
	and	w9, w9, #0x1f
	lsl	w8, w8, w9
	ldr	x9, [sp, #3216]
	str	w8, [x9]
	b	LBB1_832
LBB1_831:
	ldr	w8, [sp, #3240]
	ldr	w9, [sp, #3212]
	lsl	w8, w8, w9
	ldr	x9, [sp, #3224]
	str	w8, [x9]
	ldr	x8, [sp, #3216]
	str	wzr, [x8]
LBB1_832:
	ldr	w8, [sp, #3212]
	neg	w8, w8
	sub	w8, w8, #31
	ldr	x9, [sp, #3232]
	str	w8, [x9]
	b	LBB1_841
LBB1_833:
	ldr	w8, [sp, #3244]
	str	w8, [sp, #3284]
	str	wzr, [sp, #3280]
	ldr	w8, [sp, #3284]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_835
; %bb.834:
	ldr	w8, [sp, #3280]
	add	w8, w8, #16
	str	w8, [sp, #3280]
	ldr	w8, [sp, #3284]
	lsl	w8, w8, #16
	str	w8, [sp, #3284]
LBB1_835:
	ldr	w8, [sp, #3284]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_837
; %bb.836:
	ldr	w8, [sp, #3280]
	add	w8, w8, #8
	str	w8, [sp, #3280]
	ldr	w8, [sp, #3284]
	lsl	w8, w8, #8
	str	w8, [sp, #3284]
LBB1_837:                               ; %countLeadingZeros32.exit35
	ldr	w8, [sp, #3284]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #3280]
	add	w8, w9, w8
	str	w8, [sp, #3280]
	ldr	w8, [sp, #3280]
	sub	w8, w8, #11
	str	w8, [sp, #3212]
	ldr	w8, [sp, #3244]
	ldr	w9, [sp, #3240]
	ldr	w10, [sp, #3212]
	ldr	x11, [sp, #3224]
	ldr	x12, [sp, #3216]
	str	w8, [sp, #3276]
	str	w9, [sp, #3272]
	str	w10, [sp, #3268]
	str	x11, [sp, #3256]
	str	x12, [sp, #3248]
	ldr	w8, [sp, #3272]
	ldr	w9, [sp, #3268]
	lsl	w8, w8, w9
	ldr	x9, [sp, #3248]
	str	w8, [x9]
	ldr	w8, [sp, #3268]
	cbnz	w8, LBB1_839
; %bb.838:
	ldr	w8, [sp, #3276]
	b	LBB1_840
LBB1_839:
	ldr	w8, [sp, #3276]
	ldr	w9, [sp, #3268]
	lsl	w8, w8, w9
	ldr	w9, [sp, #3272]
	ldr	w10, [sp, #3268]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_840:                               ; %shortShift64Left.exit34
	ldr	x9, [sp, #3256]
	str	w8, [x9]
	ldr	w8, [sp, #3212]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #3232]
	str	w8, [x9]
LBB1_841:                               ; %normalizeFloat64Subnormal.exit33
	b	LBB1_842
LBB1_842:
	ldr	w8, [sp, #1656]
	cbnz	w8, LBB1_863
; %bb.843:
	ldr	w8, [sp, #1644]
	ldr	w9, [sp, #1640]
	orr	w8, w8, w9
	cbnz	w8, LBB1_845
; %bb.844:
	ldr	w8, [sp, #1660]
	str	w8, [sp, #3200]
	str	wzr, [sp, #3196]
	str	wzr, [sp, #3192]
	str	wzr, [sp, #3188]
	ldr	w8, [sp, #3188]
	str	w8, [sp, #3208]
	ldr	w8, [sp, #3200]
	ldr	w9, [sp, #3196]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #3192]
	add	w8, w8, w9
	str	w8, [sp, #3204]
	ldr	x8, [x19, #2936]
	str	x8, [sp, #1688]
	b	LBB1_1005
LBB1_845:
	ldr	w8, [sp, #1644]
	ldr	w9, [sp, #1640]
	str	w8, [sp, #3140]
	str	w9, [sp, #3136]
	add	x8, sp, #1656
	str	x8, [sp, #3128]
	add	x8, sp, #1644
	str	x8, [sp, #3120]
	add	x8, sp, #1640
	str	x8, [sp, #3112]
	ldr	w8, [sp, #3140]
	cbnz	w8, LBB1_854
; %bb.846:
	ldr	w8, [sp, #3136]
	str	w8, [sp, #3184]
	str	wzr, [sp, #3180]
	ldr	w8, [sp, #3184]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_848
; %bb.847:
	ldr	w8, [sp, #3180]
	add	w8, w8, #16
	str	w8, [sp, #3180]
	ldr	w8, [sp, #3184]
	lsl	w8, w8, #16
	str	w8, [sp, #3184]
LBB1_848:
	ldr	w8, [sp, #3184]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_850
; %bb.849:
	ldr	w8, [sp, #3180]
	add	w8, w8, #8
	str	w8, [sp, #3180]
	ldr	w8, [sp, #3184]
	lsl	w8, w8, #8
	str	w8, [sp, #3184]
LBB1_850:                               ; %countLeadingZeros32.exit32
	ldr	w8, [sp, #3184]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #3180]
	add	w8, w9, w8
	str	w8, [sp, #3180]
	ldr	w8, [sp, #3180]
	sub	w8, w8, #11
	str	w8, [sp, #3108]
	ldr	w8, [sp, #3108]
	tbz	w8, #31, LBB1_852
; %bb.851:
	ldr	w8, [sp, #3136]
	ldr	w9, [sp, #3108]
	neg	w9, w9
	lsr	w8, w8, w9
	ldr	x9, [sp, #3120]
	str	w8, [x9]
	ldr	w8, [sp, #3136]
	ldr	w9, [sp, #3108]
	and	w9, w9, #0x1f
	lsl	w8, w8, w9
	ldr	x9, [sp, #3112]
	str	w8, [x9]
	b	LBB1_853
LBB1_852:
	ldr	w8, [sp, #3136]
	ldr	w9, [sp, #3108]
	lsl	w8, w8, w9
	ldr	x9, [sp, #3120]
	str	w8, [x9]
	ldr	x8, [sp, #3112]
	str	wzr, [x8]
LBB1_853:
	ldr	w8, [sp, #3108]
	neg	w8, w8
	sub	w8, w8, #31
	ldr	x9, [sp, #3128]
	str	w8, [x9]
	b	LBB1_862
LBB1_854:
	ldr	w8, [sp, #3140]
	str	w8, [sp, #3176]
	str	wzr, [sp, #3172]
	ldr	w8, [sp, #3176]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_856
; %bb.855:
	ldr	w8, [sp, #3172]
	add	w8, w8, #16
	str	w8, [sp, #3172]
	ldr	w8, [sp, #3176]
	lsl	w8, w8, #16
	str	w8, [sp, #3176]
LBB1_856:
	ldr	w8, [sp, #3176]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_858
; %bb.857:
	ldr	w8, [sp, #3172]
	add	w8, w8, #8
	str	w8, [sp, #3172]
	ldr	w8, [sp, #3176]
	lsl	w8, w8, #8
	str	w8, [sp, #3176]
LBB1_858:                               ; %countLeadingZeros32.exit31
	ldr	w8, [sp, #3176]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #3172]
	add	w8, w9, w8
	str	w8, [sp, #3172]
	ldr	w8, [sp, #3172]
	sub	w8, w8, #11
	str	w8, [sp, #3108]
	ldr	w8, [sp, #3140]
	ldr	w9, [sp, #3136]
	ldr	w10, [sp, #3108]
	ldr	x11, [sp, #3120]
	ldr	x12, [sp, #3112]
	str	w8, [sp, #3168]
	str	w9, [sp, #3164]
	str	w10, [sp, #3160]
	str	x11, [sp, #3152]
	str	x12, [sp, #3144]
	ldr	w8, [sp, #3164]
	ldr	w9, [sp, #3160]
	lsl	w8, w8, w9
	ldr	x9, [sp, #3144]
	str	w8, [x9]
	ldr	w8, [sp, #3160]
	cbnz	w8, LBB1_860
; %bb.859:
	ldr	w8, [sp, #3168]
	b	LBB1_861
LBB1_860:
	ldr	w8, [sp, #3168]
	ldr	w9, [sp, #3160]
	lsl	w8, w8, w9
	ldr	w9, [sp, #3164]
	ldr	w10, [sp, #3160]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_861:                               ; %shortShift64Left.exit30
	ldr	x9, [sp, #3152]
	str	w8, [x9]
	ldr	w8, [sp, #3108]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #3128]
	str	w8, [x9]
LBB1_862:                               ; %normalizeFloat64Subnormal.exit29
	b	LBB1_863
LBB1_863:
	ldr	w8, [sp, #1656]
	ldr	w9, [sp, #1652]
	sub	w8, w8, w9
	add	w8, w8, #1021
	str	w8, [sp, #1648]
	ldr	w8, [sp, #1644]
	orr	w8, w8, #0x100000
	ldr	w9, [sp, #1640]
	str	w8, [sp, #3104]
	str	w9, [sp, #3100]
	mov	w8, #11                         ; =0xb
	str	w8, [sp, #3096]
	add	x8, sp, #1644
	str	x8, [sp, #3088]
	add	x8, sp, #1640
	str	x8, [sp, #3080]
	ldr	w8, [sp, #3100]
	ldr	w9, [sp, #3096]
	lsl	w8, w8, w9
	ldr	x9, [sp, #3080]
	str	w8, [x9]
	ldr	w8, [sp, #3096]
	cbnz	w8, LBB1_865
; %bb.864:
	ldr	w8, [sp, #3104]
	b	LBB1_866
LBB1_865:
	ldr	w8, [sp, #3104]
	ldr	w9, [sp, #3096]
	lsl	w8, w8, w9
	ldr	w9, [sp, #3100]
	ldr	w10, [sp, #3096]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_866:                               ; %shortShift64Left.exit28
	ldr	x9, [sp, #3088]
	str	w8, [x9]
	ldr	w8, [sp, #1636]
	orr	w8, w8, #0x100000
	ldr	w9, [sp, #1632]
	str	w8, [sp, #3076]
	str	w9, [sp, #3072]
	mov	w8, #11                         ; =0xb
	str	w8, [sp, #3068]
	add	x8, sp, #1636
	str	x8, [sp, #3056]
	add	x8, sp, #1632
	str	x8, [sp, #3048]
	ldr	w8, [sp, #3072]
	ldr	w9, [sp, #3068]
	lsl	w8, w8, w9
	ldr	x9, [sp, #3048]
	str	w8, [x9]
	ldr	w8, [sp, #3068]
	cbnz	w8, LBB1_868
; %bb.867:
	ldr	w8, [sp, #3076]
	b	LBB1_869
LBB1_868:
	ldr	w8, [sp, #3076]
	ldr	w9, [sp, #3068]
	lsl	w8, w8, w9
	ldr	w9, [sp, #3072]
	ldr	w10, [sp, #3068]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_869:                               ; %shortShift64Left.exit27
	ldr	x9, [sp, #3056]
	str	w8, [x9]
	ldr	w8, [sp, #1636]
	ldr	w9, [sp, #1632]
	ldr	w10, [sp, #1644]
	ldr	w11, [sp, #1640]
	str	w8, [sp, #3044]
	str	w9, [sp, #3040]
	str	w10, [sp, #3036]
	str	w11, [sp, #3032]
	ldr	w9, [sp, #3044]
	ldr	w10, [sp, #3036]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_873
; %bb.870:
	ldr	w8, [sp, #3044]
	ldr	w9, [sp, #3036]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_872
; %bb.871:
	ldr	w8, [sp, #3040]
	ldr	w9, [sp, #3032]
	cmp	w8, w9
	cset	w8, ls
LBB1_872:
LBB1_873:                               ; %le64.exit
	and	w8, w8, #0x1
	cbz	w8, LBB1_884
; %bb.874:
	ldr	w8, [sp, #1644]
	ldr	w9, [sp, #1640]
	str	w8, [sp, #3028]
	str	w9, [sp, #3024]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #3020]
	add	x8, sp, #1644
	str	x8, [sp, #3008]
	add	x8, sp, #1640
	str	x8, [sp, #3000]
	ldr	w8, [sp, #3020]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #2988]
	ldr	w8, [sp, #3020]
	cbnz	w8, LBB1_876
; %bb.875:
	ldr	w8, [sp, #3024]
	str	w8, [sp, #2992]
	ldr	w8, [sp, #3028]
	str	w8, [sp, #2996]
	b	LBB1_883
LBB1_876:
	ldr	w8, [sp, #3020]
	cmp	w8, #32
	b.ge	LBB1_878
; %bb.877:
	ldr	w8, [sp, #3028]
	ldr	w9, [sp, #2988]
	lsl	w8, w8, w9
	ldr	w9, [sp, #3024]
	ldr	w10, [sp, #3020]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #2992]
	ldr	w8, [sp, #3028]
	ldr	w9, [sp, #3020]
	lsr	w8, w8, w9
	str	w8, [sp, #2996]
	b	LBB1_882
LBB1_878:
	ldr	w8, [sp, #3020]
	cmp	w8, #64
	b.ge	LBB1_880
; %bb.879:
	ldr	w8, [sp, #3028]
	ldr	w9, [sp, #3020]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	b	LBB1_881
LBB1_880:
	mov	w8, #0                          ; =0x0
	b	LBB1_881
LBB1_881:
	str	w8, [sp, #2992]
	str	wzr, [sp, #2996]
LBB1_882:
	b	LBB1_883
LBB1_883:                               ; %shift64Right.exit
	ldr	w8, [sp, #2992]
	ldr	x9, [sp, #3000]
	str	w8, [x9]
	ldr	w8, [sp, #2996]
	ldr	x9, [sp, #3008]
	str	w8, [x9]
	ldr	w8, [sp, #1648]
	add	w8, w8, #1
	str	w8, [sp, #1648]
LBB1_884:
	ldr	w8, [sp, #1644]
	ldr	w9, [sp, #1640]
	ldr	w10, [sp, #1636]
	str	w8, [sp, #2860]
	str	w9, [sp, #2856]
	str	w10, [sp, #2852]
	ldr	w8, [sp, #2852]
	ldr	w9, [sp, #2860]
	cmp	w8, w9
	b.hi	LBB1_886
; %bb.885:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #2864]
	b	LBB1_896
LBB1_886:
	ldr	w8, [sp, #2852]
	lsr	w8, w8, #16
	str	w8, [sp, #2848]
	ldr	w8, [sp, #2848]
	lsl	w8, w8, #16
	ldr	w9, [sp, #2860]
	cmp	w8, w9
	b.hi	LBB1_888
; %bb.887:
	mov	w8, #-65536                     ; =0xffff0000
	b	LBB1_889
LBB1_888:
	ldr	w8, [sp, #2860]
	ldr	w9, [sp, #2848]
	udiv	w8, w8, w9
	lsl	w8, w8, #16
LBB1_889:
	str	w8, [sp, #2824]
	ldr	w8, [sp, #2852]
	ldr	w9, [sp, #2824]
	str	w8, [sp, #2984]
	str	w9, [sp, #2980]
	add	x8, sp, #2832
	str	x8, [sp, #2968]
	add	x8, sp, #2828
	str	x8, [sp, #2960]
	ldr	w8, [sp, #2984]
	strh	w8, [sp, #2956]
	ldr	w8, [sp, #2984]
	lsr	w8, w8, #16
	strh	w8, [sp, #2958]
	ldr	w8, [sp, #2980]
	strh	w8, [sp, #2952]
	ldr	w8, [sp, #2980]
	lsr	w8, w8, #16
	strh	w8, [sp, #2954]
	ldrh	w8, [sp, #2956]
	ldrh	w9, [sp, #2952]
	mul	w8, w8, w9
	str	w8, [sp, #2936]
	ldrh	w8, [sp, #2956]
	ldrh	w9, [sp, #2954]
	mul	w8, w8, w9
	str	w8, [sp, #2944]
	ldrh	w8, [sp, #2958]
	ldrh	w9, [sp, #2952]
	mul	w8, w8, w9
	str	w8, [sp, #2940]
	ldrh	w8, [sp, #2958]
	ldrh	w9, [sp, #2954]
	mul	w8, w8, w9
	str	w8, [sp, #2948]
	ldr	w8, [sp, #2940]
	ldr	w9, [sp, #2944]
	add	w8, w9, w8
	str	w8, [sp, #2944]
	ldr	w8, [sp, #2944]
	ldr	w9, [sp, #2940]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2944]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #2948]
	add	w8, w9, w8
	str	w8, [sp, #2948]
	ldr	w8, [sp, #2944]
	lsl	w8, w8, #16
	str	w8, [sp, #2944]
	ldr	w8, [sp, #2944]
	ldr	w9, [sp, #2936]
	add	w8, w9, w8
	str	w8, [sp, #2936]
	ldr	w8, [sp, #2936]
	ldr	w9, [sp, #2944]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2948]
	add	w8, w9, w8
	str	w8, [sp, #2948]
	ldr	w8, [sp, #2936]
	ldr	x9, [sp, #2960]
	str	w8, [x9]
	ldr	w8, [sp, #2948]
	ldr	x9, [sp, #2968]
	str	w8, [x9]
	ldr	w8, [sp, #2860]
	ldr	w9, [sp, #2856]
	ldr	w10, [sp, #2832]
	ldr	w11, [sp, #2828]
	str	w8, [sp, #2932]
	str	w9, [sp, #2928]
	str	w10, [sp, #2924]
	str	w11, [sp, #2920]
	add	x8, sp, #2840
	str	x8, [sp, #2912]
	add	x8, sp, #2836
	str	x8, [sp, #2904]
	ldr	w8, [sp, #2928]
	ldr	w9, [sp, #2920]
	sub	w8, w8, w9
	ldr	x9, [sp, #2904]
	str	w8, [x9]
	ldr	w8, [sp, #2932]
	ldr	w9, [sp, #2924]
	sub	w8, w8, w9
	ldr	w9, [sp, #2928]
	ldr	w10, [sp, #2920]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	sub	w8, w8, w9
	ldr	x9, [sp, #2912]
	str	w8, [x9]
LBB1_890:                               ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #2840]
	tbz	w8, #31, LBB1_892
; %bb.891:                              ;   in Loop: Header=BB1_890 Depth=1
	ldr	w8, [sp, #2824]
	sub	w8, w8, #16, lsl #12            ; =65536
	str	w8, [sp, #2824]
	ldr	w8, [sp, #2852]
	lsl	w8, w8, #16
	str	w8, [sp, #2844]
	ldr	w8, [sp, #2840]
	ldr	w9, [sp, #2836]
	ldr	w10, [sp, #2848]
	ldr	w11, [sp, #2844]
	str	w8, [sp, #2900]
	str	w9, [sp, #2896]
	str	w10, [sp, #2892]
	str	w11, [sp, #2888]
	add	x8, sp, #2840
	str	x8, [sp, #2880]
	add	x8, sp, #2836
	str	x8, [sp, #2872]
	ldr	w8, [sp, #2896]
	ldr	w9, [sp, #2888]
	add	w8, w8, w9
	str	w8, [sp, #2868]
	ldr	w8, [sp, #2868]
	ldr	x9, [sp, #2872]
	str	w8, [x9]
	ldr	w8, [sp, #2900]
	ldr	w9, [sp, #2892]
	add	w8, w8, w9
	ldr	w9, [sp, #2868]
	ldr	w10, [sp, #2896]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #2880]
	str	w8, [x9]
	b	LBB1_890
LBB1_892:
	ldr	w8, [sp, #2840]
	ldr	w9, [sp, #2836]
	lsr	w9, w9, #16
	orr	w8, w9, w8, lsl #16
	str	w8, [sp, #2840]
	ldr	w8, [sp, #2848]
	lsl	w8, w8, #16
	ldr	w9, [sp, #2840]
	cmp	w8, w9
	b.hi	LBB1_894
; %bb.893:
	mov	w8, #65535                      ; =0xffff
	b	LBB1_895
LBB1_894:
	ldr	w8, [sp, #2840]
	ldr	w9, [sp, #2848]
	udiv	w8, w8, w9
LBB1_895:
	ldr	w9, [sp, #2824]
	orr	w8, w9, w8
	str	w8, [sp, #2824]
	ldr	w8, [sp, #2824]
	str	w8, [sp, #2864]
LBB1_896:                               ; %estimateDiv64To32.exit26
	ldr	w8, [sp, #2864]
	str	w8, [sp, #1628]
	ldr	w8, [sp, #1636]
	ldr	w9, [sp, #1632]
	ldr	w10, [sp, #1628]
	str	w8, [sp, #2688]
	str	w9, [sp, #2684]
	str	w10, [sp, #2680]
	add	x8, sp, #1600
	str	x8, [sp, #2672]
	add	x8, sp, #1596
	str	x8, [sp, #2664]
	add	x8, sp, #1592
	str	x8, [sp, #2656]
	ldr	w8, [sp, #2684]
	ldr	w9, [sp, #2680]
	str	w8, [sp, #2820]
	str	w9, [sp, #2816]
	add	x8, sp, #2648
	str	x8, [sp, #2808]
	add	x8, sp, #2644
	str	x8, [sp, #2800]
	ldr	w8, [sp, #2820]
	strh	w8, [sp, #2796]
	ldr	w8, [sp, #2820]
	lsr	w8, w8, #16
	strh	w8, [sp, #2798]
	ldr	w8, [sp, #2816]
	strh	w8, [sp, #2792]
	ldr	w8, [sp, #2816]
	lsr	w8, w8, #16
	strh	w8, [sp, #2794]
	ldrh	w8, [sp, #2796]
	ldrh	w9, [sp, #2792]
	mul	w8, w8, w9
	str	w8, [sp, #2776]
	ldrh	w8, [sp, #2796]
	ldrh	w9, [sp, #2794]
	mul	w8, w8, w9
	str	w8, [sp, #2784]
	ldrh	w8, [sp, #2798]
	ldrh	w9, [sp, #2792]
	mul	w8, w8, w9
	str	w8, [sp, #2780]
	ldrh	w8, [sp, #2798]
	ldrh	w9, [sp, #2794]
	mul	w8, w8, w9
	str	w8, [sp, #2788]
	ldr	w8, [sp, #2780]
	ldr	w9, [sp, #2784]
	add	w8, w9, w8
	str	w8, [sp, #2784]
	ldr	w8, [sp, #2784]
	ldr	w9, [sp, #2780]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2784]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #2788]
	add	w8, w9, w8
	str	w8, [sp, #2788]
	ldr	w8, [sp, #2784]
	lsl	w8, w8, #16
	str	w8, [sp, #2784]
	ldr	w8, [sp, #2784]
	ldr	w9, [sp, #2776]
	add	w8, w9, w8
	str	w8, [sp, #2776]
	ldr	w8, [sp, #2776]
	ldr	w9, [sp, #2784]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2788]
	add	w8, w9, w8
	str	w8, [sp, #2788]
	ldr	w8, [sp, #2776]
	ldr	x9, [sp, #2800]
	str	w8, [x9]
	ldr	w8, [sp, #2788]
	ldr	x9, [sp, #2808]
	str	w8, [x9]
	ldr	w8, [sp, #2688]
	ldr	w9, [sp, #2680]
	str	w8, [sp, #2772]
	str	w9, [sp, #2768]
	add	x8, sp, #2652
	str	x8, [sp, #2760]
	add	x8, sp, #2640
	str	x8, [sp, #2752]
	ldr	w8, [sp, #2772]
	strh	w8, [sp, #2748]
	ldr	w8, [sp, #2772]
	lsr	w8, w8, #16
	strh	w8, [sp, #2750]
	ldr	w8, [sp, #2768]
	strh	w8, [sp, #2744]
	ldr	w8, [sp, #2768]
	lsr	w8, w8, #16
	strh	w8, [sp, #2746]
	ldrh	w8, [sp, #2748]
	ldrh	w9, [sp, #2744]
	mul	w8, w8, w9
	str	w8, [sp, #2728]
	ldrh	w8, [sp, #2748]
	ldrh	w9, [sp, #2746]
	mul	w8, w8, w9
	str	w8, [sp, #2736]
	ldrh	w8, [sp, #2750]
	ldrh	w9, [sp, #2744]
	mul	w8, w8, w9
	str	w8, [sp, #2732]
	ldrh	w8, [sp, #2750]
	ldrh	w9, [sp, #2746]
	mul	w8, w8, w9
	str	w8, [sp, #2740]
	ldr	w8, [sp, #2732]
	ldr	w9, [sp, #2736]
	add	w8, w9, w8
	str	w8, [sp, #2736]
	ldr	w8, [sp, #2736]
	ldr	w9, [sp, #2732]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2736]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #2740]
	add	w8, w9, w8
	str	w8, [sp, #2740]
	ldr	w8, [sp, #2736]
	lsl	w8, w8, #16
	str	w8, [sp, #2736]
	ldr	w8, [sp, #2736]
	ldr	w9, [sp, #2728]
	add	w8, w9, w8
	str	w8, [sp, #2728]
	ldr	w8, [sp, #2728]
	ldr	w9, [sp, #2736]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2740]
	add	w8, w9, w8
	str	w8, [sp, #2740]
	ldr	w8, [sp, #2728]
	ldr	x9, [sp, #2752]
	str	w8, [x9]
	ldr	w8, [sp, #2740]
	ldr	x9, [sp, #2760]
	str	w8, [x9]
	ldr	w8, [sp, #2652]
	ldr	w9, [sp, #2640]
	ldr	w10, [sp, #2648]
	str	w8, [sp, #2724]
	str	w9, [sp, #2720]
	str	wzr, [sp, #2716]
	str	w10, [sp, #2712]
	add	x8, sp, #2652
	str	x8, [sp, #2704]
	add	x8, sp, #2648
	str	x8, [sp, #2696]
	ldr	w8, [sp, #2720]
	ldr	w9, [sp, #2712]
	add	w8, w8, w9
	str	w8, [sp, #2692]
	ldr	w8, [sp, #2692]
	ldr	x9, [sp, #2696]
	str	w8, [x9]
	ldr	w8, [sp, #2724]
	ldr	w9, [sp, #2716]
	add	w8, w8, w9
	ldr	w9, [sp, #2692]
	ldr	w10, [sp, #2720]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #2704]
	str	w8, [x9]
	ldr	w8, [sp, #2644]
	ldr	x9, [sp, #2656]
	str	w8, [x9]
	ldr	w8, [sp, #2648]
	ldr	x9, [sp, #2664]
	str	w8, [x9]
	ldr	w8, [sp, #2652]
	ldr	x9, [sp, #2672]
	str	w8, [x9]
	ldr	w8, [sp, #1644]
	ldr	w9, [sp, #1640]
	ldr	w10, [sp, #1600]
	ldr	w11, [sp, #1596]
	ldr	w12, [sp, #1592]
	str	w8, [sp, #2636]
	str	w9, [sp, #2632]
	str	wzr, [sp, #2628]
	str	w10, [sp, #2624]
	str	w11, [sp, #2620]
	str	w12, [sp, #2616]
	add	x8, sp, #1616
	str	x8, [sp, #2608]
	add	x8, sp, #1612
	str	x8, [sp, #2600]
	add	x8, sp, #1608
	str	x8, [sp, #2592]
	ldr	w8, [sp, #2628]
	ldr	w9, [sp, #2616]
	sub	w8, w8, w9
	str	w8, [sp, #2580]
	ldr	w8, [sp, #2628]
	ldr	w9, [sp, #2616]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2572]
	ldr	w8, [sp, #2632]
	ldr	w9, [sp, #2620]
	sub	w8, w8, w9
	str	w8, [sp, #2584]
	ldr	w8, [sp, #2632]
	ldr	w9, [sp, #2620]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2576]
	ldr	w8, [sp, #2636]
	ldr	w9, [sp, #2624]
	sub	w8, w8, w9
	str	w8, [sp, #2588]
	ldr	w8, [sp, #2584]
	ldr	w9, [sp, #2572]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2588]
	sub	w8, w9, w8
	str	w8, [sp, #2588]
	ldr	w8, [sp, #2572]
	ldr	w9, [sp, #2584]
	sub	w8, w9, w8
	str	w8, [sp, #2584]
	ldr	w8, [sp, #2576]
	ldr	w9, [sp, #2588]
	sub	w8, w9, w8
	str	w8, [sp, #2588]
	ldr	w8, [sp, #2580]
	ldr	x9, [sp, #2592]
	str	w8, [x9]
	ldr	w8, [sp, #2584]
	ldr	x9, [sp, #2600]
	str	w8, [x9]
	ldr	w8, [sp, #2588]
	ldr	x9, [sp, #2608]
	str	w8, [x9]
LBB1_897:                               ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #1616]
	tbz	w8, #31, LBB1_899
; %bb.898:                              ;   in Loop: Header=BB1_897 Depth=1
	ldr	w8, [sp, #1628]
	sub	w8, w8, #1
	str	w8, [sp, #1628]
	ldr	w8, [sp, #1616]
	ldr	w9, [sp, #1612]
	ldr	w10, [sp, #1608]
	ldr	w11, [sp, #1636]
	ldr	w12, [sp, #1632]
	str	w8, [sp, #2568]
	str	w9, [sp, #2564]
	str	w10, [sp, #2560]
	str	wzr, [sp, #2556]
	str	w11, [sp, #2552]
	str	w12, [sp, #2548]
	add	x8, sp, #1616
	str	x8, [sp, #2536]
	add	x8, sp, #1612
	str	x8, [sp, #2528]
	add	x8, sp, #1608
	str	x8, [sp, #2520]
	ldr	w8, [sp, #2560]
	ldr	w9, [sp, #2548]
	add	w8, w8, w9
	str	w8, [sp, #2508]
	ldr	w8, [sp, #2508]
	ldr	w9, [sp, #2560]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2500]
	ldr	w8, [sp, #2564]
	ldr	w9, [sp, #2552]
	add	w8, w8, w9
	str	w8, [sp, #2512]
	ldr	w8, [sp, #2512]
	ldr	w9, [sp, #2564]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2504]
	ldr	w8, [sp, #2568]
	ldr	w9, [sp, #2556]
	add	w8, w8, w9
	str	w8, [sp, #2516]
	ldr	w8, [sp, #2500]
	ldr	w9, [sp, #2512]
	add	w8, w9, w8
	str	w8, [sp, #2512]
	ldr	w8, [sp, #2512]
	ldr	w9, [sp, #2500]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2516]
	add	w8, w9, w8
	str	w8, [sp, #2516]
	ldr	w8, [sp, #2504]
	ldr	w9, [sp, #2516]
	add	w8, w9, w8
	str	w8, [sp, #2516]
	ldr	w8, [sp, #2508]
	ldr	x9, [sp, #2520]
	str	w8, [x9]
	ldr	w8, [sp, #2512]
	ldr	x9, [sp, #2528]
	str	w8, [x9]
	ldr	w8, [sp, #2516]
	ldr	x9, [sp, #2536]
	str	w8, [x9]
	b	LBB1_897
LBB1_899:
	ldr	w8, [sp, #1612]
	ldr	w9, [sp, #1608]
	ldr	w10, [sp, #1636]
	str	w8, [sp, #2372]
	str	w9, [sp, #2368]
	str	w10, [sp, #2364]
	ldr	w8, [sp, #2364]
	ldr	w9, [sp, #2372]
	cmp	w8, w9
	b.hi	LBB1_901
; %bb.900:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #2376]
	b	LBB1_911
LBB1_901:
	ldr	w8, [sp, #2364]
	lsr	w8, w8, #16
	str	w8, [sp, #2360]
	ldr	w8, [sp, #2360]
	lsl	w8, w8, #16
	ldr	w9, [sp, #2372]
	cmp	w8, w9
	b.hi	LBB1_903
; %bb.902:
	mov	w8, #-65536                     ; =0xffff0000
	b	LBB1_904
LBB1_903:
	ldr	w8, [sp, #2372]
	ldr	w9, [sp, #2360]
	udiv	w8, w8, w9
	lsl	w8, w8, #16
LBB1_904:
	str	w8, [sp, #2336]
	ldr	w8, [sp, #2364]
	ldr	w9, [sp, #2336]
	str	w8, [sp, #2496]
	str	w9, [sp, #2492]
	add	x8, sp, #2344
	str	x8, [sp, #2480]
	add	x8, sp, #2340
	str	x8, [sp, #2472]
	ldr	w8, [sp, #2496]
	strh	w8, [sp, #2468]
	ldr	w8, [sp, #2496]
	lsr	w8, w8, #16
	strh	w8, [sp, #2470]
	ldr	w8, [sp, #2492]
	strh	w8, [sp, #2464]
	ldr	w8, [sp, #2492]
	lsr	w8, w8, #16
	strh	w8, [sp, #2466]
	ldrh	w8, [sp, #2468]
	ldrh	w9, [sp, #2464]
	mul	w8, w8, w9
	str	w8, [sp, #2448]
	ldrh	w8, [sp, #2468]
	ldrh	w9, [sp, #2466]
	mul	w8, w8, w9
	str	w8, [sp, #2456]
	ldrh	w8, [sp, #2470]
	ldrh	w9, [sp, #2464]
	mul	w8, w8, w9
	str	w8, [sp, #2452]
	ldrh	w8, [sp, #2470]
	ldrh	w9, [sp, #2466]
	mul	w8, w8, w9
	str	w8, [sp, #2460]
	ldr	w8, [sp, #2452]
	ldr	w9, [sp, #2456]
	add	w8, w9, w8
	str	w8, [sp, #2456]
	ldr	w8, [sp, #2456]
	ldr	w9, [sp, #2452]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2456]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #2460]
	add	w8, w9, w8
	str	w8, [sp, #2460]
	ldr	w8, [sp, #2456]
	lsl	w8, w8, #16
	str	w8, [sp, #2456]
	ldr	w8, [sp, #2456]
	ldr	w9, [sp, #2448]
	add	w8, w9, w8
	str	w8, [sp, #2448]
	ldr	w8, [sp, #2448]
	ldr	w9, [sp, #2456]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2460]
	add	w8, w9, w8
	str	w8, [sp, #2460]
	ldr	w8, [sp, #2448]
	ldr	x9, [sp, #2472]
	str	w8, [x9]
	ldr	w8, [sp, #2460]
	ldr	x9, [sp, #2480]
	str	w8, [x9]
	ldr	w8, [sp, #2372]
	ldr	w9, [sp, #2368]
	ldr	w10, [sp, #2344]
	ldr	w11, [sp, #2340]
	str	w8, [sp, #2444]
	str	w9, [sp, #2440]
	str	w10, [sp, #2436]
	str	w11, [sp, #2432]
	add	x8, sp, #2352
	str	x8, [sp, #2424]
	add	x8, sp, #2348
	str	x8, [sp, #2416]
	ldr	w8, [sp, #2440]
	ldr	w9, [sp, #2432]
	sub	w8, w8, w9
	ldr	x9, [sp, #2416]
	str	w8, [x9]
	ldr	w8, [sp, #2444]
	ldr	w9, [sp, #2436]
	sub	w8, w8, w9
	ldr	w9, [sp, #2440]
	ldr	w10, [sp, #2432]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	sub	w8, w8, w9
	ldr	x9, [sp, #2424]
	str	w8, [x9]
LBB1_905:                               ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #2352]
	tbz	w8, #31, LBB1_907
; %bb.906:                              ;   in Loop: Header=BB1_905 Depth=1
	ldr	w8, [sp, #2336]
	sub	w8, w8, #16, lsl #12            ; =65536
	str	w8, [sp, #2336]
	ldr	w8, [sp, #2364]
	lsl	w8, w8, #16
	str	w8, [sp, #2356]
	ldr	w8, [sp, #2352]
	ldr	w9, [sp, #2348]
	ldr	w10, [sp, #2360]
	ldr	w11, [sp, #2356]
	str	w8, [sp, #2412]
	str	w9, [sp, #2408]
	str	w10, [sp, #2404]
	str	w11, [sp, #2400]
	add	x8, sp, #2352
	str	x8, [sp, #2392]
	add	x8, sp, #2348
	str	x8, [sp, #2384]
	ldr	w8, [sp, #2408]
	ldr	w9, [sp, #2400]
	add	w8, w8, w9
	str	w8, [sp, #2380]
	ldr	w8, [sp, #2380]
	ldr	x9, [sp, #2384]
	str	w8, [x9]
	ldr	w8, [sp, #2412]
	ldr	w9, [sp, #2404]
	add	w8, w8, w9
	ldr	w9, [sp, #2380]
	ldr	w10, [sp, #2408]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #2392]
	str	w8, [x9]
	b	LBB1_905
LBB1_907:
	ldr	w8, [sp, #2352]
	ldr	w9, [sp, #2348]
	lsr	w9, w9, #16
	orr	w8, w9, w8, lsl #16
	str	w8, [sp, #2352]
	ldr	w8, [sp, #2360]
	lsl	w8, w8, #16
	ldr	w9, [sp, #2352]
	cmp	w8, w9
	b.hi	LBB1_909
; %bb.908:
	mov	w8, #65535                      ; =0xffff
	b	LBB1_910
LBB1_909:
	ldr	w8, [sp, #2352]
	ldr	w9, [sp, #2360]
	udiv	w8, w8, w9
LBB1_910:
	ldr	w9, [sp, #2336]
	orr	w8, w9, w8
	str	w8, [sp, #2336]
	ldr	w8, [sp, #2336]
	str	w8, [sp, #2376]
LBB1_911:                               ; %estimateDiv64To32.exit
	ldr	w8, [sp, #2376]
	str	w8, [sp, #1624]
	ldr	w8, [sp, #1624]
	and	w8, w8, #0x3ff
	cmp	w8, #4
	b.hi	LBB1_916
; %bb.912:
	ldr	w8, [sp, #1636]
	ldr	w9, [sp, #1632]
	ldr	w10, [sp, #1624]
	str	w8, [sp, #2200]
	str	w9, [sp, #2196]
	str	w10, [sp, #2192]
	add	x8, sp, #1596
	str	x8, [sp, #2184]
	add	x8, sp, #1592
	str	x8, [sp, #2176]
	add	x8, sp, #1588
	str	x8, [sp, #2168]
	ldr	w8, [sp, #2196]
	ldr	w9, [sp, #2192]
	str	w8, [sp, #2332]
	str	w9, [sp, #2328]
	add	x8, sp, #2160
	str	x8, [sp, #2320]
	add	x8, sp, #2156
	str	x8, [sp, #2312]
	ldr	w8, [sp, #2332]
	strh	w8, [sp, #2308]
	ldr	w8, [sp, #2332]
	lsr	w8, w8, #16
	strh	w8, [sp, #2310]
	ldr	w8, [sp, #2328]
	strh	w8, [sp, #2304]
	ldr	w8, [sp, #2328]
	lsr	w8, w8, #16
	strh	w8, [sp, #2306]
	ldrh	w8, [sp, #2308]
	ldrh	w9, [sp, #2304]
	mul	w8, w8, w9
	str	w8, [sp, #2288]
	ldrh	w8, [sp, #2308]
	ldrh	w9, [sp, #2306]
	mul	w8, w8, w9
	str	w8, [sp, #2296]
	ldrh	w8, [sp, #2310]
	ldrh	w9, [sp, #2304]
	mul	w8, w8, w9
	str	w8, [sp, #2292]
	ldrh	w8, [sp, #2310]
	ldrh	w9, [sp, #2306]
	mul	w8, w8, w9
	str	w8, [sp, #2300]
	ldr	w8, [sp, #2292]
	ldr	w9, [sp, #2296]
	add	w8, w9, w8
	str	w8, [sp, #2296]
	ldr	w8, [sp, #2296]
	ldr	w9, [sp, #2292]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2296]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #2300]
	add	w8, w9, w8
	str	w8, [sp, #2300]
	ldr	w8, [sp, #2296]
	lsl	w8, w8, #16
	str	w8, [sp, #2296]
	ldr	w8, [sp, #2296]
	ldr	w9, [sp, #2288]
	add	w8, w9, w8
	str	w8, [sp, #2288]
	ldr	w8, [sp, #2288]
	ldr	w9, [sp, #2296]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2300]
	add	w8, w9, w8
	str	w8, [sp, #2300]
	ldr	w8, [sp, #2288]
	ldr	x9, [sp, #2312]
	str	w8, [x9]
	ldr	w8, [sp, #2300]
	ldr	x9, [sp, #2320]
	str	w8, [x9]
	ldr	w8, [sp, #2200]
	ldr	w9, [sp, #2192]
	str	w8, [sp, #2284]
	str	w9, [sp, #2280]
	add	x8, sp, #2164
	str	x8, [sp, #2272]
	add	x8, sp, #2152
	str	x8, [sp, #2264]
	ldr	w8, [sp, #2284]
	strh	w8, [sp, #2260]
	ldr	w8, [sp, #2284]
	lsr	w8, w8, #16
	strh	w8, [sp, #2262]
	ldr	w8, [sp, #2280]
	strh	w8, [sp, #2256]
	ldr	w8, [sp, #2280]
	lsr	w8, w8, #16
	strh	w8, [sp, #2258]
	ldrh	w8, [sp, #2260]
	ldrh	w9, [sp, #2256]
	mul	w8, w8, w9
	str	w8, [sp, #2240]
	ldrh	w8, [sp, #2260]
	ldrh	w9, [sp, #2258]
	mul	w8, w8, w9
	str	w8, [sp, #2248]
	ldrh	w8, [sp, #2262]
	ldrh	w9, [sp, #2256]
	mul	w8, w8, w9
	str	w8, [sp, #2244]
	ldrh	w8, [sp, #2262]
	ldrh	w9, [sp, #2258]
	mul	w8, w8, w9
	str	w8, [sp, #2252]
	ldr	w8, [sp, #2244]
	ldr	w9, [sp, #2248]
	add	w8, w9, w8
	str	w8, [sp, #2248]
	ldr	w8, [sp, #2248]
	ldr	w9, [sp, #2244]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2248]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #2252]
	add	w8, w9, w8
	str	w8, [sp, #2252]
	ldr	w8, [sp, #2248]
	lsl	w8, w8, #16
	str	w8, [sp, #2248]
	ldr	w8, [sp, #2248]
	ldr	w9, [sp, #2240]
	add	w8, w9, w8
	str	w8, [sp, #2240]
	ldr	w8, [sp, #2240]
	ldr	w9, [sp, #2248]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2252]
	add	w8, w9, w8
	str	w8, [sp, #2252]
	ldr	w8, [sp, #2240]
	ldr	x9, [sp, #2264]
	str	w8, [x9]
	ldr	w8, [sp, #2252]
	ldr	x9, [sp, #2272]
	str	w8, [x9]
	ldr	w8, [sp, #2164]
	ldr	w9, [sp, #2152]
	ldr	w10, [sp, #2160]
	str	w8, [sp, #2236]
	str	w9, [sp, #2232]
	str	wzr, [sp, #2228]
	str	w10, [sp, #2224]
	add	x8, sp, #2164
	str	x8, [sp, #2216]
	add	x8, sp, #2160
	str	x8, [sp, #2208]
	ldr	w8, [sp, #2232]
	ldr	w9, [sp, #2224]
	add	w8, w8, w9
	str	w8, [sp, #2204]
	ldr	w8, [sp, #2204]
	ldr	x9, [sp, #2208]
	str	w8, [x9]
	ldr	w8, [sp, #2236]
	ldr	w9, [sp, #2228]
	add	w8, w8, w9
	ldr	w9, [sp, #2204]
	ldr	w10, [sp, #2232]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #2216]
	str	w8, [x9]
	ldr	w8, [sp, #2156]
	ldr	x9, [sp, #2168]
	str	w8, [x9]
	ldr	w8, [sp, #2160]
	ldr	x9, [sp, #2176]
	str	w8, [x9]
	ldr	w8, [sp, #2164]
	ldr	x9, [sp, #2184]
	str	w8, [x9]
	ldr	w8, [sp, #1612]
	ldr	w9, [sp, #1608]
	ldr	w10, [sp, #1596]
	ldr	w11, [sp, #1592]
	ldr	w12, [sp, #1588]
	str	w8, [sp, #2148]
	str	w9, [sp, #2144]
	str	wzr, [sp, #2140]
	str	w10, [sp, #2136]
	str	w11, [sp, #2132]
	str	w12, [sp, #2128]
	add	x8, sp, #1612
	str	x8, [sp, #2120]
	add	x8, sp, #1608
	str	x8, [sp, #2112]
	add	x8, sp, #1604
	str	x8, [sp, #2104]
	ldr	w8, [sp, #2140]
	ldr	w9, [sp, #2128]
	sub	w8, w8, w9
	str	w8, [sp, #2092]
	ldr	w8, [sp, #2140]
	ldr	w9, [sp, #2128]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2084]
	ldr	w8, [sp, #2144]
	ldr	w9, [sp, #2132]
	sub	w8, w8, w9
	str	w8, [sp, #2096]
	ldr	w8, [sp, #2144]
	ldr	w9, [sp, #2132]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2088]
	ldr	w8, [sp, #2148]
	ldr	w9, [sp, #2136]
	sub	w8, w8, w9
	str	w8, [sp, #2100]
	ldr	w8, [sp, #2096]
	ldr	w9, [sp, #2084]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2100]
	sub	w8, w9, w8
	str	w8, [sp, #2100]
	ldr	w8, [sp, #2084]
	ldr	w9, [sp, #2096]
	sub	w8, w9, w8
	str	w8, [sp, #2096]
	ldr	w8, [sp, #2088]
	ldr	w9, [sp, #2100]
	sub	w8, w9, w8
	str	w8, [sp, #2100]
	ldr	w8, [sp, #2092]
	ldr	x9, [sp, #2104]
	str	w8, [x9]
	ldr	w8, [sp, #2096]
	ldr	x9, [sp, #2112]
	str	w8, [x9]
	ldr	w8, [sp, #2100]
	ldr	x9, [sp, #2120]
	str	w8, [x9]
LBB1_913:                               ; =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #1612]
	tbz	w8, #31, LBB1_915
; %bb.914:                              ;   in Loop: Header=BB1_913 Depth=1
	ldr	w8, [sp, #1624]
	sub	w8, w8, #1
	str	w8, [sp, #1624]
	ldr	w8, [sp, #1612]
	ldr	w9, [sp, #1608]
	ldr	w10, [sp, #1604]
	ldr	w11, [sp, #1636]
	ldr	w12, [sp, #1632]
	str	w8, [sp, #2080]
	str	w9, [sp, #2076]
	str	w10, [sp, #2072]
	str	wzr, [sp, #2068]
	str	w11, [sp, #2064]
	str	w12, [sp, #2060]
	add	x8, sp, #1612
	str	x8, [sp, #2048]
	add	x8, sp, #1608
	str	x8, [sp, #2040]
	add	x8, sp, #1604
	str	x8, [sp, #2032]
	ldr	w8, [sp, #2072]
	ldr	w9, [sp, #2060]
	add	w8, w8, w9
	str	w8, [sp, #2020]
	ldr	w8, [sp, #2020]
	ldr	w9, [sp, #2072]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2012]
	ldr	w8, [sp, #2076]
	ldr	w9, [sp, #2064]
	add	w8, w8, w9
	str	w8, [sp, #2024]
	ldr	w8, [sp, #2024]
	ldr	w9, [sp, #2076]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #2016]
	ldr	w8, [sp, #2080]
	ldr	w9, [sp, #2068]
	add	w8, w8, w9
	str	w8, [sp, #2028]
	ldr	w8, [sp, #2012]
	ldr	w9, [sp, #2024]
	add	w8, w9, w8
	str	w8, [sp, #2024]
	ldr	w8, [sp, #2024]
	ldr	w9, [sp, #2012]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #2028]
	add	w8, w9, w8
	str	w8, [sp, #2028]
	ldr	w8, [sp, #2016]
	ldr	w9, [sp, #2028]
	add	w8, w9, w8
	str	w8, [sp, #2028]
	ldr	w8, [sp, #2020]
	ldr	x9, [sp, #2032]
	str	w8, [x9]
	ldr	w8, [sp, #2024]
	ldr	x9, [sp, #2040]
	str	w8, [x9]
	ldr	w8, [sp, #2028]
	ldr	x9, [sp, #2048]
	str	w8, [x9]
	b	LBB1_913
LBB1_915:
	ldr	w8, [sp, #1612]
	ldr	w9, [sp, #1608]
	orr	w8, w8, w9
	ldr	w9, [sp, #1604]
	orr	w8, w8, w9
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #1624]
	orr	w8, w9, w8
	str	w8, [sp, #1624]
LBB1_916:
	ldr	w8, [sp, #1628]
	ldr	w9, [sp, #1624]
	str	w8, [sp, #2008]
	str	w9, [sp, #2004]
	str	wzr, [sp, #2000]
	mov	w8, #11                         ; =0xb
	str	w8, [sp, #1996]
	add	x8, sp, #1628
	str	x8, [sp, #1984]
	add	x8, sp, #1624
	str	x8, [sp, #1976]
	add	x8, sp, #1620
	str	x8, [sp, #1968]
	ldr	w8, [sp, #1996]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #1952]
	ldr	w8, [sp, #1996]
	cbnz	w8, LBB1_918
; %bb.917:
	ldr	w8, [sp, #2000]
	str	w8, [sp, #1956]
	ldr	w8, [sp, #2004]
	str	w8, [sp, #1960]
	ldr	w8, [sp, #2008]
	str	w8, [sp, #1964]
	b	LBB1_931
LBB1_918:
	ldr	w8, [sp, #1996]
	cmp	w8, #32
	b.ge	LBB1_920
; %bb.919:
	ldr	w8, [sp, #2004]
	ldr	w9, [sp, #1952]
	lsl	w8, w8, w9
	str	w8, [sp, #1956]
	ldr	w8, [sp, #2008]
	ldr	w9, [sp, #1952]
	lsl	w8, w8, w9
	ldr	w9, [sp, #2004]
	ldr	w10, [sp, #1996]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #1960]
	ldr	w8, [sp, #2008]
	ldr	w9, [sp, #1996]
	lsr	w8, w8, w9
	str	w8, [sp, #1964]
	b	LBB1_930
LBB1_920:
	ldr	w8, [sp, #1996]
	cmp	w8, #32
	b.ne	LBB1_922
; %bb.921:
	ldr	w8, [sp, #2004]
	str	w8, [sp, #1956]
	ldr	w8, [sp, #2008]
	str	w8, [sp, #1960]
	b	LBB1_929
LBB1_922:
	ldr	w8, [sp, #2004]
	ldr	w9, [sp, #2000]
	orr	w8, w9, w8
	str	w8, [sp, #2000]
	ldr	w8, [sp, #1996]
	cmp	w8, #64
	b.ge	LBB1_924
; %bb.923:
	ldr	w8, [sp, #2008]
	ldr	w9, [sp, #1952]
	lsl	w8, w8, w9
	str	w8, [sp, #1956]
	ldr	w8, [sp, #2008]
	ldr	w9, [sp, #1996]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	str	w8, [sp, #1960]
	b	LBB1_928
LBB1_924:
	ldr	w8, [sp, #1996]
	cmp	w8, #64
	b.ne	LBB1_926
; %bb.925:
	ldr	w8, [sp, #2008]
	b	LBB1_927
LBB1_926:
	ldr	w8, [sp, #2008]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
LBB1_927:
	str	w8, [sp, #1956]
	str	wzr, [sp, #1960]
LBB1_928:
	b	LBB1_929
LBB1_929:
	str	wzr, [sp, #1964]
LBB1_930:
	ldr	w8, [sp, #2000]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #1956]
	orr	w8, w9, w8
	str	w8, [sp, #1956]
LBB1_931:                               ; %shift64ExtraRightJamming.exit25
	ldr	w8, [sp, #1956]
	ldr	x9, [sp, #1968]
	str	w8, [x9]
	ldr	w8, [sp, #1960]
	ldr	x9, [sp, #1976]
	str	w8, [x9]
	ldr	w8, [sp, #1964]
	ldr	x9, [sp, #1984]
	str	w8, [x9]
	ldr	w8, [sp, #1660]
	ldr	w9, [sp, #1648]
	ldr	w10, [sp, #1628]
	ldr	w11, [sp, #1624]
	ldr	w12, [sp, #1620]
	str	w8, [sp, #1728]
	str	w9, [sp, #1724]
	str	w10, [sp, #1720]
	str	w11, [sp, #1716]
	str	w12, [sp, #1712]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #1708]
	ldr	w8, [sp, #1708]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #1704]
	ldr	w8, [sp, #1712]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #1700]
	ldr	w8, [sp, #1704]
	cbnz	w8, LBB1_943
; %bb.932:
	ldr	w8, [sp, #1708]
	cmp	w8, #1
	b.ne	LBB1_934
; %bb.933:
	str	wzr, [sp, #1700]
	b	LBB1_942
LBB1_934:
	ldr	w8, [sp, #1728]
	cbz	w8, LBB1_938
; %bb.935:
	ldr	w8, [sp, #1708]
	cmp	w8, #2
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_937
; %bb.936:
	ldr	w8, [sp, #1712]
	cmp	w8, #0
	cset	w8, ne
LBB1_937:
	and	w8, w8, #0x1
	str	w8, [sp, #1700]
	b	LBB1_941
LBB1_938:
	ldr	w8, [sp, #1708]
	cmp	w8, #3
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_940
; %bb.939:
	ldr	w8, [sp, #1712]
	cmp	w8, #0
	cset	w8, ne
LBB1_940:
	and	w8, w8, #0x1
	str	w8, [sp, #1700]
LBB1_941:
	b	LBB1_942
LBB1_942:
	b	LBB1_943
LBB1_943:
	ldr	w8, [sp, #1724]
	uxth	w8, w8
	mov	w9, #2045                       ; =0x7fd
	cmp	w9, w8
	b.gt	LBB1_996
; %bb.944:
	ldr	w8, [sp, #1724]
	mov	w9, #2045                       ; =0x7fd
	cmp	w9, w8
	b.lt	LBB1_950
; %bb.945:
	ldr	w8, [sp, #1724]
	cmp	w8, #2045
	b.ne	LBB1_957
; %bb.946:
	ldr	w8, [sp, #1720]
	ldr	w9, [sp, #1716]
	mov	w10, #2097151                   ; =0x1fffff
	str	w10, [sp, #1948]
	mov	w10, #-1                        ; =0xffffffff
	str	w10, [sp, #1944]
	str	w8, [sp, #1940]
	str	w9, [sp, #1936]
	ldr	w8, [sp, #1948]
	ldr	w9, [sp, #1940]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_948
; %bb.947:
	ldr	w8, [sp, #1944]
	ldr	w9, [sp, #1936]
	cmp	w8, w9
	cset	w8, eq
LBB1_948:                               ; %eq64.exit24
	and	w8, w8, #0x1
	cbz	w8, LBB1_957
; %bb.949:
	ldr	w8, [sp, #1700]
	cbz	w8, LBB1_957
LBB1_950:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #1932]
	ldr	w8, [sp, #1932]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #1708]
	cmp	w8, #1
	b.eq	LBB1_955
; %bb.951:
	ldr	w8, [sp, #1728]
	cbz	w8, LBB1_953
; %bb.952:
	ldr	w8, [sp, #1708]
	cmp	w8, #3
	b.eq	LBB1_955
LBB1_953:
	ldr	w8, [sp, #1728]
	cbnz	w8, LBB1_956
; %bb.954:
	ldr	w8, [sp, #1708]
	cmp	w8, #2
	b.ne	LBB1_956
LBB1_955:
	ldr	w8, [sp, #1728]
	str	w8, [sp, #1920]
	mov	w8, #2046                       ; =0x7fe
	str	w8, [sp, #1916]
	mov	w8, #1048575                    ; =0xfffff
	str	w8, [sp, #1912]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #1908]
	ldr	w8, [sp, #1908]
	str	w8, [sp, #1928]
	ldr	w8, [sp, #1920]
	ldr	w9, [sp, #1916]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1912]
	add	w8, w8, w9
	str	w8, [sp, #1924]
	ldr	x8, [x19, #1656]
	str	x8, [x19, #1464]
	b	LBB1_1004
LBB1_956:
	ldr	w8, [sp, #1728]
	str	w8, [sp, #1896]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #1892]
	str	wzr, [sp, #1888]
	str	wzr, [sp, #1884]
	ldr	w8, [sp, #1884]
	str	w8, [sp, #1904]
	ldr	w8, [sp, #1896]
	ldr	w9, [sp, #1892]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1888]
	add	w8, w8, w9
	str	w8, [sp, #1900]
	ldr	x8, [x19, #1632]
	str	x8, [x19, #1464]
	b	LBB1_1004
LBB1_957:
	ldr	w8, [sp, #1724]
	tbz	w8, #31, LBB1_995
; %bb.958:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB1_966
; %bb.959:
	ldr	w9, [sp, #1724]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB1_966
; %bb.960:
	ldr	w9, [sp, #1700]
	mov	w8, #1                          ; =0x1
	cbz	w9, LBB1_966
; %bb.961:
	ldr	w8, [sp, #1720]
	ldr	w9, [sp, #1716]
	str	w8, [sp, #1880]
	str	w9, [sp, #1876]
	mov	w8, #2097151                    ; =0x1fffff
	str	w8, [sp, #1872]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #1868]
	ldr	w9, [sp, #1880]
	ldr	w10, [sp, #1872]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_965
; %bb.962:
	ldr	w8, [sp, #1880]
	ldr	w9, [sp, #1872]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_964
; %bb.963:
	ldr	w8, [sp, #1876]
	ldr	w9, [sp, #1868]
	cmp	w8, w9
	cset	w8, lo
LBB1_964:
LBB1_965:                               ; %lt64.exit23
	and	w8, w8, #0x1
	cmp	w8, #0
	cset	w8, ne
LBB1_966:
	and	w8, w8, #0x1
	str	w8, [sp, #1696]
	ldr	w8, [sp, #1720]
	ldr	w9, [sp, #1716]
	ldr	w10, [sp, #1712]
	ldr	w11, [sp, #1724]
	neg	w11, w11
	str	w8, [sp, #1864]
	str	w9, [sp, #1860]
	str	w10, [sp, #1856]
	str	w11, [sp, #1852]
	add	x8, sp, #1720
	str	x8, [sp, #1840]
	add	x8, sp, #1716
	str	x8, [sp, #1832]
	add	x8, sp, #1712
	str	x8, [sp, #1824]
	ldr	w8, [sp, #1852]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #1808]
	ldr	w8, [sp, #1852]
	cbnz	w8, LBB1_968
; %bb.967:
	ldr	w8, [sp, #1856]
	str	w8, [sp, #1812]
	ldr	w8, [sp, #1860]
	str	w8, [sp, #1816]
	ldr	w8, [sp, #1864]
	str	w8, [sp, #1820]
	b	LBB1_981
LBB1_968:
	ldr	w8, [sp, #1852]
	cmp	w8, #32
	b.ge	LBB1_970
; %bb.969:
	ldr	w8, [sp, #1860]
	ldr	w9, [sp, #1808]
	lsl	w8, w8, w9
	str	w8, [sp, #1812]
	ldr	w8, [sp, #1864]
	ldr	w9, [sp, #1808]
	lsl	w8, w8, w9
	ldr	w9, [sp, #1860]
	ldr	w10, [sp, #1852]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #1816]
	ldr	w8, [sp, #1864]
	ldr	w9, [sp, #1852]
	lsr	w8, w8, w9
	str	w8, [sp, #1820]
	b	LBB1_980
LBB1_970:
	ldr	w8, [sp, #1852]
	cmp	w8, #32
	b.ne	LBB1_972
; %bb.971:
	ldr	w8, [sp, #1860]
	str	w8, [sp, #1812]
	ldr	w8, [sp, #1864]
	str	w8, [sp, #1816]
	b	LBB1_979
LBB1_972:
	ldr	w8, [sp, #1860]
	ldr	w9, [sp, #1856]
	orr	w8, w9, w8
	str	w8, [sp, #1856]
	ldr	w8, [sp, #1852]
	cmp	w8, #64
	b.ge	LBB1_974
; %bb.973:
	ldr	w8, [sp, #1864]
	ldr	w9, [sp, #1808]
	lsl	w8, w8, w9
	str	w8, [sp, #1812]
	ldr	w8, [sp, #1864]
	ldr	w9, [sp, #1852]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	str	w8, [sp, #1816]
	b	LBB1_978
LBB1_974:
	ldr	w8, [sp, #1852]
	cmp	w8, #64
	b.ne	LBB1_976
; %bb.975:
	ldr	w8, [sp, #1864]
	b	LBB1_977
LBB1_976:
	ldr	w8, [sp, #1864]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
LBB1_977:
	str	w8, [sp, #1812]
	str	wzr, [sp, #1816]
LBB1_978:
	b	LBB1_979
LBB1_979:
	str	wzr, [sp, #1820]
LBB1_980:
	ldr	w8, [sp, #1856]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #1812]
	orr	w8, w9, w8
	str	w8, [sp, #1812]
LBB1_981:                               ; %shift64ExtraRightJamming.exit22
	ldr	w8, [sp, #1812]
	ldr	x9, [sp, #1824]
	str	w8, [x9]
	ldr	w8, [sp, #1816]
	ldr	x9, [sp, #1832]
	str	w8, [x9]
	ldr	w8, [sp, #1820]
	ldr	x9, [sp, #1840]
	str	w8, [x9]
	str	wzr, [sp, #1724]
	ldr	w8, [sp, #1696]
	cbz	w8, LBB1_984
; %bb.982:
	ldr	w8, [sp, #1712]
	cbz	w8, LBB1_984
; %bb.983:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #1804]
	ldr	w8, [sp, #1804]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_984:
	ldr	w8, [sp, #1704]
	cbz	w8, LBB1_986
; %bb.985:
	ldr	w8, [sp, #1712]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #1700]
	b	LBB1_994
LBB1_986:
	ldr	w8, [sp, #1728]
	cbz	w8, LBB1_990
; %bb.987:
	ldr	w8, [sp, #1708]
	cmp	w8, #2
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_989
; %bb.988:
	ldr	w8, [sp, #1712]
	cmp	w8, #0
	cset	w8, ne
LBB1_989:
	and	w8, w8, #0x1
	str	w8, [sp, #1700]
	b	LBB1_993
LBB1_990:
	ldr	w8, [sp, #1708]
	cmp	w8, #3
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_992
; %bb.991:
	ldr	w8, [sp, #1712]
	cmp	w8, #0
	cset	w8, ne
LBB1_992:
	and	w8, w8, #0x1
	str	w8, [sp, #1700]
LBB1_993:
	b	LBB1_994
LBB1_994:
	b	LBB1_995
LBB1_995:
	b	LBB1_996
LBB1_996:
	ldr	w8, [sp, #1712]
	cbz	w8, LBB1_998
; %bb.997:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_998:
	ldr	w8, [sp, #1700]
	cbz	w8, LBB1_1000
; %bb.999:
	ldr	w8, [sp, #1720]
	ldr	w9, [sp, #1716]
	str	w8, [sp, #1800]
	str	w9, [sp, #1796]
	str	wzr, [sp, #1792]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #1788]
	add	x8, sp, #1720
	str	x8, [sp, #1776]
	add	x8, sp, #1716
	str	x8, [sp, #1768]
	ldr	w8, [sp, #1796]
	ldr	w9, [sp, #1788]
	add	w8, w8, w9
	str	w8, [sp, #1764]
	ldr	w8, [sp, #1764]
	ldr	x9, [sp, #1768]
	str	w8, [x9]
	ldr	w8, [sp, #1800]
	ldr	w9, [sp, #1792]
	add	w8, w8, w9
	ldr	w9, [sp, #1764]
	ldr	w10, [sp, #1796]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #1776]
	str	w8, [x9]
	ldr	w8, [sp, #1712]
	ldr	w9, [sp, #1712]
	add	w8, w8, w9
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #1704]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #1716]
	and	w8, w9, w8
	str	w8, [sp, #1716]
	b	LBB1_1003
LBB1_1000:
	ldr	w8, [sp, #1720]
	ldr	w9, [sp, #1716]
	orr	w8, w8, w9
	cbnz	w8, LBB1_1002
; %bb.1001:
	str	wzr, [sp, #1724]
LBB1_1002:
	b	LBB1_1003
LBB1_1003:
	ldr	w8, [sp, #1728]
	ldr	w9, [sp, #1724]
	ldr	w10, [sp, #1720]
	ldr	w11, [sp, #1716]
	str	w8, [sp, #1752]
	str	w9, [sp, #1748]
	str	w10, [sp, #1744]
	str	w11, [sp, #1740]
	ldr	w8, [sp, #1740]
	str	w8, [sp, #1760]
	ldr	w8, [sp, #1752]
	ldr	w9, [sp, #1748]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1744]
	add	w8, w8, w9
	str	w8, [sp, #1756]
	ldr	x8, [x19, #1488]
	str	x8, [x19, #1464]
LBB1_1004:                              ; %roundAndPackFloat64.exit21
	ldr	x8, [x19, #1464]
	str	x8, [sp, #1688]
LBB1_1005:                              ; %float64_div.exit
	ldr	x8, [sp, #1688]
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	d0, x8
	str	d0, [sp, #24]
	ldr	d0, [sp, #24]
	fmov	x8, d0
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	str	x8, [sp, #216]
	mov	x8, #-7378697629483820647       ; =0x9999999999999999
	movk	x8, #16313, lsl #16
	movk	x8, #39322, lsl #32
	str	x8, [sp, #208]
	ldr	x8, [sp, #216]
	str	x8, [x19, #1304]
	ldr	w8, [sp, #1576]
	str	w8, [sp, #176]
	ldr	x8, [sp, #216]
	str	x8, [x19, #1296]
	ldr	w8, [sp, #1564]
	and	w8, w8, #0xfffff
	str	w8, [sp, #180]
	ldr	x8, [sp, #216]
	str	x8, [x19, #1288]
	ldr	w8, [sp, #1556]
	lsr	w8, w8, #20
	and	w8, w8, #0x7ff
	str	w8, [sp, #192]
	ldr	x8, [sp, #216]
	str	x8, [x19, #1280]
	ldr	w8, [sp, #1548]
	lsr	w8, w8, #31
	str	w8, [sp, #204]
	ldr	x8, [sp, #208]
	str	x8, [x19, #1272]
	ldr	w8, [sp, #1544]
	str	w8, [sp, #168]
	ldr	x8, [sp, #208]
	str	x8, [x19, #1264]
	ldr	w8, [sp, #1532]
	and	w8, w8, #0xfffff
	str	w8, [sp, #172]
	ldr	x8, [sp, #208]
	str	x8, [x19, #1256]
	ldr	w8, [sp, #1524]
	lsr	w8, w8, #20
	and	w8, w8, #0x7ff
	str	w8, [sp, #188]
	ldr	x8, [sp, #208]
	str	x8, [x19, #1248]
	ldr	w8, [sp, #1516]
	lsr	w8, w8, #31
	str	w8, [sp, #200]
	ldr	w8, [sp, #204]
	ldr	w9, [sp, #200]
	eor	w8, w8, w9
	str	w8, [sp, #196]
	ldr	w8, [sp, #192]
	cmp	w8, #2047
	b.ne	LBB1_1059
; %bb.1006:
	ldr	w8, [sp, #180]
	ldr	w9, [sp, #176]
	orr	w8, w8, w9
	cbnz	w8, LBB1_1009
; %bb.1007:
	ldr	w8, [sp, #188]
	cmp	w8, #2047
	b.ne	LBB1_1056
; %bb.1008:
	ldr	w8, [sp, #172]
	ldr	w9, [sp, #168]
	orr	w8, w8, w9
	cbz	w8, LBB1_1056
LBB1_1009:
	ldr	x8, [sp, #216]
	ldr	x9, [sp, #208]
	str	x8, [sp, #1432]
	str	x9, [sp, #1424]
	ldr	x8, [sp, #1432]
	str	x8, [x19, #1240]
	ldr	w8, [sp, #1508]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_1013
; %bb.1010:
	ldr	w9, [sp, #1512]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_1012
; %bb.1011:
	ldr	w8, [sp, #1508]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_1012:
LBB1_1013:                              ; %float64_is_nan.exit20
	and	w8, w8, #0x1
	str	w8, [sp, #1420]
	ldr	x8, [sp, #1432]
	str	x8, [x19, #1232]
	ldr	w8, [sp, #1500]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1017
; %bb.1014:
	ldr	w9, [sp, #1504]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_1016
; %bb.1015:
	ldr	w8, [sp, #1500]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_1016:
LBB1_1017:                              ; %float64_is_signaling_nan.exit19
	and	w8, w8, #0x1
	str	w8, [sp, #1416]
	ldr	x8, [sp, #1424]
	str	x8, [x19, #1224]
	ldr	w8, [sp, #1492]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_1021
; %bb.1018:
	ldr	w9, [sp, #1496]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_1020
; %bb.1019:
	ldr	w8, [sp, #1492]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_1020:
LBB1_1021:                              ; %float64_is_nan.exit18
	and	w8, w8, #0x1
	str	w8, [sp, #1412]
	ldr	x8, [sp, #1424]
	str	x8, [x19, #1216]
	ldr	w8, [sp, #1484]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1025
; %bb.1022:
	ldr	w9, [sp, #1488]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_1024
; %bb.1023:
	ldr	w8, [sp, #1484]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_1024:
LBB1_1025:                              ; %float64_is_signaling_nan.exit17
	and	w8, w8, #0x1
	str	w8, [sp, #1408]
	ldr	w8, [sp, #1432]
	orr	w8, w8, #0x80000
	str	w8, [sp, #1432]
	ldr	w8, [sp, #1424]
	orr	w8, w8, #0x80000
	str	w8, [sp, #1424]
	ldr	w8, [sp, #1416]
	ldr	w9, [sp, #1408]
	orr	w8, w8, w9
	cbz	w8, LBB1_1027
; %bb.1026:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1480]
	ldr	w8, [sp, #1480]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_1027:
	ldr	w8, [sp, #1416]
	cbz	w8, LBB1_1034
; %bb.1028:
	ldr	w8, [sp, #1408]
	cbz	w8, LBB1_1030
; %bb.1029:
	b	LBB1_1038
LBB1_1030:
	ldr	w8, [sp, #1412]
	cbz	w8, LBB1_1032
; %bb.1031:
	ldr	w8, [sp, #1424]
	str	w8, [sp, #1440]
	ldr	w8, [sp, #1428]
	str	w8, [sp, #1444]
	b	LBB1_1033
LBB1_1032:
	ldr	w8, [sp, #1432]
	str	w8, [sp, #1440]
	ldr	w8, [sp, #1436]
	str	w8, [sp, #1444]
LBB1_1033:
	b	LBB1_1055
LBB1_1034:
	ldr	w8, [sp, #1420]
	cbz	w8, LBB1_1054
; %bb.1035:
	ldr	w8, [sp, #1408]
	ldr	w9, [sp, #1412]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_1037
; %bb.1036:
	ldr	w8, [sp, #1432]
	str	w8, [sp, #1440]
	ldr	w8, [sp, #1436]
	str	w8, [sp, #1444]
	b	LBB1_1055
LBB1_1037:
	b	LBB1_1038
LBB1_1038:
	ldr	w8, [sp, #1432]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1436]
	ldr	w10, [sp, #1424]
	lsl	w10, w10, #1
	ldr	w11, [sp, #1428]
	str	w8, [sp, #1476]
	str	w9, [sp, #1472]
	str	w10, [sp, #1468]
	str	w11, [sp, #1464]
	ldr	w9, [sp, #1476]
	ldr	w10, [sp, #1468]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_1042
; %bb.1039:
	ldr	w8, [sp, #1476]
	ldr	w9, [sp, #1468]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1041
; %bb.1040:
	ldr	w8, [sp, #1472]
	ldr	w9, [sp, #1464]
	cmp	w8, w9
	cset	w8, lo
LBB1_1041:
LBB1_1042:                              ; %lt64.exit16
	and	w8, w8, #0x1
	cbz	w8, LBB1_1044
; %bb.1043:
	ldr	w8, [sp, #1424]
	str	w8, [sp, #1440]
	ldr	w8, [sp, #1428]
	str	w8, [sp, #1444]
	b	LBB1_1055
LBB1_1044:
	ldr	w8, [sp, #1424]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1428]
	ldr	w10, [sp, #1432]
	lsl	w10, w10, #1
	ldr	w11, [sp, #1436]
	str	w8, [sp, #1460]
	str	w9, [sp, #1456]
	str	w10, [sp, #1452]
	str	w11, [sp, #1448]
	ldr	w9, [sp, #1460]
	ldr	w10, [sp, #1452]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_1048
; %bb.1045:
	ldr	w8, [sp, #1460]
	ldr	w9, [sp, #1452]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1047
; %bb.1046:
	ldr	w8, [sp, #1456]
	ldr	w9, [sp, #1448]
	cmp	w8, w9
	cset	w8, lo
LBB1_1047:
LBB1_1048:                              ; %lt64.exit15
	and	w8, w8, #0x1
	cbz	w8, LBB1_1050
; %bb.1049:
	ldr	w8, [sp, #1432]
	str	w8, [sp, #1440]
	ldr	w8, [sp, #1436]
	str	w8, [sp, #1444]
	b	LBB1_1055
LBB1_1050:
	ldr	w8, [sp, #1432]
	ldr	w9, [sp, #1424]
	cmp	w8, w9
	b.hs	LBB1_1052
; %bb.1051:
	ldr	w8, [sp, #1432]
	str	w8, [sp, #1440]
	ldr	w8, [sp, #1436]
	str	w8, [sp, #1444]
	b	LBB1_1053
LBB1_1052:
	ldr	w8, [sp, #1424]
	str	w8, [sp, #1440]
	ldr	w8, [sp, #1428]
	str	w8, [sp, #1444]
LBB1_1053:
	b	LBB1_1055
LBB1_1054:
	ldr	w8, [sp, #1424]
	str	w8, [sp, #1440]
	ldr	w8, [sp, #1428]
	str	w8, [sp, #1444]
LBB1_1055:                              ; %propagateFloat64NaN.exit14
	ldr	x8, [sp, #1440]
	str	x8, [sp, #224]
	b	LBB1_1248
LBB1_1056:
	ldr	w8, [sp, #188]
	ldr	w9, [sp, #172]
	orr	w8, w8, w9
	ldr	w9, [sp, #168]
	orr	w8, w8, w9
	cbnz	w8, LBB1_1058
; %bb.1057:
	b	LBB1_1110
LBB1_1058:
	ldr	w8, [sp, #196]
	str	w8, [sp, #1396]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #1392]
	str	wzr, [sp, #1388]
	str	wzr, [sp, #1384]
	ldr	w8, [sp, #1384]
	str	w8, [sp, #1404]
	ldr	w8, [sp, #1396]
	ldr	w9, [sp, #1392]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1388]
	add	w8, w8, w9
	str	w8, [sp, #1400]
	ldr	x8, [sp, #1400]
	str	x8, [sp, #224]
	b	LBB1_1248
LBB1_1059:
	ldr	w8, [sp, #188]
	cmp	w8, #2047
	b.ne	LBB1_1112
; %bb.1060:
	ldr	w8, [sp, #172]
	ldr	w9, [sp, #168]
	orr	w8, w8, w9
	cbz	w8, LBB1_1108
; %bb.1061:
	ldr	x8, [sp, #216]
	ldr	x9, [sp, #208]
	str	x8, [x19, #1032]
	str	x9, [x19, #1024]
	ldr	x8, [x19, #1032]
	str	x8, [sp, #1376]
	ldr	w8, [sp, #1376]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_1065
; %bb.1062:
	ldr	w9, [sp, #1380]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_1064
; %bb.1063:
	ldr	w8, [sp, #1376]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_1064:
LBB1_1065:                              ; %float64_is_nan.exit13
	and	w8, w8, #0x1
	str	w8, [sp, #1288]
	ldr	x8, [x19, #1032]
	str	x8, [sp, #1368]
	ldr	w8, [sp, #1368]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1069
; %bb.1066:
	ldr	w9, [sp, #1372]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_1068
; %bb.1067:
	ldr	w8, [sp, #1368]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_1068:
LBB1_1069:                              ; %float64_is_signaling_nan.exit12
	and	w8, w8, #0x1
	str	w8, [sp, #1284]
	ldr	x8, [x19, #1024]
	str	x8, [sp, #1360]
	ldr	w8, [sp, #1360]
	mov	w9, #-2097152                   ; =0xffe00000
	cmp	w9, w8, lsl #1
	mov	w8, #0                          ; =0x0
	b.hi	LBB1_1073
; %bb.1070:
	ldr	w9, [sp, #1364]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_1072
; %bb.1071:
	ldr	w8, [sp, #1360]
	and	w8, w8, #0xfffff
	cmp	w8, #0
	cset	w8, ne
LBB1_1072:
LBB1_1073:                              ; %float64_is_nan.exit
	and	w8, w8, #0x1
	str	w8, [sp, #1280]
	ldr	x8, [x19, #1024]
	str	x8, [sp, #1352]
	ldr	w8, [sp, #1352]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1077
; %bb.1074:
	ldr	w9, [sp, #1356]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_1076
; %bb.1075:
	ldr	w8, [sp, #1352]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_1076:
LBB1_1077:                              ; %float64_is_signaling_nan.exit11
	and	w8, w8, #0x1
	str	w8, [sp, #1276]
	ldr	w8, [sp, #1300]
	orr	w8, w8, #0x80000
	str	w8, [sp, #1300]
	ldr	w8, [sp, #1292]
	orr	w8, w8, #0x80000
	str	w8, [sp, #1292]
	ldr	w8, [sp, #1284]
	ldr	w9, [sp, #1276]
	orr	w8, w8, w9
	cbz	w8, LBB1_1079
; %bb.1078:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1348]
	ldr	w8, [sp, #1348]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_1079:
	ldr	w8, [sp, #1284]
	cbz	w8, LBB1_1086
; %bb.1080:
	ldr	w8, [sp, #1276]
	cbz	w8, LBB1_1082
; %bb.1081:
	b	LBB1_1090
LBB1_1082:
	ldr	w8, [sp, #1280]
	cbz	w8, LBB1_1084
; %bb.1083:
	ldr	w8, [sp, #1292]
	str	w8, [sp, #1308]
	ldr	w8, [sp, #1296]
	str	w8, [sp, #1312]
	b	LBB1_1085
LBB1_1084:
	ldr	w8, [sp, #1300]
	str	w8, [sp, #1308]
	ldr	w8, [sp, #1304]
	str	w8, [sp, #1312]
LBB1_1085:
	b	LBB1_1107
LBB1_1086:
	ldr	w8, [sp, #1288]
	cbz	w8, LBB1_1106
; %bb.1087:
	ldr	w8, [sp, #1276]
	ldr	w9, [sp, #1280]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_1089
; %bb.1088:
	ldr	w8, [sp, #1300]
	str	w8, [sp, #1308]
	ldr	w8, [sp, #1304]
	str	w8, [sp, #1312]
	b	LBB1_1107
LBB1_1089:
	b	LBB1_1090
LBB1_1090:
	ldr	w8, [sp, #1300]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1304]
	ldr	w10, [sp, #1292]
	lsl	w10, w10, #1
	ldr	w11, [sp, #1296]
	str	w8, [sp, #1344]
	str	w9, [sp, #1340]
	str	w10, [sp, #1336]
	str	w11, [sp, #1332]
	ldr	w9, [sp, #1344]
	ldr	w10, [sp, #1336]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_1094
; %bb.1091:
	ldr	w8, [sp, #1344]
	ldr	w9, [sp, #1336]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1093
; %bb.1092:
	ldr	w8, [sp, #1340]
	ldr	w9, [sp, #1332]
	cmp	w8, w9
	cset	w8, lo
LBB1_1093:
LBB1_1094:                              ; %lt64.exit10
	and	w8, w8, #0x1
	cbz	w8, LBB1_1096
; %bb.1095:
	ldr	w8, [sp, #1292]
	str	w8, [sp, #1308]
	ldr	w8, [sp, #1296]
	str	w8, [sp, #1312]
	b	LBB1_1107
LBB1_1096:
	ldr	w8, [sp, #1292]
	lsl	w8, w8, #1
	ldr	w9, [sp, #1296]
	ldr	w10, [sp, #1300]
	lsl	w10, w10, #1
	ldr	w11, [sp, #1304]
	str	w8, [sp, #1328]
	str	w9, [sp, #1324]
	str	w10, [sp, #1320]
	str	w11, [sp, #1316]
	ldr	w9, [sp, #1328]
	ldr	w10, [sp, #1320]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_1100
; %bb.1097:
	ldr	w8, [sp, #1328]
	ldr	w9, [sp, #1320]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1099
; %bb.1098:
	ldr	w8, [sp, #1324]
	ldr	w9, [sp, #1316]
	cmp	w8, w9
	cset	w8, lo
LBB1_1099:
LBB1_1100:                              ; %lt64.exit9
	and	w8, w8, #0x1
	cbz	w8, LBB1_1102
; %bb.1101:
	ldr	w8, [sp, #1300]
	str	w8, [sp, #1308]
	ldr	w8, [sp, #1304]
	str	w8, [sp, #1312]
	b	LBB1_1107
LBB1_1102:
	ldr	w8, [sp, #1300]
	ldr	w9, [sp, #1292]
	cmp	w8, w9
	b.hs	LBB1_1104
; %bb.1103:
	ldr	w8, [sp, #1300]
	str	w8, [sp, #1308]
	ldr	w8, [sp, #1304]
	str	w8, [sp, #1312]
	b	LBB1_1105
LBB1_1104:
	ldr	w8, [sp, #1292]
	str	w8, [sp, #1308]
	ldr	w8, [sp, #1296]
	str	w8, [sp, #1312]
LBB1_1105:
	b	LBB1_1107
LBB1_1106:
	ldr	w8, [sp, #1292]
	str	w8, [sp, #1308]
	ldr	w8, [sp, #1296]
	str	w8, [sp, #1312]
LBB1_1107:                              ; %propagateFloat64NaN.exit
	ldr	x8, [x19, #1040]
	str	x8, [sp, #224]
	b	LBB1_1248
LBB1_1108:
	ldr	w8, [sp, #192]
	ldr	w9, [sp, #180]
	orr	w8, w8, w9
	ldr	w9, [sp, #176]
	orr	w8, w8, w9
	cbnz	w8, LBB1_1111
; %bb.1109:
	b	LBB1_1110
LBB1_1110:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1272]
	ldr	w8, [sp, #1272]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	str	wzr, [sp, #148]
	mov	w8, #-524288                    ; =0xfff80000
	str	w8, [sp, #144]
	ldr	w8, [sp, #144]
	str	w8, [sp, #224]
	ldr	w8, [sp, #148]
	str	w8, [sp, #228]
	b	LBB1_1248
LBB1_1111:
	ldr	w8, [sp, #196]
	str	w8, [sp, #1260]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #1256]
	str	wzr, [sp, #1252]
	str	wzr, [sp, #1248]
	ldr	w8, [sp, #1248]
	str	w8, [sp, #1268]
	ldr	w8, [sp, #1260]
	ldr	w9, [sp, #1256]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1252]
	add	w8, w8, w9
	str	w8, [sp, #1264]
	ldr	x8, [sp, #1264]
	str	x8, [sp, #224]
	b	LBB1_1248
LBB1_1112:
	ldr	w8, [sp, #192]
	cbnz	w8, LBB1_1133
; %bb.1113:
	ldr	w8, [sp, #180]
	ldr	w9, [sp, #176]
	orr	w8, w8, w9
	cbnz	w8, LBB1_1115
; %bb.1114:
	ldr	w8, [sp, #196]
	str	w8, [sp, #1236]
	str	wzr, [sp, #1232]
	str	wzr, [sp, #1228]
	str	wzr, [sp, #1224]
	ldr	w8, [sp, #1224]
	str	w8, [sp, #1244]
	ldr	w8, [sp, #1236]
	ldr	w9, [sp, #1232]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1228]
	add	w8, w8, w9
	str	w8, [sp, #1240]
	ldr	x8, [sp, #1240]
	str	x8, [sp, #224]
	b	LBB1_1248
LBB1_1115:
	ldr	w8, [sp, #180]
	ldr	w9, [sp, #176]
	str	w8, [sp, #1172]
	str	w9, [sp, #1168]
	add	x8, sp, #192
	str	x8, [sp, #1160]
	add	x8, sp, #180
	str	x8, [sp, #1152]
	add	x8, sp, #176
	str	x8, [sp, #1144]
	ldr	w8, [sp, #1172]
	cbnz	w8, LBB1_1124
; %bb.1116:
	ldr	w8, [sp, #1168]
	str	w8, [sp, #1220]
	str	wzr, [sp, #1216]
	ldr	w8, [sp, #1220]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_1118
; %bb.1117:
	ldr	w8, [sp, #1216]
	add	w8, w8, #16
	str	w8, [sp, #1216]
	ldr	w8, [sp, #1220]
	lsl	w8, w8, #16
	str	w8, [sp, #1220]
LBB1_1118:
	ldr	w8, [sp, #1220]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_1120
; %bb.1119:
	ldr	w8, [sp, #1216]
	add	w8, w8, #8
	str	w8, [sp, #1216]
	ldr	w8, [sp, #1220]
	lsl	w8, w8, #8
	str	w8, [sp, #1220]
LBB1_1120:                              ; %countLeadingZeros32.exit8
	ldr	w8, [sp, #1220]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1216]
	add	w8, w9, w8
	str	w8, [sp, #1216]
	ldr	w8, [sp, #1216]
	sub	w8, w8, #11
	str	w8, [sp, #1140]
	ldr	w8, [sp, #1140]
	tbz	w8, #31, LBB1_1122
; %bb.1121:
	ldr	w8, [sp, #1168]
	ldr	w9, [sp, #1140]
	neg	w9, w9
	lsr	w8, w8, w9
	ldr	x9, [sp, #1152]
	str	w8, [x9]
	ldr	w8, [sp, #1168]
	ldr	w9, [sp, #1140]
	and	w9, w9, #0x1f
	lsl	w8, w8, w9
	ldr	x9, [sp, #1144]
	str	w8, [x9]
	b	LBB1_1123
LBB1_1122:
	ldr	w8, [sp, #1168]
	ldr	w9, [sp, #1140]
	lsl	w8, w8, w9
	ldr	x9, [sp, #1152]
	str	w8, [x9]
	ldr	x8, [sp, #1144]
	str	wzr, [x8]
LBB1_1123:
	ldr	w8, [sp, #1140]
	neg	w8, w8
	sub	w8, w8, #31
	ldr	x9, [sp, #1160]
	str	w8, [x9]
	b	LBB1_1132
LBB1_1124:
	ldr	w8, [sp, #1172]
	str	w8, [sp, #1212]
	str	wzr, [sp, #1208]
	ldr	w8, [sp, #1212]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_1126
; %bb.1125:
	ldr	w8, [sp, #1208]
	add	w8, w8, #16
	str	w8, [sp, #1208]
	ldr	w8, [sp, #1212]
	lsl	w8, w8, #16
	str	w8, [sp, #1212]
LBB1_1126:
	ldr	w8, [sp, #1212]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_1128
; %bb.1127:
	ldr	w8, [sp, #1208]
	add	w8, w8, #8
	str	w8, [sp, #1208]
	ldr	w8, [sp, #1212]
	lsl	w8, w8, #8
	str	w8, [sp, #1212]
LBB1_1128:                              ; %countLeadingZeros32.exit7
	ldr	w8, [sp, #1212]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1208]
	add	w8, w9, w8
	str	w8, [sp, #1208]
	ldr	w8, [sp, #1208]
	sub	w8, w8, #11
	str	w8, [sp, #1140]
	ldr	w8, [sp, #1172]
	ldr	w9, [sp, #1168]
	ldr	w10, [sp, #1140]
	ldr	x11, [sp, #1152]
	ldr	x12, [sp, #1144]
	str	w8, [sp, #1204]
	str	w9, [sp, #1200]
	str	w10, [sp, #1196]
	str	x11, [sp, #1184]
	str	x12, [sp, #1176]
	ldr	w8, [sp, #1200]
	ldr	w9, [sp, #1196]
	lsl	w8, w8, w9
	ldr	x9, [sp, #1176]
	str	w8, [x9]
	ldr	w8, [sp, #1196]
	cbnz	w8, LBB1_1130
; %bb.1129:
	ldr	w8, [sp, #1204]
	b	LBB1_1131
LBB1_1130:
	ldr	w8, [sp, #1204]
	ldr	w9, [sp, #1196]
	lsl	w8, w8, w9
	ldr	w9, [sp, #1200]
	ldr	w10, [sp, #1196]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_1131:                              ; %shortShift64Left.exit6
	ldr	x9, [sp, #1184]
	str	w8, [x9]
	ldr	w8, [sp, #1140]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #1160]
	str	w8, [x9]
LBB1_1132:                              ; %normalizeFloat64Subnormal.exit5
	b	LBB1_1133
LBB1_1133:
	ldr	w8, [sp, #188]
	cbnz	w8, LBB1_1154
; %bb.1134:
	ldr	w8, [sp, #172]
	ldr	w9, [sp, #168]
	orr	w8, w8, w9
	cbnz	w8, LBB1_1136
; %bb.1135:
	ldr	w8, [sp, #196]
	str	w8, [sp, #1128]
	str	wzr, [sp, #1124]
	str	wzr, [sp, #1120]
	str	wzr, [sp, #1116]
	ldr	w8, [sp, #1116]
	str	w8, [sp, #1136]
	ldr	w8, [sp, #1128]
	ldr	w9, [sp, #1124]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1120]
	add	w8, w8, w9
	str	w8, [sp, #1132]
	ldr	x8, [x19, #864]
	str	x8, [sp, #224]
	b	LBB1_1248
LBB1_1136:
	ldr	w8, [sp, #172]
	ldr	w9, [sp, #168]
	str	w8, [sp, #1068]
	str	w9, [sp, #1064]
	add	x8, sp, #188
	str	x8, [sp, #1056]
	add	x8, sp, #172
	str	x8, [sp, #1048]
	add	x8, sp, #168
	str	x8, [sp, #1040]
	ldr	w8, [sp, #1068]
	cbnz	w8, LBB1_1145
; %bb.1137:
	ldr	w8, [sp, #1064]
	str	w8, [sp, #1112]
	str	wzr, [sp, #1108]
	ldr	w8, [sp, #1112]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_1139
; %bb.1138:
	ldr	w8, [sp, #1108]
	add	w8, w8, #16
	str	w8, [sp, #1108]
	ldr	w8, [sp, #1112]
	lsl	w8, w8, #16
	str	w8, [sp, #1112]
LBB1_1139:
	ldr	w8, [sp, #1112]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_1141
; %bb.1140:
	ldr	w8, [sp, #1108]
	add	w8, w8, #8
	str	w8, [sp, #1108]
	ldr	w8, [sp, #1112]
	lsl	w8, w8, #8
	str	w8, [sp, #1112]
LBB1_1141:                              ; %countLeadingZeros32.exit4
	ldr	w8, [sp, #1112]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1108]
	add	w8, w9, w8
	str	w8, [sp, #1108]
	ldr	w8, [sp, #1108]
	sub	w8, w8, #11
	str	w8, [sp, #1036]
	ldr	w8, [sp, #1036]
	tbz	w8, #31, LBB1_1143
; %bb.1142:
	ldr	w8, [sp, #1064]
	ldr	w9, [sp, #1036]
	neg	w9, w9
	lsr	w8, w8, w9
	ldr	x9, [sp, #1048]
	str	w8, [x9]
	ldr	w8, [sp, #1064]
	ldr	w9, [sp, #1036]
	and	w9, w9, #0x1f
	lsl	w8, w8, w9
	ldr	x9, [sp, #1040]
	str	w8, [x9]
	b	LBB1_1144
LBB1_1143:
	ldr	w8, [sp, #1064]
	ldr	w9, [sp, #1036]
	lsl	w8, w8, w9
	ldr	x9, [sp, #1048]
	str	w8, [x9]
	ldr	x8, [sp, #1040]
	str	wzr, [x8]
LBB1_1144:
	ldr	w8, [sp, #1036]
	neg	w8, w8
	sub	w8, w8, #31
	ldr	x9, [sp, #1056]
	str	w8, [x9]
	b	LBB1_1153
LBB1_1145:
	ldr	w8, [sp, #1068]
	str	w8, [sp, #1104]
	str	wzr, [sp, #1100]
	ldr	w8, [sp, #1104]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB1_1147
; %bb.1146:
	ldr	w8, [sp, #1100]
	add	w8, w8, #16
	str	w8, [sp, #1100]
	ldr	w8, [sp, #1104]
	lsl	w8, w8, #16
	str	w8, [sp, #1104]
LBB1_1147:
	ldr	w8, [sp, #1104]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB1_1149
; %bb.1148:
	ldr	w8, [sp, #1100]
	add	w8, w8, #8
	str	w8, [sp, #1100]
	ldr	w8, [sp, #1104]
	lsl	w8, w8, #8
	str	w8, [sp, #1104]
LBB1_1149:                              ; %countLeadingZeros32.exit
	ldr	w8, [sp, #1104]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1100]
	add	w8, w9, w8
	str	w8, [sp, #1100]
	ldr	w8, [sp, #1100]
	sub	w8, w8, #11
	str	w8, [sp, #1036]
	ldr	w8, [sp, #1068]
	ldr	w9, [sp, #1064]
	ldr	w10, [sp, #1036]
	ldr	x11, [sp, #1048]
	ldr	x12, [sp, #1040]
	str	w8, [sp, #1096]
	str	w9, [sp, #1092]
	str	w10, [sp, #1088]
	str	x11, [sp, #1080]
	str	x12, [sp, #1072]
	ldr	w8, [sp, #1092]
	ldr	w9, [sp, #1088]
	lsl	w8, w8, w9
	ldr	x9, [sp, #1072]
	str	w8, [x9]
	ldr	w8, [sp, #1088]
	cbnz	w8, LBB1_1151
; %bb.1150:
	ldr	w8, [sp, #1096]
	b	LBB1_1152
LBB1_1151:
	ldr	w8, [sp, #1096]
	ldr	w9, [sp, #1088]
	lsl	w8, w8, w9
	ldr	w9, [sp, #1092]
	ldr	w10, [sp, #1088]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_1152:                              ; %shortShift64Left.exit3
	ldr	x9, [sp, #1080]
	str	w8, [x9]
	ldr	w8, [sp, #1036]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #1056]
	str	w8, [x9]
LBB1_1153:                              ; %normalizeFloat64Subnormal.exit
	b	LBB1_1154
LBB1_1154:
	ldr	w8, [sp, #192]
	ldr	w9, [sp, #188]
	add	w8, w8, w9
	sub	w8, w8, #1024
	str	w8, [sp, #184]
	ldr	w8, [sp, #180]
	orr	w8, w8, #0x100000
	str	w8, [sp, #180]
	ldr	w8, [sp, #172]
	ldr	w9, [sp, #168]
	str	w8, [sp, #1032]
	str	w9, [sp, #1028]
	mov	w8, #12                         ; =0xc
	str	w8, [sp, #1024]
	add	x8, sp, #172
	str	x8, [sp, #1016]
	add	x8, sp, #168
	str	x8, [sp, #1008]
	ldr	w8, [sp, #1028]
	ldr	w9, [sp, #1024]
	lsl	w8, w8, w9
	ldr	x9, [sp, #1008]
	str	w8, [x9]
	ldr	w8, [sp, #1024]
	cbnz	w8, LBB1_1156
; %bb.1155:
	ldr	w8, [sp, #1032]
	b	LBB1_1157
LBB1_1156:
	ldr	w8, [sp, #1032]
	ldr	w9, [sp, #1024]
	lsl	w8, w8, w9
	ldr	w9, [sp, #1028]
	ldr	w10, [sp, #1024]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsr	w9, w9, w10
	orr	w8, w8, w9
LBB1_1157:                              ; %shortShift64Left.exit
	ldr	x9, [sp, #1016]
	str	w8, [x9]
	ldr	w8, [sp, #180]
	ldr	w9, [sp, #176]
	ldr	w10, [sp, #172]
	ldr	w11, [sp, #168]
	str	w8, [sp, #656]
	str	w9, [sp, #652]
	str	w10, [sp, #648]
	str	w11, [sp, #644]
	add	x8, sp, #164
	str	x8, [sp, #632]
	add	x8, sp, #160
	str	x8, [sp, #624]
	add	x8, sp, #156
	str	x8, [sp, #616]
	add	x8, sp, #152
	str	x8, [sp, #608]
	ldr	w8, [sp, #652]
	ldr	w9, [sp, #644]
	str	w8, [sp, #1004]
	str	w9, [sp, #1000]
	add	x8, sp, #596
	str	x8, [sp, #992]
	add	x8, sp, #592
	str	x8, [sp, #984]
	ldr	w8, [sp, #1004]
	strh	w8, [sp, #980]
	ldr	w8, [sp, #1004]
	lsr	w8, w8, #16
	strh	w8, [sp, #982]
	ldr	w8, [sp, #1000]
	strh	w8, [sp, #976]
	ldr	w8, [sp, #1000]
	lsr	w8, w8, #16
	strh	w8, [sp, #978]
	ldrh	w8, [sp, #980]
	ldrh	w9, [sp, #976]
	mul	w8, w8, w9
	str	w8, [sp, #960]
	ldrh	w8, [sp, #980]
	ldrh	w9, [sp, #978]
	mul	w8, w8, w9
	str	w8, [sp, #968]
	ldrh	w8, [sp, #982]
	ldrh	w9, [sp, #976]
	mul	w8, w8, w9
	str	w8, [sp, #964]
	ldrh	w8, [sp, #982]
	ldrh	w9, [sp, #978]
	mul	w8, w8, w9
	str	w8, [sp, #972]
	ldr	w8, [sp, #964]
	ldr	w9, [sp, #968]
	add	w8, w9, w8
	str	w8, [sp, #968]
	ldr	w8, [sp, #968]
	ldr	w9, [sp, #964]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #968]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #972]
	add	w8, w9, w8
	str	w8, [sp, #972]
	ldr	w8, [sp, #968]
	lsl	w8, w8, #16
	str	w8, [sp, #968]
	ldr	w8, [sp, #968]
	ldr	w9, [sp, #960]
	add	w8, w9, w8
	str	w8, [sp, #960]
	ldr	w8, [sp, #960]
	ldr	w9, [sp, #968]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #972]
	add	w8, w9, w8
	str	w8, [sp, #972]
	ldr	w8, [sp, #960]
	ldr	x9, [sp, #984]
	str	w8, [x9]
	ldr	w8, [sp, #972]
	ldr	x9, [sp, #992]
	str	w8, [x9]
	ldr	w8, [sp, #652]
	ldr	w9, [sp, #648]
	str	w8, [sp, #956]
	str	w9, [sp, #952]
	add	x8, sp, #600
	str	x8, [sp, #944]
	add	x8, sp, #584
	str	x8, [sp, #936]
	ldr	w8, [sp, #956]
	strh	w8, [sp, #932]
	ldr	w8, [sp, #956]
	lsr	w8, w8, #16
	strh	w8, [sp, #934]
	ldr	w8, [sp, #952]
	strh	w8, [sp, #928]
	ldr	w8, [sp, #952]
	lsr	w8, w8, #16
	strh	w8, [sp, #930]
	ldrh	w8, [sp, #932]
	ldrh	w9, [sp, #928]
	mul	w8, w8, w9
	str	w8, [sp, #912]
	ldrh	w8, [sp, #932]
	ldrh	w9, [sp, #930]
	mul	w8, w8, w9
	str	w8, [sp, #920]
	ldrh	w8, [sp, #934]
	ldrh	w9, [sp, #928]
	mul	w8, w8, w9
	str	w8, [sp, #916]
	ldrh	w8, [sp, #934]
	ldrh	w9, [sp, #930]
	mul	w8, w8, w9
	str	w8, [sp, #924]
	ldr	w8, [sp, #916]
	ldr	w9, [sp, #920]
	add	w8, w9, w8
	str	w8, [sp, #920]
	ldr	w8, [sp, #920]
	ldr	w9, [sp, #916]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #920]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #924]
	add	w8, w9, w8
	str	w8, [sp, #924]
	ldr	w8, [sp, #920]
	lsl	w8, w8, #16
	str	w8, [sp, #920]
	ldr	w8, [sp, #920]
	ldr	w9, [sp, #912]
	add	w8, w9, w8
	str	w8, [sp, #912]
	ldr	w8, [sp, #912]
	ldr	w9, [sp, #920]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #924]
	add	w8, w9, w8
	str	w8, [sp, #924]
	ldr	w8, [sp, #912]
	ldr	x9, [sp, #936]
	str	w8, [x9]
	ldr	w8, [sp, #924]
	ldr	x9, [sp, #944]
	str	w8, [x9]
	ldr	w8, [sp, #600]
	ldr	w9, [sp, #584]
	ldr	w10, [sp, #596]
	str	w8, [sp, #908]
	str	w9, [sp, #904]
	str	wzr, [sp, #900]
	str	w10, [sp, #896]
	add	x8, sp, #600
	str	x8, [sp, #888]
	add	x8, sp, #596
	str	x8, [sp, #880]
	ldr	w8, [sp, #904]
	ldr	w9, [sp, #896]
	add	w8, w8, w9
	str	w8, [sp, #876]
	ldr	w8, [sp, #876]
	ldr	x9, [sp, #880]
	str	w8, [x9]
	ldr	w8, [sp, #908]
	ldr	w9, [sp, #900]
	add	w8, w8, w9
	ldr	w9, [sp, #876]
	ldr	w10, [sp, #904]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #888]
	str	w8, [x9]
	ldr	w8, [sp, #656]
	ldr	w9, [sp, #648]
	str	w8, [sp, #872]
	str	w9, [sp, #868]
	add	x8, sp, #604
	str	x8, [sp, #856]
	add	x8, sp, #588
	str	x8, [sp, #848]
	ldr	w8, [sp, #872]
	strh	w8, [sp, #844]
	ldr	w8, [sp, #872]
	lsr	w8, w8, #16
	strh	w8, [sp, #846]
	ldr	w8, [sp, #868]
	strh	w8, [sp, #840]
	ldr	w8, [sp, #868]
	lsr	w8, w8, #16
	strh	w8, [sp, #842]
	ldrh	w8, [sp, #844]
	ldrh	w9, [sp, #840]
	mul	w8, w8, w9
	str	w8, [sp, #824]
	ldrh	w8, [sp, #844]
	ldrh	w9, [sp, #842]
	mul	w8, w8, w9
	str	w8, [sp, #832]
	ldrh	w8, [sp, #846]
	ldrh	w9, [sp, #840]
	mul	w8, w8, w9
	str	w8, [sp, #828]
	ldrh	w8, [sp, #846]
	ldrh	w9, [sp, #842]
	mul	w8, w8, w9
	str	w8, [sp, #836]
	ldr	w8, [sp, #828]
	ldr	w9, [sp, #832]
	add	w8, w9, w8
	str	w8, [sp, #832]
	ldr	w8, [sp, #832]
	ldr	w9, [sp, #828]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #832]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #836]
	add	w8, w9, w8
	str	w8, [sp, #836]
	ldr	w8, [sp, #832]
	lsl	w8, w8, #16
	str	w8, [sp, #832]
	ldr	w8, [sp, #832]
	ldr	w9, [sp, #824]
	add	w8, w9, w8
	str	w8, [sp, #824]
	ldr	w8, [sp, #824]
	ldr	w9, [sp, #832]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #836]
	add	w8, w9, w8
	str	w8, [sp, #836]
	ldr	w8, [sp, #824]
	ldr	x9, [sp, #848]
	str	w8, [x9]
	ldr	w8, [sp, #836]
	ldr	x9, [sp, #856]
	str	w8, [x9]
	ldr	w8, [sp, #604]
	ldr	w9, [sp, #588]
	ldr	w10, [sp, #600]
	str	w8, [sp, #820]
	str	w9, [sp, #816]
	str	wzr, [sp, #812]
	str	w10, [sp, #808]
	add	x8, sp, #604
	str	x8, [sp, #800]
	add	x8, sp, #600
	str	x8, [sp, #792]
	ldr	w8, [sp, #816]
	ldr	w9, [sp, #808]
	add	w8, w8, w9
	str	w8, [sp, #788]
	ldr	w8, [sp, #788]
	ldr	x9, [sp, #792]
	str	w8, [x9]
	ldr	w8, [sp, #820]
	ldr	w9, [sp, #812]
	add	w8, w8, w9
	ldr	w9, [sp, #788]
	ldr	w10, [sp, #816]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #800]
	str	w8, [x9]
	ldr	w8, [sp, #656]
	ldr	w9, [sp, #644]
	str	w8, [sp, #784]
	str	w9, [sp, #780]
	add	x8, sp, #588
	str	x8, [sp, #768]
	add	x8, sp, #584
	str	x8, [sp, #760]
	ldr	w8, [sp, #784]
	strh	w8, [sp, #756]
	ldr	w8, [sp, #784]
	lsr	w8, w8, #16
	strh	w8, [sp, #758]
	ldr	w8, [sp, #780]
	strh	w8, [sp, #752]
	ldr	w8, [sp, #780]
	lsr	w8, w8, #16
	strh	w8, [sp, #754]
	ldrh	w8, [sp, #756]
	ldrh	w9, [sp, #752]
	mul	w8, w8, w9
	str	w8, [sp, #736]
	ldrh	w8, [sp, #756]
	ldrh	w9, [sp, #754]
	mul	w8, w8, w9
	str	w8, [sp, #744]
	ldrh	w8, [sp, #758]
	ldrh	w9, [sp, #752]
	mul	w8, w8, w9
	str	w8, [sp, #740]
	ldrh	w8, [sp, #758]
	ldrh	w9, [sp, #754]
	mul	w8, w8, w9
	str	w8, [sp, #748]
	ldr	w8, [sp, #740]
	ldr	w9, [sp, #744]
	add	w8, w9, w8
	str	w8, [sp, #744]
	ldr	w8, [sp, #744]
	ldr	w9, [sp, #740]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #744]
	lsr	w9, w9, #16
	add	w8, w9, w8, lsl #16
	ldr	w9, [sp, #748]
	add	w8, w9, w8
	str	w8, [sp, #748]
	ldr	w8, [sp, #744]
	lsl	w8, w8, #16
	str	w8, [sp, #744]
	ldr	w8, [sp, #744]
	ldr	w9, [sp, #736]
	add	w8, w9, w8
	str	w8, [sp, #736]
	ldr	w8, [sp, #736]
	ldr	w9, [sp, #744]
	cmp	w8, w9
	cset	w8, lo
	and	w8, w8, #0x1
	ldr	w9, [sp, #748]
	add	w8, w9, w8
	str	w8, [sp, #748]
	ldr	w8, [sp, #736]
	ldr	x9, [sp, #760]
	str	w8, [x9]
	ldr	w8, [sp, #748]
	ldr	x9, [sp, #768]
	str	w8, [x9]
	ldr	w8, [sp, #588]
	ldr	w9, [sp, #584]
	ldr	w10, [sp, #596]
	str	w8, [sp, #732]
	str	w9, [sp, #728]
	str	wzr, [sp, #724]
	str	w10, [sp, #720]
	add	x8, sp, #588
	str	x8, [sp, #712]
	add	x8, sp, #596
	str	x8, [sp, #704]
	ldr	w8, [sp, #728]
	ldr	w9, [sp, #720]
	add	w8, w8, w9
	str	w8, [sp, #700]
	ldr	w8, [sp, #700]
	ldr	x9, [sp, #704]
	str	w8, [x9]
	ldr	w8, [sp, #732]
	ldr	w9, [sp, #724]
	add	w8, w8, w9
	ldr	w9, [sp, #700]
	ldr	w10, [sp, #728]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #712]
	str	w8, [x9]
	ldr	w8, [sp, #604]
	ldr	w9, [sp, #600]
	ldr	w10, [sp, #588]
	str	w8, [sp, #696]
	str	w9, [sp, #692]
	str	wzr, [sp, #688]
	str	w10, [sp, #684]
	add	x8, sp, #604
	str	x8, [sp, #672]
	add	x8, sp, #600
	str	x8, [sp, #664]
	ldr	w8, [sp, #692]
	ldr	w9, [sp, #684]
	add	w8, w8, w9
	str	w8, [sp, #660]
	ldr	w8, [sp, #660]
	ldr	x9, [sp, #664]
	str	w8, [x9]
	ldr	w8, [sp, #696]
	ldr	w9, [sp, #688]
	add	w8, w8, w9
	ldr	w9, [sp, #660]
	ldr	w10, [sp, #692]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #672]
	str	w8, [x9]
	ldr	w8, [sp, #592]
	ldr	x9, [sp, #608]
	str	w8, [x9]
	ldr	w8, [sp, #596]
	ldr	x9, [sp, #616]
	str	w8, [x9]
	ldr	w8, [sp, #600]
	ldr	x9, [sp, #624]
	str	w8, [x9]
	ldr	w8, [sp, #604]
	ldr	x9, [sp, #632]
	str	w8, [x9]
	ldr	w8, [sp, #164]
	ldr	w9, [sp, #160]
	ldr	w10, [sp, #180]
	ldr	w11, [sp, #176]
	str	w8, [sp, #580]
	str	w9, [sp, #576]
	str	w10, [sp, #572]
	str	w11, [sp, #568]
	add	x8, sp, #164
	str	x8, [sp, #560]
	add	x8, sp, #160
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
	ldr	w8, [sp, #152]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #156]
	orr	w8, w9, w8
	str	w8, [sp, #156]
	ldr	w8, [sp, #164]
	mov	w9, #2097152                    ; =0x200000
	cmp	w9, w8
	b.hi	LBB1_1174
; %bb.1158:
	ldr	w8, [sp, #164]
	ldr	w9, [sp, #160]
	ldr	w10, [sp, #156]
	str	w8, [sp, #544]
	str	w9, [sp, #540]
	str	w10, [sp, #536]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #532]
	add	x8, sp, #164
	str	x8, [sp, #520]
	add	x8, sp, #160
	str	x8, [sp, #512]
	add	x8, sp, #156
	str	x8, [sp, #504]
	ldr	w8, [sp, #532]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #488]
	ldr	w8, [sp, #532]
	cbnz	w8, LBB1_1160
; %bb.1159:
	ldr	w8, [sp, #536]
	str	w8, [sp, #492]
	ldr	w8, [sp, #540]
	str	w8, [sp, #496]
	ldr	w8, [sp, #544]
	str	w8, [sp, #500]
	b	LBB1_1173
LBB1_1160:
	ldr	w8, [sp, #532]
	cmp	w8, #32
	b.ge	LBB1_1162
; %bb.1161:
	ldr	w8, [sp, #540]
	ldr	w9, [sp, #488]
	lsl	w8, w8, w9
	str	w8, [sp, #492]
	ldr	w8, [sp, #544]
	ldr	w9, [sp, #488]
	lsl	w8, w8, w9
	ldr	w9, [sp, #540]
	ldr	w10, [sp, #532]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #496]
	ldr	w8, [sp, #544]
	ldr	w9, [sp, #532]
	lsr	w8, w8, w9
	str	w8, [sp, #500]
	b	LBB1_1172
LBB1_1162:
	ldr	w8, [sp, #532]
	cmp	w8, #32
	b.ne	LBB1_1164
; %bb.1163:
	ldr	w8, [sp, #540]
	str	w8, [sp, #492]
	ldr	w8, [sp, #544]
	str	w8, [sp, #496]
	b	LBB1_1171
LBB1_1164:
	ldr	w8, [sp, #540]
	ldr	w9, [sp, #536]
	orr	w8, w9, w8
	str	w8, [sp, #536]
	ldr	w8, [sp, #532]
	cmp	w8, #64
	b.ge	LBB1_1166
; %bb.1165:
	ldr	w8, [sp, #544]
	ldr	w9, [sp, #488]
	lsl	w8, w8, w9
	str	w8, [sp, #492]
	ldr	w8, [sp, #544]
	ldr	w9, [sp, #532]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	str	w8, [sp, #496]
	b	LBB1_1170
LBB1_1166:
	ldr	w8, [sp, #532]
	cmp	w8, #64
	b.ne	LBB1_1168
; %bb.1167:
	ldr	w8, [sp, #544]
	b	LBB1_1169
LBB1_1168:
	ldr	w8, [sp, #544]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
LBB1_1169:
	str	w8, [sp, #492]
	str	wzr, [sp, #496]
LBB1_1170:
	b	LBB1_1171
LBB1_1171:
	str	wzr, [sp, #500]
LBB1_1172:
	ldr	w8, [sp, #536]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #492]
	orr	w8, w9, w8
	str	w8, [sp, #492]
LBB1_1173:                              ; %shift64ExtraRightJamming.exit2
	ldr	w8, [sp, #492]
	ldr	x9, [sp, #504]
	str	w8, [x9]
	ldr	w8, [sp, #496]
	ldr	x9, [sp, #512]
	str	w8, [x9]
	ldr	w8, [sp, #500]
	ldr	x9, [sp, #520]
	str	w8, [x9]
	ldr	w8, [sp, #184]
	add	w8, w8, #1
	str	w8, [sp, #184]
LBB1_1174:
	ldr	w8, [sp, #196]
	ldr	w9, [sp, #184]
	ldr	w10, [sp, #164]
	ldr	w11, [sp, #160]
	ldr	w12, [sp, #156]
	str	w8, [sp, #264]
	str	w9, [sp, #260]
	str	w10, [sp, #256]
	str	w11, [sp, #252]
	str	w12, [sp, #248]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #244]
	ldr	w8, [sp, #244]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #240]
	ldr	w8, [sp, #248]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #236]
	ldr	w8, [sp, #240]
	cbnz	w8, LBB1_1186
; %bb.1175:
	ldr	w8, [sp, #244]
	cmp	w8, #1
	b.ne	LBB1_1177
; %bb.1176:
	str	wzr, [sp, #236]
	b	LBB1_1185
LBB1_1177:
	ldr	w8, [sp, #264]
	cbz	w8, LBB1_1181
; %bb.1178:
	ldr	w8, [sp, #244]
	cmp	w8, #2
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1180
; %bb.1179:
	ldr	w8, [sp, #248]
	cmp	w8, #0
	cset	w8, ne
LBB1_1180:
	and	w8, w8, #0x1
	str	w8, [sp, #236]
	b	LBB1_1184
LBB1_1181:
	ldr	w8, [sp, #244]
	cmp	w8, #3
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1183
; %bb.1182:
	ldr	w8, [sp, #248]
	cmp	w8, #0
	cset	w8, ne
LBB1_1183:
	and	w8, w8, #0x1
	str	w8, [sp, #236]
LBB1_1184:
	b	LBB1_1185
LBB1_1185:
	b	LBB1_1186
LBB1_1186:
	ldr	w8, [sp, #260]
	uxth	w8, w8
	mov	w9, #2045                       ; =0x7fd
	cmp	w9, w8
	b.gt	LBB1_1239
; %bb.1187:
	ldr	w8, [sp, #260]
	mov	w9, #2045                       ; =0x7fd
	cmp	w9, w8
	b.lt	LBB1_1193
; %bb.1188:
	ldr	w8, [sp, #260]
	cmp	w8, #2045
	b.ne	LBB1_1200
; %bb.1189:
	ldr	w8, [sp, #256]
	ldr	w9, [sp, #252]
	mov	w10, #2097151                   ; =0x1fffff
	str	w10, [sp, #484]
	mov	w10, #-1                        ; =0xffffffff
	str	w10, [sp, #480]
	str	w8, [sp, #476]
	str	w9, [sp, #472]
	ldr	w8, [sp, #484]
	ldr	w9, [sp, #476]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1191
; %bb.1190:
	ldr	w8, [sp, #480]
	ldr	w9, [sp, #472]
	cmp	w8, w9
	cset	w8, eq
LBB1_1191:                              ; %eq64.exit
	and	w8, w8, #0x1
	cbz	w8, LBB1_1200
; %bb.1192:
	ldr	w8, [sp, #236]
	cbz	w8, LBB1_1200
LBB1_1193:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #468]
	ldr	w8, [sp, #468]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #244]
	cmp	w8, #1
	b.eq	LBB1_1198
; %bb.1194:
	ldr	w8, [sp, #264]
	cbz	w8, LBB1_1196
; %bb.1195:
	ldr	w8, [sp, #244]
	cmp	w8, #3
	b.eq	LBB1_1198
LBB1_1196:
	ldr	w8, [sp, #264]
	cbnz	w8, LBB1_1199
; %bb.1197:
	ldr	w8, [sp, #244]
	cmp	w8, #2
	b.ne	LBB1_1199
LBB1_1198:
	ldr	w8, [sp, #264]
	str	w8, [sp, #456]
	mov	w8, #2046                       ; =0x7fe
	str	w8, [sp, #452]
	mov	w8, #1048575                    ; =0xfffff
	str	w8, [sp, #448]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #444]
	ldr	w8, [sp, #444]
	str	w8, [sp, #464]
	ldr	w8, [sp, #456]
	ldr	w9, [sp, #452]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #448]
	add	w8, w8, w9
	str	w8, [sp, #460]
	ldr	x8, [x19, #192]
	str	x8, [x19]
	b	LBB1_1247
LBB1_1199:
	ldr	w8, [sp, #264]
	str	w8, [sp, #432]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #428]
	str	wzr, [sp, #424]
	str	wzr, [sp, #420]
	ldr	w8, [sp, #420]
	str	w8, [sp, #440]
	ldr	w8, [sp, #432]
	ldr	w9, [sp, #428]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #424]
	add	w8, w8, w9
	str	w8, [sp, #436]
	ldr	x8, [x19, #168]
	str	x8, [x19]
	b	LBB1_1247
LBB1_1200:
	ldr	w8, [sp, #260]
	tbz	w8, #31, LBB1_1238
; %bb.1201:
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB1_1209
; %bb.1202:
	ldr	w9, [sp, #260]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB1_1209
; %bb.1203:
	ldr	w9, [sp, #236]
	mov	w8, #1                          ; =0x1
	cbz	w9, LBB1_1209
; %bb.1204:
	ldr	w8, [sp, #256]
	ldr	w9, [sp, #252]
	str	w8, [sp, #416]
	str	w9, [sp, #412]
	mov	w8, #2097151                    ; =0x1fffff
	str	w8, [sp, #408]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [sp, #404]
	ldr	w9, [sp, #416]
	ldr	w10, [sp, #408]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.lo	LBB1_1208
; %bb.1205:
	ldr	w8, [sp, #416]
	ldr	w9, [sp, #408]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1207
; %bb.1206:
	ldr	w8, [sp, #412]
	ldr	w9, [sp, #404]
	cmp	w8, w9
	cset	w8, lo
LBB1_1207:
LBB1_1208:                              ; %lt64.exit
	and	w8, w8, #0x1
	cmp	w8, #0
	cset	w8, ne
LBB1_1209:
	and	w8, w8, #0x1
	str	w8, [sp, #232]
	ldr	w8, [sp, #256]
	ldr	w9, [sp, #252]
	ldr	w10, [sp, #248]
	ldr	w11, [sp, #260]
	neg	w11, w11
	str	w8, [sp, #400]
	str	w9, [sp, #396]
	str	w10, [sp, #392]
	str	w11, [sp, #388]
	add	x8, sp, #256
	str	x8, [sp, #376]
	add	x8, sp, #252
	str	x8, [sp, #368]
	add	x8, sp, #248
	str	x8, [sp, #360]
	ldr	w8, [sp, #388]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #344]
	ldr	w8, [sp, #388]
	cbnz	w8, LBB1_1211
; %bb.1210:
	ldr	w8, [sp, #392]
	str	w8, [sp, #348]
	ldr	w8, [sp, #396]
	str	w8, [sp, #352]
	ldr	w8, [sp, #400]
	str	w8, [sp, #356]
	b	LBB1_1224
LBB1_1211:
	ldr	w8, [sp, #388]
	cmp	w8, #32
	b.ge	LBB1_1213
; %bb.1212:
	ldr	w8, [sp, #396]
	ldr	w9, [sp, #344]
	lsl	w8, w8, w9
	str	w8, [sp, #348]
	ldr	w8, [sp, #400]
	ldr	w9, [sp, #344]
	lsl	w8, w8, w9
	ldr	w9, [sp, #396]
	ldr	w10, [sp, #388]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #352]
	ldr	w8, [sp, #400]
	ldr	w9, [sp, #388]
	lsr	w8, w8, w9
	str	w8, [sp, #356]
	b	LBB1_1223
LBB1_1213:
	ldr	w8, [sp, #388]
	cmp	w8, #32
	b.ne	LBB1_1215
; %bb.1214:
	ldr	w8, [sp, #396]
	str	w8, [sp, #348]
	ldr	w8, [sp, #400]
	str	w8, [sp, #352]
	b	LBB1_1222
LBB1_1215:
	ldr	w8, [sp, #396]
	ldr	w9, [sp, #392]
	orr	w8, w9, w8
	str	w8, [sp, #392]
	ldr	w8, [sp, #388]
	cmp	w8, #64
	b.ge	LBB1_1217
; %bb.1216:
	ldr	w8, [sp, #400]
	ldr	w9, [sp, #344]
	lsl	w8, w8, w9
	str	w8, [sp, #348]
	ldr	w8, [sp, #400]
	ldr	w9, [sp, #388]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	str	w8, [sp, #352]
	b	LBB1_1221
LBB1_1217:
	ldr	w8, [sp, #388]
	cmp	w8, #64
	b.ne	LBB1_1219
; %bb.1218:
	ldr	w8, [sp, #400]
	b	LBB1_1220
LBB1_1219:
	ldr	w8, [sp, #400]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
LBB1_1220:
	str	w8, [sp, #348]
	str	wzr, [sp, #352]
LBB1_1221:
	b	LBB1_1222
LBB1_1222:
	str	wzr, [sp, #356]
LBB1_1223:
	ldr	w8, [sp, #392]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	ldr	w9, [sp, #348]
	orr	w8, w9, w8
	str	w8, [sp, #348]
LBB1_1224:                              ; %shift64ExtraRightJamming.exit
	ldr	w8, [sp, #348]
	ldr	x9, [sp, #360]
	str	w8, [x9]
	ldr	w8, [sp, #352]
	ldr	x9, [sp, #368]
	str	w8, [x9]
	ldr	w8, [sp, #356]
	ldr	x9, [sp, #376]
	str	w8, [x9]
	str	wzr, [sp, #260]
	ldr	w8, [sp, #232]
	cbz	w8, LBB1_1227
; %bb.1225:
	ldr	w8, [sp, #248]
	cbz	w8, LBB1_1227
; %bb.1226:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #340]
	ldr	w8, [sp, #340]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_1227:
	ldr	w8, [sp, #240]
	cbz	w8, LBB1_1229
; %bb.1228:
	ldr	w8, [sp, #248]
	cmp	w8, #0
	cset	w8, lt
	and	w8, w8, #0x1
	str	w8, [sp, #236]
	b	LBB1_1237
LBB1_1229:
	ldr	w8, [sp, #264]
	cbz	w8, LBB1_1233
; %bb.1230:
	ldr	w8, [sp, #244]
	cmp	w8, #2
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1232
; %bb.1231:
	ldr	w8, [sp, #248]
	cmp	w8, #0
	cset	w8, ne
LBB1_1232:
	and	w8, w8, #0x1
	str	w8, [sp, #236]
	b	LBB1_1236
LBB1_1233:
	ldr	w8, [sp, #244]
	cmp	w8, #3
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1235
; %bb.1234:
	ldr	w8, [sp, #248]
	cmp	w8, #0
	cset	w8, ne
LBB1_1235:
	and	w8, w8, #0x1
	str	w8, [sp, #236]
LBB1_1236:
	b	LBB1_1237
LBB1_1237:
	b	LBB1_1238
LBB1_1238:
	b	LBB1_1239
LBB1_1239:
	ldr	w8, [sp, #248]
	cbz	w8, LBB1_1241
; %bb.1240:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_1241:
	ldr	w8, [sp, #236]
	cbz	w8, LBB1_1243
; %bb.1242:
	ldr	w8, [sp, #256]
	ldr	w9, [sp, #252]
	str	w8, [sp, #336]
	str	w9, [sp, #332]
	str	wzr, [sp, #328]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #324]
	add	x8, sp, #256
	str	x8, [sp, #312]
	add	x8, sp, #252
	str	x8, [sp, #304]
	ldr	w8, [sp, #332]
	ldr	w9, [sp, #324]
	add	w8, w8, w9
	str	w8, [sp, #300]
	ldr	w8, [sp, #300]
	ldr	x9, [sp, #304]
	str	w8, [x9]
	ldr	w8, [sp, #336]
	ldr	w9, [sp, #328]
	add	w8, w8, w9
	ldr	w9, [sp, #300]
	ldr	w10, [sp, #332]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	add	w8, w8, w9
	ldr	x9, [sp, #312]
	str	w8, [x9]
	ldr	w8, [sp, #248]
	ldr	w9, [sp, #248]
	add	w8, w8, w9
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #240]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #252]
	and	w8, w9, w8
	str	w8, [sp, #252]
	b	LBB1_1246
LBB1_1243:
	ldr	w8, [sp, #256]
	ldr	w9, [sp, #252]
	orr	w8, w8, w9
	cbnz	w8, LBB1_1245
; %bb.1244:
	str	wzr, [sp, #260]
LBB1_1245:
	b	LBB1_1246
LBB1_1246:
	ldr	w8, [sp, #264]
	ldr	w9, [sp, #260]
	ldr	w10, [sp, #256]
	ldr	w11, [sp, #252]
	str	w8, [sp, #288]
	str	w9, [sp, #284]
	str	w10, [sp, #280]
	str	w11, [sp, #276]
	ldr	w8, [sp, #276]
	str	w8, [sp, #296]
	ldr	w8, [sp, #288]
	ldr	w9, [sp, #284]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #280]
	add	w8, w8, w9
	str	w8, [sp, #292]
	ldr	x8, [x19, #24]
	str	x8, [x19]
LBB1_1247:                              ; %roundAndPackFloat64.exit
	ldr	x8, [x19]
	str	x8, [sp, #224]
LBB1_1248:                              ; %float64_mul.exit
	ldr	x8, [sp, #224]
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	d0, x8
	str	d0, [sp, #24]
	ldr	d0, [sp, #32]
	ldr	d1, [sp, #24]
	fmov	x8, d0
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	x9, d1
	lsr	x10, x9, #32
	orr	x9, x10, x9, lsl #32
	str	x8, [sp, #64]
	str	x9, [sp, #56]
	ldr	x8, [sp, #64]
	str	x8, [sp, #136]
	ldr	w8, [sp, #136]
	lsr	w8, w8, #20
	and	w8, w8, #0x7ff
	cmp	w8, #2047
	b.ne	LBB1_1250
; %bb.1249:
	ldr	x8, [sp, #64]
	str	x8, [sp, #128]
	ldr	w8, [sp, #128]
	and	w8, w8, #0xfffff
	ldr	x9, [sp, #64]
	str	x9, [sp, #120]
	ldr	w9, [sp, #124]
	orr	w8, w8, w9
	cbnz	w8, LBB1_1252
LBB1_1250:
	ldr	x8, [sp, #56]
	str	x8, [sp, #112]
	ldr	w8, [sp, #112]
	lsr	w8, w8, #20
	and	w8, w8, #0x7ff
	cmp	w8, #2047
	b.ne	LBB1_1264
; %bb.1251:
	ldr	x8, [sp, #56]
	str	x8, [sp, #104]
	ldr	w8, [sp, #104]
	and	w8, w8, #0xfffff
	ldr	x9, [sp, #56]
	str	x9, [sp, #96]
	ldr	w9, [sp, #100]
	orr	w8, w8, w9
	cbz	w8, LBB1_1264
LBB1_1252:
	ldr	x8, [sp, #64]
	str	x8, [sp, #88]
	ldr	w8, [sp, #88]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1256
; %bb.1253:
	ldr	w9, [sp, #92]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_1255
; %bb.1254:
	ldr	w8, [sp, #88]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_1255:
LBB1_1256:                              ; %float64_is_signaling_nan.exit1
	and	w8, w8, #0x1
	cbnz	w8, LBB1_1262
; %bb.1257:
	ldr	x8, [sp, #56]
	str	x8, [sp, #80]
	ldr	w8, [sp, #80]
	lsr	w8, w8, #19
	and	w8, w8, #0xfff
	cmp	w8, #4094
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1261
; %bb.1258:
	ldr	w9, [sp, #84]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB1_1260
; %bb.1259:
	ldr	w8, [sp, #80]
	and	w8, w8, #0x7ffff
	cmp	w8, #0
	cset	w8, ne
LBB1_1260:
LBB1_1261:                              ; %float64_is_signaling_nan.exit
	and	w8, w8, #0x1
	cbz	w8, LBB1_1263
LBB1_1262:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #76]
	ldr	w8, [sp, #76]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_1263:
	str	wzr, [sp, #72]
	b	LBB1_1271
LBB1_1264:
	ldr	w8, [sp, #68]
	ldr	w9, [sp, #60]
	cmp	w8, w9
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_1270
; %bb.1265:
	ldr	w9, [sp, #64]
	ldr	w10, [sp, #56]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.eq	LBB1_1269
; %bb.1266:
	ldr	w9, [sp, #68]
	mov	w8, #0                          ; =0x0
	cbnz	w9, LBB1_1268
; %bb.1267:
	ldr	w8, [sp, #64]
	ldr	w9, [sp, #56]
	orr	w8, w8, w9
	lsl	w8, w8, #1
	cmp	w8, #0
	cset	w8, eq
LBB1_1268:
LBB1_1269:
LBB1_1270:
	and	w8, w8, #0x1
	str	w8, [sp, #72]
LBB1_1271:                              ; %float64_eq.exit
	ldr	w8, [sp, #72]
	cmp	w8, #0
	cset	w8, ne
	eor	w8, w8, #0x1
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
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
	tbz	w8, #0, LBB1_1273
Ltmp1:                                  ; Block address taken
; %bb.1272:
	ldr	d0, [sp, #32]
	ldr	d1, [sp, #24]
	str	d1, [sp, #8]
	str	d0, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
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
	b	LBB1_1274
Ltmp2:                                  ; Block address taken
LBB1_1273:
	ldr	d0, [sp, #32]
	ldr	d1, [sp, #24]
	str	d1, [sp, #8]
	str	d0, [sp]
	adrp	x0, l_.str.2@PAGE
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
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
Ltmp3:                                  ; Block address taken
LBB1_1274:
	mov	w0, #0                          ; =0x0
	add	sp, sp, #1, lsl #12             ; =4096
	add	sp, sp, #3808
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"%f != %f\n"

l_.str.1:                               ; @.str.1
	.asciz	"float spill failed.\n"

l_.str.2:                               ; @.str.2
	.asciz	"%f == %f\n"

l_.str.3:                               ; @.str.3
	.asciz	"float spill passed.\n"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @arm_lite_block_table_stub
l_arm_lite_block_table_stub:
	.quad	_stub

	.p2align	4, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main
	.quad	Ltmp1
	.quad	Ltmp2
	.quad	Ltmp3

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
