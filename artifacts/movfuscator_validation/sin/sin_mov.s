	.section	__TEXT,__literal4,4byte_literals
	.p2align	2, 0x0                          ; -- Begin function main
lCPI0_0:
	.long	0xc0490fdb                      ; float -3.14159274
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	stp	d9, d8, [sp, #-48]!             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	sub	sp, sp, #1568
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	add	x19, sp, #844
	adrp	x8, ___stack_chk_guard@GOTPAGE
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	str	wzr, [sp, #28]
	adrp	x8, lCPI0_0@PAGE
	ldr	s0, [x8, lCPI0_0@PAGEOFF]
	str	s0, [sp, #24]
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
	ldr	s0, [sp, #24]
	fmov	w8, s0
	stur	w8, [x29, #-204]
	mov	w8, #46002                      ; =0xb3b2
	movk	w8, #16457, lsl #16
	stur	w8, [x29, #-208]
	ldur	w8, [x29, #-204]
	stur	w8, [x29, #-172]
	ldur	w8, [x29, #-172]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	cmp	w8, #255
	b.ne	LBB0_3
; %bb.2:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-204]
	stur	w8, [x29, #-176]
	ldur	w8, [x29, #-176]
	and	w8, w8, #0x7fffff
	cbnz	w8, LBB0_5
LBB0_3:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-208]
	stur	w8, [x29, #-180]
	ldur	w8, [x29, #-180]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	cmp	w8, #255
	b.ne	LBB0_6
; %bb.4:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-208]
	stur	w8, [x29, #-184]
	ldur	w8, [x29, #-184]
	and	w8, w8, #0x7fffff
	cbz	w8, LBB0_6
LBB0_5:                                 ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	stur	w8, [x29, #-188]
	ldur	w8, [x29, #-188]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	stur	wzr, [x29, #-200]
	b	LBB0_13
LBB0_6:                                 ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-204]
	stur	w8, [x29, #-192]
	ldur	w8, [x29, #-192]
	lsr	w8, w8, #31
	stur	w8, [x29, #-212]
	ldur	w8, [x29, #-208]
	stur	w8, [x29, #-196]
	ldur	w8, [x29, #-196]
	lsr	w8, w8, #31
	stur	w8, [x29, #-216]
	ldur	w8, [x29, #-212]
	ldur	w9, [x29, #-216]
	cmp	w8, w9
	b.eq	LBB0_10
; %bb.7:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w9, [x29, #-212]
	mov	w8, #1                          ; =0x1
	cbnz	w9, LBB0_9
; %bb.8:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-204]
	ldur	w9, [x29, #-208]
	orr	w8, w8, w9
	lsl	w8, w8, #1
	cmp	w8, #0
	cset	w8, eq
LBB0_9:                                 ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	stur	w8, [x29, #-200]
	b	LBB0_13
LBB0_10:                                ;   in Loop: Header=BB0_1 Depth=1
	ldur	w9, [x29, #-204]
	ldur	w10, [x29, #-208]
	mov	w8, #1                          ; =0x1
	cmp	w9, w10
	b.eq	LBB0_12
; %bb.11:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-212]
	ldur	w9, [x29, #-204]
	ldur	w10, [x29, #-208]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	eor	w8, w8, w9
	cmp	w8, #0
	cset	w8, ne
LBB0_12:                                ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	stur	w8, [x29, #-200]
LBB0_13:                                ; %float32_le.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-200]
	cmp	w8, #0
	cset	w8, ne
	and	w12, w8, #0x1
	adrp	x13, l_arm_lite_block_table_main@PAGE
	add	x13, x13, l_arm_lite_block_table_main@PAGEOFF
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
	tbz	w8, #0, LBB0_408
Ltmp1:                                  ; Block address taken
; %bb.14:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	s0, [sp, #24]
	fmov	w8, s0
	str	w8, [sp, #1128]
	ldr	w8, [sp, #1128]
	stur	w8, [x29, #-220]
	ldur	w8, [x29, #-220]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #1116]
	ldr	w8, [sp, #1128]
	stur	w8, [x29, #-224]
	ldur	w8, [x29, #-224]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #1120]
	ldr	w8, [sp, #1128]
	stur	w8, [x29, #-228]
	ldur	w8, [x29, #-228]
	lsr	w8, w8, #31
	str	w8, [sp, #1124]
	ldr	w8, [sp, #1120]
	cmp	w8, #255
	b.ne	LBB0_31
; %bb.15:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1116]
	cbz	w8, LBB0_30
; %bb.16:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1128]
	stur	w8, [x29, #-252]
	ldur	w8, [x29, #-252]
	stur	w8, [x29, #-232]
	ldur	w8, [x29, #-232]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_18
; %bb.17:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-232]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_18:                                ; %float32_is_signaling_nan.exit31
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	cbz	w8, LBB0_20
; %bb.19:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	stur	w8, [x29, #-236]
	ldur	w8, [x29, #-236]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_20:                                ; %float32ToCommonNaN.exit30
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-252]
	lsr	w8, w8, #31
	stur	w8, [x29, #-248]
	stur	wzr, [x29, #-240]
	ldur	w8, [x29, #-252]
	lsl	w8, w8, #9
	stur	w8, [x29, #-244]
	ldur	x8, [x29, #-248]
	ldur	w9, [x29, #-240]
	stur	w9, [x29, #-48]
	stur	x8, [x29, #-56]
	ldur	x8, [x29, #-56]
	ldur	x9, [x29, #-48]
	stur	x9, [x29, #-80]
	stur	x8, [x29, #-88]
	ldur	x8, [x29, #-88]
	ldur	w9, [x29, #-80]
	str	w9, [sp, #1104]
	str	x8, [sp, #1096]
	ldr	x8, [sp, #1096]
	ldr	w9, [sp, #1104]
	stur	w9, [x29, #-96]
	stur	x8, [x29, #-104]
	ldur	x8, [x29, #-104]
	ldur	x9, [x29, #-96]
	stur	x9, [x29, #-64]
	stur	x8, [x29, #-72]
	ldur	w8, [x29, #-72]
	str	w8, [sp, #1288]
	ldur	w8, [x29, #-68]
	str	w8, [sp, #1292]
	ldur	w8, [x29, #-64]
	str	w8, [sp, #1296]
	ldr	w8, [sp, #1292]
	ldr	w9, [sp, #1296]
	add	x10, sp, #1300
	add	x10, x10, #4
	stur	w8, [x29, #-256]
	str	w9, [sp, #1340]
	mov	w8, #12                         ; =0xc
	str	w8, [sp, #1336]
	add	x8, sp, #1300
	str	x8, [sp, #1328]
	str	x10, [sp, #1320]
	ldr	w8, [sp, #1336]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #1308]
	ldr	w8, [sp, #1336]
	cbnz	w8, LBB0_22
; %bb.21:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1340]
	str	w8, [sp, #1312]
	ldur	w8, [x29, #-256]
	str	w8, [sp, #1316]
	b	LBB0_29
LBB0_22:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1336]
	cmp	w8, #32
	b.ge	LBB0_24
; %bb.23:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-256]
	ldr	w9, [sp, #1308]
	lsl	w8, w8, w9
	ldr	w9, [sp, #1340]
	ldr	w10, [sp, #1336]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #1312]
	ldur	w8, [x29, #-256]
	ldr	w9, [sp, #1336]
	lsr	w8, w8, w9
	str	w8, [sp, #1316]
	b	LBB0_28
LBB0_24:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1336]
	cmp	w8, #64
	b.ge	LBB0_26
; %bb.25:                               ;   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-256]
	ldr	w9, [sp, #1336]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	b	LBB0_27
LBB0_26:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #0                          ; =0x0
	b	LBB0_27
LBB0_27:                                ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #1312]
	str	wzr, [sp, #1316]
LBB0_28:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_29
LBB0_29:                                ; %shift64Right.exit29
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1312]
	ldr	x9, [sp, #1320]
	str	w8, [x9]
	ldr	w8, [sp, #1316]
	ldr	x9, [sp, #1328]
	str	w8, [x9]
	ldr	w8, [sp, #1288]
	mov	w9, #2146959360                 ; =0x7ff80000
	orr	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1300]
	orr	w8, w9, w8
	str	w8, [sp, #1300]
	ldr	x8, [x19, #456]
	str	x8, [x19, #288]
	b	LBB0_49
LBB0_30:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1124]
	str	w8, [sp, #1276]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #1272]
	str	wzr, [sp, #1268]
	str	wzr, [sp, #1264]
	ldr	w8, [sp, #1264]
	str	w8, [sp, #1284]
	ldr	w8, [sp, #1276]
	ldr	w9, [sp, #1272]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1268]
	add	w8, w8, w9
	str	w8, [sp, #1280]
	ldr	x8, [sp, #1280]
	str	x8, [x19, #288]
	b	LBB0_49
LBB0_31:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1120]
	cbnz	w8, LBB0_39
; %bb.32:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1116]
	cbnz	w8, LBB0_34
; %bb.33:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1124]
	str	w8, [sp, #1252]
	str	wzr, [sp, #1248]
	str	wzr, [sp, #1244]
	str	wzr, [sp, #1240]
	ldr	w8, [sp, #1240]
	str	w8, [sp, #1260]
	ldr	w8, [sp, #1252]
	ldr	w9, [sp, #1248]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1244]
	add	w8, w8, w9
	str	w8, [sp, #1256]
	ldr	x8, [sp, #1256]
	str	x8, [x19, #288]
	b	LBB0_49
LBB0_34:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1116]
	str	w8, [sp, #1228]
	add	x8, sp, #1120
	str	x8, [sp, #1216]
	add	x8, sp, #1116
	str	x8, [sp, #1208]
	ldr	w8, [sp, #1228]
	str	w8, [sp, #1236]
	str	wzr, [sp, #1232]
	ldr	w8, [sp, #1236]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_36
; %bb.35:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1232]
	add	w8, w8, #16
	str	w8, [sp, #1232]
	ldr	w8, [sp, #1236]
	lsl	w8, w8, #16
	str	w8, [sp, #1236]
LBB0_36:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1236]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_38
; %bb.37:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1232]
	add	w8, w8, #8
	str	w8, [sp, #1232]
	ldr	w8, [sp, #1236]
	lsl	w8, w8, #8
	str	w8, [sp, #1236]
LBB0_38:                                ; %countLeadingZeros32.exit28
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1236]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #1232]
	add	w8, w9, w8
	str	w8, [sp, #1232]
	ldr	w8, [sp, #1232]
	sub	w8, w8, #8
	str	w8, [sp, #1204]
	ldr	w8, [sp, #1228]
	ldr	w9, [sp, #1204]
	lsl	w8, w8, w9
	ldr	x9, [sp, #1208]
	str	w8, [x9]
	ldr	w8, [sp, #1204]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #1216]
	str	w8, [x9]
	ldr	w8, [sp, #1120]
	sub	w8, w8, #1
	str	w8, [sp, #1120]
LBB0_39:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1116]
	str	w8, [sp, #1200]
	str	wzr, [sp, #1196]
	mov	w8, #3                          ; =0x3
	str	w8, [sp, #1192]
	add	x8, sp, #1112
	str	x8, [sp, #1184]
	add	x8, sp, #1108
	str	x8, [sp, #1176]
	ldr	w8, [sp, #1192]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #1164]
	ldr	w8, [sp, #1192]
	cbnz	w8, LBB0_41
; %bb.40:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1196]
	str	w8, [sp, #1168]
	ldr	w8, [sp, #1200]
	str	w8, [sp, #1172]
	b	LBB0_48
LBB0_41:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1192]
	cmp	w8, #32
	b.ge	LBB0_43
; %bb.42:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1200]
	ldr	w9, [sp, #1164]
	lsl	w8, w8, w9
	ldr	w9, [sp, #1196]
	ldr	w10, [sp, #1192]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #1168]
	ldr	w8, [sp, #1200]
	ldr	w9, [sp, #1192]
	lsr	w8, w8, w9
	str	w8, [sp, #1172]
	b	LBB0_47
LBB0_43:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1192]
	cmp	w8, #64
	b.ge	LBB0_45
; %bb.44:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1200]
	ldr	w9, [sp, #1192]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	b	LBB0_46
LBB0_45:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #0                          ; =0x0
	b	LBB0_46
LBB0_46:                                ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #1168]
	str	wzr, [sp, #1172]
LBB0_47:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_48
LBB0_48:                                ; %shift64Right.exit27
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1168]
	ldr	x9, [sp, #1176]
	str	w8, [x9]
	ldr	w8, [sp, #1172]
	ldr	x9, [sp, #1184]
	str	w8, [x9]
	ldr	w8, [sp, #1124]
	ldr	w9, [sp, #1120]
	add	w9, w9, #896
	ldr	w10, [sp, #1112]
	ldr	w11, [sp, #1108]
	str	w8, [sp, #1152]
	str	w9, [sp, #1148]
	str	w10, [sp, #1144]
	str	w11, [sp, #1140]
	ldr	w8, [sp, #1140]
	str	w8, [sp, #1160]
	ldr	w8, [sp, #1152]
	ldr	w9, [sp, #1148]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1144]
	add	w8, w8, w9
	str	w8, [sp, #1156]
	ldr	x8, [x19, #312]
	str	x8, [x19, #288]
LBB0_49:                                ; %float32_to_float64.exit26
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	x8, [x19, #288]
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	d8, x8
	ldr	s0, [sp, #24]
	bl	_sin
	fmov	w8, s0
	str	w8, [sp, #840]
	ldr	w8, [sp, #840]
	str	w8, [sp, #1092]
	ldr	w8, [sp, #1092]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #828]
	ldr	w8, [sp, #840]
	str	w8, [sp, #1088]
	ldr	w8, [sp, #1088]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #832]
	ldr	w8, [sp, #840]
	str	w8, [sp, #1084]
	ldr	w8, [sp, #1084]
	lsr	w8, w8, #31
	str	w8, [sp, #836]
	ldr	w8, [sp, #832]
	cmp	w8, #255
	b.ne	LBB0_66
; %bb.50:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #828]
	cbz	w8, LBB0_65
; %bb.51:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #840]
	str	w8, [sp, #1060]
	ldr	w8, [sp, #1060]
	str	w8, [sp, #1080]
	ldr	w8, [sp, #1080]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_53
; %bb.52:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1080]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_53:                                ; %float32_is_signaling_nan.exit25
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	cbz	w8, LBB0_55
; %bb.54:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #1076]
	ldr	w8, [sp, #1076]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_55:                                ; %float32ToCommonNaN.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1060]
	lsr	w8, w8, #31
	str	w8, [sp, #1064]
	str	wzr, [sp, #1072]
	ldr	w8, [sp, #1060]
	lsl	w8, w8, #9
	str	w8, [sp, #1068]
	ldr	x8, [sp, #1064]
	ldr	w9, [sp, #1072]
	stur	w9, [x29, #-112]
	stur	x8, [x29, #-120]
	ldur	x8, [x29, #-120]
	ldur	x9, [x29, #-112]
	stur	x9, [x29, #-144]
	stur	x8, [x29, #-152]
	ldur	x8, [x29, #-152]
	ldur	w9, [x29, #-144]
	str	w9, [sp, #816]
	str	x8, [sp, #808]
	ldr	x8, [sp, #808]
	ldr	w9, [sp, #816]
	stur	w9, [x29, #-160]
	stur	x8, [x29, #-168]
	ldur	x8, [x29, #-168]
	ldur	x9, [x29, #-160]
	stur	x9, [x29, #-128]
	stur	x8, [x29, #-136]
	ldur	w8, [x29, #-136]
	str	w8, [sp, #1000]
	ldur	w8, [x29, #-132]
	str	w8, [sp, #1004]
	ldur	w8, [x29, #-128]
	str	w8, [sp, #1008]
	ldr	w8, [sp, #1004]
	ldr	w9, [sp, #1008]
	add	x10, sp, #1012
	add	x10, x10, #4
	str	w8, [sp, #1056]
	str	w9, [sp, #1052]
	mov	w8, #12                         ; =0xc
	str	w8, [sp, #1048]
	add	x8, sp, #1012
	str	x8, [sp, #1040]
	str	x10, [sp, #1032]
	ldr	w8, [sp, #1048]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #1020]
	ldr	w8, [sp, #1048]
	cbnz	w8, LBB0_57
; %bb.56:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1052]
	str	w8, [sp, #1024]
	ldr	w8, [sp, #1056]
	str	w8, [sp, #1028]
	b	LBB0_64
LBB0_57:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1048]
	cmp	w8, #32
	b.ge	LBB0_59
; %bb.58:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1056]
	ldr	w9, [sp, #1020]
	lsl	w8, w8, w9
	ldr	w9, [sp, #1052]
	ldr	w10, [sp, #1048]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #1024]
	ldr	w8, [sp, #1056]
	ldr	w9, [sp, #1048]
	lsr	w8, w8, w9
	str	w8, [sp, #1028]
	b	LBB0_63
LBB0_59:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1048]
	cmp	w8, #64
	b.ge	LBB0_61
; %bb.60:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1056]
	ldr	w9, [sp, #1048]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	b	LBB0_62
LBB0_61:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #0                          ; =0x0
	b	LBB0_62
LBB0_62:                                ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #1024]
	str	wzr, [sp, #1028]
LBB0_63:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_64
LBB0_64:                                ; %shift64Right.exit24
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #1024]
	ldr	x9, [sp, #1032]
	str	w8, [x9]
	ldr	w8, [sp, #1028]
	ldr	x9, [sp, #1040]
	str	w8, [x9]
	ldr	w8, [sp, #1000]
	mov	w9, #2146959360                 ; =0x7ff80000
	orr	w8, w9, w8, lsl #31
	ldr	w9, [sp, #1012]
	orr	w8, w9, w8
	str	w8, [sp, #1012]
	ldr	x8, [x19, #168]
	str	x8, [x19]
	b	LBB0_84
LBB0_65:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #836]
	str	w8, [sp, #988]
	mov	w8, #2047                       ; =0x7ff
	str	w8, [sp, #984]
	str	wzr, [sp, #980]
	str	wzr, [sp, #976]
	ldr	w8, [sp, #976]
	str	w8, [sp, #996]
	ldr	w8, [sp, #988]
	ldr	w9, [sp, #984]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #980]
	add	w8, w8, w9
	str	w8, [sp, #992]
	ldr	x8, [sp, #992]
	str	x8, [x19]
	b	LBB0_84
LBB0_66:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #832]
	cbnz	w8, LBB0_74
; %bb.67:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #828]
	cbnz	w8, LBB0_69
; %bb.68:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #836]
	str	w8, [sp, #964]
	str	wzr, [sp, #960]
	str	wzr, [sp, #956]
	str	wzr, [sp, #952]
	ldr	w8, [sp, #952]
	str	w8, [sp, #972]
	ldr	w8, [sp, #964]
	ldr	w9, [sp, #960]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #956]
	add	w8, w8, w9
	str	w8, [sp, #968]
	ldr	x8, [sp, #968]
	str	x8, [x19]
	b	LBB0_84
LBB0_69:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #828]
	str	w8, [sp, #940]
	add	x8, sp, #832
	str	x8, [sp, #928]
	add	x8, sp, #828
	str	x8, [sp, #920]
	ldr	w8, [sp, #940]
	str	w8, [sp, #948]
	str	wzr, [sp, #944]
	ldr	w8, [sp, #948]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_71
; %bb.70:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #944]
	add	w8, w8, #16
	str	w8, [sp, #944]
	ldr	w8, [sp, #948]
	lsl	w8, w8, #16
	str	w8, [sp, #948]
LBB0_71:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #948]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_73
; %bb.72:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #944]
	add	w8, w8, #8
	str	w8, [sp, #944]
	ldr	w8, [sp, #948]
	lsl	w8, w8, #8
	str	w8, [sp, #948]
LBB0_73:                                ; %countLeadingZeros32.exit23
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #948]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #944]
	add	w8, w9, w8
	str	w8, [sp, #944]
	ldr	w8, [sp, #944]
	sub	w8, w8, #8
	str	w8, [sp, #916]
	ldr	w8, [sp, #940]
	ldr	w9, [sp, #916]
	lsl	w8, w8, w9
	ldr	x9, [sp, #920]
	str	w8, [x9]
	ldr	w8, [sp, #916]
	mov	w9, #1                          ; =0x1
	sub	w8, w9, w8
	ldr	x9, [sp, #928]
	str	w8, [x9]
	ldr	w8, [sp, #832]
	sub	w8, w8, #1
	str	w8, [sp, #832]
LBB0_74:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #828]
	str	w8, [sp, #912]
	str	wzr, [sp, #908]
	mov	w8, #3                          ; =0x3
	str	w8, [sp, #904]
	add	x8, sp, #824
	str	x8, [sp, #896]
	add	x8, sp, #820
	str	x8, [sp, #888]
	ldr	w8, [sp, #904]
	neg	w8, w8
	and	w8, w8, #0x1f
	str	w8, [sp, #876]
	ldr	w8, [sp, #904]
	cbnz	w8, LBB0_76
; %bb.75:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #908]
	str	w8, [sp, #880]
	ldr	w8, [sp, #912]
	str	w8, [sp, #884]
	b	LBB0_83
LBB0_76:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #904]
	cmp	w8, #32
	b.ge	LBB0_78
; %bb.77:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #912]
	ldr	w9, [sp, #876]
	lsl	w8, w8, w9
	ldr	w9, [sp, #908]
	ldr	w10, [sp, #904]
	lsr	w9, w9, w10
	orr	w8, w8, w9
	str	w8, [sp, #880]
	ldr	w8, [sp, #912]
	ldr	w9, [sp, #904]
	lsr	w8, w8, w9
	str	w8, [sp, #884]
	b	LBB0_82
LBB0_78:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #904]
	cmp	w8, #64
	b.ge	LBB0_80
; %bb.79:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #912]
	ldr	w9, [sp, #904]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	b	LBB0_81
LBB0_80:                                ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #0                          ; =0x0
	b	LBB0_81
LBB0_81:                                ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #880]
	str	wzr, [sp, #884]
LBB0_82:                                ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_83
LBB0_83:                                ; %shift64Right.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #880]
	ldr	x9, [sp, #888]
	str	w8, [x9]
	ldr	w8, [sp, #884]
	ldr	x9, [sp, #896]
	str	w8, [x9]
	ldr	w8, [sp, #836]
	ldr	w9, [sp, #832]
	add	w9, w9, #896
	ldr	w10, [sp, #824]
	ldr	w11, [sp, #820]
	str	w8, [sp, #864]
	str	w9, [sp, #860]
	str	w10, [sp, #856]
	str	w11, [sp, #852]
	ldr	w8, [sp, #852]
	str	w8, [sp, #872]
	ldr	w8, [sp, #864]
	ldr	w9, [sp, #860]
	lsl	w9, w9, #20
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #856]
	add	w8, w8, w9
	str	w8, [sp, #868]
	ldr	x8, [x19, #24]
	str	x8, [x19]
LBB0_84:                                ; %float32_to_float64.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	x8, [x19]
	lsr	x9, x8, #32
	orr	x8, x9, x8, lsl #32
	fmov	d0, x8
	str	d0, [sp, #8]
	str	d8, [sp]
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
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
Ltmp2:                                  ; Block address taken
; %bb.85:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	s0, [sp, #24]
	fmov	w8, s0
	str	w8, [sp, #44]
	mov	w8, #4059                       ; =0xfdb
	movk	w8, #15945, lsl #16
	str	w8, [sp, #40]
	ldr	w8, [sp, #44]
	str	w8, [sp, #804]
	ldr	w8, [sp, #804]
	lsr	w8, w8, #31
	str	w8, [sp, #36]
	ldr	w8, [sp, #40]
	str	w8, [sp, #800]
	ldr	w8, [sp, #800]
	lsr	w8, w8, #31
	str	w8, [sp, #32]
	ldr	w8, [sp, #36]
	ldr	w9, [sp, #32]
	cmp	w8, w9
	b.ne	LBB0_243
; %bb.86:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #44]
	ldr	w9, [sp, #40]
	ldr	w10, [sp, #36]
	str	w8, [sp, #480]
	str	w9, [sp, #476]
	str	w10, [sp, #472]
	ldr	w8, [sp, #480]
	str	w8, [sp, #796]
	ldr	w8, [sp, #796]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #456]
	ldr	w8, [sp, #480]
	str	w8, [sp, #792]
	ldr	w8, [sp, #792]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #468]
	ldr	w8, [sp, #476]
	str	w8, [sp, #788]
	ldr	w8, [sp, #788]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #452]
	ldr	w8, [sp, #476]
	str	w8, [sp, #784]
	ldr	w8, [sp, #784]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #464]
	ldr	w8, [sp, #468]
	ldr	w9, [sp, #464]
	sub	w8, w8, w9
	str	w8, [sp, #444]
	ldr	w8, [sp, #456]
	lsl	w8, w8, #6
	str	w8, [sp, #456]
	ldr	w8, [sp, #452]
	lsl	w8, w8, #6
	str	w8, [sp, #452]
	ldr	w8, [sp, #444]
	cmp	wzr, w8
	b.ge	LBB0_127
; %bb.87:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #468]
	cmp	w8, #255
	b.ne	LBB0_117
; %bb.88:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #456]
	cbz	w8, LBB0_116
; %bb.89:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #480]
	ldr	w9, [sp, #476]
	str	w8, [sp, #756]
	str	w9, [sp, #752]
	ldr	w8, [sp, #756]
	str	w8, [sp, #780]
	ldr	w8, [sp, #780]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #748]
	ldr	w8, [sp, #756]
	str	w8, [sp, #776]
	ldr	w8, [sp, #776]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_91
; %bb.90:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #776]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_91:                                ; %float32_is_signaling_nan.exit22
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #744]
	ldr	w8, [sp, #752]
	str	w8, [sp, #772]
	ldr	w8, [sp, #772]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #740]
	ldr	w8, [sp, #752]
	str	w8, [sp, #768]
	ldr	w8, [sp, #768]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_93
; %bb.92:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #768]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_93:                                ; %float32_is_signaling_nan.exit21
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #736]
	ldr	w8, [sp, #756]
	orr	w8, w8, #0x400000
	str	w8, [sp, #756]
	ldr	w8, [sp, #752]
	orr	w8, w8, #0x400000
	str	w8, [sp, #752]
	ldr	w8, [sp, #744]
	ldr	w9, [sp, #736]
	orr	w8, w8, w9
	cbz	w8, LBB0_95
; %bb.94:                               ;   in Loop: Header=BB0_1 Depth=1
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
LBB0_95:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #744]
	cbz	w8, LBB0_102
; %bb.96:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #736]
	cbz	w8, LBB0_98
; %bb.97:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_106
LBB0_98:                                ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #740]
	cbz	w8, LBB0_100
; %bb.99:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #752]
	b	LBB0_101
LBB0_100:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #756]
LBB0_101:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #760]
	b	LBB0_115
LBB0_102:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #748]
	cbz	w8, LBB0_114
; %bb.103:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #736]
	ldr	w9, [sp, #740]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_105
; %bb.104:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #756]
	str	w8, [sp, #760]
	b	LBB0_115
LBB0_105:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_106
LBB0_106:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #756]
	lsl	w8, w8, #1
	ldr	w9, [sp, #752]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_108
; %bb.107:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #752]
	str	w8, [sp, #760]
	b	LBB0_115
LBB0_108:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #752]
	lsl	w8, w8, #1
	ldr	w9, [sp, #756]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_110
; %bb.109:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #756]
	str	w8, [sp, #760]
	b	LBB0_115
LBB0_110:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #756]
	ldr	w9, [sp, #752]
	cmp	w8, w9
	b.hs	LBB0_112
; %bb.111:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #756]
	b	LBB0_113
LBB0_112:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #752]
LBB0_113:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #760]
	b	LBB0_115
LBB0_114:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #752]
	str	w8, [sp, #760]
LBB0_115:                               ; %propagateFloat32NaN.exit20
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #760]
	str	w8, [sp, #484]
	b	LBB0_242
LBB0_116:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #480]
	str	w8, [sp, #484]
	b	LBB0_242
LBB0_117:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #464]
	cbnz	w8, LBB0_119
; %bb.118:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #444]
	sub	w8, w8, #1
	str	w8, [sp, #444]
	b	LBB0_120
LBB0_119:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #452]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #452]
LBB0_120:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #452]
	ldr	w9, [sp, #444]
	str	w8, [sp, #732]
	str	w9, [sp, #728]
	add	x8, sp, #452
	str	x8, [sp, #720]
	ldr	w8, [sp, #728]
	cbnz	w8, LBB0_122
; %bb.121:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #732]
	str	w8, [sp, #716]
	b	LBB0_126
LBB0_122:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #728]
	cmp	w8, #32
	b.ge	LBB0_124
; %bb.123:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #732]
	ldr	w9, [sp, #728]
	lsr	w8, w8, w9
	ldr	w9, [sp, #732]
	ldr	w10, [sp, #728]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #716]
	b	LBB0_125
LBB0_124:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #732]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #716]
LBB0_125:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_126
LBB0_126:                               ; %shift32RightJamming.exit19
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #716]
	ldr	x9, [sp, #720]
	str	w8, [x9]
	ldr	w8, [sp, #468]
	str	w8, [sp, #460]
	b	LBB0_201
LBB0_127:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #444]
	tbz	w8, #31, LBB0_168
; %bb.128:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #464]
	cmp	w8, #255
	b.ne	LBB0_158
; %bb.129:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #452]
	cbz	w8, LBB0_157
; %bb.130:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #480]
	ldr	w9, [sp, #476]
	str	w8, [sp, #688]
	str	w9, [sp, #684]
	ldr	w8, [sp, #688]
	str	w8, [sp, #712]
	ldr	w8, [sp, #712]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #680]
	ldr	w8, [sp, #688]
	str	w8, [sp, #708]
	ldr	w8, [sp, #708]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_132
; %bb.131:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #708]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_132:                               ; %float32_is_signaling_nan.exit18
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #676]
	ldr	w8, [sp, #684]
	str	w8, [sp, #704]
	ldr	w8, [sp, #704]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #672]
	ldr	w8, [sp, #684]
	str	w8, [sp, #700]
	ldr	w8, [sp, #700]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_134
; %bb.133:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #700]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_134:                               ; %float32_is_signaling_nan.exit17
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #668]
	ldr	w8, [sp, #688]
	orr	w8, w8, #0x400000
	str	w8, [sp, #688]
	ldr	w8, [sp, #684]
	orr	w8, w8, #0x400000
	str	w8, [sp, #684]
	ldr	w8, [sp, #676]
	ldr	w9, [sp, #668]
	orr	w8, w8, w9
	cbz	w8, LBB0_136
; %bb.135:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #696]
	ldr	w8, [sp, #696]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_136:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #676]
	cbz	w8, LBB0_143
; %bb.137:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #668]
	cbz	w8, LBB0_139
; %bb.138:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_147
LBB0_139:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #672]
	cbz	w8, LBB0_141
; %bb.140:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #684]
	b	LBB0_142
LBB0_141:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #688]
LBB0_142:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #692]
	b	LBB0_156
LBB0_143:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #680]
	cbz	w8, LBB0_155
; %bb.144:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #668]
	ldr	w9, [sp, #672]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_146
; %bb.145:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #688]
	str	w8, [sp, #692]
	b	LBB0_156
LBB0_146:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_147
LBB0_147:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #688]
	lsl	w8, w8, #1
	ldr	w9, [sp, #684]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_149
; %bb.148:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #684]
	str	w8, [sp, #692]
	b	LBB0_156
LBB0_149:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #684]
	lsl	w8, w8, #1
	ldr	w9, [sp, #688]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_151
; %bb.150:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #688]
	str	w8, [sp, #692]
	b	LBB0_156
LBB0_151:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #688]
	ldr	w9, [sp, #684]
	cmp	w8, w9
	b.hs	LBB0_153
; %bb.152:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #688]
	b	LBB0_154
LBB0_153:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #684]
LBB0_154:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #692]
	b	LBB0_156
LBB0_155:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #684]
	str	w8, [sp, #692]
LBB0_156:                               ; %propagateFloat32NaN.exit16
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #692]
	str	w8, [sp, #484]
	b	LBB0_242
LBB0_157:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #472]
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
	str	w8, [sp, #484]
	b	LBB0_242
LBB0_158:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #468]
	cbnz	w8, LBB0_160
; %bb.159:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #444]
	add	w8, w8, #1
	str	w8, [sp, #444]
	b	LBB0_161
LBB0_160:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #456]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #456]
LBB0_161:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #456]
	ldr	w9, [sp, #444]
	neg	w9, w9
	str	w8, [sp, #652]
	str	w9, [sp, #648]
	add	x8, sp, #456
	str	x8, [sp, #640]
	ldr	w8, [sp, #648]
	cbnz	w8, LBB0_163
; %bb.162:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #652]
	str	w8, [sp, #636]
	b	LBB0_167
LBB0_163:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #648]
	cmp	w8, #32
	b.ge	LBB0_165
; %bb.164:                              ;   in Loop: Header=BB0_1 Depth=1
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
	b	LBB0_166
LBB0_165:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #652]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #636]
LBB0_166:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_167
LBB0_167:                               ; %shift32RightJamming.exit15
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #636]
	ldr	x9, [sp, #640]
	str	w8, [x9]
	ldr	w8, [sp, #464]
	str	w8, [sp, #460]
	b	LBB0_201
LBB0_168:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #468]
	cmp	w8, #255
	b.ne	LBB0_198
; %bb.169:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #456]
	ldr	w9, [sp, #452]
	orr	w8, w8, w9
	cbz	w8, LBB0_197
; %bb.170:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #480]
	ldr	w9, [sp, #476]
	str	w8, [sp, #608]
	str	w9, [sp, #604]
	ldr	w8, [sp, #608]
	str	w8, [sp, #632]
	ldr	w8, [sp, #632]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #600]
	ldr	w8, [sp, #608]
	str	w8, [sp, #628]
	ldr	w8, [sp, #628]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_172
; %bb.171:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #628]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_172:                               ; %float32_is_signaling_nan.exit14
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #596]
	ldr	w8, [sp, #604]
	str	w8, [sp, #624]
	ldr	w8, [sp, #624]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #592]
	ldr	w8, [sp, #604]
	str	w8, [sp, #620]
	ldr	w8, [sp, #620]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_174
; %bb.173:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #620]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_174:                               ; %float32_is_signaling_nan.exit13
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #588]
	ldr	w8, [sp, #608]
	orr	w8, w8, #0x400000
	str	w8, [sp, #608]
	ldr	w8, [sp, #604]
	orr	w8, w8, #0x400000
	str	w8, [sp, #604]
	ldr	w8, [sp, #596]
	ldr	w9, [sp, #588]
	orr	w8, w8, w9
	cbz	w8, LBB0_176
; %bb.175:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #616]
	ldr	w8, [sp, #616]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_176:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #596]
	cbz	w8, LBB0_183
; %bb.177:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #588]
	cbz	w8, LBB0_179
; %bb.178:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_187
LBB0_179:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #592]
	cbz	w8, LBB0_181
; %bb.180:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #604]
	b	LBB0_182
LBB0_181:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #608]
LBB0_182:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #612]
	b	LBB0_196
LBB0_183:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #600]
	cbz	w8, LBB0_195
; %bb.184:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #588]
	ldr	w9, [sp, #592]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_186
; %bb.185:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #608]
	str	w8, [sp, #612]
	b	LBB0_196
LBB0_186:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_187
LBB0_187:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #608]
	lsl	w8, w8, #1
	ldr	w9, [sp, #604]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_189
; %bb.188:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #604]
	str	w8, [sp, #612]
	b	LBB0_196
LBB0_189:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #604]
	lsl	w8, w8, #1
	ldr	w9, [sp, #608]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_191
; %bb.190:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #608]
	str	w8, [sp, #612]
	b	LBB0_196
LBB0_191:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #608]
	ldr	w9, [sp, #604]
	cmp	w8, w9
	b.hs	LBB0_193
; %bb.192:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #608]
	b	LBB0_194
LBB0_193:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #604]
LBB0_194:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #612]
	b	LBB0_196
LBB0_195:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #604]
	str	w8, [sp, #612]
LBB0_196:                               ; %propagateFloat32NaN.exit12
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #612]
	str	w8, [sp, #484]
	b	LBB0_242
LBB0_197:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #480]
	str	w8, [sp, #484]
	b	LBB0_242
LBB0_198:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #468]
	cbnz	w8, LBB0_200
; %bb.199:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #472]
	ldr	w9, [sp, #456]
	ldr	w10, [sp, #452]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #584]
	str	wzr, [sp, #580]
	str	w9, [sp, #576]
	ldr	w8, [sp, #584]
	ldr	w9, [sp, #580]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #576]
	add	w8, w8, w9
	str	w8, [sp, #484]
	b	LBB0_242
LBB0_200:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #456]
	mov	w9, #1073741824                 ; =0x40000000
	add	w8, w8, w9
	ldr	w9, [sp, #452]
	add	w8, w8, w9
	str	w8, [sp, #448]
	ldr	w8, [sp, #468]
	str	w8, [sp, #460]
	b	LBB0_204
LBB0_201:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #456]
	orr	w8, w8, #0x20000000
	str	w8, [sp, #456]
	ldr	w8, [sp, #456]
	ldr	w9, [sp, #452]
	add	w8, w8, w9
	lsl	w8, w8, #1
	str	w8, [sp, #448]
	ldr	w8, [sp, #460]
	sub	w8, w8, #1
	str	w8, [sp, #460]
	ldr	w8, [sp, #448]
	tbz	w8, #31, LBB0_203
; %bb.202:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #456]
	ldr	w9, [sp, #452]
	add	w8, w8, w9
	str	w8, [sp, #448]
	ldr	w8, [sp, #460]
	add	w8, w8, #1
	str	w8, [sp, #460]
LBB0_203:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_204
LBB0_204:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #472]
	ldr	w9, [sp, #460]
	ldr	w10, [sp, #448]
	str	w8, [sp, #516]
	str	w9, [sp, #512]
	str	w10, [sp, #508]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #504]
	ldr	w8, [sp, #504]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #500]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #496]
	ldr	w8, [sp, #500]
	cbnz	w8, LBB0_216
; %bb.205:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #504]
	cmp	w8, #1
	b.ne	LBB0_207
; %bb.206:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #496]
	b	LBB0_215
LBB0_207:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #496]
	ldr	w8, [sp, #516]
	cbz	w8, LBB0_211
; %bb.208:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #504]
	cmp	w8, #3
	b.ne	LBB0_210
; %bb.209:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #496]
LBB0_210:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_214
LBB0_211:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #504]
	cmp	w8, #2
	b.ne	LBB0_213
; %bb.212:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #496]
LBB0_213:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_214
LBB0_214:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_215
LBB0_215:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_216
LBB0_216:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #508]
	and	w8, w8, #0x7f
	str	w8, [sp, #492]
	ldr	w8, [sp, #512]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_236
; %bb.217:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #512]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_220
; %bb.218:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #512]
	cmp	w8, #253
	b.ne	LBB0_221
; %bb.219:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #508]
	ldr	w9, [sp, #496]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_221
LBB0_220:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #572]
	ldr	w8, [sp, #572]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #516]
	str	w8, [sp, #568]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #564]
	str	wzr, [sp, #560]
	ldr	w8, [sp, #568]
	ldr	w9, [sp, #564]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #560]
	add	w8, w8, w9
	ldr	w9, [sp, #496]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #520]
	b	LBB0_241
LBB0_221:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #512]
	tbz	w8, #31, LBB0_235
; %bb.222:                              ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_225
; %bb.223:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w9, [sp, #512]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_225
; %bb.224:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #508]
	ldr	w9, [sp, #496]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_225:                               ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #488]
	ldr	w8, [sp, #508]
	ldr	w9, [sp, #512]
	neg	w9, w9
	str	w8, [sp, #556]
	str	w9, [sp, #552]
	add	x8, sp, #508
	str	x8, [sp, #544]
	ldr	w8, [sp, #552]
	cbnz	w8, LBB0_227
; %bb.226:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #556]
	str	w8, [sp, #540]
	b	LBB0_231
LBB0_227:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #552]
	cmp	w8, #32
	b.ge	LBB0_229
; %bb.228:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #556]
	ldr	w9, [sp, #552]
	lsr	w8, w8, w9
	ldr	w9, [sp, #556]
	ldr	w10, [sp, #552]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #540]
	b	LBB0_230
LBB0_229:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #556]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #540]
LBB0_230:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_231
LBB0_231:                               ; %shift32RightJamming.exit11
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #540]
	ldr	x9, [sp, #544]
	str	w8, [x9]
	str	wzr, [sp, #512]
	ldr	w8, [sp, #508]
	and	w8, w8, #0x7f
	str	w8, [sp, #492]
	ldr	w8, [sp, #488]
	cbz	w8, LBB0_234
; %bb.232:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #492]
	cbz	w8, LBB0_234
; %bb.233:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #536]
	ldr	w8, [sp, #536]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_234:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_235
LBB0_235:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_236
LBB0_236:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #492]
	cbz	w8, LBB0_238
; %bb.237:                              ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_238:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #508]
	ldr	w9, [sp, #496]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #508]
	ldr	w8, [sp, #492]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #500]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #508]
	and	w8, w9, w8
	str	w8, [sp, #508]
	ldr	w8, [sp, #508]
	cbnz	w8, LBB0_240
; %bb.239:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #512]
LBB0_240:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #516]
	ldr	w9, [sp, #512]
	ldr	w10, [sp, #508]
	str	w8, [sp, #532]
	str	w9, [sp, #528]
	str	w10, [sp, #524]
	ldr	w8, [sp, #532]
	ldr	w9, [sp, #528]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #524]
	add	w8, w8, w9
	str	w8, [sp, #520]
LBB0_241:                               ; %roundAndPackFloat32.exit10
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #520]
	str	w8, [sp, #484]
LBB0_242:                               ; %addFloat32Sigs.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #484]
	str	w8, [sp, #48]
	b	LBB0_407
LBB0_243:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #44]
	ldr	w9, [sp, #40]
	ldr	w10, [sp, #36]
	str	w8, [sp, #88]
	str	w9, [sp, #84]
	str	w10, [sp, #80]
	ldr	w8, [sp, #88]
	str	w8, [sp, #440]
	ldr	w8, [sp, #440]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #64]
	ldr	w8, [sp, #88]
	str	w8, [sp, #436]
	ldr	w8, [sp, #436]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #76]
	ldr	w8, [sp, #84]
	str	w8, [sp, #432]
	ldr	w8, [sp, #432]
	and	w8, w8, #0x7fffff
	str	w8, [sp, #60]
	ldr	w8, [sp, #84]
	str	w8, [sp, #428]
	ldr	w8, [sp, #428]
	lsr	w8, w8, #23
	and	w8, w8, #0xff
	str	w8, [sp, #72]
	ldr	w8, [sp, #76]
	ldr	w9, [sp, #72]
	sub	w8, w8, w9
	str	w8, [sp, #52]
	ldr	w8, [sp, #64]
	lsl	w8, w8, #7
	str	w8, [sp, #64]
	ldr	w8, [sp, #60]
	lsl	w8, w8, #7
	str	w8, [sp, #60]
	ldr	w8, [sp, #52]
	cmp	wzr, w8
	b.ge	LBB0_245
; %bb.244:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #76]
	cmp	w8, #255
	b.eq	LBB0_324
	b	LBB0_353
LBB0_245:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #52]
	tbz	w8, #31, LBB0_247
; %bb.246:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #72]
	cmp	w8, #255
	b.eq	LBB0_284
	b	LBB0_313
LBB0_247:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #76]
	cmp	w8, #255
	b.ne	LBB0_277
; %bb.248:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #64]
	ldr	w9, [sp, #60]
	orr	w8, w8, w9
	cbz	w8, LBB0_276
; %bb.249:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #88]
	ldr	w9, [sp, #84]
	str	w8, [sp, #400]
	str	w9, [sp, #396]
	ldr	w8, [sp, #400]
	str	w8, [sp, #424]
	ldr	w8, [sp, #424]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #392]
	ldr	w8, [sp, #400]
	str	w8, [sp, #420]
	ldr	w8, [sp, #420]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_251
; %bb.250:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #420]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_251:                               ; %float32_is_signaling_nan.exit9
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #388]
	ldr	w8, [sp, #396]
	str	w8, [sp, #416]
	ldr	w8, [sp, #416]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #384]
	ldr	w8, [sp, #396]
	str	w8, [sp, #412]
	ldr	w8, [sp, #412]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_253
; %bb.252:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #412]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_253:                               ; %float32_is_signaling_nan.exit8
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #380]
	ldr	w8, [sp, #400]
	orr	w8, w8, #0x400000
	str	w8, [sp, #400]
	ldr	w8, [sp, #396]
	orr	w8, w8, #0x400000
	str	w8, [sp, #396]
	ldr	w8, [sp, #388]
	ldr	w9, [sp, #380]
	orr	w8, w8, w9
	cbz	w8, LBB0_255
; %bb.254:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #408]
	ldr	w8, [sp, #408]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_255:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #388]
	cbz	w8, LBB0_262
; %bb.256:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #380]
	cbz	w8, LBB0_258
; %bb.257:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_266
LBB0_258:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #384]
	cbz	w8, LBB0_260
; %bb.259:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #396]
	b	LBB0_261
LBB0_260:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #400]
LBB0_261:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #404]
	b	LBB0_275
LBB0_262:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #392]
	cbz	w8, LBB0_274
; %bb.263:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #380]
	ldr	w9, [sp, #384]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_265
; %bb.264:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #400]
	str	w8, [sp, #404]
	b	LBB0_275
LBB0_265:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_266
LBB0_266:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #400]
	lsl	w8, w8, #1
	ldr	w9, [sp, #396]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_268
; %bb.267:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #396]
	str	w8, [sp, #404]
	b	LBB0_275
LBB0_268:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #396]
	lsl	w8, w8, #1
	ldr	w9, [sp, #400]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_270
; %bb.269:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #400]
	str	w8, [sp, #404]
	b	LBB0_275
LBB0_270:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #400]
	ldr	w9, [sp, #396]
	cmp	w8, w9
	b.hs	LBB0_272
; %bb.271:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #400]
	b	LBB0_273
LBB0_272:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #396]
LBB0_273:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #404]
	b	LBB0_275
LBB0_274:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #396]
	str	w8, [sp, #404]
LBB0_275:                               ; %propagateFloat32NaN.exit7
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #404]
	str	w8, [sp, #92]
	b	LBB0_406
LBB0_276:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #376]
	ldr	w8, [sp, #376]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #92]
	b	LBB0_406
LBB0_277:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #76]
	cbnz	w8, LBB0_279
; %bb.278:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #76]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #72]
LBB0_279:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #60]
	ldr	w9, [sp, #64]
	cmp	w8, w9
	b.hs	LBB0_281
; %bb.280:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_363
LBB0_281:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #64]
	ldr	w9, [sp, #60]
	cmp	w8, w9
	b.hs	LBB0_283
; %bb.282:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_323
LBB0_283:                               ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #372]
	str	wzr, [sp, #368]
	str	wzr, [sp, #364]
	ldr	w8, [sp, #372]
	ldr	w9, [sp, #368]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #364]
	add	w8, w8, w9
	str	w8, [sp, #92]
	b	LBB0_406
LBB0_284:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #60]
	cbz	w8, LBB0_312
; %bb.285:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #88]
	ldr	w9, [sp, #84]
	str	w8, [sp, #336]
	str	w9, [sp, #332]
	ldr	w8, [sp, #336]
	str	w8, [sp, #360]
	ldr	w8, [sp, #360]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #328]
	ldr	w8, [sp, #336]
	str	w8, [sp, #356]
	ldr	w8, [sp, #356]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_287
; %bb.286:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #356]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_287:                               ; %float32_is_signaling_nan.exit6
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #324]
	ldr	w8, [sp, #332]
	str	w8, [sp, #352]
	ldr	w8, [sp, #352]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #320]
	ldr	w8, [sp, #332]
	str	w8, [sp, #348]
	ldr	w8, [sp, #348]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_289
; %bb.288:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #348]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_289:                               ; %float32_is_signaling_nan.exit5
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #316]
	ldr	w8, [sp, #336]
	orr	w8, w8, #0x400000
	str	w8, [sp, #336]
	ldr	w8, [sp, #332]
	orr	w8, w8, #0x400000
	str	w8, [sp, #332]
	ldr	w8, [sp, #324]
	ldr	w9, [sp, #316]
	orr	w8, w8, w9
	cbz	w8, LBB0_291
; %bb.290:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #344]
	ldr	w8, [sp, #344]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_291:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #324]
	cbz	w8, LBB0_298
; %bb.292:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #316]
	cbz	w8, LBB0_294
; %bb.293:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_302
LBB0_294:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #320]
	cbz	w8, LBB0_296
; %bb.295:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #332]
	b	LBB0_297
LBB0_296:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #336]
LBB0_297:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #340]
	b	LBB0_311
LBB0_298:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #328]
	cbz	w8, LBB0_310
; %bb.299:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #316]
	ldr	w9, [sp, #320]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_301
; %bb.300:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #336]
	str	w8, [sp, #340]
	b	LBB0_311
LBB0_301:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_302
LBB0_302:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #336]
	lsl	w8, w8, #1
	ldr	w9, [sp, #332]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_304
; %bb.303:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #332]
	str	w8, [sp, #340]
	b	LBB0_311
LBB0_304:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #332]
	lsl	w8, w8, #1
	ldr	w9, [sp, #336]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_306
; %bb.305:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #336]
	str	w8, [sp, #340]
	b	LBB0_311
LBB0_306:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #336]
	ldr	w9, [sp, #332]
	cmp	w8, w9
	b.hs	LBB0_308
; %bb.307:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #336]
	b	LBB0_309
LBB0_308:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #332]
LBB0_309:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #340]
	b	LBB0_311
LBB0_310:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #332]
	str	w8, [sp, #340]
LBB0_311:                               ; %propagateFloat32NaN.exit4
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #340]
	str	w8, [sp, #92]
	b	LBB0_406
LBB0_312:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #80]
	eor	w8, w8, #0x1
	str	w8, [sp, #312]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #308]
	str	wzr, [sp, #304]
	ldr	w8, [sp, #312]
	ldr	w9, [sp, #308]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #304]
	add	w8, w8, w9
	str	w8, [sp, #92]
	b	LBB0_406
LBB0_313:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #76]
	cbnz	w8, LBB0_315
; %bb.314:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #52]
	add	w8, w8, #1
	str	w8, [sp, #52]
	b	LBB0_316
LBB0_315:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #64]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #64]
LBB0_316:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #64]
	ldr	w9, [sp, #52]
	neg	w9, w9
	str	w8, [sp, #300]
	str	w9, [sp, #296]
	add	x8, sp, #64
	str	x8, [sp, #288]
	ldr	w8, [sp, #296]
	cbnz	w8, LBB0_318
; %bb.317:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #300]
	str	w8, [sp, #284]
	b	LBB0_322
LBB0_318:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #296]
	cmp	w8, #32
	b.ge	LBB0_320
; %bb.319:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #300]
	ldr	w9, [sp, #296]
	lsr	w8, w8, w9
	ldr	w9, [sp, #300]
	ldr	w10, [sp, #296]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #284]
	b	LBB0_321
LBB0_320:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #300]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #284]
LBB0_321:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_322
LBB0_322:                               ; %shift32RightJamming.exit3
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #284]
	ldr	x9, [sp, #288]
	str	w8, [x9]
	ldr	w8, [sp, #60]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #60]
LBB0_323:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #60]
	ldr	w9, [sp, #64]
	sub	w8, w8, w9
	str	w8, [sp, #56]
	ldr	w8, [sp, #72]
	str	w8, [sp, #68]
	ldr	w8, [sp, #80]
	eor	w8, w8, #0x1
	str	w8, [sp, #80]
	b	LBB0_364
LBB0_324:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #64]
	cbz	w8, LBB0_352
; %bb.325:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #88]
	ldr	w9, [sp, #84]
	str	w8, [sp, #256]
	str	w9, [sp, #252]
	ldr	w8, [sp, #256]
	str	w8, [sp, #280]
	ldr	w8, [sp, #280]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #248]
	ldr	w8, [sp, #256]
	str	w8, [sp, #276]
	ldr	w8, [sp, #276]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_327
; %bb.326:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #276]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_327:                               ; %float32_is_signaling_nan.exit2
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #244]
	ldr	w8, [sp, #252]
	str	w8, [sp, #272]
	ldr	w8, [sp, #272]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #240]
	ldr	w8, [sp, #252]
	str	w8, [sp, #268]
	ldr	w8, [sp, #268]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB0_329
; %bb.328:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #268]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB0_329:                               ; %float32_is_signaling_nan.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #236]
	ldr	w8, [sp, #256]
	orr	w8, w8, #0x400000
	str	w8, [sp, #256]
	ldr	w8, [sp, #252]
	orr	w8, w8, #0x400000
	str	w8, [sp, #252]
	ldr	w8, [sp, #244]
	ldr	w9, [sp, #236]
	orr	w8, w8, w9
	cbz	w8, LBB0_331
; %bb.330:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #264]
	ldr	w8, [sp, #264]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_331:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #244]
	cbz	w8, LBB0_338
; %bb.332:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #236]
	cbz	w8, LBB0_334
; %bb.333:                              ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_342
LBB0_334:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #240]
	cbz	w8, LBB0_336
; %bb.335:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #252]
	b	LBB0_337
LBB0_336:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #256]
LBB0_337:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #260]
	b	LBB0_351
LBB0_338:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #248]
	cbz	w8, LBB0_350
; %bb.339:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #236]
	ldr	w9, [sp, #240]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB0_341
; %bb.340:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #256]
	str	w8, [sp, #260]
	b	LBB0_351
LBB0_341:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_342
LBB0_342:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #256]
	lsl	w8, w8, #1
	ldr	w9, [sp, #252]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_344
; %bb.343:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #252]
	str	w8, [sp, #260]
	b	LBB0_351
LBB0_344:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #252]
	lsl	w8, w8, #1
	ldr	w9, [sp, #256]
	cmp	w8, w9, lsl #1
	b.hs	LBB0_346
; %bb.345:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #256]
	str	w8, [sp, #260]
	b	LBB0_351
LBB0_346:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #256]
	ldr	w9, [sp, #252]
	cmp	w8, w9
	b.hs	LBB0_348
; %bb.347:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #256]
	b	LBB0_349
LBB0_348:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #252]
LBB0_349:                               ;   in Loop: Header=BB0_1 Depth=1
	str	w8, [sp, #260]
	b	LBB0_351
LBB0_350:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #252]
	str	w8, [sp, #260]
LBB0_351:                               ; %propagateFloat32NaN.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #260]
	str	w8, [sp, #92]
	b	LBB0_406
LBB0_352:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #88]
	str	w8, [sp, #92]
	b	LBB0_406
LBB0_353:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #72]
	cbnz	w8, LBB0_355
; %bb.354:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #52]
	sub	w8, w8, #1
	str	w8, [sp, #52]
	b	LBB0_356
LBB0_355:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #60]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #60]
LBB0_356:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #60]
	ldr	w9, [sp, #52]
	str	w8, [sp, #232]
	str	w9, [sp, #228]
	add	x8, sp, #60
	str	x8, [sp, #216]
	ldr	w8, [sp, #228]
	cbnz	w8, LBB0_358
; %bb.357:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #232]
	str	w8, [sp, #212]
	b	LBB0_362
LBB0_358:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #228]
	cmp	w8, #32
	b.ge	LBB0_360
; %bb.359:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #232]
	ldr	w9, [sp, #228]
	lsr	w8, w8, w9
	ldr	w9, [sp, #232]
	ldr	w10, [sp, #228]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #212]
	b	LBB0_361
LBB0_360:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #232]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #212]
LBB0_361:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_362
LBB0_362:                               ; %shift32RightJamming.exit1
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #212]
	ldr	x9, [sp, #216]
	str	w8, [x9]
	ldr	w8, [sp, #64]
	orr	w8, w8, #0x40000000
	str	w8, [sp, #64]
LBB0_363:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #64]
	ldr	w9, [sp, #60]
	sub	w8, w8, w9
	str	w8, [sp, #56]
	ldr	w8, [sp, #76]
	str	w8, [sp, #68]
LBB0_364:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #68]
	sub	w8, w8, #1
	str	w8, [sp, #68]
	ldr	w8, [sp, #80]
	ldr	w9, [sp, #68]
	ldr	w10, [sp, #56]
	str	w8, [sp, #108]
	str	w9, [sp, #104]
	str	w10, [sp, #100]
	ldr	w8, [sp, #100]
	str	w8, [sp, #208]
	str	wzr, [sp, #204]
	ldr	w8, [sp, #208]
	cmp	w8, #16, lsl #12                ; =65536
	b.hs	LBB0_366
; %bb.365:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #204]
	add	w8, w8, #16
	str	w8, [sp, #204]
	ldr	w8, [sp, #208]
	lsl	w8, w8, #16
	str	w8, [sp, #208]
LBB0_366:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #208]
	mov	w9, #16777216                   ; =0x1000000
	cmp	w8, w9
	b.hs	LBB0_368
; %bb.367:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #204]
	add	w8, w8, #8
	str	w8, [sp, #204]
	ldr	w8, [sp, #208]
	lsl	w8, w8, #8
	str	w8, [sp, #208]
LBB0_368:                               ; %countLeadingZeros32.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #208]
	lsr	w8, w8, #24
	ubfx	x8, x8, #0, #32
	adrp	x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x9, x9, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x10, #4                         ; =0x4
	madd	x8, x8, x10, x9
	ldr	w8, [x8]
	ldr	w9, [sp, #204]
	add	w8, w9, w8
	str	w8, [sp, #204]
	ldr	w8, [sp, #204]
	sub	w8, w8, #1
	str	w8, [sp, #96]
	ldr	w8, [sp, #108]
	ldr	w9, [sp, #104]
	ldr	w10, [sp, #96]
	sub	w9, w9, w10
	ldr	w10, [sp, #100]
	ldr	w11, [sp, #96]
	lsl	w10, w10, w11
	str	w8, [sp, #140]
	str	w9, [sp, #136]
	str	w10, [sp, #132]
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	str	w8, [sp, #128]
	ldr	w8, [sp, #128]
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #124]
	mov	w8, #64                         ; =0x40
	str	w8, [sp, #120]
	ldr	w8, [sp, #124]
	cbnz	w8, LBB0_380
; %bb.369:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #128]
	cmp	w8, #1
	b.ne	LBB0_371
; %bb.370:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #120]
	b	LBB0_379
LBB0_371:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #127                        ; =0x7f
	str	w8, [sp, #120]
	ldr	w8, [sp, #140]
	cbz	w8, LBB0_375
; %bb.372:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #128]
	cmp	w8, #3
	b.ne	LBB0_374
; %bb.373:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #120]
LBB0_374:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_378
LBB0_375:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #128]
	cmp	w8, #2
	b.ne	LBB0_377
; %bb.376:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #120]
LBB0_377:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_378
LBB0_378:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_379
LBB0_379:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_380
LBB0_380:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #132]
	and	w8, w8, #0x7f
	str	w8, [sp, #116]
	ldr	w8, [sp, #136]
	uxth	w8, w8
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.gt	LBB0_400
; %bb.381:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #136]
	mov	w9, #253                        ; =0xfd
	cmp	w9, w8
	b.lt	LBB0_384
; %bb.382:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #136]
	cmp	w8, #253
	b.ne	LBB0_385
; %bb.383:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #132]
	ldr	w9, [sp, #120]
	add	w8, w8, w9
	tbz	w8, #31, LBB0_385
LBB0_384:                               ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #200]
	ldr	w8, [sp, #200]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #140]
	str	w8, [sp, #196]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #192]
	str	wzr, [sp, #188]
	ldr	w8, [sp, #196]
	ldr	w9, [sp, #192]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #188]
	add	w8, w8, w9
	ldr	w9, [sp, #120]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #144]
	b	LBB0_405
LBB0_385:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #136]
	tbz	w8, #31, LBB0_399
; %bb.386:                              ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_detect_tininess@PAGE
	add	x8, x8, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w9, [x8]
	mov	w8, #1                          ; =0x1
	cmp	w9, #1
	b.eq	LBB0_389
; %bb.387:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w9, [sp, #136]
	mov	w8, #1                          ; =0x1
	cmn	w9, #1
	b.lt	LBB0_389
; %bb.388:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #132]
	ldr	w9, [sp, #120]
	add	w8, w8, w9
	mov	w9, #-2147483648                ; =0x80000000
	cmp	w8, w9
	cset	w8, lo
LBB0_389:                               ;   in Loop: Header=BB0_1 Depth=1
	and	w8, w8, #0x1
	str	w8, [sp, #112]
	ldr	w8, [sp, #132]
	ldr	w9, [sp, #136]
	neg	w9, w9
	str	w8, [sp, #184]
	str	w9, [sp, #180]
	add	x8, sp, #132
	str	x8, [sp, #168]
	ldr	w8, [sp, #180]
	cbnz	w8, LBB0_391
; %bb.390:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #184]
	str	w8, [sp, #164]
	b	LBB0_395
LBB0_391:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #180]
	cmp	w8, #32
	b.ge	LBB0_393
; %bb.392:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #184]
	ldr	w9, [sp, #180]
	lsr	w8, w8, w9
	ldr	w9, [sp, #184]
	ldr	w10, [sp, #180]
	neg	w10, w10
	and	w10, w10, #0x1f
	lsl	w9, w9, w10
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	orr	w8, w8, w9
	str	w8, [sp, #164]
	b	LBB0_394
LBB0_393:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #184]
	cmp	w8, #0
	cset	w8, ne
	and	w8, w8, #0x1
	str	w8, [sp, #164]
LBB0_394:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_395
LBB0_395:                               ; %shift32RightJamming.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #164]
	ldr	x9, [sp, #168]
	str	w8, [x9]
	str	wzr, [sp, #136]
	ldr	w8, [sp, #132]
	and	w8, w8, #0x7f
	str	w8, [sp, #116]
	ldr	w8, [sp, #112]
	cbz	w8, LBB0_398
; %bb.396:                              ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #116]
	cbz	w8, LBB0_398
; %bb.397:                              ;   in Loop: Header=BB0_1 Depth=1
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #160]
	ldr	w8, [sp, #160]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_398:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_399
LBB0_399:                               ;   in Loop: Header=BB0_1 Depth=1
	b	LBB0_400
LBB0_400:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #116]
	cbz	w8, LBB0_402
; %bb.401:                              ;   in Loop: Header=BB0_1 Depth=1
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB0_402:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #132]
	ldr	w9, [sp, #120]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #132]
	ldr	w8, [sp, #116]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #124]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #132]
	and	w8, w9, w8
	str	w8, [sp, #132]
	ldr	w8, [sp, #132]
	cbnz	w8, LBB0_404
; %bb.403:                              ;   in Loop: Header=BB0_1 Depth=1
	str	wzr, [sp, #136]
LBB0_404:                               ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #140]
	ldr	w9, [sp, #136]
	ldr	w10, [sp, #132]
	str	w8, [sp, #156]
	str	w9, [sp, #152]
	str	w10, [sp, #148]
	ldr	w8, [sp, #156]
	ldr	w9, [sp, #152]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #148]
	add	w8, w8, w9
	str	w8, [sp, #144]
LBB0_405:                               ; %roundAndPackFloat32.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #144]
	str	w8, [sp, #92]
LBB0_406:                               ; %subFloat32Sigs.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #92]
	str	w8, [sp, #48]
LBB0_407:                               ; %float32_add.exit
                                        ;   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #48]
	fmov	s0, w8
	str	s0, [sp, #24]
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
Ltmp3:                                  ; Block address taken
LBB0_408:
	ldur	x8, [x29, #-40]
	adrp	x9, ___stack_chk_guard@GOTPAGE
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
	ldr	x9, [x9]
	subs	x8, x9, x8
	b.ne	LBB0_409
	b	LBB0_410
LBB0_409:
	bl	___stack_chk_fail
LBB0_410:
	mov	w0, #0                          ; =0x0
	add	sp, sp, #1568
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_sin                            ; -- Begin function sin
	.p2align	2
_sin:                                   ; @sin
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-16]!           ; 16-byte Folded Spill
	sub	sp, sp, #3, lsl #12             ; =12288
	sub	sp, sp, #2288
	.cfi_def_cfa_offset 14592
	.cfi_offset w27, -8
	.cfi_offset w28, -16
	add	x9, sp, #2, lsl #12             ; =8192
	add	x9, x9, #672
	add	x8, sp, #192
	str	s0, [sp, #52]
	ldr	s0, [sp, #52]
	ldr	s1, [sp, #52]
	fmov	w10, s0
	fmov	w11, s1
	str	w10, [sp, #14184]
	str	w11, [sp, #14180]
	ldr	w10, [sp, #14184]
	str	w10, [sp, #14572]
	ldr	w10, [sp, #14572]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #14152]
	ldr	w10, [sp, #14184]
	str	w10, [sp, #14568]
	ldr	w10, [sp, #14568]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #14164]
	ldr	w10, [sp, #14184]
	str	w10, [sp, #14564]
	ldr	w10, [sp, #14564]
	lsr	w10, w10, #31
	str	w10, [sp, #14176]
	ldr	w10, [sp, #14180]
	str	w10, [sp, #14560]
	ldr	w10, [sp, #14560]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #14148]
	ldr	w10, [sp, #14180]
	str	w10, [sp, #14556]
	ldr	w10, [sp, #14556]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #14160]
	ldr	w10, [sp, #14180]
	str	w10, [sp, #14552]
	ldr	w10, [sp, #14552]
	lsr	w10, w10, #31
	str	w10, [sp, #14172]
	ldr	w10, [sp, #14176]
	ldr	w11, [sp, #14172]
	eor	w10, w10, w11
	str	w10, [sp, #14168]
	ldr	w10, [sp, #14164]
	cmp	w10, #255
	b.ne	LBB1_34
; %bb.1:
	ldr	w10, [sp, #14152]
	cbnz	w10, LBB1_4
; %bb.2:
	ldr	w10, [sp, #14160]
	cmp	w10, #255
	b.ne	LBB1_31
; %bb.3:
	ldr	w10, [sp, #14148]
	cbz	w10, LBB1_31
LBB1_4:
	ldr	w10, [sp, #14184]
	ldr	w11, [sp, #14180]
	str	w10, [sp, #14524]
	str	w11, [sp, #14520]
	ldr	w10, [sp, #14524]
	str	w10, [sp, #14548]
	ldr	w10, [sp, #14548]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #14516]
	ldr	w10, [sp, #14524]
	str	w10, [sp, #14544]
	ldr	w10, [sp, #14544]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_6
; %bb.5:
	ldr	w10, [sp, #14544]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_6:                                 ; %float32_is_signaling_nan.exit402
	and	w10, w10, #0x1
	str	w10, [sp, #14512]
	ldr	w10, [sp, #14520]
	str	w10, [sp, #14540]
	ldr	w10, [sp, #14540]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #14508]
	ldr	w10, [sp, #14520]
	str	w10, [sp, #14536]
	ldr	w10, [sp, #14536]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_8
; %bb.7:
	ldr	w10, [sp, #14536]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_8:                                 ; %float32_is_signaling_nan.exit401
	and	w10, w10, #0x1
	str	w10, [sp, #14504]
	ldr	w10, [sp, #14524]
	orr	w10, w10, #0x400000
	str	w10, [sp, #14524]
	ldr	w10, [sp, #14520]
	orr	w10, w10, #0x400000
	str	w10, [sp, #14520]
	ldr	w10, [sp, #14512]
	ldr	w11, [sp, #14504]
	orr	w10, w10, w11
	cbz	w10, LBB1_10
; %bb.9:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #14532]
	ldr	w10, [sp, #14532]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_10:
	ldr	w10, [sp, #14512]
	cbz	w10, LBB1_17
; %bb.11:
	ldr	w10, [sp, #14504]
	cbz	w10, LBB1_13
; %bb.12:
	b	LBB1_21
LBB1_13:
	ldr	w10, [sp, #14508]
	cbz	w10, LBB1_15
; %bb.14:
	ldr	w10, [sp, #14520]
	b	LBB1_16
LBB1_15:
	ldr	w10, [sp, #14524]
LBB1_16:
	str	w10, [sp, #14528]
	b	LBB1_30
LBB1_17:
	ldr	w10, [sp, #14516]
	cbz	w10, LBB1_29
; %bb.18:
	ldr	w10, [sp, #14504]
	ldr	w11, [sp, #14508]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_20
; %bb.19:
	ldr	w10, [sp, #14524]
	str	w10, [sp, #14528]
	b	LBB1_30
LBB1_20:
	b	LBB1_21
LBB1_21:
	ldr	w10, [sp, #14524]
	lsl	w10, w10, #1
	ldr	w11, [sp, #14520]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_23
; %bb.22:
	ldr	w10, [sp, #14520]
	str	w10, [sp, #14528]
	b	LBB1_30
LBB1_23:
	ldr	w10, [sp, #14520]
	lsl	w10, w10, #1
	ldr	w11, [sp, #14524]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_25
; %bb.24:
	ldr	w10, [sp, #14524]
	str	w10, [sp, #14528]
	b	LBB1_30
LBB1_25:
	ldr	w10, [sp, #14524]
	ldr	w11, [sp, #14520]
	cmp	w10, w11
	b.hs	LBB1_27
; %bb.26:
	ldr	w10, [sp, #14524]
	b	LBB1_28
LBB1_27:
	ldr	w10, [sp, #14520]
LBB1_28:
	str	w10, [sp, #14528]
	b	LBB1_30
LBB1_29:
	ldr	w10, [sp, #14520]
	str	w10, [sp, #14528]
LBB1_30:                                ; %propagateFloat32NaN.exit400
	ldr	w10, [sp, #14528]
	str	w10, [sp, #14188]
	b	LBB1_122
LBB1_31:
	ldr	w10, [sp, #14160]
	ldr	w11, [sp, #14148]
	orr	w10, w10, w11
	cbnz	w10, LBB1_33
; %bb.32:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #14500]
	ldr	w10, [sp, #14500]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #14188]
	b	LBB1_122
LBB1_33:
	ldr	w10, [sp, #14168]
	str	w10, [sp, #14496]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #14492]
	str	wzr, [sp, #14488]
	ldr	w10, [sp, #14496]
	ldr	w11, [sp, #14492]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #14488]
	add	w10, w10, w11
	str	w10, [sp, #14188]
	b	LBB1_122
LBB1_34:
	ldr	w10, [sp, #14160]
	cmp	w10, #255
	b.ne	LBB1_66
; %bb.35:
	ldr	w10, [sp, #14148]
	cbz	w10, LBB1_63
; %bb.36:
	ldr	w10, [sp, #14184]
	ldr	w11, [sp, #14180]
	str	w10, [sp, #14460]
	str	w11, [sp, #14456]
	ldr	w10, [sp, #14460]
	str	w10, [sp, #14484]
	ldr	w10, [sp, #14484]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #14452]
	ldr	w10, [sp, #14460]
	str	w10, [sp, #14480]
	ldr	w10, [sp, #14480]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_38
; %bb.37:
	ldr	w10, [sp, #14480]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_38:                                ; %float32_is_signaling_nan.exit399
	and	w10, w10, #0x1
	str	w10, [sp, #14448]
	ldr	w10, [sp, #14456]
	str	w10, [sp, #14476]
	ldr	w10, [sp, #14476]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #14444]
	ldr	w10, [sp, #14456]
	str	w10, [sp, #14472]
	ldr	w10, [sp, #14472]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_40
; %bb.39:
	ldr	w10, [sp, #14472]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_40:                                ; %float32_is_signaling_nan.exit398
	and	w10, w10, #0x1
	str	w10, [sp, #14440]
	ldr	w10, [sp, #14460]
	orr	w10, w10, #0x400000
	str	w10, [sp, #14460]
	ldr	w10, [sp, #14456]
	orr	w10, w10, #0x400000
	str	w10, [sp, #14456]
	ldr	w10, [sp, #14448]
	ldr	w11, [sp, #14440]
	orr	w10, w10, w11
	cbz	w10, LBB1_42
; %bb.41:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #14468]
	ldr	w10, [sp, #14468]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_42:
	ldr	w10, [sp, #14448]
	cbz	w10, LBB1_49
; %bb.43:
	ldr	w10, [sp, #14440]
	cbz	w10, LBB1_45
; %bb.44:
	b	LBB1_53
LBB1_45:
	ldr	w10, [sp, #14444]
	cbz	w10, LBB1_47
; %bb.46:
	ldr	w10, [sp, #14456]
	b	LBB1_48
LBB1_47:
	ldr	w10, [sp, #14460]
LBB1_48:
	str	w10, [sp, #14464]
	b	LBB1_62
LBB1_49:
	ldr	w10, [sp, #14452]
	cbz	w10, LBB1_61
; %bb.50:
	ldr	w10, [sp, #14440]
	ldr	w11, [sp, #14444]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_52
; %bb.51:
	ldr	w10, [sp, #14460]
	str	w10, [sp, #14464]
	b	LBB1_62
LBB1_52:
	b	LBB1_53
LBB1_53:
	ldr	w10, [sp, #14460]
	lsl	w10, w10, #1
	ldr	w11, [sp, #14456]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_55
; %bb.54:
	ldr	w10, [sp, #14456]
	str	w10, [sp, #14464]
	b	LBB1_62
LBB1_55:
	ldr	w10, [sp, #14456]
	lsl	w10, w10, #1
	ldr	w11, [sp, #14460]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_57
; %bb.56:
	ldr	w10, [sp, #14460]
	str	w10, [sp, #14464]
	b	LBB1_62
LBB1_57:
	ldr	w10, [sp, #14460]
	ldr	w11, [sp, #14456]
	cmp	w10, w11
	b.hs	LBB1_59
; %bb.58:
	ldr	w10, [sp, #14460]
	b	LBB1_60
LBB1_59:
	ldr	w10, [sp, #14456]
LBB1_60:
	str	w10, [sp, #14464]
	b	LBB1_62
LBB1_61:
	ldr	w10, [sp, #14456]
	str	w10, [sp, #14464]
LBB1_62:                                ; %propagateFloat32NaN.exit397
	ldr	w10, [sp, #14464]
	str	w10, [sp, #14188]
	b	LBB1_122
LBB1_63:
	ldr	w10, [sp, #14164]
	ldr	w11, [sp, #14152]
	orr	w10, w10, w11
	cbnz	w10, LBB1_65
; %bb.64:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #14436]
	ldr	w10, [sp, #14436]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #14188]
	b	LBB1_122
LBB1_65:
	ldr	w10, [sp, #14168]
	str	w10, [sp, #14432]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #14428]
	str	wzr, [sp, #14424]
	ldr	w10, [sp, #14432]
	ldr	w11, [sp, #14428]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #14424]
	add	w10, w10, w11
	str	w10, [sp, #14188]
	b	LBB1_122
LBB1_66:
	ldr	w10, [sp, #14164]
	cbnz	w10, LBB1_74
; %bb.67:
	ldr	w10, [sp, #14152]
	cbnz	w10, LBB1_69
; %bb.68:
	ldr	w10, [sp, #14168]
	str	w10, [sp, #14420]
	str	wzr, [sp, #14416]
	str	wzr, [sp, #14412]
	ldr	w10, [sp, #14420]
	ldr	w11, [sp, #14416]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #14412]
	add	w10, w10, w11
	str	w10, [sp, #14188]
	b	LBB1_122
LBB1_69:
	ldr	w10, [sp, #14152]
	str	w10, [sp, #14400]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1876
	str	x10, [x9, #5528]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1864
	str	x10, [x9, #5520]
	ldr	w10, [sp, #14400]
	str	w10, [sp, #14408]
	str	wzr, [sp, #14404]
	ldr	w10, [sp, #14408]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_71
; %bb.70:
	ldr	w10, [sp, #14404]
	add	w10, w10, #16
	str	w10, [sp, #14404]
	ldr	w10, [sp, #14408]
	lsl	w10, w10, #16
	str	w10, [sp, #14408]
LBB1_71:
	ldr	w10, [sp, #14408]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_73
; %bb.72:
	ldr	w10, [sp, #14404]
	add	w10, w10, #8
	str	w10, [sp, #14404]
	ldr	w10, [sp, #14408]
	lsl	w10, w10, #8
	str	w10, [sp, #14408]
LBB1_73:                                ; %countLeadingZeros32.exit396
	ldr	w10, [sp, #14408]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #14404]
	add	w10, w11, w10
	str	w10, [sp, #14404]
	ldr	w10, [sp, #14404]
	sub	w10, w10, #8
	str	w10, [sp, #14380]
	ldr	w10, [sp, #14400]
	ldr	w11, [sp, #14380]
	lsl	w10, w10, w11
	ldr	x11, [x9, #5520]
	str	w10, [x11]
	ldr	w10, [sp, #14380]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #5528]
	str	w10, [x11]
LBB1_74:
	ldr	w10, [sp, #14160]
	cbnz	w10, LBB1_82
; %bb.75:
	ldr	w10, [sp, #14148]
	cbnz	w10, LBB1_77
; %bb.76:
	ldr	w10, [sp, #14168]
	str	w10, [sp, #14376]
	str	wzr, [sp, #14372]
	str	wzr, [sp, #14368]
	ldr	w10, [sp, #14376]
	ldr	w11, [sp, #14372]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #14368]
	add	w10, w10, w11
	str	w10, [sp, #14188]
	b	LBB1_122
LBB1_77:
	ldr	w10, [sp, #14148]
	str	w10, [sp, #14356]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1872
	str	x10, [x9, #5480]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1860
	str	x10, [x9, #5472]
	ldr	w10, [sp, #14356]
	str	w10, [sp, #14364]
	str	wzr, [sp, #14360]
	ldr	w10, [sp, #14364]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_79
; %bb.78:
	ldr	w10, [sp, #14360]
	add	w10, w10, #16
	str	w10, [sp, #14360]
	ldr	w10, [sp, #14364]
	lsl	w10, w10, #16
	str	w10, [sp, #14364]
LBB1_79:
	ldr	w10, [sp, #14364]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_81
; %bb.80:
	ldr	w10, [sp, #14360]
	add	w10, w10, #8
	str	w10, [sp, #14360]
	ldr	w10, [sp, #14364]
	lsl	w10, w10, #8
	str	w10, [sp, #14364]
LBB1_81:                                ; %countLeadingZeros32.exit395
	ldr	w10, [sp, #14364]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #14360]
	add	w10, w11, w10
	str	w10, [sp, #14360]
	ldr	w10, [sp, #14360]
	sub	w10, w10, #8
	str	w10, [sp, #14332]
	ldr	w10, [sp, #14356]
	ldr	w11, [sp, #14332]
	lsl	w10, w10, w11
	ldr	x11, [x9, #5472]
	str	w10, [x11]
	ldr	w10, [sp, #14332]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #5480]
	str	w10, [x11]
LBB1_82:
	ldr	w10, [sp, #14164]
	ldr	w11, [sp, #14160]
	add	w10, w10, w11
	sub	w10, w10, #127
	str	w10, [sp, #14156]
	ldr	w10, [sp, #14152]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #7
	str	w10, [sp, #14152]
	ldr	w10, [sp, #14148]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #8
	str	w10, [sp, #14148]
	ldr	w10, [sp, #14152]
	ldr	w11, [sp, #14148]
	str	w10, [sp, #14328]
	str	w11, [sp, #14324]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1856
	str	x10, [x9, #5448]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1852
	str	x10, [x9, #5440]
	ldr	w10, [sp, #14328]
	strh	w10, [x9, #5436]
	ldr	w10, [sp, #14328]
	lsr	w10, w10, #16
	strh	w10, [x9, #5438]
	ldr	w10, [sp, #14324]
	strh	w10, [x9, #5432]
	ldr	w10, [sp, #14324]
	lsr	w10, w10, #16
	strh	w10, [x9, #5434]
	ldrh	w10, [x9, #5436]
	ldrh	w11, [x9, #5432]
	mul	w10, w10, w11
	str	w10, [sp, #14280]
	ldrh	w10, [x9, #5436]
	ldrh	w11, [x9, #5434]
	mul	w10, w10, w11
	str	w10, [sp, #14288]
	ldrh	w10, [x9, #5438]
	ldrh	w11, [x9, #5432]
	mul	w10, w10, w11
	str	w10, [sp, #14284]
	ldrh	w10, [x9, #5438]
	ldrh	w11, [x9, #5434]
	mul	w10, w10, w11
	str	w10, [sp, #14292]
	ldr	w10, [sp, #14284]
	ldr	w11, [sp, #14288]
	add	w10, w11, w10
	str	w10, [sp, #14288]
	ldr	w10, [sp, #14288]
	ldr	w11, [sp, #14284]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #14288]
	lsr	w11, w11, #16
	add	w10, w11, w10, lsl #16
	ldr	w11, [sp, #14292]
	add	w10, w11, w10
	str	w10, [sp, #14292]
	ldr	w10, [sp, #14288]
	lsl	w10, w10, #16
	str	w10, [sp, #14288]
	ldr	w10, [sp, #14288]
	ldr	w11, [sp, #14280]
	add	w10, w11, w10
	str	w10, [sp, #14280]
	ldr	w10, [sp, #14280]
	ldr	w11, [sp, #14288]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #14292]
	add	w10, w11, w10
	str	w10, [sp, #14292]
	ldr	w10, [sp, #14280]
	ldr	x11, [x9, #5440]
	str	w10, [x11]
	ldr	w10, [sp, #14292]
	ldr	x11, [x9, #5448]
	str	w10, [x11]
	ldr	w10, [sp, #14140]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	ldr	w11, [sp, #14144]
	orr	w10, w11, w10
	str	w10, [sp, #14144]
	ldr	w10, [sp, #14144]
	cmp	wzr, w10, lsl #1
	b.gt	LBB1_84
; %bb.83:
	ldr	w10, [sp, #14144]
	lsl	w10, w10, #1
	str	w10, [sp, #14144]
	ldr	w10, [sp, #14156]
	sub	w10, w10, #1
	str	w10, [sp, #14156]
LBB1_84:
	ldr	w10, [sp, #14168]
	ldr	w11, [sp, #14156]
	ldr	w12, [sp, #14144]
	str	w10, [sp, #14220]
	str	w11, [sp, #14216]
	str	w12, [sp, #14212]
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	str	w10, [sp, #14208]
	ldr	w10, [sp, #14208]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #14204]
	mov	w10, #64                        ; =0x40
	str	w10, [sp, #14200]
	ldr	w10, [sp, #14204]
	cbnz	w10, LBB1_96
; %bb.85:
	ldr	w10, [sp, #14208]
	cmp	w10, #1
	b.ne	LBB1_87
; %bb.86:
	str	wzr, [sp, #14200]
	b	LBB1_95
LBB1_87:
	mov	w10, #127                       ; =0x7f
	str	w10, [sp, #14200]
	ldr	w10, [sp, #14220]
	cbz	w10, LBB1_91
; %bb.88:
	ldr	w10, [sp, #14208]
	cmp	w10, #3
	b.ne	LBB1_90
; %bb.89:
	str	wzr, [sp, #14200]
LBB1_90:
	b	LBB1_94
LBB1_91:
	ldr	w10, [sp, #14208]
	cmp	w10, #2
	b.ne	LBB1_93
; %bb.92:
	str	wzr, [sp, #14200]
LBB1_93:
	b	LBB1_94
LBB1_94:
	b	LBB1_95
LBB1_95:
	b	LBB1_96
LBB1_96:
	ldr	w10, [sp, #14212]
	and	w10, w10, #0x7f
	str	w10, [sp, #14196]
	ldr	w10, [sp, #14216]
	uxth	w10, w10
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.gt	LBB1_116
; %bb.97:
	ldr	w10, [sp, #14216]
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.lt	LBB1_100
; %bb.98:
	ldr	w10, [sp, #14216]
	cmp	w10, #253
	b.ne	LBB1_101
; %bb.99:
	ldr	w10, [sp, #14212]
	ldr	w11, [sp, #14200]
	add	w10, w10, w11
	tbz	w10, #31, LBB1_101
LBB1_100:
	mov	w10, #5                         ; =0x5
	str	w10, [sp, #14276]
	ldr	w10, [sp, #14276]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #14220]
	str	w10, [sp, #14272]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #14268]
	str	wzr, [sp, #14264]
	ldr	w10, [sp, #14272]
	ldr	w11, [sp, #14268]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #14264]
	add	w10, w10, w11
	ldr	w11, [sp, #14200]
	cmp	w11, #0
	cset	w11, eq
	and	w11, w11, #0x1
	sub	w10, w10, w11
	str	w10, [sp, #14224]
	b	LBB1_121
LBB1_101:
	ldr	w10, [sp, #14216]
	tbz	w10, #31, LBB1_115
; %bb.102:
	adrp	x10, l_movlite_inline_float_detect_tininess@PAGE
	add	x10, x10, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w11, [x10]
	mov	w10, #1                         ; =0x1
	cmp	w11, #1
	b.eq	LBB1_105
; %bb.103:
	ldr	w11, [sp, #14216]
	mov	w10, #1                         ; =0x1
	cmn	w11, #1
	b.lt	LBB1_105
; %bb.104:
	ldr	w10, [sp, #14212]
	ldr	w11, [sp, #14200]
	add	w10, w10, w11
	mov	w11, #-2147483648               ; =0x80000000
	cmp	w10, w11
	cset	w10, lo
LBB1_105:
	and	w10, w10, #0x1
	str	w10, [sp, #14192]
	ldr	w10, [sp, #14212]
	ldr	w11, [sp, #14216]
	neg	w11, w11
	str	w10, [sp, #14260]
	str	w11, [sp, #14256]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1924
	str	x10, [x9, #5384]
	ldr	w10, [sp, #14256]
	cbnz	w10, LBB1_107
; %bb.106:
	ldr	w10, [sp, #14260]
	str	w10, [sp, #14244]
	b	LBB1_111
LBB1_107:
	ldr	w10, [sp, #14256]
	cmp	w10, #32
	b.ge	LBB1_109
; %bb.108:
	ldr	w10, [sp, #14260]
	ldr	w11, [sp, #14256]
	lsr	w10, w10, w11
	ldr	w11, [sp, #14260]
	ldr	w12, [sp, #14256]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #14244]
	b	LBB1_110
LBB1_109:
	ldr	w10, [sp, #14260]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #14244]
LBB1_110:
	b	LBB1_111
LBB1_111:                               ; %shift32RightJamming.exit394
	ldr	w10, [sp, #14244]
	ldr	x11, [x9, #5384]
	str	w10, [x11]
	str	wzr, [sp, #14216]
	ldr	w10, [sp, #14212]
	and	w10, w10, #0x7f
	str	w10, [sp, #14196]
	ldr	w10, [sp, #14192]
	cbz	w10, LBB1_114
; %bb.112:
	ldr	w10, [sp, #14196]
	cbz	w10, LBB1_114
; %bb.113:
	mov	w10, #2                         ; =0x2
	str	w10, [sp, #14240]
	ldr	w10, [sp, #14240]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_114:
	b	LBB1_115
LBB1_115:
	b	LBB1_116
LBB1_116:
	ldr	w10, [sp, #14196]
	cbz	w10, LBB1_118
; %bb.117:
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w10, w10, #0x1
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_118:
	ldr	w10, [sp, #14212]
	ldr	w11, [sp, #14200]
	add	w10, w10, w11
	lsr	w10, w10, #7
	str	w10, [sp, #14212]
	ldr	w10, [sp, #14196]
	eor	w10, w10, #0x40
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	ldr	w11, [sp, #14204]
	and	w10, w10, w11
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #14212]
	and	w10, w11, w10
	str	w10, [sp, #14212]
	ldr	w10, [sp, #14212]
	cbnz	w10, LBB1_120
; %bb.119:
	str	wzr, [sp, #14216]
LBB1_120:
	ldr	w10, [sp, #14220]
	ldr	w11, [sp, #14216]
	ldr	w12, [sp, #14212]
	str	w10, [sp, #14236]
	str	w11, [sp, #14232]
	str	w12, [sp, #14228]
	ldr	w10, [sp, #14236]
	ldr	w11, [sp, #14232]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #14228]
	add	w10, w10, w11
	str	w10, [sp, #14224]
LBB1_121:                               ; %roundAndPackFloat32.exit393
	ldr	w10, [sp, #14224]
	str	w10, [sp, #14188]
LBB1_122:                               ; %float32_mul.exit392
	ldr	w10, [sp, #14188]
	fmov	s0, w10
	str	s0, [sp, #48]
	ldr	s0, [sp, #48]
	ldr	s1, [sp, #48]
	fmov	w10, s0
	fmov	w11, s1
	str	w10, [sp, #13744]
	str	w11, [sp, #13740]
	ldr	w10, [sp, #13744]
	str	w10, [sp, #14136]
	ldr	w10, [sp, #14136]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #13712]
	ldr	w10, [sp, #13744]
	str	w10, [sp, #14132]
	ldr	w10, [sp, #14132]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #13724]
	ldr	w10, [sp, #13744]
	str	w10, [sp, #14128]
	ldr	w10, [sp, #14128]
	lsr	w10, w10, #31
	str	w10, [sp, #13736]
	ldr	w10, [sp, #13740]
	str	w10, [sp, #14124]
	ldr	w10, [sp, #14124]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #13708]
	ldr	w10, [sp, #13740]
	str	w10, [sp, #14120]
	ldr	w10, [sp, #14120]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #13720]
	ldr	w10, [sp, #13740]
	str	w10, [sp, #14116]
	ldr	w10, [sp, #14116]
	lsr	w10, w10, #31
	str	w10, [sp, #13732]
	ldr	w10, [sp, #13736]
	ldr	w11, [sp, #13732]
	eor	w10, w10, w11
	str	w10, [sp, #13728]
	ldr	w10, [sp, #13724]
	cmp	w10, #255
	b.ne	LBB1_156
; %bb.123:
	ldr	w10, [sp, #13712]
	cbnz	w10, LBB1_126
; %bb.124:
	ldr	w10, [sp, #13720]
	cmp	w10, #255
	b.ne	LBB1_153
; %bb.125:
	ldr	w10, [sp, #13708]
	cbz	w10, LBB1_153
LBB1_126:
	ldr	w10, [sp, #13744]
	ldr	w11, [sp, #13740]
	str	w10, [sp, #14088]
	str	w11, [sp, #14084]
	ldr	w10, [sp, #14088]
	str	w10, [sp, #14112]
	ldr	w10, [sp, #14112]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #14080]
	ldr	w10, [sp, #14088]
	str	w10, [sp, #14108]
	ldr	w10, [sp, #14108]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_128
; %bb.127:
	ldr	w10, [sp, #14108]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_128:                               ; %float32_is_signaling_nan.exit391
	and	w10, w10, #0x1
	str	w10, [sp, #14076]
	ldr	w10, [sp, #14084]
	str	w10, [sp, #14104]
	ldr	w10, [sp, #14104]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #14072]
	ldr	w10, [sp, #14084]
	str	w10, [sp, #14100]
	ldr	w10, [sp, #14100]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_130
; %bb.129:
	ldr	w10, [sp, #14100]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_130:                               ; %float32_is_signaling_nan.exit390
	and	w10, w10, #0x1
	str	w10, [sp, #14068]
	ldr	w10, [sp, #14088]
	orr	w10, w10, #0x400000
	str	w10, [sp, #14088]
	ldr	w10, [sp, #14084]
	orr	w10, w10, #0x400000
	str	w10, [sp, #14084]
	ldr	w10, [sp, #14076]
	ldr	w11, [sp, #14068]
	orr	w10, w10, w11
	cbz	w10, LBB1_132
; %bb.131:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #14096]
	ldr	w10, [sp, #14096]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_132:
	ldr	w10, [sp, #14076]
	cbz	w10, LBB1_139
; %bb.133:
	ldr	w10, [sp, #14068]
	cbz	w10, LBB1_135
; %bb.134:
	b	LBB1_143
LBB1_135:
	ldr	w10, [sp, #14072]
	cbz	w10, LBB1_137
; %bb.136:
	ldr	w10, [sp, #14084]
	b	LBB1_138
LBB1_137:
	ldr	w10, [sp, #14088]
LBB1_138:
	str	w10, [sp, #14092]
	b	LBB1_152
LBB1_139:
	ldr	w10, [sp, #14080]
	cbz	w10, LBB1_151
; %bb.140:
	ldr	w10, [sp, #14068]
	ldr	w11, [sp, #14072]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_142
; %bb.141:
	ldr	w10, [sp, #14088]
	str	w10, [sp, #14092]
	b	LBB1_152
LBB1_142:
	b	LBB1_143
LBB1_143:
	ldr	w10, [sp, #14088]
	lsl	w10, w10, #1
	ldr	w11, [sp, #14084]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_145
; %bb.144:
	ldr	w10, [sp, #14084]
	str	w10, [sp, #14092]
	b	LBB1_152
LBB1_145:
	ldr	w10, [sp, #14084]
	lsl	w10, w10, #1
	ldr	w11, [sp, #14088]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_147
; %bb.146:
	ldr	w10, [sp, #14088]
	str	w10, [sp, #14092]
	b	LBB1_152
LBB1_147:
	ldr	w10, [sp, #14088]
	ldr	w11, [sp, #14084]
	cmp	w10, w11
	b.hs	LBB1_149
; %bb.148:
	ldr	w10, [sp, #14088]
	b	LBB1_150
LBB1_149:
	ldr	w10, [sp, #14084]
LBB1_150:
	str	w10, [sp, #14092]
	b	LBB1_152
LBB1_151:
	ldr	w10, [sp, #14084]
	str	w10, [sp, #14092]
LBB1_152:                               ; %propagateFloat32NaN.exit389
	ldr	w10, [sp, #14092]
	str	w10, [sp, #13748]
	b	LBB1_244
LBB1_153:
	ldr	w10, [sp, #13720]
	ldr	w11, [sp, #13708]
	orr	w10, w10, w11
	cbnz	w10, LBB1_155
; %bb.154:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #14064]
	ldr	w10, [sp, #14064]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #13748]
	b	LBB1_244
LBB1_155:
	ldr	w10, [sp, #13728]
	str	w10, [sp, #14060]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #14056]
	str	wzr, [sp, #14052]
	ldr	w10, [sp, #14060]
	ldr	w11, [sp, #14056]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #14052]
	add	w10, w10, w11
	str	w10, [sp, #13748]
	b	LBB1_244
LBB1_156:
	ldr	w10, [sp, #13720]
	cmp	w10, #255
	b.ne	LBB1_188
; %bb.157:
	ldr	w10, [sp, #13708]
	cbz	w10, LBB1_185
; %bb.158:
	ldr	w10, [sp, #13744]
	ldr	w11, [sp, #13740]
	str	w10, [sp, #14024]
	str	w11, [sp, #14020]
	ldr	w10, [sp, #14024]
	str	w10, [sp, #14048]
	ldr	w10, [sp, #14048]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #14016]
	ldr	w10, [sp, #14024]
	str	w10, [sp, #14044]
	ldr	w10, [sp, #14044]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_160
; %bb.159:
	ldr	w10, [sp, #14044]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_160:                               ; %float32_is_signaling_nan.exit388
	and	w10, w10, #0x1
	str	w10, [sp, #14012]
	ldr	w10, [sp, #14020]
	str	w10, [sp, #14040]
	ldr	w10, [sp, #14040]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #14008]
	ldr	w10, [sp, #14020]
	str	w10, [sp, #14036]
	ldr	w10, [sp, #14036]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_162
; %bb.161:
	ldr	w10, [sp, #14036]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_162:                               ; %float32_is_signaling_nan.exit387
	and	w10, w10, #0x1
	str	w10, [sp, #14004]
	ldr	w10, [sp, #14024]
	orr	w10, w10, #0x400000
	str	w10, [sp, #14024]
	ldr	w10, [sp, #14020]
	orr	w10, w10, #0x400000
	str	w10, [sp, #14020]
	ldr	w10, [sp, #14012]
	ldr	w11, [sp, #14004]
	orr	w10, w10, w11
	cbz	w10, LBB1_164
; %bb.163:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #14032]
	ldr	w10, [sp, #14032]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_164:
	ldr	w10, [sp, #14012]
	cbz	w10, LBB1_171
; %bb.165:
	ldr	w10, [sp, #14004]
	cbz	w10, LBB1_167
; %bb.166:
	b	LBB1_175
LBB1_167:
	ldr	w10, [sp, #14008]
	cbz	w10, LBB1_169
; %bb.168:
	ldr	w10, [sp, #14020]
	b	LBB1_170
LBB1_169:
	ldr	w10, [sp, #14024]
LBB1_170:
	str	w10, [sp, #14028]
	b	LBB1_184
LBB1_171:
	ldr	w10, [sp, #14016]
	cbz	w10, LBB1_183
; %bb.172:
	ldr	w10, [sp, #14004]
	ldr	w11, [sp, #14008]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_174
; %bb.173:
	ldr	w10, [sp, #14024]
	str	w10, [sp, #14028]
	b	LBB1_184
LBB1_174:
	b	LBB1_175
LBB1_175:
	ldr	w10, [sp, #14024]
	lsl	w10, w10, #1
	ldr	w11, [sp, #14020]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_177
; %bb.176:
	ldr	w10, [sp, #14020]
	str	w10, [sp, #14028]
	b	LBB1_184
LBB1_177:
	ldr	w10, [sp, #14020]
	lsl	w10, w10, #1
	ldr	w11, [sp, #14024]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_179
; %bb.178:
	ldr	w10, [sp, #14024]
	str	w10, [sp, #14028]
	b	LBB1_184
LBB1_179:
	ldr	w10, [sp, #14024]
	ldr	w11, [sp, #14020]
	cmp	w10, w11
	b.hs	LBB1_181
; %bb.180:
	ldr	w10, [sp, #14024]
	b	LBB1_182
LBB1_181:
	ldr	w10, [sp, #14020]
LBB1_182:
	str	w10, [sp, #14028]
	b	LBB1_184
LBB1_183:
	ldr	w10, [sp, #14020]
	str	w10, [sp, #14028]
LBB1_184:                               ; %propagateFloat32NaN.exit386
	ldr	w10, [sp, #14028]
	str	w10, [sp, #13748]
	b	LBB1_244
LBB1_185:
	ldr	w10, [sp, #13724]
	ldr	w11, [sp, #13712]
	orr	w10, w10, w11
	cbnz	w10, LBB1_187
; %bb.186:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #14000]
	ldr	w10, [sp, #14000]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #13748]
	b	LBB1_244
LBB1_187:
	ldr	w10, [sp, #13728]
	str	w10, [sp, #13996]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #13992]
	str	wzr, [sp, #13988]
	ldr	w10, [sp, #13996]
	ldr	w11, [sp, #13992]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #13988]
	add	w10, w10, w11
	str	w10, [sp, #13748]
	b	LBB1_244
LBB1_188:
	ldr	w10, [sp, #13724]
	cbnz	w10, LBB1_196
; %bb.189:
	ldr	w10, [sp, #13712]
	cbnz	w10, LBB1_191
; %bb.190:
	ldr	w10, [sp, #13728]
	str	w10, [sp, #13984]
	str	wzr, [sp, #13980]
	str	wzr, [sp, #13976]
	ldr	w10, [sp, #13984]
	ldr	w11, [sp, #13980]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #13976]
	add	w10, w10, w11
	str	w10, [sp, #13748]
	b	LBB1_244
LBB1_191:
	ldr	w10, [sp, #13712]
	str	w10, [sp, #13964]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1436
	str	x10, [x9, #5088]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1424
	str	x10, [x9, #5080]
	ldr	w10, [sp, #13964]
	str	w10, [sp, #13972]
	str	wzr, [sp, #13968]
	ldr	w10, [sp, #13972]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_193
; %bb.192:
	ldr	w10, [sp, #13968]
	add	w10, w10, #16
	str	w10, [sp, #13968]
	ldr	w10, [sp, #13972]
	lsl	w10, w10, #16
	str	w10, [sp, #13972]
LBB1_193:
	ldr	w10, [sp, #13972]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_195
; %bb.194:
	ldr	w10, [sp, #13968]
	add	w10, w10, #8
	str	w10, [sp, #13968]
	ldr	w10, [sp, #13972]
	lsl	w10, w10, #8
	str	w10, [sp, #13972]
LBB1_195:                               ; %countLeadingZeros32.exit385
	ldr	w10, [sp, #13972]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #13968]
	add	w10, w11, w10
	str	w10, [sp, #13968]
	ldr	w10, [sp, #13968]
	sub	w10, w10, #8
	str	w10, [sp, #13940]
	ldr	w10, [sp, #13964]
	ldr	w11, [sp, #13940]
	lsl	w10, w10, w11
	ldr	x11, [x9, #5080]
	str	w10, [x11]
	ldr	w10, [sp, #13940]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #5088]
	str	w10, [x11]
LBB1_196:
	ldr	w10, [sp, #13720]
	cbnz	w10, LBB1_204
; %bb.197:
	ldr	w10, [sp, #13708]
	cbnz	w10, LBB1_199
; %bb.198:
	ldr	w10, [sp, #13728]
	str	w10, [sp, #13936]
	str	wzr, [sp, #13932]
	str	wzr, [sp, #13928]
	ldr	w10, [sp, #13936]
	ldr	w11, [sp, #13932]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #13928]
	add	w10, w10, w11
	str	w10, [sp, #13748]
	b	LBB1_244
LBB1_199:
	ldr	w10, [sp, #13708]
	str	w10, [sp, #13916]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1432
	str	x10, [x9, #5040]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1420
	str	x10, [x9, #5032]
	ldr	w10, [sp, #13916]
	str	w10, [sp, #13924]
	str	wzr, [sp, #13920]
	ldr	w10, [sp, #13924]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_201
; %bb.200:
	ldr	w10, [sp, #13920]
	add	w10, w10, #16
	str	w10, [sp, #13920]
	ldr	w10, [sp, #13924]
	lsl	w10, w10, #16
	str	w10, [sp, #13924]
LBB1_201:
	ldr	w10, [sp, #13924]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_203
; %bb.202:
	ldr	w10, [sp, #13920]
	add	w10, w10, #8
	str	w10, [sp, #13920]
	ldr	w10, [sp, #13924]
	lsl	w10, w10, #8
	str	w10, [sp, #13924]
LBB1_203:                               ; %countLeadingZeros32.exit384
	ldr	w10, [sp, #13924]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #13920]
	add	w10, w11, w10
	str	w10, [sp, #13920]
	ldr	w10, [sp, #13920]
	sub	w10, w10, #8
	str	w10, [sp, #13892]
	ldr	w10, [sp, #13916]
	ldr	w11, [sp, #13892]
	lsl	w10, w10, w11
	ldr	x11, [x9, #5032]
	str	w10, [x11]
	ldr	w10, [sp, #13892]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #5040]
	str	w10, [x11]
LBB1_204:
	ldr	w10, [sp, #13724]
	ldr	w11, [sp, #13720]
	add	w10, w10, w11
	sub	w10, w10, #127
	str	w10, [sp, #13716]
	ldr	w10, [sp, #13712]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #7
	str	w10, [sp, #13712]
	ldr	w10, [sp, #13708]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #8
	str	w10, [sp, #13708]
	ldr	w10, [sp, #13712]
	ldr	w11, [sp, #13708]
	str	w10, [sp, #13888]
	str	w11, [sp, #13884]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1416
	str	x10, [x9, #5008]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1412
	str	x10, [x9, #5000]
	ldr	w10, [sp, #13888]
	strh	w10, [x9, #4996]
	ldr	w10, [sp, #13888]
	lsr	w10, w10, #16
	strh	w10, [x9, #4998]
	ldr	w10, [sp, #13884]
	strh	w10, [x9, #4992]
	ldr	w10, [sp, #13884]
	lsr	w10, w10, #16
	strh	w10, [x9, #4994]
	ldrh	w10, [x9, #4996]
	ldrh	w11, [x9, #4992]
	mul	w10, w10, w11
	str	w10, [sp, #13840]
	ldrh	w10, [x9, #4996]
	ldrh	w11, [x9, #4994]
	mul	w10, w10, w11
	str	w10, [sp, #13848]
	ldrh	w10, [x9, #4998]
	ldrh	w11, [x9, #4992]
	mul	w10, w10, w11
	str	w10, [sp, #13844]
	ldrh	w10, [x9, #4998]
	ldrh	w11, [x9, #4994]
	mul	w10, w10, w11
	str	w10, [sp, #13852]
	ldr	w10, [sp, #13844]
	ldr	w11, [sp, #13848]
	add	w10, w11, w10
	str	w10, [sp, #13848]
	ldr	w10, [sp, #13848]
	ldr	w11, [sp, #13844]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #13848]
	lsr	w11, w11, #16
	add	w10, w11, w10, lsl #16
	ldr	w11, [sp, #13852]
	add	w10, w11, w10
	str	w10, [sp, #13852]
	ldr	w10, [sp, #13848]
	lsl	w10, w10, #16
	str	w10, [sp, #13848]
	ldr	w10, [sp, #13848]
	ldr	w11, [sp, #13840]
	add	w10, w11, w10
	str	w10, [sp, #13840]
	ldr	w10, [sp, #13840]
	ldr	w11, [sp, #13848]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #13852]
	add	w10, w11, w10
	str	w10, [sp, #13852]
	ldr	w10, [sp, #13840]
	ldr	x11, [x9, #5000]
	str	w10, [x11]
	ldr	w10, [sp, #13852]
	ldr	x11, [x9, #5008]
	str	w10, [x11]
	ldr	w10, [sp, #13700]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	ldr	w11, [sp, #13704]
	orr	w10, w11, w10
	str	w10, [sp, #13704]
	ldr	w10, [sp, #13704]
	cmp	wzr, w10, lsl #1
	b.gt	LBB1_206
; %bb.205:
	ldr	w10, [sp, #13704]
	lsl	w10, w10, #1
	str	w10, [sp, #13704]
	ldr	w10, [sp, #13716]
	sub	w10, w10, #1
	str	w10, [sp, #13716]
LBB1_206:
	ldr	w10, [sp, #13728]
	ldr	w11, [sp, #13716]
	ldr	w12, [sp, #13704]
	str	w10, [sp, #13780]
	str	w11, [sp, #13776]
	str	w12, [sp, #13772]
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	str	w10, [sp, #13768]
	ldr	w10, [sp, #13768]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #13764]
	mov	w10, #64                        ; =0x40
	str	w10, [sp, #13760]
	ldr	w10, [sp, #13764]
	cbnz	w10, LBB1_218
; %bb.207:
	ldr	w10, [sp, #13768]
	cmp	w10, #1
	b.ne	LBB1_209
; %bb.208:
	str	wzr, [sp, #13760]
	b	LBB1_217
LBB1_209:
	mov	w10, #127                       ; =0x7f
	str	w10, [sp, #13760]
	ldr	w10, [sp, #13780]
	cbz	w10, LBB1_213
; %bb.210:
	ldr	w10, [sp, #13768]
	cmp	w10, #3
	b.ne	LBB1_212
; %bb.211:
	str	wzr, [sp, #13760]
LBB1_212:
	b	LBB1_216
LBB1_213:
	ldr	w10, [sp, #13768]
	cmp	w10, #2
	b.ne	LBB1_215
; %bb.214:
	str	wzr, [sp, #13760]
LBB1_215:
	b	LBB1_216
LBB1_216:
	b	LBB1_217
LBB1_217:
	b	LBB1_218
LBB1_218:
	ldr	w10, [sp, #13772]
	and	w10, w10, #0x7f
	str	w10, [sp, #13756]
	ldr	w10, [sp, #13776]
	uxth	w10, w10
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.gt	LBB1_238
; %bb.219:
	ldr	w10, [sp, #13776]
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.lt	LBB1_222
; %bb.220:
	ldr	w10, [sp, #13776]
	cmp	w10, #253
	b.ne	LBB1_223
; %bb.221:
	ldr	w10, [sp, #13772]
	ldr	w11, [sp, #13760]
	add	w10, w10, w11
	tbz	w10, #31, LBB1_223
LBB1_222:
	mov	w10, #5                         ; =0x5
	str	w10, [sp, #13836]
	ldr	w10, [sp, #13836]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #13780]
	str	w10, [sp, #13832]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #13828]
	str	wzr, [sp, #13824]
	ldr	w10, [sp, #13832]
	ldr	w11, [sp, #13828]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #13824]
	add	w10, w10, w11
	ldr	w11, [sp, #13760]
	cmp	w11, #0
	cset	w11, eq
	and	w11, w11, #0x1
	sub	w10, w10, w11
	str	w10, [sp, #13784]
	b	LBB1_243
LBB1_223:
	ldr	w10, [sp, #13776]
	tbz	w10, #31, LBB1_237
; %bb.224:
	adrp	x10, l_movlite_inline_float_detect_tininess@PAGE
	add	x10, x10, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w11, [x10]
	mov	w10, #1                         ; =0x1
	cmp	w11, #1
	b.eq	LBB1_227
; %bb.225:
	ldr	w11, [sp, #13776]
	mov	w10, #1                         ; =0x1
	cmn	w11, #1
	b.lt	LBB1_227
; %bb.226:
	ldr	w10, [sp, #13772]
	ldr	w11, [sp, #13760]
	add	w10, w10, w11
	mov	w11, #-2147483648               ; =0x80000000
	cmp	w10, w11
	cset	w10, lo
LBB1_227:
	and	w10, w10, #0x1
	str	w10, [sp, #13752]
	ldr	w10, [sp, #13772]
	ldr	w11, [sp, #13776]
	neg	w11, w11
	str	w10, [sp, #13820]
	str	w11, [sp, #13816]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #1484
	str	x10, [x9, #4944]
	ldr	w10, [sp, #13816]
	cbnz	w10, LBB1_229
; %bb.228:
	ldr	w10, [sp, #13820]
	str	w10, [sp, #13804]
	b	LBB1_233
LBB1_229:
	ldr	w10, [sp, #13816]
	cmp	w10, #32
	b.ge	LBB1_231
; %bb.230:
	ldr	w10, [sp, #13820]
	ldr	w11, [sp, #13816]
	lsr	w10, w10, w11
	ldr	w11, [sp, #13820]
	ldr	w12, [sp, #13816]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #13804]
	b	LBB1_232
LBB1_231:
	ldr	w10, [sp, #13820]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #13804]
LBB1_232:
	b	LBB1_233
LBB1_233:                               ; %shift32RightJamming.exit383
	ldr	w10, [sp, #13804]
	ldr	x11, [x9, #4944]
	str	w10, [x11]
	str	wzr, [sp, #13776]
	ldr	w10, [sp, #13772]
	and	w10, w10, #0x7f
	str	w10, [sp, #13756]
	ldr	w10, [sp, #13752]
	cbz	w10, LBB1_236
; %bb.234:
	ldr	w10, [sp, #13756]
	cbz	w10, LBB1_236
; %bb.235:
	mov	w10, #2                         ; =0x2
	str	w10, [sp, #13800]
	ldr	w10, [sp, #13800]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_236:
	b	LBB1_237
LBB1_237:
	b	LBB1_238
LBB1_238:
	ldr	w10, [sp, #13756]
	cbz	w10, LBB1_240
; %bb.239:
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w10, w10, #0x1
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_240:
	ldr	w10, [sp, #13772]
	ldr	w11, [sp, #13760]
	add	w10, w10, w11
	lsr	w10, w10, #7
	str	w10, [sp, #13772]
	ldr	w10, [sp, #13756]
	eor	w10, w10, #0x40
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	ldr	w11, [sp, #13764]
	and	w10, w10, w11
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #13772]
	and	w10, w11, w10
	str	w10, [sp, #13772]
	ldr	w10, [sp, #13772]
	cbnz	w10, LBB1_242
; %bb.241:
	str	wzr, [sp, #13776]
LBB1_242:
	ldr	w10, [sp, #13780]
	ldr	w11, [sp, #13776]
	ldr	w12, [sp, #13772]
	str	w10, [sp, #13796]
	str	w11, [sp, #13792]
	str	w12, [sp, #13788]
	ldr	w10, [sp, #13796]
	ldr	w11, [sp, #13792]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #13788]
	add	w10, w10, w11
	str	w10, [sp, #13784]
LBB1_243:                               ; %roundAndPackFloat32.exit382
	ldr	w10, [sp, #13784]
	str	w10, [sp, #13748]
LBB1_244:                               ; %float32_mul.exit381
	ldr	w10, [sp, #13748]
	fmov	s0, w10
	str	s0, [sp, #44]
	ldr	s0, [sp, #52]
	ldr	s1, [sp, #48]
	fmov	w10, s1
	str	w10, [sp, #13024]
	mov	w10, #1086324736                ; =0x40c00000
	str	w10, [sp, #13020]
	ldr	w10, [sp, #13024]
	str	w10, [sp, #13696]
	ldr	w10, [sp, #13696]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #12992]
	ldr	w10, [sp, #13024]
	str	w10, [sp, #13692]
	ldr	w10, [sp, #13692]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #13004]
	ldr	w10, [sp, #13024]
	str	w10, [sp, #13688]
	ldr	w10, [sp, #13688]
	lsr	w10, w10, #31
	str	w10, [sp, #13016]
	ldr	w10, [sp, #13020]
	str	w10, [sp, #13684]
	ldr	w10, [sp, #13684]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #12988]
	ldr	w10, [sp, #13020]
	str	w10, [sp, #13680]
	ldr	w10, [sp, #13680]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #13000]
	ldr	w10, [sp, #13020]
	str	w10, [sp, #13676]
	ldr	w10, [sp, #13676]
	lsr	w10, w10, #31
	str	w10, [sp, #13012]
	ldr	w10, [sp, #13016]
	ldr	w11, [sp, #13012]
	eor	w10, w10, w11
	str	w10, [sp, #13008]
	ldr	w10, [sp, #13004]
	cmp	w10, #255
	b.ne	LBB1_304
; %bb.245:
	ldr	w10, [sp, #12992]
	cbz	w10, LBB1_273
; %bb.246:
	ldr	w10, [sp, #13024]
	ldr	w11, [sp, #13020]
	str	w10, [sp, #13648]
	str	w11, [sp, #13644]
	ldr	w10, [sp, #13648]
	str	w10, [sp, #13672]
	ldr	w10, [sp, #13672]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #13640]
	ldr	w10, [sp, #13648]
	str	w10, [sp, #13668]
	ldr	w10, [sp, #13668]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_248
; %bb.247:
	ldr	w10, [sp, #13668]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_248:                               ; %float32_is_signaling_nan.exit380
	and	w10, w10, #0x1
	str	w10, [sp, #13636]
	ldr	w10, [sp, #13644]
	str	w10, [sp, #13664]
	ldr	w10, [sp, #13664]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #13632]
	ldr	w10, [sp, #13644]
	str	w10, [sp, #13660]
	ldr	w10, [sp, #13660]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_250
; %bb.249:
	ldr	w10, [sp, #13660]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_250:                               ; %float32_is_signaling_nan.exit379
	and	w10, w10, #0x1
	str	w10, [sp, #13628]
	ldr	w10, [sp, #13648]
	orr	w10, w10, #0x400000
	str	w10, [sp, #13648]
	ldr	w10, [sp, #13644]
	orr	w10, w10, #0x400000
	str	w10, [sp, #13644]
	ldr	w10, [sp, #13636]
	ldr	w11, [sp, #13628]
	orr	w10, w10, w11
	cbz	w10, LBB1_252
; %bb.251:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #13656]
	ldr	w10, [sp, #13656]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_252:
	ldr	w10, [sp, #13636]
	cbz	w10, LBB1_259
; %bb.253:
	ldr	w10, [sp, #13628]
	cbz	w10, LBB1_255
; %bb.254:
	b	LBB1_263
LBB1_255:
	ldr	w10, [sp, #13632]
	cbz	w10, LBB1_257
; %bb.256:
	ldr	w10, [sp, #13644]
	b	LBB1_258
LBB1_257:
	ldr	w10, [sp, #13648]
LBB1_258:
	str	w10, [sp, #13652]
	b	LBB1_272
LBB1_259:
	ldr	w10, [sp, #13640]
	cbz	w10, LBB1_271
; %bb.260:
	ldr	w10, [sp, #13628]
	ldr	w11, [sp, #13632]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_262
; %bb.261:
	ldr	w10, [sp, #13648]
	str	w10, [sp, #13652]
	b	LBB1_272
LBB1_262:
	b	LBB1_263
LBB1_263:
	ldr	w10, [sp, #13648]
	lsl	w10, w10, #1
	ldr	w11, [sp, #13644]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_265
; %bb.264:
	ldr	w10, [sp, #13644]
	str	w10, [sp, #13652]
	b	LBB1_272
LBB1_265:
	ldr	w10, [sp, #13644]
	lsl	w10, w10, #1
	ldr	w11, [sp, #13648]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_267
; %bb.266:
	ldr	w10, [sp, #13648]
	str	w10, [sp, #13652]
	b	LBB1_272
LBB1_267:
	ldr	w10, [sp, #13648]
	ldr	w11, [sp, #13644]
	cmp	w10, w11
	b.hs	LBB1_269
; %bb.268:
	ldr	w10, [sp, #13648]
	b	LBB1_270
LBB1_269:
	ldr	w10, [sp, #13644]
LBB1_270:
	str	w10, [sp, #13652]
	b	LBB1_272
LBB1_271:
	ldr	w10, [sp, #13644]
	str	w10, [sp, #13652]
LBB1_272:                               ; %propagateFloat32NaN.exit378
	ldr	w10, [sp, #13652]
	str	w10, [sp, #13028]
	b	LBB1_409
LBB1_273:
	ldr	w10, [sp, #13000]
	cmp	w10, #255
	b.ne	LBB1_303
; %bb.274:
	ldr	w10, [sp, #12988]
	cbz	w10, LBB1_302
; %bb.275:
	ldr	w10, [sp, #13024]
	ldr	w11, [sp, #13020]
	str	w10, [sp, #13600]
	str	w11, [sp, #13596]
	ldr	w10, [sp, #13600]
	str	w10, [sp, #13624]
	ldr	w10, [sp, #13624]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #13592]
	ldr	w10, [sp, #13600]
	str	w10, [sp, #13620]
	ldr	w10, [sp, #13620]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_277
; %bb.276:
	ldr	w10, [sp, #13620]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_277:                               ; %float32_is_signaling_nan.exit377
	and	w10, w10, #0x1
	str	w10, [sp, #13588]
	ldr	w10, [sp, #13596]
	str	w10, [sp, #13616]
	ldr	w10, [sp, #13616]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #13584]
	ldr	w10, [sp, #13596]
	str	w10, [sp, #13612]
	ldr	w10, [sp, #13612]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_279
; %bb.278:
	ldr	w10, [sp, #13612]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_279:                               ; %float32_is_signaling_nan.exit376
	and	w10, w10, #0x1
	str	w10, [sp, #13580]
	ldr	w10, [sp, #13600]
	orr	w10, w10, #0x400000
	str	w10, [sp, #13600]
	ldr	w10, [sp, #13596]
	orr	w10, w10, #0x400000
	str	w10, [sp, #13596]
	ldr	w10, [sp, #13588]
	ldr	w11, [sp, #13580]
	orr	w10, w10, w11
	cbz	w10, LBB1_281
; %bb.280:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #13608]
	ldr	w10, [sp, #13608]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_281:
	ldr	w10, [sp, #13588]
	cbz	w10, LBB1_288
; %bb.282:
	ldr	w10, [sp, #13580]
	cbz	w10, LBB1_284
; %bb.283:
	b	LBB1_292
LBB1_284:
	ldr	w10, [sp, #13584]
	cbz	w10, LBB1_286
; %bb.285:
	ldr	w10, [sp, #13596]
	b	LBB1_287
LBB1_286:
	ldr	w10, [sp, #13600]
LBB1_287:
	str	w10, [sp, #13604]
	b	LBB1_301
LBB1_288:
	ldr	w10, [sp, #13592]
	cbz	w10, LBB1_300
; %bb.289:
	ldr	w10, [sp, #13580]
	ldr	w11, [sp, #13584]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_291
; %bb.290:
	ldr	w10, [sp, #13600]
	str	w10, [sp, #13604]
	b	LBB1_301
LBB1_291:
	b	LBB1_292
LBB1_292:
	ldr	w10, [sp, #13600]
	lsl	w10, w10, #1
	ldr	w11, [sp, #13596]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_294
; %bb.293:
	ldr	w10, [sp, #13596]
	str	w10, [sp, #13604]
	b	LBB1_301
LBB1_294:
	ldr	w10, [sp, #13596]
	lsl	w10, w10, #1
	ldr	w11, [sp, #13600]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_296
; %bb.295:
	ldr	w10, [sp, #13600]
	str	w10, [sp, #13604]
	b	LBB1_301
LBB1_296:
	ldr	w10, [sp, #13600]
	ldr	w11, [sp, #13596]
	cmp	w10, w11
	b.hs	LBB1_298
; %bb.297:
	ldr	w10, [sp, #13600]
	b	LBB1_299
LBB1_298:
	ldr	w10, [sp, #13596]
LBB1_299:
	str	w10, [sp, #13604]
	b	LBB1_301
LBB1_300:
	ldr	w10, [sp, #13596]
	str	w10, [sp, #13604]
LBB1_301:                               ; %propagateFloat32NaN.exit375
	ldr	w10, [sp, #13604]
	str	w10, [sp, #13028]
	b	LBB1_409
LBB1_302:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #13576]
	ldr	w10, [sp, #13576]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #13028]
	b	LBB1_409
LBB1_303:
	ldr	w10, [sp, #13008]
	str	w10, [sp, #13572]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #13568]
	str	wzr, [sp, #13564]
	ldr	w10, [sp, #13572]
	ldr	w11, [sp, #13568]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #13564]
	add	w10, w10, w11
	str	w10, [sp, #13028]
	b	LBB1_409
LBB1_304:
	ldr	w10, [sp, #13000]
	cmp	w10, #255
	b.ne	LBB1_334
; %bb.305:
	ldr	w10, [sp, #12988]
	cbz	w10, LBB1_333
; %bb.306:
	ldr	w10, [sp, #13024]
	ldr	w11, [sp, #13020]
	str	w10, [sp, #13536]
	str	w11, [sp, #13532]
	ldr	w10, [sp, #13536]
	str	w10, [sp, #13560]
	ldr	w10, [sp, #13560]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #13528]
	ldr	w10, [sp, #13536]
	str	w10, [sp, #13556]
	ldr	w10, [sp, #13556]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_308
; %bb.307:
	ldr	w10, [sp, #13556]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_308:                               ; %float32_is_signaling_nan.exit374
	and	w10, w10, #0x1
	str	w10, [sp, #13524]
	ldr	w10, [sp, #13532]
	str	w10, [sp, #13552]
	ldr	w10, [sp, #13552]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #13520]
	ldr	w10, [sp, #13532]
	str	w10, [sp, #13548]
	ldr	w10, [sp, #13548]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_310
; %bb.309:
	ldr	w10, [sp, #13548]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_310:                               ; %float32_is_signaling_nan.exit373
	and	w10, w10, #0x1
	str	w10, [sp, #13516]
	ldr	w10, [sp, #13536]
	orr	w10, w10, #0x400000
	str	w10, [sp, #13536]
	ldr	w10, [sp, #13532]
	orr	w10, w10, #0x400000
	str	w10, [sp, #13532]
	ldr	w10, [sp, #13524]
	ldr	w11, [sp, #13516]
	orr	w10, w10, w11
	cbz	w10, LBB1_312
; %bb.311:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #13544]
	ldr	w10, [sp, #13544]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_312:
	ldr	w10, [sp, #13524]
	cbz	w10, LBB1_319
; %bb.313:
	ldr	w10, [sp, #13516]
	cbz	w10, LBB1_315
; %bb.314:
	b	LBB1_323
LBB1_315:
	ldr	w10, [sp, #13520]
	cbz	w10, LBB1_317
; %bb.316:
	ldr	w10, [sp, #13532]
	b	LBB1_318
LBB1_317:
	ldr	w10, [sp, #13536]
LBB1_318:
	str	w10, [sp, #13540]
	b	LBB1_332
LBB1_319:
	ldr	w10, [sp, #13528]
	cbz	w10, LBB1_331
; %bb.320:
	ldr	w10, [sp, #13516]
	ldr	w11, [sp, #13520]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_322
; %bb.321:
	ldr	w10, [sp, #13536]
	str	w10, [sp, #13540]
	b	LBB1_332
LBB1_322:
	b	LBB1_323
LBB1_323:
	ldr	w10, [sp, #13536]
	lsl	w10, w10, #1
	ldr	w11, [sp, #13532]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_325
; %bb.324:
	ldr	w10, [sp, #13532]
	str	w10, [sp, #13540]
	b	LBB1_332
LBB1_325:
	ldr	w10, [sp, #13532]
	lsl	w10, w10, #1
	ldr	w11, [sp, #13536]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_327
; %bb.326:
	ldr	w10, [sp, #13536]
	str	w10, [sp, #13540]
	b	LBB1_332
LBB1_327:
	ldr	w10, [sp, #13536]
	ldr	w11, [sp, #13532]
	cmp	w10, w11
	b.hs	LBB1_329
; %bb.328:
	ldr	w10, [sp, #13536]
	b	LBB1_330
LBB1_329:
	ldr	w10, [sp, #13532]
LBB1_330:
	str	w10, [sp, #13540]
	b	LBB1_332
LBB1_331:
	ldr	w10, [sp, #13532]
	str	w10, [sp, #13540]
LBB1_332:                               ; %propagateFloat32NaN.exit372
	ldr	w10, [sp, #13540]
	str	w10, [sp, #13028]
	b	LBB1_409
LBB1_333:
	ldr	w10, [sp, #13008]
	str	w10, [sp, #13512]
	str	wzr, [sp, #13508]
	str	wzr, [sp, #13504]
	ldr	w10, [sp, #13512]
	ldr	w11, [sp, #13508]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #13504]
	add	w10, w10, w11
	str	w10, [sp, #13028]
	b	LBB1_409
LBB1_334:
	ldr	w10, [sp, #13000]
	cbnz	w10, LBB1_344
; %bb.335:
	ldr	w10, [sp, #12988]
	cbnz	w10, LBB1_339
; %bb.336:
	ldr	w10, [sp, #13004]
	ldr	w11, [sp, #12992]
	orr	w10, w10, w11
	cbnz	w10, LBB1_338
; %bb.337:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #13500]
	ldr	w10, [sp, #13500]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #13028]
	b	LBB1_409
LBB1_338:
	mov	w10, #8                         ; =0x8
	str	w10, [sp, #13496]
	ldr	w10, [sp, #13496]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #13008]
	str	w10, [sp, #13492]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #13488]
	str	wzr, [sp, #13484]
	ldr	w10, [sp, #13492]
	ldr	w11, [sp, #13488]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #13484]
	add	w10, w10, w11
	str	w10, [sp, #13028]
	b	LBB1_409
LBB1_339:
	ldr	w10, [sp, #12988]
	str	w10, [sp, #13472]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #712
	str	x10, [x9, #4600]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #700
	str	x10, [x9, #4592]
	ldr	w10, [sp, #13472]
	str	w10, [sp, #13480]
	str	wzr, [sp, #13476]
	ldr	w10, [sp, #13480]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_341
; %bb.340:
	ldr	w10, [sp, #13476]
	add	w10, w10, #16
	str	w10, [sp, #13476]
	ldr	w10, [sp, #13480]
	lsl	w10, w10, #16
	str	w10, [sp, #13480]
LBB1_341:
	ldr	w10, [sp, #13480]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_343
; %bb.342:
	ldr	w10, [sp, #13476]
	add	w10, w10, #8
	str	w10, [sp, #13476]
	ldr	w10, [sp, #13480]
	lsl	w10, w10, #8
	str	w10, [sp, #13480]
LBB1_343:                               ; %countLeadingZeros32.exit371
	ldr	w10, [sp, #13480]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #13476]
	add	w10, w11, w10
	str	w10, [sp, #13476]
	ldr	w10, [sp, #13476]
	sub	w10, w10, #8
	str	w10, [sp, #13452]
	ldr	w10, [sp, #13472]
	ldr	w11, [sp, #13452]
	lsl	w10, w10, w11
	ldr	x11, [x9, #4592]
	str	w10, [x11]
	ldr	w10, [sp, #13452]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #4600]
	str	w10, [x11]
LBB1_344:
	ldr	w10, [sp, #13004]
	cbnz	w10, LBB1_352
; %bb.345:
	ldr	w10, [sp, #12992]
	cbnz	w10, LBB1_347
; %bb.346:
	ldr	w10, [sp, #13008]
	str	w10, [sp, #13448]
	str	wzr, [sp, #13444]
	str	wzr, [sp, #13440]
	ldr	w10, [sp, #13448]
	ldr	w11, [sp, #13444]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #13440]
	add	w10, w10, w11
	str	w10, [sp, #13028]
	b	LBB1_409
LBB1_347:
	ldr	w10, [sp, #12992]
	str	w10, [sp, #13428]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #716
	str	x10, [x9, #4552]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #704
	str	x10, [x9, #4544]
	ldr	w10, [sp, #13428]
	str	w10, [sp, #13436]
	str	wzr, [sp, #13432]
	ldr	w10, [sp, #13436]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_349
; %bb.348:
	ldr	w10, [sp, #13432]
	add	w10, w10, #16
	str	w10, [sp, #13432]
	ldr	w10, [sp, #13436]
	lsl	w10, w10, #16
	str	w10, [sp, #13436]
LBB1_349:
	ldr	w10, [sp, #13436]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_351
; %bb.350:
	ldr	w10, [sp, #13432]
	add	w10, w10, #8
	str	w10, [sp, #13432]
	ldr	w10, [sp, #13436]
	lsl	w10, w10, #8
	str	w10, [sp, #13436]
LBB1_351:                               ; %countLeadingZeros32.exit370
	ldr	w10, [sp, #13436]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #13432]
	add	w10, w11, w10
	str	w10, [sp, #13432]
	ldr	w10, [sp, #13432]
	sub	w10, w10, #8
	str	w10, [sp, #13404]
	ldr	w10, [sp, #13428]
	ldr	w11, [sp, #13404]
	lsl	w10, w10, w11
	ldr	x11, [x9, #4544]
	str	w10, [x11]
	ldr	w10, [sp, #13404]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #4552]
	str	w10, [x11]
LBB1_352:
	ldr	w10, [sp, #13004]
	ldr	w11, [sp, #13000]
	sub	w10, w10, w11
	add	w10, w10, #125
	str	w10, [sp, #12996]
	ldr	w10, [sp, #12992]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #7
	str	w10, [sp, #12992]
	ldr	w10, [sp, #12988]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #8
	str	w10, [sp, #12988]
	ldr	w10, [sp, #12988]
	ldr	w11, [sp, #12992]
	ldr	w12, [sp, #12992]
	add	w11, w11, w12
	cmp	w10, w11
	b.hi	LBB1_354
; %bb.353:
	ldr	w10, [sp, #12992]
	lsr	w10, w10, #1
	str	w10, [sp, #12992]
	ldr	w10, [sp, #12996]
	add	w10, w10, #1
	str	w10, [sp, #12996]
LBB1_354:
	ldr	w10, [sp, #12992]
	ldr	w11, [sp, #12988]
	str	w10, [sp, #13276]
	str	wzr, [sp, #13272]
	str	w11, [sp, #13268]
	ldr	w10, [sp, #13268]
	ldr	w11, [sp, #13276]
	cmp	w10, w11
	b.hi	LBB1_356
; %bb.355:
	mov	w10, #-1                        ; =0xffffffff
	str	w10, [sp, #13280]
	b	LBB1_366
LBB1_356:
	ldr	w10, [sp, #13268]
	lsr	w10, w10, #16
	str	w10, [sp, #13264]
	ldr	w10, [sp, #13264]
	lsl	w10, w10, #16
	ldr	w11, [sp, #13276]
	cmp	w10, w11
	b.hi	LBB1_358
; %bb.357:
	mov	w10, #-65536                    ; =0xffff0000
	b	LBB1_359
LBB1_358:
	ldr	w10, [sp, #13276]
	ldr	w11, [sp, #13264]
	udiv	w10, w10, w11
	lsl	w10, w10, #16
LBB1_359:
	str	w10, [sp, #13240]
	ldr	w10, [sp, #13268]
	ldr	w11, [sp, #13240]
	str	w10, [sp, #13400]
	str	w11, [sp, #13396]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #960
	str	x10, [x9, #4520]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #956
	str	x10, [x9, #4512]
	ldr	w10, [sp, #13400]
	strh	w10, [x9, #4508]
	ldr	w10, [sp, #13400]
	lsr	w10, w10, #16
	strh	w10, [x9, #4510]
	ldr	w10, [sp, #13396]
	strh	w10, [x9, #4504]
	ldr	w10, [sp, #13396]
	lsr	w10, w10, #16
	strh	w10, [x9, #4506]
	ldrh	w10, [x9, #4508]
	ldrh	w11, [x9, #4504]
	mul	w10, w10, w11
	str	w10, [sp, #13352]
	ldrh	w10, [x9, #4508]
	ldrh	w11, [x9, #4506]
	mul	w10, w10, w11
	str	w10, [sp, #13360]
	ldrh	w10, [x9, #4510]
	ldrh	w11, [x9, #4504]
	mul	w10, w10, w11
	str	w10, [sp, #13356]
	ldrh	w10, [x9, #4510]
	ldrh	w11, [x9, #4506]
	mul	w10, w10, w11
	str	w10, [sp, #13364]
	ldr	w10, [sp, #13356]
	ldr	w11, [sp, #13360]
	add	w10, w11, w10
	str	w10, [sp, #13360]
	ldr	w10, [sp, #13360]
	ldr	w11, [sp, #13356]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #13360]
	lsr	w11, w11, #16
	add	w10, w11, w10, lsl #16
	ldr	w11, [sp, #13364]
	add	w10, w11, w10
	str	w10, [sp, #13364]
	ldr	w10, [sp, #13360]
	lsl	w10, w10, #16
	str	w10, [sp, #13360]
	ldr	w10, [sp, #13360]
	ldr	w11, [sp, #13352]
	add	w10, w11, w10
	str	w10, [sp, #13352]
	ldr	w10, [sp, #13352]
	ldr	w11, [sp, #13360]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #13364]
	add	w10, w11, w10
	str	w10, [sp, #13364]
	ldr	w10, [sp, #13352]
	ldr	x11, [x9, #4512]
	str	w10, [x11]
	ldr	w10, [sp, #13364]
	ldr	x11, [x9, #4520]
	str	w10, [x11]
	ldr	w10, [sp, #13276]
	ldr	w11, [sp, #13272]
	ldr	w12, [sp, #13248]
	ldr	w13, [sp, #13244]
	str	w10, [sp, #13348]
	str	w11, [sp, #13344]
	str	w12, [sp, #13340]
	str	w13, [sp, #13336]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #968
	str	x10, [x9, #4464]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #964
	str	x10, [x9, #4456]
	ldr	w10, [sp, #13344]
	ldr	w11, [sp, #13336]
	sub	w10, w10, w11
	ldr	x11, [x9, #4456]
	str	w10, [x11]
	ldr	w10, [sp, #13348]
	ldr	w11, [sp, #13340]
	sub	w10, w10, w11
	ldr	w11, [sp, #13344]
	ldr	w12, [sp, #13336]
	cmp	w11, w12
	cset	w11, lo
	and	w11, w11, #0x1
	sub	w10, w10, w11
	ldr	x11, [x9, #4464]
	str	w10, [x11]
LBB1_360:                               ; =>This Inner Loop Header: Depth=1
	ldr	w10, [sp, #13256]
	tbz	w10, #31, LBB1_362
; %bb.361:                              ;   in Loop: Header=BB1_360 Depth=1
	ldr	w10, [sp, #13240]
	sub	w10, w10, #16, lsl #12          ; =65536
	str	w10, [sp, #13240]
	ldr	w10, [sp, #13268]
	lsl	w10, w10, #16
	str	w10, [sp, #13260]
	ldr	w10, [sp, #13256]
	ldr	w11, [sp, #13252]
	ldr	w12, [sp, #13264]
	ldr	w13, [sp, #13260]
	str	w10, [sp, #13316]
	str	w11, [sp, #13312]
	str	w12, [sp, #13308]
	str	w13, [sp, #13304]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #968
	str	x10, [x9, #4432]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #964
	str	x10, [x9, #4424]
	ldr	w10, [sp, #13312]
	ldr	w11, [sp, #13304]
	add	w10, w10, w11
	str	w10, [sp, #13284]
	ldr	w10, [sp, #13284]
	ldr	x11, [x9, #4424]
	str	w10, [x11]
	ldr	w10, [sp, #13316]
	ldr	w11, [sp, #13308]
	add	w10, w10, w11
	ldr	w11, [sp, #13284]
	ldr	w12, [sp, #13312]
	cmp	w11, w12
	cset	w11, lo
	and	w11, w11, #0x1
	add	w10, w10, w11
	ldr	x11, [x9, #4432]
	str	w10, [x11]
	b	LBB1_360
LBB1_362:
	ldr	w10, [sp, #13256]
	ldr	w11, [sp, #13252]
	lsr	w11, w11, #16
	orr	w10, w11, w10, lsl #16
	str	w10, [sp, #13256]
	ldr	w10, [sp, #13264]
	lsl	w10, w10, #16
	ldr	w11, [sp, #13256]
	cmp	w10, w11
	b.hi	LBB1_364
; %bb.363:
	mov	w10, #65535                     ; =0xffff
	b	LBB1_365
LBB1_364:
	ldr	w10, [sp, #13256]
	ldr	w11, [sp, #13264]
	udiv	w10, w10, w11
LBB1_365:
	ldr	w11, [sp, #13240]
	orr	w10, w11, w10
	str	w10, [sp, #13240]
	ldr	w10, [sp, #13240]
	str	w10, [sp, #13280]
LBB1_366:                               ; %estimateDiv64To32.exit369
	ldr	w10, [sp, #13280]
	str	w10, [sp, #12984]
	ldr	w10, [sp, #12984]
	and	w10, w10, #0x3f
	cmp	w10, #2
	b.hi	LBB1_371
; %bb.367:
	ldr	w10, [sp, #12988]
	ldr	w11, [sp, #12984]
	str	w10, [sp, #13236]
	str	w11, [sp, #13232]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #684
	str	x10, [x9, #4360]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #680
	str	x10, [x9, #4352]
	ldr	w10, [sp, #13236]
	strh	w10, [x9, #4348]
	ldr	w10, [sp, #13236]
	lsr	w10, w10, #16
	strh	w10, [x9, #4350]
	ldr	w10, [sp, #13232]
	strh	w10, [x9, #4344]
	ldr	w10, [sp, #13232]
	lsr	w10, w10, #16
	strh	w10, [x9, #4346]
	ldrh	w10, [x9, #4348]
	ldrh	w11, [x9, #4344]
	mul	w10, w10, w11
	str	w10, [sp, #13192]
	ldrh	w10, [x9, #4348]
	ldrh	w11, [x9, #4346]
	mul	w10, w10, w11
	str	w10, [sp, #13200]
	ldrh	w10, [x9, #4350]
	ldrh	w11, [x9, #4344]
	mul	w10, w10, w11
	str	w10, [sp, #13196]
	ldrh	w10, [x9, #4350]
	ldrh	w11, [x9, #4346]
	mul	w10, w10, w11
	str	w10, [sp, #13204]
	ldr	w10, [sp, #13196]
	ldr	w11, [sp, #13200]
	add	w10, w11, w10
	str	w10, [sp, #13200]
	ldr	w10, [sp, #13200]
	ldr	w11, [sp, #13196]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #13200]
	lsr	w11, w11, #16
	add	w10, w11, w10, lsl #16
	ldr	w11, [sp, #13204]
	add	w10, w11, w10
	str	w10, [sp, #13204]
	ldr	w10, [sp, #13200]
	lsl	w10, w10, #16
	str	w10, [sp, #13200]
	ldr	w10, [sp, #13200]
	ldr	w11, [sp, #13192]
	add	w10, w11, w10
	str	w10, [sp, #13192]
	ldr	w10, [sp, #13192]
	ldr	w11, [sp, #13200]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #13204]
	add	w10, w11, w10
	str	w10, [sp, #13204]
	ldr	w10, [sp, #13192]
	ldr	x11, [x9, #4352]
	str	w10, [x11]
	ldr	w10, [sp, #13204]
	ldr	x11, [x9, #4360]
	str	w10, [x11]
	ldr	w10, [sp, #12992]
	ldr	w11, [sp, #12972]
	ldr	w12, [sp, #12968]
	str	w10, [sp, #13188]
	str	wzr, [sp, #13184]
	str	w11, [sp, #13180]
	str	w12, [sp, #13176]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #692
	str	x10, [x9, #4304]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #688
	str	x10, [x9, #4296]
	ldr	w10, [sp, #13184]
	ldr	w11, [sp, #13176]
	sub	w10, w10, w11
	ldr	x11, [x9, #4296]
	str	w10, [x11]
	ldr	w10, [sp, #13188]
	ldr	w11, [sp, #13180]
	sub	w10, w10, w11
	ldr	w11, [sp, #13184]
	ldr	w12, [sp, #13176]
	cmp	w11, w12
	cset	w11, lo
	and	w11, w11, #0x1
	sub	w10, w10, w11
	ldr	x11, [x9, #4304]
	str	w10, [x11]
LBB1_368:                               ; =>This Inner Loop Header: Depth=1
	ldr	w10, [sp, #12980]
	tbz	w10, #31, LBB1_370
; %bb.369:                              ;   in Loop: Header=BB1_368 Depth=1
	ldr	w10, [sp, #12984]
	sub	w10, w10, #1
	str	w10, [sp, #12984]
	ldr	w10, [sp, #12980]
	ldr	w11, [sp, #12976]
	ldr	w12, [sp, #12988]
	str	w10, [sp, #13156]
	str	w11, [sp, #13152]
	str	wzr, [sp, #13148]
	str	w12, [sp, #13144]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #692
	str	x10, [x9, #4272]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #688
	str	x10, [x9, #4264]
	ldr	w10, [sp, #13152]
	ldr	w11, [sp, #13144]
	add	w10, w10, w11
	str	w10, [sp, #13124]
	ldr	w10, [sp, #13124]
	ldr	x11, [x9, #4264]
	str	w10, [x11]
	ldr	w10, [sp, #13156]
	ldr	w11, [sp, #13148]
	add	w10, w10, w11
	ldr	w11, [sp, #13124]
	ldr	w12, [sp, #13152]
	cmp	w11, w12
	cset	w11, lo
	and	w11, w11, #0x1
	add	w10, w10, w11
	ldr	x11, [x9, #4272]
	str	w10, [x11]
	b	LBB1_368
LBB1_370:
	ldr	w10, [sp, #12976]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	ldr	w11, [sp, #12984]
	orr	w10, w11, w10
	str	w10, [sp, #12984]
LBB1_371:
	ldr	w10, [sp, #13008]
	ldr	w11, [sp, #12996]
	ldr	w12, [sp, #12984]
	str	w10, [sp, #13060]
	str	w11, [sp, #13056]
	str	w12, [sp, #13052]
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	str	w10, [sp, #13048]
	ldr	w10, [sp, #13048]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #13044]
	mov	w10, #64                        ; =0x40
	str	w10, [sp, #13040]
	ldr	w10, [sp, #13044]
	cbnz	w10, LBB1_383
; %bb.372:
	ldr	w10, [sp, #13048]
	cmp	w10, #1
	b.ne	LBB1_374
; %bb.373:
	str	wzr, [sp, #13040]
	b	LBB1_382
LBB1_374:
	mov	w10, #127                       ; =0x7f
	str	w10, [sp, #13040]
	ldr	w10, [sp, #13060]
	cbz	w10, LBB1_378
; %bb.375:
	ldr	w10, [sp, #13048]
	cmp	w10, #3
	b.ne	LBB1_377
; %bb.376:
	str	wzr, [sp, #13040]
LBB1_377:
	b	LBB1_381
LBB1_378:
	ldr	w10, [sp, #13048]
	cmp	w10, #2
	b.ne	LBB1_380
; %bb.379:
	str	wzr, [sp, #13040]
LBB1_380:
	b	LBB1_381
LBB1_381:
	b	LBB1_382
LBB1_382:
	b	LBB1_383
LBB1_383:
	ldr	w10, [sp, #13052]
	and	w10, w10, #0x7f
	str	w10, [sp, #13036]
	ldr	w10, [sp, #13056]
	uxth	w10, w10
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.gt	LBB1_403
; %bb.384:
	ldr	w10, [sp, #13056]
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.lt	LBB1_387
; %bb.385:
	ldr	w10, [sp, #13056]
	cmp	w10, #253
	b.ne	LBB1_388
; %bb.386:
	ldr	w10, [sp, #13052]
	ldr	w11, [sp, #13040]
	add	w10, w10, w11
	tbz	w10, #31, LBB1_388
LBB1_387:
	mov	w10, #5                         ; =0x5
	str	w10, [sp, #13120]
	ldr	w10, [sp, #13120]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #13060]
	str	w10, [sp, #13116]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #13112]
	str	wzr, [sp, #13108]
	ldr	w10, [sp, #13116]
	ldr	w11, [sp, #13112]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #13108]
	add	w10, w10, w11
	ldr	w11, [sp, #13040]
	cmp	w11, #0
	cset	w11, eq
	and	w11, w11, #0x1
	sub	w10, w10, w11
	str	w10, [sp, #13064]
	b	LBB1_408
LBB1_388:
	ldr	w10, [sp, #13056]
	tbz	w10, #31, LBB1_402
; %bb.389:
	adrp	x10, l_movlite_inline_float_detect_tininess@PAGE
	add	x10, x10, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w11, [x10]
	mov	w10, #1                         ; =0x1
	cmp	w11, #1
	b.eq	LBB1_392
; %bb.390:
	ldr	w11, [sp, #13056]
	mov	w10, #1                         ; =0x1
	cmn	w11, #1
	b.lt	LBB1_392
; %bb.391:
	ldr	w10, [sp, #13052]
	ldr	w11, [sp, #13040]
	add	w10, w10, w11
	mov	w11, #-2147483648               ; =0x80000000
	cmp	w10, w11
	cset	w10, lo
LBB1_392:
	and	w10, w10, #0x1
	str	w10, [sp, #13032]
	ldr	w10, [sp, #13052]
	ldr	w11, [sp, #13056]
	neg	w11, w11
	str	w10, [sp, #13104]
	str	w11, [sp, #13100]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #764
	str	x10, [x9, #4224]
	ldr	w10, [sp, #13100]
	cbnz	w10, LBB1_394
; %bb.393:
	ldr	w10, [sp, #13104]
	str	w10, [sp, #13084]
	b	LBB1_398
LBB1_394:
	ldr	w10, [sp, #13100]
	cmp	w10, #32
	b.ge	LBB1_396
; %bb.395:
	ldr	w10, [sp, #13104]
	ldr	w11, [sp, #13100]
	lsr	w10, w10, w11
	ldr	w11, [sp, #13104]
	ldr	w12, [sp, #13100]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #13084]
	b	LBB1_397
LBB1_396:
	ldr	w10, [sp, #13104]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #13084]
LBB1_397:
	b	LBB1_398
LBB1_398:                               ; %shift32RightJamming.exit368
	ldr	w10, [sp, #13084]
	ldr	x11, [x9, #4224]
	str	w10, [x11]
	str	wzr, [sp, #13056]
	ldr	w10, [sp, #13052]
	and	w10, w10, #0x7f
	str	w10, [sp, #13036]
	ldr	w10, [sp, #13032]
	cbz	w10, LBB1_401
; %bb.399:
	ldr	w10, [sp, #13036]
	cbz	w10, LBB1_401
; %bb.400:
	mov	w10, #2                         ; =0x2
	str	w10, [sp, #13080]
	ldr	w10, [sp, #13080]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_401:
	b	LBB1_402
LBB1_402:
	b	LBB1_403
LBB1_403:
	ldr	w10, [sp, #13036]
	cbz	w10, LBB1_405
; %bb.404:
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w10, w10, #0x1
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_405:
	ldr	w10, [sp, #13052]
	ldr	w11, [sp, #13040]
	add	w10, w10, w11
	lsr	w10, w10, #7
	str	w10, [sp, #13052]
	ldr	w10, [sp, #13036]
	eor	w10, w10, #0x40
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	ldr	w11, [sp, #13044]
	and	w10, w10, w11
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #13052]
	and	w10, w11, w10
	str	w10, [sp, #13052]
	ldr	w10, [sp, #13052]
	cbnz	w10, LBB1_407
; %bb.406:
	str	wzr, [sp, #13056]
LBB1_407:
	ldr	w10, [sp, #13060]
	ldr	w11, [sp, #13056]
	ldr	w12, [sp, #13052]
	str	w10, [sp, #13076]
	str	w11, [sp, #13072]
	str	w12, [sp, #13068]
	ldr	w10, [sp, #13076]
	ldr	w11, [sp, #13072]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #13068]
	add	w10, w10, w11
	str	w10, [sp, #13064]
LBB1_408:                               ; %roundAndPackFloat32.exit367
	ldr	w10, [sp, #13064]
	str	w10, [sp, #13028]
LBB1_409:                               ; %float32_div.exit366
	ldr	w10, [sp, #13028]
	fmov	s1, w10
	fmov	w10, s1
	mov	w11, #1065353216                ; =0x3f800000
	str	w11, [sp, #12196]
	str	w10, [sp, #12192]
	ldr	w10, [sp, #12196]
	str	w10, [sp, #12964]
	ldr	w10, [sp, #12964]
	lsr	w10, w10, #31
	str	w10, [sp, #12188]
	ldr	w10, [sp, #12192]
	str	w10, [sp, #12960]
	ldr	w10, [sp, #12960]
	lsr	w10, w10, #31
	str	w10, [sp, #12184]
	ldr	w10, [sp, #12188]
	ldr	w11, [sp, #12184]
	cmp	w10, w11
	b.ne	LBB1_574
; %bb.410:
	ldr	w10, [sp, #12196]
	ldr	w11, [sp, #12192]
	ldr	w12, [sp, #12188]
	str	w10, [sp, #12600]
	str	w11, [sp, #12596]
	str	w12, [sp, #12592]
	ldr	w10, [sp, #12600]
	str	w10, [sp, #12956]
	ldr	w10, [sp, #12956]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #12576]
	ldr	w10, [sp, #12600]
	str	w10, [sp, #12952]
	ldr	w10, [sp, #12952]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #12588]
	ldr	w10, [sp, #12596]
	str	w10, [sp, #12948]
	ldr	w10, [sp, #12948]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #12572]
	ldr	w10, [sp, #12596]
	str	w10, [sp, #12944]
	ldr	w10, [sp, #12944]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #12584]
	ldr	w10, [sp, #12588]
	ldr	w11, [sp, #12584]
	sub	w10, w10, w11
	str	w10, [sp, #12564]
	ldr	w10, [sp, #12576]
	lsl	w10, w10, #7
	str	w10, [sp, #12576]
	ldr	w10, [sp, #12572]
	lsl	w10, w10, #7
	str	w10, [sp, #12572]
	ldr	w10, [sp, #12564]
	cmp	wzr, w10
	b.ge	LBB1_412
; %bb.411:
	ldr	w10, [sp, #12588]
	cmp	w10, #255
	b.eq	LBB1_491
	b	LBB1_520
LBB1_412:
	ldr	w10, [sp, #12564]
	tbz	w10, #31, LBB1_414
; %bb.413:
	ldr	w10, [sp, #12584]
	cmp	w10, #255
	b.eq	LBB1_451
	b	LBB1_480
LBB1_414:
	ldr	w10, [sp, #12588]
	cmp	w10, #255
	b.ne	LBB1_444
; %bb.415:
	ldr	w10, [sp, #12576]
	ldr	w11, [sp, #12572]
	orr	w10, w10, w11
	cbz	w10, LBB1_443
; %bb.416:
	ldr	w10, [sp, #12600]
	ldr	w11, [sp, #12596]
	str	w10, [sp, #12916]
	str	w11, [sp, #12912]
	ldr	w10, [sp, #12916]
	str	w10, [sp, #12940]
	ldr	w10, [sp, #12940]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12908]
	ldr	w10, [sp, #12916]
	str	w10, [sp, #12936]
	ldr	w10, [sp, #12936]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_418
; %bb.417:
	ldr	w10, [sp, #12936]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_418:                               ; %float32_is_signaling_nan.exit365
	and	w10, w10, #0x1
	str	w10, [sp, #12904]
	ldr	w10, [sp, #12912]
	str	w10, [sp, #12932]
	ldr	w10, [sp, #12932]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12900]
	ldr	w10, [sp, #12912]
	str	w10, [sp, #12928]
	ldr	w10, [sp, #12928]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_420
; %bb.419:
	ldr	w10, [sp, #12928]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_420:                               ; %float32_is_signaling_nan.exit364
	and	w10, w10, #0x1
	str	w10, [sp, #12896]
	ldr	w10, [sp, #12916]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12916]
	ldr	w10, [sp, #12912]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12912]
	ldr	w10, [sp, #12904]
	ldr	w11, [sp, #12896]
	orr	w10, w10, w11
	cbz	w10, LBB1_422
; %bb.421:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #12924]
	ldr	w10, [sp, #12924]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_422:
	ldr	w10, [sp, #12904]
	cbz	w10, LBB1_429
; %bb.423:
	ldr	w10, [sp, #12896]
	cbz	w10, LBB1_425
; %bb.424:
	b	LBB1_433
LBB1_425:
	ldr	w10, [sp, #12900]
	cbz	w10, LBB1_427
; %bb.426:
	ldr	w10, [sp, #12912]
	b	LBB1_428
LBB1_427:
	ldr	w10, [sp, #12916]
LBB1_428:
	str	w10, [sp, #12920]
	b	LBB1_442
LBB1_429:
	ldr	w10, [sp, #12908]
	cbz	w10, LBB1_441
; %bb.430:
	ldr	w10, [sp, #12896]
	ldr	w11, [sp, #12900]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_432
; %bb.431:
	ldr	w10, [sp, #12916]
	str	w10, [sp, #12920]
	b	LBB1_442
LBB1_432:
	b	LBB1_433
LBB1_433:
	ldr	w10, [sp, #12916]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12912]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_435
; %bb.434:
	ldr	w10, [sp, #12912]
	str	w10, [sp, #12920]
	b	LBB1_442
LBB1_435:
	ldr	w10, [sp, #12912]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12916]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_437
; %bb.436:
	ldr	w10, [sp, #12916]
	str	w10, [sp, #12920]
	b	LBB1_442
LBB1_437:
	ldr	w10, [sp, #12916]
	ldr	w11, [sp, #12912]
	cmp	w10, w11
	b.hs	LBB1_439
; %bb.438:
	ldr	w10, [sp, #12916]
	b	LBB1_440
LBB1_439:
	ldr	w10, [sp, #12912]
LBB1_440:
	str	w10, [sp, #12920]
	b	LBB1_442
LBB1_441:
	ldr	w10, [sp, #12912]
	str	w10, [sp, #12920]
LBB1_442:                               ; %propagateFloat32NaN.exit363
	ldr	w10, [sp, #12920]
	str	w10, [sp, #12604]
	b	LBB1_573
LBB1_443:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #12892]
	ldr	w10, [sp, #12892]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #12604]
	b	LBB1_573
LBB1_444:
	ldr	w10, [sp, #12588]
	cbnz	w10, LBB1_446
; %bb.445:
	mov	w10, #1                         ; =0x1
	str	w10, [sp, #12588]
	mov	w10, #1                         ; =0x1
	str	w10, [sp, #12584]
LBB1_446:
	ldr	w10, [sp, #12572]
	ldr	w11, [sp, #12576]
	cmp	w10, w11
	b.hs	LBB1_448
; %bb.447:
	b	LBB1_530
LBB1_448:
	ldr	w10, [sp, #12576]
	ldr	w11, [sp, #12572]
	cmp	w10, w11
	b.hs	LBB1_450
; %bb.449:
	b	LBB1_490
LBB1_450:
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	cmp	w10, #2
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #12888]
	str	wzr, [sp, #12884]
	str	wzr, [sp, #12880]
	ldr	w10, [sp, #12888]
	ldr	w11, [sp, #12884]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #12880]
	add	w10, w10, w11
	str	w10, [sp, #12604]
	b	LBB1_573
LBB1_451:
	ldr	w10, [sp, #12572]
	cbz	w10, LBB1_479
; %bb.452:
	ldr	w10, [sp, #12600]
	ldr	w11, [sp, #12596]
	str	w10, [sp, #12852]
	str	w11, [sp, #12848]
	ldr	w10, [sp, #12852]
	str	w10, [sp, #12876]
	ldr	w10, [sp, #12876]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12844]
	ldr	w10, [sp, #12852]
	str	w10, [sp, #12872]
	ldr	w10, [sp, #12872]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_454
; %bb.453:
	ldr	w10, [sp, #12872]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_454:                               ; %float32_is_signaling_nan.exit362
	and	w10, w10, #0x1
	str	w10, [sp, #12840]
	ldr	w10, [sp, #12848]
	str	w10, [sp, #12868]
	ldr	w10, [sp, #12868]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12836]
	ldr	w10, [sp, #12848]
	str	w10, [sp, #12864]
	ldr	w10, [sp, #12864]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_456
; %bb.455:
	ldr	w10, [sp, #12864]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_456:                               ; %float32_is_signaling_nan.exit361
	and	w10, w10, #0x1
	str	w10, [sp, #12832]
	ldr	w10, [sp, #12852]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12852]
	ldr	w10, [sp, #12848]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12848]
	ldr	w10, [sp, #12840]
	ldr	w11, [sp, #12832]
	orr	w10, w10, w11
	cbz	w10, LBB1_458
; %bb.457:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #12860]
	ldr	w10, [sp, #12860]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_458:
	ldr	w10, [sp, #12840]
	cbz	w10, LBB1_465
; %bb.459:
	ldr	w10, [sp, #12832]
	cbz	w10, LBB1_461
; %bb.460:
	b	LBB1_469
LBB1_461:
	ldr	w10, [sp, #12836]
	cbz	w10, LBB1_463
; %bb.462:
	ldr	w10, [sp, #12848]
	b	LBB1_464
LBB1_463:
	ldr	w10, [sp, #12852]
LBB1_464:
	str	w10, [sp, #12856]
	b	LBB1_478
LBB1_465:
	ldr	w10, [sp, #12844]
	cbz	w10, LBB1_477
; %bb.466:
	ldr	w10, [sp, #12832]
	ldr	w11, [sp, #12836]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_468
; %bb.467:
	ldr	w10, [sp, #12852]
	str	w10, [sp, #12856]
	b	LBB1_478
LBB1_468:
	b	LBB1_469
LBB1_469:
	ldr	w10, [sp, #12852]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12848]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_471
; %bb.470:
	ldr	w10, [sp, #12848]
	str	w10, [sp, #12856]
	b	LBB1_478
LBB1_471:
	ldr	w10, [sp, #12848]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12852]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_473
; %bb.472:
	ldr	w10, [sp, #12852]
	str	w10, [sp, #12856]
	b	LBB1_478
LBB1_473:
	ldr	w10, [sp, #12852]
	ldr	w11, [sp, #12848]
	cmp	w10, w11
	b.hs	LBB1_475
; %bb.474:
	ldr	w10, [sp, #12852]
	b	LBB1_476
LBB1_475:
	ldr	w10, [sp, #12848]
LBB1_476:
	str	w10, [sp, #12856]
	b	LBB1_478
LBB1_477:
	ldr	w10, [sp, #12848]
	str	w10, [sp, #12856]
LBB1_478:                               ; %propagateFloat32NaN.exit360
	ldr	w10, [sp, #12856]
	str	w10, [sp, #12604]
	b	LBB1_573
LBB1_479:
	ldr	w10, [sp, #12592]
	eor	w10, w10, #0x1
	str	w10, [sp, #12828]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #12824]
	str	wzr, [sp, #12820]
	ldr	w10, [sp, #12828]
	ldr	w11, [sp, #12824]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #12820]
	add	w10, w10, w11
	str	w10, [sp, #12604]
	b	LBB1_573
LBB1_480:
	ldr	w10, [sp, #12588]
	cbnz	w10, LBB1_482
; %bb.481:
	ldr	w10, [sp, #12564]
	add	w10, w10, #1
	str	w10, [sp, #12564]
	b	LBB1_483
LBB1_482:
	ldr	w10, [sp, #12576]
	orr	w10, w10, #0x40000000
	str	w10, [sp, #12576]
LBB1_483:
	ldr	w10, [sp, #12576]
	ldr	w11, [sp, #12564]
	neg	w11, w11
	str	w10, [sp, #12816]
	str	w11, [sp, #12812]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #288
	str	x10, [x9, #3936]
	ldr	w10, [sp, #12812]
	cbnz	w10, LBB1_485
; %bb.484:
	ldr	w10, [sp, #12816]
	str	w10, [sp, #12796]
	b	LBB1_489
LBB1_485:
	ldr	w10, [sp, #12812]
	cmp	w10, #32
	b.ge	LBB1_487
; %bb.486:
	ldr	w10, [sp, #12816]
	ldr	w11, [sp, #12812]
	lsr	w10, w10, w11
	ldr	w11, [sp, #12816]
	ldr	w12, [sp, #12812]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #12796]
	b	LBB1_488
LBB1_487:
	ldr	w10, [sp, #12816]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #12796]
LBB1_488:
	b	LBB1_489
LBB1_489:                               ; %shift32RightJamming.exit359
	ldr	w10, [sp, #12796]
	ldr	x11, [x9, #3936]
	str	w10, [x11]
	ldr	w10, [sp, #12572]
	orr	w10, w10, #0x40000000
	str	w10, [sp, #12572]
LBB1_490:
	ldr	w10, [sp, #12572]
	ldr	w11, [sp, #12576]
	sub	w10, w10, w11
	str	w10, [sp, #12568]
	ldr	w10, [sp, #12584]
	str	w10, [sp, #12580]
	ldr	w10, [sp, #12592]
	eor	w10, w10, #0x1
	str	w10, [sp, #12592]
	b	LBB1_531
LBB1_491:
	ldr	w10, [sp, #12576]
	cbz	w10, LBB1_519
; %bb.492:
	ldr	w10, [sp, #12600]
	ldr	w11, [sp, #12596]
	str	w10, [sp, #12768]
	str	w11, [sp, #12764]
	ldr	w10, [sp, #12768]
	str	w10, [sp, #12792]
	ldr	w10, [sp, #12792]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12760]
	ldr	w10, [sp, #12768]
	str	w10, [sp, #12788]
	ldr	w10, [sp, #12788]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_494
; %bb.493:
	ldr	w10, [sp, #12788]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_494:                               ; %float32_is_signaling_nan.exit358
	and	w10, w10, #0x1
	str	w10, [sp, #12756]
	ldr	w10, [sp, #12764]
	str	w10, [sp, #12784]
	ldr	w10, [sp, #12784]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12752]
	ldr	w10, [sp, #12764]
	str	w10, [sp, #12780]
	ldr	w10, [sp, #12780]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_496
; %bb.495:
	ldr	w10, [sp, #12780]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_496:                               ; %float32_is_signaling_nan.exit357
	and	w10, w10, #0x1
	str	w10, [sp, #12748]
	ldr	w10, [sp, #12768]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12768]
	ldr	w10, [sp, #12764]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12764]
	ldr	w10, [sp, #12756]
	ldr	w11, [sp, #12748]
	orr	w10, w10, w11
	cbz	w10, LBB1_498
; %bb.497:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #12776]
	ldr	w10, [sp, #12776]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_498:
	ldr	w10, [sp, #12756]
	cbz	w10, LBB1_505
; %bb.499:
	ldr	w10, [sp, #12748]
	cbz	w10, LBB1_501
; %bb.500:
	b	LBB1_509
LBB1_501:
	ldr	w10, [sp, #12752]
	cbz	w10, LBB1_503
; %bb.502:
	ldr	w10, [sp, #12764]
	b	LBB1_504
LBB1_503:
	ldr	w10, [sp, #12768]
LBB1_504:
	str	w10, [sp, #12772]
	b	LBB1_518
LBB1_505:
	ldr	w10, [sp, #12760]
	cbz	w10, LBB1_517
; %bb.506:
	ldr	w10, [sp, #12748]
	ldr	w11, [sp, #12752]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_508
; %bb.507:
	ldr	w10, [sp, #12768]
	str	w10, [sp, #12772]
	b	LBB1_518
LBB1_508:
	b	LBB1_509
LBB1_509:
	ldr	w10, [sp, #12768]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12764]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_511
; %bb.510:
	ldr	w10, [sp, #12764]
	str	w10, [sp, #12772]
	b	LBB1_518
LBB1_511:
	ldr	w10, [sp, #12764]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12768]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_513
; %bb.512:
	ldr	w10, [sp, #12768]
	str	w10, [sp, #12772]
	b	LBB1_518
LBB1_513:
	ldr	w10, [sp, #12768]
	ldr	w11, [sp, #12764]
	cmp	w10, w11
	b.hs	LBB1_515
; %bb.514:
	ldr	w10, [sp, #12768]
	b	LBB1_516
LBB1_515:
	ldr	w10, [sp, #12764]
LBB1_516:
	str	w10, [sp, #12772]
	b	LBB1_518
LBB1_517:
	ldr	w10, [sp, #12764]
	str	w10, [sp, #12772]
LBB1_518:                               ; %propagateFloat32NaN.exit356
	ldr	w10, [sp, #12772]
	str	w10, [sp, #12604]
	b	LBB1_573
LBB1_519:
	ldr	w10, [sp, #12600]
	str	w10, [sp, #12604]
	b	LBB1_573
LBB1_520:
	ldr	w10, [sp, #12584]
	cbnz	w10, LBB1_522
; %bb.521:
	ldr	w10, [sp, #12564]
	sub	w10, w10, #1
	str	w10, [sp, #12564]
	b	LBB1_523
LBB1_522:
	ldr	w10, [sp, #12572]
	orr	w10, w10, #0x40000000
	str	w10, [sp, #12572]
LBB1_523:
	ldr	w10, [sp, #12572]
	ldr	w11, [sp, #12564]
	str	w10, [sp, #12744]
	str	w11, [sp, #12740]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #284
	str	x10, [x9, #3864]
	ldr	w10, [sp, #12740]
	cbnz	w10, LBB1_525
; %bb.524:
	ldr	w10, [sp, #12744]
	str	w10, [sp, #12724]
	b	LBB1_529
LBB1_525:
	ldr	w10, [sp, #12740]
	cmp	w10, #32
	b.ge	LBB1_527
; %bb.526:
	ldr	w10, [sp, #12744]
	ldr	w11, [sp, #12740]
	lsr	w10, w10, w11
	ldr	w11, [sp, #12744]
	ldr	w12, [sp, #12740]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #12724]
	b	LBB1_528
LBB1_527:
	ldr	w10, [sp, #12744]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #12724]
LBB1_528:
	b	LBB1_529
LBB1_529:                               ; %shift32RightJamming.exit355
	ldr	w10, [sp, #12724]
	ldr	x11, [x9, #3864]
	str	w10, [x11]
	ldr	w10, [sp, #12576]
	orr	w10, w10, #0x40000000
	str	w10, [sp, #12576]
LBB1_530:
	ldr	w10, [sp, #12576]
	ldr	w11, [sp, #12572]
	sub	w10, w10, w11
	str	w10, [sp, #12568]
	ldr	w10, [sp, #12588]
	str	w10, [sp, #12580]
LBB1_531:
	ldr	w10, [sp, #12580]
	sub	w10, w10, #1
	str	w10, [sp, #12580]
	ldr	w10, [sp, #12592]
	ldr	w11, [sp, #12580]
	ldr	w12, [sp, #12568]
	str	w10, [sp, #12620]
	str	w11, [sp, #12616]
	str	w12, [sp, #12612]
	ldr	w10, [sp, #12612]
	str	w10, [sp, #12720]
	str	wzr, [sp, #12716]
	ldr	w10, [sp, #12720]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_533
; %bb.532:
	ldr	w10, [sp, #12716]
	add	w10, w10, #16
	str	w10, [sp, #12716]
	ldr	w10, [sp, #12720]
	lsl	w10, w10, #16
	str	w10, [sp, #12720]
LBB1_533:
	ldr	w10, [sp, #12720]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_535
; %bb.534:
	ldr	w10, [sp, #12716]
	add	w10, w10, #8
	str	w10, [sp, #12716]
	ldr	w10, [sp, #12720]
	lsl	w10, w10, #8
	str	w10, [sp, #12720]
LBB1_535:                               ; %countLeadingZeros32.exit354
	ldr	w10, [sp, #12720]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #12716]
	add	w10, w11, w10
	str	w10, [sp, #12716]
	ldr	w10, [sp, #12716]
	sub	w10, w10, #1
	str	w10, [sp, #12608]
	ldr	w10, [sp, #12620]
	ldr	w11, [sp, #12616]
	ldr	w12, [sp, #12608]
	sub	w11, w11, w12
	ldr	w12, [sp, #12612]
	ldr	w13, [sp, #12608]
	lsl	w12, w12, w13
	str	w10, [sp, #12652]
	str	w11, [sp, #12648]
	str	w12, [sp, #12644]
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	str	w10, [sp, #12640]
	ldr	w10, [sp, #12640]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #12636]
	mov	w10, #64                        ; =0x40
	str	w10, [sp, #12632]
	ldr	w10, [sp, #12636]
	cbnz	w10, LBB1_547
; %bb.536:
	ldr	w10, [sp, #12640]
	cmp	w10, #1
	b.ne	LBB1_538
; %bb.537:
	str	wzr, [sp, #12632]
	b	LBB1_546
LBB1_538:
	mov	w10, #127                       ; =0x7f
	str	w10, [sp, #12632]
	ldr	w10, [sp, #12652]
	cbz	w10, LBB1_542
; %bb.539:
	ldr	w10, [sp, #12640]
	cmp	w10, #3
	b.ne	LBB1_541
; %bb.540:
	str	wzr, [sp, #12632]
LBB1_541:
	b	LBB1_545
LBB1_542:
	ldr	w10, [sp, #12640]
	cmp	w10, #2
	b.ne	LBB1_544
; %bb.543:
	str	wzr, [sp, #12632]
LBB1_544:
	b	LBB1_545
LBB1_545:
	b	LBB1_546
LBB1_546:
	b	LBB1_547
LBB1_547:
	ldr	w10, [sp, #12644]
	and	w10, w10, #0x7f
	str	w10, [sp, #12628]
	ldr	w10, [sp, #12648]
	uxth	w10, w10
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.gt	LBB1_567
; %bb.548:
	ldr	w10, [sp, #12648]
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.lt	LBB1_551
; %bb.549:
	ldr	w10, [sp, #12648]
	cmp	w10, #253
	b.ne	LBB1_552
; %bb.550:
	ldr	w10, [sp, #12644]
	ldr	w11, [sp, #12632]
	add	w10, w10, w11
	tbz	w10, #31, LBB1_552
LBB1_551:
	mov	w10, #5                         ; =0x5
	str	w10, [sp, #12712]
	ldr	w10, [sp, #12712]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #12652]
	str	w10, [sp, #12708]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #12704]
	str	wzr, [sp, #12700]
	ldr	w10, [sp, #12708]
	ldr	w11, [sp, #12704]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #12700]
	add	w10, w10, w11
	ldr	w11, [sp, #12632]
	cmp	w11, #0
	cset	w11, eq
	and	w11, w11, #0x1
	sub	w10, w10, w11
	str	w10, [sp, #12656]
	b	LBB1_572
LBB1_552:
	ldr	w10, [sp, #12648]
	tbz	w10, #31, LBB1_566
; %bb.553:
	adrp	x10, l_movlite_inline_float_detect_tininess@PAGE
	add	x10, x10, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w11, [x10]
	mov	w10, #1                         ; =0x1
	cmp	w11, #1
	b.eq	LBB1_556
; %bb.554:
	ldr	w11, [sp, #12648]
	mov	w10, #1                         ; =0x1
	cmn	w11, #1
	b.lt	LBB1_556
; %bb.555:
	ldr	w10, [sp, #12644]
	ldr	w11, [sp, #12632]
	add	w10, w10, w11
	mov	w11, #-2147483648               ; =0x80000000
	cmp	w10, w11
	cset	w10, lo
LBB1_556:
	and	w10, w10, #0x1
	str	w10, [sp, #12624]
	ldr	w10, [sp, #12644]
	ldr	w11, [sp, #12648]
	neg	w11, w11
	str	w10, [sp, #12696]
	str	w11, [sp, #12692]
	add	x10, sp, #3, lsl #12            ; =12288
	add	x10, x10, #356
	str	x10, [x9, #3816]
	ldr	w10, [sp, #12692]
	cbnz	w10, LBB1_558
; %bb.557:
	ldr	w10, [sp, #12696]
	str	w10, [sp, #12676]
	b	LBB1_562
LBB1_558:
	ldr	w10, [sp, #12692]
	cmp	w10, #32
	b.ge	LBB1_560
; %bb.559:
	ldr	w10, [sp, #12696]
	ldr	w11, [sp, #12692]
	lsr	w10, w10, w11
	ldr	w11, [sp, #12696]
	ldr	w12, [sp, #12692]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #12676]
	b	LBB1_561
LBB1_560:
	ldr	w10, [sp, #12696]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #12676]
LBB1_561:
	b	LBB1_562
LBB1_562:                               ; %shift32RightJamming.exit353
	ldr	w10, [sp, #12676]
	ldr	x11, [x9, #3816]
	str	w10, [x11]
	str	wzr, [sp, #12648]
	ldr	w10, [sp, #12644]
	and	w10, w10, #0x7f
	str	w10, [sp, #12628]
	ldr	w10, [sp, #12624]
	cbz	w10, LBB1_565
; %bb.563:
	ldr	w10, [sp, #12628]
	cbz	w10, LBB1_565
; %bb.564:
	mov	w10, #2                         ; =0x2
	str	w10, [sp, #12672]
	ldr	w10, [sp, #12672]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_565:
	b	LBB1_566
LBB1_566:
	b	LBB1_567
LBB1_567:
	ldr	w10, [sp, #12628]
	cbz	w10, LBB1_569
; %bb.568:
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w10, w10, #0x1
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_569:
	ldr	w10, [sp, #12644]
	ldr	w11, [sp, #12632]
	add	w10, w10, w11
	lsr	w10, w10, #7
	str	w10, [sp, #12644]
	ldr	w10, [sp, #12628]
	eor	w10, w10, #0x40
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	ldr	w11, [sp, #12636]
	and	w10, w10, w11
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #12644]
	and	w10, w11, w10
	str	w10, [sp, #12644]
	ldr	w10, [sp, #12644]
	cbnz	w10, LBB1_571
; %bb.570:
	str	wzr, [sp, #12648]
LBB1_571:
	ldr	w10, [sp, #12652]
	ldr	w11, [sp, #12648]
	ldr	w12, [sp, #12644]
	str	w10, [sp, #12668]
	str	w11, [sp, #12664]
	str	w12, [sp, #12660]
	ldr	w10, [sp, #12668]
	ldr	w11, [sp, #12664]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #12660]
	add	w10, w10, w11
	str	w10, [sp, #12656]
LBB1_572:                               ; %roundAndPackFloat32.exit352
	ldr	w10, [sp, #12656]
	str	w10, [sp, #12604]
LBB1_573:                               ; %subFloat32Sigs.exit351
	ldr	w10, [sp, #12604]
	str	w10, [sp, #12200]
	b	LBB1_731
LBB1_574:
	ldr	w10, [sp, #12196]
	ldr	w11, [sp, #12192]
	ldr	w12, [sp, #12188]
	str	w10, [sp, #12240]
	str	w11, [sp, #12236]
	str	w12, [sp, #12232]
	ldr	w10, [sp, #12240]
	str	w10, [sp, #12560]
	ldr	w10, [sp, #12560]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #12216]
	ldr	w10, [sp, #12240]
	str	w10, [sp, #12556]
	ldr	w10, [sp, #12556]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #12228]
	ldr	w10, [sp, #12236]
	str	w10, [sp, #12552]
	ldr	w10, [sp, #12552]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #12212]
	ldr	w10, [sp, #12236]
	str	w10, [sp, #12548]
	ldr	w10, [sp, #12548]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #12224]
	ldr	w10, [sp, #12228]
	ldr	w11, [sp, #12224]
	sub	w10, w10, w11
	str	w10, [sp, #12204]
	ldr	w10, [sp, #12216]
	lsl	w10, w10, #6
	str	w10, [sp, #12216]
	ldr	w10, [sp, #12212]
	lsl	w10, w10, #6
	str	w10, [sp, #12212]
	ldr	w10, [sp, #12204]
	cmp	wzr, w10
	b.ge	LBB1_615
; %bb.575:
	ldr	w10, [sp, #12228]
	cmp	w10, #255
	b.ne	LBB1_605
; %bb.576:
	ldr	w10, [sp, #12216]
	cbz	w10, LBB1_604
; %bb.577:
	ldr	w10, [sp, #12240]
	ldr	w11, [sp, #12236]
	str	w10, [sp, #12520]
	str	w11, [sp, #12516]
	ldr	w10, [sp, #12520]
	str	w10, [sp, #12544]
	ldr	w10, [sp, #12544]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12512]
	ldr	w10, [sp, #12520]
	str	w10, [sp, #12540]
	ldr	w10, [sp, #12540]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_579
; %bb.578:
	ldr	w10, [sp, #12540]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_579:                               ; %float32_is_signaling_nan.exit350
	and	w10, w10, #0x1
	str	w10, [sp, #12508]
	ldr	w10, [sp, #12516]
	str	w10, [sp, #12536]
	ldr	w10, [sp, #12536]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12504]
	ldr	w10, [sp, #12516]
	str	w10, [sp, #12532]
	ldr	w10, [sp, #12532]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_581
; %bb.580:
	ldr	w10, [sp, #12532]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_581:                               ; %float32_is_signaling_nan.exit349
	and	w10, w10, #0x1
	str	w10, [sp, #12500]
	ldr	w10, [sp, #12520]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12520]
	ldr	w10, [sp, #12516]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12516]
	ldr	w10, [sp, #12508]
	ldr	w11, [sp, #12500]
	orr	w10, w10, w11
	cbz	w10, LBB1_583
; %bb.582:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #12528]
	ldr	w10, [sp, #12528]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_583:
	ldr	w10, [sp, #12508]
	cbz	w10, LBB1_590
; %bb.584:
	ldr	w10, [sp, #12500]
	cbz	w10, LBB1_586
; %bb.585:
	b	LBB1_594
LBB1_586:
	ldr	w10, [sp, #12504]
	cbz	w10, LBB1_588
; %bb.587:
	ldr	w10, [sp, #12516]
	b	LBB1_589
LBB1_588:
	ldr	w10, [sp, #12520]
LBB1_589:
	str	w10, [sp, #12524]
	b	LBB1_603
LBB1_590:
	ldr	w10, [sp, #12512]
	cbz	w10, LBB1_602
; %bb.591:
	ldr	w10, [sp, #12500]
	ldr	w11, [sp, #12504]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_593
; %bb.592:
	ldr	w10, [sp, #12520]
	str	w10, [sp, #12524]
	b	LBB1_603
LBB1_593:
	b	LBB1_594
LBB1_594:
	ldr	w10, [sp, #12520]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12516]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_596
; %bb.595:
	ldr	w10, [sp, #12516]
	str	w10, [sp, #12524]
	b	LBB1_603
LBB1_596:
	ldr	w10, [sp, #12516]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12520]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_598
; %bb.597:
	ldr	w10, [sp, #12520]
	str	w10, [sp, #12524]
	b	LBB1_603
LBB1_598:
	ldr	w10, [sp, #12520]
	ldr	w11, [sp, #12516]
	cmp	w10, w11
	b.hs	LBB1_600
; %bb.599:
	ldr	w10, [sp, #12520]
	b	LBB1_601
LBB1_600:
	ldr	w10, [sp, #12516]
LBB1_601:
	str	w10, [sp, #12524]
	b	LBB1_603
LBB1_602:
	ldr	w10, [sp, #12516]
	str	w10, [sp, #12524]
LBB1_603:                               ; %propagateFloat32NaN.exit348
	ldr	w10, [sp, #12524]
	str	w10, [sp, #12244]
	b	LBB1_730
LBB1_604:
	ldr	w10, [sp, #12240]
	str	w10, [sp, #12244]
	b	LBB1_730
LBB1_605:
	ldr	w10, [sp, #12224]
	cbnz	w10, LBB1_607
; %bb.606:
	ldr	w10, [sp, #12204]
	sub	w10, w10, #1
	str	w10, [sp, #12204]
	b	LBB1_608
LBB1_607:
	ldr	w10, [sp, #12212]
	orr	w10, w10, #0x20000000
	str	w10, [sp, #12212]
LBB1_608:
	ldr	w10, [sp, #12212]
	ldr	w11, [sp, #12204]
	str	w10, [sp, #12496]
	str	w11, [sp, #12492]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #4020
	str	x10, [x9, #3616]
	ldr	w10, [sp, #12492]
	cbnz	w10, LBB1_610
; %bb.609:
	ldr	w10, [sp, #12496]
	str	w10, [sp, #12476]
	b	LBB1_614
LBB1_610:
	ldr	w10, [sp, #12492]
	cmp	w10, #32
	b.ge	LBB1_612
; %bb.611:
	ldr	w10, [sp, #12496]
	ldr	w11, [sp, #12492]
	lsr	w10, w10, w11
	ldr	w11, [sp, #12496]
	ldr	w12, [sp, #12492]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #12476]
	b	LBB1_613
LBB1_612:
	ldr	w10, [sp, #12496]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #12476]
LBB1_613:
	b	LBB1_614
LBB1_614:                               ; %shift32RightJamming.exit347
	ldr	w10, [sp, #12476]
	ldr	x11, [x9, #3616]
	str	w10, [x11]
	ldr	w10, [sp, #12228]
	str	w10, [sp, #12220]
	b	LBB1_689
LBB1_615:
	ldr	w10, [sp, #12204]
	tbz	w10, #31, LBB1_656
; %bb.616:
	ldr	w10, [sp, #12224]
	cmp	w10, #255
	b.ne	LBB1_646
; %bb.617:
	ldr	w10, [sp, #12212]
	cbz	w10, LBB1_645
; %bb.618:
	ldr	w10, [sp, #12240]
	ldr	w11, [sp, #12236]
	str	w10, [sp, #12448]
	str	w11, [sp, #12444]
	ldr	w10, [sp, #12448]
	str	w10, [sp, #12472]
	ldr	w10, [sp, #12472]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12440]
	ldr	w10, [sp, #12448]
	str	w10, [sp, #12468]
	ldr	w10, [sp, #12468]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_620
; %bb.619:
	ldr	w10, [sp, #12468]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_620:                               ; %float32_is_signaling_nan.exit346
	and	w10, w10, #0x1
	str	w10, [sp, #12436]
	ldr	w10, [sp, #12444]
	str	w10, [sp, #12464]
	ldr	w10, [sp, #12464]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12432]
	ldr	w10, [sp, #12444]
	str	w10, [sp, #12460]
	ldr	w10, [sp, #12460]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_622
; %bb.621:
	ldr	w10, [sp, #12460]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_622:                               ; %float32_is_signaling_nan.exit345
	and	w10, w10, #0x1
	str	w10, [sp, #12428]
	ldr	w10, [sp, #12448]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12448]
	ldr	w10, [sp, #12444]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12444]
	ldr	w10, [sp, #12436]
	ldr	w11, [sp, #12428]
	orr	w10, w10, w11
	cbz	w10, LBB1_624
; %bb.623:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #12456]
	ldr	w10, [sp, #12456]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_624:
	ldr	w10, [sp, #12436]
	cbz	w10, LBB1_631
; %bb.625:
	ldr	w10, [sp, #12428]
	cbz	w10, LBB1_627
; %bb.626:
	b	LBB1_635
LBB1_627:
	ldr	w10, [sp, #12432]
	cbz	w10, LBB1_629
; %bb.628:
	ldr	w10, [sp, #12444]
	b	LBB1_630
LBB1_629:
	ldr	w10, [sp, #12448]
LBB1_630:
	str	w10, [sp, #12452]
	b	LBB1_644
LBB1_631:
	ldr	w10, [sp, #12440]
	cbz	w10, LBB1_643
; %bb.632:
	ldr	w10, [sp, #12428]
	ldr	w11, [sp, #12432]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_634
; %bb.633:
	ldr	w10, [sp, #12448]
	str	w10, [sp, #12452]
	b	LBB1_644
LBB1_634:
	b	LBB1_635
LBB1_635:
	ldr	w10, [sp, #12448]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12444]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_637
; %bb.636:
	ldr	w10, [sp, #12444]
	str	w10, [sp, #12452]
	b	LBB1_644
LBB1_637:
	ldr	w10, [sp, #12444]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12448]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_639
; %bb.638:
	ldr	w10, [sp, #12448]
	str	w10, [sp, #12452]
	b	LBB1_644
LBB1_639:
	ldr	w10, [sp, #12448]
	ldr	w11, [sp, #12444]
	cmp	w10, w11
	b.hs	LBB1_641
; %bb.640:
	ldr	w10, [sp, #12448]
	b	LBB1_642
LBB1_641:
	ldr	w10, [sp, #12444]
LBB1_642:
	str	w10, [sp, #12452]
	b	LBB1_644
LBB1_643:
	ldr	w10, [sp, #12444]
	str	w10, [sp, #12452]
LBB1_644:                               ; %propagateFloat32NaN.exit344
	ldr	w10, [sp, #12452]
	str	w10, [sp, #12244]
	b	LBB1_730
LBB1_645:
	ldr	w10, [sp, #12232]
	str	w10, [sp, #12424]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #12420]
	str	wzr, [sp, #12416]
	ldr	w10, [sp, #12424]
	ldr	w11, [sp, #12420]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #12416]
	add	w10, w10, w11
	str	w10, [sp, #12244]
	b	LBB1_730
LBB1_646:
	ldr	w10, [sp, #12228]
	cbnz	w10, LBB1_648
; %bb.647:
	ldr	w10, [sp, #12204]
	add	w10, w10, #1
	str	w10, [sp, #12204]
	b	LBB1_649
LBB1_648:
	ldr	w10, [sp, #12216]
	orr	w10, w10, #0x20000000
	str	w10, [sp, #12216]
LBB1_649:
	ldr	w10, [sp, #12216]
	ldr	w11, [sp, #12204]
	neg	w11, w11
	str	w10, [sp, #12412]
	str	w11, [sp, #12408]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #4024
	str	x10, [x9, #3536]
	ldr	w10, [sp, #12408]
	cbnz	w10, LBB1_651
; %bb.650:
	ldr	w10, [sp, #12412]
	str	w10, [sp, #12396]
	b	LBB1_655
LBB1_651:
	ldr	w10, [sp, #12408]
	cmp	w10, #32
	b.ge	LBB1_653
; %bb.652:
	ldr	w10, [sp, #12412]
	ldr	w11, [sp, #12408]
	lsr	w10, w10, w11
	ldr	w11, [sp, #12412]
	ldr	w12, [sp, #12408]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #12396]
	b	LBB1_654
LBB1_653:
	ldr	w10, [sp, #12412]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #12396]
LBB1_654:
	b	LBB1_655
LBB1_655:                               ; %shift32RightJamming.exit343
	ldr	w10, [sp, #12396]
	ldr	x11, [x9, #3536]
	str	w10, [x11]
	ldr	w10, [sp, #12224]
	str	w10, [sp, #12220]
	b	LBB1_689
LBB1_656:
	ldr	w10, [sp, #12228]
	cmp	w10, #255
	b.ne	LBB1_686
; %bb.657:
	ldr	w10, [sp, #12216]
	ldr	w11, [sp, #12212]
	orr	w10, w10, w11
	cbz	w10, LBB1_685
; %bb.658:
	ldr	w10, [sp, #12240]
	ldr	w11, [sp, #12236]
	str	w10, [sp, #12368]
	str	w11, [sp, #12364]
	ldr	w10, [sp, #12368]
	str	w10, [sp, #12392]
	ldr	w10, [sp, #12392]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12360]
	ldr	w10, [sp, #12368]
	str	w10, [sp, #12388]
	ldr	w10, [sp, #12388]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_660
; %bb.659:
	ldr	w10, [sp, #12388]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_660:                               ; %float32_is_signaling_nan.exit342
	and	w10, w10, #0x1
	str	w10, [sp, #12356]
	ldr	w10, [sp, #12364]
	str	w10, [sp, #12384]
	ldr	w10, [sp, #12384]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12352]
	ldr	w10, [sp, #12364]
	str	w10, [sp, #12380]
	ldr	w10, [sp, #12380]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_662
; %bb.661:
	ldr	w10, [sp, #12380]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_662:                               ; %float32_is_signaling_nan.exit341
	and	w10, w10, #0x1
	str	w10, [sp, #12348]
	ldr	w10, [sp, #12368]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12368]
	ldr	w10, [sp, #12364]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12364]
	ldr	w10, [sp, #12356]
	ldr	w11, [sp, #12348]
	orr	w10, w10, w11
	cbz	w10, LBB1_664
; %bb.663:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #12376]
	ldr	w10, [sp, #12376]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_664:
	ldr	w10, [sp, #12356]
	cbz	w10, LBB1_671
; %bb.665:
	ldr	w10, [sp, #12348]
	cbz	w10, LBB1_667
; %bb.666:
	b	LBB1_675
LBB1_667:
	ldr	w10, [sp, #12352]
	cbz	w10, LBB1_669
; %bb.668:
	ldr	w10, [sp, #12364]
	b	LBB1_670
LBB1_669:
	ldr	w10, [sp, #12368]
LBB1_670:
	str	w10, [sp, #12372]
	b	LBB1_684
LBB1_671:
	ldr	w10, [sp, #12360]
	cbz	w10, LBB1_683
; %bb.672:
	ldr	w10, [sp, #12348]
	ldr	w11, [sp, #12352]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_674
; %bb.673:
	ldr	w10, [sp, #12368]
	str	w10, [sp, #12372]
	b	LBB1_684
LBB1_674:
	b	LBB1_675
LBB1_675:
	ldr	w10, [sp, #12368]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12364]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_677
; %bb.676:
	ldr	w10, [sp, #12364]
	str	w10, [sp, #12372]
	b	LBB1_684
LBB1_677:
	ldr	w10, [sp, #12364]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12368]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_679
; %bb.678:
	ldr	w10, [sp, #12368]
	str	w10, [sp, #12372]
	b	LBB1_684
LBB1_679:
	ldr	w10, [sp, #12368]
	ldr	w11, [sp, #12364]
	cmp	w10, w11
	b.hs	LBB1_681
; %bb.680:
	ldr	w10, [sp, #12368]
	b	LBB1_682
LBB1_681:
	ldr	w10, [sp, #12364]
LBB1_682:
	str	w10, [sp, #12372]
	b	LBB1_684
LBB1_683:
	ldr	w10, [sp, #12364]
	str	w10, [sp, #12372]
LBB1_684:                               ; %propagateFloat32NaN.exit340
	ldr	w10, [sp, #12372]
	str	w10, [sp, #12244]
	b	LBB1_730
LBB1_685:
	ldr	w10, [sp, #12240]
	str	w10, [sp, #12244]
	b	LBB1_730
LBB1_686:
	ldr	w10, [sp, #12228]
	cbnz	w10, LBB1_688
; %bb.687:
	ldr	w10, [sp, #12232]
	ldr	w11, [sp, #12216]
	ldr	w12, [sp, #12212]
	add	w11, w11, w12
	lsr	w11, w11, #6
	str	w10, [sp, #12344]
	str	wzr, [sp, #12340]
	str	w11, [sp, #12336]
	ldr	w10, [sp, #12344]
	ldr	w11, [sp, #12340]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #12336]
	add	w10, w10, w11
	str	w10, [sp, #12244]
	b	LBB1_730
LBB1_688:
	ldr	w10, [sp, #12216]
	mov	w11, #1073741824                ; =0x40000000
	add	w10, w10, w11
	ldr	w11, [sp, #12212]
	add	w10, w10, w11
	str	w10, [sp, #12208]
	ldr	w10, [sp, #12228]
	str	w10, [sp, #12220]
	b	LBB1_692
LBB1_689:
	ldr	w10, [sp, #12216]
	orr	w10, w10, #0x20000000
	str	w10, [sp, #12216]
	ldr	w10, [sp, #12216]
	ldr	w11, [sp, #12212]
	add	w10, w10, w11
	lsl	w10, w10, #1
	str	w10, [sp, #12208]
	ldr	w10, [sp, #12220]
	sub	w10, w10, #1
	str	w10, [sp, #12220]
	ldr	w10, [sp, #12208]
	tbz	w10, #31, LBB1_691
; %bb.690:
	ldr	w10, [sp, #12216]
	ldr	w11, [sp, #12212]
	add	w10, w10, w11
	str	w10, [sp, #12208]
	ldr	w10, [sp, #12220]
	add	w10, w10, #1
	str	w10, [sp, #12220]
LBB1_691:
	b	LBB1_692
LBB1_692:
	ldr	w10, [sp, #12232]
	ldr	w11, [sp, #12220]
	ldr	w12, [sp, #12208]
	str	w10, [sp, #12276]
	str	w11, [sp, #12272]
	str	w12, [sp, #12268]
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	str	w10, [sp, #12264]
	ldr	w10, [sp, #12264]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #12260]
	mov	w10, #64                        ; =0x40
	str	w10, [sp, #12256]
	ldr	w10, [sp, #12260]
	cbnz	w10, LBB1_704
; %bb.693:
	ldr	w10, [sp, #12264]
	cmp	w10, #1
	b.ne	LBB1_695
; %bb.694:
	str	wzr, [sp, #12256]
	b	LBB1_703
LBB1_695:
	mov	w10, #127                       ; =0x7f
	str	w10, [sp, #12256]
	ldr	w10, [sp, #12276]
	cbz	w10, LBB1_699
; %bb.696:
	ldr	w10, [sp, #12264]
	cmp	w10, #3
	b.ne	LBB1_698
; %bb.697:
	str	wzr, [sp, #12256]
LBB1_698:
	b	LBB1_702
LBB1_699:
	ldr	w10, [sp, #12264]
	cmp	w10, #2
	b.ne	LBB1_701
; %bb.700:
	str	wzr, [sp, #12256]
LBB1_701:
	b	LBB1_702
LBB1_702:
	b	LBB1_703
LBB1_703:
	b	LBB1_704
LBB1_704:
	ldr	w10, [sp, #12268]
	and	w10, w10, #0x7f
	str	w10, [sp, #12252]
	ldr	w10, [sp, #12272]
	uxth	w10, w10
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.gt	LBB1_724
; %bb.705:
	ldr	w10, [sp, #12272]
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.lt	LBB1_708
; %bb.706:
	ldr	w10, [sp, #12272]
	cmp	w10, #253
	b.ne	LBB1_709
; %bb.707:
	ldr	w10, [sp, #12268]
	ldr	w11, [sp, #12256]
	add	w10, w10, w11
	tbz	w10, #31, LBB1_709
LBB1_708:
	mov	w10, #5                         ; =0x5
	str	w10, [sp, #12332]
	ldr	w10, [sp, #12332]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #12276]
	str	w10, [sp, #12328]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #12324]
	str	wzr, [sp, #12320]
	ldr	w10, [sp, #12328]
	ldr	w11, [sp, #12324]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #12320]
	add	w10, w10, w11
	ldr	w11, [sp, #12256]
	cmp	w11, #0
	cset	w11, eq
	and	w11, w11, #0x1
	sub	w10, w10, w11
	str	w10, [sp, #12280]
	b	LBB1_729
LBB1_709:
	ldr	w10, [sp, #12272]
	tbz	w10, #31, LBB1_723
; %bb.710:
	adrp	x10, l_movlite_inline_float_detect_tininess@PAGE
	add	x10, x10, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w11, [x10]
	mov	w10, #1                         ; =0x1
	cmp	w11, #1
	b.eq	LBB1_713
; %bb.711:
	ldr	w11, [sp, #12272]
	mov	w10, #1                         ; =0x1
	cmn	w11, #1
	b.lt	LBB1_713
; %bb.712:
	ldr	w10, [sp, #12268]
	ldr	w11, [sp, #12256]
	add	w10, w10, w11
	mov	w11, #-2147483648               ; =0x80000000
	cmp	w10, w11
	cset	w10, lo
LBB1_713:
	and	w10, w10, #0x1
	str	w10, [sp, #12248]
	ldr	w10, [sp, #12268]
	ldr	w11, [sp, #12272]
	neg	w11, w11
	str	w10, [sp, #12316]
	str	w11, [sp, #12312]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #4076
	str	x10, [x9, #3440]
	ldr	w10, [sp, #12312]
	cbnz	w10, LBB1_715
; %bb.714:
	ldr	w10, [sp, #12316]
	str	w10, [sp, #12300]
	b	LBB1_719
LBB1_715:
	ldr	w10, [sp, #12312]
	cmp	w10, #32
	b.ge	LBB1_717
; %bb.716:
	ldr	w10, [sp, #12316]
	ldr	w11, [sp, #12312]
	lsr	w10, w10, w11
	ldr	w11, [sp, #12316]
	ldr	w12, [sp, #12312]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #12300]
	b	LBB1_718
LBB1_717:
	ldr	w10, [sp, #12316]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #12300]
LBB1_718:
	b	LBB1_719
LBB1_719:                               ; %shift32RightJamming.exit339
	ldr	w10, [sp, #12300]
	ldr	x11, [x9, #3440]
	str	w10, [x11]
	str	wzr, [sp, #12272]
	ldr	w10, [sp, #12268]
	and	w10, w10, #0x7f
	str	w10, [sp, #12252]
	ldr	w10, [sp, #12248]
	cbz	w10, LBB1_722
; %bb.720:
	ldr	w10, [sp, #12252]
	cbz	w10, LBB1_722
; %bb.721:
	mov	w10, #2                         ; =0x2
	str	w10, [sp, #12296]
	ldr	w10, [sp, #12296]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_722:
	b	LBB1_723
LBB1_723:
	b	LBB1_724
LBB1_724:
	ldr	w10, [sp, #12252]
	cbz	w10, LBB1_726
; %bb.725:
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w10, w10, #0x1
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_726:
	ldr	w10, [sp, #12268]
	ldr	w11, [sp, #12256]
	add	w10, w10, w11
	lsr	w10, w10, #7
	str	w10, [sp, #12268]
	ldr	w10, [sp, #12252]
	eor	w10, w10, #0x40
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	ldr	w11, [sp, #12260]
	and	w10, w10, w11
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #12268]
	and	w10, w11, w10
	str	w10, [sp, #12268]
	ldr	w10, [sp, #12268]
	cbnz	w10, LBB1_728
; %bb.727:
	str	wzr, [sp, #12272]
LBB1_728:
	ldr	w10, [sp, #12276]
	ldr	w11, [sp, #12272]
	ldr	w12, [sp, #12268]
	str	w10, [sp, #12292]
	str	w11, [sp, #12288]
	str	w12, [sp, #12284]
	ldr	w10, [sp, #12292]
	ldr	w11, [sp, #12288]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #12284]
	add	w10, w10, w11
	str	w10, [sp, #12280]
LBB1_729:                               ; %roundAndPackFloat32.exit338
	ldr	w10, [sp, #12280]
	str	w10, [sp, #12244]
LBB1_730:                               ; %addFloat32Sigs.exit337
	ldr	w10, [sp, #12244]
	str	w10, [sp, #12200]
LBB1_731:                               ; %float32_sub.exit336
	ldr	w10, [sp, #12200]
	fmov	s1, w10
	fmov	w10, s0
	fmov	w11, s1
	str	w10, [sp, #11792]
	str	w11, [sp, #11788]
	ldr	w10, [sp, #11792]
	str	w10, [sp, #12180]
	ldr	w10, [sp, #12180]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #11760]
	ldr	w10, [sp, #11792]
	str	w10, [sp, #12176]
	ldr	w10, [sp, #12176]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #11772]
	ldr	w10, [sp, #11792]
	str	w10, [sp, #12172]
	ldr	w10, [sp, #12172]
	lsr	w10, w10, #31
	str	w10, [sp, #11784]
	ldr	w10, [sp, #11788]
	str	w10, [sp, #12168]
	ldr	w10, [sp, #12168]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #11756]
	ldr	w10, [sp, #11788]
	str	w10, [sp, #12164]
	ldr	w10, [sp, #12164]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #11768]
	ldr	w10, [sp, #11788]
	str	w10, [sp, #12160]
	ldr	w10, [sp, #12160]
	lsr	w10, w10, #31
	str	w10, [sp, #11780]
	ldr	w10, [sp, #11784]
	ldr	w11, [sp, #11780]
	eor	w10, w10, w11
	str	w10, [sp, #11776]
	ldr	w10, [sp, #11772]
	cmp	w10, #255
	b.ne	LBB1_765
; %bb.732:
	ldr	w10, [sp, #11760]
	cbnz	w10, LBB1_735
; %bb.733:
	ldr	w10, [sp, #11768]
	cmp	w10, #255
	b.ne	LBB1_762
; %bb.734:
	ldr	w10, [sp, #11756]
	cbz	w10, LBB1_762
LBB1_735:
	ldr	w10, [sp, #11792]
	ldr	w11, [sp, #11788]
	str	w10, [sp, #12132]
	str	w11, [sp, #12128]
	ldr	w10, [sp, #12132]
	str	w10, [sp, #12156]
	ldr	w10, [sp, #12156]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12124]
	ldr	w10, [sp, #12132]
	str	w10, [sp, #12152]
	ldr	w10, [sp, #12152]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_737
; %bb.736:
	ldr	w10, [sp, #12152]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_737:                               ; %float32_is_signaling_nan.exit335
	and	w10, w10, #0x1
	str	w10, [sp, #12120]
	ldr	w10, [sp, #12128]
	str	w10, [sp, #12148]
	ldr	w10, [sp, #12148]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12116]
	ldr	w10, [sp, #12128]
	str	w10, [sp, #12144]
	ldr	w10, [sp, #12144]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_739
; %bb.738:
	ldr	w10, [sp, #12144]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_739:                               ; %float32_is_signaling_nan.exit334
	and	w10, w10, #0x1
	str	w10, [sp, #12112]
	ldr	w10, [sp, #12132]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12132]
	ldr	w10, [sp, #12128]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12128]
	ldr	w10, [sp, #12120]
	ldr	w11, [sp, #12112]
	orr	w10, w10, w11
	cbz	w10, LBB1_741
; %bb.740:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #12140]
	ldr	w10, [sp, #12140]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_741:
	ldr	w10, [sp, #12120]
	cbz	w10, LBB1_748
; %bb.742:
	ldr	w10, [sp, #12112]
	cbz	w10, LBB1_744
; %bb.743:
	b	LBB1_752
LBB1_744:
	ldr	w10, [sp, #12116]
	cbz	w10, LBB1_746
; %bb.745:
	ldr	w10, [sp, #12128]
	b	LBB1_747
LBB1_746:
	ldr	w10, [sp, #12132]
LBB1_747:
	str	w10, [sp, #12136]
	b	LBB1_761
LBB1_748:
	ldr	w10, [sp, #12124]
	cbz	w10, LBB1_760
; %bb.749:
	ldr	w10, [sp, #12112]
	ldr	w11, [sp, #12116]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_751
; %bb.750:
	ldr	w10, [sp, #12132]
	str	w10, [sp, #12136]
	b	LBB1_761
LBB1_751:
	b	LBB1_752
LBB1_752:
	ldr	w10, [sp, #12132]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12128]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_754
; %bb.753:
	ldr	w10, [sp, #12128]
	str	w10, [sp, #12136]
	b	LBB1_761
LBB1_754:
	ldr	w10, [sp, #12128]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12132]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_756
; %bb.755:
	ldr	w10, [sp, #12132]
	str	w10, [sp, #12136]
	b	LBB1_761
LBB1_756:
	ldr	w10, [sp, #12132]
	ldr	w11, [sp, #12128]
	cmp	w10, w11
	b.hs	LBB1_758
; %bb.757:
	ldr	w10, [sp, #12132]
	b	LBB1_759
LBB1_758:
	ldr	w10, [sp, #12128]
LBB1_759:
	str	w10, [sp, #12136]
	b	LBB1_761
LBB1_760:
	ldr	w10, [sp, #12128]
	str	w10, [sp, #12136]
LBB1_761:                               ; %propagateFloat32NaN.exit333
	ldr	w10, [sp, #12136]
	str	w10, [sp, #11796]
	b	LBB1_853
LBB1_762:
	ldr	w10, [sp, #11768]
	ldr	w11, [sp, #11756]
	orr	w10, w10, w11
	cbnz	w10, LBB1_764
; %bb.763:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #12108]
	ldr	w10, [sp, #12108]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #11796]
	b	LBB1_853
LBB1_764:
	ldr	w10, [sp, #11776]
	str	w10, [sp, #12104]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #12100]
	str	wzr, [sp, #12096]
	ldr	w10, [sp, #12104]
	ldr	w11, [sp, #12100]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #12096]
	add	w10, w10, w11
	str	w10, [sp, #11796]
	b	LBB1_853
LBB1_765:
	ldr	w10, [sp, #11768]
	cmp	w10, #255
	b.ne	LBB1_797
; %bb.766:
	ldr	w10, [sp, #11756]
	cbz	w10, LBB1_794
; %bb.767:
	ldr	w10, [sp, #11792]
	ldr	w11, [sp, #11788]
	str	w10, [sp, #12068]
	str	w11, [sp, #12064]
	ldr	w10, [sp, #12068]
	str	w10, [sp, #12092]
	ldr	w10, [sp, #12092]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12060]
	ldr	w10, [sp, #12068]
	str	w10, [sp, #12088]
	ldr	w10, [sp, #12088]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_769
; %bb.768:
	ldr	w10, [sp, #12088]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_769:                               ; %float32_is_signaling_nan.exit332
	and	w10, w10, #0x1
	str	w10, [sp, #12056]
	ldr	w10, [sp, #12064]
	str	w10, [sp, #12084]
	ldr	w10, [sp, #12084]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #12052]
	ldr	w10, [sp, #12064]
	str	w10, [sp, #12080]
	ldr	w10, [sp, #12080]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_771
; %bb.770:
	ldr	w10, [sp, #12080]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_771:                               ; %float32_is_signaling_nan.exit331
	and	w10, w10, #0x1
	str	w10, [sp, #12048]
	ldr	w10, [sp, #12068]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12068]
	ldr	w10, [sp, #12064]
	orr	w10, w10, #0x400000
	str	w10, [sp, #12064]
	ldr	w10, [sp, #12056]
	ldr	w11, [sp, #12048]
	orr	w10, w10, w11
	cbz	w10, LBB1_773
; %bb.772:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #12076]
	ldr	w10, [sp, #12076]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_773:
	ldr	w10, [sp, #12056]
	cbz	w10, LBB1_780
; %bb.774:
	ldr	w10, [sp, #12048]
	cbz	w10, LBB1_776
; %bb.775:
	b	LBB1_784
LBB1_776:
	ldr	w10, [sp, #12052]
	cbz	w10, LBB1_778
; %bb.777:
	ldr	w10, [sp, #12064]
	b	LBB1_779
LBB1_778:
	ldr	w10, [sp, #12068]
LBB1_779:
	str	w10, [sp, #12072]
	b	LBB1_793
LBB1_780:
	ldr	w10, [sp, #12060]
	cbz	w10, LBB1_792
; %bb.781:
	ldr	w10, [sp, #12048]
	ldr	w11, [sp, #12052]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_783
; %bb.782:
	ldr	w10, [sp, #12068]
	str	w10, [sp, #12072]
	b	LBB1_793
LBB1_783:
	b	LBB1_784
LBB1_784:
	ldr	w10, [sp, #12068]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12064]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_786
; %bb.785:
	ldr	w10, [sp, #12064]
	str	w10, [sp, #12072]
	b	LBB1_793
LBB1_786:
	ldr	w10, [sp, #12064]
	lsl	w10, w10, #1
	ldr	w11, [sp, #12068]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_788
; %bb.787:
	ldr	w10, [sp, #12068]
	str	w10, [sp, #12072]
	b	LBB1_793
LBB1_788:
	ldr	w10, [sp, #12068]
	ldr	w11, [sp, #12064]
	cmp	w10, w11
	b.hs	LBB1_790
; %bb.789:
	ldr	w10, [sp, #12068]
	b	LBB1_791
LBB1_790:
	ldr	w10, [sp, #12064]
LBB1_791:
	str	w10, [sp, #12072]
	b	LBB1_793
LBB1_792:
	ldr	w10, [sp, #12064]
	str	w10, [sp, #12072]
LBB1_793:                               ; %propagateFloat32NaN.exit330
	ldr	w10, [sp, #12072]
	str	w10, [sp, #11796]
	b	LBB1_853
LBB1_794:
	ldr	w10, [sp, #11772]
	ldr	w11, [sp, #11760]
	orr	w10, w10, w11
	cbnz	w10, LBB1_796
; %bb.795:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #12044]
	ldr	w10, [sp, #12044]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #11796]
	b	LBB1_853
LBB1_796:
	ldr	w10, [sp, #11776]
	str	w10, [sp, #12040]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #12036]
	str	wzr, [sp, #12032]
	ldr	w10, [sp, #12040]
	ldr	w11, [sp, #12036]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #12032]
	add	w10, w10, w11
	str	w10, [sp, #11796]
	b	LBB1_853
LBB1_797:
	ldr	w10, [sp, #11772]
	cbnz	w10, LBB1_805
; %bb.798:
	ldr	w10, [sp, #11760]
	cbnz	w10, LBB1_800
; %bb.799:
	ldr	w10, [sp, #11776]
	str	w10, [sp, #12028]
	str	wzr, [sp, #12024]
	str	wzr, [sp, #12020]
	ldr	w10, [sp, #12028]
	ldr	w11, [sp, #12024]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #12020]
	add	w10, w10, w11
	str	w10, [sp, #11796]
	b	LBB1_853
LBB1_800:
	ldr	w10, [sp, #11760]
	str	w10, [sp, #12008]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3580
	str	x10, [x9, #3136]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3568
	str	x10, [x9, #3128]
	ldr	w10, [sp, #12008]
	str	w10, [sp, #12016]
	str	wzr, [sp, #12012]
	ldr	w10, [sp, #12016]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_802
; %bb.801:
	ldr	w10, [sp, #12012]
	add	w10, w10, #16
	str	w10, [sp, #12012]
	ldr	w10, [sp, #12016]
	lsl	w10, w10, #16
	str	w10, [sp, #12016]
LBB1_802:
	ldr	w10, [sp, #12016]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_804
; %bb.803:
	ldr	w10, [sp, #12012]
	add	w10, w10, #8
	str	w10, [sp, #12012]
	ldr	w10, [sp, #12016]
	lsl	w10, w10, #8
	str	w10, [sp, #12016]
LBB1_804:                               ; %countLeadingZeros32.exit329
	ldr	w10, [sp, #12016]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #12012]
	add	w10, w11, w10
	str	w10, [sp, #12012]
	ldr	w10, [sp, #12012]
	sub	w10, w10, #8
	str	w10, [sp, #11988]
	ldr	w10, [sp, #12008]
	ldr	w11, [sp, #11988]
	lsl	w10, w10, w11
	ldr	x11, [x9, #3128]
	str	w10, [x11]
	ldr	w10, [sp, #11988]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #3136]
	str	w10, [x11]
LBB1_805:
	ldr	w10, [sp, #11768]
	cbnz	w10, LBB1_813
; %bb.806:
	ldr	w10, [sp, #11756]
	cbnz	w10, LBB1_808
; %bb.807:
	ldr	w10, [sp, #11776]
	str	w10, [sp, #11984]
	str	wzr, [sp, #11980]
	str	wzr, [sp, #11976]
	ldr	w10, [sp, #11984]
	ldr	w11, [sp, #11980]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11976]
	add	w10, w10, w11
	str	w10, [sp, #11796]
	b	LBB1_853
LBB1_808:
	ldr	w10, [sp, #11756]
	str	w10, [sp, #11964]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3576
	str	x10, [x9, #3088]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3564
	str	x10, [x9, #3080]
	ldr	w10, [sp, #11964]
	str	w10, [sp, #11972]
	str	wzr, [sp, #11968]
	ldr	w10, [sp, #11972]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_810
; %bb.809:
	ldr	w10, [sp, #11968]
	add	w10, w10, #16
	str	w10, [sp, #11968]
	ldr	w10, [sp, #11972]
	lsl	w10, w10, #16
	str	w10, [sp, #11972]
LBB1_810:
	ldr	w10, [sp, #11972]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_812
; %bb.811:
	ldr	w10, [sp, #11968]
	add	w10, w10, #8
	str	w10, [sp, #11968]
	ldr	w10, [sp, #11972]
	lsl	w10, w10, #8
	str	w10, [sp, #11972]
LBB1_812:                               ; %countLeadingZeros32.exit328
	ldr	w10, [sp, #11972]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #11968]
	add	w10, w11, w10
	str	w10, [sp, #11968]
	ldr	w10, [sp, #11968]
	sub	w10, w10, #8
	str	w10, [sp, #11940]
	ldr	w10, [sp, #11964]
	ldr	w11, [sp, #11940]
	lsl	w10, w10, w11
	ldr	x11, [x9, #3080]
	str	w10, [x11]
	ldr	w10, [sp, #11940]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #3088]
	str	w10, [x11]
LBB1_813:
	ldr	w10, [sp, #11772]
	ldr	w11, [sp, #11768]
	add	w10, w10, w11
	sub	w10, w10, #127
	str	w10, [sp, #11764]
	ldr	w10, [sp, #11760]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #7
	str	w10, [sp, #11760]
	ldr	w10, [sp, #11756]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #8
	str	w10, [sp, #11756]
	ldr	w10, [sp, #11760]
	ldr	w11, [sp, #11756]
	str	w10, [sp, #11936]
	str	w11, [sp, #11932]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3560
	str	x10, [x9, #3056]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3556
	str	x10, [x9, #3048]
	ldr	w10, [sp, #11936]
	strh	w10, [x9, #3044]
	ldr	w10, [sp, #11936]
	lsr	w10, w10, #16
	strh	w10, [x9, #3046]
	ldr	w10, [sp, #11932]
	strh	w10, [x9, #3040]
	ldr	w10, [sp, #11932]
	lsr	w10, w10, #16
	strh	w10, [x9, #3042]
	ldrh	w10, [x9, #3044]
	ldrh	w11, [x9, #3040]
	mul	w10, w10, w11
	str	w10, [sp, #11888]
	ldrh	w10, [x9, #3044]
	ldrh	w11, [x9, #3042]
	mul	w10, w10, w11
	str	w10, [sp, #11896]
	ldrh	w10, [x9, #3046]
	ldrh	w11, [x9, #3040]
	mul	w10, w10, w11
	str	w10, [sp, #11892]
	ldrh	w10, [x9, #3046]
	ldrh	w11, [x9, #3042]
	mul	w10, w10, w11
	str	w10, [sp, #11900]
	ldr	w10, [sp, #11892]
	ldr	w11, [sp, #11896]
	add	w10, w11, w10
	str	w10, [sp, #11896]
	ldr	w10, [sp, #11896]
	ldr	w11, [sp, #11892]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #11896]
	lsr	w11, w11, #16
	add	w10, w11, w10, lsl #16
	ldr	w11, [sp, #11900]
	add	w10, w11, w10
	str	w10, [sp, #11900]
	ldr	w10, [sp, #11896]
	lsl	w10, w10, #16
	str	w10, [sp, #11896]
	ldr	w10, [sp, #11896]
	ldr	w11, [sp, #11888]
	add	w10, w11, w10
	str	w10, [sp, #11888]
	ldr	w10, [sp, #11888]
	ldr	w11, [sp, #11896]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #11900]
	add	w10, w11, w10
	str	w10, [sp, #11900]
	ldr	w10, [sp, #11888]
	ldr	x11, [x9, #3048]
	str	w10, [x11]
	ldr	w10, [sp, #11900]
	ldr	x11, [x9, #3056]
	str	w10, [x11]
	ldr	w10, [sp, #11748]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	ldr	w11, [sp, #11752]
	orr	w10, w11, w10
	str	w10, [sp, #11752]
	ldr	w10, [sp, #11752]
	cmp	wzr, w10, lsl #1
	b.gt	LBB1_815
; %bb.814:
	ldr	w10, [sp, #11752]
	lsl	w10, w10, #1
	str	w10, [sp, #11752]
	ldr	w10, [sp, #11764]
	sub	w10, w10, #1
	str	w10, [sp, #11764]
LBB1_815:
	ldr	w10, [sp, #11776]
	ldr	w11, [sp, #11764]
	ldr	w12, [sp, #11752]
	str	w10, [sp, #11828]
	str	w11, [sp, #11824]
	str	w12, [sp, #11820]
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	str	w10, [sp, #11816]
	ldr	w10, [sp, #11816]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #11812]
	mov	w10, #64                        ; =0x40
	str	w10, [sp, #11808]
	ldr	w10, [sp, #11812]
	cbnz	w10, LBB1_827
; %bb.816:
	ldr	w10, [sp, #11816]
	cmp	w10, #1
	b.ne	LBB1_818
; %bb.817:
	str	wzr, [sp, #11808]
	b	LBB1_826
LBB1_818:
	mov	w10, #127                       ; =0x7f
	str	w10, [sp, #11808]
	ldr	w10, [sp, #11828]
	cbz	w10, LBB1_822
; %bb.819:
	ldr	w10, [sp, #11816]
	cmp	w10, #3
	b.ne	LBB1_821
; %bb.820:
	str	wzr, [sp, #11808]
LBB1_821:
	b	LBB1_825
LBB1_822:
	ldr	w10, [sp, #11816]
	cmp	w10, #2
	b.ne	LBB1_824
; %bb.823:
	str	wzr, [sp, #11808]
LBB1_824:
	b	LBB1_825
LBB1_825:
	b	LBB1_826
LBB1_826:
	b	LBB1_827
LBB1_827:
	ldr	w10, [sp, #11820]
	and	w10, w10, #0x7f
	str	w10, [sp, #11804]
	ldr	w10, [sp, #11824]
	uxth	w10, w10
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.gt	LBB1_847
; %bb.828:
	ldr	w10, [sp, #11824]
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.lt	LBB1_831
; %bb.829:
	ldr	w10, [sp, #11824]
	cmp	w10, #253
	b.ne	LBB1_832
; %bb.830:
	ldr	w10, [sp, #11820]
	ldr	w11, [sp, #11808]
	add	w10, w10, w11
	tbz	w10, #31, LBB1_832
LBB1_831:
	mov	w10, #5                         ; =0x5
	str	w10, [sp, #11884]
	ldr	w10, [sp, #11884]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #11828]
	str	w10, [sp, #11880]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #11876]
	str	wzr, [sp, #11872]
	ldr	w10, [sp, #11880]
	ldr	w11, [sp, #11876]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11872]
	add	w10, w10, w11
	ldr	w11, [sp, #11808]
	cmp	w11, #0
	cset	w11, eq
	and	w11, w11, #0x1
	sub	w10, w10, w11
	str	w10, [sp, #11832]
	b	LBB1_852
LBB1_832:
	ldr	w10, [sp, #11824]
	tbz	w10, #31, LBB1_846
; %bb.833:
	adrp	x10, l_movlite_inline_float_detect_tininess@PAGE
	add	x10, x10, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w11, [x10]
	mov	w10, #1                         ; =0x1
	cmp	w11, #1
	b.eq	LBB1_836
; %bb.834:
	ldr	w11, [sp, #11824]
	mov	w10, #1                         ; =0x1
	cmn	w11, #1
	b.lt	LBB1_836
; %bb.835:
	ldr	w10, [sp, #11820]
	ldr	w11, [sp, #11808]
	add	w10, w10, w11
	mov	w11, #-2147483648               ; =0x80000000
	cmp	w10, w11
	cset	w10, lo
LBB1_836:
	and	w10, w10, #0x1
	str	w10, [sp, #11800]
	ldr	w10, [sp, #11820]
	ldr	w11, [sp, #11824]
	neg	w11, w11
	str	w10, [sp, #11868]
	str	w11, [sp, #11864]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3628
	str	x10, [x9, #2992]
	ldr	w10, [sp, #11864]
	cbnz	w10, LBB1_838
; %bb.837:
	ldr	w10, [sp, #11868]
	str	w10, [sp, #11852]
	b	LBB1_842
LBB1_838:
	ldr	w10, [sp, #11864]
	cmp	w10, #32
	b.ge	LBB1_840
; %bb.839:
	ldr	w10, [sp, #11868]
	ldr	w11, [sp, #11864]
	lsr	w10, w10, w11
	ldr	w11, [sp, #11868]
	ldr	w12, [sp, #11864]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #11852]
	b	LBB1_841
LBB1_840:
	ldr	w10, [sp, #11868]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #11852]
LBB1_841:
	b	LBB1_842
LBB1_842:                               ; %shift32RightJamming.exit327
	ldr	w10, [sp, #11852]
	ldr	x11, [x9, #2992]
	str	w10, [x11]
	str	wzr, [sp, #11824]
	ldr	w10, [sp, #11820]
	and	w10, w10, #0x7f
	str	w10, [sp, #11804]
	ldr	w10, [sp, #11800]
	cbz	w10, LBB1_845
; %bb.843:
	ldr	w10, [sp, #11804]
	cbz	w10, LBB1_845
; %bb.844:
	mov	w10, #2                         ; =0x2
	str	w10, [sp, #11848]
	ldr	w10, [sp, #11848]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_845:
	b	LBB1_846
LBB1_846:
	b	LBB1_847
LBB1_847:
	ldr	w10, [sp, #11804]
	cbz	w10, LBB1_849
; %bb.848:
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w10, w10, #0x1
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_849:
	ldr	w10, [sp, #11820]
	ldr	w11, [sp, #11808]
	add	w10, w10, w11
	lsr	w10, w10, #7
	str	w10, [sp, #11820]
	ldr	w10, [sp, #11804]
	eor	w10, w10, #0x40
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	ldr	w11, [sp, #11812]
	and	w10, w10, w11
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #11820]
	and	w10, w11, w10
	str	w10, [sp, #11820]
	ldr	w10, [sp, #11820]
	cbnz	w10, LBB1_851
; %bb.850:
	str	wzr, [sp, #11824]
LBB1_851:
	ldr	w10, [sp, #11828]
	ldr	w11, [sp, #11824]
	ldr	w12, [sp, #11820]
	str	w10, [sp, #11844]
	str	w11, [sp, #11840]
	str	w12, [sp, #11836]
	ldr	w10, [sp, #11844]
	ldr	w11, [sp, #11840]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11836]
	add	w10, w10, w11
	str	w10, [sp, #11832]
LBB1_852:                               ; %roundAndPackFloat32.exit326
	ldr	w10, [sp, #11832]
	str	w10, [sp, #11796]
LBB1_853:                               ; %float32_mul.exit325
	ldr	w10, [sp, #11796]
	fmov	s0, w10
	str	s0, [sp, #40]
	ldr	s0, [sp, #52]
	ldr	s1, [sp, #44]
	fmov	w10, s0
	fmov	w11, s1
	str	w10, [sp, #11352]
	str	w11, [sp, #11348]
	ldr	w10, [sp, #11352]
	str	w10, [sp, #11744]
	ldr	w10, [sp, #11744]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #11320]
	ldr	w10, [sp, #11352]
	str	w10, [sp, #11740]
	ldr	w10, [sp, #11740]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #11332]
	ldr	w10, [sp, #11352]
	str	w10, [sp, #11736]
	ldr	w10, [sp, #11736]
	lsr	w10, w10, #31
	str	w10, [sp, #11344]
	ldr	w10, [sp, #11348]
	str	w10, [sp, #11732]
	ldr	w10, [sp, #11732]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #11316]
	ldr	w10, [sp, #11348]
	str	w10, [sp, #11728]
	ldr	w10, [sp, #11728]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #11328]
	ldr	w10, [sp, #11348]
	str	w10, [sp, #11724]
	ldr	w10, [sp, #11724]
	lsr	w10, w10, #31
	str	w10, [sp, #11340]
	ldr	w10, [sp, #11344]
	ldr	w11, [sp, #11340]
	eor	w10, w10, w11
	str	w10, [sp, #11336]
	ldr	w10, [sp, #11332]
	cmp	w10, #255
	b.ne	LBB1_887
; %bb.854:
	ldr	w10, [sp, #11320]
	cbnz	w10, LBB1_857
; %bb.855:
	ldr	w10, [sp, #11328]
	cmp	w10, #255
	b.ne	LBB1_884
; %bb.856:
	ldr	w10, [sp, #11316]
	cbz	w10, LBB1_884
LBB1_857:
	ldr	w10, [sp, #11352]
	ldr	w11, [sp, #11348]
	str	w10, [sp, #11696]
	str	w11, [sp, #11692]
	ldr	w10, [sp, #11696]
	str	w10, [sp, #11720]
	ldr	w10, [sp, #11720]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #11688]
	ldr	w10, [sp, #11696]
	str	w10, [sp, #11716]
	ldr	w10, [sp, #11716]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_859
; %bb.858:
	ldr	w10, [sp, #11716]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_859:                               ; %float32_is_signaling_nan.exit324
	and	w10, w10, #0x1
	str	w10, [sp, #11684]
	ldr	w10, [sp, #11692]
	str	w10, [sp, #11712]
	ldr	w10, [sp, #11712]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #11680]
	ldr	w10, [sp, #11692]
	str	w10, [sp, #11708]
	ldr	w10, [sp, #11708]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_861
; %bb.860:
	ldr	w10, [sp, #11708]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_861:                               ; %float32_is_signaling_nan.exit323
	and	w10, w10, #0x1
	str	w10, [sp, #11676]
	ldr	w10, [sp, #11696]
	orr	w10, w10, #0x400000
	str	w10, [sp, #11696]
	ldr	w10, [sp, #11692]
	orr	w10, w10, #0x400000
	str	w10, [sp, #11692]
	ldr	w10, [sp, #11684]
	ldr	w11, [sp, #11676]
	orr	w10, w10, w11
	cbz	w10, LBB1_863
; %bb.862:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #11704]
	ldr	w10, [sp, #11704]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_863:
	ldr	w10, [sp, #11684]
	cbz	w10, LBB1_870
; %bb.864:
	ldr	w10, [sp, #11676]
	cbz	w10, LBB1_866
; %bb.865:
	b	LBB1_874
LBB1_866:
	ldr	w10, [sp, #11680]
	cbz	w10, LBB1_868
; %bb.867:
	ldr	w10, [sp, #11692]
	b	LBB1_869
LBB1_868:
	ldr	w10, [sp, #11696]
LBB1_869:
	str	w10, [sp, #11700]
	b	LBB1_883
LBB1_870:
	ldr	w10, [sp, #11688]
	cbz	w10, LBB1_882
; %bb.871:
	ldr	w10, [sp, #11676]
	ldr	w11, [sp, #11680]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_873
; %bb.872:
	ldr	w10, [sp, #11696]
	str	w10, [sp, #11700]
	b	LBB1_883
LBB1_873:
	b	LBB1_874
LBB1_874:
	ldr	w10, [sp, #11696]
	lsl	w10, w10, #1
	ldr	w11, [sp, #11692]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_876
; %bb.875:
	ldr	w10, [sp, #11692]
	str	w10, [sp, #11700]
	b	LBB1_883
LBB1_876:
	ldr	w10, [sp, #11692]
	lsl	w10, w10, #1
	ldr	w11, [sp, #11696]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_878
; %bb.877:
	ldr	w10, [sp, #11696]
	str	w10, [sp, #11700]
	b	LBB1_883
LBB1_878:
	ldr	w10, [sp, #11696]
	ldr	w11, [sp, #11692]
	cmp	w10, w11
	b.hs	LBB1_880
; %bb.879:
	ldr	w10, [sp, #11696]
	b	LBB1_881
LBB1_880:
	ldr	w10, [sp, #11692]
LBB1_881:
	str	w10, [sp, #11700]
	b	LBB1_883
LBB1_882:
	ldr	w10, [sp, #11692]
	str	w10, [sp, #11700]
LBB1_883:                               ; %propagateFloat32NaN.exit322
	ldr	w10, [sp, #11700]
	str	w10, [sp, #11356]
	b	LBB1_975
LBB1_884:
	ldr	w10, [sp, #11328]
	ldr	w11, [sp, #11316]
	orr	w10, w10, w11
	cbnz	w10, LBB1_886
; %bb.885:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #11672]
	ldr	w10, [sp, #11672]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #11356]
	b	LBB1_975
LBB1_886:
	ldr	w10, [sp, #11336]
	str	w10, [sp, #11668]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #11664]
	str	wzr, [sp, #11660]
	ldr	w10, [sp, #11668]
	ldr	w11, [sp, #11664]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11660]
	add	w10, w10, w11
	str	w10, [sp, #11356]
	b	LBB1_975
LBB1_887:
	ldr	w10, [sp, #11328]
	cmp	w10, #255
	b.ne	LBB1_919
; %bb.888:
	ldr	w10, [sp, #11316]
	cbz	w10, LBB1_916
; %bb.889:
	ldr	w10, [sp, #11352]
	ldr	w11, [sp, #11348]
	str	w10, [sp, #11632]
	str	w11, [sp, #11628]
	ldr	w10, [sp, #11632]
	str	w10, [sp, #11656]
	ldr	w10, [sp, #11656]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #11624]
	ldr	w10, [sp, #11632]
	str	w10, [sp, #11652]
	ldr	w10, [sp, #11652]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_891
; %bb.890:
	ldr	w10, [sp, #11652]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_891:                               ; %float32_is_signaling_nan.exit321
	and	w10, w10, #0x1
	str	w10, [sp, #11620]
	ldr	w10, [sp, #11628]
	str	w10, [sp, #11648]
	ldr	w10, [sp, #11648]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #11616]
	ldr	w10, [sp, #11628]
	str	w10, [sp, #11644]
	ldr	w10, [sp, #11644]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_893
; %bb.892:
	ldr	w10, [sp, #11644]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_893:                               ; %float32_is_signaling_nan.exit320
	and	w10, w10, #0x1
	str	w10, [sp, #11612]
	ldr	w10, [sp, #11632]
	orr	w10, w10, #0x400000
	str	w10, [sp, #11632]
	ldr	w10, [sp, #11628]
	orr	w10, w10, #0x400000
	str	w10, [sp, #11628]
	ldr	w10, [sp, #11620]
	ldr	w11, [sp, #11612]
	orr	w10, w10, w11
	cbz	w10, LBB1_895
; %bb.894:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #11640]
	ldr	w10, [sp, #11640]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_895:
	ldr	w10, [sp, #11620]
	cbz	w10, LBB1_902
; %bb.896:
	ldr	w10, [sp, #11612]
	cbz	w10, LBB1_898
; %bb.897:
	b	LBB1_906
LBB1_898:
	ldr	w10, [sp, #11616]
	cbz	w10, LBB1_900
; %bb.899:
	ldr	w10, [sp, #11628]
	b	LBB1_901
LBB1_900:
	ldr	w10, [sp, #11632]
LBB1_901:
	str	w10, [sp, #11636]
	b	LBB1_915
LBB1_902:
	ldr	w10, [sp, #11624]
	cbz	w10, LBB1_914
; %bb.903:
	ldr	w10, [sp, #11612]
	ldr	w11, [sp, #11616]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_905
; %bb.904:
	ldr	w10, [sp, #11632]
	str	w10, [sp, #11636]
	b	LBB1_915
LBB1_905:
	b	LBB1_906
LBB1_906:
	ldr	w10, [sp, #11632]
	lsl	w10, w10, #1
	ldr	w11, [sp, #11628]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_908
; %bb.907:
	ldr	w10, [sp, #11628]
	str	w10, [sp, #11636]
	b	LBB1_915
LBB1_908:
	ldr	w10, [sp, #11628]
	lsl	w10, w10, #1
	ldr	w11, [sp, #11632]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_910
; %bb.909:
	ldr	w10, [sp, #11632]
	str	w10, [sp, #11636]
	b	LBB1_915
LBB1_910:
	ldr	w10, [sp, #11632]
	ldr	w11, [sp, #11628]
	cmp	w10, w11
	b.hs	LBB1_912
; %bb.911:
	ldr	w10, [sp, #11632]
	b	LBB1_913
LBB1_912:
	ldr	w10, [sp, #11628]
LBB1_913:
	str	w10, [sp, #11636]
	b	LBB1_915
LBB1_914:
	ldr	w10, [sp, #11628]
	str	w10, [sp, #11636]
LBB1_915:                               ; %propagateFloat32NaN.exit319
	ldr	w10, [sp, #11636]
	str	w10, [sp, #11356]
	b	LBB1_975
LBB1_916:
	ldr	w10, [sp, #11332]
	ldr	w11, [sp, #11320]
	orr	w10, w10, w11
	cbnz	w10, LBB1_918
; %bb.917:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #11608]
	ldr	w10, [sp, #11608]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #11356]
	b	LBB1_975
LBB1_918:
	ldr	w10, [sp, #11336]
	str	w10, [sp, #11604]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #11600]
	str	wzr, [sp, #11596]
	ldr	w10, [sp, #11604]
	ldr	w11, [sp, #11600]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11596]
	add	w10, w10, w11
	str	w10, [sp, #11356]
	b	LBB1_975
LBB1_919:
	ldr	w10, [sp, #11332]
	cbnz	w10, LBB1_927
; %bb.920:
	ldr	w10, [sp, #11320]
	cbnz	w10, LBB1_922
; %bb.921:
	ldr	w10, [sp, #11336]
	str	w10, [sp, #11592]
	str	wzr, [sp, #11588]
	str	wzr, [sp, #11584]
	ldr	w10, [sp, #11592]
	ldr	w11, [sp, #11588]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11584]
	add	w10, w10, w11
	str	w10, [sp, #11356]
	b	LBB1_975
LBB1_922:
	ldr	w10, [sp, #11320]
	str	w10, [sp, #11572]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3140
	str	x10, [x9, #2696]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3128
	str	x10, [x9, #2688]
	ldr	w10, [sp, #11572]
	str	w10, [sp, #11580]
	str	wzr, [sp, #11576]
	ldr	w10, [sp, #11580]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_924
; %bb.923:
	ldr	w10, [sp, #11576]
	add	w10, w10, #16
	str	w10, [sp, #11576]
	ldr	w10, [sp, #11580]
	lsl	w10, w10, #16
	str	w10, [sp, #11580]
LBB1_924:
	ldr	w10, [sp, #11580]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_926
; %bb.925:
	ldr	w10, [sp, #11576]
	add	w10, w10, #8
	str	w10, [sp, #11576]
	ldr	w10, [sp, #11580]
	lsl	w10, w10, #8
	str	w10, [sp, #11580]
LBB1_926:                               ; %countLeadingZeros32.exit318
	ldr	w10, [sp, #11580]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #11576]
	add	w10, w11, w10
	str	w10, [sp, #11576]
	ldr	w10, [sp, #11576]
	sub	w10, w10, #8
	str	w10, [sp, #11548]
	ldr	w10, [sp, #11572]
	ldr	w11, [sp, #11548]
	lsl	w10, w10, w11
	ldr	x11, [x9, #2688]
	str	w10, [x11]
	ldr	w10, [sp, #11548]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #2696]
	str	w10, [x11]
LBB1_927:
	ldr	w10, [sp, #11328]
	cbnz	w10, LBB1_935
; %bb.928:
	ldr	w10, [sp, #11316]
	cbnz	w10, LBB1_930
; %bb.929:
	ldr	w10, [sp, #11336]
	str	w10, [sp, #11544]
	str	wzr, [sp, #11540]
	str	wzr, [sp, #11536]
	ldr	w10, [sp, #11544]
	ldr	w11, [sp, #11540]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11536]
	add	w10, w10, w11
	str	w10, [sp, #11356]
	b	LBB1_975
LBB1_930:
	ldr	w10, [sp, #11316]
	str	w10, [sp, #11524]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3136
	str	x10, [x9, #2648]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3124
	str	x10, [x9, #2640]
	ldr	w10, [sp, #11524]
	str	w10, [sp, #11532]
	str	wzr, [sp, #11528]
	ldr	w10, [sp, #11532]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_932
; %bb.931:
	ldr	w10, [sp, #11528]
	add	w10, w10, #16
	str	w10, [sp, #11528]
	ldr	w10, [sp, #11532]
	lsl	w10, w10, #16
	str	w10, [sp, #11532]
LBB1_932:
	ldr	w10, [sp, #11532]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_934
; %bb.933:
	ldr	w10, [sp, #11528]
	add	w10, w10, #8
	str	w10, [sp, #11528]
	ldr	w10, [sp, #11532]
	lsl	w10, w10, #8
	str	w10, [sp, #11532]
LBB1_934:                               ; %countLeadingZeros32.exit317
	ldr	w10, [sp, #11532]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #11528]
	add	w10, w11, w10
	str	w10, [sp, #11528]
	ldr	w10, [sp, #11528]
	sub	w10, w10, #8
	str	w10, [sp, #11500]
	ldr	w10, [sp, #11524]
	ldr	w11, [sp, #11500]
	lsl	w10, w10, w11
	ldr	x11, [x9, #2640]
	str	w10, [x11]
	ldr	w10, [sp, #11500]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #2648]
	str	w10, [x11]
LBB1_935:
	ldr	w10, [sp, #11332]
	ldr	w11, [sp, #11328]
	add	w10, w10, w11
	sub	w10, w10, #127
	str	w10, [sp, #11324]
	ldr	w10, [sp, #11320]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #7
	str	w10, [sp, #11320]
	ldr	w10, [sp, #11316]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #8
	str	w10, [sp, #11316]
	ldr	w10, [sp, #11320]
	ldr	w11, [sp, #11316]
	str	w10, [sp, #11496]
	str	w11, [sp, #11492]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3120
	str	x10, [x9, #2616]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3116
	str	x10, [x9, #2608]
	ldr	w10, [sp, #11496]
	strh	w10, [x9, #2604]
	ldr	w10, [sp, #11496]
	lsr	w10, w10, #16
	strh	w10, [x9, #2606]
	ldr	w10, [sp, #11492]
	strh	w10, [x9, #2600]
	ldr	w10, [sp, #11492]
	lsr	w10, w10, #16
	strh	w10, [x9, #2602]
	ldrh	w10, [x9, #2604]
	ldrh	w11, [x9, #2600]
	mul	w10, w10, w11
	str	w10, [sp, #11448]
	ldrh	w10, [x9, #2604]
	ldrh	w11, [x9, #2602]
	mul	w10, w10, w11
	str	w10, [sp, #11456]
	ldrh	w10, [x9, #2606]
	ldrh	w11, [x9, #2600]
	mul	w10, w10, w11
	str	w10, [sp, #11452]
	ldrh	w10, [x9, #2606]
	ldrh	w11, [x9, #2602]
	mul	w10, w10, w11
	str	w10, [sp, #11460]
	ldr	w10, [sp, #11452]
	ldr	w11, [sp, #11456]
	add	w10, w11, w10
	str	w10, [sp, #11456]
	ldr	w10, [sp, #11456]
	ldr	w11, [sp, #11452]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #11456]
	lsr	w11, w11, #16
	add	w10, w11, w10, lsl #16
	ldr	w11, [sp, #11460]
	add	w10, w11, w10
	str	w10, [sp, #11460]
	ldr	w10, [sp, #11456]
	lsl	w10, w10, #16
	str	w10, [sp, #11456]
	ldr	w10, [sp, #11456]
	ldr	w11, [sp, #11448]
	add	w10, w11, w10
	str	w10, [sp, #11448]
	ldr	w10, [sp, #11448]
	ldr	w11, [sp, #11456]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #11460]
	add	w10, w11, w10
	str	w10, [sp, #11460]
	ldr	w10, [sp, #11448]
	ldr	x11, [x9, #2608]
	str	w10, [x11]
	ldr	w10, [sp, #11460]
	ldr	x11, [x9, #2616]
	str	w10, [x11]
	ldr	w10, [sp, #11308]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	ldr	w11, [sp, #11312]
	orr	w10, w11, w10
	str	w10, [sp, #11312]
	ldr	w10, [sp, #11312]
	cmp	wzr, w10, lsl #1
	b.gt	LBB1_937
; %bb.936:
	ldr	w10, [sp, #11312]
	lsl	w10, w10, #1
	str	w10, [sp, #11312]
	ldr	w10, [sp, #11324]
	sub	w10, w10, #1
	str	w10, [sp, #11324]
LBB1_937:
	ldr	w10, [sp, #11336]
	ldr	w11, [sp, #11324]
	ldr	w12, [sp, #11312]
	str	w10, [sp, #11388]
	str	w11, [sp, #11384]
	str	w12, [sp, #11380]
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	str	w10, [sp, #11376]
	ldr	w10, [sp, #11376]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #11372]
	mov	w10, #64                        ; =0x40
	str	w10, [sp, #11368]
	ldr	w10, [sp, #11372]
	cbnz	w10, LBB1_949
; %bb.938:
	ldr	w10, [sp, #11376]
	cmp	w10, #1
	b.ne	LBB1_940
; %bb.939:
	str	wzr, [sp, #11368]
	b	LBB1_948
LBB1_940:
	mov	w10, #127                       ; =0x7f
	str	w10, [sp, #11368]
	ldr	w10, [sp, #11388]
	cbz	w10, LBB1_944
; %bb.941:
	ldr	w10, [sp, #11376]
	cmp	w10, #3
	b.ne	LBB1_943
; %bb.942:
	str	wzr, [sp, #11368]
LBB1_943:
	b	LBB1_947
LBB1_944:
	ldr	w10, [sp, #11376]
	cmp	w10, #2
	b.ne	LBB1_946
; %bb.945:
	str	wzr, [sp, #11368]
LBB1_946:
	b	LBB1_947
LBB1_947:
	b	LBB1_948
LBB1_948:
	b	LBB1_949
LBB1_949:
	ldr	w10, [sp, #11380]
	and	w10, w10, #0x7f
	str	w10, [sp, #11364]
	ldr	w10, [sp, #11384]
	uxth	w10, w10
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.gt	LBB1_969
; %bb.950:
	ldr	w10, [sp, #11384]
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.lt	LBB1_953
; %bb.951:
	ldr	w10, [sp, #11384]
	cmp	w10, #253
	b.ne	LBB1_954
; %bb.952:
	ldr	w10, [sp, #11380]
	ldr	w11, [sp, #11368]
	add	w10, w10, w11
	tbz	w10, #31, LBB1_954
LBB1_953:
	mov	w10, #5                         ; =0x5
	str	w10, [sp, #11444]
	ldr	w10, [sp, #11444]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #11388]
	str	w10, [sp, #11440]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #11436]
	str	wzr, [sp, #11432]
	ldr	w10, [sp, #11440]
	ldr	w11, [sp, #11436]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11432]
	add	w10, w10, w11
	ldr	w11, [sp, #11368]
	cmp	w11, #0
	cset	w11, eq
	and	w11, w11, #0x1
	sub	w10, w10, w11
	str	w10, [sp, #11392]
	b	LBB1_974
LBB1_954:
	ldr	w10, [sp, #11384]
	tbz	w10, #31, LBB1_968
; %bb.955:
	adrp	x10, l_movlite_inline_float_detect_tininess@PAGE
	add	x10, x10, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w11, [x10]
	mov	w10, #1                         ; =0x1
	cmp	w11, #1
	b.eq	LBB1_958
; %bb.956:
	ldr	w11, [sp, #11384]
	mov	w10, #1                         ; =0x1
	cmn	w11, #1
	b.lt	LBB1_958
; %bb.957:
	ldr	w10, [sp, #11380]
	ldr	w11, [sp, #11368]
	add	w10, w10, w11
	mov	w11, #-2147483648               ; =0x80000000
	cmp	w10, w11
	cset	w10, lo
LBB1_958:
	and	w10, w10, #0x1
	str	w10, [sp, #11360]
	ldr	w10, [sp, #11380]
	ldr	w11, [sp, #11384]
	neg	w11, w11
	str	w10, [sp, #11428]
	str	w11, [sp, #11424]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #3188
	str	x10, [x9, #2552]
	ldr	w10, [sp, #11424]
	cbnz	w10, LBB1_960
; %bb.959:
	ldr	w10, [sp, #11428]
	str	w10, [sp, #11412]
	b	LBB1_964
LBB1_960:
	ldr	w10, [sp, #11424]
	cmp	w10, #32
	b.ge	LBB1_962
; %bb.961:
	ldr	w10, [sp, #11428]
	ldr	w11, [sp, #11424]
	lsr	w10, w10, w11
	ldr	w11, [sp, #11428]
	ldr	w12, [sp, #11424]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #11412]
	b	LBB1_963
LBB1_962:
	ldr	w10, [sp, #11428]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #11412]
LBB1_963:
	b	LBB1_964
LBB1_964:                               ; %shift32RightJamming.exit316
	ldr	w10, [sp, #11412]
	ldr	x11, [x9, #2552]
	str	w10, [x11]
	str	wzr, [sp, #11384]
	ldr	w10, [sp, #11380]
	and	w10, w10, #0x7f
	str	w10, [sp, #11364]
	ldr	w10, [sp, #11360]
	cbz	w10, LBB1_967
; %bb.965:
	ldr	w10, [sp, #11364]
	cbz	w10, LBB1_967
; %bb.966:
	mov	w10, #2                         ; =0x2
	str	w10, [sp, #11408]
	ldr	w10, [sp, #11408]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_967:
	b	LBB1_968
LBB1_968:
	b	LBB1_969
LBB1_969:
	ldr	w10, [sp, #11364]
	cbz	w10, LBB1_971
; %bb.970:
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w10, w10, #0x1
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_971:
	ldr	w10, [sp, #11380]
	ldr	w11, [sp, #11368]
	add	w10, w10, w11
	lsr	w10, w10, #7
	str	w10, [sp, #11380]
	ldr	w10, [sp, #11364]
	eor	w10, w10, #0x40
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	ldr	w11, [sp, #11372]
	and	w10, w10, w11
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #11380]
	and	w10, w11, w10
	str	w10, [sp, #11380]
	ldr	w10, [sp, #11380]
	cbnz	w10, LBB1_973
; %bb.972:
	str	wzr, [sp, #11384]
LBB1_973:
	ldr	w10, [sp, #11388]
	ldr	w11, [sp, #11384]
	ldr	w12, [sp, #11380]
	str	w10, [sp, #11404]
	str	w11, [sp, #11400]
	str	w12, [sp, #11396]
	ldr	w10, [sp, #11404]
	ldr	w11, [sp, #11400]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11396]
	add	w10, w10, w11
	str	w10, [sp, #11392]
LBB1_974:                               ; %roundAndPackFloat32.exit315
	ldr	w10, [sp, #11392]
	str	w10, [sp, #11356]
LBB1_975:                               ; %float32_mul.exit314
	ldr	w10, [sp, #11356]
	fmov	s0, w10
	str	s0, [sp, #36]
	ldr	s0, [sp, #36]
	ldr	s1, [sp, #48]
	fmov	w10, s1
	str	w10, [sp, #10632]
	mov	w10, #1109917696                ; =0x42280000
	str	w10, [sp, #10628]
	ldr	w10, [sp, #10632]
	str	w10, [sp, #11304]
	ldr	w10, [sp, #11304]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #10600]
	ldr	w10, [sp, #10632]
	str	w10, [sp, #11300]
	ldr	w10, [sp, #11300]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #10612]
	ldr	w10, [sp, #10632]
	str	w10, [sp, #11296]
	ldr	w10, [sp, #11296]
	lsr	w10, w10, #31
	str	w10, [sp, #10624]
	ldr	w10, [sp, #10628]
	str	w10, [sp, #11292]
	ldr	w10, [sp, #11292]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #10596]
	ldr	w10, [sp, #10628]
	str	w10, [sp, #11288]
	ldr	w10, [sp, #11288]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #10608]
	ldr	w10, [sp, #10628]
	str	w10, [sp, #11284]
	ldr	w10, [sp, #11284]
	lsr	w10, w10, #31
	str	w10, [sp, #10620]
	ldr	w10, [sp, #10624]
	ldr	w11, [sp, #10620]
	eor	w10, w10, w11
	str	w10, [sp, #10616]
	ldr	w10, [sp, #10612]
	cmp	w10, #255
	b.ne	LBB1_1035
; %bb.976:
	ldr	w10, [sp, #10600]
	cbz	w10, LBB1_1004
; %bb.977:
	ldr	w10, [sp, #10632]
	ldr	w11, [sp, #10628]
	str	w10, [sp, #11256]
	str	w11, [sp, #11252]
	ldr	w10, [sp, #11256]
	str	w10, [sp, #11280]
	ldr	w10, [sp, #11280]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #11248]
	ldr	w10, [sp, #11256]
	str	w10, [sp, #11276]
	ldr	w10, [sp, #11276]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_979
; %bb.978:
	ldr	w10, [sp, #11276]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_979:                               ; %float32_is_signaling_nan.exit313
	and	w10, w10, #0x1
	str	w10, [sp, #11244]
	ldr	w10, [sp, #11252]
	str	w10, [sp, #11272]
	ldr	w10, [sp, #11272]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #11240]
	ldr	w10, [sp, #11252]
	str	w10, [sp, #11268]
	ldr	w10, [sp, #11268]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_981
; %bb.980:
	ldr	w10, [sp, #11268]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_981:                               ; %float32_is_signaling_nan.exit312
	and	w10, w10, #0x1
	str	w10, [sp, #11236]
	ldr	w10, [sp, #11256]
	orr	w10, w10, #0x400000
	str	w10, [sp, #11256]
	ldr	w10, [sp, #11252]
	orr	w10, w10, #0x400000
	str	w10, [sp, #11252]
	ldr	w10, [sp, #11244]
	ldr	w11, [sp, #11236]
	orr	w10, w10, w11
	cbz	w10, LBB1_983
; %bb.982:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #11264]
	ldr	w10, [sp, #11264]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_983:
	ldr	w10, [sp, #11244]
	cbz	w10, LBB1_990
; %bb.984:
	ldr	w10, [sp, #11236]
	cbz	w10, LBB1_986
; %bb.985:
	b	LBB1_994
LBB1_986:
	ldr	w10, [sp, #11240]
	cbz	w10, LBB1_988
; %bb.987:
	ldr	w10, [sp, #11252]
	b	LBB1_989
LBB1_988:
	ldr	w10, [sp, #11256]
LBB1_989:
	str	w10, [sp, #11260]
	b	LBB1_1003
LBB1_990:
	ldr	w10, [sp, #11248]
	cbz	w10, LBB1_1002
; %bb.991:
	ldr	w10, [sp, #11236]
	ldr	w11, [sp, #11240]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_993
; %bb.992:
	ldr	w10, [sp, #11256]
	str	w10, [sp, #11260]
	b	LBB1_1003
LBB1_993:
	b	LBB1_994
LBB1_994:
	ldr	w10, [sp, #11256]
	lsl	w10, w10, #1
	ldr	w11, [sp, #11252]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_996
; %bb.995:
	ldr	w10, [sp, #11252]
	str	w10, [sp, #11260]
	b	LBB1_1003
LBB1_996:
	ldr	w10, [sp, #11252]
	lsl	w10, w10, #1
	ldr	w11, [sp, #11256]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_998
; %bb.997:
	ldr	w10, [sp, #11256]
	str	w10, [sp, #11260]
	b	LBB1_1003
LBB1_998:
	ldr	w10, [sp, #11256]
	ldr	w11, [sp, #11252]
	cmp	w10, w11
	b.hs	LBB1_1000
; %bb.999:
	ldr	w10, [sp, #11256]
	b	LBB1_1001
LBB1_1000:
	ldr	w10, [sp, #11252]
LBB1_1001:
	str	w10, [sp, #11260]
	b	LBB1_1003
LBB1_1002:
	ldr	w10, [sp, #11252]
	str	w10, [sp, #11260]
LBB1_1003:                              ; %propagateFloat32NaN.exit311
	ldr	w10, [sp, #11260]
	str	w10, [sp, #10636]
	b	LBB1_1140
LBB1_1004:
	ldr	w10, [sp, #10608]
	cmp	w10, #255
	b.ne	LBB1_1034
; %bb.1005:
	ldr	w10, [sp, #10596]
	cbz	w10, LBB1_1033
; %bb.1006:
	ldr	w10, [sp, #10632]
	ldr	w11, [sp, #10628]
	str	w10, [sp, #11208]
	str	w11, [sp, #11204]
	ldr	w10, [sp, #11208]
	str	w10, [sp, #11232]
	ldr	w10, [sp, #11232]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #11200]
	ldr	w10, [sp, #11208]
	str	w10, [sp, #11228]
	ldr	w10, [sp, #11228]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1008
; %bb.1007:
	ldr	w10, [sp, #11228]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1008:                              ; %float32_is_signaling_nan.exit310
	and	w10, w10, #0x1
	str	w10, [sp, #11196]
	ldr	w10, [sp, #11204]
	str	w10, [sp, #11224]
	ldr	w10, [sp, #11224]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #11192]
	ldr	w10, [sp, #11204]
	str	w10, [sp, #11220]
	ldr	w10, [sp, #11220]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1010
; %bb.1009:
	ldr	w10, [sp, #11220]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1010:                              ; %float32_is_signaling_nan.exit309
	and	w10, w10, #0x1
	str	w10, [sp, #11188]
	ldr	w10, [sp, #11208]
	orr	w10, w10, #0x400000
	str	w10, [sp, #11208]
	ldr	w10, [sp, #11204]
	orr	w10, w10, #0x400000
	str	w10, [sp, #11204]
	ldr	w10, [sp, #11196]
	ldr	w11, [sp, #11188]
	orr	w10, w10, w11
	cbz	w10, LBB1_1012
; %bb.1011:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #11216]
	ldr	w10, [sp, #11216]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1012:
	ldr	w10, [sp, #11196]
	cbz	w10, LBB1_1019
; %bb.1013:
	ldr	w10, [sp, #11188]
	cbz	w10, LBB1_1015
; %bb.1014:
	b	LBB1_1023
LBB1_1015:
	ldr	w10, [sp, #11192]
	cbz	w10, LBB1_1017
; %bb.1016:
	ldr	w10, [sp, #11204]
	b	LBB1_1018
LBB1_1017:
	ldr	w10, [sp, #11208]
LBB1_1018:
	str	w10, [sp, #11212]
	b	LBB1_1032
LBB1_1019:
	ldr	w10, [sp, #11200]
	cbz	w10, LBB1_1031
; %bb.1020:
	ldr	w10, [sp, #11188]
	ldr	w11, [sp, #11192]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_1022
; %bb.1021:
	ldr	w10, [sp, #11208]
	str	w10, [sp, #11212]
	b	LBB1_1032
LBB1_1022:
	b	LBB1_1023
LBB1_1023:
	ldr	w10, [sp, #11208]
	lsl	w10, w10, #1
	ldr	w11, [sp, #11204]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1025
; %bb.1024:
	ldr	w10, [sp, #11204]
	str	w10, [sp, #11212]
	b	LBB1_1032
LBB1_1025:
	ldr	w10, [sp, #11204]
	lsl	w10, w10, #1
	ldr	w11, [sp, #11208]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1027
; %bb.1026:
	ldr	w10, [sp, #11208]
	str	w10, [sp, #11212]
	b	LBB1_1032
LBB1_1027:
	ldr	w10, [sp, #11208]
	ldr	w11, [sp, #11204]
	cmp	w10, w11
	b.hs	LBB1_1029
; %bb.1028:
	ldr	w10, [sp, #11208]
	b	LBB1_1030
LBB1_1029:
	ldr	w10, [sp, #11204]
LBB1_1030:
	str	w10, [sp, #11212]
	b	LBB1_1032
LBB1_1031:
	ldr	w10, [sp, #11204]
	str	w10, [sp, #11212]
LBB1_1032:                              ; %propagateFloat32NaN.exit308
	ldr	w10, [sp, #11212]
	str	w10, [sp, #10636]
	b	LBB1_1140
LBB1_1033:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #11184]
	ldr	w10, [sp, #11184]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #10636]
	b	LBB1_1140
LBB1_1034:
	ldr	w10, [sp, #10616]
	str	w10, [sp, #11180]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #11176]
	str	wzr, [sp, #11172]
	ldr	w10, [sp, #11180]
	ldr	w11, [sp, #11176]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11172]
	add	w10, w10, w11
	str	w10, [sp, #10636]
	b	LBB1_1140
LBB1_1035:
	ldr	w10, [sp, #10608]
	cmp	w10, #255
	b.ne	LBB1_1065
; %bb.1036:
	ldr	w10, [sp, #10596]
	cbz	w10, LBB1_1064
; %bb.1037:
	ldr	w10, [sp, #10632]
	ldr	w11, [sp, #10628]
	str	w10, [sp, #11144]
	str	w11, [sp, #11140]
	ldr	w10, [sp, #11144]
	str	w10, [sp, #11168]
	ldr	w10, [sp, #11168]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #11136]
	ldr	w10, [sp, #11144]
	str	w10, [sp, #11164]
	ldr	w10, [sp, #11164]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1039
; %bb.1038:
	ldr	w10, [sp, #11164]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1039:                              ; %float32_is_signaling_nan.exit307
	and	w10, w10, #0x1
	str	w10, [sp, #11132]
	ldr	w10, [sp, #11140]
	str	w10, [sp, #11160]
	ldr	w10, [sp, #11160]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #11128]
	ldr	w10, [sp, #11140]
	str	w10, [sp, #11156]
	ldr	w10, [sp, #11156]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1041
; %bb.1040:
	ldr	w10, [sp, #11156]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1041:                              ; %float32_is_signaling_nan.exit306
	and	w10, w10, #0x1
	str	w10, [sp, #11124]
	ldr	w10, [sp, #11144]
	orr	w10, w10, #0x400000
	str	w10, [sp, #11144]
	ldr	w10, [sp, #11140]
	orr	w10, w10, #0x400000
	str	w10, [sp, #11140]
	ldr	w10, [sp, #11132]
	ldr	w11, [sp, #11124]
	orr	w10, w10, w11
	cbz	w10, LBB1_1043
; %bb.1042:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #11152]
	ldr	w10, [sp, #11152]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1043:
	ldr	w10, [sp, #11132]
	cbz	w10, LBB1_1050
; %bb.1044:
	ldr	w10, [sp, #11124]
	cbz	w10, LBB1_1046
; %bb.1045:
	b	LBB1_1054
LBB1_1046:
	ldr	w10, [sp, #11128]
	cbz	w10, LBB1_1048
; %bb.1047:
	ldr	w10, [sp, #11140]
	b	LBB1_1049
LBB1_1048:
	ldr	w10, [sp, #11144]
LBB1_1049:
	str	w10, [sp, #11148]
	b	LBB1_1063
LBB1_1050:
	ldr	w10, [sp, #11136]
	cbz	w10, LBB1_1062
; %bb.1051:
	ldr	w10, [sp, #11124]
	ldr	w11, [sp, #11128]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_1053
; %bb.1052:
	ldr	w10, [sp, #11144]
	str	w10, [sp, #11148]
	b	LBB1_1063
LBB1_1053:
	b	LBB1_1054
LBB1_1054:
	ldr	w10, [sp, #11144]
	lsl	w10, w10, #1
	ldr	w11, [sp, #11140]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1056
; %bb.1055:
	ldr	w10, [sp, #11140]
	str	w10, [sp, #11148]
	b	LBB1_1063
LBB1_1056:
	ldr	w10, [sp, #11140]
	lsl	w10, w10, #1
	ldr	w11, [sp, #11144]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1058
; %bb.1057:
	ldr	w10, [sp, #11144]
	str	w10, [sp, #11148]
	b	LBB1_1063
LBB1_1058:
	ldr	w10, [sp, #11144]
	ldr	w11, [sp, #11140]
	cmp	w10, w11
	b.hs	LBB1_1060
; %bb.1059:
	ldr	w10, [sp, #11144]
	b	LBB1_1061
LBB1_1060:
	ldr	w10, [sp, #11140]
LBB1_1061:
	str	w10, [sp, #11148]
	b	LBB1_1063
LBB1_1062:
	ldr	w10, [sp, #11140]
	str	w10, [sp, #11148]
LBB1_1063:                              ; %propagateFloat32NaN.exit305
	ldr	w10, [sp, #11148]
	str	w10, [sp, #10636]
	b	LBB1_1140
LBB1_1064:
	ldr	w10, [sp, #10616]
	str	w10, [sp, #11120]
	str	wzr, [sp, #11116]
	str	wzr, [sp, #11112]
	ldr	w10, [sp, #11120]
	ldr	w11, [sp, #11116]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11112]
	add	w10, w10, w11
	str	w10, [sp, #10636]
	b	LBB1_1140
LBB1_1065:
	ldr	w10, [sp, #10608]
	cbnz	w10, LBB1_1075
; %bb.1066:
	ldr	w10, [sp, #10596]
	cbnz	w10, LBB1_1070
; %bb.1067:
	ldr	w10, [sp, #10612]
	ldr	w11, [sp, #10600]
	orr	w10, w10, w11
	cbnz	w10, LBB1_1069
; %bb.1068:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #11108]
	ldr	w10, [sp, #11108]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #10636]
	b	LBB1_1140
LBB1_1069:
	mov	w10, #8                         ; =0x8
	str	w10, [sp, #11104]
	ldr	w10, [sp, #11104]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #10616]
	str	w10, [sp, #11100]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #11096]
	str	wzr, [sp, #11092]
	ldr	w10, [sp, #11100]
	ldr	w11, [sp, #11096]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11092]
	add	w10, w10, w11
	str	w10, [sp, #10636]
	b	LBB1_1140
LBB1_1070:
	ldr	w10, [sp, #10596]
	str	w10, [sp, #11080]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2416
	str	x10, [x9, #2208]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2404
	str	x10, [x9, #2200]
	ldr	w10, [sp, #11080]
	str	w10, [sp, #11088]
	str	wzr, [sp, #11084]
	ldr	w10, [sp, #11088]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_1072
; %bb.1071:
	ldr	w10, [sp, #11084]
	add	w10, w10, #16
	str	w10, [sp, #11084]
	ldr	w10, [sp, #11088]
	lsl	w10, w10, #16
	str	w10, [sp, #11088]
LBB1_1072:
	ldr	w10, [sp, #11088]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_1074
; %bb.1073:
	ldr	w10, [sp, #11084]
	add	w10, w10, #8
	str	w10, [sp, #11084]
	ldr	w10, [sp, #11088]
	lsl	w10, w10, #8
	str	w10, [sp, #11088]
LBB1_1074:                              ; %countLeadingZeros32.exit304
	ldr	w10, [sp, #11088]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #11084]
	add	w10, w11, w10
	str	w10, [sp, #11084]
	ldr	w10, [sp, #11084]
	sub	w10, w10, #8
	str	w10, [sp, #11060]
	ldr	w10, [sp, #11080]
	ldr	w11, [sp, #11060]
	lsl	w10, w10, w11
	ldr	x11, [x9, #2200]
	str	w10, [x11]
	ldr	w10, [sp, #11060]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #2208]
	str	w10, [x11]
LBB1_1075:
	ldr	w10, [sp, #10612]
	cbnz	w10, LBB1_1083
; %bb.1076:
	ldr	w10, [sp, #10600]
	cbnz	w10, LBB1_1078
; %bb.1077:
	ldr	w10, [sp, #10616]
	str	w10, [sp, #11056]
	str	wzr, [sp, #11052]
	str	wzr, [sp, #11048]
	ldr	w10, [sp, #11056]
	ldr	w11, [sp, #11052]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #11048]
	add	w10, w10, w11
	str	w10, [sp, #10636]
	b	LBB1_1140
LBB1_1078:
	ldr	w10, [sp, #10600]
	str	w10, [sp, #11036]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2420
	str	x10, [x9, #2160]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2408
	str	x10, [x9, #2152]
	ldr	w10, [sp, #11036]
	str	w10, [sp, #11044]
	str	wzr, [sp, #11040]
	ldr	w10, [sp, #11044]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_1080
; %bb.1079:
	ldr	w10, [sp, #11040]
	add	w10, w10, #16
	str	w10, [sp, #11040]
	ldr	w10, [sp, #11044]
	lsl	w10, w10, #16
	str	w10, [sp, #11044]
LBB1_1080:
	ldr	w10, [sp, #11044]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_1082
; %bb.1081:
	ldr	w10, [sp, #11040]
	add	w10, w10, #8
	str	w10, [sp, #11040]
	ldr	w10, [sp, #11044]
	lsl	w10, w10, #8
	str	w10, [sp, #11044]
LBB1_1082:                              ; %countLeadingZeros32.exit303
	ldr	w10, [sp, #11044]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #11040]
	add	w10, w11, w10
	str	w10, [sp, #11040]
	ldr	w10, [sp, #11040]
	sub	w10, w10, #8
	str	w10, [sp, #11012]
	ldr	w10, [sp, #11036]
	ldr	w11, [sp, #11012]
	lsl	w10, w10, w11
	ldr	x11, [x9, #2152]
	str	w10, [x11]
	ldr	w10, [sp, #11012]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #2160]
	str	w10, [x11]
LBB1_1083:
	ldr	w10, [sp, #10612]
	ldr	w11, [sp, #10608]
	sub	w10, w10, w11
	add	w10, w10, #125
	str	w10, [sp, #10604]
	ldr	w10, [sp, #10600]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #7
	str	w10, [sp, #10600]
	ldr	w10, [sp, #10596]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #8
	str	w10, [sp, #10596]
	ldr	w10, [sp, #10596]
	ldr	w11, [sp, #10600]
	ldr	w12, [sp, #10600]
	add	w11, w11, w12
	cmp	w10, w11
	b.hi	LBB1_1085
; %bb.1084:
	ldr	w10, [sp, #10600]
	lsr	w10, w10, #1
	str	w10, [sp, #10600]
	ldr	w10, [sp, #10604]
	add	w10, w10, #1
	str	w10, [sp, #10604]
LBB1_1085:
	ldr	w10, [sp, #10600]
	ldr	w11, [sp, #10596]
	str	w10, [sp, #10884]
	str	wzr, [sp, #10880]
	str	w11, [sp, #10876]
	ldr	w10, [sp, #10876]
	ldr	w11, [sp, #10884]
	cmp	w10, w11
	b.hi	LBB1_1087
; %bb.1086:
	mov	w10, #-1                        ; =0xffffffff
	str	w10, [sp, #10888]
	b	LBB1_1097
LBB1_1087:
	ldr	w10, [sp, #10876]
	lsr	w10, w10, #16
	str	w10, [sp, #10872]
	ldr	w10, [sp, #10872]
	lsl	w10, w10, #16
	ldr	w11, [sp, #10884]
	cmp	w10, w11
	b.hi	LBB1_1089
; %bb.1088:
	mov	w10, #-65536                    ; =0xffff0000
	b	LBB1_1090
LBB1_1089:
	ldr	w10, [sp, #10884]
	ldr	w11, [sp, #10872]
	udiv	w10, w10, w11
	lsl	w10, w10, #16
LBB1_1090:
	str	w10, [sp, #10848]
	ldr	w10, [sp, #10876]
	ldr	w11, [sp, #10848]
	str	w10, [sp, #11008]
	str	w11, [sp, #11004]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2664
	str	x10, [x9, #2128]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2660
	str	x10, [x9, #2120]
	ldr	w10, [sp, #11008]
	strh	w10, [x9, #2116]
	ldr	w10, [sp, #11008]
	lsr	w10, w10, #16
	strh	w10, [x9, #2118]
	ldr	w10, [sp, #11004]
	strh	w10, [x9, #2112]
	ldr	w10, [sp, #11004]
	lsr	w10, w10, #16
	strh	w10, [x9, #2114]
	ldrh	w10, [x9, #2116]
	ldrh	w11, [x9, #2112]
	mul	w10, w10, w11
	str	w10, [sp, #10960]
	ldrh	w10, [x9, #2116]
	ldrh	w11, [x9, #2114]
	mul	w10, w10, w11
	str	w10, [sp, #10968]
	ldrh	w10, [x9, #2118]
	ldrh	w11, [x9, #2112]
	mul	w10, w10, w11
	str	w10, [sp, #10964]
	ldrh	w10, [x9, #2118]
	ldrh	w11, [x9, #2114]
	mul	w10, w10, w11
	str	w10, [sp, #10972]
	ldr	w10, [sp, #10964]
	ldr	w11, [sp, #10968]
	add	w10, w11, w10
	str	w10, [sp, #10968]
	ldr	w10, [sp, #10968]
	ldr	w11, [sp, #10964]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #10968]
	lsr	w11, w11, #16
	add	w10, w11, w10, lsl #16
	ldr	w11, [sp, #10972]
	add	w10, w11, w10
	str	w10, [sp, #10972]
	ldr	w10, [sp, #10968]
	lsl	w10, w10, #16
	str	w10, [sp, #10968]
	ldr	w10, [sp, #10968]
	ldr	w11, [sp, #10960]
	add	w10, w11, w10
	str	w10, [sp, #10960]
	ldr	w10, [sp, #10960]
	ldr	w11, [sp, #10968]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #10972]
	add	w10, w11, w10
	str	w10, [sp, #10972]
	ldr	w10, [sp, #10960]
	ldr	x11, [x9, #2120]
	str	w10, [x11]
	ldr	w10, [sp, #10972]
	ldr	x11, [x9, #2128]
	str	w10, [x11]
	ldr	w10, [sp, #10884]
	ldr	w11, [sp, #10880]
	ldr	w12, [sp, #10856]
	ldr	w13, [sp, #10852]
	str	w10, [sp, #10956]
	str	w11, [sp, #10952]
	str	w12, [sp, #10948]
	str	w13, [sp, #10944]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2672
	str	x10, [x9, #2072]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2668
	str	x10, [x9, #2064]
	ldr	w10, [sp, #10952]
	ldr	w11, [sp, #10944]
	sub	w10, w10, w11
	ldr	x11, [x9, #2064]
	str	w10, [x11]
	ldr	w10, [sp, #10956]
	ldr	w11, [sp, #10948]
	sub	w10, w10, w11
	ldr	w11, [sp, #10952]
	ldr	w12, [sp, #10944]
	cmp	w11, w12
	cset	w11, lo
	and	w11, w11, #0x1
	sub	w10, w10, w11
	ldr	x11, [x9, #2072]
	str	w10, [x11]
LBB1_1091:                              ; =>This Inner Loop Header: Depth=1
	ldr	w10, [sp, #10864]
	tbz	w10, #31, LBB1_1093
; %bb.1092:                             ;   in Loop: Header=BB1_1091 Depth=1
	ldr	w10, [sp, #10848]
	sub	w10, w10, #16, lsl #12          ; =65536
	str	w10, [sp, #10848]
	ldr	w10, [sp, #10876]
	lsl	w10, w10, #16
	str	w10, [sp, #10868]
	ldr	w10, [sp, #10864]
	ldr	w11, [sp, #10860]
	ldr	w12, [sp, #10872]
	ldr	w13, [sp, #10868]
	str	w10, [sp, #10924]
	str	w11, [sp, #10920]
	str	w12, [sp, #10916]
	str	w13, [sp, #10912]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2672
	str	x10, [x9, #2040]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2668
	str	x10, [x9, #2032]
	ldr	w10, [sp, #10920]
	ldr	w11, [sp, #10912]
	add	w10, w10, w11
	str	w10, [sp, #10892]
	ldr	w10, [sp, #10892]
	ldr	x11, [x9, #2032]
	str	w10, [x11]
	ldr	w10, [sp, #10924]
	ldr	w11, [sp, #10916]
	add	w10, w10, w11
	ldr	w11, [sp, #10892]
	ldr	w12, [sp, #10920]
	cmp	w11, w12
	cset	w11, lo
	and	w11, w11, #0x1
	add	w10, w10, w11
	ldr	x11, [x9, #2040]
	str	w10, [x11]
	b	LBB1_1091
LBB1_1093:
	ldr	w10, [sp, #10864]
	ldr	w11, [sp, #10860]
	lsr	w11, w11, #16
	orr	w10, w11, w10, lsl #16
	str	w10, [sp, #10864]
	ldr	w10, [sp, #10872]
	lsl	w10, w10, #16
	ldr	w11, [sp, #10864]
	cmp	w10, w11
	b.hi	LBB1_1095
; %bb.1094:
	mov	w10, #65535                     ; =0xffff
	b	LBB1_1096
LBB1_1095:
	ldr	w10, [sp, #10864]
	ldr	w11, [sp, #10872]
	udiv	w10, w10, w11
LBB1_1096:
	ldr	w11, [sp, #10848]
	orr	w10, w11, w10
	str	w10, [sp, #10848]
	ldr	w10, [sp, #10848]
	str	w10, [sp, #10888]
LBB1_1097:                              ; %estimateDiv64To32.exit302
	ldr	w10, [sp, #10888]
	str	w10, [sp, #10592]
	ldr	w10, [sp, #10592]
	and	w10, w10, #0x3f
	cmp	w10, #2
	b.hi	LBB1_1102
; %bb.1098:
	ldr	w10, [sp, #10596]
	ldr	w11, [sp, #10592]
	str	w10, [sp, #10844]
	str	w11, [sp, #10840]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2388
	str	x10, [x9, #1968]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2384
	str	x10, [x9, #1960]
	ldr	w10, [sp, #10844]
	strh	w10, [x9, #1956]
	ldr	w10, [sp, #10844]
	lsr	w10, w10, #16
	strh	w10, [x9, #1958]
	ldr	w10, [sp, #10840]
	strh	w10, [x9, #1952]
	ldr	w10, [sp, #10840]
	lsr	w10, w10, #16
	strh	w10, [x9, #1954]
	ldrh	w10, [x9, #1956]
	ldrh	w11, [x9, #1952]
	mul	w10, w10, w11
	str	w10, [sp, #10800]
	ldrh	w10, [x9, #1956]
	ldrh	w11, [x9, #1954]
	mul	w10, w10, w11
	str	w10, [sp, #10808]
	ldrh	w10, [x9, #1958]
	ldrh	w11, [x9, #1952]
	mul	w10, w10, w11
	str	w10, [sp, #10804]
	ldrh	w10, [x9, #1958]
	ldrh	w11, [x9, #1954]
	mul	w10, w10, w11
	str	w10, [sp, #10812]
	ldr	w10, [sp, #10804]
	ldr	w11, [sp, #10808]
	add	w10, w11, w10
	str	w10, [sp, #10808]
	ldr	w10, [sp, #10808]
	ldr	w11, [sp, #10804]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #10808]
	lsr	w11, w11, #16
	add	w10, w11, w10, lsl #16
	ldr	w11, [sp, #10812]
	add	w10, w11, w10
	str	w10, [sp, #10812]
	ldr	w10, [sp, #10808]
	lsl	w10, w10, #16
	str	w10, [sp, #10808]
	ldr	w10, [sp, #10808]
	ldr	w11, [sp, #10800]
	add	w10, w11, w10
	str	w10, [sp, #10800]
	ldr	w10, [sp, #10800]
	ldr	w11, [sp, #10808]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #10812]
	add	w10, w11, w10
	str	w10, [sp, #10812]
	ldr	w10, [sp, #10800]
	ldr	x11, [x9, #1960]
	str	w10, [x11]
	ldr	w10, [sp, #10812]
	ldr	x11, [x9, #1968]
	str	w10, [x11]
	ldr	w10, [sp, #10600]
	ldr	w11, [sp, #10580]
	ldr	w12, [sp, #10576]
	str	w10, [sp, #10796]
	str	wzr, [sp, #10792]
	str	w11, [sp, #10788]
	str	w12, [sp, #10784]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2396
	str	x10, [x9, #1912]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2392
	str	x10, [x9, #1904]
	ldr	w10, [sp, #10792]
	ldr	w11, [sp, #10784]
	sub	w10, w10, w11
	ldr	x11, [x9, #1904]
	str	w10, [x11]
	ldr	w10, [sp, #10796]
	ldr	w11, [sp, #10788]
	sub	w10, w10, w11
	ldr	w11, [sp, #10792]
	ldr	w12, [sp, #10784]
	cmp	w11, w12
	cset	w11, lo
	and	w11, w11, #0x1
	sub	w10, w10, w11
	ldr	x11, [x9, #1912]
	str	w10, [x11]
LBB1_1099:                              ; =>This Inner Loop Header: Depth=1
	ldr	w10, [sp, #10588]
	tbz	w10, #31, LBB1_1101
; %bb.1100:                             ;   in Loop: Header=BB1_1099 Depth=1
	ldr	w10, [sp, #10592]
	sub	w10, w10, #1
	str	w10, [sp, #10592]
	ldr	w10, [sp, #10588]
	ldr	w11, [sp, #10584]
	ldr	w12, [sp, #10596]
	str	w10, [sp, #10764]
	str	w11, [sp, #10760]
	str	wzr, [sp, #10756]
	str	w12, [sp, #10752]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2396
	str	x10, [x9, #1880]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2392
	str	x10, [x9, #1872]
	ldr	w10, [sp, #10760]
	ldr	w11, [sp, #10752]
	add	w10, w10, w11
	str	w10, [sp, #10732]
	ldr	w10, [sp, #10732]
	ldr	x11, [x9, #1872]
	str	w10, [x11]
	ldr	w10, [sp, #10764]
	ldr	w11, [sp, #10756]
	add	w10, w10, w11
	ldr	w11, [sp, #10732]
	ldr	w12, [sp, #10760]
	cmp	w11, w12
	cset	w11, lo
	and	w11, w11, #0x1
	add	w10, w10, w11
	ldr	x11, [x9, #1880]
	str	w10, [x11]
	b	LBB1_1099
LBB1_1101:
	ldr	w10, [sp, #10584]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	ldr	w11, [sp, #10592]
	orr	w10, w11, w10
	str	w10, [sp, #10592]
LBB1_1102:
	ldr	w10, [sp, #10616]
	ldr	w11, [sp, #10604]
	ldr	w12, [sp, #10592]
	str	w10, [sp, #10668]
	str	w11, [sp, #10664]
	str	w12, [sp, #10660]
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	str	w10, [sp, #10656]
	ldr	w10, [sp, #10656]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #10652]
	mov	w10, #64                        ; =0x40
	str	w10, [sp, #10648]
	ldr	w10, [sp, #10652]
	cbnz	w10, LBB1_1114
; %bb.1103:
	ldr	w10, [sp, #10656]
	cmp	w10, #1
	b.ne	LBB1_1105
; %bb.1104:
	str	wzr, [sp, #10648]
	b	LBB1_1113
LBB1_1105:
	mov	w10, #127                       ; =0x7f
	str	w10, [sp, #10648]
	ldr	w10, [sp, #10668]
	cbz	w10, LBB1_1109
; %bb.1106:
	ldr	w10, [sp, #10656]
	cmp	w10, #3
	b.ne	LBB1_1108
; %bb.1107:
	str	wzr, [sp, #10648]
LBB1_1108:
	b	LBB1_1112
LBB1_1109:
	ldr	w10, [sp, #10656]
	cmp	w10, #2
	b.ne	LBB1_1111
; %bb.1110:
	str	wzr, [sp, #10648]
LBB1_1111:
	b	LBB1_1112
LBB1_1112:
	b	LBB1_1113
LBB1_1113:
	b	LBB1_1114
LBB1_1114:
	ldr	w10, [sp, #10660]
	and	w10, w10, #0x7f
	str	w10, [sp, #10644]
	ldr	w10, [sp, #10664]
	uxth	w10, w10
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.gt	LBB1_1134
; %bb.1115:
	ldr	w10, [sp, #10664]
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.lt	LBB1_1118
; %bb.1116:
	ldr	w10, [sp, #10664]
	cmp	w10, #253
	b.ne	LBB1_1119
; %bb.1117:
	ldr	w10, [sp, #10660]
	ldr	w11, [sp, #10648]
	add	w10, w10, w11
	tbz	w10, #31, LBB1_1119
LBB1_1118:
	mov	w10, #5                         ; =0x5
	str	w10, [sp, #10728]
	ldr	w10, [sp, #10728]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #10668]
	str	w10, [sp, #10724]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #10720]
	str	wzr, [sp, #10716]
	ldr	w10, [sp, #10724]
	ldr	w11, [sp, #10720]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #10716]
	add	w10, w10, w11
	ldr	w11, [sp, #10648]
	cmp	w11, #0
	cset	w11, eq
	and	w11, w11, #0x1
	sub	w10, w10, w11
	str	w10, [sp, #10672]
	b	LBB1_1139
LBB1_1119:
	ldr	w10, [sp, #10664]
	tbz	w10, #31, LBB1_1133
; %bb.1120:
	adrp	x10, l_movlite_inline_float_detect_tininess@PAGE
	add	x10, x10, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w11, [x10]
	mov	w10, #1                         ; =0x1
	cmp	w11, #1
	b.eq	LBB1_1123
; %bb.1121:
	ldr	w11, [sp, #10664]
	mov	w10, #1                         ; =0x1
	cmn	w11, #1
	b.lt	LBB1_1123
; %bb.1122:
	ldr	w10, [sp, #10660]
	ldr	w11, [sp, #10648]
	add	w10, w10, w11
	mov	w11, #-2147483648               ; =0x80000000
	cmp	w10, w11
	cset	w10, lo
LBB1_1123:
	and	w10, w10, #0x1
	str	w10, [sp, #10640]
	ldr	w10, [sp, #10660]
	ldr	w11, [sp, #10664]
	neg	w11, w11
	str	w10, [sp, #10712]
	str	w11, [sp, #10708]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2468
	str	x10, [x9, #1832]
	ldr	w10, [sp, #10708]
	cbnz	w10, LBB1_1125
; %bb.1124:
	ldr	w10, [sp, #10712]
	str	w10, [sp, #10692]
	b	LBB1_1129
LBB1_1125:
	ldr	w10, [sp, #10708]
	cmp	w10, #32
	b.ge	LBB1_1127
; %bb.1126:
	ldr	w10, [sp, #10712]
	ldr	w11, [sp, #10708]
	lsr	w10, w10, w11
	ldr	w11, [sp, #10712]
	ldr	w12, [sp, #10708]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #10692]
	b	LBB1_1128
LBB1_1127:
	ldr	w10, [sp, #10712]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #10692]
LBB1_1128:
	b	LBB1_1129
LBB1_1129:                              ; %shift32RightJamming.exit301
	ldr	w10, [sp, #10692]
	ldr	x11, [x9, #1832]
	str	w10, [x11]
	str	wzr, [sp, #10664]
	ldr	w10, [sp, #10660]
	and	w10, w10, #0x7f
	str	w10, [sp, #10644]
	ldr	w10, [sp, #10640]
	cbz	w10, LBB1_1132
; %bb.1130:
	ldr	w10, [sp, #10644]
	cbz	w10, LBB1_1132
; %bb.1131:
	mov	w10, #2                         ; =0x2
	str	w10, [sp, #10688]
	ldr	w10, [sp, #10688]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1132:
	b	LBB1_1133
LBB1_1133:
	b	LBB1_1134
LBB1_1134:
	ldr	w10, [sp, #10644]
	cbz	w10, LBB1_1136
; %bb.1135:
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w10, w10, #0x1
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1136:
	ldr	w10, [sp, #10660]
	ldr	w11, [sp, #10648]
	add	w10, w10, w11
	lsr	w10, w10, #7
	str	w10, [sp, #10660]
	ldr	w10, [sp, #10644]
	eor	w10, w10, #0x40
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	ldr	w11, [sp, #10652]
	and	w10, w10, w11
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #10660]
	and	w10, w11, w10
	str	w10, [sp, #10660]
	ldr	w10, [sp, #10660]
	cbnz	w10, LBB1_1138
; %bb.1137:
	str	wzr, [sp, #10664]
LBB1_1138:
	ldr	w10, [sp, #10668]
	ldr	w11, [sp, #10664]
	ldr	w12, [sp, #10660]
	str	w10, [sp, #10684]
	str	w11, [sp, #10680]
	str	w12, [sp, #10676]
	ldr	w10, [sp, #10684]
	ldr	w11, [sp, #10680]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #10676]
	add	w10, w10, w11
	str	w10, [sp, #10672]
LBB1_1139:                              ; %roundAndPackFloat32.exit300
	ldr	w10, [sp, #10672]
	str	w10, [sp, #10636]
LBB1_1140:                              ; %float32_div.exit299
	ldr	w10, [sp, #10636]
	fmov	s1, w10
	fmov	w10, s1
	mov	w11, #1065353216                ; =0x3f800000
	str	w11, [sp, #9804]
	str	w10, [sp, #9800]
	ldr	w10, [sp, #9804]
	str	w10, [sp, #10572]
	ldr	w10, [sp, #10572]
	lsr	w10, w10, #31
	str	w10, [sp, #9796]
	ldr	w10, [sp, #9800]
	str	w10, [sp, #10568]
	ldr	w10, [sp, #10568]
	lsr	w10, w10, #31
	str	w10, [sp, #9792]
	ldr	w10, [sp, #9796]
	ldr	w11, [sp, #9792]
	cmp	w10, w11
	b.ne	LBB1_1305
; %bb.1141:
	ldr	w10, [sp, #9804]
	ldr	w11, [sp, #9800]
	ldr	w12, [sp, #9796]
	str	w10, [sp, #10208]
	str	w11, [sp, #10204]
	str	w12, [sp, #10200]
	ldr	w10, [sp, #10208]
	str	w10, [sp, #10564]
	ldr	w10, [sp, #10564]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #10184]
	ldr	w10, [sp, #10208]
	str	w10, [sp, #10560]
	ldr	w10, [sp, #10560]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #10196]
	ldr	w10, [sp, #10204]
	str	w10, [sp, #10556]
	ldr	w10, [sp, #10556]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #10180]
	ldr	w10, [sp, #10204]
	str	w10, [sp, #10552]
	ldr	w10, [sp, #10552]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #10192]
	ldr	w10, [sp, #10196]
	ldr	w11, [sp, #10192]
	sub	w10, w10, w11
	str	w10, [sp, #10172]
	ldr	w10, [sp, #10184]
	lsl	w10, w10, #7
	str	w10, [sp, #10184]
	ldr	w10, [sp, #10180]
	lsl	w10, w10, #7
	str	w10, [sp, #10180]
	ldr	w10, [sp, #10172]
	cmp	wzr, w10
	b.ge	LBB1_1143
; %bb.1142:
	ldr	w10, [sp, #10196]
	cmp	w10, #255
	b.eq	LBB1_1222
	b	LBB1_1251
LBB1_1143:
	ldr	w10, [sp, #10172]
	tbz	w10, #31, LBB1_1145
; %bb.1144:
	ldr	w10, [sp, #10192]
	cmp	w10, #255
	b.eq	LBB1_1182
	b	LBB1_1211
LBB1_1145:
	ldr	w10, [sp, #10196]
	cmp	w10, #255
	b.ne	LBB1_1175
; %bb.1146:
	ldr	w10, [sp, #10184]
	ldr	w11, [sp, #10180]
	orr	w10, w10, w11
	cbz	w10, LBB1_1174
; %bb.1147:
	ldr	w10, [sp, #10208]
	ldr	w11, [sp, #10204]
	str	w10, [sp, #10524]
	str	w11, [sp, #10520]
	ldr	w10, [sp, #10524]
	str	w10, [sp, #10548]
	ldr	w10, [sp, #10548]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #10516]
	ldr	w10, [sp, #10524]
	str	w10, [sp, #10544]
	ldr	w10, [sp, #10544]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1149
; %bb.1148:
	ldr	w10, [sp, #10544]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1149:                              ; %float32_is_signaling_nan.exit298
	and	w10, w10, #0x1
	str	w10, [sp, #10512]
	ldr	w10, [sp, #10520]
	str	w10, [sp, #10540]
	ldr	w10, [sp, #10540]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #10508]
	ldr	w10, [sp, #10520]
	str	w10, [sp, #10536]
	ldr	w10, [sp, #10536]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1151
; %bb.1150:
	ldr	w10, [sp, #10536]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1151:                              ; %float32_is_signaling_nan.exit297
	and	w10, w10, #0x1
	str	w10, [sp, #10504]
	ldr	w10, [sp, #10524]
	orr	w10, w10, #0x400000
	str	w10, [sp, #10524]
	ldr	w10, [sp, #10520]
	orr	w10, w10, #0x400000
	str	w10, [sp, #10520]
	ldr	w10, [sp, #10512]
	ldr	w11, [sp, #10504]
	orr	w10, w10, w11
	cbz	w10, LBB1_1153
; %bb.1152:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #10532]
	ldr	w10, [sp, #10532]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1153:
	ldr	w10, [sp, #10512]
	cbz	w10, LBB1_1160
; %bb.1154:
	ldr	w10, [sp, #10504]
	cbz	w10, LBB1_1156
; %bb.1155:
	b	LBB1_1164
LBB1_1156:
	ldr	w10, [sp, #10508]
	cbz	w10, LBB1_1158
; %bb.1157:
	ldr	w10, [sp, #10520]
	b	LBB1_1159
LBB1_1158:
	ldr	w10, [sp, #10524]
LBB1_1159:
	str	w10, [sp, #10528]
	b	LBB1_1173
LBB1_1160:
	ldr	w10, [sp, #10516]
	cbz	w10, LBB1_1172
; %bb.1161:
	ldr	w10, [sp, #10504]
	ldr	w11, [sp, #10508]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_1163
; %bb.1162:
	ldr	w10, [sp, #10524]
	str	w10, [sp, #10528]
	b	LBB1_1173
LBB1_1163:
	b	LBB1_1164
LBB1_1164:
	ldr	w10, [sp, #10524]
	lsl	w10, w10, #1
	ldr	w11, [sp, #10520]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1166
; %bb.1165:
	ldr	w10, [sp, #10520]
	str	w10, [sp, #10528]
	b	LBB1_1173
LBB1_1166:
	ldr	w10, [sp, #10520]
	lsl	w10, w10, #1
	ldr	w11, [sp, #10524]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1168
; %bb.1167:
	ldr	w10, [sp, #10524]
	str	w10, [sp, #10528]
	b	LBB1_1173
LBB1_1168:
	ldr	w10, [sp, #10524]
	ldr	w11, [sp, #10520]
	cmp	w10, w11
	b.hs	LBB1_1170
; %bb.1169:
	ldr	w10, [sp, #10524]
	b	LBB1_1171
LBB1_1170:
	ldr	w10, [sp, #10520]
LBB1_1171:
	str	w10, [sp, #10528]
	b	LBB1_1173
LBB1_1172:
	ldr	w10, [sp, #10520]
	str	w10, [sp, #10528]
LBB1_1173:                              ; %propagateFloat32NaN.exit296
	ldr	w10, [sp, #10528]
	str	w10, [sp, #10212]
	b	LBB1_1304
LBB1_1174:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #10500]
	ldr	w10, [sp, #10500]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #10212]
	b	LBB1_1304
LBB1_1175:
	ldr	w10, [sp, #10196]
	cbnz	w10, LBB1_1177
; %bb.1176:
	mov	w10, #1                         ; =0x1
	str	w10, [sp, #10196]
	mov	w10, #1                         ; =0x1
	str	w10, [sp, #10192]
LBB1_1177:
	ldr	w10, [sp, #10180]
	ldr	w11, [sp, #10184]
	cmp	w10, w11
	b.hs	LBB1_1179
; %bb.1178:
	b	LBB1_1261
LBB1_1179:
	ldr	w10, [sp, #10184]
	ldr	w11, [sp, #10180]
	cmp	w10, w11
	b.hs	LBB1_1181
; %bb.1180:
	b	LBB1_1221
LBB1_1181:
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	cmp	w10, #2
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #10496]
	str	wzr, [sp, #10492]
	str	wzr, [sp, #10488]
	ldr	w10, [sp, #10496]
	ldr	w11, [sp, #10492]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #10488]
	add	w10, w10, w11
	str	w10, [sp, #10212]
	b	LBB1_1304
LBB1_1182:
	ldr	w10, [sp, #10180]
	cbz	w10, LBB1_1210
; %bb.1183:
	ldr	w10, [sp, #10208]
	ldr	w11, [sp, #10204]
	str	w10, [sp, #10460]
	str	w11, [sp, #10456]
	ldr	w10, [sp, #10460]
	str	w10, [sp, #10484]
	ldr	w10, [sp, #10484]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #10452]
	ldr	w10, [sp, #10460]
	str	w10, [sp, #10480]
	ldr	w10, [sp, #10480]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1185
; %bb.1184:
	ldr	w10, [sp, #10480]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1185:                              ; %float32_is_signaling_nan.exit295
	and	w10, w10, #0x1
	str	w10, [sp, #10448]
	ldr	w10, [sp, #10456]
	str	w10, [sp, #10476]
	ldr	w10, [sp, #10476]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #10444]
	ldr	w10, [sp, #10456]
	str	w10, [sp, #10472]
	ldr	w10, [sp, #10472]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1187
; %bb.1186:
	ldr	w10, [sp, #10472]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1187:                              ; %float32_is_signaling_nan.exit294
	and	w10, w10, #0x1
	str	w10, [sp, #10440]
	ldr	w10, [sp, #10460]
	orr	w10, w10, #0x400000
	str	w10, [sp, #10460]
	ldr	w10, [sp, #10456]
	orr	w10, w10, #0x400000
	str	w10, [sp, #10456]
	ldr	w10, [sp, #10448]
	ldr	w11, [sp, #10440]
	orr	w10, w10, w11
	cbz	w10, LBB1_1189
; %bb.1188:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #10468]
	ldr	w10, [sp, #10468]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1189:
	ldr	w10, [sp, #10448]
	cbz	w10, LBB1_1196
; %bb.1190:
	ldr	w10, [sp, #10440]
	cbz	w10, LBB1_1192
; %bb.1191:
	b	LBB1_1200
LBB1_1192:
	ldr	w10, [sp, #10444]
	cbz	w10, LBB1_1194
; %bb.1193:
	ldr	w10, [sp, #10456]
	b	LBB1_1195
LBB1_1194:
	ldr	w10, [sp, #10460]
LBB1_1195:
	str	w10, [sp, #10464]
	b	LBB1_1209
LBB1_1196:
	ldr	w10, [sp, #10452]
	cbz	w10, LBB1_1208
; %bb.1197:
	ldr	w10, [sp, #10440]
	ldr	w11, [sp, #10444]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_1199
; %bb.1198:
	ldr	w10, [sp, #10460]
	str	w10, [sp, #10464]
	b	LBB1_1209
LBB1_1199:
	b	LBB1_1200
LBB1_1200:
	ldr	w10, [sp, #10460]
	lsl	w10, w10, #1
	ldr	w11, [sp, #10456]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1202
; %bb.1201:
	ldr	w10, [sp, #10456]
	str	w10, [sp, #10464]
	b	LBB1_1209
LBB1_1202:
	ldr	w10, [sp, #10456]
	lsl	w10, w10, #1
	ldr	w11, [sp, #10460]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1204
; %bb.1203:
	ldr	w10, [sp, #10460]
	str	w10, [sp, #10464]
	b	LBB1_1209
LBB1_1204:
	ldr	w10, [sp, #10460]
	ldr	w11, [sp, #10456]
	cmp	w10, w11
	b.hs	LBB1_1206
; %bb.1205:
	ldr	w10, [sp, #10460]
	b	LBB1_1207
LBB1_1206:
	ldr	w10, [sp, #10456]
LBB1_1207:
	str	w10, [sp, #10464]
	b	LBB1_1209
LBB1_1208:
	ldr	w10, [sp, #10456]
	str	w10, [sp, #10464]
LBB1_1209:                              ; %propagateFloat32NaN.exit293
	ldr	w10, [sp, #10464]
	str	w10, [sp, #10212]
	b	LBB1_1304
LBB1_1210:
	ldr	w10, [sp, #10200]
	eor	w10, w10, #0x1
	str	w10, [sp, #10436]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #10432]
	str	wzr, [sp, #10428]
	ldr	w10, [sp, #10436]
	ldr	w11, [sp, #10432]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #10428]
	add	w10, w10, w11
	str	w10, [sp, #10212]
	b	LBB1_1304
LBB1_1211:
	ldr	w10, [sp, #10196]
	cbnz	w10, LBB1_1213
; %bb.1212:
	ldr	w10, [sp, #10172]
	add	w10, w10, #1
	str	w10, [sp, #10172]
	b	LBB1_1214
LBB1_1213:
	ldr	w10, [sp, #10184]
	orr	w10, w10, #0x40000000
	str	w10, [sp, #10184]
LBB1_1214:
	ldr	w10, [sp, #10184]
	ldr	w11, [sp, #10172]
	neg	w11, w11
	str	w10, [sp, #10424]
	str	w11, [sp, #10420]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1992
	str	x10, [x9, #1544]
	ldr	w10, [sp, #10420]
	cbnz	w10, LBB1_1216
; %bb.1215:
	ldr	w10, [sp, #10424]
	str	w10, [sp, #10404]
	b	LBB1_1220
LBB1_1216:
	ldr	w10, [sp, #10420]
	cmp	w10, #32
	b.ge	LBB1_1218
; %bb.1217:
	ldr	w10, [sp, #10424]
	ldr	w11, [sp, #10420]
	lsr	w10, w10, w11
	ldr	w11, [sp, #10424]
	ldr	w12, [sp, #10420]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #10404]
	b	LBB1_1219
LBB1_1218:
	ldr	w10, [sp, #10424]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #10404]
LBB1_1219:
	b	LBB1_1220
LBB1_1220:                              ; %shift32RightJamming.exit292
	ldr	w10, [sp, #10404]
	ldr	x11, [x9, #1544]
	str	w10, [x11]
	ldr	w10, [sp, #10180]
	orr	w10, w10, #0x40000000
	str	w10, [sp, #10180]
LBB1_1221:
	ldr	w10, [sp, #10180]
	ldr	w11, [sp, #10184]
	sub	w10, w10, w11
	str	w10, [sp, #10176]
	ldr	w10, [sp, #10192]
	str	w10, [sp, #10188]
	ldr	w10, [sp, #10200]
	eor	w10, w10, #0x1
	str	w10, [sp, #10200]
	b	LBB1_1262
LBB1_1222:
	ldr	w10, [sp, #10184]
	cbz	w10, LBB1_1250
; %bb.1223:
	ldr	w10, [sp, #10208]
	ldr	w11, [sp, #10204]
	str	w10, [sp, #10376]
	str	w11, [sp, #10372]
	ldr	w10, [sp, #10376]
	str	w10, [sp, #10400]
	ldr	w10, [sp, #10400]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #10368]
	ldr	w10, [sp, #10376]
	str	w10, [sp, #10396]
	ldr	w10, [sp, #10396]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1225
; %bb.1224:
	ldr	w10, [sp, #10396]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1225:                              ; %float32_is_signaling_nan.exit291
	and	w10, w10, #0x1
	str	w10, [sp, #10364]
	ldr	w10, [sp, #10372]
	str	w10, [sp, #10392]
	ldr	w10, [sp, #10392]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #10360]
	ldr	w10, [sp, #10372]
	str	w10, [sp, #10388]
	ldr	w10, [sp, #10388]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1227
; %bb.1226:
	ldr	w10, [sp, #10388]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1227:                              ; %float32_is_signaling_nan.exit290
	and	w10, w10, #0x1
	str	w10, [sp, #10356]
	ldr	w10, [sp, #10376]
	orr	w10, w10, #0x400000
	str	w10, [sp, #10376]
	ldr	w10, [sp, #10372]
	orr	w10, w10, #0x400000
	str	w10, [sp, #10372]
	ldr	w10, [sp, #10364]
	ldr	w11, [sp, #10356]
	orr	w10, w10, w11
	cbz	w10, LBB1_1229
; %bb.1228:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #10384]
	ldr	w10, [sp, #10384]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1229:
	ldr	w10, [sp, #10364]
	cbz	w10, LBB1_1236
; %bb.1230:
	ldr	w10, [sp, #10356]
	cbz	w10, LBB1_1232
; %bb.1231:
	b	LBB1_1240
LBB1_1232:
	ldr	w10, [sp, #10360]
	cbz	w10, LBB1_1234
; %bb.1233:
	ldr	w10, [sp, #10372]
	b	LBB1_1235
LBB1_1234:
	ldr	w10, [sp, #10376]
LBB1_1235:
	str	w10, [sp, #10380]
	b	LBB1_1249
LBB1_1236:
	ldr	w10, [sp, #10368]
	cbz	w10, LBB1_1248
; %bb.1237:
	ldr	w10, [sp, #10356]
	ldr	w11, [sp, #10360]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_1239
; %bb.1238:
	ldr	w10, [sp, #10376]
	str	w10, [sp, #10380]
	b	LBB1_1249
LBB1_1239:
	b	LBB1_1240
LBB1_1240:
	ldr	w10, [sp, #10376]
	lsl	w10, w10, #1
	ldr	w11, [sp, #10372]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1242
; %bb.1241:
	ldr	w10, [sp, #10372]
	str	w10, [sp, #10380]
	b	LBB1_1249
LBB1_1242:
	ldr	w10, [sp, #10372]
	lsl	w10, w10, #1
	ldr	w11, [sp, #10376]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1244
; %bb.1243:
	ldr	w10, [sp, #10376]
	str	w10, [sp, #10380]
	b	LBB1_1249
LBB1_1244:
	ldr	w10, [sp, #10376]
	ldr	w11, [sp, #10372]
	cmp	w10, w11
	b.hs	LBB1_1246
; %bb.1245:
	ldr	w10, [sp, #10376]
	b	LBB1_1247
LBB1_1246:
	ldr	w10, [sp, #10372]
LBB1_1247:
	str	w10, [sp, #10380]
	b	LBB1_1249
LBB1_1248:
	ldr	w10, [sp, #10372]
	str	w10, [sp, #10380]
LBB1_1249:                              ; %propagateFloat32NaN.exit289
	ldr	w10, [sp, #10380]
	str	w10, [sp, #10212]
	b	LBB1_1304
LBB1_1250:
	ldr	w10, [sp, #10208]
	str	w10, [sp, #10212]
	b	LBB1_1304
LBB1_1251:
	ldr	w10, [sp, #10192]
	cbnz	w10, LBB1_1253
; %bb.1252:
	ldr	w10, [sp, #10172]
	sub	w10, w10, #1
	str	w10, [sp, #10172]
	b	LBB1_1254
LBB1_1253:
	ldr	w10, [sp, #10180]
	orr	w10, w10, #0x40000000
	str	w10, [sp, #10180]
LBB1_1254:
	ldr	w10, [sp, #10180]
	ldr	w11, [sp, #10172]
	str	w10, [sp, #10352]
	str	w11, [sp, #10348]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1988
	str	x10, [x9, #1472]
	ldr	w10, [sp, #10348]
	cbnz	w10, LBB1_1256
; %bb.1255:
	ldr	w10, [sp, #10352]
	str	w10, [sp, #10332]
	b	LBB1_1260
LBB1_1256:
	ldr	w10, [sp, #10348]
	cmp	w10, #32
	b.ge	LBB1_1258
; %bb.1257:
	ldr	w10, [sp, #10352]
	ldr	w11, [sp, #10348]
	lsr	w10, w10, w11
	ldr	w11, [sp, #10352]
	ldr	w12, [sp, #10348]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #10332]
	b	LBB1_1259
LBB1_1258:
	ldr	w10, [sp, #10352]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #10332]
LBB1_1259:
	b	LBB1_1260
LBB1_1260:                              ; %shift32RightJamming.exit288
	ldr	w10, [sp, #10332]
	ldr	x11, [x9, #1472]
	str	w10, [x11]
	ldr	w10, [sp, #10184]
	orr	w10, w10, #0x40000000
	str	w10, [sp, #10184]
LBB1_1261:
	ldr	w10, [sp, #10184]
	ldr	w11, [sp, #10180]
	sub	w10, w10, w11
	str	w10, [sp, #10176]
	ldr	w10, [sp, #10196]
	str	w10, [sp, #10188]
LBB1_1262:
	ldr	w10, [sp, #10188]
	sub	w10, w10, #1
	str	w10, [sp, #10188]
	ldr	w10, [sp, #10200]
	ldr	w11, [sp, #10188]
	ldr	w12, [sp, #10176]
	str	w10, [sp, #10228]
	str	w11, [sp, #10224]
	str	w12, [sp, #10220]
	ldr	w10, [sp, #10220]
	str	w10, [sp, #10328]
	str	wzr, [sp, #10324]
	ldr	w10, [sp, #10328]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_1264
; %bb.1263:
	ldr	w10, [sp, #10324]
	add	w10, w10, #16
	str	w10, [sp, #10324]
	ldr	w10, [sp, #10328]
	lsl	w10, w10, #16
	str	w10, [sp, #10328]
LBB1_1264:
	ldr	w10, [sp, #10328]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_1266
; %bb.1265:
	ldr	w10, [sp, #10324]
	add	w10, w10, #8
	str	w10, [sp, #10324]
	ldr	w10, [sp, #10328]
	lsl	w10, w10, #8
	str	w10, [sp, #10328]
LBB1_1266:                              ; %countLeadingZeros32.exit287
	ldr	w10, [sp, #10328]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #10324]
	add	w10, w11, w10
	str	w10, [sp, #10324]
	ldr	w10, [sp, #10324]
	sub	w10, w10, #1
	str	w10, [sp, #10216]
	ldr	w10, [sp, #10228]
	ldr	w11, [sp, #10224]
	ldr	w12, [sp, #10216]
	sub	w11, w11, w12
	ldr	w12, [sp, #10220]
	ldr	w13, [sp, #10216]
	lsl	w12, w12, w13
	str	w10, [sp, #10260]
	str	w11, [sp, #10256]
	str	w12, [sp, #10252]
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	str	w10, [sp, #10248]
	ldr	w10, [sp, #10248]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #10244]
	mov	w10, #64                        ; =0x40
	str	w10, [sp, #10240]
	ldr	w10, [sp, #10244]
	cbnz	w10, LBB1_1278
; %bb.1267:
	ldr	w10, [sp, #10248]
	cmp	w10, #1
	b.ne	LBB1_1269
; %bb.1268:
	str	wzr, [sp, #10240]
	b	LBB1_1277
LBB1_1269:
	mov	w10, #127                       ; =0x7f
	str	w10, [sp, #10240]
	ldr	w10, [sp, #10260]
	cbz	w10, LBB1_1273
; %bb.1270:
	ldr	w10, [sp, #10248]
	cmp	w10, #3
	b.ne	LBB1_1272
; %bb.1271:
	str	wzr, [sp, #10240]
LBB1_1272:
	b	LBB1_1276
LBB1_1273:
	ldr	w10, [sp, #10248]
	cmp	w10, #2
	b.ne	LBB1_1275
; %bb.1274:
	str	wzr, [sp, #10240]
LBB1_1275:
	b	LBB1_1276
LBB1_1276:
	b	LBB1_1277
LBB1_1277:
	b	LBB1_1278
LBB1_1278:
	ldr	w10, [sp, #10252]
	and	w10, w10, #0x7f
	str	w10, [sp, #10236]
	ldr	w10, [sp, #10256]
	uxth	w10, w10
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.gt	LBB1_1298
; %bb.1279:
	ldr	w10, [sp, #10256]
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.lt	LBB1_1282
; %bb.1280:
	ldr	w10, [sp, #10256]
	cmp	w10, #253
	b.ne	LBB1_1283
; %bb.1281:
	ldr	w10, [sp, #10252]
	ldr	w11, [sp, #10240]
	add	w10, w10, w11
	tbz	w10, #31, LBB1_1283
LBB1_1282:
	mov	w10, #5                         ; =0x5
	str	w10, [sp, #10320]
	ldr	w10, [sp, #10320]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #10260]
	str	w10, [sp, #10316]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #10312]
	str	wzr, [sp, #10308]
	ldr	w10, [sp, #10316]
	ldr	w11, [sp, #10312]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #10308]
	add	w10, w10, w11
	ldr	w11, [sp, #10240]
	cmp	w11, #0
	cset	w11, eq
	and	w11, w11, #0x1
	sub	w10, w10, w11
	str	w10, [sp, #10264]
	b	LBB1_1303
LBB1_1283:
	ldr	w10, [sp, #10256]
	tbz	w10, #31, LBB1_1297
; %bb.1284:
	adrp	x10, l_movlite_inline_float_detect_tininess@PAGE
	add	x10, x10, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w11, [x10]
	mov	w10, #1                         ; =0x1
	cmp	w11, #1
	b.eq	LBB1_1287
; %bb.1285:
	ldr	w11, [sp, #10256]
	mov	w10, #1                         ; =0x1
	cmn	w11, #1
	b.lt	LBB1_1287
; %bb.1286:
	ldr	w10, [sp, #10252]
	ldr	w11, [sp, #10240]
	add	w10, w10, w11
	mov	w11, #-2147483648               ; =0x80000000
	cmp	w10, w11
	cset	w10, lo
LBB1_1287:
	and	w10, w10, #0x1
	str	w10, [sp, #10232]
	ldr	w10, [sp, #10252]
	ldr	w11, [sp, #10256]
	neg	w11, w11
	str	w10, [sp, #10304]
	str	w11, [sp, #10300]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #2060
	str	x10, [x9, #1424]
	ldr	w10, [sp, #10300]
	cbnz	w10, LBB1_1289
; %bb.1288:
	ldr	w10, [sp, #10304]
	str	w10, [sp, #10284]
	b	LBB1_1293
LBB1_1289:
	ldr	w10, [sp, #10300]
	cmp	w10, #32
	b.ge	LBB1_1291
; %bb.1290:
	ldr	w10, [sp, #10304]
	ldr	w11, [sp, #10300]
	lsr	w10, w10, w11
	ldr	w11, [sp, #10304]
	ldr	w12, [sp, #10300]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #10284]
	b	LBB1_1292
LBB1_1291:
	ldr	w10, [sp, #10304]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #10284]
LBB1_1292:
	b	LBB1_1293
LBB1_1293:                              ; %shift32RightJamming.exit286
	ldr	w10, [sp, #10284]
	ldr	x11, [x9, #1424]
	str	w10, [x11]
	str	wzr, [sp, #10256]
	ldr	w10, [sp, #10252]
	and	w10, w10, #0x7f
	str	w10, [sp, #10236]
	ldr	w10, [sp, #10232]
	cbz	w10, LBB1_1296
; %bb.1294:
	ldr	w10, [sp, #10236]
	cbz	w10, LBB1_1296
; %bb.1295:
	mov	w10, #2                         ; =0x2
	str	w10, [sp, #10280]
	ldr	w10, [sp, #10280]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1296:
	b	LBB1_1297
LBB1_1297:
	b	LBB1_1298
LBB1_1298:
	ldr	w10, [sp, #10236]
	cbz	w10, LBB1_1300
; %bb.1299:
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w10, w10, #0x1
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1300:
	ldr	w10, [sp, #10252]
	ldr	w11, [sp, #10240]
	add	w10, w10, w11
	lsr	w10, w10, #7
	str	w10, [sp, #10252]
	ldr	w10, [sp, #10236]
	eor	w10, w10, #0x40
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	ldr	w11, [sp, #10244]
	and	w10, w10, w11
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #10252]
	and	w10, w11, w10
	str	w10, [sp, #10252]
	ldr	w10, [sp, #10252]
	cbnz	w10, LBB1_1302
; %bb.1301:
	str	wzr, [sp, #10256]
LBB1_1302:
	ldr	w10, [sp, #10260]
	ldr	w11, [sp, #10256]
	ldr	w12, [sp, #10252]
	str	w10, [sp, #10276]
	str	w11, [sp, #10272]
	str	w12, [sp, #10268]
	ldr	w10, [sp, #10276]
	ldr	w11, [sp, #10272]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #10268]
	add	w10, w10, w11
	str	w10, [sp, #10264]
LBB1_1303:                              ; %roundAndPackFloat32.exit285
	ldr	w10, [sp, #10264]
	str	w10, [sp, #10212]
LBB1_1304:                              ; %subFloat32Sigs.exit284
	ldr	w10, [sp, #10212]
	str	w10, [sp, #9808]
	b	LBB1_1462
LBB1_1305:
	ldr	w10, [sp, #9804]
	ldr	w11, [sp, #9800]
	ldr	w12, [sp, #9796]
	str	w10, [sp, #9848]
	str	w11, [sp, #9844]
	str	w12, [sp, #9840]
	ldr	w10, [sp, #9848]
	str	w10, [sp, #10168]
	ldr	w10, [sp, #10168]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #9824]
	ldr	w10, [sp, #9848]
	str	w10, [sp, #10164]
	ldr	w10, [sp, #10164]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #9836]
	ldr	w10, [sp, #9844]
	str	w10, [sp, #10160]
	ldr	w10, [sp, #10160]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #9820]
	ldr	w10, [sp, #9844]
	str	w10, [sp, #10156]
	ldr	w10, [sp, #10156]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #9832]
	ldr	w10, [sp, #9836]
	ldr	w11, [sp, #9832]
	sub	w10, w10, w11
	str	w10, [sp, #9812]
	ldr	w10, [sp, #9824]
	lsl	w10, w10, #6
	str	w10, [sp, #9824]
	ldr	w10, [sp, #9820]
	lsl	w10, w10, #6
	str	w10, [sp, #9820]
	ldr	w10, [sp, #9812]
	cmp	wzr, w10
	b.ge	LBB1_1346
; %bb.1306:
	ldr	w10, [sp, #9836]
	cmp	w10, #255
	b.ne	LBB1_1336
; %bb.1307:
	ldr	w10, [sp, #9824]
	cbz	w10, LBB1_1335
; %bb.1308:
	ldr	w10, [sp, #9848]
	ldr	w11, [sp, #9844]
	str	w10, [sp, #10128]
	str	w11, [sp, #10124]
	ldr	w10, [sp, #10128]
	str	w10, [sp, #10152]
	ldr	w10, [sp, #10152]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #10120]
	ldr	w10, [sp, #10128]
	str	w10, [sp, #10148]
	ldr	w10, [sp, #10148]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1310
; %bb.1309:
	ldr	w10, [sp, #10148]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1310:                              ; %float32_is_signaling_nan.exit283
	and	w10, w10, #0x1
	str	w10, [sp, #10116]
	ldr	w10, [sp, #10124]
	str	w10, [sp, #10144]
	ldr	w10, [sp, #10144]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #10112]
	ldr	w10, [sp, #10124]
	str	w10, [sp, #10140]
	ldr	w10, [sp, #10140]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1312
; %bb.1311:
	ldr	w10, [sp, #10140]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1312:                              ; %float32_is_signaling_nan.exit282
	and	w10, w10, #0x1
	str	w10, [sp, #10108]
	ldr	w10, [sp, #10128]
	orr	w10, w10, #0x400000
	str	w10, [sp, #10128]
	ldr	w10, [sp, #10124]
	orr	w10, w10, #0x400000
	str	w10, [sp, #10124]
	ldr	w10, [sp, #10116]
	ldr	w11, [sp, #10108]
	orr	w10, w10, w11
	cbz	w10, LBB1_1314
; %bb.1313:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #10136]
	ldr	w10, [sp, #10136]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1314:
	ldr	w10, [sp, #10116]
	cbz	w10, LBB1_1321
; %bb.1315:
	ldr	w10, [sp, #10108]
	cbz	w10, LBB1_1317
; %bb.1316:
	b	LBB1_1325
LBB1_1317:
	ldr	w10, [sp, #10112]
	cbz	w10, LBB1_1319
; %bb.1318:
	ldr	w10, [sp, #10124]
	b	LBB1_1320
LBB1_1319:
	ldr	w10, [sp, #10128]
LBB1_1320:
	str	w10, [sp, #10132]
	b	LBB1_1334
LBB1_1321:
	ldr	w10, [sp, #10120]
	cbz	w10, LBB1_1333
; %bb.1322:
	ldr	w10, [sp, #10108]
	ldr	w11, [sp, #10112]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_1324
; %bb.1323:
	ldr	w10, [sp, #10128]
	str	w10, [sp, #10132]
	b	LBB1_1334
LBB1_1324:
	b	LBB1_1325
LBB1_1325:
	ldr	w10, [sp, #10128]
	lsl	w10, w10, #1
	ldr	w11, [sp, #10124]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1327
; %bb.1326:
	ldr	w10, [sp, #10124]
	str	w10, [sp, #10132]
	b	LBB1_1334
LBB1_1327:
	ldr	w10, [sp, #10124]
	lsl	w10, w10, #1
	ldr	w11, [sp, #10128]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1329
; %bb.1328:
	ldr	w10, [sp, #10128]
	str	w10, [sp, #10132]
	b	LBB1_1334
LBB1_1329:
	ldr	w10, [sp, #10128]
	ldr	w11, [sp, #10124]
	cmp	w10, w11
	b.hs	LBB1_1331
; %bb.1330:
	ldr	w10, [sp, #10128]
	b	LBB1_1332
LBB1_1331:
	ldr	w10, [sp, #10124]
LBB1_1332:
	str	w10, [sp, #10132]
	b	LBB1_1334
LBB1_1333:
	ldr	w10, [sp, #10124]
	str	w10, [sp, #10132]
LBB1_1334:                              ; %propagateFloat32NaN.exit281
	ldr	w10, [sp, #10132]
	str	w10, [sp, #9852]
	b	LBB1_1461
LBB1_1335:
	ldr	w10, [sp, #9848]
	str	w10, [sp, #9852]
	b	LBB1_1461
LBB1_1336:
	ldr	w10, [sp, #9832]
	cbnz	w10, LBB1_1338
; %bb.1337:
	ldr	w10, [sp, #9812]
	sub	w10, w10, #1
	str	w10, [sp, #9812]
	b	LBB1_1339
LBB1_1338:
	ldr	w10, [sp, #9820]
	orr	w10, w10, #0x20000000
	str	w10, [sp, #9820]
LBB1_1339:
	ldr	w10, [sp, #9820]
	ldr	w11, [sp, #9812]
	str	w10, [sp, #10104]
	str	w11, [sp, #10100]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1628
	str	x10, [x9, #1224]
	ldr	w10, [sp, #10100]
	cbnz	w10, LBB1_1341
; %bb.1340:
	ldr	w10, [sp, #10104]
	str	w10, [sp, #10084]
	b	LBB1_1345
LBB1_1341:
	ldr	w10, [sp, #10100]
	cmp	w10, #32
	b.ge	LBB1_1343
; %bb.1342:
	ldr	w10, [sp, #10104]
	ldr	w11, [sp, #10100]
	lsr	w10, w10, w11
	ldr	w11, [sp, #10104]
	ldr	w12, [sp, #10100]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #10084]
	b	LBB1_1344
LBB1_1343:
	ldr	w10, [sp, #10104]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #10084]
LBB1_1344:
	b	LBB1_1345
LBB1_1345:                              ; %shift32RightJamming.exit280
	ldr	w10, [sp, #10084]
	ldr	x11, [x9, #1224]
	str	w10, [x11]
	ldr	w10, [sp, #9836]
	str	w10, [sp, #9828]
	b	LBB1_1420
LBB1_1346:
	ldr	w10, [sp, #9812]
	tbz	w10, #31, LBB1_1387
; %bb.1347:
	ldr	w10, [sp, #9832]
	cmp	w10, #255
	b.ne	LBB1_1377
; %bb.1348:
	ldr	w10, [sp, #9820]
	cbz	w10, LBB1_1376
; %bb.1349:
	ldr	w10, [sp, #9848]
	ldr	w11, [sp, #9844]
	str	w10, [sp, #10056]
	str	w11, [sp, #10052]
	ldr	w10, [sp, #10056]
	str	w10, [sp, #10080]
	ldr	w10, [sp, #10080]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #10048]
	ldr	w10, [sp, #10056]
	str	w10, [sp, #10076]
	ldr	w10, [sp, #10076]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1351
; %bb.1350:
	ldr	w10, [sp, #10076]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1351:                              ; %float32_is_signaling_nan.exit279
	and	w10, w10, #0x1
	str	w10, [sp, #10044]
	ldr	w10, [sp, #10052]
	str	w10, [sp, #10072]
	ldr	w10, [sp, #10072]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #10040]
	ldr	w10, [sp, #10052]
	str	w10, [sp, #10068]
	ldr	w10, [sp, #10068]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1353
; %bb.1352:
	ldr	w10, [sp, #10068]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1353:                              ; %float32_is_signaling_nan.exit278
	and	w10, w10, #0x1
	str	w10, [sp, #10036]
	ldr	w10, [sp, #10056]
	orr	w10, w10, #0x400000
	str	w10, [sp, #10056]
	ldr	w10, [sp, #10052]
	orr	w10, w10, #0x400000
	str	w10, [sp, #10052]
	ldr	w10, [sp, #10044]
	ldr	w11, [sp, #10036]
	orr	w10, w10, w11
	cbz	w10, LBB1_1355
; %bb.1354:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #10064]
	ldr	w10, [sp, #10064]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1355:
	ldr	w10, [sp, #10044]
	cbz	w10, LBB1_1362
; %bb.1356:
	ldr	w10, [sp, #10036]
	cbz	w10, LBB1_1358
; %bb.1357:
	b	LBB1_1366
LBB1_1358:
	ldr	w10, [sp, #10040]
	cbz	w10, LBB1_1360
; %bb.1359:
	ldr	w10, [sp, #10052]
	b	LBB1_1361
LBB1_1360:
	ldr	w10, [sp, #10056]
LBB1_1361:
	str	w10, [sp, #10060]
	b	LBB1_1375
LBB1_1362:
	ldr	w10, [sp, #10048]
	cbz	w10, LBB1_1374
; %bb.1363:
	ldr	w10, [sp, #10036]
	ldr	w11, [sp, #10040]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_1365
; %bb.1364:
	ldr	w10, [sp, #10056]
	str	w10, [sp, #10060]
	b	LBB1_1375
LBB1_1365:
	b	LBB1_1366
LBB1_1366:
	ldr	w10, [sp, #10056]
	lsl	w10, w10, #1
	ldr	w11, [sp, #10052]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1368
; %bb.1367:
	ldr	w10, [sp, #10052]
	str	w10, [sp, #10060]
	b	LBB1_1375
LBB1_1368:
	ldr	w10, [sp, #10052]
	lsl	w10, w10, #1
	ldr	w11, [sp, #10056]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1370
; %bb.1369:
	ldr	w10, [sp, #10056]
	str	w10, [sp, #10060]
	b	LBB1_1375
LBB1_1370:
	ldr	w10, [sp, #10056]
	ldr	w11, [sp, #10052]
	cmp	w10, w11
	b.hs	LBB1_1372
; %bb.1371:
	ldr	w10, [sp, #10056]
	b	LBB1_1373
LBB1_1372:
	ldr	w10, [sp, #10052]
LBB1_1373:
	str	w10, [sp, #10060]
	b	LBB1_1375
LBB1_1374:
	ldr	w10, [sp, #10052]
	str	w10, [sp, #10060]
LBB1_1375:                              ; %propagateFloat32NaN.exit277
	ldr	w10, [sp, #10060]
	str	w10, [sp, #9852]
	b	LBB1_1461
LBB1_1376:
	ldr	w10, [sp, #9840]
	str	w10, [sp, #10032]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #10028]
	str	wzr, [sp, #10024]
	ldr	w10, [sp, #10032]
	ldr	w11, [sp, #10028]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #10024]
	add	w10, w10, w11
	str	w10, [sp, #9852]
	b	LBB1_1461
LBB1_1377:
	ldr	w10, [sp, #9836]
	cbnz	w10, LBB1_1379
; %bb.1378:
	ldr	w10, [sp, #9812]
	add	w10, w10, #1
	str	w10, [sp, #9812]
	b	LBB1_1380
LBB1_1379:
	ldr	w10, [sp, #9824]
	orr	w10, w10, #0x20000000
	str	w10, [sp, #9824]
LBB1_1380:
	ldr	w10, [sp, #9824]
	ldr	w11, [sp, #9812]
	neg	w11, w11
	str	w10, [sp, #10020]
	str	w11, [sp, #10016]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1632
	str	x10, [x9, #1144]
	ldr	w10, [sp, #10016]
	cbnz	w10, LBB1_1382
; %bb.1381:
	ldr	w10, [sp, #10020]
	str	w10, [sp, #10004]
	b	LBB1_1386
LBB1_1382:
	ldr	w10, [sp, #10016]
	cmp	w10, #32
	b.ge	LBB1_1384
; %bb.1383:
	ldr	w10, [sp, #10020]
	ldr	w11, [sp, #10016]
	lsr	w10, w10, w11
	ldr	w11, [sp, #10020]
	ldr	w12, [sp, #10016]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #10004]
	b	LBB1_1385
LBB1_1384:
	ldr	w10, [sp, #10020]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #10004]
LBB1_1385:
	b	LBB1_1386
LBB1_1386:                              ; %shift32RightJamming.exit276
	ldr	w10, [sp, #10004]
	ldr	x11, [x9, #1144]
	str	w10, [x11]
	ldr	w10, [sp, #9832]
	str	w10, [sp, #9828]
	b	LBB1_1420
LBB1_1387:
	ldr	w10, [sp, #9836]
	cmp	w10, #255
	b.ne	LBB1_1417
; %bb.1388:
	ldr	w10, [sp, #9824]
	ldr	w11, [sp, #9820]
	orr	w10, w10, w11
	cbz	w10, LBB1_1416
; %bb.1389:
	ldr	w10, [sp, #9848]
	ldr	w11, [sp, #9844]
	str	w10, [sp, #9976]
	str	w11, [sp, #9972]
	ldr	w10, [sp, #9976]
	str	w10, [sp, #10000]
	ldr	w10, [sp, #10000]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #9968]
	ldr	w10, [sp, #9976]
	str	w10, [sp, #9996]
	ldr	w10, [sp, #9996]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1391
; %bb.1390:
	ldr	w10, [sp, #9996]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1391:                              ; %float32_is_signaling_nan.exit275
	and	w10, w10, #0x1
	str	w10, [sp, #9964]
	ldr	w10, [sp, #9972]
	str	w10, [sp, #9992]
	ldr	w10, [sp, #9992]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #9960]
	ldr	w10, [sp, #9972]
	str	w10, [sp, #9988]
	ldr	w10, [sp, #9988]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1393
; %bb.1392:
	ldr	w10, [sp, #9988]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1393:                              ; %float32_is_signaling_nan.exit274
	and	w10, w10, #0x1
	str	w10, [sp, #9956]
	ldr	w10, [sp, #9976]
	orr	w10, w10, #0x400000
	str	w10, [sp, #9976]
	ldr	w10, [sp, #9972]
	orr	w10, w10, #0x400000
	str	w10, [sp, #9972]
	ldr	w10, [sp, #9964]
	ldr	w11, [sp, #9956]
	orr	w10, w10, w11
	cbz	w10, LBB1_1395
; %bb.1394:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #9984]
	ldr	w10, [sp, #9984]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1395:
	ldr	w10, [sp, #9964]
	cbz	w10, LBB1_1402
; %bb.1396:
	ldr	w10, [sp, #9956]
	cbz	w10, LBB1_1398
; %bb.1397:
	b	LBB1_1406
LBB1_1398:
	ldr	w10, [sp, #9960]
	cbz	w10, LBB1_1400
; %bb.1399:
	ldr	w10, [sp, #9972]
	b	LBB1_1401
LBB1_1400:
	ldr	w10, [sp, #9976]
LBB1_1401:
	str	w10, [sp, #9980]
	b	LBB1_1415
LBB1_1402:
	ldr	w10, [sp, #9968]
	cbz	w10, LBB1_1414
; %bb.1403:
	ldr	w10, [sp, #9956]
	ldr	w11, [sp, #9960]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_1405
; %bb.1404:
	ldr	w10, [sp, #9976]
	str	w10, [sp, #9980]
	b	LBB1_1415
LBB1_1405:
	b	LBB1_1406
LBB1_1406:
	ldr	w10, [sp, #9976]
	lsl	w10, w10, #1
	ldr	w11, [sp, #9972]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1408
; %bb.1407:
	ldr	w10, [sp, #9972]
	str	w10, [sp, #9980]
	b	LBB1_1415
LBB1_1408:
	ldr	w10, [sp, #9972]
	lsl	w10, w10, #1
	ldr	w11, [sp, #9976]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1410
; %bb.1409:
	ldr	w10, [sp, #9976]
	str	w10, [sp, #9980]
	b	LBB1_1415
LBB1_1410:
	ldr	w10, [sp, #9976]
	ldr	w11, [sp, #9972]
	cmp	w10, w11
	b.hs	LBB1_1412
; %bb.1411:
	ldr	w10, [sp, #9976]
	b	LBB1_1413
LBB1_1412:
	ldr	w10, [sp, #9972]
LBB1_1413:
	str	w10, [sp, #9980]
	b	LBB1_1415
LBB1_1414:
	ldr	w10, [sp, #9972]
	str	w10, [sp, #9980]
LBB1_1415:                              ; %propagateFloat32NaN.exit273
	ldr	w10, [sp, #9980]
	str	w10, [sp, #9852]
	b	LBB1_1461
LBB1_1416:
	ldr	w10, [sp, #9848]
	str	w10, [sp, #9852]
	b	LBB1_1461
LBB1_1417:
	ldr	w10, [sp, #9836]
	cbnz	w10, LBB1_1419
; %bb.1418:
	ldr	w10, [sp, #9840]
	ldr	w11, [sp, #9824]
	ldr	w12, [sp, #9820]
	add	w11, w11, w12
	lsr	w11, w11, #6
	str	w10, [sp, #9952]
	str	wzr, [sp, #9948]
	str	w11, [sp, #9944]
	ldr	w10, [sp, #9952]
	ldr	w11, [sp, #9948]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #9944]
	add	w10, w10, w11
	str	w10, [sp, #9852]
	b	LBB1_1461
LBB1_1419:
	ldr	w10, [sp, #9824]
	mov	w11, #1073741824                ; =0x40000000
	add	w10, w10, w11
	ldr	w11, [sp, #9820]
	add	w10, w10, w11
	str	w10, [sp, #9816]
	ldr	w10, [sp, #9836]
	str	w10, [sp, #9828]
	b	LBB1_1423
LBB1_1420:
	ldr	w10, [sp, #9824]
	orr	w10, w10, #0x20000000
	str	w10, [sp, #9824]
	ldr	w10, [sp, #9824]
	ldr	w11, [sp, #9820]
	add	w10, w10, w11
	lsl	w10, w10, #1
	str	w10, [sp, #9816]
	ldr	w10, [sp, #9828]
	sub	w10, w10, #1
	str	w10, [sp, #9828]
	ldr	w10, [sp, #9816]
	tbz	w10, #31, LBB1_1422
; %bb.1421:
	ldr	w10, [sp, #9824]
	ldr	w11, [sp, #9820]
	add	w10, w10, w11
	str	w10, [sp, #9816]
	ldr	w10, [sp, #9828]
	add	w10, w10, #1
	str	w10, [sp, #9828]
LBB1_1422:
	b	LBB1_1423
LBB1_1423:
	ldr	w10, [sp, #9840]
	ldr	w11, [sp, #9828]
	ldr	w12, [sp, #9816]
	str	w10, [sp, #9884]
	str	w11, [sp, #9880]
	str	w12, [sp, #9876]
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	str	w10, [sp, #9872]
	ldr	w10, [sp, #9872]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #9868]
	mov	w10, #64                        ; =0x40
	str	w10, [sp, #9864]
	ldr	w10, [sp, #9868]
	cbnz	w10, LBB1_1435
; %bb.1424:
	ldr	w10, [sp, #9872]
	cmp	w10, #1
	b.ne	LBB1_1426
; %bb.1425:
	str	wzr, [sp, #9864]
	b	LBB1_1434
LBB1_1426:
	mov	w10, #127                       ; =0x7f
	str	w10, [sp, #9864]
	ldr	w10, [sp, #9884]
	cbz	w10, LBB1_1430
; %bb.1427:
	ldr	w10, [sp, #9872]
	cmp	w10, #3
	b.ne	LBB1_1429
; %bb.1428:
	str	wzr, [sp, #9864]
LBB1_1429:
	b	LBB1_1433
LBB1_1430:
	ldr	w10, [sp, #9872]
	cmp	w10, #2
	b.ne	LBB1_1432
; %bb.1431:
	str	wzr, [sp, #9864]
LBB1_1432:
	b	LBB1_1433
LBB1_1433:
	b	LBB1_1434
LBB1_1434:
	b	LBB1_1435
LBB1_1435:
	ldr	w10, [sp, #9876]
	and	w10, w10, #0x7f
	str	w10, [sp, #9860]
	ldr	w10, [sp, #9880]
	uxth	w10, w10
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.gt	LBB1_1455
; %bb.1436:
	ldr	w10, [sp, #9880]
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.lt	LBB1_1439
; %bb.1437:
	ldr	w10, [sp, #9880]
	cmp	w10, #253
	b.ne	LBB1_1440
; %bb.1438:
	ldr	w10, [sp, #9876]
	ldr	w11, [sp, #9864]
	add	w10, w10, w11
	tbz	w10, #31, LBB1_1440
LBB1_1439:
	mov	w10, #5                         ; =0x5
	str	w10, [sp, #9940]
	ldr	w10, [sp, #9940]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #9884]
	str	w10, [sp, #9936]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #9932]
	str	wzr, [sp, #9928]
	ldr	w10, [sp, #9936]
	ldr	w11, [sp, #9932]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #9928]
	add	w10, w10, w11
	ldr	w11, [sp, #9864]
	cmp	w11, #0
	cset	w11, eq
	and	w11, w11, #0x1
	sub	w10, w10, w11
	str	w10, [sp, #9888]
	b	LBB1_1460
LBB1_1440:
	ldr	w10, [sp, #9880]
	tbz	w10, #31, LBB1_1454
; %bb.1441:
	adrp	x10, l_movlite_inline_float_detect_tininess@PAGE
	add	x10, x10, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w11, [x10]
	mov	w10, #1                         ; =0x1
	cmp	w11, #1
	b.eq	LBB1_1444
; %bb.1442:
	ldr	w11, [sp, #9880]
	mov	w10, #1                         ; =0x1
	cmn	w11, #1
	b.lt	LBB1_1444
; %bb.1443:
	ldr	w10, [sp, #9876]
	ldr	w11, [sp, #9864]
	add	w10, w10, w11
	mov	w11, #-2147483648               ; =0x80000000
	cmp	w10, w11
	cset	w10, lo
LBB1_1444:
	and	w10, w10, #0x1
	str	w10, [sp, #9856]
	ldr	w10, [sp, #9876]
	ldr	w11, [sp, #9880]
	neg	w11, w11
	str	w10, [sp, #9924]
	str	w11, [sp, #9920]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1684
	str	x10, [x9, #1048]
	ldr	w10, [sp, #9920]
	cbnz	w10, LBB1_1446
; %bb.1445:
	ldr	w10, [sp, #9924]
	str	w10, [sp, #9908]
	b	LBB1_1450
LBB1_1446:
	ldr	w10, [sp, #9920]
	cmp	w10, #32
	b.ge	LBB1_1448
; %bb.1447:
	ldr	w10, [sp, #9924]
	ldr	w11, [sp, #9920]
	lsr	w10, w10, w11
	ldr	w11, [sp, #9924]
	ldr	w12, [sp, #9920]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #9908]
	b	LBB1_1449
LBB1_1448:
	ldr	w10, [sp, #9924]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #9908]
LBB1_1449:
	b	LBB1_1450
LBB1_1450:                              ; %shift32RightJamming.exit272
	ldr	w10, [sp, #9908]
	ldr	x11, [x9, #1048]
	str	w10, [x11]
	str	wzr, [sp, #9880]
	ldr	w10, [sp, #9876]
	and	w10, w10, #0x7f
	str	w10, [sp, #9860]
	ldr	w10, [sp, #9856]
	cbz	w10, LBB1_1453
; %bb.1451:
	ldr	w10, [sp, #9860]
	cbz	w10, LBB1_1453
; %bb.1452:
	mov	w10, #2                         ; =0x2
	str	w10, [sp, #9904]
	ldr	w10, [sp, #9904]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1453:
	b	LBB1_1454
LBB1_1454:
	b	LBB1_1455
LBB1_1455:
	ldr	w10, [sp, #9860]
	cbz	w10, LBB1_1457
; %bb.1456:
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w10, w10, #0x1
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1457:
	ldr	w10, [sp, #9876]
	ldr	w11, [sp, #9864]
	add	w10, w10, w11
	lsr	w10, w10, #7
	str	w10, [sp, #9876]
	ldr	w10, [sp, #9860]
	eor	w10, w10, #0x40
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	ldr	w11, [sp, #9868]
	and	w10, w10, w11
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #9876]
	and	w10, w11, w10
	str	w10, [sp, #9876]
	ldr	w10, [sp, #9876]
	cbnz	w10, LBB1_1459
; %bb.1458:
	str	wzr, [sp, #9880]
LBB1_1459:
	ldr	w10, [sp, #9884]
	ldr	w11, [sp, #9880]
	ldr	w12, [sp, #9876]
	str	w10, [sp, #9900]
	str	w11, [sp, #9896]
	str	w12, [sp, #9892]
	ldr	w10, [sp, #9900]
	ldr	w11, [sp, #9896]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #9892]
	add	w10, w10, w11
	str	w10, [sp, #9888]
LBB1_1460:                              ; %roundAndPackFloat32.exit271
	ldr	w10, [sp, #9888]
	str	w10, [sp, #9852]
LBB1_1461:                              ; %addFloat32Sigs.exit270
	ldr	w10, [sp, #9852]
	str	w10, [sp, #9808]
LBB1_1462:                              ; %float32_sub.exit269
	ldr	w10, [sp, #9808]
	fmov	s1, w10
	fmov	w10, s0
	fmov	w11, s1
	str	w10, [sp, #9400]
	str	w11, [sp, #9396]
	ldr	w10, [sp, #9400]
	str	w10, [sp, #9788]
	ldr	w10, [sp, #9788]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #9368]
	ldr	w10, [sp, #9400]
	str	w10, [sp, #9784]
	ldr	w10, [sp, #9784]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #9380]
	ldr	w10, [sp, #9400]
	str	w10, [sp, #9780]
	ldr	w10, [sp, #9780]
	lsr	w10, w10, #31
	str	w10, [sp, #9392]
	ldr	w10, [sp, #9396]
	str	w10, [sp, #9776]
	ldr	w10, [sp, #9776]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #9364]
	ldr	w10, [sp, #9396]
	str	w10, [sp, #9772]
	ldr	w10, [sp, #9772]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #9376]
	ldr	w10, [sp, #9396]
	str	w10, [sp, #9768]
	ldr	w10, [sp, #9768]
	lsr	w10, w10, #31
	str	w10, [sp, #9388]
	ldr	w10, [sp, #9392]
	ldr	w11, [sp, #9388]
	eor	w10, w10, w11
	str	w10, [sp, #9384]
	ldr	w10, [sp, #9380]
	cmp	w10, #255
	b.ne	LBB1_1496
; %bb.1463:
	ldr	w10, [sp, #9368]
	cbnz	w10, LBB1_1466
; %bb.1464:
	ldr	w10, [sp, #9376]
	cmp	w10, #255
	b.ne	LBB1_1493
; %bb.1465:
	ldr	w10, [sp, #9364]
	cbz	w10, LBB1_1493
LBB1_1466:
	ldr	w10, [sp, #9400]
	ldr	w11, [sp, #9396]
	str	w10, [sp, #9740]
	str	w11, [sp, #9736]
	ldr	w10, [sp, #9740]
	str	w10, [sp, #9764]
	ldr	w10, [sp, #9764]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #9732]
	ldr	w10, [sp, #9740]
	str	w10, [sp, #9760]
	ldr	w10, [sp, #9760]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1468
; %bb.1467:
	ldr	w10, [sp, #9760]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1468:                              ; %float32_is_signaling_nan.exit268
	and	w10, w10, #0x1
	str	w10, [sp, #9728]
	ldr	w10, [sp, #9736]
	str	w10, [sp, #9756]
	ldr	w10, [sp, #9756]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #9724]
	ldr	w10, [sp, #9736]
	str	w10, [sp, #9752]
	ldr	w10, [sp, #9752]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1470
; %bb.1469:
	ldr	w10, [sp, #9752]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1470:                              ; %float32_is_signaling_nan.exit267
	and	w10, w10, #0x1
	str	w10, [sp, #9720]
	ldr	w10, [sp, #9740]
	orr	w10, w10, #0x400000
	str	w10, [sp, #9740]
	ldr	w10, [sp, #9736]
	orr	w10, w10, #0x400000
	str	w10, [sp, #9736]
	ldr	w10, [sp, #9728]
	ldr	w11, [sp, #9720]
	orr	w10, w10, w11
	cbz	w10, LBB1_1472
; %bb.1471:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #9748]
	ldr	w10, [sp, #9748]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1472:
	ldr	w10, [sp, #9728]
	cbz	w10, LBB1_1479
; %bb.1473:
	ldr	w10, [sp, #9720]
	cbz	w10, LBB1_1475
; %bb.1474:
	b	LBB1_1483
LBB1_1475:
	ldr	w10, [sp, #9724]
	cbz	w10, LBB1_1477
; %bb.1476:
	ldr	w10, [sp, #9736]
	b	LBB1_1478
LBB1_1477:
	ldr	w10, [sp, #9740]
LBB1_1478:
	str	w10, [sp, #9744]
	b	LBB1_1492
LBB1_1479:
	ldr	w10, [sp, #9732]
	cbz	w10, LBB1_1491
; %bb.1480:
	ldr	w10, [sp, #9720]
	ldr	w11, [sp, #9724]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_1482
; %bb.1481:
	ldr	w10, [sp, #9740]
	str	w10, [sp, #9744]
	b	LBB1_1492
LBB1_1482:
	b	LBB1_1483
LBB1_1483:
	ldr	w10, [sp, #9740]
	lsl	w10, w10, #1
	ldr	w11, [sp, #9736]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1485
; %bb.1484:
	ldr	w10, [sp, #9736]
	str	w10, [sp, #9744]
	b	LBB1_1492
LBB1_1485:
	ldr	w10, [sp, #9736]
	lsl	w10, w10, #1
	ldr	w11, [sp, #9740]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1487
; %bb.1486:
	ldr	w10, [sp, #9740]
	str	w10, [sp, #9744]
	b	LBB1_1492
LBB1_1487:
	ldr	w10, [sp, #9740]
	ldr	w11, [sp, #9736]
	cmp	w10, w11
	b.hs	LBB1_1489
; %bb.1488:
	ldr	w10, [sp, #9740]
	b	LBB1_1490
LBB1_1489:
	ldr	w10, [sp, #9736]
LBB1_1490:
	str	w10, [sp, #9744]
	b	LBB1_1492
LBB1_1491:
	ldr	w10, [sp, #9736]
	str	w10, [sp, #9744]
LBB1_1492:                              ; %propagateFloat32NaN.exit266
	ldr	w10, [sp, #9744]
	str	w10, [sp, #9404]
	b	LBB1_1584
LBB1_1493:
	ldr	w10, [sp, #9376]
	ldr	w11, [sp, #9364]
	orr	w10, w10, w11
	cbnz	w10, LBB1_1495
; %bb.1494:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #9716]
	ldr	w10, [sp, #9716]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #9404]
	b	LBB1_1584
LBB1_1495:
	ldr	w10, [sp, #9384]
	str	w10, [sp, #9712]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #9708]
	str	wzr, [sp, #9704]
	ldr	w10, [sp, #9712]
	ldr	w11, [sp, #9708]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #9704]
	add	w10, w10, w11
	str	w10, [sp, #9404]
	b	LBB1_1584
LBB1_1496:
	ldr	w10, [sp, #9376]
	cmp	w10, #255
	b.ne	LBB1_1528
; %bb.1497:
	ldr	w10, [sp, #9364]
	cbz	w10, LBB1_1525
; %bb.1498:
	ldr	w10, [sp, #9400]
	ldr	w11, [sp, #9396]
	str	w10, [sp, #9676]
	str	w11, [sp, #9672]
	ldr	w10, [sp, #9676]
	str	w10, [sp, #9700]
	ldr	w10, [sp, #9700]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #9668]
	ldr	w10, [sp, #9676]
	str	w10, [sp, #9696]
	ldr	w10, [sp, #9696]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1500
; %bb.1499:
	ldr	w10, [sp, #9696]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1500:                              ; %float32_is_signaling_nan.exit265
	and	w10, w10, #0x1
	str	w10, [sp, #9664]
	ldr	w10, [sp, #9672]
	str	w10, [sp, #9692]
	ldr	w10, [sp, #9692]
	mov	w11, #-16777216                 ; =0xff000000
	cmp	w11, w10, lsl #1
	cset	w10, lo
	and	w10, w10, #0x1
	str	w10, [sp, #9660]
	ldr	w10, [sp, #9672]
	str	w10, [sp, #9688]
	ldr	w10, [sp, #9688]
	lsr	w10, w10, #22
	and	w10, w10, #0x1ff
	cmp	w10, #510
	mov	w10, #0                         ; =0x0
	b.ne	LBB1_1502
; %bb.1501:
	ldr	w10, [sp, #9688]
	and	w10, w10, #0x3fffff
	cmp	w10, #0
	cset	w10, ne
LBB1_1502:                              ; %float32_is_signaling_nan.exit264
	and	w10, w10, #0x1
	str	w10, [sp, #9656]
	ldr	w10, [sp, #9676]
	orr	w10, w10, #0x400000
	str	w10, [sp, #9676]
	ldr	w10, [sp, #9672]
	orr	w10, w10, #0x400000
	str	w10, [sp, #9672]
	ldr	w10, [sp, #9664]
	ldr	w11, [sp, #9656]
	orr	w10, w10, w11
	cbz	w10, LBB1_1504
; %bb.1503:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #9684]
	ldr	w10, [sp, #9684]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1504:
	ldr	w10, [sp, #9664]
	cbz	w10, LBB1_1511
; %bb.1505:
	ldr	w10, [sp, #9656]
	cbz	w10, LBB1_1507
; %bb.1506:
	b	LBB1_1515
LBB1_1507:
	ldr	w10, [sp, #9660]
	cbz	w10, LBB1_1509
; %bb.1508:
	ldr	w10, [sp, #9672]
	b	LBB1_1510
LBB1_1509:
	ldr	w10, [sp, #9676]
LBB1_1510:
	str	w10, [sp, #9680]
	b	LBB1_1524
LBB1_1511:
	ldr	w10, [sp, #9668]
	cbz	w10, LBB1_1523
; %bb.1512:
	ldr	w10, [sp, #9656]
	ldr	w11, [sp, #9660]
	cmp	w11, #0
	cset	w11, ne
	eor	w11, w11, #0x1
	and	w11, w11, #0x1
	orr	w10, w10, w11
	cbz	w10, LBB1_1514
; %bb.1513:
	ldr	w10, [sp, #9676]
	str	w10, [sp, #9680]
	b	LBB1_1524
LBB1_1514:
	b	LBB1_1515
LBB1_1515:
	ldr	w10, [sp, #9676]
	lsl	w10, w10, #1
	ldr	w11, [sp, #9672]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1517
; %bb.1516:
	ldr	w10, [sp, #9672]
	str	w10, [sp, #9680]
	b	LBB1_1524
LBB1_1517:
	ldr	w10, [sp, #9672]
	lsl	w10, w10, #1
	ldr	w11, [sp, #9676]
	cmp	w10, w11, lsl #1
	b.hs	LBB1_1519
; %bb.1518:
	ldr	w10, [sp, #9676]
	str	w10, [sp, #9680]
	b	LBB1_1524
LBB1_1519:
	ldr	w10, [sp, #9676]
	ldr	w11, [sp, #9672]
	cmp	w10, w11
	b.hs	LBB1_1521
; %bb.1520:
	ldr	w10, [sp, #9676]
	b	LBB1_1522
LBB1_1521:
	ldr	w10, [sp, #9672]
LBB1_1522:
	str	w10, [sp, #9680]
	b	LBB1_1524
LBB1_1523:
	ldr	w10, [sp, #9672]
	str	w10, [sp, #9680]
LBB1_1524:                              ; %propagateFloat32NaN.exit263
	ldr	w10, [sp, #9680]
	str	w10, [sp, #9404]
	b	LBB1_1584
LBB1_1525:
	ldr	w10, [sp, #9380]
	ldr	w11, [sp, #9368]
	orr	w10, w10, w11
	cbnz	w10, LBB1_1527
; %bb.1526:
	mov	w10, #16                        ; =0x10
	str	w10, [sp, #9652]
	ldr	w10, [sp, #9652]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	mov	w10, #-4194304                  ; =0xffc00000
	str	w10, [sp, #9404]
	b	LBB1_1584
LBB1_1527:
	ldr	w10, [sp, #9384]
	str	w10, [sp, #9648]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #9644]
	str	wzr, [sp, #9640]
	ldr	w10, [sp, #9648]
	ldr	w11, [sp, #9644]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #9640]
	add	w10, w10, w11
	str	w10, [sp, #9404]
	b	LBB1_1584
LBB1_1528:
	ldr	w10, [sp, #9380]
	cbnz	w10, LBB1_1536
; %bb.1529:
	ldr	w10, [sp, #9368]
	cbnz	w10, LBB1_1531
; %bb.1530:
	ldr	w10, [sp, #9384]
	str	w10, [sp, #9636]
	str	wzr, [sp, #9632]
	str	wzr, [sp, #9628]
	ldr	w10, [sp, #9636]
	ldr	w11, [sp, #9632]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #9628]
	add	w10, w10, w11
	str	w10, [sp, #9404]
	b	LBB1_1584
LBB1_1531:
	ldr	w10, [sp, #9368]
	str	w10, [sp, #9616]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1188
	str	x10, [x9, #744]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1176
	str	x10, [x9, #736]
	ldr	w10, [sp, #9616]
	str	w10, [sp, #9624]
	str	wzr, [sp, #9620]
	ldr	w10, [sp, #9624]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_1533
; %bb.1532:
	ldr	w10, [sp, #9620]
	add	w10, w10, #16
	str	w10, [sp, #9620]
	ldr	w10, [sp, #9624]
	lsl	w10, w10, #16
	str	w10, [sp, #9624]
LBB1_1533:
	ldr	w10, [sp, #9624]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_1535
; %bb.1534:
	ldr	w10, [sp, #9620]
	add	w10, w10, #8
	str	w10, [sp, #9620]
	ldr	w10, [sp, #9624]
	lsl	w10, w10, #8
	str	w10, [sp, #9624]
LBB1_1535:                              ; %countLeadingZeros32.exit262
	ldr	w10, [sp, #9624]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #9620]
	add	w10, w11, w10
	str	w10, [sp, #9620]
	ldr	w10, [sp, #9620]
	sub	w10, w10, #8
	str	w10, [sp, #9596]
	ldr	w10, [sp, #9616]
	ldr	w11, [sp, #9596]
	lsl	w10, w10, w11
	ldr	x11, [x9, #736]
	str	w10, [x11]
	ldr	w10, [sp, #9596]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #744]
	str	w10, [x11]
LBB1_1536:
	ldr	w10, [sp, #9376]
	cbnz	w10, LBB1_1544
; %bb.1537:
	ldr	w10, [sp, #9364]
	cbnz	w10, LBB1_1539
; %bb.1538:
	ldr	w10, [sp, #9384]
	str	w10, [sp, #9592]
	str	wzr, [sp, #9588]
	str	wzr, [sp, #9584]
	ldr	w10, [sp, #9592]
	ldr	w11, [sp, #9588]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #9584]
	add	w10, w10, w11
	str	w10, [sp, #9404]
	b	LBB1_1584
LBB1_1539:
	ldr	w10, [sp, #9364]
	str	w10, [sp, #9572]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1184
	str	x10, [x9, #696]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1172
	str	x10, [x9, #688]
	ldr	w10, [sp, #9572]
	str	w10, [sp, #9580]
	str	wzr, [sp, #9576]
	ldr	w10, [sp, #9580]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_1541
; %bb.1540:
	ldr	w10, [sp, #9576]
	add	w10, w10, #16
	str	w10, [sp, #9576]
	ldr	w10, [sp, #9580]
	lsl	w10, w10, #16
	str	w10, [sp, #9580]
LBB1_1541:
	ldr	w10, [sp, #9580]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_1543
; %bb.1542:
	ldr	w10, [sp, #9576]
	add	w10, w10, #8
	str	w10, [sp, #9576]
	ldr	w10, [sp, #9580]
	lsl	w10, w10, #8
	str	w10, [sp, #9580]
LBB1_1543:                              ; %countLeadingZeros32.exit261
	ldr	w10, [sp, #9580]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #9576]
	add	w10, w11, w10
	str	w10, [sp, #9576]
	ldr	w10, [sp, #9576]
	sub	w10, w10, #8
	str	w10, [sp, #9548]
	ldr	w10, [sp, #9572]
	ldr	w11, [sp, #9548]
	lsl	w10, w10, w11
	ldr	x11, [x9, #688]
	str	w10, [x11]
	ldr	w10, [sp, #9548]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #696]
	str	w10, [x11]
LBB1_1544:
	ldr	w10, [sp, #9380]
	ldr	w11, [sp, #9376]
	add	w10, w10, w11
	sub	w10, w10, #127
	str	w10, [sp, #9372]
	ldr	w10, [sp, #9368]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #7
	str	w10, [sp, #9368]
	ldr	w10, [sp, #9364]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #8
	str	w10, [sp, #9364]
	ldr	w10, [sp, #9368]
	ldr	w11, [sp, #9364]
	str	w10, [sp, #9544]
	str	w11, [sp, #9540]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1168
	str	x10, [x9, #664]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1164
	str	x10, [x9, #656]
	ldr	w10, [sp, #9544]
	strh	w10, [x9, #652]
	ldr	w10, [sp, #9544]
	lsr	w10, w10, #16
	strh	w10, [x9, #654]
	ldr	w10, [sp, #9540]
	strh	w10, [x9, #648]
	ldr	w10, [sp, #9540]
	lsr	w10, w10, #16
	strh	w10, [x9, #650]
	ldrh	w10, [x9, #652]
	ldrh	w11, [x9, #648]
	mul	w10, w10, w11
	str	w10, [sp, #9496]
	ldrh	w10, [x9, #652]
	ldrh	w11, [x9, #650]
	mul	w10, w10, w11
	str	w10, [sp, #9504]
	ldrh	w10, [x9, #654]
	ldrh	w11, [x9, #648]
	mul	w10, w10, w11
	str	w10, [sp, #9500]
	ldrh	w10, [x9, #654]
	ldrh	w11, [x9, #650]
	mul	w10, w10, w11
	str	w10, [sp, #9508]
	ldr	w10, [sp, #9500]
	ldr	w11, [sp, #9504]
	add	w10, w11, w10
	str	w10, [sp, #9504]
	ldr	w10, [sp, #9504]
	ldr	w11, [sp, #9500]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #9504]
	lsr	w11, w11, #16
	add	w10, w11, w10, lsl #16
	ldr	w11, [sp, #9508]
	add	w10, w11, w10
	str	w10, [sp, #9508]
	ldr	w10, [sp, #9504]
	lsl	w10, w10, #16
	str	w10, [sp, #9504]
	ldr	w10, [sp, #9504]
	ldr	w11, [sp, #9496]
	add	w10, w11, w10
	str	w10, [sp, #9496]
	ldr	w10, [sp, #9496]
	ldr	w11, [sp, #9504]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #9508]
	add	w10, w11, w10
	str	w10, [sp, #9508]
	ldr	w10, [sp, #9496]
	ldr	x11, [x9, #656]
	str	w10, [x11]
	ldr	w10, [sp, #9508]
	ldr	x11, [x9, #664]
	str	w10, [x11]
	ldr	w10, [sp, #9356]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	ldr	w11, [sp, #9360]
	orr	w10, w11, w10
	str	w10, [sp, #9360]
	ldr	w10, [sp, #9360]
	cmp	wzr, w10, lsl #1
	b.gt	LBB1_1546
; %bb.1545:
	ldr	w10, [sp, #9360]
	lsl	w10, w10, #1
	str	w10, [sp, #9360]
	ldr	w10, [sp, #9372]
	sub	w10, w10, #1
	str	w10, [sp, #9372]
LBB1_1546:
	ldr	w10, [sp, #9384]
	ldr	w11, [sp, #9372]
	ldr	w12, [sp, #9360]
	str	w10, [sp, #9436]
	str	w11, [sp, #9432]
	str	w12, [sp, #9428]
	adrp	x10, l_movlite_inline_float_rounding_mode@PAGE
	add	x10, x10, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w10, [x10]
	str	w10, [sp, #9424]
	ldr	w10, [sp, #9424]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	str	w10, [sp, #9420]
	mov	w10, #64                        ; =0x40
	str	w10, [sp, #9416]
	ldr	w10, [sp, #9420]
	cbnz	w10, LBB1_1558
; %bb.1547:
	ldr	w10, [sp, #9424]
	cmp	w10, #1
	b.ne	LBB1_1549
; %bb.1548:
	str	wzr, [sp, #9416]
	b	LBB1_1557
LBB1_1549:
	mov	w10, #127                       ; =0x7f
	str	w10, [sp, #9416]
	ldr	w10, [sp, #9436]
	cbz	w10, LBB1_1553
; %bb.1550:
	ldr	w10, [sp, #9424]
	cmp	w10, #3
	b.ne	LBB1_1552
; %bb.1551:
	str	wzr, [sp, #9416]
LBB1_1552:
	b	LBB1_1556
LBB1_1553:
	ldr	w10, [sp, #9424]
	cmp	w10, #2
	b.ne	LBB1_1555
; %bb.1554:
	str	wzr, [sp, #9416]
LBB1_1555:
	b	LBB1_1556
LBB1_1556:
	b	LBB1_1557
LBB1_1557:
	b	LBB1_1558
LBB1_1558:
	ldr	w10, [sp, #9428]
	and	w10, w10, #0x7f
	str	w10, [sp, #9412]
	ldr	w10, [sp, #9432]
	uxth	w10, w10
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.gt	LBB1_1578
; %bb.1559:
	ldr	w10, [sp, #9432]
	mov	w11, #253                       ; =0xfd
	cmp	w11, w10
	b.lt	LBB1_1562
; %bb.1560:
	ldr	w10, [sp, #9432]
	cmp	w10, #253
	b.ne	LBB1_1563
; %bb.1561:
	ldr	w10, [sp, #9428]
	ldr	w11, [sp, #9416]
	add	w10, w10, w11
	tbz	w10, #31, LBB1_1563
LBB1_1562:
	mov	w10, #5                         ; =0x5
	str	w10, [sp, #9492]
	ldr	w10, [sp, #9492]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
	ldr	w10, [sp, #9436]
	str	w10, [sp, #9488]
	mov	w10, #255                       ; =0xff
	str	w10, [sp, #9484]
	str	wzr, [sp, #9480]
	ldr	w10, [sp, #9488]
	ldr	w11, [sp, #9484]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #9480]
	add	w10, w10, w11
	ldr	w11, [sp, #9416]
	cmp	w11, #0
	cset	w11, eq
	and	w11, w11, #0x1
	sub	w10, w10, w11
	str	w10, [sp, #9440]
	b	LBB1_1583
LBB1_1563:
	ldr	w10, [sp, #9432]
	tbz	w10, #31, LBB1_1577
; %bb.1564:
	adrp	x10, l_movlite_inline_float_detect_tininess@PAGE
	add	x10, x10, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w11, [x10]
	mov	w10, #1                         ; =0x1
	cmp	w11, #1
	b.eq	LBB1_1567
; %bb.1565:
	ldr	w11, [sp, #9432]
	mov	w10, #1                         ; =0x1
	cmn	w11, #1
	b.lt	LBB1_1567
; %bb.1566:
	ldr	w10, [sp, #9428]
	ldr	w11, [sp, #9416]
	add	w10, w10, w11
	mov	w11, #-2147483648               ; =0x80000000
	cmp	w10, w11
	cset	w10, lo
LBB1_1567:
	and	w10, w10, #0x1
	str	w10, [sp, #9408]
	ldr	w10, [sp, #9428]
	ldr	w11, [sp, #9432]
	neg	w11, w11
	str	w10, [sp, #9476]
	str	w11, [sp, #9472]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #1236
	str	x10, [x9, #600]
	ldr	w10, [sp, #9472]
	cbnz	w10, LBB1_1569
; %bb.1568:
	ldr	w10, [sp, #9476]
	str	w10, [sp, #9460]
	b	LBB1_1573
LBB1_1569:
	ldr	w10, [sp, #9472]
	cmp	w10, #32
	b.ge	LBB1_1571
; %bb.1570:
	ldr	w10, [sp, #9476]
	ldr	w11, [sp, #9472]
	lsr	w10, w10, w11
	ldr	w11, [sp, #9476]
	ldr	w12, [sp, #9472]
	neg	w12, w12
	and	w12, w12, #0x1f
	lsl	w11, w11, w12
	cmp	w11, #0
	cset	w11, ne
	and	w11, w11, #0x1
	orr	w10, w10, w11
	str	w10, [sp, #9460]
	b	LBB1_1572
LBB1_1571:
	ldr	w10, [sp, #9476]
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	str	w10, [sp, #9460]
LBB1_1572:
	b	LBB1_1573
LBB1_1573:                              ; %shift32RightJamming.exit260
	ldr	w10, [sp, #9460]
	ldr	x11, [x9, #600]
	str	w10, [x11]
	str	wzr, [sp, #9432]
	ldr	w10, [sp, #9428]
	and	w10, w10, #0x7f
	str	w10, [sp, #9412]
	ldr	w10, [sp, #9408]
	cbz	w10, LBB1_1576
; %bb.1574:
	ldr	w10, [sp, #9412]
	cbz	w10, LBB1_1576
; %bb.1575:
	mov	w10, #2                         ; =0x2
	str	w10, [sp, #9456]
	ldr	w10, [sp, #9456]
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w11, [x11]
	orr	w10, w11, w10
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1576:
	b	LBB1_1577
LBB1_1577:
	b	LBB1_1578
LBB1_1578:
	ldr	w10, [sp, #9412]
	cbz	w10, LBB1_1580
; %bb.1579:
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w10, w10, #0x1
	adrp	x11, l_movlite_inline_float_exception_flags@PAGE
	add	x11, x11, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w10, [x11]
LBB1_1580:
	ldr	w10, [sp, #9428]
	ldr	w11, [sp, #9416]
	add	w10, w10, w11
	lsr	w10, w10, #7
	str	w10, [sp, #9428]
	ldr	w10, [sp, #9412]
	eor	w10, w10, #0x40
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	ldr	w11, [sp, #9420]
	and	w10, w10, w11
	mov	w11, #-1                        ; =0xffffffff
	eor	w10, w10, w11
	ldr	w11, [sp, #9428]
	and	w10, w11, w10
	str	w10, [sp, #9428]
	ldr	w10, [sp, #9428]
	cbnz	w10, LBB1_1582
; %bb.1581:
	str	wzr, [sp, #9432]
LBB1_1582:
	ldr	w10, [sp, #9436]
	ldr	w11, [sp, #9432]
	ldr	w12, [sp, #9428]
	str	w10, [sp, #9452]
	str	w11, [sp, #9448]
	str	w12, [sp, #9444]
	ldr	w10, [sp, #9452]
	ldr	w11, [sp, #9448]
	lsl	w11, w11, #23
	add	w10, w11, w10, lsl #31
	ldr	w11, [sp, #9444]
	add	w10, w10, w11
	str	w10, [sp, #9440]
LBB1_1583:                              ; %roundAndPackFloat32.exit259
	ldr	w10, [sp, #9440]
	str	w10, [sp, #9404]
LBB1_1584:                              ; %float32_mul.exit258
	ldr	w10, [sp, #9404]
	fmov	s0, w10
	fmov	w10, s0
	str	w10, [sp, #8680]
	mov	w10, #1123024896                ; =0x42f00000
	str	w10, [sp, #8676]
	ldr	w10, [sp, #8680]
	str	w10, [sp, #9352]
	ldr	w10, [sp, #9352]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #8648]
	ldr	w10, [sp, #8680]
	str	w10, [sp, #9348]
	ldr	w10, [sp, #9348]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #8660]
	ldr	w10, [sp, #8680]
	str	w10, [sp, #9344]
	ldr	w10, [sp, #9344]
	lsr	w10, w10, #31
	str	w10, [sp, #8672]
	ldr	w10, [sp, #8676]
	str	w10, [sp, #9340]
	ldr	w10, [sp, #9340]
	and	w10, w10, #0x7fffff
	str	w10, [sp, #8644]
	ldr	w10, [sp, #8676]
	str	w10, [sp, #9336]
	ldr	w10, [sp, #9336]
	lsr	w10, w10, #23
	and	w10, w10, #0xff
	str	w10, [sp, #8656]
	ldr	w10, [sp, #8676]
	str	w10, [sp, #9332]
	ldr	w10, [sp, #9332]
	lsr	w10, w10, #31
	str	w10, [sp, #8668]
	ldr	w10, [sp, #8672]
	ldr	w11, [sp, #8668]
	eor	w10, w10, w11
	str	w10, [sp, #8664]
	ldr	w10, [sp, #8660]
	cmp	w10, #255
	b.ne	LBB1_1644
; %bb.1585:
	ldr	w9, [sp, #8648]
	cbz	w9, LBB1_1613
; %bb.1586:
	ldr	w9, [sp, #8680]
	ldr	w10, [sp, #8676]
	str	w9, [sp, #9304]
	str	w10, [sp, #9300]
	ldr	w9, [sp, #9304]
	str	w9, [sp, #9328]
	ldr	w9, [sp, #9328]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #9296]
	ldr	w9, [sp, #9304]
	str	w9, [sp, #9324]
	ldr	w9, [sp, #9324]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1588
; %bb.1587:
	ldr	w9, [sp, #9324]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1588:                              ; %float32_is_signaling_nan.exit257
	and	w9, w9, #0x1
	str	w9, [sp, #9292]
	ldr	w9, [sp, #9300]
	str	w9, [sp, #9320]
	ldr	w9, [sp, #9320]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #9288]
	ldr	w9, [sp, #9300]
	str	w9, [sp, #9316]
	ldr	w9, [sp, #9316]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1590
; %bb.1589:
	ldr	w9, [sp, #9316]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1590:                              ; %float32_is_signaling_nan.exit256
	and	w9, w9, #0x1
	str	w9, [sp, #9284]
	ldr	w9, [sp, #9304]
	orr	w9, w9, #0x400000
	str	w9, [sp, #9304]
	ldr	w9, [sp, #9300]
	orr	w9, w9, #0x400000
	str	w9, [sp, #9300]
	ldr	w9, [sp, #9292]
	ldr	w10, [sp, #9284]
	orr	w9, w9, w10
	cbz	w9, LBB1_1592
; %bb.1591:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #9312]
	ldr	w9, [sp, #9312]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1592:
	ldr	w9, [sp, #9292]
	cbz	w9, LBB1_1599
; %bb.1593:
	ldr	w9, [sp, #9284]
	cbz	w9, LBB1_1595
; %bb.1594:
	b	LBB1_1603
LBB1_1595:
	ldr	w9, [sp, #9288]
	cbz	w9, LBB1_1597
; %bb.1596:
	ldr	w9, [sp, #9300]
	b	LBB1_1598
LBB1_1597:
	ldr	w9, [sp, #9304]
LBB1_1598:
	str	w9, [sp, #9308]
	b	LBB1_1612
LBB1_1599:
	ldr	w9, [sp, #9296]
	cbz	w9, LBB1_1611
; %bb.1600:
	ldr	w9, [sp, #9284]
	ldr	w10, [sp, #9288]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_1602
; %bb.1601:
	ldr	w9, [sp, #9304]
	str	w9, [sp, #9308]
	b	LBB1_1612
LBB1_1602:
	b	LBB1_1603
LBB1_1603:
	ldr	w9, [sp, #9304]
	lsl	w9, w9, #1
	ldr	w10, [sp, #9300]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1605
; %bb.1604:
	ldr	w9, [sp, #9300]
	str	w9, [sp, #9308]
	b	LBB1_1612
LBB1_1605:
	ldr	w9, [sp, #9300]
	lsl	w9, w9, #1
	ldr	w10, [sp, #9304]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1607
; %bb.1606:
	ldr	w9, [sp, #9304]
	str	w9, [sp, #9308]
	b	LBB1_1612
LBB1_1607:
	ldr	w9, [sp, #9304]
	ldr	w10, [sp, #9300]
	cmp	w9, w10
	b.hs	LBB1_1609
; %bb.1608:
	ldr	w9, [sp, #9304]
	b	LBB1_1610
LBB1_1609:
	ldr	w9, [sp, #9300]
LBB1_1610:
	str	w9, [sp, #9308]
	b	LBB1_1612
LBB1_1611:
	ldr	w9, [sp, #9300]
	str	w9, [sp, #9308]
LBB1_1612:                              ; %propagateFloat32NaN.exit255
	ldr	w9, [sp, #9308]
	str	w9, [sp, #8684]
	b	LBB1_1749
LBB1_1613:
	ldr	w9, [sp, #8656]
	cmp	w9, #255
	b.ne	LBB1_1643
; %bb.1614:
	ldr	w9, [sp, #8644]
	cbz	w9, LBB1_1642
; %bb.1615:
	ldr	w9, [sp, #8680]
	ldr	w10, [sp, #8676]
	str	w9, [sp, #9256]
	str	w10, [sp, #9252]
	ldr	w9, [sp, #9256]
	str	w9, [sp, #9280]
	ldr	w9, [sp, #9280]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #9248]
	ldr	w9, [sp, #9256]
	str	w9, [sp, #9276]
	ldr	w9, [sp, #9276]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1617
; %bb.1616:
	ldr	w9, [sp, #9276]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1617:                              ; %float32_is_signaling_nan.exit254
	and	w9, w9, #0x1
	str	w9, [sp, #9244]
	ldr	w9, [sp, #9252]
	str	w9, [sp, #9272]
	ldr	w9, [sp, #9272]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #9240]
	ldr	w9, [sp, #9252]
	str	w9, [sp, #9268]
	ldr	w9, [sp, #9268]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1619
; %bb.1618:
	ldr	w9, [sp, #9268]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1619:                              ; %float32_is_signaling_nan.exit253
	and	w9, w9, #0x1
	str	w9, [sp, #9236]
	ldr	w9, [sp, #9256]
	orr	w9, w9, #0x400000
	str	w9, [sp, #9256]
	ldr	w9, [sp, #9252]
	orr	w9, w9, #0x400000
	str	w9, [sp, #9252]
	ldr	w9, [sp, #9244]
	ldr	w10, [sp, #9236]
	orr	w9, w9, w10
	cbz	w9, LBB1_1621
; %bb.1620:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #9264]
	ldr	w9, [sp, #9264]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1621:
	ldr	w9, [sp, #9244]
	cbz	w9, LBB1_1628
; %bb.1622:
	ldr	w9, [sp, #9236]
	cbz	w9, LBB1_1624
; %bb.1623:
	b	LBB1_1632
LBB1_1624:
	ldr	w9, [sp, #9240]
	cbz	w9, LBB1_1626
; %bb.1625:
	ldr	w9, [sp, #9252]
	b	LBB1_1627
LBB1_1626:
	ldr	w9, [sp, #9256]
LBB1_1627:
	str	w9, [sp, #9260]
	b	LBB1_1641
LBB1_1628:
	ldr	w9, [sp, #9248]
	cbz	w9, LBB1_1640
; %bb.1629:
	ldr	w9, [sp, #9236]
	ldr	w10, [sp, #9240]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_1631
; %bb.1630:
	ldr	w9, [sp, #9256]
	str	w9, [sp, #9260]
	b	LBB1_1641
LBB1_1631:
	b	LBB1_1632
LBB1_1632:
	ldr	w9, [sp, #9256]
	lsl	w9, w9, #1
	ldr	w10, [sp, #9252]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1634
; %bb.1633:
	ldr	w9, [sp, #9252]
	str	w9, [sp, #9260]
	b	LBB1_1641
LBB1_1634:
	ldr	w9, [sp, #9252]
	lsl	w9, w9, #1
	ldr	w10, [sp, #9256]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1636
; %bb.1635:
	ldr	w9, [sp, #9256]
	str	w9, [sp, #9260]
	b	LBB1_1641
LBB1_1636:
	ldr	w9, [sp, #9256]
	ldr	w10, [sp, #9252]
	cmp	w9, w10
	b.hs	LBB1_1638
; %bb.1637:
	ldr	w9, [sp, #9256]
	b	LBB1_1639
LBB1_1638:
	ldr	w9, [sp, #9252]
LBB1_1639:
	str	w9, [sp, #9260]
	b	LBB1_1641
LBB1_1640:
	ldr	w9, [sp, #9252]
	str	w9, [sp, #9260]
LBB1_1641:                              ; %propagateFloat32NaN.exit252
	ldr	w9, [sp, #9260]
	str	w9, [sp, #8684]
	b	LBB1_1749
LBB1_1642:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #9232]
	ldr	w9, [sp, #9232]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #8684]
	b	LBB1_1749
LBB1_1643:
	ldr	w9, [sp, #8664]
	str	w9, [sp, #9228]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #9224]
	str	wzr, [sp, #9220]
	ldr	w9, [sp, #9228]
	ldr	w10, [sp, #9224]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #9220]
	add	w9, w9, w10
	str	w9, [sp, #8684]
	b	LBB1_1749
LBB1_1644:
	ldr	w10, [sp, #8656]
	cmp	w10, #255
	b.ne	LBB1_1674
; %bb.1645:
	ldr	w9, [sp, #8644]
	cbz	w9, LBB1_1673
; %bb.1646:
	ldr	w9, [sp, #8680]
	ldr	w10, [sp, #8676]
	str	w9, [sp, #9192]
	str	w10, [sp, #9188]
	ldr	w9, [sp, #9192]
	str	w9, [sp, #9216]
	ldr	w9, [sp, #9216]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #9184]
	ldr	w9, [sp, #9192]
	str	w9, [sp, #9212]
	ldr	w9, [sp, #9212]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1648
; %bb.1647:
	ldr	w9, [sp, #9212]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1648:                              ; %float32_is_signaling_nan.exit251
	and	w9, w9, #0x1
	str	w9, [sp, #9180]
	ldr	w9, [sp, #9188]
	str	w9, [sp, #9208]
	ldr	w9, [sp, #9208]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #9176]
	ldr	w9, [sp, #9188]
	str	w9, [sp, #9204]
	ldr	w9, [sp, #9204]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1650
; %bb.1649:
	ldr	w9, [sp, #9204]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1650:                              ; %float32_is_signaling_nan.exit250
	and	w9, w9, #0x1
	str	w9, [sp, #9172]
	ldr	w9, [sp, #9192]
	orr	w9, w9, #0x400000
	str	w9, [sp, #9192]
	ldr	w9, [sp, #9188]
	orr	w9, w9, #0x400000
	str	w9, [sp, #9188]
	ldr	w9, [sp, #9180]
	ldr	w10, [sp, #9172]
	orr	w9, w9, w10
	cbz	w9, LBB1_1652
; %bb.1651:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #9200]
	ldr	w9, [sp, #9200]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1652:
	ldr	w9, [sp, #9180]
	cbz	w9, LBB1_1659
; %bb.1653:
	ldr	w9, [sp, #9172]
	cbz	w9, LBB1_1655
; %bb.1654:
	b	LBB1_1663
LBB1_1655:
	ldr	w9, [sp, #9176]
	cbz	w9, LBB1_1657
; %bb.1656:
	ldr	w9, [sp, #9188]
	b	LBB1_1658
LBB1_1657:
	ldr	w9, [sp, #9192]
LBB1_1658:
	str	w9, [sp, #9196]
	b	LBB1_1672
LBB1_1659:
	ldr	w9, [sp, #9184]
	cbz	w9, LBB1_1671
; %bb.1660:
	ldr	w9, [sp, #9172]
	ldr	w10, [sp, #9176]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_1662
; %bb.1661:
	ldr	w9, [sp, #9192]
	str	w9, [sp, #9196]
	b	LBB1_1672
LBB1_1662:
	b	LBB1_1663
LBB1_1663:
	ldr	w9, [sp, #9192]
	lsl	w9, w9, #1
	ldr	w10, [sp, #9188]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1665
; %bb.1664:
	ldr	w9, [sp, #9188]
	str	w9, [sp, #9196]
	b	LBB1_1672
LBB1_1665:
	ldr	w9, [sp, #9188]
	lsl	w9, w9, #1
	ldr	w10, [sp, #9192]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1667
; %bb.1666:
	ldr	w9, [sp, #9192]
	str	w9, [sp, #9196]
	b	LBB1_1672
LBB1_1667:
	ldr	w9, [sp, #9192]
	ldr	w10, [sp, #9188]
	cmp	w9, w10
	b.hs	LBB1_1669
; %bb.1668:
	ldr	w9, [sp, #9192]
	b	LBB1_1670
LBB1_1669:
	ldr	w9, [sp, #9188]
LBB1_1670:
	str	w9, [sp, #9196]
	b	LBB1_1672
LBB1_1671:
	ldr	w9, [sp, #9188]
	str	w9, [sp, #9196]
LBB1_1672:                              ; %propagateFloat32NaN.exit249
	ldr	w9, [sp, #9196]
	str	w9, [sp, #8684]
	b	LBB1_1749
LBB1_1673:
	ldr	w9, [sp, #8664]
	str	w9, [sp, #9168]
	str	wzr, [sp, #9164]
	str	wzr, [sp, #9160]
	ldr	w9, [sp, #9168]
	ldr	w10, [sp, #9164]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #9160]
	add	w9, w9, w10
	str	w9, [sp, #8684]
	b	LBB1_1749
LBB1_1674:
	ldr	w10, [sp, #8656]
	cbnz	w10, LBB1_1684
; %bb.1675:
	ldr	w10, [sp, #8644]
	cbnz	w10, LBB1_1679
; %bb.1676:
	ldr	w9, [sp, #8660]
	ldr	w10, [sp, #8648]
	orr	w9, w9, w10
	cbnz	w9, LBB1_1678
; %bb.1677:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #9156]
	ldr	w9, [sp, #9156]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #8684]
	b	LBB1_1749
LBB1_1678:
	mov	w9, #8                          ; =0x8
	str	w9, [sp, #9152]
	ldr	w9, [sp, #9152]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #8664]
	str	w9, [sp, #9148]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #9144]
	str	wzr, [sp, #9140]
	ldr	w9, [sp, #9148]
	ldr	w10, [sp, #9144]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #9140]
	add	w9, w9, w10
	str	w9, [sp, #8684]
	b	LBB1_1749
LBB1_1679:
	ldr	w10, [sp, #8644]
	str	w10, [sp, #9128]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #464
	str	x10, [x9, #256]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #452
	str	x10, [x9, #248]
	ldr	w10, [sp, #9128]
	str	w10, [sp, #9136]
	str	wzr, [sp, #9132]
	ldr	w10, [sp, #9136]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_1681
; %bb.1680:
	ldr	w10, [sp, #9132]
	add	w10, w10, #16
	str	w10, [sp, #9132]
	ldr	w10, [sp, #9136]
	lsl	w10, w10, #16
	str	w10, [sp, #9136]
LBB1_1681:
	ldr	w10, [sp, #9136]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_1683
; %bb.1682:
	ldr	w10, [sp, #9132]
	add	w10, w10, #8
	str	w10, [sp, #9132]
	ldr	w10, [sp, #9136]
	lsl	w10, w10, #8
	str	w10, [sp, #9136]
LBB1_1683:                              ; %countLeadingZeros32.exit248
	ldr	w10, [sp, #9136]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #9132]
	add	w10, w11, w10
	str	w10, [sp, #9132]
	ldr	w10, [sp, #9132]
	sub	w10, w10, #8
	str	w10, [sp, #9108]
	ldr	w10, [sp, #9128]
	ldr	w11, [sp, #9108]
	lsl	w10, w10, w11
	ldr	x11, [x9, #248]
	str	w10, [x11]
	ldr	w10, [sp, #9108]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #256]
	str	w10, [x11]
LBB1_1684:
	ldr	w10, [sp, #8660]
	cbnz	w10, LBB1_1692
; %bb.1685:
	ldr	w10, [sp, #8648]
	cbnz	w10, LBB1_1687
; %bb.1686:
	ldr	w9, [sp, #8664]
	str	w9, [sp, #9104]
	str	wzr, [sp, #9100]
	str	wzr, [sp, #9096]
	ldr	w9, [sp, #9104]
	ldr	w10, [sp, #9100]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #9096]
	add	w9, w9, w10
	str	w9, [sp, #8684]
	b	LBB1_1749
LBB1_1687:
	ldr	w10, [sp, #8648]
	str	w10, [sp, #9084]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #468
	str	x10, [x9, #208]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #456
	str	x10, [x9, #200]
	ldr	w10, [sp, #9084]
	str	w10, [sp, #9092]
	str	wzr, [sp, #9088]
	ldr	w10, [sp, #9092]
	cmp	w10, #16, lsl #12               ; =65536
	b.hs	LBB1_1689
; %bb.1688:
	ldr	w10, [sp, #9088]
	add	w10, w10, #16
	str	w10, [sp, #9088]
	ldr	w10, [sp, #9092]
	lsl	w10, w10, #16
	str	w10, [sp, #9092]
LBB1_1689:
	ldr	w10, [sp, #9092]
	mov	w11, #16777216                  ; =0x1000000
	cmp	w10, w11
	b.hs	LBB1_1691
; %bb.1690:
	ldr	w10, [sp, #9088]
	add	w10, w10, #8
	str	w10, [sp, #9088]
	ldr	w10, [sp, #9092]
	lsl	w10, w10, #8
	str	w10, [sp, #9092]
LBB1_1691:                              ; %countLeadingZeros32.exit247
	ldr	w10, [sp, #9092]
	lsr	w10, w10, #24
	ubfx	x10, x10, #0, #32
	adrp	x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x11, x11, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x12, #4                         ; =0x4
	madd	x10, x10, x12, x11
	ldr	w10, [x10]
	ldr	w11, [sp, #9088]
	add	w10, w11, w10
	str	w10, [sp, #9088]
	ldr	w10, [sp, #9088]
	sub	w10, w10, #8
	str	w10, [sp, #9060]
	ldr	w10, [sp, #9084]
	ldr	w11, [sp, #9060]
	lsl	w10, w10, w11
	ldr	x11, [x9, #200]
	str	w10, [x11]
	ldr	w10, [sp, #9060]
	mov	w11, #1                         ; =0x1
	sub	w10, w11, w10
	ldr	x11, [x9, #208]
	str	w10, [x11]
LBB1_1692:
	ldr	w10, [sp, #8660]
	ldr	w11, [sp, #8656]
	sub	w10, w10, w11
	add	w10, w10, #125
	str	w10, [sp, #8652]
	ldr	w10, [sp, #8648]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #7
	str	w10, [sp, #8648]
	ldr	w10, [sp, #8644]
	orr	w10, w10, #0x800000
	lsl	w10, w10, #8
	str	w10, [sp, #8644]
	ldr	w10, [sp, #8644]
	ldr	w11, [sp, #8648]
	ldr	w12, [sp, #8648]
	add	w11, w11, w12
	cmp	w10, w11
	b.hi	LBB1_1694
; %bb.1693:
	ldr	w10, [sp, #8648]
	lsr	w10, w10, #1
	str	w10, [sp, #8648]
	ldr	w10, [sp, #8652]
	add	w10, w10, #1
	str	w10, [sp, #8652]
LBB1_1694:
	ldr	w10, [sp, #8648]
	ldr	w11, [sp, #8644]
	str	w10, [sp, #8932]
	str	wzr, [sp, #8928]
	str	w11, [sp, #8924]
	ldr	w10, [sp, #8924]
	ldr	w11, [sp, #8932]
	cmp	w10, w11
	b.hi	LBB1_1696
; %bb.1695:
	mov	w10, #-1                        ; =0xffffffff
	str	w10, [sp, #8936]
	b	LBB1_1706
LBB1_1696:
	ldr	w10, [sp, #8924]
	lsr	w10, w10, #16
	str	w10, [sp, #8920]
	ldr	w10, [sp, #8920]
	lsl	w10, w10, #16
	ldr	w11, [sp, #8932]
	cmp	w10, w11
	b.hi	LBB1_1698
; %bb.1697:
	mov	w10, #-65536                    ; =0xffff0000
	b	LBB1_1699
LBB1_1698:
	ldr	w10, [sp, #8932]
	ldr	w11, [sp, #8920]
	udiv	w10, w10, w11
	lsl	w10, w10, #16
LBB1_1699:
	str	w10, [sp, #8896]
	ldr	w10, [sp, #8924]
	ldr	w11, [sp, #8896]
	str	w10, [sp, #9056]
	str	w11, [sp, #9052]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #712
	str	x10, [x9, #176]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #708
	str	x10, [x9, #168]
	ldr	w10, [sp, #9056]
	strh	w10, [x9, #164]
	ldr	w10, [sp, #9056]
	lsr	w10, w10, #16
	strh	w10, [x9, #166]
	ldr	w10, [sp, #9052]
	strh	w10, [x9, #160]
	ldr	w10, [sp, #9052]
	lsr	w10, w10, #16
	strh	w10, [x9, #162]
	ldrh	w10, [x9, #164]
	ldrh	w11, [x9, #160]
	mul	w10, w10, w11
	str	w10, [sp, #9008]
	ldrh	w10, [x9, #164]
	ldrh	w11, [x9, #162]
	mul	w10, w10, w11
	str	w10, [sp, #9016]
	ldrh	w10, [x9, #166]
	ldrh	w11, [x9, #160]
	mul	w10, w10, w11
	str	w10, [sp, #9012]
	ldrh	w10, [x9, #166]
	ldrh	w11, [x9, #162]
	mul	w10, w10, w11
	str	w10, [sp, #9020]
	ldr	w10, [sp, #9012]
	ldr	w11, [sp, #9016]
	add	w10, w11, w10
	str	w10, [sp, #9016]
	ldr	w10, [sp, #9016]
	ldr	w11, [sp, #9012]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #9016]
	lsr	w11, w11, #16
	add	w10, w11, w10, lsl #16
	ldr	w11, [sp, #9020]
	add	w10, w11, w10
	str	w10, [sp, #9020]
	ldr	w10, [sp, #9016]
	lsl	w10, w10, #16
	str	w10, [sp, #9016]
	ldr	w10, [sp, #9016]
	ldr	w11, [sp, #9008]
	add	w10, w11, w10
	str	w10, [sp, #9008]
	ldr	w10, [sp, #9008]
	ldr	w11, [sp, #9016]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #9020]
	add	w10, w11, w10
	str	w10, [sp, #9020]
	ldr	w10, [sp, #9008]
	ldr	x11, [x9, #168]
	str	w10, [x11]
	ldr	w10, [sp, #9020]
	ldr	x11, [x9, #176]
	str	w10, [x11]
	ldr	w10, [sp, #8932]
	ldr	w11, [sp, #8928]
	ldr	w12, [sp, #8904]
	ldr	w13, [sp, #8900]
	str	w10, [sp, #9004]
	str	w11, [sp, #9000]
	str	w12, [sp, #8996]
	str	w13, [sp, #8992]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #720
	str	x10, [x9, #120]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #716
	str	x10, [x9, #112]
	ldr	w10, [sp, #9000]
	ldr	w11, [sp, #8992]
	sub	w10, w10, w11
	ldr	x11, [x9, #112]
	str	w10, [x11]
	ldr	w10, [sp, #9004]
	ldr	w11, [sp, #8996]
	sub	w10, w10, w11
	ldr	w11, [sp, #9000]
	ldr	w12, [sp, #8992]
	cmp	w11, w12
	cset	w11, lo
	and	w11, w11, #0x1
	sub	w10, w10, w11
	ldr	x11, [x9, #120]
	str	w10, [x11]
LBB1_1700:                              ; =>This Inner Loop Header: Depth=1
	ldr	w10, [sp, #8912]
	tbz	w10, #31, LBB1_1702
; %bb.1701:                             ;   in Loop: Header=BB1_1700 Depth=1
	ldr	w10, [sp, #8896]
	sub	w10, w10, #16, lsl #12          ; =65536
	str	w10, [sp, #8896]
	ldr	w10, [sp, #8924]
	lsl	w10, w10, #16
	str	w10, [sp, #8916]
	ldr	w10, [sp, #8912]
	ldr	w11, [sp, #8908]
	ldr	w12, [sp, #8920]
	ldr	w13, [sp, #8916]
	str	w10, [sp, #8972]
	str	w11, [sp, #8968]
	str	w12, [sp, #8964]
	str	w13, [sp, #8960]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #720
	str	x10, [x9, #88]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #716
	str	x10, [x9, #80]
	ldr	w10, [sp, #8968]
	ldr	w11, [sp, #8960]
	add	w10, w10, w11
	str	w10, [sp, #8940]
	ldr	w10, [sp, #8940]
	ldr	x11, [x9, #80]
	str	w10, [x11]
	ldr	w10, [sp, #8972]
	ldr	w11, [sp, #8964]
	add	w10, w10, w11
	ldr	w11, [sp, #8940]
	ldr	w12, [sp, #8968]
	cmp	w11, w12
	cset	w11, lo
	and	w11, w11, #0x1
	add	w10, w10, w11
	ldr	x11, [x9, #88]
	str	w10, [x11]
	b	LBB1_1700
LBB1_1702:
	ldr	w10, [sp, #8912]
	ldr	w11, [sp, #8908]
	lsr	w11, w11, #16
	orr	w10, w11, w10, lsl #16
	str	w10, [sp, #8912]
	ldr	w10, [sp, #8920]
	lsl	w10, w10, #16
	ldr	w11, [sp, #8912]
	cmp	w10, w11
	b.hi	LBB1_1704
; %bb.1703:
	mov	w10, #65535                     ; =0xffff
	b	LBB1_1705
LBB1_1704:
	ldr	w10, [sp, #8912]
	ldr	w11, [sp, #8920]
	udiv	w10, w10, w11
LBB1_1705:
	ldr	w11, [sp, #8896]
	orr	w10, w11, w10
	str	w10, [sp, #8896]
	ldr	w10, [sp, #8896]
	str	w10, [sp, #8936]
LBB1_1706:                              ; %estimateDiv64To32.exit246
	ldr	w10, [sp, #8936]
	str	w10, [sp, #8640]
	ldr	w10, [sp, #8640]
	and	w10, w10, #0x3f
	cmp	w10, #2
	b.hi	LBB1_1711
; %bb.1707:
	ldr	w10, [sp, #8644]
	ldr	w11, [sp, #8640]
	str	w10, [sp, #8892]
	str	w11, [sp, #8888]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #436
	str	x10, [x9, #16]
	add	x10, sp, #2, lsl #12            ; =8192
	add	x10, x10, #432
	str	x10, [x9, #8]
	ldr	w10, [sp, #8892]
	strh	w10, [x9, #4]
	ldr	w10, [sp, #8892]
	lsr	w10, w10, #16
	strh	w10, [x9, #6]
	ldr	w10, [sp, #8888]
	strh	w10, [x9]
	ldr	w10, [sp, #8888]
	lsr	w10, w10, #16
	strh	w10, [x9, #2]
	ldrh	w10, [x9, #4]
	ldrh	w11, [x9]
	mul	w10, w10, w11
	str	w10, [sp, #8848]
	ldrh	w10, [x9, #4]
	ldrh	w11, [x9, #2]
	mul	w10, w10, w11
	str	w10, [sp, #8856]
	ldrh	w10, [x9, #6]
	ldrh	w11, [x9]
	mul	w10, w10, w11
	str	w10, [sp, #8852]
	ldrh	w10, [x9, #6]
	ldrh	w11, [x9, #2]
	mul	w10, w10, w11
	str	w10, [sp, #8860]
	ldr	w10, [sp, #8852]
	ldr	w11, [sp, #8856]
	add	w10, w11, w10
	str	w10, [sp, #8856]
	ldr	w10, [sp, #8856]
	ldr	w11, [sp, #8852]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #8856]
	lsr	w11, w11, #16
	add	w10, w11, w10, lsl #16
	ldr	w11, [sp, #8860]
	add	w10, w11, w10
	str	w10, [sp, #8860]
	ldr	w10, [sp, #8856]
	lsl	w10, w10, #16
	str	w10, [sp, #8856]
	ldr	w10, [sp, #8856]
	ldr	w11, [sp, #8848]
	add	w10, w11, w10
	str	w10, [sp, #8848]
	ldr	w10, [sp, #8848]
	ldr	w11, [sp, #8856]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	ldr	w11, [sp, #8860]
	add	w10, w11, w10
	str	w10, [sp, #8860]
	ldr	w10, [sp, #8848]
	ldr	x11, [x9, #8]
	str	w10, [x11]
	ldr	w10, [sp, #8860]
	ldr	x9, [x9, #16]
	str	w10, [x9]
	ldr	w9, [sp, #8648]
	ldr	w10, [sp, #8628]
	ldr	w11, [sp, #8624]
	str	w9, [sp, #8844]
	str	wzr, [sp, #8840]
	str	w10, [sp, #8836]
	str	w11, [sp, #8832]
	add	x9, sp, #2, lsl #12             ; =8192
	add	x9, x9, #444
	str	x9, [x8, #8632]
	add	x9, sp, #2, lsl #12             ; =8192
	add	x9, x9, #440
	str	x9, [x8, #8624]
	ldr	w9, [sp, #8840]
	ldr	w10, [sp, #8832]
	sub	w9, w9, w10
	ldr	x10, [x8, #8624]
	str	w9, [x10]
	ldr	w9, [sp, #8844]
	ldr	w10, [sp, #8836]
	sub	w9, w9, w10
	ldr	w10, [sp, #8840]
	ldr	w11, [sp, #8832]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	sub	w9, w9, w10
	ldr	x10, [x8, #8632]
	str	w9, [x10]
LBB1_1708:                              ; =>This Inner Loop Header: Depth=1
	ldr	w9, [sp, #8636]
	tbz	w9, #31, LBB1_1710
; %bb.1709:                             ;   in Loop: Header=BB1_1708 Depth=1
	ldr	w9, [sp, #8640]
	sub	w9, w9, #1
	str	w9, [sp, #8640]
	ldr	w9, [sp, #8636]
	ldr	w10, [sp, #8632]
	ldr	w11, [sp, #8644]
	str	w9, [sp, #8812]
	str	w10, [sp, #8808]
	str	wzr, [sp, #8804]
	str	w11, [sp, #8800]
	add	x9, sp, #2, lsl #12             ; =8192
	add	x9, x9, #444
	str	x9, [x8, #8600]
	add	x9, sp, #2, lsl #12             ; =8192
	add	x9, x9, #440
	str	x9, [x8, #8592]
	ldr	w9, [sp, #8808]
	ldr	w10, [sp, #8800]
	add	w9, w9, w10
	str	w9, [sp, #8780]
	ldr	w9, [sp, #8780]
	ldr	x10, [x8, #8592]
	str	w9, [x10]
	ldr	w9, [sp, #8812]
	ldr	w10, [sp, #8804]
	add	w9, w9, w10
	ldr	w10, [sp, #8780]
	ldr	w11, [sp, #8808]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	add	w9, w9, w10
	ldr	x10, [x8, #8600]
	str	w9, [x10]
	b	LBB1_1708
LBB1_1710:
	ldr	w9, [sp, #8632]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	ldr	w10, [sp, #8640]
	orr	w9, w10, w9
	str	w9, [sp, #8640]
LBB1_1711:
	ldr	w9, [sp, #8664]
	ldr	w10, [sp, #8652]
	ldr	w11, [sp, #8640]
	str	w9, [sp, #8716]
	str	w10, [sp, #8712]
	str	w11, [sp, #8708]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #8704]
	ldr	w9, [sp, #8704]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #8700]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #8696]
	ldr	w9, [sp, #8700]
	cbnz	w9, LBB1_1723
; %bb.1712:
	ldr	w9, [sp, #8704]
	cmp	w9, #1
	b.ne	LBB1_1714
; %bb.1713:
	str	wzr, [sp, #8696]
	b	LBB1_1722
LBB1_1714:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #8696]
	ldr	w9, [sp, #8716]
	cbz	w9, LBB1_1718
; %bb.1715:
	ldr	w9, [sp, #8704]
	cmp	w9, #3
	b.ne	LBB1_1717
; %bb.1716:
	str	wzr, [sp, #8696]
LBB1_1717:
	b	LBB1_1721
LBB1_1718:
	ldr	w9, [sp, #8704]
	cmp	w9, #2
	b.ne	LBB1_1720
; %bb.1719:
	str	wzr, [sp, #8696]
LBB1_1720:
	b	LBB1_1721
LBB1_1721:
	b	LBB1_1722
LBB1_1722:
	b	LBB1_1723
LBB1_1723:
	ldr	w9, [sp, #8708]
	and	w9, w9, #0x7f
	str	w9, [sp, #8692]
	ldr	w9, [sp, #8712]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_1743
; %bb.1724:
	ldr	w9, [sp, #8712]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_1727
; %bb.1725:
	ldr	w9, [sp, #8712]
	cmp	w9, #253
	b.ne	LBB1_1728
; %bb.1726:
	ldr	w9, [sp, #8708]
	ldr	w10, [sp, #8696]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_1728
LBB1_1727:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #8776]
	ldr	w9, [sp, #8776]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #8716]
	str	w9, [sp, #8772]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #8768]
	str	wzr, [sp, #8764]
	ldr	w9, [sp, #8772]
	ldr	w10, [sp, #8768]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #8764]
	add	w9, w9, w10
	ldr	w10, [sp, #8696]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #8720]
	b	LBB1_1748
LBB1_1728:
	ldr	w9, [sp, #8712]
	tbz	w9, #31, LBB1_1742
; %bb.1729:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_1732
; %bb.1730:
	ldr	w10, [sp, #8712]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_1732
; %bb.1731:
	ldr	w9, [sp, #8708]
	ldr	w10, [sp, #8696]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_1732:
	and	w9, w9, #0x1
	str	w9, [sp, #8688]
	ldr	w9, [sp, #8708]
	ldr	w10, [sp, #8712]
	neg	w10, w10
	str	w9, [sp, #8760]
	str	w10, [sp, #8756]
	add	x9, sp, #2, lsl #12             ; =8192
	add	x9, x9, #516
	str	x9, [x8, #8552]
	ldr	w9, [sp, #8756]
	cbnz	w9, LBB1_1734
; %bb.1733:
	ldr	w9, [sp, #8760]
	str	w9, [sp, #8740]
	b	LBB1_1738
LBB1_1734:
	ldr	w9, [sp, #8756]
	cmp	w9, #32
	b.ge	LBB1_1736
; %bb.1735:
	ldr	w9, [sp, #8760]
	ldr	w10, [sp, #8756]
	lsr	w9, w9, w10
	ldr	w10, [sp, #8760]
	ldr	w11, [sp, #8756]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #8740]
	b	LBB1_1737
LBB1_1736:
	ldr	w9, [sp, #8760]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #8740]
LBB1_1737:
	b	LBB1_1738
LBB1_1738:                              ; %shift32RightJamming.exit245
	ldr	w9, [sp, #8740]
	ldr	x10, [x8, #8552]
	str	w9, [x10]
	str	wzr, [sp, #8712]
	ldr	w9, [sp, #8708]
	and	w9, w9, #0x7f
	str	w9, [sp, #8692]
	ldr	w9, [sp, #8688]
	cbz	w9, LBB1_1741
; %bb.1739:
	ldr	w9, [sp, #8692]
	cbz	w9, LBB1_1741
; %bb.1740:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #8736]
	ldr	w9, [sp, #8736]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1741:
	b	LBB1_1742
LBB1_1742:
	b	LBB1_1743
LBB1_1743:
	ldr	w9, [sp, #8692]
	cbz	w9, LBB1_1745
; %bb.1744:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1745:
	ldr	w9, [sp, #8708]
	ldr	w10, [sp, #8696]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #8708]
	ldr	w9, [sp, #8692]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #8700]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #8708]
	and	w9, w10, w9
	str	w9, [sp, #8708]
	ldr	w9, [sp, #8708]
	cbnz	w9, LBB1_1747
; %bb.1746:
	str	wzr, [sp, #8712]
LBB1_1747:
	ldr	w9, [sp, #8716]
	ldr	w10, [sp, #8712]
	ldr	w11, [sp, #8708]
	str	w9, [sp, #8732]
	str	w10, [sp, #8728]
	str	w11, [sp, #8724]
	ldr	w9, [sp, #8732]
	ldr	w10, [sp, #8728]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #8724]
	add	w9, w9, w10
	str	w9, [sp, #8720]
LBB1_1748:                              ; %roundAndPackFloat32.exit244
	ldr	w9, [sp, #8720]
	str	w9, [sp, #8684]
LBB1_1749:                              ; %float32_div.exit243
	ldr	w9, [sp, #8684]
	fmov	s0, w9
	str	s0, [sp, #32]
	ldr	s0, [sp, #36]
	ldr	s1, [sp, #44]
	fmov	w9, s0
	fmov	w10, s1
	str	w9, [sp, #8232]
	str	w10, [sp, #8228]
	ldr	w9, [sp, #8232]
	str	w9, [sp, #8620]
	ldr	w9, [sp, #8620]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #8200]
	ldr	w9, [sp, #8232]
	str	w9, [sp, #8616]
	ldr	w9, [sp, #8616]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #8212]
	ldr	w9, [sp, #8232]
	str	w9, [sp, #8612]
	ldr	w9, [sp, #8612]
	lsr	w9, w9, #31
	str	w9, [sp, #8224]
	ldr	w9, [sp, #8228]
	str	w9, [sp, #8608]
	ldr	w9, [sp, #8608]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #8196]
	ldr	w9, [sp, #8228]
	str	w9, [sp, #8604]
	ldr	w9, [sp, #8604]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #8208]
	ldr	w9, [sp, #8228]
	str	w9, [sp, #8600]
	ldr	w9, [sp, #8600]
	lsr	w9, w9, #31
	str	w9, [sp, #8220]
	ldr	w9, [sp, #8224]
	ldr	w10, [sp, #8220]
	eor	w9, w9, w10
	str	w9, [sp, #8216]
	ldr	w9, [sp, #8212]
	cmp	w9, #255
	b.ne	LBB1_1783
; %bb.1750:
	ldr	w9, [sp, #8200]
	cbnz	w9, LBB1_1753
; %bb.1751:
	ldr	w9, [sp, #8208]
	cmp	w9, #255
	b.ne	LBB1_1780
; %bb.1752:
	ldr	w9, [sp, #8196]
	cbz	w9, LBB1_1780
LBB1_1753:
	ldr	w9, [sp, #8232]
	ldr	w10, [sp, #8228]
	str	w9, [sp, #8572]
	str	w10, [sp, #8568]
	ldr	w9, [sp, #8572]
	str	w9, [sp, #8596]
	ldr	w9, [sp, #8596]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #8564]
	ldr	w9, [sp, #8572]
	str	w9, [sp, #8592]
	ldr	w9, [sp, #8592]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1755
; %bb.1754:
	ldr	w9, [sp, #8592]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1755:                              ; %float32_is_signaling_nan.exit242
	and	w9, w9, #0x1
	str	w9, [sp, #8560]
	ldr	w9, [sp, #8568]
	str	w9, [sp, #8588]
	ldr	w9, [sp, #8588]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #8556]
	ldr	w9, [sp, #8568]
	str	w9, [sp, #8584]
	ldr	w9, [sp, #8584]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1757
; %bb.1756:
	ldr	w9, [sp, #8584]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1757:                              ; %float32_is_signaling_nan.exit241
	and	w9, w9, #0x1
	str	w9, [sp, #8552]
	ldr	w9, [sp, #8572]
	orr	w9, w9, #0x400000
	str	w9, [sp, #8572]
	ldr	w9, [sp, #8568]
	orr	w9, w9, #0x400000
	str	w9, [sp, #8568]
	ldr	w9, [sp, #8560]
	ldr	w10, [sp, #8552]
	orr	w9, w9, w10
	cbz	w9, LBB1_1759
; %bb.1758:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #8580]
	ldr	w9, [sp, #8580]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1759:
	ldr	w9, [sp, #8560]
	cbz	w9, LBB1_1766
; %bb.1760:
	ldr	w9, [sp, #8552]
	cbz	w9, LBB1_1762
; %bb.1761:
	b	LBB1_1770
LBB1_1762:
	ldr	w9, [sp, #8556]
	cbz	w9, LBB1_1764
; %bb.1763:
	ldr	w9, [sp, #8568]
	b	LBB1_1765
LBB1_1764:
	ldr	w9, [sp, #8572]
LBB1_1765:
	str	w9, [sp, #8576]
	b	LBB1_1779
LBB1_1766:
	ldr	w9, [sp, #8564]
	cbz	w9, LBB1_1778
; %bb.1767:
	ldr	w9, [sp, #8552]
	ldr	w10, [sp, #8556]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_1769
; %bb.1768:
	ldr	w9, [sp, #8572]
	str	w9, [sp, #8576]
	b	LBB1_1779
LBB1_1769:
	b	LBB1_1770
LBB1_1770:
	ldr	w9, [sp, #8572]
	lsl	w9, w9, #1
	ldr	w10, [sp, #8568]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1772
; %bb.1771:
	ldr	w9, [sp, #8568]
	str	w9, [sp, #8576]
	b	LBB1_1779
LBB1_1772:
	ldr	w9, [sp, #8568]
	lsl	w9, w9, #1
	ldr	w10, [sp, #8572]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1774
; %bb.1773:
	ldr	w9, [sp, #8572]
	str	w9, [sp, #8576]
	b	LBB1_1779
LBB1_1774:
	ldr	w9, [sp, #8572]
	ldr	w10, [sp, #8568]
	cmp	w9, w10
	b.hs	LBB1_1776
; %bb.1775:
	ldr	w9, [sp, #8572]
	b	LBB1_1777
LBB1_1776:
	ldr	w9, [sp, #8568]
LBB1_1777:
	str	w9, [sp, #8576]
	b	LBB1_1779
LBB1_1778:
	ldr	w9, [sp, #8568]
	str	w9, [sp, #8576]
LBB1_1779:                              ; %propagateFloat32NaN.exit240
	ldr	w9, [sp, #8576]
	str	w9, [sp, #8236]
	b	LBB1_1871
LBB1_1780:
	ldr	w9, [sp, #8208]
	ldr	w10, [sp, #8196]
	orr	w9, w9, w10
	cbnz	w9, LBB1_1782
; %bb.1781:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #8548]
	ldr	w9, [sp, #8548]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #8236]
	b	LBB1_1871
LBB1_1782:
	ldr	w9, [sp, #8216]
	str	w9, [sp, #8544]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #8540]
	str	wzr, [sp, #8536]
	ldr	w9, [sp, #8544]
	ldr	w10, [sp, #8540]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #8536]
	add	w9, w9, w10
	str	w9, [sp, #8236]
	b	LBB1_1871
LBB1_1783:
	ldr	w9, [sp, #8208]
	cmp	w9, #255
	b.ne	LBB1_1815
; %bb.1784:
	ldr	w9, [sp, #8196]
	cbz	w9, LBB1_1812
; %bb.1785:
	ldr	w9, [sp, #8232]
	ldr	w10, [sp, #8228]
	str	w9, [sp, #8508]
	str	w10, [sp, #8504]
	ldr	w9, [sp, #8508]
	str	w9, [sp, #8532]
	ldr	w9, [sp, #8532]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #8500]
	ldr	w9, [sp, #8508]
	str	w9, [sp, #8528]
	ldr	w9, [sp, #8528]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1787
; %bb.1786:
	ldr	w9, [sp, #8528]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1787:                              ; %float32_is_signaling_nan.exit239
	and	w9, w9, #0x1
	str	w9, [sp, #8496]
	ldr	w9, [sp, #8504]
	str	w9, [sp, #8524]
	ldr	w9, [sp, #8524]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #8492]
	ldr	w9, [sp, #8504]
	str	w9, [sp, #8520]
	ldr	w9, [sp, #8520]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1789
; %bb.1788:
	ldr	w9, [sp, #8520]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1789:                              ; %float32_is_signaling_nan.exit238
	and	w9, w9, #0x1
	str	w9, [sp, #8488]
	ldr	w9, [sp, #8508]
	orr	w9, w9, #0x400000
	str	w9, [sp, #8508]
	ldr	w9, [sp, #8504]
	orr	w9, w9, #0x400000
	str	w9, [sp, #8504]
	ldr	w9, [sp, #8496]
	ldr	w10, [sp, #8488]
	orr	w9, w9, w10
	cbz	w9, LBB1_1791
; %bb.1790:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #8516]
	ldr	w9, [sp, #8516]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1791:
	ldr	w9, [sp, #8496]
	cbz	w9, LBB1_1798
; %bb.1792:
	ldr	w9, [sp, #8488]
	cbz	w9, LBB1_1794
; %bb.1793:
	b	LBB1_1802
LBB1_1794:
	ldr	w9, [sp, #8492]
	cbz	w9, LBB1_1796
; %bb.1795:
	ldr	w9, [sp, #8504]
	b	LBB1_1797
LBB1_1796:
	ldr	w9, [sp, #8508]
LBB1_1797:
	str	w9, [sp, #8512]
	b	LBB1_1811
LBB1_1798:
	ldr	w9, [sp, #8500]
	cbz	w9, LBB1_1810
; %bb.1799:
	ldr	w9, [sp, #8488]
	ldr	w10, [sp, #8492]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_1801
; %bb.1800:
	ldr	w9, [sp, #8508]
	str	w9, [sp, #8512]
	b	LBB1_1811
LBB1_1801:
	b	LBB1_1802
LBB1_1802:
	ldr	w9, [sp, #8508]
	lsl	w9, w9, #1
	ldr	w10, [sp, #8504]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1804
; %bb.1803:
	ldr	w9, [sp, #8504]
	str	w9, [sp, #8512]
	b	LBB1_1811
LBB1_1804:
	ldr	w9, [sp, #8504]
	lsl	w9, w9, #1
	ldr	w10, [sp, #8508]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1806
; %bb.1805:
	ldr	w9, [sp, #8508]
	str	w9, [sp, #8512]
	b	LBB1_1811
LBB1_1806:
	ldr	w9, [sp, #8508]
	ldr	w10, [sp, #8504]
	cmp	w9, w10
	b.hs	LBB1_1808
; %bb.1807:
	ldr	w9, [sp, #8508]
	b	LBB1_1809
LBB1_1808:
	ldr	w9, [sp, #8504]
LBB1_1809:
	str	w9, [sp, #8512]
	b	LBB1_1811
LBB1_1810:
	ldr	w9, [sp, #8504]
	str	w9, [sp, #8512]
LBB1_1811:                              ; %propagateFloat32NaN.exit237
	ldr	w9, [sp, #8512]
	str	w9, [sp, #8236]
	b	LBB1_1871
LBB1_1812:
	ldr	w9, [sp, #8212]
	ldr	w10, [sp, #8200]
	orr	w9, w9, w10
	cbnz	w9, LBB1_1814
; %bb.1813:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #8484]
	ldr	w9, [sp, #8484]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #8236]
	b	LBB1_1871
LBB1_1814:
	ldr	w9, [sp, #8216]
	str	w9, [sp, #8480]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #8476]
	str	wzr, [sp, #8472]
	ldr	w9, [sp, #8480]
	ldr	w10, [sp, #8476]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #8472]
	add	w9, w9, w10
	str	w9, [sp, #8236]
	b	LBB1_1871
LBB1_1815:
	ldr	w9, [sp, #8212]
	cbnz	w9, LBB1_1823
; %bb.1816:
	ldr	w9, [sp, #8200]
	cbnz	w9, LBB1_1818
; %bb.1817:
	ldr	w9, [sp, #8216]
	str	w9, [sp, #8468]
	str	wzr, [sp, #8464]
	str	wzr, [sp, #8460]
	ldr	w9, [sp, #8468]
	ldr	w10, [sp, #8464]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #8460]
	add	w9, w9, w10
	str	w9, [sp, #8236]
	b	LBB1_1871
LBB1_1818:
	ldr	w9, [sp, #8200]
	str	w9, [sp, #8448]
	add	x9, sp, #2, lsl #12             ; =8192
	add	x9, x9, #20
	str	x9, [x8, #8248]
	add	x9, sp, #2, lsl #12             ; =8192
	add	x9, x9, #8
	str	x9, [x8, #8240]
	ldr	w9, [sp, #8448]
	str	w9, [sp, #8456]
	str	wzr, [sp, #8452]
	ldr	w9, [sp, #8456]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_1820
; %bb.1819:
	ldr	w9, [sp, #8452]
	add	w9, w9, #16
	str	w9, [sp, #8452]
	ldr	w9, [sp, #8456]
	lsl	w9, w9, #16
	str	w9, [sp, #8456]
LBB1_1820:
	ldr	w9, [sp, #8456]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_1822
; %bb.1821:
	ldr	w9, [sp, #8452]
	add	w9, w9, #8
	str	w9, [sp, #8452]
	ldr	w9, [sp, #8456]
	lsl	w9, w9, #8
	str	w9, [sp, #8456]
LBB1_1822:                              ; %countLeadingZeros32.exit236
	ldr	w9, [sp, #8456]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #8452]
	add	w9, w10, w9
	str	w9, [sp, #8452]
	ldr	w9, [sp, #8452]
	sub	w9, w9, #8
	str	w9, [sp, #8428]
	ldr	w9, [sp, #8448]
	ldr	w10, [sp, #8428]
	lsl	w9, w9, w10
	ldr	x10, [x8, #8240]
	str	w9, [x10]
	ldr	w9, [sp, #8428]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #8248]
	str	w9, [x10]
LBB1_1823:
	ldr	w9, [sp, #8208]
	cbnz	w9, LBB1_1831
; %bb.1824:
	ldr	w9, [sp, #8196]
	cbnz	w9, LBB1_1826
; %bb.1825:
	ldr	w9, [sp, #8216]
	str	w9, [sp, #8424]
	str	wzr, [sp, #8420]
	str	wzr, [sp, #8416]
	ldr	w9, [sp, #8424]
	ldr	w10, [sp, #8420]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #8416]
	add	w9, w9, w10
	str	w9, [sp, #8236]
	b	LBB1_1871
LBB1_1826:
	ldr	w9, [sp, #8196]
	str	w9, [sp, #8404]
	add	x9, sp, #2, lsl #12             ; =8192
	add	x9, x9, #16
	str	x9, [x8, #8200]
	add	x9, sp, #2, lsl #12             ; =8192
	add	x9, x9, #4
	str	x9, [x8, #8192]
	ldr	w9, [sp, #8404]
	str	w9, [sp, #8412]
	str	wzr, [sp, #8408]
	ldr	w9, [sp, #8412]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_1828
; %bb.1827:
	ldr	w9, [sp, #8408]
	add	w9, w9, #16
	str	w9, [sp, #8408]
	ldr	w9, [sp, #8412]
	lsl	w9, w9, #16
	str	w9, [sp, #8412]
LBB1_1828:
	ldr	w9, [sp, #8412]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_1830
; %bb.1829:
	ldr	w9, [sp, #8408]
	add	w9, w9, #8
	str	w9, [sp, #8408]
	ldr	w9, [sp, #8412]
	lsl	w9, w9, #8
	str	w9, [sp, #8412]
LBB1_1830:                              ; %countLeadingZeros32.exit235
	ldr	w9, [sp, #8412]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #8408]
	add	w9, w10, w9
	str	w9, [sp, #8408]
	ldr	w9, [sp, #8408]
	sub	w9, w9, #8
	str	w9, [sp, #8380]
	ldr	w9, [sp, #8404]
	ldr	w10, [sp, #8380]
	lsl	w9, w9, w10
	ldr	x10, [x8, #8192]
	str	w9, [x10]
	ldr	w9, [sp, #8380]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #8200]
	str	w9, [x10]
LBB1_1831:
	ldr	w9, [sp, #8212]
	ldr	w10, [sp, #8208]
	add	w9, w9, w10
	sub	w9, w9, #127
	str	w9, [sp, #8204]
	ldr	w9, [sp, #8200]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #7
	str	w9, [sp, #8200]
	ldr	w9, [sp, #8196]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #8
	str	w9, [sp, #8196]
	ldr	w9, [sp, #8200]
	ldr	w10, [sp, #8196]
	str	w9, [sp, #8376]
	str	w10, [sp, #8372]
	add	x9, sp, #2, lsl #12             ; =8192
	str	x9, [x8, #8168]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #4092
	str	x9, [x8, #8160]
	ldr	w9, [sp, #8376]
	strh	w9, [x8, #8156]
	ldr	w9, [sp, #8376]
	lsr	w9, w9, #16
	strh	w9, [x8, #8158]
	ldr	w9, [sp, #8372]
	strh	w9, [x8, #8152]
	ldr	w9, [sp, #8372]
	lsr	w9, w9, #16
	strh	w9, [x8, #8154]
	ldrh	w9, [x8, #8156]
	ldrh	w10, [x8, #8152]
	mul	w9, w9, w10
	str	w9, [sp, #8328]
	ldrh	w9, [x8, #8156]
	ldrh	w10, [x8, #8154]
	mul	w9, w9, w10
	str	w9, [sp, #8336]
	ldrh	w9, [x8, #8158]
	ldrh	w10, [x8, #8152]
	mul	w9, w9, w10
	str	w9, [sp, #8332]
	ldrh	w9, [x8, #8158]
	ldrh	w10, [x8, #8154]
	mul	w9, w9, w10
	str	w9, [sp, #8340]
	ldr	w9, [sp, #8332]
	ldr	w10, [sp, #8336]
	add	w9, w10, w9
	str	w9, [sp, #8336]
	ldr	w9, [sp, #8336]
	ldr	w10, [sp, #8332]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #8336]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #8340]
	add	w9, w10, w9
	str	w9, [sp, #8340]
	ldr	w9, [sp, #8336]
	lsl	w9, w9, #16
	str	w9, [sp, #8336]
	ldr	w9, [sp, #8336]
	ldr	w10, [sp, #8328]
	add	w9, w10, w9
	str	w9, [sp, #8328]
	ldr	w9, [sp, #8328]
	ldr	w10, [sp, #8336]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #8340]
	add	w9, w10, w9
	str	w9, [sp, #8340]
	ldr	w9, [sp, #8328]
	ldr	x10, [x8, #8160]
	str	w9, [x10]
	ldr	w9, [sp, #8340]
	ldr	x10, [x8, #8168]
	str	w9, [x10]
	ldr	w9, [sp, #8188]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	ldr	w10, [sp, #8192]
	orr	w9, w10, w9
	str	w9, [sp, #8192]
	ldr	w9, [sp, #8192]
	cmp	wzr, w9, lsl #1
	b.gt	LBB1_1833
; %bb.1832:
	ldr	w9, [sp, #8192]
	lsl	w9, w9, #1
	str	w9, [sp, #8192]
	ldr	w9, [sp, #8204]
	sub	w9, w9, #1
	str	w9, [sp, #8204]
LBB1_1833:
	ldr	w9, [sp, #8216]
	ldr	w10, [sp, #8204]
	ldr	w11, [sp, #8192]
	str	w9, [sp, #8268]
	str	w10, [sp, #8264]
	str	w11, [sp, #8260]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #8256]
	ldr	w9, [sp, #8256]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #8252]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #8248]
	ldr	w9, [sp, #8252]
	cbnz	w9, LBB1_1845
; %bb.1834:
	ldr	w9, [sp, #8256]
	cmp	w9, #1
	b.ne	LBB1_1836
; %bb.1835:
	str	wzr, [sp, #8248]
	b	LBB1_1844
LBB1_1836:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #8248]
	ldr	w9, [sp, #8268]
	cbz	w9, LBB1_1840
; %bb.1837:
	ldr	w9, [sp, #8256]
	cmp	w9, #3
	b.ne	LBB1_1839
; %bb.1838:
	str	wzr, [sp, #8248]
LBB1_1839:
	b	LBB1_1843
LBB1_1840:
	ldr	w9, [sp, #8256]
	cmp	w9, #2
	b.ne	LBB1_1842
; %bb.1841:
	str	wzr, [sp, #8248]
LBB1_1842:
	b	LBB1_1843
LBB1_1843:
	b	LBB1_1844
LBB1_1844:
	b	LBB1_1845
LBB1_1845:
	ldr	w9, [sp, #8260]
	and	w9, w9, #0x7f
	str	w9, [sp, #8244]
	ldr	w9, [sp, #8264]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_1865
; %bb.1846:
	ldr	w9, [sp, #8264]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_1849
; %bb.1847:
	ldr	w9, [sp, #8264]
	cmp	w9, #253
	b.ne	LBB1_1850
; %bb.1848:
	ldr	w9, [sp, #8260]
	ldr	w10, [sp, #8248]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_1850
LBB1_1849:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #8324]
	ldr	w9, [sp, #8324]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #8268]
	str	w9, [sp, #8320]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #8316]
	str	wzr, [sp, #8312]
	ldr	w9, [sp, #8320]
	ldr	w10, [sp, #8316]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #8312]
	add	w9, w9, w10
	ldr	w10, [sp, #8248]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #8272]
	b	LBB1_1870
LBB1_1850:
	ldr	w9, [sp, #8264]
	tbz	w9, #31, LBB1_1864
; %bb.1851:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_1854
; %bb.1852:
	ldr	w10, [sp, #8264]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_1854
; %bb.1853:
	ldr	w9, [sp, #8260]
	ldr	w10, [sp, #8248]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_1854:
	and	w9, w9, #0x1
	str	w9, [sp, #8240]
	ldr	w9, [sp, #8260]
	ldr	w10, [sp, #8264]
	neg	w10, w10
	str	w9, [sp, #8308]
	str	w10, [sp, #8304]
	add	x9, sp, #2, lsl #12             ; =8192
	add	x9, x9, #68
	str	x9, [x8, #8104]
	ldr	w9, [sp, #8304]
	cbnz	w9, LBB1_1856
; %bb.1855:
	ldr	w9, [sp, #8308]
	str	w9, [sp, #8292]
	b	LBB1_1860
LBB1_1856:
	ldr	w9, [sp, #8304]
	cmp	w9, #32
	b.ge	LBB1_1858
; %bb.1857:
	ldr	w9, [sp, #8308]
	ldr	w10, [sp, #8304]
	lsr	w9, w9, w10
	ldr	w10, [sp, #8308]
	ldr	w11, [sp, #8304]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #8292]
	b	LBB1_1859
LBB1_1858:
	ldr	w9, [sp, #8308]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #8292]
LBB1_1859:
	b	LBB1_1860
LBB1_1860:                              ; %shift32RightJamming.exit234
	ldr	w9, [sp, #8292]
	ldr	x10, [x8, #8104]
	str	w9, [x10]
	str	wzr, [sp, #8264]
	ldr	w9, [sp, #8260]
	and	w9, w9, #0x7f
	str	w9, [sp, #8244]
	ldr	w9, [sp, #8240]
	cbz	w9, LBB1_1863
; %bb.1861:
	ldr	w9, [sp, #8244]
	cbz	w9, LBB1_1863
; %bb.1862:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #8288]
	ldr	w9, [sp, #8288]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1863:
	b	LBB1_1864
LBB1_1864:
	b	LBB1_1865
LBB1_1865:
	ldr	w9, [sp, #8244]
	cbz	w9, LBB1_1867
; %bb.1866:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1867:
	ldr	w9, [sp, #8260]
	ldr	w10, [sp, #8248]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #8260]
	ldr	w9, [sp, #8244]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #8252]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #8260]
	and	w9, w10, w9
	str	w9, [sp, #8260]
	ldr	w9, [sp, #8260]
	cbnz	w9, LBB1_1869
; %bb.1868:
	str	wzr, [sp, #8264]
LBB1_1869:
	ldr	w9, [sp, #8268]
	ldr	w10, [sp, #8264]
	ldr	w11, [sp, #8260]
	str	w9, [sp, #8284]
	str	w10, [sp, #8280]
	str	w11, [sp, #8276]
	ldr	w9, [sp, #8284]
	ldr	w10, [sp, #8280]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #8276]
	add	w9, w9, w10
	str	w9, [sp, #8272]
LBB1_1870:                              ; %roundAndPackFloat32.exit233
	ldr	w9, [sp, #8272]
	str	w9, [sp, #8236]
LBB1_1871:                              ; %float32_mul.exit232
	ldr	w9, [sp, #8236]
	fmov	s0, w9
	str	s0, [sp, #28]
	ldr	s0, [sp, #28]
	ldr	s1, [sp, #48]
	fmov	w9, s1
	str	w9, [sp, #7512]
	mov	w9, #1121714176                 ; =0x42dc0000
	str	w9, [sp, #7508]
	ldr	w9, [sp, #7512]
	str	w9, [sp, #8184]
	ldr	w9, [sp, #8184]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #7480]
	ldr	w9, [sp, #7512]
	str	w9, [sp, #8180]
	ldr	w9, [sp, #8180]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #7492]
	ldr	w9, [sp, #7512]
	str	w9, [sp, #8176]
	ldr	w9, [sp, #8176]
	lsr	w9, w9, #31
	str	w9, [sp, #7504]
	ldr	w9, [sp, #7508]
	str	w9, [sp, #8172]
	ldr	w9, [sp, #8172]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #7476]
	ldr	w9, [sp, #7508]
	str	w9, [sp, #8168]
	ldr	w9, [sp, #8168]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #7488]
	ldr	w9, [sp, #7508]
	str	w9, [sp, #8164]
	ldr	w9, [sp, #8164]
	lsr	w9, w9, #31
	str	w9, [sp, #7500]
	ldr	w9, [sp, #7504]
	ldr	w10, [sp, #7500]
	eor	w9, w9, w10
	str	w9, [sp, #7496]
	ldr	w9, [sp, #7492]
	cmp	w9, #255
	b.ne	LBB1_1931
; %bb.1872:
	ldr	w9, [sp, #7480]
	cbz	w9, LBB1_1900
; %bb.1873:
	ldr	w9, [sp, #7512]
	ldr	w10, [sp, #7508]
	str	w9, [sp, #8136]
	str	w10, [sp, #8132]
	ldr	w9, [sp, #8136]
	str	w9, [sp, #8160]
	ldr	w9, [sp, #8160]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #8128]
	ldr	w9, [sp, #8136]
	str	w9, [sp, #8156]
	ldr	w9, [sp, #8156]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1875
; %bb.1874:
	ldr	w9, [sp, #8156]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1875:                              ; %float32_is_signaling_nan.exit231
	and	w9, w9, #0x1
	str	w9, [sp, #8124]
	ldr	w9, [sp, #8132]
	str	w9, [sp, #8152]
	ldr	w9, [sp, #8152]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #8120]
	ldr	w9, [sp, #8132]
	str	w9, [sp, #8148]
	ldr	w9, [sp, #8148]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1877
; %bb.1876:
	ldr	w9, [sp, #8148]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1877:                              ; %float32_is_signaling_nan.exit230
	and	w9, w9, #0x1
	str	w9, [sp, #8116]
	ldr	w9, [sp, #8136]
	orr	w9, w9, #0x400000
	str	w9, [sp, #8136]
	ldr	w9, [sp, #8132]
	orr	w9, w9, #0x400000
	str	w9, [sp, #8132]
	ldr	w9, [sp, #8124]
	ldr	w10, [sp, #8116]
	orr	w9, w9, w10
	cbz	w9, LBB1_1879
; %bb.1878:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #8144]
	ldr	w9, [sp, #8144]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1879:
	ldr	w9, [sp, #8124]
	cbz	w9, LBB1_1886
; %bb.1880:
	ldr	w9, [sp, #8116]
	cbz	w9, LBB1_1882
; %bb.1881:
	b	LBB1_1890
LBB1_1882:
	ldr	w9, [sp, #8120]
	cbz	w9, LBB1_1884
; %bb.1883:
	ldr	w9, [sp, #8132]
	b	LBB1_1885
LBB1_1884:
	ldr	w9, [sp, #8136]
LBB1_1885:
	str	w9, [sp, #8140]
	b	LBB1_1899
LBB1_1886:
	ldr	w9, [sp, #8128]
	cbz	w9, LBB1_1898
; %bb.1887:
	ldr	w9, [sp, #8116]
	ldr	w10, [sp, #8120]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_1889
; %bb.1888:
	ldr	w9, [sp, #8136]
	str	w9, [sp, #8140]
	b	LBB1_1899
LBB1_1889:
	b	LBB1_1890
LBB1_1890:
	ldr	w9, [sp, #8136]
	lsl	w9, w9, #1
	ldr	w10, [sp, #8132]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1892
; %bb.1891:
	ldr	w9, [sp, #8132]
	str	w9, [sp, #8140]
	b	LBB1_1899
LBB1_1892:
	ldr	w9, [sp, #8132]
	lsl	w9, w9, #1
	ldr	w10, [sp, #8136]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1894
; %bb.1893:
	ldr	w9, [sp, #8136]
	str	w9, [sp, #8140]
	b	LBB1_1899
LBB1_1894:
	ldr	w9, [sp, #8136]
	ldr	w10, [sp, #8132]
	cmp	w9, w10
	b.hs	LBB1_1896
; %bb.1895:
	ldr	w9, [sp, #8136]
	b	LBB1_1897
LBB1_1896:
	ldr	w9, [sp, #8132]
LBB1_1897:
	str	w9, [sp, #8140]
	b	LBB1_1899
LBB1_1898:
	ldr	w9, [sp, #8132]
	str	w9, [sp, #8140]
LBB1_1899:                              ; %propagateFloat32NaN.exit229
	ldr	w9, [sp, #8140]
	str	w9, [sp, #7516]
	b	LBB1_2036
LBB1_1900:
	ldr	w9, [sp, #7488]
	cmp	w9, #255
	b.ne	LBB1_1930
; %bb.1901:
	ldr	w9, [sp, #7476]
	cbz	w9, LBB1_1929
; %bb.1902:
	ldr	w9, [sp, #7512]
	ldr	w10, [sp, #7508]
	str	w9, [sp, #8088]
	str	w10, [sp, #8084]
	ldr	w9, [sp, #8088]
	str	w9, [sp, #8112]
	ldr	w9, [sp, #8112]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #8080]
	ldr	w9, [sp, #8088]
	str	w9, [sp, #8108]
	ldr	w9, [sp, #8108]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1904
; %bb.1903:
	ldr	w9, [sp, #8108]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1904:                              ; %float32_is_signaling_nan.exit228
	and	w9, w9, #0x1
	str	w9, [sp, #8076]
	ldr	w9, [sp, #8084]
	str	w9, [sp, #8104]
	ldr	w9, [sp, #8104]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #8072]
	ldr	w9, [sp, #8084]
	str	w9, [sp, #8100]
	ldr	w9, [sp, #8100]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1906
; %bb.1905:
	ldr	w9, [sp, #8100]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1906:                              ; %float32_is_signaling_nan.exit227
	and	w9, w9, #0x1
	str	w9, [sp, #8068]
	ldr	w9, [sp, #8088]
	orr	w9, w9, #0x400000
	str	w9, [sp, #8088]
	ldr	w9, [sp, #8084]
	orr	w9, w9, #0x400000
	str	w9, [sp, #8084]
	ldr	w9, [sp, #8076]
	ldr	w10, [sp, #8068]
	orr	w9, w9, w10
	cbz	w9, LBB1_1908
; %bb.1907:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #8096]
	ldr	w9, [sp, #8096]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1908:
	ldr	w9, [sp, #8076]
	cbz	w9, LBB1_1915
; %bb.1909:
	ldr	w9, [sp, #8068]
	cbz	w9, LBB1_1911
; %bb.1910:
	b	LBB1_1919
LBB1_1911:
	ldr	w9, [sp, #8072]
	cbz	w9, LBB1_1913
; %bb.1912:
	ldr	w9, [sp, #8084]
	b	LBB1_1914
LBB1_1913:
	ldr	w9, [sp, #8088]
LBB1_1914:
	str	w9, [sp, #8092]
	b	LBB1_1928
LBB1_1915:
	ldr	w9, [sp, #8080]
	cbz	w9, LBB1_1927
; %bb.1916:
	ldr	w9, [sp, #8068]
	ldr	w10, [sp, #8072]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_1918
; %bb.1917:
	ldr	w9, [sp, #8088]
	str	w9, [sp, #8092]
	b	LBB1_1928
LBB1_1918:
	b	LBB1_1919
LBB1_1919:
	ldr	w9, [sp, #8088]
	lsl	w9, w9, #1
	ldr	w10, [sp, #8084]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1921
; %bb.1920:
	ldr	w9, [sp, #8084]
	str	w9, [sp, #8092]
	b	LBB1_1928
LBB1_1921:
	ldr	w9, [sp, #8084]
	lsl	w9, w9, #1
	ldr	w10, [sp, #8088]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1923
; %bb.1922:
	ldr	w9, [sp, #8088]
	str	w9, [sp, #8092]
	b	LBB1_1928
LBB1_1923:
	ldr	w9, [sp, #8088]
	ldr	w10, [sp, #8084]
	cmp	w9, w10
	b.hs	LBB1_1925
; %bb.1924:
	ldr	w9, [sp, #8088]
	b	LBB1_1926
LBB1_1925:
	ldr	w9, [sp, #8084]
LBB1_1926:
	str	w9, [sp, #8092]
	b	LBB1_1928
LBB1_1927:
	ldr	w9, [sp, #8084]
	str	w9, [sp, #8092]
LBB1_1928:                              ; %propagateFloat32NaN.exit226
	ldr	w9, [sp, #8092]
	str	w9, [sp, #7516]
	b	LBB1_2036
LBB1_1929:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #8064]
	ldr	w9, [sp, #8064]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #7516]
	b	LBB1_2036
LBB1_1930:
	ldr	w9, [sp, #7496]
	str	w9, [sp, #8060]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #8056]
	str	wzr, [sp, #8052]
	ldr	w9, [sp, #8060]
	ldr	w10, [sp, #8056]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #8052]
	add	w9, w9, w10
	str	w9, [sp, #7516]
	b	LBB1_2036
LBB1_1931:
	ldr	w9, [sp, #7488]
	cmp	w9, #255
	b.ne	LBB1_1961
; %bb.1932:
	ldr	w9, [sp, #7476]
	cbz	w9, LBB1_1960
; %bb.1933:
	ldr	w9, [sp, #7512]
	ldr	w10, [sp, #7508]
	str	w9, [sp, #8024]
	str	w10, [sp, #8020]
	ldr	w9, [sp, #8024]
	str	w9, [sp, #8048]
	ldr	w9, [sp, #8048]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #8016]
	ldr	w9, [sp, #8024]
	str	w9, [sp, #8044]
	ldr	w9, [sp, #8044]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1935
; %bb.1934:
	ldr	w9, [sp, #8044]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1935:                              ; %float32_is_signaling_nan.exit225
	and	w9, w9, #0x1
	str	w9, [sp, #8012]
	ldr	w9, [sp, #8020]
	str	w9, [sp, #8040]
	ldr	w9, [sp, #8040]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #8008]
	ldr	w9, [sp, #8020]
	str	w9, [sp, #8036]
	ldr	w9, [sp, #8036]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_1937
; %bb.1936:
	ldr	w9, [sp, #8036]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_1937:                              ; %float32_is_signaling_nan.exit224
	and	w9, w9, #0x1
	str	w9, [sp, #8004]
	ldr	w9, [sp, #8024]
	orr	w9, w9, #0x400000
	str	w9, [sp, #8024]
	ldr	w9, [sp, #8020]
	orr	w9, w9, #0x400000
	str	w9, [sp, #8020]
	ldr	w9, [sp, #8012]
	ldr	w10, [sp, #8004]
	orr	w9, w9, w10
	cbz	w9, LBB1_1939
; %bb.1938:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #8032]
	ldr	w9, [sp, #8032]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_1939:
	ldr	w9, [sp, #8012]
	cbz	w9, LBB1_1946
; %bb.1940:
	ldr	w9, [sp, #8004]
	cbz	w9, LBB1_1942
; %bb.1941:
	b	LBB1_1950
LBB1_1942:
	ldr	w9, [sp, #8008]
	cbz	w9, LBB1_1944
; %bb.1943:
	ldr	w9, [sp, #8020]
	b	LBB1_1945
LBB1_1944:
	ldr	w9, [sp, #8024]
LBB1_1945:
	str	w9, [sp, #8028]
	b	LBB1_1959
LBB1_1946:
	ldr	w9, [sp, #8016]
	cbz	w9, LBB1_1958
; %bb.1947:
	ldr	w9, [sp, #8004]
	ldr	w10, [sp, #8008]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_1949
; %bb.1948:
	ldr	w9, [sp, #8024]
	str	w9, [sp, #8028]
	b	LBB1_1959
LBB1_1949:
	b	LBB1_1950
LBB1_1950:
	ldr	w9, [sp, #8024]
	lsl	w9, w9, #1
	ldr	w10, [sp, #8020]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1952
; %bb.1951:
	ldr	w9, [sp, #8020]
	str	w9, [sp, #8028]
	b	LBB1_1959
LBB1_1952:
	ldr	w9, [sp, #8020]
	lsl	w9, w9, #1
	ldr	w10, [sp, #8024]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_1954
; %bb.1953:
	ldr	w9, [sp, #8024]
	str	w9, [sp, #8028]
	b	LBB1_1959
LBB1_1954:
	ldr	w9, [sp, #8024]
	ldr	w10, [sp, #8020]
	cmp	w9, w10
	b.hs	LBB1_1956
; %bb.1955:
	ldr	w9, [sp, #8024]
	b	LBB1_1957
LBB1_1956:
	ldr	w9, [sp, #8020]
LBB1_1957:
	str	w9, [sp, #8028]
	b	LBB1_1959
LBB1_1958:
	ldr	w9, [sp, #8020]
	str	w9, [sp, #8028]
LBB1_1959:                              ; %propagateFloat32NaN.exit223
	ldr	w9, [sp, #8028]
	str	w9, [sp, #7516]
	b	LBB1_2036
LBB1_1960:
	ldr	w9, [sp, #7496]
	str	w9, [sp, #8000]
	str	wzr, [sp, #7996]
	str	wzr, [sp, #7992]
	ldr	w9, [sp, #8000]
	ldr	w10, [sp, #7996]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #7992]
	add	w9, w9, w10
	str	w9, [sp, #7516]
	b	LBB1_2036
LBB1_1961:
	ldr	w9, [sp, #7488]
	cbnz	w9, LBB1_1971
; %bb.1962:
	ldr	w9, [sp, #7476]
	cbnz	w9, LBB1_1966
; %bb.1963:
	ldr	w9, [sp, #7492]
	ldr	w10, [sp, #7480]
	orr	w9, w9, w10
	cbnz	w9, LBB1_1965
; %bb.1964:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #7988]
	ldr	w9, [sp, #7988]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #7516]
	b	LBB1_2036
LBB1_1965:
	mov	w9, #8                          ; =0x8
	str	w9, [sp, #7984]
	ldr	w9, [sp, #7984]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #7496]
	str	w9, [sp, #7980]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #7976]
	str	wzr, [sp, #7972]
	ldr	w9, [sp, #7980]
	ldr	w10, [sp, #7976]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #7972]
	add	w9, w9, w10
	str	w9, [sp, #7516]
	b	LBB1_2036
LBB1_1966:
	ldr	w9, [sp, #7476]
	str	w9, [sp, #7960]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3392
	str	x9, [x8, #7760]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3380
	str	x9, [x8, #7752]
	ldr	w9, [sp, #7960]
	str	w9, [sp, #7968]
	str	wzr, [sp, #7964]
	ldr	w9, [sp, #7968]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_1968
; %bb.1967:
	ldr	w9, [sp, #7964]
	add	w9, w9, #16
	str	w9, [sp, #7964]
	ldr	w9, [sp, #7968]
	lsl	w9, w9, #16
	str	w9, [sp, #7968]
LBB1_1968:
	ldr	w9, [sp, #7968]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_1970
; %bb.1969:
	ldr	w9, [sp, #7964]
	add	w9, w9, #8
	str	w9, [sp, #7964]
	ldr	w9, [sp, #7968]
	lsl	w9, w9, #8
	str	w9, [sp, #7968]
LBB1_1970:                              ; %countLeadingZeros32.exit222
	ldr	w9, [sp, #7968]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #7964]
	add	w9, w10, w9
	str	w9, [sp, #7964]
	ldr	w9, [sp, #7964]
	sub	w9, w9, #8
	str	w9, [sp, #7940]
	ldr	w9, [sp, #7960]
	ldr	w10, [sp, #7940]
	lsl	w9, w9, w10
	ldr	x10, [x8, #7752]
	str	w9, [x10]
	ldr	w9, [sp, #7940]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #7760]
	str	w9, [x10]
LBB1_1971:
	ldr	w9, [sp, #7492]
	cbnz	w9, LBB1_1979
; %bb.1972:
	ldr	w9, [sp, #7480]
	cbnz	w9, LBB1_1974
; %bb.1973:
	ldr	w9, [sp, #7496]
	str	w9, [sp, #7936]
	str	wzr, [sp, #7932]
	str	wzr, [sp, #7928]
	ldr	w9, [sp, #7936]
	ldr	w10, [sp, #7932]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #7928]
	add	w9, w9, w10
	str	w9, [sp, #7516]
	b	LBB1_2036
LBB1_1974:
	ldr	w9, [sp, #7480]
	str	w9, [sp, #7916]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3396
	str	x9, [x8, #7712]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3384
	str	x9, [x8, #7704]
	ldr	w9, [sp, #7916]
	str	w9, [sp, #7924]
	str	wzr, [sp, #7920]
	ldr	w9, [sp, #7924]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_1976
; %bb.1975:
	ldr	w9, [sp, #7920]
	add	w9, w9, #16
	str	w9, [sp, #7920]
	ldr	w9, [sp, #7924]
	lsl	w9, w9, #16
	str	w9, [sp, #7924]
LBB1_1976:
	ldr	w9, [sp, #7924]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_1978
; %bb.1977:
	ldr	w9, [sp, #7920]
	add	w9, w9, #8
	str	w9, [sp, #7920]
	ldr	w9, [sp, #7924]
	lsl	w9, w9, #8
	str	w9, [sp, #7924]
LBB1_1978:                              ; %countLeadingZeros32.exit221
	ldr	w9, [sp, #7924]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #7920]
	add	w9, w10, w9
	str	w9, [sp, #7920]
	ldr	w9, [sp, #7920]
	sub	w9, w9, #8
	str	w9, [sp, #7892]
	ldr	w9, [sp, #7916]
	ldr	w10, [sp, #7892]
	lsl	w9, w9, w10
	ldr	x10, [x8, #7704]
	str	w9, [x10]
	ldr	w9, [sp, #7892]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #7712]
	str	w9, [x10]
LBB1_1979:
	ldr	w9, [sp, #7492]
	ldr	w10, [sp, #7488]
	sub	w9, w9, w10
	add	w9, w9, #125
	str	w9, [sp, #7484]
	ldr	w9, [sp, #7480]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #7
	str	w9, [sp, #7480]
	ldr	w9, [sp, #7476]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #8
	str	w9, [sp, #7476]
	ldr	w9, [sp, #7476]
	ldr	w10, [sp, #7480]
	ldr	w11, [sp, #7480]
	add	w10, w10, w11
	cmp	w9, w10
	b.hi	LBB1_1981
; %bb.1980:
	ldr	w9, [sp, #7480]
	lsr	w9, w9, #1
	str	w9, [sp, #7480]
	ldr	w9, [sp, #7484]
	add	w9, w9, #1
	str	w9, [sp, #7484]
LBB1_1981:
	ldr	w9, [sp, #7480]
	ldr	w10, [sp, #7476]
	str	w9, [sp, #7764]
	str	wzr, [sp, #7760]
	str	w10, [sp, #7756]
	ldr	w9, [sp, #7756]
	ldr	w10, [sp, #7764]
	cmp	w9, w10
	b.hi	LBB1_1983
; %bb.1982:
	mov	w9, #-1                         ; =0xffffffff
	str	w9, [sp, #7768]
	b	LBB1_1993
LBB1_1983:
	ldr	w9, [sp, #7756]
	lsr	w9, w9, #16
	str	w9, [sp, #7752]
	ldr	w9, [sp, #7752]
	lsl	w9, w9, #16
	ldr	w10, [sp, #7764]
	cmp	w9, w10
	b.hi	LBB1_1985
; %bb.1984:
	mov	w9, #-65536                     ; =0xffff0000
	b	LBB1_1986
LBB1_1985:
	ldr	w9, [sp, #7764]
	ldr	w10, [sp, #7752]
	udiv	w9, w9, w10
	lsl	w9, w9, #16
LBB1_1986:
	str	w9, [sp, #7728]
	ldr	w9, [sp, #7756]
	ldr	w10, [sp, #7728]
	str	w9, [sp, #7888]
	str	w10, [sp, #7884]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3640
	str	x9, [x8, #7680]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3636
	str	x9, [x8, #7672]
	ldr	w9, [sp, #7888]
	strh	w9, [sp, #7860]
	ldr	w9, [sp, #7888]
	lsr	w9, w9, #16
	strh	w9, [sp, #7862]
	ldr	w9, [sp, #7884]
	strh	w9, [sp, #7856]
	ldr	w9, [sp, #7884]
	lsr	w9, w9, #16
	strh	w9, [sp, #7858]
	ldrh	w9, [sp, #7860]
	ldrh	w10, [sp, #7856]
	mul	w9, w9, w10
	str	w9, [sp, #7840]
	ldrh	w9, [sp, #7860]
	ldrh	w10, [sp, #7858]
	mul	w9, w9, w10
	str	w9, [sp, #7848]
	ldrh	w9, [sp, #7862]
	ldrh	w10, [sp, #7856]
	mul	w9, w9, w10
	str	w9, [sp, #7844]
	ldrh	w9, [sp, #7862]
	ldrh	w10, [sp, #7858]
	mul	w9, w9, w10
	str	w9, [sp, #7852]
	ldr	w9, [sp, #7844]
	ldr	w10, [sp, #7848]
	add	w9, w10, w9
	str	w9, [sp, #7848]
	ldr	w9, [sp, #7848]
	ldr	w10, [sp, #7844]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #7848]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #7852]
	add	w9, w10, w9
	str	w9, [sp, #7852]
	ldr	w9, [sp, #7848]
	lsl	w9, w9, #16
	str	w9, [sp, #7848]
	ldr	w9, [sp, #7848]
	ldr	w10, [sp, #7840]
	add	w9, w10, w9
	str	w9, [sp, #7840]
	ldr	w9, [sp, #7840]
	ldr	w10, [sp, #7848]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #7852]
	add	w9, w10, w9
	str	w9, [sp, #7852]
	ldr	w9, [sp, #7840]
	ldr	x10, [x8, #7672]
	str	w9, [x10]
	ldr	w9, [sp, #7852]
	ldr	x10, [x8, #7680]
	str	w9, [x10]
	ldr	w9, [sp, #7764]
	ldr	w10, [sp, #7760]
	ldr	w11, [sp, #7736]
	ldr	w12, [sp, #7732]
	str	w9, [sp, #7836]
	str	w10, [sp, #7832]
	str	w11, [sp, #7828]
	str	w12, [sp, #7824]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3648
	str	x9, [x8, #7624]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3644
	str	x9, [x8, #7616]
	ldr	w9, [sp, #7832]
	ldr	w10, [sp, #7824]
	sub	w9, w9, w10
	ldr	x10, [x8, #7616]
	str	w9, [x10]
	ldr	w9, [sp, #7836]
	ldr	w10, [sp, #7828]
	sub	w9, w9, w10
	ldr	w10, [sp, #7832]
	ldr	w11, [sp, #7824]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	sub	w9, w9, w10
	ldr	x10, [x8, #7624]
	str	w9, [x10]
LBB1_1987:                              ; =>This Inner Loop Header: Depth=1
	ldr	w9, [sp, #7744]
	tbz	w9, #31, LBB1_1989
; %bb.1988:                             ;   in Loop: Header=BB1_1987 Depth=1
	ldr	w9, [sp, #7728]
	sub	w9, w9, #16, lsl #12            ; =65536
	str	w9, [sp, #7728]
	ldr	w9, [sp, #7756]
	lsl	w9, w9, #16
	str	w9, [sp, #7748]
	ldr	w9, [sp, #7744]
	ldr	w10, [sp, #7740]
	ldr	w11, [sp, #7752]
	ldr	w12, [sp, #7748]
	str	w9, [sp, #7804]
	str	w10, [sp, #7800]
	str	w11, [sp, #7796]
	str	w12, [sp, #7792]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3648
	str	x9, [x8, #7592]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3644
	str	x9, [x8, #7584]
	ldr	w9, [sp, #7800]
	ldr	w10, [sp, #7792]
	add	w9, w9, w10
	str	w9, [sp, #7772]
	ldr	w9, [sp, #7772]
	ldr	x10, [x8, #7584]
	str	w9, [x10]
	ldr	w9, [sp, #7804]
	ldr	w10, [sp, #7796]
	add	w9, w9, w10
	ldr	w10, [sp, #7772]
	ldr	w11, [sp, #7800]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	add	w9, w9, w10
	ldr	x10, [x8, #7592]
	str	w9, [x10]
	b	LBB1_1987
LBB1_1989:
	ldr	w9, [sp, #7744]
	ldr	w10, [sp, #7740]
	lsr	w10, w10, #16
	orr	w9, w10, w9, lsl #16
	str	w9, [sp, #7744]
	ldr	w9, [sp, #7752]
	lsl	w9, w9, #16
	ldr	w10, [sp, #7744]
	cmp	w9, w10
	b.hi	LBB1_1991
; %bb.1990:
	mov	w9, #65535                      ; =0xffff
	b	LBB1_1992
LBB1_1991:
	ldr	w9, [sp, #7744]
	ldr	w10, [sp, #7752]
	udiv	w9, w9, w10
LBB1_1992:
	ldr	w10, [sp, #7728]
	orr	w9, w10, w9
	str	w9, [sp, #7728]
	ldr	w9, [sp, #7728]
	str	w9, [sp, #7768]
LBB1_1993:                              ; %estimateDiv64To32.exit220
	ldr	w9, [sp, #7768]
	str	w9, [sp, #7472]
	ldr	w9, [sp, #7472]
	and	w9, w9, #0x3f
	cmp	w9, #2
	b.hi	LBB1_1998
; %bb.1994:
	ldr	w9, [sp, #7476]
	ldr	w10, [sp, #7472]
	str	w9, [sp, #7724]
	str	w10, [sp, #7720]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3364
	str	x9, [x8, #7520]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3360
	str	x9, [x8, #7512]
	ldr	w9, [sp, #7724]
	strh	w9, [sp, #7700]
	ldr	w9, [sp, #7724]
	lsr	w9, w9, #16
	strh	w9, [sp, #7702]
	ldr	w9, [sp, #7720]
	strh	w9, [sp, #7696]
	ldr	w9, [sp, #7720]
	lsr	w9, w9, #16
	strh	w9, [sp, #7698]
	ldrh	w9, [sp, #7700]
	ldrh	w10, [sp, #7696]
	mul	w9, w9, w10
	str	w9, [sp, #7680]
	ldrh	w9, [sp, #7700]
	ldrh	w10, [sp, #7698]
	mul	w9, w9, w10
	str	w9, [sp, #7688]
	ldrh	w9, [sp, #7702]
	ldrh	w10, [sp, #7696]
	mul	w9, w9, w10
	str	w9, [sp, #7684]
	ldrh	w9, [sp, #7702]
	ldrh	w10, [sp, #7698]
	mul	w9, w9, w10
	str	w9, [sp, #7692]
	ldr	w9, [sp, #7684]
	ldr	w10, [sp, #7688]
	add	w9, w10, w9
	str	w9, [sp, #7688]
	ldr	w9, [sp, #7688]
	ldr	w10, [sp, #7684]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #7688]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #7692]
	add	w9, w10, w9
	str	w9, [sp, #7692]
	ldr	w9, [sp, #7688]
	lsl	w9, w9, #16
	str	w9, [sp, #7688]
	ldr	w9, [sp, #7688]
	ldr	w10, [sp, #7680]
	add	w9, w10, w9
	str	w9, [sp, #7680]
	ldr	w9, [sp, #7680]
	ldr	w10, [sp, #7688]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #7692]
	add	w9, w10, w9
	str	w9, [sp, #7692]
	ldr	w9, [sp, #7680]
	ldr	x10, [x8, #7512]
	str	w9, [x10]
	ldr	w9, [sp, #7692]
	ldr	x10, [x8, #7520]
	str	w9, [x10]
	ldr	w9, [sp, #7480]
	ldr	w10, [sp, #7460]
	ldr	w11, [sp, #7456]
	str	w9, [sp, #7676]
	str	wzr, [sp, #7672]
	str	w10, [sp, #7668]
	str	w11, [sp, #7664]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3372
	str	x9, [x8, #7464]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3368
	str	x9, [x8, #7456]
	ldr	w9, [sp, #7672]
	ldr	w10, [sp, #7664]
	sub	w9, w9, w10
	ldr	x10, [x8, #7456]
	str	w9, [x10]
	ldr	w9, [sp, #7676]
	ldr	w10, [sp, #7668]
	sub	w9, w9, w10
	ldr	w10, [sp, #7672]
	ldr	w11, [sp, #7664]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	sub	w9, w9, w10
	ldr	x10, [x8, #7464]
	str	w9, [x10]
LBB1_1995:                              ; =>This Inner Loop Header: Depth=1
	ldr	w9, [sp, #7468]
	tbz	w9, #31, LBB1_1997
; %bb.1996:                             ;   in Loop: Header=BB1_1995 Depth=1
	ldr	w9, [sp, #7472]
	sub	w9, w9, #1
	str	w9, [sp, #7472]
	ldr	w9, [sp, #7468]
	ldr	w10, [sp, #7464]
	ldr	w11, [sp, #7476]
	str	w9, [sp, #7644]
	str	w10, [sp, #7640]
	str	wzr, [sp, #7636]
	str	w11, [sp, #7632]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3372
	str	x9, [x8, #7432]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3368
	str	x9, [x8, #7424]
	ldr	w9, [sp, #7640]
	ldr	w10, [sp, #7632]
	add	w9, w9, w10
	str	w9, [sp, #7612]
	ldr	w9, [sp, #7612]
	ldr	x10, [x8, #7424]
	str	w9, [x10]
	ldr	w9, [sp, #7644]
	ldr	w10, [sp, #7636]
	add	w9, w9, w10
	ldr	w10, [sp, #7612]
	ldr	w11, [sp, #7640]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	add	w9, w9, w10
	ldr	x10, [x8, #7432]
	str	w9, [x10]
	b	LBB1_1995
LBB1_1997:
	ldr	w9, [sp, #7464]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	ldr	w10, [sp, #7472]
	orr	w9, w10, w9
	str	w9, [sp, #7472]
LBB1_1998:
	ldr	w9, [sp, #7496]
	ldr	w10, [sp, #7484]
	ldr	w11, [sp, #7472]
	str	w9, [sp, #7548]
	str	w10, [sp, #7544]
	str	w11, [sp, #7540]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #7536]
	ldr	w9, [sp, #7536]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #7532]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #7528]
	ldr	w9, [sp, #7532]
	cbnz	w9, LBB1_2010
; %bb.1999:
	ldr	w9, [sp, #7536]
	cmp	w9, #1
	b.ne	LBB1_2001
; %bb.2000:
	str	wzr, [sp, #7528]
	b	LBB1_2009
LBB1_2001:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #7528]
	ldr	w9, [sp, #7548]
	cbz	w9, LBB1_2005
; %bb.2002:
	ldr	w9, [sp, #7536]
	cmp	w9, #3
	b.ne	LBB1_2004
; %bb.2003:
	str	wzr, [sp, #7528]
LBB1_2004:
	b	LBB1_2008
LBB1_2005:
	ldr	w9, [sp, #7536]
	cmp	w9, #2
	b.ne	LBB1_2007
; %bb.2006:
	str	wzr, [sp, #7528]
LBB1_2007:
	b	LBB1_2008
LBB1_2008:
	b	LBB1_2009
LBB1_2009:
	b	LBB1_2010
LBB1_2010:
	ldr	w9, [sp, #7540]
	and	w9, w9, #0x7f
	str	w9, [sp, #7524]
	ldr	w9, [sp, #7544]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_2030
; %bb.2011:
	ldr	w9, [sp, #7544]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_2014
; %bb.2012:
	ldr	w9, [sp, #7544]
	cmp	w9, #253
	b.ne	LBB1_2015
; %bb.2013:
	ldr	w9, [sp, #7540]
	ldr	w10, [sp, #7528]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_2015
LBB1_2014:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #7608]
	ldr	w9, [sp, #7608]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #7548]
	str	w9, [sp, #7604]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #7600]
	str	wzr, [sp, #7596]
	ldr	w9, [sp, #7604]
	ldr	w10, [sp, #7600]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #7596]
	add	w9, w9, w10
	ldr	w10, [sp, #7528]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #7552]
	b	LBB1_2035
LBB1_2015:
	ldr	w9, [sp, #7544]
	tbz	w9, #31, LBB1_2029
; %bb.2016:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_2019
; %bb.2017:
	ldr	w10, [sp, #7544]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_2019
; %bb.2018:
	ldr	w9, [sp, #7540]
	ldr	w10, [sp, #7528]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_2019:
	and	w9, w9, #0x1
	str	w9, [sp, #7520]
	ldr	w9, [sp, #7540]
	ldr	w10, [sp, #7544]
	neg	w10, w10
	str	w9, [sp, #7592]
	str	w10, [sp, #7588]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3444
	str	x9, [x8, #7384]
	ldr	w9, [sp, #7588]
	cbnz	w9, LBB1_2021
; %bb.2020:
	ldr	w9, [sp, #7592]
	str	w9, [sp, #7572]
	b	LBB1_2025
LBB1_2021:
	ldr	w9, [sp, #7588]
	cmp	w9, #32
	b.ge	LBB1_2023
; %bb.2022:
	ldr	w9, [sp, #7592]
	ldr	w10, [sp, #7588]
	lsr	w9, w9, w10
	ldr	w10, [sp, #7592]
	ldr	w11, [sp, #7588]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #7572]
	b	LBB1_2024
LBB1_2023:
	ldr	w9, [sp, #7592]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #7572]
LBB1_2024:
	b	LBB1_2025
LBB1_2025:                              ; %shift32RightJamming.exit219
	ldr	w9, [sp, #7572]
	ldr	x10, [x8, #7384]
	str	w9, [x10]
	str	wzr, [sp, #7544]
	ldr	w9, [sp, #7540]
	and	w9, w9, #0x7f
	str	w9, [sp, #7524]
	ldr	w9, [sp, #7520]
	cbz	w9, LBB1_2028
; %bb.2026:
	ldr	w9, [sp, #7524]
	cbz	w9, LBB1_2028
; %bb.2027:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #7568]
	ldr	w9, [sp, #7568]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2028:
	b	LBB1_2029
LBB1_2029:
	b	LBB1_2030
LBB1_2030:
	ldr	w9, [sp, #7524]
	cbz	w9, LBB1_2032
; %bb.2031:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2032:
	ldr	w9, [sp, #7540]
	ldr	w10, [sp, #7528]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #7540]
	ldr	w9, [sp, #7524]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #7532]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #7540]
	and	w9, w10, w9
	str	w9, [sp, #7540]
	ldr	w9, [sp, #7540]
	cbnz	w9, LBB1_2034
; %bb.2033:
	str	wzr, [sp, #7544]
LBB1_2034:
	ldr	w9, [sp, #7548]
	ldr	w10, [sp, #7544]
	ldr	w11, [sp, #7540]
	str	w9, [sp, #7564]
	str	w10, [sp, #7560]
	str	w11, [sp, #7556]
	ldr	w9, [sp, #7564]
	ldr	w10, [sp, #7560]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #7556]
	add	w9, w9, w10
	str	w9, [sp, #7552]
LBB1_2035:                              ; %roundAndPackFloat32.exit218
	ldr	w9, [sp, #7552]
	str	w9, [sp, #7516]
LBB1_2036:                              ; %float32_div.exit217
	ldr	w9, [sp, #7516]
	fmov	s1, w9
	fmov	w9, s1
	mov	w10, #1065353216                ; =0x3f800000
	str	w10, [sp, #6684]
	str	w9, [sp, #6680]
	ldr	w9, [sp, #6684]
	str	w9, [sp, #7452]
	ldr	w9, [sp, #7452]
	lsr	w9, w9, #31
	str	w9, [sp, #6676]
	ldr	w9, [sp, #6680]
	str	w9, [sp, #7448]
	ldr	w9, [sp, #7448]
	lsr	w9, w9, #31
	str	w9, [sp, #6672]
	ldr	w9, [sp, #6676]
	ldr	w10, [sp, #6672]
	cmp	w9, w10
	b.ne	LBB1_2201
; %bb.2037:
	ldr	w9, [sp, #6684]
	ldr	w10, [sp, #6680]
	ldr	w11, [sp, #6676]
	str	w9, [sp, #7088]
	str	w10, [sp, #7084]
	str	w11, [sp, #7080]
	ldr	w9, [sp, #7088]
	str	w9, [sp, #7444]
	ldr	w9, [sp, #7444]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #7064]
	ldr	w9, [sp, #7088]
	str	w9, [sp, #7440]
	ldr	w9, [sp, #7440]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #7076]
	ldr	w9, [sp, #7084]
	str	w9, [sp, #7436]
	ldr	w9, [sp, #7436]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #7060]
	ldr	w9, [sp, #7084]
	str	w9, [sp, #7432]
	ldr	w9, [sp, #7432]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #7072]
	ldr	w9, [sp, #7076]
	ldr	w10, [sp, #7072]
	sub	w9, w9, w10
	str	w9, [sp, #7052]
	ldr	w9, [sp, #7064]
	lsl	w9, w9, #7
	str	w9, [sp, #7064]
	ldr	w9, [sp, #7060]
	lsl	w9, w9, #7
	str	w9, [sp, #7060]
	ldr	w9, [sp, #7052]
	cmp	wzr, w9
	b.ge	LBB1_2039
; %bb.2038:
	ldr	w9, [sp, #7076]
	cmp	w9, #255
	b.eq	LBB1_2118
	b	LBB1_2147
LBB1_2039:
	ldr	w9, [sp, #7052]
	tbz	w9, #31, LBB1_2041
; %bb.2040:
	ldr	w9, [sp, #7072]
	cmp	w9, #255
	b.eq	LBB1_2078
	b	LBB1_2107
LBB1_2041:
	ldr	w9, [sp, #7076]
	cmp	w9, #255
	b.ne	LBB1_2071
; %bb.2042:
	ldr	w9, [sp, #7064]
	ldr	w10, [sp, #7060]
	orr	w9, w9, w10
	cbz	w9, LBB1_2070
; %bb.2043:
	ldr	w9, [sp, #7088]
	ldr	w10, [sp, #7084]
	str	w9, [sp, #7404]
	str	w10, [sp, #7400]
	ldr	w9, [sp, #7404]
	str	w9, [sp, #7428]
	ldr	w9, [sp, #7428]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #7396]
	ldr	w9, [sp, #7404]
	str	w9, [sp, #7424]
	ldr	w9, [sp, #7424]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2045
; %bb.2044:
	ldr	w9, [sp, #7424]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2045:                              ; %float32_is_signaling_nan.exit216
	and	w9, w9, #0x1
	str	w9, [sp, #7392]
	ldr	w9, [sp, #7400]
	str	w9, [sp, #7420]
	ldr	w9, [sp, #7420]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #7388]
	ldr	w9, [sp, #7400]
	str	w9, [sp, #7416]
	ldr	w9, [sp, #7416]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2047
; %bb.2046:
	ldr	w9, [sp, #7416]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2047:                              ; %float32_is_signaling_nan.exit215
	and	w9, w9, #0x1
	str	w9, [sp, #7384]
	ldr	w9, [sp, #7404]
	orr	w9, w9, #0x400000
	str	w9, [sp, #7404]
	ldr	w9, [sp, #7400]
	orr	w9, w9, #0x400000
	str	w9, [sp, #7400]
	ldr	w9, [sp, #7392]
	ldr	w10, [sp, #7384]
	orr	w9, w9, w10
	cbz	w9, LBB1_2049
; %bb.2048:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #7412]
	ldr	w9, [sp, #7412]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2049:
	ldr	w9, [sp, #7392]
	cbz	w9, LBB1_2056
; %bb.2050:
	ldr	w9, [sp, #7384]
	cbz	w9, LBB1_2052
; %bb.2051:
	b	LBB1_2060
LBB1_2052:
	ldr	w9, [sp, #7388]
	cbz	w9, LBB1_2054
; %bb.2053:
	ldr	w9, [sp, #7400]
	b	LBB1_2055
LBB1_2054:
	ldr	w9, [sp, #7404]
LBB1_2055:
	str	w9, [sp, #7408]
	b	LBB1_2069
LBB1_2056:
	ldr	w9, [sp, #7396]
	cbz	w9, LBB1_2068
; %bb.2057:
	ldr	w9, [sp, #7384]
	ldr	w10, [sp, #7388]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2059
; %bb.2058:
	ldr	w9, [sp, #7404]
	str	w9, [sp, #7408]
	b	LBB1_2069
LBB1_2059:
	b	LBB1_2060
LBB1_2060:
	ldr	w9, [sp, #7404]
	lsl	w9, w9, #1
	ldr	w10, [sp, #7400]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2062
; %bb.2061:
	ldr	w9, [sp, #7400]
	str	w9, [sp, #7408]
	b	LBB1_2069
LBB1_2062:
	ldr	w9, [sp, #7400]
	lsl	w9, w9, #1
	ldr	w10, [sp, #7404]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2064
; %bb.2063:
	ldr	w9, [sp, #7404]
	str	w9, [sp, #7408]
	b	LBB1_2069
LBB1_2064:
	ldr	w9, [sp, #7404]
	ldr	w10, [sp, #7400]
	cmp	w9, w10
	b.hs	LBB1_2066
; %bb.2065:
	ldr	w9, [sp, #7404]
	b	LBB1_2067
LBB1_2066:
	ldr	w9, [sp, #7400]
LBB1_2067:
	str	w9, [sp, #7408]
	b	LBB1_2069
LBB1_2068:
	ldr	w9, [sp, #7400]
	str	w9, [sp, #7408]
LBB1_2069:                              ; %propagateFloat32NaN.exit214
	ldr	w9, [sp, #7408]
	str	w9, [sp, #7092]
	b	LBB1_2200
LBB1_2070:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #7380]
	ldr	w9, [sp, #7380]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #7092]
	b	LBB1_2200
LBB1_2071:
	ldr	w9, [sp, #7076]
	cbnz	w9, LBB1_2073
; %bb.2072:
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #7076]
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #7072]
LBB1_2073:
	ldr	w9, [sp, #7060]
	ldr	w10, [sp, #7064]
	cmp	w9, w10
	b.hs	LBB1_2075
; %bb.2074:
	b	LBB1_2157
LBB1_2075:
	ldr	w9, [sp, #7064]
	ldr	w10, [sp, #7060]
	cmp	w9, w10
	b.hs	LBB1_2077
; %bb.2076:
	b	LBB1_2117
LBB1_2077:
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	cmp	w9, #2
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #7376]
	str	wzr, [sp, #7372]
	str	wzr, [sp, #7368]
	ldr	w9, [sp, #7376]
	ldr	w10, [sp, #7372]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #7368]
	add	w9, w9, w10
	str	w9, [sp, #7092]
	b	LBB1_2200
LBB1_2078:
	ldr	w9, [sp, #7060]
	cbz	w9, LBB1_2106
; %bb.2079:
	ldr	w9, [sp, #7088]
	ldr	w10, [sp, #7084]
	str	w9, [sp, #7340]
	str	w10, [sp, #7336]
	ldr	w9, [sp, #7340]
	str	w9, [sp, #7364]
	ldr	w9, [sp, #7364]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #7332]
	ldr	w9, [sp, #7340]
	str	w9, [sp, #7360]
	ldr	w9, [sp, #7360]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2081
; %bb.2080:
	ldr	w9, [sp, #7360]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2081:                              ; %float32_is_signaling_nan.exit213
	and	w9, w9, #0x1
	str	w9, [sp, #7328]
	ldr	w9, [sp, #7336]
	str	w9, [sp, #7356]
	ldr	w9, [sp, #7356]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #7324]
	ldr	w9, [sp, #7336]
	str	w9, [sp, #7352]
	ldr	w9, [sp, #7352]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2083
; %bb.2082:
	ldr	w9, [sp, #7352]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2083:                              ; %float32_is_signaling_nan.exit212
	and	w9, w9, #0x1
	str	w9, [sp, #7320]
	ldr	w9, [sp, #7340]
	orr	w9, w9, #0x400000
	str	w9, [sp, #7340]
	ldr	w9, [sp, #7336]
	orr	w9, w9, #0x400000
	str	w9, [sp, #7336]
	ldr	w9, [sp, #7328]
	ldr	w10, [sp, #7320]
	orr	w9, w9, w10
	cbz	w9, LBB1_2085
; %bb.2084:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #7348]
	ldr	w9, [sp, #7348]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2085:
	ldr	w9, [sp, #7328]
	cbz	w9, LBB1_2092
; %bb.2086:
	ldr	w9, [sp, #7320]
	cbz	w9, LBB1_2088
; %bb.2087:
	b	LBB1_2096
LBB1_2088:
	ldr	w9, [sp, #7324]
	cbz	w9, LBB1_2090
; %bb.2089:
	ldr	w9, [sp, #7336]
	b	LBB1_2091
LBB1_2090:
	ldr	w9, [sp, #7340]
LBB1_2091:
	str	w9, [sp, #7344]
	b	LBB1_2105
LBB1_2092:
	ldr	w9, [sp, #7332]
	cbz	w9, LBB1_2104
; %bb.2093:
	ldr	w9, [sp, #7320]
	ldr	w10, [sp, #7324]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2095
; %bb.2094:
	ldr	w9, [sp, #7340]
	str	w9, [sp, #7344]
	b	LBB1_2105
LBB1_2095:
	b	LBB1_2096
LBB1_2096:
	ldr	w9, [sp, #7340]
	lsl	w9, w9, #1
	ldr	w10, [sp, #7336]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2098
; %bb.2097:
	ldr	w9, [sp, #7336]
	str	w9, [sp, #7344]
	b	LBB1_2105
LBB1_2098:
	ldr	w9, [sp, #7336]
	lsl	w9, w9, #1
	ldr	w10, [sp, #7340]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2100
; %bb.2099:
	ldr	w9, [sp, #7340]
	str	w9, [sp, #7344]
	b	LBB1_2105
LBB1_2100:
	ldr	w9, [sp, #7340]
	ldr	w10, [sp, #7336]
	cmp	w9, w10
	b.hs	LBB1_2102
; %bb.2101:
	ldr	w9, [sp, #7340]
	b	LBB1_2103
LBB1_2102:
	ldr	w9, [sp, #7336]
LBB1_2103:
	str	w9, [sp, #7344]
	b	LBB1_2105
LBB1_2104:
	ldr	w9, [sp, #7336]
	str	w9, [sp, #7344]
LBB1_2105:                              ; %propagateFloat32NaN.exit211
	ldr	w9, [sp, #7344]
	str	w9, [sp, #7092]
	b	LBB1_2200
LBB1_2106:
	ldr	w9, [sp, #7080]
	eor	w9, w9, #0x1
	str	w9, [sp, #7316]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #7312]
	str	wzr, [sp, #7308]
	ldr	w9, [sp, #7316]
	ldr	w10, [sp, #7312]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #7308]
	add	w9, w9, w10
	str	w9, [sp, #7092]
	b	LBB1_2200
LBB1_2107:
	ldr	w9, [sp, #7076]
	cbnz	w9, LBB1_2109
; %bb.2108:
	ldr	w9, [sp, #7052]
	add	w9, w9, #1
	str	w9, [sp, #7052]
	b	LBB1_2110
LBB1_2109:
	ldr	w9, [sp, #7064]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #7064]
LBB1_2110:
	ldr	w9, [sp, #7064]
	ldr	w10, [sp, #7052]
	neg	w10, w10
	str	w9, [sp, #7304]
	str	w10, [sp, #7300]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2968
	str	x9, [x8, #7096]
	ldr	w9, [sp, #7300]
	cbnz	w9, LBB1_2112
; %bb.2111:
	ldr	w9, [sp, #7304]
	str	w9, [sp, #7284]
	b	LBB1_2116
LBB1_2112:
	ldr	w9, [sp, #7300]
	cmp	w9, #32
	b.ge	LBB1_2114
; %bb.2113:
	ldr	w9, [sp, #7304]
	ldr	w10, [sp, #7300]
	lsr	w9, w9, w10
	ldr	w10, [sp, #7304]
	ldr	w11, [sp, #7300]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #7284]
	b	LBB1_2115
LBB1_2114:
	ldr	w9, [sp, #7304]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #7284]
LBB1_2115:
	b	LBB1_2116
LBB1_2116:                              ; %shift32RightJamming.exit210
	ldr	w9, [sp, #7284]
	ldr	x10, [x8, #7096]
	str	w9, [x10]
	ldr	w9, [sp, #7060]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #7060]
LBB1_2117:
	ldr	w9, [sp, #7060]
	ldr	w10, [sp, #7064]
	sub	w9, w9, w10
	str	w9, [sp, #7056]
	ldr	w9, [sp, #7072]
	str	w9, [sp, #7068]
	ldr	w9, [sp, #7080]
	eor	w9, w9, #0x1
	str	w9, [sp, #7080]
	b	LBB1_2158
LBB1_2118:
	ldr	w9, [sp, #7064]
	cbz	w9, LBB1_2146
; %bb.2119:
	ldr	w9, [sp, #7088]
	ldr	w10, [sp, #7084]
	str	w9, [sp, #7256]
	str	w10, [sp, #7252]
	ldr	w9, [sp, #7256]
	str	w9, [sp, #7280]
	ldr	w9, [sp, #7280]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #7248]
	ldr	w9, [sp, #7256]
	str	w9, [sp, #7276]
	ldr	w9, [sp, #7276]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2121
; %bb.2120:
	ldr	w9, [sp, #7276]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2121:                              ; %float32_is_signaling_nan.exit209
	and	w9, w9, #0x1
	str	w9, [sp, #7244]
	ldr	w9, [sp, #7252]
	str	w9, [sp, #7272]
	ldr	w9, [sp, #7272]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #7240]
	ldr	w9, [sp, #7252]
	str	w9, [sp, #7268]
	ldr	w9, [sp, #7268]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2123
; %bb.2122:
	ldr	w9, [sp, #7268]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2123:                              ; %float32_is_signaling_nan.exit208
	and	w9, w9, #0x1
	str	w9, [sp, #7236]
	ldr	w9, [sp, #7256]
	orr	w9, w9, #0x400000
	str	w9, [sp, #7256]
	ldr	w9, [sp, #7252]
	orr	w9, w9, #0x400000
	str	w9, [sp, #7252]
	ldr	w9, [sp, #7244]
	ldr	w10, [sp, #7236]
	orr	w9, w9, w10
	cbz	w9, LBB1_2125
; %bb.2124:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #7264]
	ldr	w9, [sp, #7264]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2125:
	ldr	w9, [sp, #7244]
	cbz	w9, LBB1_2132
; %bb.2126:
	ldr	w9, [sp, #7236]
	cbz	w9, LBB1_2128
; %bb.2127:
	b	LBB1_2136
LBB1_2128:
	ldr	w9, [sp, #7240]
	cbz	w9, LBB1_2130
; %bb.2129:
	ldr	w9, [sp, #7252]
	b	LBB1_2131
LBB1_2130:
	ldr	w9, [sp, #7256]
LBB1_2131:
	str	w9, [sp, #7260]
	b	LBB1_2145
LBB1_2132:
	ldr	w9, [sp, #7248]
	cbz	w9, LBB1_2144
; %bb.2133:
	ldr	w9, [sp, #7236]
	ldr	w10, [sp, #7240]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2135
; %bb.2134:
	ldr	w9, [sp, #7256]
	str	w9, [sp, #7260]
	b	LBB1_2145
LBB1_2135:
	b	LBB1_2136
LBB1_2136:
	ldr	w9, [sp, #7256]
	lsl	w9, w9, #1
	ldr	w10, [sp, #7252]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2138
; %bb.2137:
	ldr	w9, [sp, #7252]
	str	w9, [sp, #7260]
	b	LBB1_2145
LBB1_2138:
	ldr	w9, [sp, #7252]
	lsl	w9, w9, #1
	ldr	w10, [sp, #7256]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2140
; %bb.2139:
	ldr	w9, [sp, #7256]
	str	w9, [sp, #7260]
	b	LBB1_2145
LBB1_2140:
	ldr	w9, [sp, #7256]
	ldr	w10, [sp, #7252]
	cmp	w9, w10
	b.hs	LBB1_2142
; %bb.2141:
	ldr	w9, [sp, #7256]
	b	LBB1_2143
LBB1_2142:
	ldr	w9, [sp, #7252]
LBB1_2143:
	str	w9, [sp, #7260]
	b	LBB1_2145
LBB1_2144:
	ldr	w9, [sp, #7252]
	str	w9, [sp, #7260]
LBB1_2145:                              ; %propagateFloat32NaN.exit207
	ldr	w9, [sp, #7260]
	str	w9, [sp, #7092]
	b	LBB1_2200
LBB1_2146:
	ldr	w9, [sp, #7088]
	str	w9, [sp, #7092]
	b	LBB1_2200
LBB1_2147:
	ldr	w9, [sp, #7072]
	cbnz	w9, LBB1_2149
; %bb.2148:
	ldr	w9, [sp, #7052]
	sub	w9, w9, #1
	str	w9, [sp, #7052]
	b	LBB1_2150
LBB1_2149:
	ldr	w9, [sp, #7060]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #7060]
LBB1_2150:
	ldr	w9, [sp, #7060]
	ldr	w10, [sp, #7052]
	str	w9, [sp, #7232]
	str	w10, [sp, #7228]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2964
	str	x9, [x8, #7024]
	ldr	w9, [sp, #7228]
	cbnz	w9, LBB1_2152
; %bb.2151:
	ldr	w9, [sp, #7232]
	str	w9, [sp, #7212]
	b	LBB1_2156
LBB1_2152:
	ldr	w9, [sp, #7228]
	cmp	w9, #32
	b.ge	LBB1_2154
; %bb.2153:
	ldr	w9, [sp, #7232]
	ldr	w10, [sp, #7228]
	lsr	w9, w9, w10
	ldr	w10, [sp, #7232]
	ldr	w11, [sp, #7228]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #7212]
	b	LBB1_2155
LBB1_2154:
	ldr	w9, [sp, #7232]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #7212]
LBB1_2155:
	b	LBB1_2156
LBB1_2156:                              ; %shift32RightJamming.exit206
	ldr	w9, [sp, #7212]
	ldr	x10, [x8, #7024]
	str	w9, [x10]
	ldr	w9, [sp, #7064]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #7064]
LBB1_2157:
	ldr	w9, [sp, #7064]
	ldr	w10, [sp, #7060]
	sub	w9, w9, w10
	str	w9, [sp, #7056]
	ldr	w9, [sp, #7076]
	str	w9, [sp, #7068]
LBB1_2158:
	ldr	w9, [sp, #7068]
	sub	w9, w9, #1
	str	w9, [sp, #7068]
	ldr	w9, [sp, #7080]
	ldr	w10, [sp, #7068]
	ldr	w11, [sp, #7056]
	str	w9, [sp, #7108]
	str	w10, [sp, #7104]
	str	w11, [sp, #7100]
	ldr	w9, [sp, #7100]
	str	w9, [sp, #7208]
	str	wzr, [sp, #7204]
	ldr	w9, [sp, #7208]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_2160
; %bb.2159:
	ldr	w9, [sp, #7204]
	add	w9, w9, #16
	str	w9, [sp, #7204]
	ldr	w9, [sp, #7208]
	lsl	w9, w9, #16
	str	w9, [sp, #7208]
LBB1_2160:
	ldr	w9, [sp, #7208]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_2162
; %bb.2161:
	ldr	w9, [sp, #7204]
	add	w9, w9, #8
	str	w9, [sp, #7204]
	ldr	w9, [sp, #7208]
	lsl	w9, w9, #8
	str	w9, [sp, #7208]
LBB1_2162:                              ; %countLeadingZeros32.exit205
	ldr	w9, [sp, #7208]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #7204]
	add	w9, w10, w9
	str	w9, [sp, #7204]
	ldr	w9, [sp, #7204]
	sub	w9, w9, #1
	str	w9, [sp, #7096]
	ldr	w9, [sp, #7108]
	ldr	w10, [sp, #7104]
	ldr	w11, [sp, #7096]
	sub	w10, w10, w11
	ldr	w11, [sp, #7100]
	ldr	w12, [sp, #7096]
	lsl	w11, w11, w12
	str	w9, [sp, #7140]
	str	w10, [sp, #7136]
	str	w11, [sp, #7132]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #7128]
	ldr	w9, [sp, #7128]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #7124]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #7120]
	ldr	w9, [sp, #7124]
	cbnz	w9, LBB1_2174
; %bb.2163:
	ldr	w9, [sp, #7128]
	cmp	w9, #1
	b.ne	LBB1_2165
; %bb.2164:
	str	wzr, [sp, #7120]
	b	LBB1_2173
LBB1_2165:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #7120]
	ldr	w9, [sp, #7140]
	cbz	w9, LBB1_2169
; %bb.2166:
	ldr	w9, [sp, #7128]
	cmp	w9, #3
	b.ne	LBB1_2168
; %bb.2167:
	str	wzr, [sp, #7120]
LBB1_2168:
	b	LBB1_2172
LBB1_2169:
	ldr	w9, [sp, #7128]
	cmp	w9, #2
	b.ne	LBB1_2171
; %bb.2170:
	str	wzr, [sp, #7120]
LBB1_2171:
	b	LBB1_2172
LBB1_2172:
	b	LBB1_2173
LBB1_2173:
	b	LBB1_2174
LBB1_2174:
	ldr	w9, [sp, #7132]
	and	w9, w9, #0x7f
	str	w9, [sp, #7116]
	ldr	w9, [sp, #7136]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_2194
; %bb.2175:
	ldr	w9, [sp, #7136]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_2178
; %bb.2176:
	ldr	w9, [sp, #7136]
	cmp	w9, #253
	b.ne	LBB1_2179
; %bb.2177:
	ldr	w9, [sp, #7132]
	ldr	w10, [sp, #7120]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_2179
LBB1_2178:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #7200]
	ldr	w9, [sp, #7200]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #7140]
	str	w9, [sp, #7196]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #7192]
	str	wzr, [sp, #7188]
	ldr	w9, [sp, #7196]
	ldr	w10, [sp, #7192]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #7188]
	add	w9, w9, w10
	ldr	w10, [sp, #7120]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #7144]
	b	LBB1_2199
LBB1_2179:
	ldr	w9, [sp, #7136]
	tbz	w9, #31, LBB1_2193
; %bb.2180:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_2183
; %bb.2181:
	ldr	w10, [sp, #7136]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_2183
; %bb.2182:
	ldr	w9, [sp, #7132]
	ldr	w10, [sp, #7120]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_2183:
	and	w9, w9, #0x1
	str	w9, [sp, #7112]
	ldr	w9, [sp, #7132]
	ldr	w10, [sp, #7136]
	neg	w10, w10
	str	w9, [sp, #7184]
	str	w10, [sp, #7180]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #3036
	str	x9, [x8, #6976]
	ldr	w9, [sp, #7180]
	cbnz	w9, LBB1_2185
; %bb.2184:
	ldr	w9, [sp, #7184]
	str	w9, [sp, #7164]
	b	LBB1_2189
LBB1_2185:
	ldr	w9, [sp, #7180]
	cmp	w9, #32
	b.ge	LBB1_2187
; %bb.2186:
	ldr	w9, [sp, #7184]
	ldr	w10, [sp, #7180]
	lsr	w9, w9, w10
	ldr	w10, [sp, #7184]
	ldr	w11, [sp, #7180]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #7164]
	b	LBB1_2188
LBB1_2187:
	ldr	w9, [sp, #7184]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #7164]
LBB1_2188:
	b	LBB1_2189
LBB1_2189:                              ; %shift32RightJamming.exit204
	ldr	w9, [sp, #7164]
	ldr	x10, [x8, #6976]
	str	w9, [x10]
	str	wzr, [sp, #7136]
	ldr	w9, [sp, #7132]
	and	w9, w9, #0x7f
	str	w9, [sp, #7116]
	ldr	w9, [sp, #7112]
	cbz	w9, LBB1_2192
; %bb.2190:
	ldr	w9, [sp, #7116]
	cbz	w9, LBB1_2192
; %bb.2191:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #7160]
	ldr	w9, [sp, #7160]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2192:
	b	LBB1_2193
LBB1_2193:
	b	LBB1_2194
LBB1_2194:
	ldr	w9, [sp, #7116]
	cbz	w9, LBB1_2196
; %bb.2195:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2196:
	ldr	w9, [sp, #7132]
	ldr	w10, [sp, #7120]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #7132]
	ldr	w9, [sp, #7116]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #7124]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #7132]
	and	w9, w10, w9
	str	w9, [sp, #7132]
	ldr	w9, [sp, #7132]
	cbnz	w9, LBB1_2198
; %bb.2197:
	str	wzr, [sp, #7136]
LBB1_2198:
	ldr	w9, [sp, #7140]
	ldr	w10, [sp, #7136]
	ldr	w11, [sp, #7132]
	str	w9, [sp, #7156]
	str	w10, [sp, #7152]
	str	w11, [sp, #7148]
	ldr	w9, [sp, #7156]
	ldr	w10, [sp, #7152]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #7148]
	add	w9, w9, w10
	str	w9, [sp, #7144]
LBB1_2199:                              ; %roundAndPackFloat32.exit203
	ldr	w9, [sp, #7144]
	str	w9, [sp, #7092]
LBB1_2200:                              ; %subFloat32Sigs.exit202
	ldr	w9, [sp, #7092]
	str	w9, [sp, #6688]
	b	LBB1_2358
LBB1_2201:
	ldr	w9, [sp, #6684]
	ldr	w10, [sp, #6680]
	ldr	w11, [sp, #6676]
	str	w9, [sp, #6728]
	str	w10, [sp, #6724]
	str	w11, [sp, #6720]
	ldr	w9, [sp, #6728]
	str	w9, [sp, #7048]
	ldr	w9, [sp, #7048]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #6704]
	ldr	w9, [sp, #6728]
	str	w9, [sp, #7044]
	ldr	w9, [sp, #7044]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #6716]
	ldr	w9, [sp, #6724]
	str	w9, [sp, #7040]
	ldr	w9, [sp, #7040]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #6700]
	ldr	w9, [sp, #6724]
	str	w9, [sp, #7036]
	ldr	w9, [sp, #7036]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #6712]
	ldr	w9, [sp, #6716]
	ldr	w10, [sp, #6712]
	sub	w9, w9, w10
	str	w9, [sp, #6692]
	ldr	w9, [sp, #6704]
	lsl	w9, w9, #6
	str	w9, [sp, #6704]
	ldr	w9, [sp, #6700]
	lsl	w9, w9, #6
	str	w9, [sp, #6700]
	ldr	w9, [sp, #6692]
	cmp	wzr, w9
	b.ge	LBB1_2242
; %bb.2202:
	ldr	w9, [sp, #6716]
	cmp	w9, #255
	b.ne	LBB1_2232
; %bb.2203:
	ldr	w9, [sp, #6704]
	cbz	w9, LBB1_2231
; %bb.2204:
	ldr	w9, [sp, #6728]
	ldr	w10, [sp, #6724]
	str	w9, [sp, #7008]
	str	w10, [sp, #7004]
	ldr	w9, [sp, #7008]
	str	w9, [sp, #7032]
	ldr	w9, [sp, #7032]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #7000]
	ldr	w9, [sp, #7008]
	str	w9, [sp, #7028]
	ldr	w9, [sp, #7028]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2206
; %bb.2205:
	ldr	w9, [sp, #7028]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2206:                              ; %float32_is_signaling_nan.exit201
	and	w9, w9, #0x1
	str	w9, [sp, #6996]
	ldr	w9, [sp, #7004]
	str	w9, [sp, #7024]
	ldr	w9, [sp, #7024]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6992]
	ldr	w9, [sp, #7004]
	str	w9, [sp, #7020]
	ldr	w9, [sp, #7020]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2208
; %bb.2207:
	ldr	w9, [sp, #7020]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2208:                              ; %float32_is_signaling_nan.exit200
	and	w9, w9, #0x1
	str	w9, [sp, #6988]
	ldr	w9, [sp, #7008]
	orr	w9, w9, #0x400000
	str	w9, [sp, #7008]
	ldr	w9, [sp, #7004]
	orr	w9, w9, #0x400000
	str	w9, [sp, #7004]
	ldr	w9, [sp, #6996]
	ldr	w10, [sp, #6988]
	orr	w9, w9, w10
	cbz	w9, LBB1_2210
; %bb.2209:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #7016]
	ldr	w9, [sp, #7016]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2210:
	ldr	w9, [sp, #6996]
	cbz	w9, LBB1_2217
; %bb.2211:
	ldr	w9, [sp, #6988]
	cbz	w9, LBB1_2213
; %bb.2212:
	b	LBB1_2221
LBB1_2213:
	ldr	w9, [sp, #6992]
	cbz	w9, LBB1_2215
; %bb.2214:
	ldr	w9, [sp, #7004]
	b	LBB1_2216
LBB1_2215:
	ldr	w9, [sp, #7008]
LBB1_2216:
	str	w9, [sp, #7012]
	b	LBB1_2230
LBB1_2217:
	ldr	w9, [sp, #7000]
	cbz	w9, LBB1_2229
; %bb.2218:
	ldr	w9, [sp, #6988]
	ldr	w10, [sp, #6992]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2220
; %bb.2219:
	ldr	w9, [sp, #7008]
	str	w9, [sp, #7012]
	b	LBB1_2230
LBB1_2220:
	b	LBB1_2221
LBB1_2221:
	ldr	w9, [sp, #7008]
	lsl	w9, w9, #1
	ldr	w10, [sp, #7004]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2223
; %bb.2222:
	ldr	w9, [sp, #7004]
	str	w9, [sp, #7012]
	b	LBB1_2230
LBB1_2223:
	ldr	w9, [sp, #7004]
	lsl	w9, w9, #1
	ldr	w10, [sp, #7008]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2225
; %bb.2224:
	ldr	w9, [sp, #7008]
	str	w9, [sp, #7012]
	b	LBB1_2230
LBB1_2225:
	ldr	w9, [sp, #7008]
	ldr	w10, [sp, #7004]
	cmp	w9, w10
	b.hs	LBB1_2227
; %bb.2226:
	ldr	w9, [sp, #7008]
	b	LBB1_2228
LBB1_2227:
	ldr	w9, [sp, #7004]
LBB1_2228:
	str	w9, [sp, #7012]
	b	LBB1_2230
LBB1_2229:
	ldr	w9, [sp, #7004]
	str	w9, [sp, #7012]
LBB1_2230:                              ; %propagateFloat32NaN.exit199
	ldr	w9, [sp, #7012]
	str	w9, [sp, #6732]
	b	LBB1_2357
LBB1_2231:
	ldr	w9, [sp, #6728]
	str	w9, [sp, #6732]
	b	LBB1_2357
LBB1_2232:
	ldr	w9, [sp, #6712]
	cbnz	w9, LBB1_2234
; %bb.2233:
	ldr	w9, [sp, #6692]
	sub	w9, w9, #1
	str	w9, [sp, #6692]
	b	LBB1_2235
LBB1_2234:
	ldr	w9, [sp, #6700]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #6700]
LBB1_2235:
	ldr	w9, [sp, #6700]
	ldr	w10, [sp, #6692]
	str	w9, [sp, #6984]
	str	w10, [sp, #6980]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2604
	str	x9, [x8, #6776]
	ldr	w9, [sp, #6980]
	cbnz	w9, LBB1_2237
; %bb.2236:
	ldr	w9, [sp, #6984]
	str	w9, [sp, #6964]
	b	LBB1_2241
LBB1_2237:
	ldr	w9, [sp, #6980]
	cmp	w9, #32
	b.ge	LBB1_2239
; %bb.2238:
	ldr	w9, [sp, #6984]
	ldr	w10, [sp, #6980]
	lsr	w9, w9, w10
	ldr	w10, [sp, #6984]
	ldr	w11, [sp, #6980]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #6964]
	b	LBB1_2240
LBB1_2239:
	ldr	w9, [sp, #6984]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #6964]
LBB1_2240:
	b	LBB1_2241
LBB1_2241:                              ; %shift32RightJamming.exit198
	ldr	w9, [sp, #6964]
	ldr	x10, [x8, #6776]
	str	w9, [x10]
	ldr	w9, [sp, #6716]
	str	w9, [sp, #6708]
	b	LBB1_2316
LBB1_2242:
	ldr	w9, [sp, #6692]
	tbz	w9, #31, LBB1_2283
; %bb.2243:
	ldr	w9, [sp, #6712]
	cmp	w9, #255
	b.ne	LBB1_2273
; %bb.2244:
	ldr	w9, [sp, #6700]
	cbz	w9, LBB1_2272
; %bb.2245:
	ldr	w9, [sp, #6728]
	ldr	w10, [sp, #6724]
	str	w9, [sp, #6936]
	str	w10, [sp, #6932]
	ldr	w9, [sp, #6936]
	str	w9, [sp, #6960]
	ldr	w9, [sp, #6960]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6928]
	ldr	w9, [sp, #6936]
	str	w9, [sp, #6956]
	ldr	w9, [sp, #6956]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2247
; %bb.2246:
	ldr	w9, [sp, #6956]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2247:                              ; %float32_is_signaling_nan.exit197
	and	w9, w9, #0x1
	str	w9, [sp, #6924]
	ldr	w9, [sp, #6932]
	str	w9, [sp, #6952]
	ldr	w9, [sp, #6952]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6920]
	ldr	w9, [sp, #6932]
	str	w9, [sp, #6948]
	ldr	w9, [sp, #6948]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2249
; %bb.2248:
	ldr	w9, [sp, #6948]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2249:                              ; %float32_is_signaling_nan.exit196
	and	w9, w9, #0x1
	str	w9, [sp, #6916]
	ldr	w9, [sp, #6936]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6936]
	ldr	w9, [sp, #6932]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6932]
	ldr	w9, [sp, #6924]
	ldr	w10, [sp, #6916]
	orr	w9, w9, w10
	cbz	w9, LBB1_2251
; %bb.2250:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #6944]
	ldr	w9, [sp, #6944]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2251:
	ldr	w9, [sp, #6924]
	cbz	w9, LBB1_2258
; %bb.2252:
	ldr	w9, [sp, #6916]
	cbz	w9, LBB1_2254
; %bb.2253:
	b	LBB1_2262
LBB1_2254:
	ldr	w9, [sp, #6920]
	cbz	w9, LBB1_2256
; %bb.2255:
	ldr	w9, [sp, #6932]
	b	LBB1_2257
LBB1_2256:
	ldr	w9, [sp, #6936]
LBB1_2257:
	str	w9, [sp, #6940]
	b	LBB1_2271
LBB1_2258:
	ldr	w9, [sp, #6928]
	cbz	w9, LBB1_2270
; %bb.2259:
	ldr	w9, [sp, #6916]
	ldr	w10, [sp, #6920]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2261
; %bb.2260:
	ldr	w9, [sp, #6936]
	str	w9, [sp, #6940]
	b	LBB1_2271
LBB1_2261:
	b	LBB1_2262
LBB1_2262:
	ldr	w9, [sp, #6936]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6932]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2264
; %bb.2263:
	ldr	w9, [sp, #6932]
	str	w9, [sp, #6940]
	b	LBB1_2271
LBB1_2264:
	ldr	w9, [sp, #6932]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6936]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2266
; %bb.2265:
	ldr	w9, [sp, #6936]
	str	w9, [sp, #6940]
	b	LBB1_2271
LBB1_2266:
	ldr	w9, [sp, #6936]
	ldr	w10, [sp, #6932]
	cmp	w9, w10
	b.hs	LBB1_2268
; %bb.2267:
	ldr	w9, [sp, #6936]
	b	LBB1_2269
LBB1_2268:
	ldr	w9, [sp, #6932]
LBB1_2269:
	str	w9, [sp, #6940]
	b	LBB1_2271
LBB1_2270:
	ldr	w9, [sp, #6932]
	str	w9, [sp, #6940]
LBB1_2271:                              ; %propagateFloat32NaN.exit195
	ldr	w9, [sp, #6940]
	str	w9, [sp, #6732]
	b	LBB1_2357
LBB1_2272:
	ldr	w9, [sp, #6720]
	str	w9, [sp, #6912]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #6908]
	str	wzr, [sp, #6904]
	ldr	w9, [sp, #6912]
	ldr	w10, [sp, #6908]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6904]
	add	w9, w9, w10
	str	w9, [sp, #6732]
	b	LBB1_2357
LBB1_2273:
	ldr	w9, [sp, #6716]
	cbnz	w9, LBB1_2275
; %bb.2274:
	ldr	w9, [sp, #6692]
	add	w9, w9, #1
	str	w9, [sp, #6692]
	b	LBB1_2276
LBB1_2275:
	ldr	w9, [sp, #6704]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #6704]
LBB1_2276:
	ldr	w9, [sp, #6704]
	ldr	w10, [sp, #6692]
	neg	w10, w10
	str	w9, [sp, #6900]
	str	w10, [sp, #6896]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2608
	str	x9, [x8, #6696]
	ldr	w9, [sp, #6896]
	cbnz	w9, LBB1_2278
; %bb.2277:
	ldr	w9, [sp, #6900]
	str	w9, [sp, #6884]
	b	LBB1_2282
LBB1_2278:
	ldr	w9, [sp, #6896]
	cmp	w9, #32
	b.ge	LBB1_2280
; %bb.2279:
	ldr	w9, [sp, #6900]
	ldr	w10, [sp, #6896]
	lsr	w9, w9, w10
	ldr	w10, [sp, #6900]
	ldr	w11, [sp, #6896]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #6884]
	b	LBB1_2281
LBB1_2280:
	ldr	w9, [sp, #6900]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #6884]
LBB1_2281:
	b	LBB1_2282
LBB1_2282:                              ; %shift32RightJamming.exit194
	ldr	w9, [sp, #6884]
	ldr	x10, [x8, #6696]
	str	w9, [x10]
	ldr	w9, [sp, #6712]
	str	w9, [sp, #6708]
	b	LBB1_2316
LBB1_2283:
	ldr	w9, [sp, #6716]
	cmp	w9, #255
	b.ne	LBB1_2313
; %bb.2284:
	ldr	w9, [sp, #6704]
	ldr	w10, [sp, #6700]
	orr	w9, w9, w10
	cbz	w9, LBB1_2312
; %bb.2285:
	ldr	w9, [sp, #6728]
	ldr	w10, [sp, #6724]
	str	w9, [sp, #6856]
	str	w10, [sp, #6852]
	ldr	w9, [sp, #6856]
	str	w9, [sp, #6880]
	ldr	w9, [sp, #6880]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6848]
	ldr	w9, [sp, #6856]
	str	w9, [sp, #6876]
	ldr	w9, [sp, #6876]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2287
; %bb.2286:
	ldr	w9, [sp, #6876]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2287:                              ; %float32_is_signaling_nan.exit193
	and	w9, w9, #0x1
	str	w9, [sp, #6844]
	ldr	w9, [sp, #6852]
	str	w9, [sp, #6872]
	ldr	w9, [sp, #6872]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6840]
	ldr	w9, [sp, #6852]
	str	w9, [sp, #6868]
	ldr	w9, [sp, #6868]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2289
; %bb.2288:
	ldr	w9, [sp, #6868]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2289:                              ; %float32_is_signaling_nan.exit192
	and	w9, w9, #0x1
	str	w9, [sp, #6836]
	ldr	w9, [sp, #6856]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6856]
	ldr	w9, [sp, #6852]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6852]
	ldr	w9, [sp, #6844]
	ldr	w10, [sp, #6836]
	orr	w9, w9, w10
	cbz	w9, LBB1_2291
; %bb.2290:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #6864]
	ldr	w9, [sp, #6864]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2291:
	ldr	w9, [sp, #6844]
	cbz	w9, LBB1_2298
; %bb.2292:
	ldr	w9, [sp, #6836]
	cbz	w9, LBB1_2294
; %bb.2293:
	b	LBB1_2302
LBB1_2294:
	ldr	w9, [sp, #6840]
	cbz	w9, LBB1_2296
; %bb.2295:
	ldr	w9, [sp, #6852]
	b	LBB1_2297
LBB1_2296:
	ldr	w9, [sp, #6856]
LBB1_2297:
	str	w9, [sp, #6860]
	b	LBB1_2311
LBB1_2298:
	ldr	w9, [sp, #6848]
	cbz	w9, LBB1_2310
; %bb.2299:
	ldr	w9, [sp, #6836]
	ldr	w10, [sp, #6840]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2301
; %bb.2300:
	ldr	w9, [sp, #6856]
	str	w9, [sp, #6860]
	b	LBB1_2311
LBB1_2301:
	b	LBB1_2302
LBB1_2302:
	ldr	w9, [sp, #6856]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6852]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2304
; %bb.2303:
	ldr	w9, [sp, #6852]
	str	w9, [sp, #6860]
	b	LBB1_2311
LBB1_2304:
	ldr	w9, [sp, #6852]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6856]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2306
; %bb.2305:
	ldr	w9, [sp, #6856]
	str	w9, [sp, #6860]
	b	LBB1_2311
LBB1_2306:
	ldr	w9, [sp, #6856]
	ldr	w10, [sp, #6852]
	cmp	w9, w10
	b.hs	LBB1_2308
; %bb.2307:
	ldr	w9, [sp, #6856]
	b	LBB1_2309
LBB1_2308:
	ldr	w9, [sp, #6852]
LBB1_2309:
	str	w9, [sp, #6860]
	b	LBB1_2311
LBB1_2310:
	ldr	w9, [sp, #6852]
	str	w9, [sp, #6860]
LBB1_2311:                              ; %propagateFloat32NaN.exit191
	ldr	w9, [sp, #6860]
	str	w9, [sp, #6732]
	b	LBB1_2357
LBB1_2312:
	ldr	w9, [sp, #6728]
	str	w9, [sp, #6732]
	b	LBB1_2357
LBB1_2313:
	ldr	w9, [sp, #6716]
	cbnz	w9, LBB1_2315
; %bb.2314:
	ldr	w9, [sp, #6720]
	ldr	w10, [sp, #6704]
	ldr	w11, [sp, #6700]
	add	w10, w10, w11
	lsr	w10, w10, #6
	str	w9, [sp, #6832]
	str	wzr, [sp, #6828]
	str	w10, [sp, #6824]
	ldr	w9, [sp, #6832]
	ldr	w10, [sp, #6828]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6824]
	add	w9, w9, w10
	str	w9, [sp, #6732]
	b	LBB1_2357
LBB1_2315:
	ldr	w9, [sp, #6704]
	mov	w10, #1073741824                ; =0x40000000
	add	w9, w9, w10
	ldr	w10, [sp, #6700]
	add	w9, w9, w10
	str	w9, [sp, #6696]
	ldr	w9, [sp, #6716]
	str	w9, [sp, #6708]
	b	LBB1_2319
LBB1_2316:
	ldr	w9, [sp, #6704]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #6704]
	ldr	w9, [sp, #6704]
	ldr	w10, [sp, #6700]
	add	w9, w9, w10
	lsl	w9, w9, #1
	str	w9, [sp, #6696]
	ldr	w9, [sp, #6708]
	sub	w9, w9, #1
	str	w9, [sp, #6708]
	ldr	w9, [sp, #6696]
	tbz	w9, #31, LBB1_2318
; %bb.2317:
	ldr	w9, [sp, #6704]
	ldr	w10, [sp, #6700]
	add	w9, w9, w10
	str	w9, [sp, #6696]
	ldr	w9, [sp, #6708]
	add	w9, w9, #1
	str	w9, [sp, #6708]
LBB1_2318:
	b	LBB1_2319
LBB1_2319:
	ldr	w9, [sp, #6720]
	ldr	w10, [sp, #6708]
	ldr	w11, [sp, #6696]
	str	w9, [sp, #6764]
	str	w10, [sp, #6760]
	str	w11, [sp, #6756]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #6752]
	ldr	w9, [sp, #6752]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #6748]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #6744]
	ldr	w9, [sp, #6748]
	cbnz	w9, LBB1_2331
; %bb.2320:
	ldr	w9, [sp, #6752]
	cmp	w9, #1
	b.ne	LBB1_2322
; %bb.2321:
	str	wzr, [sp, #6744]
	b	LBB1_2330
LBB1_2322:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #6744]
	ldr	w9, [sp, #6764]
	cbz	w9, LBB1_2326
; %bb.2323:
	ldr	w9, [sp, #6752]
	cmp	w9, #3
	b.ne	LBB1_2325
; %bb.2324:
	str	wzr, [sp, #6744]
LBB1_2325:
	b	LBB1_2329
LBB1_2326:
	ldr	w9, [sp, #6752]
	cmp	w9, #2
	b.ne	LBB1_2328
; %bb.2327:
	str	wzr, [sp, #6744]
LBB1_2328:
	b	LBB1_2329
LBB1_2329:
	b	LBB1_2330
LBB1_2330:
	b	LBB1_2331
LBB1_2331:
	ldr	w9, [sp, #6756]
	and	w9, w9, #0x7f
	str	w9, [sp, #6740]
	ldr	w9, [sp, #6760]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_2351
; %bb.2332:
	ldr	w9, [sp, #6760]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_2335
; %bb.2333:
	ldr	w9, [sp, #6760]
	cmp	w9, #253
	b.ne	LBB1_2336
; %bb.2334:
	ldr	w9, [sp, #6756]
	ldr	w10, [sp, #6744]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_2336
LBB1_2335:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #6820]
	ldr	w9, [sp, #6820]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #6764]
	str	w9, [sp, #6816]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #6812]
	str	wzr, [sp, #6808]
	ldr	w9, [sp, #6816]
	ldr	w10, [sp, #6812]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6808]
	add	w9, w9, w10
	ldr	w10, [sp, #6744]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #6768]
	b	LBB1_2356
LBB1_2336:
	ldr	w9, [sp, #6760]
	tbz	w9, #31, LBB1_2350
; %bb.2337:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_2340
; %bb.2338:
	ldr	w10, [sp, #6760]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_2340
; %bb.2339:
	ldr	w9, [sp, #6756]
	ldr	w10, [sp, #6744]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_2340:
	and	w9, w9, #0x1
	str	w9, [sp, #6736]
	ldr	w9, [sp, #6756]
	ldr	w10, [sp, #6760]
	neg	w10, w10
	str	w9, [sp, #6804]
	str	w10, [sp, #6800]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2660
	str	x9, [x8, #6600]
	ldr	w9, [sp, #6800]
	cbnz	w9, LBB1_2342
; %bb.2341:
	ldr	w9, [sp, #6804]
	str	w9, [sp, #6788]
	b	LBB1_2346
LBB1_2342:
	ldr	w9, [sp, #6800]
	cmp	w9, #32
	b.ge	LBB1_2344
; %bb.2343:
	ldr	w9, [sp, #6804]
	ldr	w10, [sp, #6800]
	lsr	w9, w9, w10
	ldr	w10, [sp, #6804]
	ldr	w11, [sp, #6800]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #6788]
	b	LBB1_2345
LBB1_2344:
	ldr	w9, [sp, #6804]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #6788]
LBB1_2345:
	b	LBB1_2346
LBB1_2346:                              ; %shift32RightJamming.exit190
	ldr	w9, [sp, #6788]
	ldr	x10, [x8, #6600]
	str	w9, [x10]
	str	wzr, [sp, #6760]
	ldr	w9, [sp, #6756]
	and	w9, w9, #0x7f
	str	w9, [sp, #6740]
	ldr	w9, [sp, #6736]
	cbz	w9, LBB1_2349
; %bb.2347:
	ldr	w9, [sp, #6740]
	cbz	w9, LBB1_2349
; %bb.2348:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #6784]
	ldr	w9, [sp, #6784]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2349:
	b	LBB1_2350
LBB1_2350:
	b	LBB1_2351
LBB1_2351:
	ldr	w9, [sp, #6740]
	cbz	w9, LBB1_2353
; %bb.2352:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2353:
	ldr	w9, [sp, #6756]
	ldr	w10, [sp, #6744]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #6756]
	ldr	w9, [sp, #6740]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #6748]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #6756]
	and	w9, w10, w9
	str	w9, [sp, #6756]
	ldr	w9, [sp, #6756]
	cbnz	w9, LBB1_2355
; %bb.2354:
	str	wzr, [sp, #6760]
LBB1_2355:
	ldr	w9, [sp, #6764]
	ldr	w10, [sp, #6760]
	ldr	w11, [sp, #6756]
	str	w9, [sp, #6780]
	str	w10, [sp, #6776]
	str	w11, [sp, #6772]
	ldr	w9, [sp, #6780]
	ldr	w10, [sp, #6776]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6772]
	add	w9, w9, w10
	str	w9, [sp, #6768]
LBB1_2356:                              ; %roundAndPackFloat32.exit189
	ldr	w9, [sp, #6768]
	str	w9, [sp, #6732]
LBB1_2357:                              ; %addFloat32Sigs.exit188
	ldr	w9, [sp, #6732]
	str	w9, [sp, #6688]
LBB1_2358:                              ; %float32_sub.exit187
	ldr	w9, [sp, #6688]
	fmov	s1, w9
	fmov	w9, s0
	fmov	w10, s1
	str	w9, [sp, #6280]
	str	w10, [sp, #6276]
	ldr	w9, [sp, #6280]
	str	w9, [sp, #6668]
	ldr	w9, [sp, #6668]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #6248]
	ldr	w9, [sp, #6280]
	str	w9, [sp, #6664]
	ldr	w9, [sp, #6664]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #6260]
	ldr	w9, [sp, #6280]
	str	w9, [sp, #6660]
	ldr	w9, [sp, #6660]
	lsr	w9, w9, #31
	str	w9, [sp, #6272]
	ldr	w9, [sp, #6276]
	str	w9, [sp, #6656]
	ldr	w9, [sp, #6656]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #6244]
	ldr	w9, [sp, #6276]
	str	w9, [sp, #6652]
	ldr	w9, [sp, #6652]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #6256]
	ldr	w9, [sp, #6276]
	str	w9, [sp, #6648]
	ldr	w9, [sp, #6648]
	lsr	w9, w9, #31
	str	w9, [sp, #6268]
	ldr	w9, [sp, #6272]
	ldr	w10, [sp, #6268]
	eor	w9, w9, w10
	str	w9, [sp, #6264]
	ldr	w9, [sp, #6260]
	cmp	w9, #255
	b.ne	LBB1_2392
; %bb.2359:
	ldr	w9, [sp, #6248]
	cbnz	w9, LBB1_2362
; %bb.2360:
	ldr	w9, [sp, #6256]
	cmp	w9, #255
	b.ne	LBB1_2389
; %bb.2361:
	ldr	w9, [sp, #6244]
	cbz	w9, LBB1_2389
LBB1_2362:
	ldr	w9, [sp, #6280]
	ldr	w10, [sp, #6276]
	str	w9, [sp, #6620]
	str	w10, [sp, #6616]
	ldr	w9, [sp, #6620]
	str	w9, [sp, #6644]
	ldr	w9, [sp, #6644]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6612]
	ldr	w9, [sp, #6620]
	str	w9, [sp, #6640]
	ldr	w9, [sp, #6640]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2364
; %bb.2363:
	ldr	w9, [sp, #6640]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2364:                              ; %float32_is_signaling_nan.exit186
	and	w9, w9, #0x1
	str	w9, [sp, #6608]
	ldr	w9, [sp, #6616]
	str	w9, [sp, #6636]
	ldr	w9, [sp, #6636]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6604]
	ldr	w9, [sp, #6616]
	str	w9, [sp, #6632]
	ldr	w9, [sp, #6632]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2366
; %bb.2365:
	ldr	w9, [sp, #6632]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2366:                              ; %float32_is_signaling_nan.exit185
	and	w9, w9, #0x1
	str	w9, [sp, #6600]
	ldr	w9, [sp, #6620]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6620]
	ldr	w9, [sp, #6616]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6616]
	ldr	w9, [sp, #6608]
	ldr	w10, [sp, #6600]
	orr	w9, w9, w10
	cbz	w9, LBB1_2368
; %bb.2367:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #6628]
	ldr	w9, [sp, #6628]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2368:
	ldr	w9, [sp, #6608]
	cbz	w9, LBB1_2375
; %bb.2369:
	ldr	w9, [sp, #6600]
	cbz	w9, LBB1_2371
; %bb.2370:
	b	LBB1_2379
LBB1_2371:
	ldr	w9, [sp, #6604]
	cbz	w9, LBB1_2373
; %bb.2372:
	ldr	w9, [sp, #6616]
	b	LBB1_2374
LBB1_2373:
	ldr	w9, [sp, #6620]
LBB1_2374:
	str	w9, [sp, #6624]
	b	LBB1_2388
LBB1_2375:
	ldr	w9, [sp, #6612]
	cbz	w9, LBB1_2387
; %bb.2376:
	ldr	w9, [sp, #6600]
	ldr	w10, [sp, #6604]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2378
; %bb.2377:
	ldr	w9, [sp, #6620]
	str	w9, [sp, #6624]
	b	LBB1_2388
LBB1_2378:
	b	LBB1_2379
LBB1_2379:
	ldr	w9, [sp, #6620]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6616]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2381
; %bb.2380:
	ldr	w9, [sp, #6616]
	str	w9, [sp, #6624]
	b	LBB1_2388
LBB1_2381:
	ldr	w9, [sp, #6616]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6620]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2383
; %bb.2382:
	ldr	w9, [sp, #6620]
	str	w9, [sp, #6624]
	b	LBB1_2388
LBB1_2383:
	ldr	w9, [sp, #6620]
	ldr	w10, [sp, #6616]
	cmp	w9, w10
	b.hs	LBB1_2385
; %bb.2384:
	ldr	w9, [sp, #6620]
	b	LBB1_2386
LBB1_2385:
	ldr	w9, [sp, #6616]
LBB1_2386:
	str	w9, [sp, #6624]
	b	LBB1_2388
LBB1_2387:
	ldr	w9, [sp, #6616]
	str	w9, [sp, #6624]
LBB1_2388:                              ; %propagateFloat32NaN.exit184
	ldr	w9, [sp, #6624]
	str	w9, [sp, #6284]
	b	LBB1_2480
LBB1_2389:
	ldr	w9, [sp, #6256]
	ldr	w10, [sp, #6244]
	orr	w9, w9, w10
	cbnz	w9, LBB1_2391
; %bb.2390:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #6596]
	ldr	w9, [sp, #6596]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #6284]
	b	LBB1_2480
LBB1_2391:
	ldr	w9, [sp, #6264]
	str	w9, [sp, #6592]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #6588]
	str	wzr, [sp, #6584]
	ldr	w9, [sp, #6592]
	ldr	w10, [sp, #6588]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6584]
	add	w9, w9, w10
	str	w9, [sp, #6284]
	b	LBB1_2480
LBB1_2392:
	ldr	w9, [sp, #6256]
	cmp	w9, #255
	b.ne	LBB1_2424
; %bb.2393:
	ldr	w9, [sp, #6244]
	cbz	w9, LBB1_2421
; %bb.2394:
	ldr	w9, [sp, #6280]
	ldr	w10, [sp, #6276]
	str	w9, [sp, #6556]
	str	w10, [sp, #6552]
	ldr	w9, [sp, #6556]
	str	w9, [sp, #6580]
	ldr	w9, [sp, #6580]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6548]
	ldr	w9, [sp, #6556]
	str	w9, [sp, #6576]
	ldr	w9, [sp, #6576]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2396
; %bb.2395:
	ldr	w9, [sp, #6576]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2396:                              ; %float32_is_signaling_nan.exit183
	and	w9, w9, #0x1
	str	w9, [sp, #6544]
	ldr	w9, [sp, #6552]
	str	w9, [sp, #6572]
	ldr	w9, [sp, #6572]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6540]
	ldr	w9, [sp, #6552]
	str	w9, [sp, #6568]
	ldr	w9, [sp, #6568]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2398
; %bb.2397:
	ldr	w9, [sp, #6568]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2398:                              ; %float32_is_signaling_nan.exit182
	and	w9, w9, #0x1
	str	w9, [sp, #6536]
	ldr	w9, [sp, #6556]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6556]
	ldr	w9, [sp, #6552]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6552]
	ldr	w9, [sp, #6544]
	ldr	w10, [sp, #6536]
	orr	w9, w9, w10
	cbz	w9, LBB1_2400
; %bb.2399:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #6564]
	ldr	w9, [sp, #6564]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2400:
	ldr	w9, [sp, #6544]
	cbz	w9, LBB1_2407
; %bb.2401:
	ldr	w9, [sp, #6536]
	cbz	w9, LBB1_2403
; %bb.2402:
	b	LBB1_2411
LBB1_2403:
	ldr	w9, [sp, #6540]
	cbz	w9, LBB1_2405
; %bb.2404:
	ldr	w9, [sp, #6552]
	b	LBB1_2406
LBB1_2405:
	ldr	w9, [sp, #6556]
LBB1_2406:
	str	w9, [sp, #6560]
	b	LBB1_2420
LBB1_2407:
	ldr	w9, [sp, #6548]
	cbz	w9, LBB1_2419
; %bb.2408:
	ldr	w9, [sp, #6536]
	ldr	w10, [sp, #6540]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2410
; %bb.2409:
	ldr	w9, [sp, #6556]
	str	w9, [sp, #6560]
	b	LBB1_2420
LBB1_2410:
	b	LBB1_2411
LBB1_2411:
	ldr	w9, [sp, #6556]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6552]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2413
; %bb.2412:
	ldr	w9, [sp, #6552]
	str	w9, [sp, #6560]
	b	LBB1_2420
LBB1_2413:
	ldr	w9, [sp, #6552]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6556]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2415
; %bb.2414:
	ldr	w9, [sp, #6556]
	str	w9, [sp, #6560]
	b	LBB1_2420
LBB1_2415:
	ldr	w9, [sp, #6556]
	ldr	w10, [sp, #6552]
	cmp	w9, w10
	b.hs	LBB1_2417
; %bb.2416:
	ldr	w9, [sp, #6556]
	b	LBB1_2418
LBB1_2417:
	ldr	w9, [sp, #6552]
LBB1_2418:
	str	w9, [sp, #6560]
	b	LBB1_2420
LBB1_2419:
	ldr	w9, [sp, #6552]
	str	w9, [sp, #6560]
LBB1_2420:                              ; %propagateFloat32NaN.exit181
	ldr	w9, [sp, #6560]
	str	w9, [sp, #6284]
	b	LBB1_2480
LBB1_2421:
	ldr	w9, [sp, #6260]
	ldr	w10, [sp, #6248]
	orr	w9, w9, w10
	cbnz	w9, LBB1_2423
; %bb.2422:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #6532]
	ldr	w9, [sp, #6532]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #6284]
	b	LBB1_2480
LBB1_2423:
	ldr	w9, [sp, #6264]
	str	w9, [sp, #6528]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #6524]
	str	wzr, [sp, #6520]
	ldr	w9, [sp, #6528]
	ldr	w10, [sp, #6524]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6520]
	add	w9, w9, w10
	str	w9, [sp, #6284]
	b	LBB1_2480
LBB1_2424:
	ldr	w9, [sp, #6260]
	cbnz	w9, LBB1_2432
; %bb.2425:
	ldr	w9, [sp, #6248]
	cbnz	w9, LBB1_2427
; %bb.2426:
	ldr	w9, [sp, #6264]
	str	w9, [sp, #6516]
	str	wzr, [sp, #6512]
	str	wzr, [sp, #6508]
	ldr	w9, [sp, #6516]
	ldr	w10, [sp, #6512]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6508]
	add	w9, w9, w10
	str	w9, [sp, #6284]
	b	LBB1_2480
LBB1_2427:
	ldr	w9, [sp, #6248]
	str	w9, [sp, #6496]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2164
	str	x9, [x8, #6296]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2152
	str	x9, [x8, #6288]
	ldr	w9, [sp, #6496]
	str	w9, [sp, #6504]
	str	wzr, [sp, #6500]
	ldr	w9, [sp, #6504]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_2429
; %bb.2428:
	ldr	w9, [sp, #6500]
	add	w9, w9, #16
	str	w9, [sp, #6500]
	ldr	w9, [sp, #6504]
	lsl	w9, w9, #16
	str	w9, [sp, #6504]
LBB1_2429:
	ldr	w9, [sp, #6504]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_2431
; %bb.2430:
	ldr	w9, [sp, #6500]
	add	w9, w9, #8
	str	w9, [sp, #6500]
	ldr	w9, [sp, #6504]
	lsl	w9, w9, #8
	str	w9, [sp, #6504]
LBB1_2431:                              ; %countLeadingZeros32.exit180
	ldr	w9, [sp, #6504]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #6500]
	add	w9, w10, w9
	str	w9, [sp, #6500]
	ldr	w9, [sp, #6500]
	sub	w9, w9, #8
	str	w9, [sp, #6476]
	ldr	w9, [sp, #6496]
	ldr	w10, [sp, #6476]
	lsl	w9, w9, w10
	ldr	x10, [x8, #6288]
	str	w9, [x10]
	ldr	w9, [sp, #6476]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #6296]
	str	w9, [x10]
LBB1_2432:
	ldr	w9, [sp, #6256]
	cbnz	w9, LBB1_2440
; %bb.2433:
	ldr	w9, [sp, #6244]
	cbnz	w9, LBB1_2435
; %bb.2434:
	ldr	w9, [sp, #6264]
	str	w9, [sp, #6472]
	str	wzr, [sp, #6468]
	str	wzr, [sp, #6464]
	ldr	w9, [sp, #6472]
	ldr	w10, [sp, #6468]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6464]
	add	w9, w9, w10
	str	w9, [sp, #6284]
	b	LBB1_2480
LBB1_2435:
	ldr	w9, [sp, #6244]
	str	w9, [sp, #6452]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2160
	str	x9, [x8, #6248]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2148
	str	x9, [x8, #6240]
	ldr	w9, [sp, #6452]
	str	w9, [sp, #6460]
	str	wzr, [sp, #6456]
	ldr	w9, [sp, #6460]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_2437
; %bb.2436:
	ldr	w9, [sp, #6456]
	add	w9, w9, #16
	str	w9, [sp, #6456]
	ldr	w9, [sp, #6460]
	lsl	w9, w9, #16
	str	w9, [sp, #6460]
LBB1_2437:
	ldr	w9, [sp, #6460]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_2439
; %bb.2438:
	ldr	w9, [sp, #6456]
	add	w9, w9, #8
	str	w9, [sp, #6456]
	ldr	w9, [sp, #6460]
	lsl	w9, w9, #8
	str	w9, [sp, #6460]
LBB1_2439:                              ; %countLeadingZeros32.exit179
	ldr	w9, [sp, #6460]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #6456]
	add	w9, w10, w9
	str	w9, [sp, #6456]
	ldr	w9, [sp, #6456]
	sub	w9, w9, #8
	str	w9, [sp, #6428]
	ldr	w9, [sp, #6452]
	ldr	w10, [sp, #6428]
	lsl	w9, w9, w10
	ldr	x10, [x8, #6240]
	str	w9, [x10]
	ldr	w9, [sp, #6428]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #6248]
	str	w9, [x10]
LBB1_2440:
	ldr	w9, [sp, #6260]
	ldr	w10, [sp, #6256]
	add	w9, w9, w10
	sub	w9, w9, #127
	str	w9, [sp, #6252]
	ldr	w9, [sp, #6248]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #7
	str	w9, [sp, #6248]
	ldr	w9, [sp, #6244]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #8
	str	w9, [sp, #6244]
	ldr	w9, [sp, #6248]
	ldr	w10, [sp, #6244]
	str	w9, [sp, #6424]
	str	w10, [sp, #6420]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2144
	str	x9, [x8, #6216]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2140
	str	x9, [x8, #6208]
	ldr	w9, [sp, #6424]
	strh	w9, [sp, #6396]
	ldr	w9, [sp, #6424]
	lsr	w9, w9, #16
	strh	w9, [sp, #6398]
	ldr	w9, [sp, #6420]
	strh	w9, [sp, #6392]
	ldr	w9, [sp, #6420]
	lsr	w9, w9, #16
	strh	w9, [sp, #6394]
	ldrh	w9, [sp, #6396]
	ldrh	w10, [sp, #6392]
	mul	w9, w9, w10
	str	w9, [sp, #6376]
	ldrh	w9, [sp, #6396]
	ldrh	w10, [sp, #6394]
	mul	w9, w9, w10
	str	w9, [sp, #6384]
	ldrh	w9, [sp, #6398]
	ldrh	w10, [sp, #6392]
	mul	w9, w9, w10
	str	w9, [sp, #6380]
	ldrh	w9, [sp, #6398]
	ldrh	w10, [sp, #6394]
	mul	w9, w9, w10
	str	w9, [sp, #6388]
	ldr	w9, [sp, #6380]
	ldr	w10, [sp, #6384]
	add	w9, w10, w9
	str	w9, [sp, #6384]
	ldr	w9, [sp, #6384]
	ldr	w10, [sp, #6380]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #6384]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #6388]
	add	w9, w10, w9
	str	w9, [sp, #6388]
	ldr	w9, [sp, #6384]
	lsl	w9, w9, #16
	str	w9, [sp, #6384]
	ldr	w9, [sp, #6384]
	ldr	w10, [sp, #6376]
	add	w9, w10, w9
	str	w9, [sp, #6376]
	ldr	w9, [sp, #6376]
	ldr	w10, [sp, #6384]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #6388]
	add	w9, w10, w9
	str	w9, [sp, #6388]
	ldr	w9, [sp, #6376]
	ldr	x10, [x8, #6208]
	str	w9, [x10]
	ldr	w9, [sp, #6388]
	ldr	x10, [x8, #6216]
	str	w9, [x10]
	ldr	w9, [sp, #6236]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	ldr	w10, [sp, #6240]
	orr	w9, w10, w9
	str	w9, [sp, #6240]
	ldr	w9, [sp, #6240]
	cmp	wzr, w9, lsl #1
	b.gt	LBB1_2442
; %bb.2441:
	ldr	w9, [sp, #6240]
	lsl	w9, w9, #1
	str	w9, [sp, #6240]
	ldr	w9, [sp, #6252]
	sub	w9, w9, #1
	str	w9, [sp, #6252]
LBB1_2442:
	ldr	w9, [sp, #6264]
	ldr	w10, [sp, #6252]
	ldr	w11, [sp, #6240]
	str	w9, [sp, #6316]
	str	w10, [sp, #6312]
	str	w11, [sp, #6308]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #6304]
	ldr	w9, [sp, #6304]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #6300]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #6296]
	ldr	w9, [sp, #6300]
	cbnz	w9, LBB1_2454
; %bb.2443:
	ldr	w9, [sp, #6304]
	cmp	w9, #1
	b.ne	LBB1_2445
; %bb.2444:
	str	wzr, [sp, #6296]
	b	LBB1_2453
LBB1_2445:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #6296]
	ldr	w9, [sp, #6316]
	cbz	w9, LBB1_2449
; %bb.2446:
	ldr	w9, [sp, #6304]
	cmp	w9, #3
	b.ne	LBB1_2448
; %bb.2447:
	str	wzr, [sp, #6296]
LBB1_2448:
	b	LBB1_2452
LBB1_2449:
	ldr	w9, [sp, #6304]
	cmp	w9, #2
	b.ne	LBB1_2451
; %bb.2450:
	str	wzr, [sp, #6296]
LBB1_2451:
	b	LBB1_2452
LBB1_2452:
	b	LBB1_2453
LBB1_2453:
	b	LBB1_2454
LBB1_2454:
	ldr	w9, [sp, #6308]
	and	w9, w9, #0x7f
	str	w9, [sp, #6292]
	ldr	w9, [sp, #6312]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_2474
; %bb.2455:
	ldr	w9, [sp, #6312]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_2458
; %bb.2456:
	ldr	w9, [sp, #6312]
	cmp	w9, #253
	b.ne	LBB1_2459
; %bb.2457:
	ldr	w9, [sp, #6308]
	ldr	w10, [sp, #6296]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_2459
LBB1_2458:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #6372]
	ldr	w9, [sp, #6372]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #6316]
	str	w9, [sp, #6368]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #6364]
	str	wzr, [sp, #6360]
	ldr	w9, [sp, #6368]
	ldr	w10, [sp, #6364]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6360]
	add	w9, w9, w10
	ldr	w10, [sp, #6296]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #6320]
	b	LBB1_2479
LBB1_2459:
	ldr	w9, [sp, #6312]
	tbz	w9, #31, LBB1_2473
; %bb.2460:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_2463
; %bb.2461:
	ldr	w10, [sp, #6312]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_2463
; %bb.2462:
	ldr	w9, [sp, #6308]
	ldr	w10, [sp, #6296]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_2463:
	and	w9, w9, #0x1
	str	w9, [sp, #6288]
	ldr	w9, [sp, #6308]
	ldr	w10, [sp, #6312]
	neg	w10, w10
	str	w9, [sp, #6356]
	str	w10, [sp, #6352]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #2212
	str	x9, [x8, #6152]
	ldr	w9, [sp, #6352]
	cbnz	w9, LBB1_2465
; %bb.2464:
	ldr	w9, [sp, #6356]
	str	w9, [sp, #6340]
	b	LBB1_2469
LBB1_2465:
	ldr	w9, [sp, #6352]
	cmp	w9, #32
	b.ge	LBB1_2467
; %bb.2466:
	ldr	w9, [sp, #6356]
	ldr	w10, [sp, #6352]
	lsr	w9, w9, w10
	ldr	w10, [sp, #6356]
	ldr	w11, [sp, #6352]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #6340]
	b	LBB1_2468
LBB1_2467:
	ldr	w9, [sp, #6356]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #6340]
LBB1_2468:
	b	LBB1_2469
LBB1_2469:                              ; %shift32RightJamming.exit178
	ldr	w9, [sp, #6340]
	ldr	x10, [x8, #6152]
	str	w9, [x10]
	str	wzr, [sp, #6312]
	ldr	w9, [sp, #6308]
	and	w9, w9, #0x7f
	str	w9, [sp, #6292]
	ldr	w9, [sp, #6288]
	cbz	w9, LBB1_2472
; %bb.2470:
	ldr	w9, [sp, #6292]
	cbz	w9, LBB1_2472
; %bb.2471:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #6336]
	ldr	w9, [sp, #6336]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2472:
	b	LBB1_2473
LBB1_2473:
	b	LBB1_2474
LBB1_2474:
	ldr	w9, [sp, #6292]
	cbz	w9, LBB1_2476
; %bb.2475:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2476:
	ldr	w9, [sp, #6308]
	ldr	w10, [sp, #6296]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #6308]
	ldr	w9, [sp, #6292]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #6300]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #6308]
	and	w9, w10, w9
	str	w9, [sp, #6308]
	ldr	w9, [sp, #6308]
	cbnz	w9, LBB1_2478
; %bb.2477:
	str	wzr, [sp, #6312]
LBB1_2478:
	ldr	w9, [sp, #6316]
	ldr	w10, [sp, #6312]
	ldr	w11, [sp, #6308]
	str	w9, [sp, #6332]
	str	w10, [sp, #6328]
	str	w11, [sp, #6324]
	ldr	w9, [sp, #6332]
	ldr	w10, [sp, #6328]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6324]
	add	w9, w9, w10
	str	w9, [sp, #6320]
LBB1_2479:                              ; %roundAndPackFloat32.exit177
	ldr	w9, [sp, #6320]
	str	w9, [sp, #6284]
LBB1_2480:                              ; %float32_mul.exit176
	ldr	w9, [sp, #6284]
	fmov	s0, w9
	fmov	w9, s0
	str	w9, [sp, #5560]
	mov	w9, #12288                      ; =0x3000
	movk	w9, #18609, lsl #16
	str	w9, [sp, #5556]
	ldr	w9, [sp, #5560]
	str	w9, [sp, #6232]
	ldr	w9, [sp, #6232]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #5528]
	ldr	w9, [sp, #5560]
	str	w9, [sp, #6228]
	ldr	w9, [sp, #6228]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #5540]
	ldr	w9, [sp, #5560]
	str	w9, [sp, #6224]
	ldr	w9, [sp, #6224]
	lsr	w9, w9, #31
	str	w9, [sp, #5552]
	ldr	w9, [sp, #5556]
	str	w9, [sp, #6220]
	ldr	w9, [sp, #6220]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #5524]
	ldr	w9, [sp, #5556]
	str	w9, [sp, #6216]
	ldr	w9, [sp, #6216]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #5536]
	ldr	w9, [sp, #5556]
	str	w9, [sp, #6212]
	ldr	w9, [sp, #6212]
	lsr	w9, w9, #31
	str	w9, [sp, #5548]
	ldr	w9, [sp, #5552]
	ldr	w10, [sp, #5548]
	eor	w9, w9, w10
	str	w9, [sp, #5544]
	ldr	w9, [sp, #5540]
	cmp	w9, #255
	b.ne	LBB1_2540
; %bb.2481:
	ldr	w9, [sp, #5528]
	cbz	w9, LBB1_2509
; %bb.2482:
	ldr	w9, [sp, #5560]
	ldr	w10, [sp, #5556]
	str	w9, [sp, #6184]
	str	w10, [sp, #6180]
	ldr	w9, [sp, #6184]
	str	w9, [sp, #6208]
	ldr	w9, [sp, #6208]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6176]
	ldr	w9, [sp, #6184]
	str	w9, [sp, #6204]
	ldr	w9, [sp, #6204]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2484
; %bb.2483:
	ldr	w9, [sp, #6204]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2484:                              ; %float32_is_signaling_nan.exit175
	and	w9, w9, #0x1
	str	w9, [sp, #6172]
	ldr	w9, [sp, #6180]
	str	w9, [sp, #6200]
	ldr	w9, [sp, #6200]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6168]
	ldr	w9, [sp, #6180]
	str	w9, [sp, #6196]
	ldr	w9, [sp, #6196]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2486
; %bb.2485:
	ldr	w9, [sp, #6196]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2486:                              ; %float32_is_signaling_nan.exit174
	and	w9, w9, #0x1
	str	w9, [sp, #6164]
	ldr	w9, [sp, #6184]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6184]
	ldr	w9, [sp, #6180]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6180]
	ldr	w9, [sp, #6172]
	ldr	w10, [sp, #6164]
	orr	w9, w9, w10
	cbz	w9, LBB1_2488
; %bb.2487:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #6192]
	ldr	w9, [sp, #6192]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2488:
	ldr	w9, [sp, #6172]
	cbz	w9, LBB1_2495
; %bb.2489:
	ldr	w9, [sp, #6164]
	cbz	w9, LBB1_2491
; %bb.2490:
	b	LBB1_2499
LBB1_2491:
	ldr	w9, [sp, #6168]
	cbz	w9, LBB1_2493
; %bb.2492:
	ldr	w9, [sp, #6180]
	b	LBB1_2494
LBB1_2493:
	ldr	w9, [sp, #6184]
LBB1_2494:
	str	w9, [sp, #6188]
	b	LBB1_2508
LBB1_2495:
	ldr	w9, [sp, #6176]
	cbz	w9, LBB1_2507
; %bb.2496:
	ldr	w9, [sp, #6164]
	ldr	w10, [sp, #6168]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2498
; %bb.2497:
	ldr	w9, [sp, #6184]
	str	w9, [sp, #6188]
	b	LBB1_2508
LBB1_2498:
	b	LBB1_2499
LBB1_2499:
	ldr	w9, [sp, #6184]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6180]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2501
; %bb.2500:
	ldr	w9, [sp, #6180]
	str	w9, [sp, #6188]
	b	LBB1_2508
LBB1_2501:
	ldr	w9, [sp, #6180]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6184]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2503
; %bb.2502:
	ldr	w9, [sp, #6184]
	str	w9, [sp, #6188]
	b	LBB1_2508
LBB1_2503:
	ldr	w9, [sp, #6184]
	ldr	w10, [sp, #6180]
	cmp	w9, w10
	b.hs	LBB1_2505
; %bb.2504:
	ldr	w9, [sp, #6184]
	b	LBB1_2506
LBB1_2505:
	ldr	w9, [sp, #6180]
LBB1_2506:
	str	w9, [sp, #6188]
	b	LBB1_2508
LBB1_2507:
	ldr	w9, [sp, #6180]
	str	w9, [sp, #6188]
LBB1_2508:                              ; %propagateFloat32NaN.exit173
	ldr	w9, [sp, #6188]
	str	w9, [sp, #5564]
	b	LBB1_2645
LBB1_2509:
	ldr	w9, [sp, #5536]
	cmp	w9, #255
	b.ne	LBB1_2539
; %bb.2510:
	ldr	w9, [sp, #5524]
	cbz	w9, LBB1_2538
; %bb.2511:
	ldr	w9, [sp, #5560]
	ldr	w10, [sp, #5556]
	str	w9, [sp, #6136]
	str	w10, [sp, #6132]
	ldr	w9, [sp, #6136]
	str	w9, [sp, #6160]
	ldr	w9, [sp, #6160]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6128]
	ldr	w9, [sp, #6136]
	str	w9, [sp, #6156]
	ldr	w9, [sp, #6156]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2513
; %bb.2512:
	ldr	w9, [sp, #6156]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2513:                              ; %float32_is_signaling_nan.exit172
	and	w9, w9, #0x1
	str	w9, [sp, #6124]
	ldr	w9, [sp, #6132]
	str	w9, [sp, #6152]
	ldr	w9, [sp, #6152]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6120]
	ldr	w9, [sp, #6132]
	str	w9, [sp, #6148]
	ldr	w9, [sp, #6148]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2515
; %bb.2514:
	ldr	w9, [sp, #6148]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2515:                              ; %float32_is_signaling_nan.exit171
	and	w9, w9, #0x1
	str	w9, [sp, #6116]
	ldr	w9, [sp, #6136]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6136]
	ldr	w9, [sp, #6132]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6132]
	ldr	w9, [sp, #6124]
	ldr	w10, [sp, #6116]
	orr	w9, w9, w10
	cbz	w9, LBB1_2517
; %bb.2516:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #6144]
	ldr	w9, [sp, #6144]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2517:
	ldr	w9, [sp, #6124]
	cbz	w9, LBB1_2524
; %bb.2518:
	ldr	w9, [sp, #6116]
	cbz	w9, LBB1_2520
; %bb.2519:
	b	LBB1_2528
LBB1_2520:
	ldr	w9, [sp, #6120]
	cbz	w9, LBB1_2522
; %bb.2521:
	ldr	w9, [sp, #6132]
	b	LBB1_2523
LBB1_2522:
	ldr	w9, [sp, #6136]
LBB1_2523:
	str	w9, [sp, #6140]
	b	LBB1_2537
LBB1_2524:
	ldr	w9, [sp, #6128]
	cbz	w9, LBB1_2536
; %bb.2525:
	ldr	w9, [sp, #6116]
	ldr	w10, [sp, #6120]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2527
; %bb.2526:
	ldr	w9, [sp, #6136]
	str	w9, [sp, #6140]
	b	LBB1_2537
LBB1_2527:
	b	LBB1_2528
LBB1_2528:
	ldr	w9, [sp, #6136]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6132]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2530
; %bb.2529:
	ldr	w9, [sp, #6132]
	str	w9, [sp, #6140]
	b	LBB1_2537
LBB1_2530:
	ldr	w9, [sp, #6132]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6136]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2532
; %bb.2531:
	ldr	w9, [sp, #6136]
	str	w9, [sp, #6140]
	b	LBB1_2537
LBB1_2532:
	ldr	w9, [sp, #6136]
	ldr	w10, [sp, #6132]
	cmp	w9, w10
	b.hs	LBB1_2534
; %bb.2533:
	ldr	w9, [sp, #6136]
	b	LBB1_2535
LBB1_2534:
	ldr	w9, [sp, #6132]
LBB1_2535:
	str	w9, [sp, #6140]
	b	LBB1_2537
LBB1_2536:
	ldr	w9, [sp, #6132]
	str	w9, [sp, #6140]
LBB1_2537:                              ; %propagateFloat32NaN.exit170
	ldr	w9, [sp, #6140]
	str	w9, [sp, #5564]
	b	LBB1_2645
LBB1_2538:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #6112]
	ldr	w9, [sp, #6112]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #5564]
	b	LBB1_2645
LBB1_2539:
	ldr	w9, [sp, #5544]
	str	w9, [sp, #6108]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #6104]
	str	wzr, [sp, #6100]
	ldr	w9, [sp, #6108]
	ldr	w10, [sp, #6104]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6100]
	add	w9, w9, w10
	str	w9, [sp, #5564]
	b	LBB1_2645
LBB1_2540:
	ldr	w9, [sp, #5536]
	cmp	w9, #255
	b.ne	LBB1_2570
; %bb.2541:
	ldr	w9, [sp, #5524]
	cbz	w9, LBB1_2569
; %bb.2542:
	ldr	w9, [sp, #5560]
	ldr	w10, [sp, #5556]
	str	w9, [sp, #6072]
	str	w10, [sp, #6068]
	ldr	w9, [sp, #6072]
	str	w9, [sp, #6096]
	ldr	w9, [sp, #6096]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6064]
	ldr	w9, [sp, #6072]
	str	w9, [sp, #6092]
	ldr	w9, [sp, #6092]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2544
; %bb.2543:
	ldr	w9, [sp, #6092]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2544:                              ; %float32_is_signaling_nan.exit169
	and	w9, w9, #0x1
	str	w9, [sp, #6060]
	ldr	w9, [sp, #6068]
	str	w9, [sp, #6088]
	ldr	w9, [sp, #6088]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #6056]
	ldr	w9, [sp, #6068]
	str	w9, [sp, #6084]
	ldr	w9, [sp, #6084]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2546
; %bb.2545:
	ldr	w9, [sp, #6084]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2546:                              ; %float32_is_signaling_nan.exit168
	and	w9, w9, #0x1
	str	w9, [sp, #6052]
	ldr	w9, [sp, #6072]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6072]
	ldr	w9, [sp, #6068]
	orr	w9, w9, #0x400000
	str	w9, [sp, #6068]
	ldr	w9, [sp, #6060]
	ldr	w10, [sp, #6052]
	orr	w9, w9, w10
	cbz	w9, LBB1_2548
; %bb.2547:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #6080]
	ldr	w9, [sp, #6080]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2548:
	ldr	w9, [sp, #6060]
	cbz	w9, LBB1_2555
; %bb.2549:
	ldr	w9, [sp, #6052]
	cbz	w9, LBB1_2551
; %bb.2550:
	b	LBB1_2559
LBB1_2551:
	ldr	w9, [sp, #6056]
	cbz	w9, LBB1_2553
; %bb.2552:
	ldr	w9, [sp, #6068]
	b	LBB1_2554
LBB1_2553:
	ldr	w9, [sp, #6072]
LBB1_2554:
	str	w9, [sp, #6076]
	b	LBB1_2568
LBB1_2555:
	ldr	w9, [sp, #6064]
	cbz	w9, LBB1_2567
; %bb.2556:
	ldr	w9, [sp, #6052]
	ldr	w10, [sp, #6056]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2558
; %bb.2557:
	ldr	w9, [sp, #6072]
	str	w9, [sp, #6076]
	b	LBB1_2568
LBB1_2558:
	b	LBB1_2559
LBB1_2559:
	ldr	w9, [sp, #6072]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6068]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2561
; %bb.2560:
	ldr	w9, [sp, #6068]
	str	w9, [sp, #6076]
	b	LBB1_2568
LBB1_2561:
	ldr	w9, [sp, #6068]
	lsl	w9, w9, #1
	ldr	w10, [sp, #6072]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2563
; %bb.2562:
	ldr	w9, [sp, #6072]
	str	w9, [sp, #6076]
	b	LBB1_2568
LBB1_2563:
	ldr	w9, [sp, #6072]
	ldr	w10, [sp, #6068]
	cmp	w9, w10
	b.hs	LBB1_2565
; %bb.2564:
	ldr	w9, [sp, #6072]
	b	LBB1_2566
LBB1_2565:
	ldr	w9, [sp, #6068]
LBB1_2566:
	str	w9, [sp, #6076]
	b	LBB1_2568
LBB1_2567:
	ldr	w9, [sp, #6068]
	str	w9, [sp, #6076]
LBB1_2568:                              ; %propagateFloat32NaN.exit167
	ldr	w9, [sp, #6076]
	str	w9, [sp, #5564]
	b	LBB1_2645
LBB1_2569:
	ldr	w9, [sp, #5544]
	str	w9, [sp, #6048]
	str	wzr, [sp, #6044]
	str	wzr, [sp, #6040]
	ldr	w9, [sp, #6048]
	ldr	w10, [sp, #6044]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6040]
	add	w9, w9, w10
	str	w9, [sp, #5564]
	b	LBB1_2645
LBB1_2570:
	ldr	w9, [sp, #5536]
	cbnz	w9, LBB1_2580
; %bb.2571:
	ldr	w9, [sp, #5524]
	cbnz	w9, LBB1_2575
; %bb.2572:
	ldr	w9, [sp, #5540]
	ldr	w10, [sp, #5528]
	orr	w9, w9, w10
	cbnz	w9, LBB1_2574
; %bb.2573:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #6036]
	ldr	w9, [sp, #6036]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #5564]
	b	LBB1_2645
LBB1_2574:
	mov	w9, #8                          ; =0x8
	str	w9, [sp, #6032]
	ldr	w9, [sp, #6032]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #5544]
	str	w9, [sp, #6028]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #6024]
	str	wzr, [sp, #6020]
	ldr	w9, [sp, #6028]
	ldr	w10, [sp, #6024]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #6020]
	add	w9, w9, w10
	str	w9, [sp, #5564]
	b	LBB1_2645
LBB1_2575:
	ldr	w9, [sp, #5524]
	str	w9, [sp, #6008]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1440
	str	x9, [x8, #5808]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1428
	str	x9, [x8, #5800]
	ldr	w9, [sp, #6008]
	str	w9, [sp, #6016]
	str	wzr, [sp, #6012]
	ldr	w9, [sp, #6016]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_2577
; %bb.2576:
	ldr	w9, [sp, #6012]
	add	w9, w9, #16
	str	w9, [sp, #6012]
	ldr	w9, [sp, #6016]
	lsl	w9, w9, #16
	str	w9, [sp, #6016]
LBB1_2577:
	ldr	w9, [sp, #6016]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_2579
; %bb.2578:
	ldr	w9, [sp, #6012]
	add	w9, w9, #8
	str	w9, [sp, #6012]
	ldr	w9, [sp, #6016]
	lsl	w9, w9, #8
	str	w9, [sp, #6016]
LBB1_2579:                              ; %countLeadingZeros32.exit166
	ldr	w9, [sp, #6016]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #6012]
	add	w9, w10, w9
	str	w9, [sp, #6012]
	ldr	w9, [sp, #6012]
	sub	w9, w9, #8
	str	w9, [sp, #5988]
	ldr	w9, [sp, #6008]
	ldr	w10, [sp, #5988]
	lsl	w9, w9, w10
	ldr	x10, [x8, #5800]
	str	w9, [x10]
	ldr	w9, [sp, #5988]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #5808]
	str	w9, [x10]
LBB1_2580:
	ldr	w9, [sp, #5540]
	cbnz	w9, LBB1_2588
; %bb.2581:
	ldr	w9, [sp, #5528]
	cbnz	w9, LBB1_2583
; %bb.2582:
	ldr	w9, [sp, #5544]
	str	w9, [sp, #5984]
	str	wzr, [sp, #5980]
	str	wzr, [sp, #5976]
	ldr	w9, [sp, #5984]
	ldr	w10, [sp, #5980]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #5976]
	add	w9, w9, w10
	str	w9, [sp, #5564]
	b	LBB1_2645
LBB1_2583:
	ldr	w9, [sp, #5528]
	str	w9, [sp, #5964]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1444
	str	x9, [x8, #5760]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1432
	str	x9, [x8, #5752]
	ldr	w9, [sp, #5964]
	str	w9, [sp, #5972]
	str	wzr, [sp, #5968]
	ldr	w9, [sp, #5972]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_2585
; %bb.2584:
	ldr	w9, [sp, #5968]
	add	w9, w9, #16
	str	w9, [sp, #5968]
	ldr	w9, [sp, #5972]
	lsl	w9, w9, #16
	str	w9, [sp, #5972]
LBB1_2585:
	ldr	w9, [sp, #5972]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_2587
; %bb.2586:
	ldr	w9, [sp, #5968]
	add	w9, w9, #8
	str	w9, [sp, #5968]
	ldr	w9, [sp, #5972]
	lsl	w9, w9, #8
	str	w9, [sp, #5972]
LBB1_2587:                              ; %countLeadingZeros32.exit165
	ldr	w9, [sp, #5972]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #5968]
	add	w9, w10, w9
	str	w9, [sp, #5968]
	ldr	w9, [sp, #5968]
	sub	w9, w9, #8
	str	w9, [sp, #5940]
	ldr	w9, [sp, #5964]
	ldr	w10, [sp, #5940]
	lsl	w9, w9, w10
	ldr	x10, [x8, #5752]
	str	w9, [x10]
	ldr	w9, [sp, #5940]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #5760]
	str	w9, [x10]
LBB1_2588:
	ldr	w9, [sp, #5540]
	ldr	w10, [sp, #5536]
	sub	w9, w9, w10
	add	w9, w9, #125
	str	w9, [sp, #5532]
	ldr	w9, [sp, #5528]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #7
	str	w9, [sp, #5528]
	ldr	w9, [sp, #5524]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #8
	str	w9, [sp, #5524]
	ldr	w9, [sp, #5524]
	ldr	w10, [sp, #5528]
	ldr	w11, [sp, #5528]
	add	w10, w10, w11
	cmp	w9, w10
	b.hi	LBB1_2590
; %bb.2589:
	ldr	w9, [sp, #5528]
	lsr	w9, w9, #1
	str	w9, [sp, #5528]
	ldr	w9, [sp, #5532]
	add	w9, w9, #1
	str	w9, [sp, #5532]
LBB1_2590:
	ldr	w9, [sp, #5528]
	ldr	w10, [sp, #5524]
	str	w9, [sp, #5812]
	str	wzr, [sp, #5808]
	str	w10, [sp, #5804]
	ldr	w9, [sp, #5804]
	ldr	w10, [sp, #5812]
	cmp	w9, w10
	b.hi	LBB1_2592
; %bb.2591:
	mov	w9, #-1                         ; =0xffffffff
	str	w9, [sp, #5816]
	b	LBB1_2602
LBB1_2592:
	ldr	w9, [sp, #5804]
	lsr	w9, w9, #16
	str	w9, [sp, #5800]
	ldr	w9, [sp, #5800]
	lsl	w9, w9, #16
	ldr	w10, [sp, #5812]
	cmp	w9, w10
	b.hi	LBB1_2594
; %bb.2593:
	mov	w9, #-65536                     ; =0xffff0000
	b	LBB1_2595
LBB1_2594:
	ldr	w9, [sp, #5812]
	ldr	w10, [sp, #5800]
	udiv	w9, w9, w10
	lsl	w9, w9, #16
LBB1_2595:
	str	w9, [sp, #5776]
	ldr	w9, [sp, #5804]
	ldr	w10, [sp, #5776]
	str	w9, [sp, #5936]
	str	w10, [sp, #5932]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1688
	str	x9, [x8, #5728]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1684
	str	x9, [x8, #5720]
	ldr	w9, [sp, #5936]
	strh	w9, [sp, #5908]
	ldr	w9, [sp, #5936]
	lsr	w9, w9, #16
	strh	w9, [sp, #5910]
	ldr	w9, [sp, #5932]
	strh	w9, [sp, #5904]
	ldr	w9, [sp, #5932]
	lsr	w9, w9, #16
	strh	w9, [sp, #5906]
	ldrh	w9, [sp, #5908]
	ldrh	w10, [sp, #5904]
	mul	w9, w9, w10
	str	w9, [sp, #5888]
	ldrh	w9, [sp, #5908]
	ldrh	w10, [sp, #5906]
	mul	w9, w9, w10
	str	w9, [sp, #5896]
	ldrh	w9, [sp, #5910]
	ldrh	w10, [sp, #5904]
	mul	w9, w9, w10
	str	w9, [sp, #5892]
	ldrh	w9, [sp, #5910]
	ldrh	w10, [sp, #5906]
	mul	w9, w9, w10
	str	w9, [sp, #5900]
	ldr	w9, [sp, #5892]
	ldr	w10, [sp, #5896]
	add	w9, w10, w9
	str	w9, [sp, #5896]
	ldr	w9, [sp, #5896]
	ldr	w10, [sp, #5892]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #5896]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #5900]
	add	w9, w10, w9
	str	w9, [sp, #5900]
	ldr	w9, [sp, #5896]
	lsl	w9, w9, #16
	str	w9, [sp, #5896]
	ldr	w9, [sp, #5896]
	ldr	w10, [sp, #5888]
	add	w9, w10, w9
	str	w9, [sp, #5888]
	ldr	w9, [sp, #5888]
	ldr	w10, [sp, #5896]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #5900]
	add	w9, w10, w9
	str	w9, [sp, #5900]
	ldr	w9, [sp, #5888]
	ldr	x10, [x8, #5720]
	str	w9, [x10]
	ldr	w9, [sp, #5900]
	ldr	x10, [x8, #5728]
	str	w9, [x10]
	ldr	w9, [sp, #5812]
	ldr	w10, [sp, #5808]
	ldr	w11, [sp, #5784]
	ldr	w12, [sp, #5780]
	str	w9, [sp, #5884]
	str	w10, [sp, #5880]
	str	w11, [sp, #5876]
	str	w12, [sp, #5872]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1696
	str	x9, [x8, #5672]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1692
	str	x9, [x8, #5664]
	ldr	w9, [sp, #5880]
	ldr	w10, [sp, #5872]
	sub	w9, w9, w10
	ldr	x10, [x8, #5664]
	str	w9, [x10]
	ldr	w9, [sp, #5884]
	ldr	w10, [sp, #5876]
	sub	w9, w9, w10
	ldr	w10, [sp, #5880]
	ldr	w11, [sp, #5872]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	sub	w9, w9, w10
	ldr	x10, [x8, #5672]
	str	w9, [x10]
LBB1_2596:                              ; =>This Inner Loop Header: Depth=1
	ldr	w9, [sp, #5792]
	tbz	w9, #31, LBB1_2598
; %bb.2597:                             ;   in Loop: Header=BB1_2596 Depth=1
	ldr	w9, [sp, #5776]
	sub	w9, w9, #16, lsl #12            ; =65536
	str	w9, [sp, #5776]
	ldr	w9, [sp, #5804]
	lsl	w9, w9, #16
	str	w9, [sp, #5796]
	ldr	w9, [sp, #5792]
	ldr	w10, [sp, #5788]
	ldr	w11, [sp, #5800]
	ldr	w12, [sp, #5796]
	str	w9, [sp, #5852]
	str	w10, [sp, #5848]
	str	w11, [sp, #5844]
	str	w12, [sp, #5840]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1696
	str	x9, [x8, #5640]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1692
	str	x9, [x8, #5632]
	ldr	w9, [sp, #5848]
	ldr	w10, [sp, #5840]
	add	w9, w9, w10
	str	w9, [sp, #5820]
	ldr	w9, [sp, #5820]
	ldr	x10, [x8, #5632]
	str	w9, [x10]
	ldr	w9, [sp, #5852]
	ldr	w10, [sp, #5844]
	add	w9, w9, w10
	ldr	w10, [sp, #5820]
	ldr	w11, [sp, #5848]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	add	w9, w9, w10
	ldr	x10, [x8, #5640]
	str	w9, [x10]
	b	LBB1_2596
LBB1_2598:
	ldr	w9, [sp, #5792]
	ldr	w10, [sp, #5788]
	lsr	w10, w10, #16
	orr	w9, w10, w9, lsl #16
	str	w9, [sp, #5792]
	ldr	w9, [sp, #5800]
	lsl	w9, w9, #16
	ldr	w10, [sp, #5792]
	cmp	w9, w10
	b.hi	LBB1_2600
; %bb.2599:
	mov	w9, #65535                      ; =0xffff
	b	LBB1_2601
LBB1_2600:
	ldr	w9, [sp, #5792]
	ldr	w10, [sp, #5800]
	udiv	w9, w9, w10
LBB1_2601:
	ldr	w10, [sp, #5776]
	orr	w9, w10, w9
	str	w9, [sp, #5776]
	ldr	w9, [sp, #5776]
	str	w9, [sp, #5816]
LBB1_2602:                              ; %estimateDiv64To32.exit164
	ldr	w9, [sp, #5816]
	str	w9, [sp, #5520]
	ldr	w9, [sp, #5520]
	and	w9, w9, #0x3f
	cmp	w9, #2
	b.hi	LBB1_2607
; %bb.2603:
	ldr	w9, [sp, #5524]
	ldr	w10, [sp, #5520]
	str	w9, [sp, #5772]
	str	w10, [sp, #5768]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1412
	str	x9, [x8, #5568]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1408
	str	x9, [x8, #5560]
	ldr	w9, [sp, #5772]
	strh	w9, [sp, #5748]
	ldr	w9, [sp, #5772]
	lsr	w9, w9, #16
	strh	w9, [sp, #5750]
	ldr	w9, [sp, #5768]
	strh	w9, [sp, #5744]
	ldr	w9, [sp, #5768]
	lsr	w9, w9, #16
	strh	w9, [sp, #5746]
	ldrh	w9, [sp, #5748]
	ldrh	w10, [sp, #5744]
	mul	w9, w9, w10
	str	w9, [sp, #5728]
	ldrh	w9, [sp, #5748]
	ldrh	w10, [sp, #5746]
	mul	w9, w9, w10
	str	w9, [sp, #5736]
	ldrh	w9, [sp, #5750]
	ldrh	w10, [sp, #5744]
	mul	w9, w9, w10
	str	w9, [sp, #5732]
	ldrh	w9, [sp, #5750]
	ldrh	w10, [sp, #5746]
	mul	w9, w9, w10
	str	w9, [sp, #5740]
	ldr	w9, [sp, #5732]
	ldr	w10, [sp, #5736]
	add	w9, w10, w9
	str	w9, [sp, #5736]
	ldr	w9, [sp, #5736]
	ldr	w10, [sp, #5732]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #5736]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #5740]
	add	w9, w10, w9
	str	w9, [sp, #5740]
	ldr	w9, [sp, #5736]
	lsl	w9, w9, #16
	str	w9, [sp, #5736]
	ldr	w9, [sp, #5736]
	ldr	w10, [sp, #5728]
	add	w9, w10, w9
	str	w9, [sp, #5728]
	ldr	w9, [sp, #5728]
	ldr	w10, [sp, #5736]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #5740]
	add	w9, w10, w9
	str	w9, [sp, #5740]
	ldr	w9, [sp, #5728]
	ldr	x10, [x8, #5560]
	str	w9, [x10]
	ldr	w9, [sp, #5740]
	ldr	x10, [x8, #5568]
	str	w9, [x10]
	ldr	w9, [sp, #5528]
	ldr	w10, [sp, #5508]
	ldr	w11, [sp, #5504]
	str	w9, [sp, #5724]
	str	wzr, [sp, #5720]
	str	w10, [sp, #5716]
	str	w11, [sp, #5712]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1420
	str	x9, [x8, #5512]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1416
	str	x9, [x8, #5504]
	ldr	w9, [sp, #5720]
	ldr	w10, [sp, #5712]
	sub	w9, w9, w10
	ldr	x10, [x8, #5504]
	str	w9, [x10]
	ldr	w9, [sp, #5724]
	ldr	w10, [sp, #5716]
	sub	w9, w9, w10
	ldr	w10, [sp, #5720]
	ldr	w11, [sp, #5712]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	sub	w9, w9, w10
	ldr	x10, [x8, #5512]
	str	w9, [x10]
LBB1_2604:                              ; =>This Inner Loop Header: Depth=1
	ldr	w9, [sp, #5516]
	tbz	w9, #31, LBB1_2606
; %bb.2605:                             ;   in Loop: Header=BB1_2604 Depth=1
	ldr	w9, [sp, #5520]
	sub	w9, w9, #1
	str	w9, [sp, #5520]
	ldr	w9, [sp, #5516]
	ldr	w10, [sp, #5512]
	ldr	w11, [sp, #5524]
	str	w9, [sp, #5692]
	str	w10, [sp, #5688]
	str	wzr, [sp, #5684]
	str	w11, [sp, #5680]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1420
	str	x9, [x8, #5480]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1416
	str	x9, [x8, #5472]
	ldr	w9, [sp, #5688]
	ldr	w10, [sp, #5680]
	add	w9, w9, w10
	str	w9, [sp, #5660]
	ldr	w9, [sp, #5660]
	ldr	x10, [x8, #5472]
	str	w9, [x10]
	ldr	w9, [sp, #5692]
	ldr	w10, [sp, #5684]
	add	w9, w9, w10
	ldr	w10, [sp, #5660]
	ldr	w11, [sp, #5688]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	add	w9, w9, w10
	ldr	x10, [x8, #5480]
	str	w9, [x10]
	b	LBB1_2604
LBB1_2606:
	ldr	w9, [sp, #5512]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	ldr	w10, [sp, #5520]
	orr	w9, w10, w9
	str	w9, [sp, #5520]
LBB1_2607:
	ldr	w9, [sp, #5544]
	ldr	w10, [sp, #5532]
	ldr	w11, [sp, #5520]
	str	w9, [sp, #5596]
	str	w10, [sp, #5592]
	str	w11, [sp, #5588]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #5584]
	ldr	w9, [sp, #5584]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #5580]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #5576]
	ldr	w9, [sp, #5580]
	cbnz	w9, LBB1_2619
; %bb.2608:
	ldr	w9, [sp, #5584]
	cmp	w9, #1
	b.ne	LBB1_2610
; %bb.2609:
	str	wzr, [sp, #5576]
	b	LBB1_2618
LBB1_2610:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #5576]
	ldr	w9, [sp, #5596]
	cbz	w9, LBB1_2614
; %bb.2611:
	ldr	w9, [sp, #5584]
	cmp	w9, #3
	b.ne	LBB1_2613
; %bb.2612:
	str	wzr, [sp, #5576]
LBB1_2613:
	b	LBB1_2617
LBB1_2614:
	ldr	w9, [sp, #5584]
	cmp	w9, #2
	b.ne	LBB1_2616
; %bb.2615:
	str	wzr, [sp, #5576]
LBB1_2616:
	b	LBB1_2617
LBB1_2617:
	b	LBB1_2618
LBB1_2618:
	b	LBB1_2619
LBB1_2619:
	ldr	w9, [sp, #5588]
	and	w9, w9, #0x7f
	str	w9, [sp, #5572]
	ldr	w9, [sp, #5592]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_2639
; %bb.2620:
	ldr	w9, [sp, #5592]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_2623
; %bb.2621:
	ldr	w9, [sp, #5592]
	cmp	w9, #253
	b.ne	LBB1_2624
; %bb.2622:
	ldr	w9, [sp, #5588]
	ldr	w10, [sp, #5576]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_2624
LBB1_2623:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #5656]
	ldr	w9, [sp, #5656]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #5596]
	str	w9, [sp, #5652]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #5648]
	str	wzr, [sp, #5644]
	ldr	w9, [sp, #5652]
	ldr	w10, [sp, #5648]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #5644]
	add	w9, w9, w10
	ldr	w10, [sp, #5576]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #5600]
	b	LBB1_2644
LBB1_2624:
	ldr	w9, [sp, #5592]
	tbz	w9, #31, LBB1_2638
; %bb.2625:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_2628
; %bb.2626:
	ldr	w10, [sp, #5592]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_2628
; %bb.2627:
	ldr	w9, [sp, #5588]
	ldr	w10, [sp, #5576]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_2628:
	and	w9, w9, #0x1
	str	w9, [sp, #5568]
	ldr	w9, [sp, #5588]
	ldr	w10, [sp, #5592]
	neg	w10, w10
	str	w9, [sp, #5640]
	str	w10, [sp, #5636]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1492
	str	x9, [x8, #5432]
	ldr	w9, [sp, #5636]
	cbnz	w9, LBB1_2630
; %bb.2629:
	ldr	w9, [sp, #5640]
	str	w9, [sp, #5620]
	b	LBB1_2634
LBB1_2630:
	ldr	w9, [sp, #5636]
	cmp	w9, #32
	b.ge	LBB1_2632
; %bb.2631:
	ldr	w9, [sp, #5640]
	ldr	w10, [sp, #5636]
	lsr	w9, w9, w10
	ldr	w10, [sp, #5640]
	ldr	w11, [sp, #5636]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #5620]
	b	LBB1_2633
LBB1_2632:
	ldr	w9, [sp, #5640]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #5620]
LBB1_2633:
	b	LBB1_2634
LBB1_2634:                              ; %shift32RightJamming.exit163
	ldr	w9, [sp, #5620]
	ldr	x10, [x8, #5432]
	str	w9, [x10]
	str	wzr, [sp, #5592]
	ldr	w9, [sp, #5588]
	and	w9, w9, #0x7f
	str	w9, [sp, #5572]
	ldr	w9, [sp, #5568]
	cbz	w9, LBB1_2637
; %bb.2635:
	ldr	w9, [sp, #5572]
	cbz	w9, LBB1_2637
; %bb.2636:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #5616]
	ldr	w9, [sp, #5616]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2637:
	b	LBB1_2638
LBB1_2638:
	b	LBB1_2639
LBB1_2639:
	ldr	w9, [sp, #5572]
	cbz	w9, LBB1_2641
; %bb.2640:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2641:
	ldr	w9, [sp, #5588]
	ldr	w10, [sp, #5576]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #5588]
	ldr	w9, [sp, #5572]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #5580]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #5588]
	and	w9, w10, w9
	str	w9, [sp, #5588]
	ldr	w9, [sp, #5588]
	cbnz	w9, LBB1_2643
; %bb.2642:
	str	wzr, [sp, #5592]
LBB1_2643:
	ldr	w9, [sp, #5596]
	ldr	w10, [sp, #5592]
	ldr	w11, [sp, #5588]
	str	w9, [sp, #5612]
	str	w10, [sp, #5608]
	str	w11, [sp, #5604]
	ldr	w9, [sp, #5612]
	ldr	w10, [sp, #5608]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #5604]
	add	w9, w9, w10
	str	w9, [sp, #5600]
LBB1_2644:                              ; %roundAndPackFloat32.exit162
	ldr	w9, [sp, #5600]
	str	w9, [sp, #5564]
LBB1_2645:                              ; %float32_div.exit161
	ldr	w9, [sp, #5564]
	fmov	s0, w9
	str	s0, [sp, #24]
	ldr	s0, [sp, #28]
	ldr	s1, [sp, #44]
	fmov	w9, s0
	fmov	w10, s1
	str	w9, [sp, #5112]
	str	w10, [sp, #5108]
	ldr	w9, [sp, #5112]
	str	w9, [sp, #5500]
	ldr	w9, [sp, #5500]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #5080]
	ldr	w9, [sp, #5112]
	str	w9, [sp, #5496]
	ldr	w9, [sp, #5496]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #5092]
	ldr	w9, [sp, #5112]
	str	w9, [sp, #5492]
	ldr	w9, [sp, #5492]
	lsr	w9, w9, #31
	str	w9, [sp, #5104]
	ldr	w9, [sp, #5108]
	str	w9, [sp, #5488]
	ldr	w9, [sp, #5488]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #5076]
	ldr	w9, [sp, #5108]
	str	w9, [sp, #5484]
	ldr	w9, [sp, #5484]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #5088]
	ldr	w9, [sp, #5108]
	str	w9, [sp, #5480]
	ldr	w9, [sp, #5480]
	lsr	w9, w9, #31
	str	w9, [sp, #5100]
	ldr	w9, [sp, #5104]
	ldr	w10, [sp, #5100]
	eor	w9, w9, w10
	str	w9, [sp, #5096]
	ldr	w9, [sp, #5092]
	cmp	w9, #255
	b.ne	LBB1_2679
; %bb.2646:
	ldr	w9, [sp, #5080]
	cbnz	w9, LBB1_2649
; %bb.2647:
	ldr	w9, [sp, #5088]
	cmp	w9, #255
	b.ne	LBB1_2676
; %bb.2648:
	ldr	w9, [sp, #5076]
	cbz	w9, LBB1_2676
LBB1_2649:
	ldr	w9, [sp, #5112]
	ldr	w10, [sp, #5108]
	str	w9, [sp, #5452]
	str	w10, [sp, #5448]
	ldr	w9, [sp, #5452]
	str	w9, [sp, #5476]
	ldr	w9, [sp, #5476]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #5444]
	ldr	w9, [sp, #5452]
	str	w9, [sp, #5472]
	ldr	w9, [sp, #5472]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2651
; %bb.2650:
	ldr	w9, [sp, #5472]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2651:                              ; %float32_is_signaling_nan.exit160
	and	w9, w9, #0x1
	str	w9, [sp, #5440]
	ldr	w9, [sp, #5448]
	str	w9, [sp, #5468]
	ldr	w9, [sp, #5468]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #5436]
	ldr	w9, [sp, #5448]
	str	w9, [sp, #5464]
	ldr	w9, [sp, #5464]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2653
; %bb.2652:
	ldr	w9, [sp, #5464]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2653:                              ; %float32_is_signaling_nan.exit159
	and	w9, w9, #0x1
	str	w9, [sp, #5432]
	ldr	w9, [sp, #5452]
	orr	w9, w9, #0x400000
	str	w9, [sp, #5452]
	ldr	w9, [sp, #5448]
	orr	w9, w9, #0x400000
	str	w9, [sp, #5448]
	ldr	w9, [sp, #5440]
	ldr	w10, [sp, #5432]
	orr	w9, w9, w10
	cbz	w9, LBB1_2655
; %bb.2654:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #5460]
	ldr	w9, [sp, #5460]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2655:
	ldr	w9, [sp, #5440]
	cbz	w9, LBB1_2662
; %bb.2656:
	ldr	w9, [sp, #5432]
	cbz	w9, LBB1_2658
; %bb.2657:
	b	LBB1_2666
LBB1_2658:
	ldr	w9, [sp, #5436]
	cbz	w9, LBB1_2660
; %bb.2659:
	ldr	w9, [sp, #5448]
	b	LBB1_2661
LBB1_2660:
	ldr	w9, [sp, #5452]
LBB1_2661:
	str	w9, [sp, #5456]
	b	LBB1_2675
LBB1_2662:
	ldr	w9, [sp, #5444]
	cbz	w9, LBB1_2674
; %bb.2663:
	ldr	w9, [sp, #5432]
	ldr	w10, [sp, #5436]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2665
; %bb.2664:
	ldr	w9, [sp, #5452]
	str	w9, [sp, #5456]
	b	LBB1_2675
LBB1_2665:
	b	LBB1_2666
LBB1_2666:
	ldr	w9, [sp, #5452]
	lsl	w9, w9, #1
	ldr	w10, [sp, #5448]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2668
; %bb.2667:
	ldr	w9, [sp, #5448]
	str	w9, [sp, #5456]
	b	LBB1_2675
LBB1_2668:
	ldr	w9, [sp, #5448]
	lsl	w9, w9, #1
	ldr	w10, [sp, #5452]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2670
; %bb.2669:
	ldr	w9, [sp, #5452]
	str	w9, [sp, #5456]
	b	LBB1_2675
LBB1_2670:
	ldr	w9, [sp, #5452]
	ldr	w10, [sp, #5448]
	cmp	w9, w10
	b.hs	LBB1_2672
; %bb.2671:
	ldr	w9, [sp, #5452]
	b	LBB1_2673
LBB1_2672:
	ldr	w9, [sp, #5448]
LBB1_2673:
	str	w9, [sp, #5456]
	b	LBB1_2675
LBB1_2674:
	ldr	w9, [sp, #5448]
	str	w9, [sp, #5456]
LBB1_2675:                              ; %propagateFloat32NaN.exit158
	ldr	w9, [sp, #5456]
	str	w9, [sp, #5116]
	b	LBB1_2767
LBB1_2676:
	ldr	w9, [sp, #5088]
	ldr	w10, [sp, #5076]
	orr	w9, w9, w10
	cbnz	w9, LBB1_2678
; %bb.2677:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #5428]
	ldr	w9, [sp, #5428]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #5116]
	b	LBB1_2767
LBB1_2678:
	ldr	w9, [sp, #5096]
	str	w9, [sp, #5424]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #5420]
	str	wzr, [sp, #5416]
	ldr	w9, [sp, #5424]
	ldr	w10, [sp, #5420]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #5416]
	add	w9, w9, w10
	str	w9, [sp, #5116]
	b	LBB1_2767
LBB1_2679:
	ldr	w9, [sp, #5088]
	cmp	w9, #255
	b.ne	LBB1_2711
; %bb.2680:
	ldr	w9, [sp, #5076]
	cbz	w9, LBB1_2708
; %bb.2681:
	ldr	w9, [sp, #5112]
	ldr	w10, [sp, #5108]
	str	w9, [sp, #5388]
	str	w10, [sp, #5384]
	ldr	w9, [sp, #5388]
	str	w9, [sp, #5412]
	ldr	w9, [sp, #5412]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #5380]
	ldr	w9, [sp, #5388]
	str	w9, [sp, #5408]
	ldr	w9, [sp, #5408]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2683
; %bb.2682:
	ldr	w9, [sp, #5408]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2683:                              ; %float32_is_signaling_nan.exit157
	and	w9, w9, #0x1
	str	w9, [sp, #5376]
	ldr	w9, [sp, #5384]
	str	w9, [sp, #5404]
	ldr	w9, [sp, #5404]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #5372]
	ldr	w9, [sp, #5384]
	str	w9, [sp, #5400]
	ldr	w9, [sp, #5400]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2685
; %bb.2684:
	ldr	w9, [sp, #5400]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2685:                              ; %float32_is_signaling_nan.exit156
	and	w9, w9, #0x1
	str	w9, [sp, #5368]
	ldr	w9, [sp, #5388]
	orr	w9, w9, #0x400000
	str	w9, [sp, #5388]
	ldr	w9, [sp, #5384]
	orr	w9, w9, #0x400000
	str	w9, [sp, #5384]
	ldr	w9, [sp, #5376]
	ldr	w10, [sp, #5368]
	orr	w9, w9, w10
	cbz	w9, LBB1_2687
; %bb.2686:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #5396]
	ldr	w9, [sp, #5396]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2687:
	ldr	w9, [sp, #5376]
	cbz	w9, LBB1_2694
; %bb.2688:
	ldr	w9, [sp, #5368]
	cbz	w9, LBB1_2690
; %bb.2689:
	b	LBB1_2698
LBB1_2690:
	ldr	w9, [sp, #5372]
	cbz	w9, LBB1_2692
; %bb.2691:
	ldr	w9, [sp, #5384]
	b	LBB1_2693
LBB1_2692:
	ldr	w9, [sp, #5388]
LBB1_2693:
	str	w9, [sp, #5392]
	b	LBB1_2707
LBB1_2694:
	ldr	w9, [sp, #5380]
	cbz	w9, LBB1_2706
; %bb.2695:
	ldr	w9, [sp, #5368]
	ldr	w10, [sp, #5372]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2697
; %bb.2696:
	ldr	w9, [sp, #5388]
	str	w9, [sp, #5392]
	b	LBB1_2707
LBB1_2697:
	b	LBB1_2698
LBB1_2698:
	ldr	w9, [sp, #5388]
	lsl	w9, w9, #1
	ldr	w10, [sp, #5384]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2700
; %bb.2699:
	ldr	w9, [sp, #5384]
	str	w9, [sp, #5392]
	b	LBB1_2707
LBB1_2700:
	ldr	w9, [sp, #5384]
	lsl	w9, w9, #1
	ldr	w10, [sp, #5388]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2702
; %bb.2701:
	ldr	w9, [sp, #5388]
	str	w9, [sp, #5392]
	b	LBB1_2707
LBB1_2702:
	ldr	w9, [sp, #5388]
	ldr	w10, [sp, #5384]
	cmp	w9, w10
	b.hs	LBB1_2704
; %bb.2703:
	ldr	w9, [sp, #5388]
	b	LBB1_2705
LBB1_2704:
	ldr	w9, [sp, #5384]
LBB1_2705:
	str	w9, [sp, #5392]
	b	LBB1_2707
LBB1_2706:
	ldr	w9, [sp, #5384]
	str	w9, [sp, #5392]
LBB1_2707:                              ; %propagateFloat32NaN.exit155
	ldr	w9, [sp, #5392]
	str	w9, [sp, #5116]
	b	LBB1_2767
LBB1_2708:
	ldr	w9, [sp, #5092]
	ldr	w10, [sp, #5080]
	orr	w9, w9, w10
	cbnz	w9, LBB1_2710
; %bb.2709:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #5364]
	ldr	w9, [sp, #5364]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #5116]
	b	LBB1_2767
LBB1_2710:
	ldr	w9, [sp, #5096]
	str	w9, [sp, #5360]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #5356]
	str	wzr, [sp, #5352]
	ldr	w9, [sp, #5360]
	ldr	w10, [sp, #5356]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #5352]
	add	w9, w9, w10
	str	w9, [sp, #5116]
	b	LBB1_2767
LBB1_2711:
	ldr	w9, [sp, #5092]
	cbnz	w9, LBB1_2719
; %bb.2712:
	ldr	w9, [sp, #5080]
	cbnz	w9, LBB1_2714
; %bb.2713:
	ldr	w9, [sp, #5096]
	str	w9, [sp, #5348]
	str	wzr, [sp, #5344]
	str	wzr, [sp, #5340]
	ldr	w9, [sp, #5348]
	ldr	w10, [sp, #5344]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #5340]
	add	w9, w9, w10
	str	w9, [sp, #5116]
	b	LBB1_2767
LBB1_2714:
	ldr	w9, [sp, #5080]
	str	w9, [sp, #5328]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #996
	str	x9, [x8, #5128]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #984
	str	x9, [x8, #5120]
	ldr	w9, [sp, #5328]
	str	w9, [sp, #5336]
	str	wzr, [sp, #5332]
	ldr	w9, [sp, #5336]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_2716
; %bb.2715:
	ldr	w9, [sp, #5332]
	add	w9, w9, #16
	str	w9, [sp, #5332]
	ldr	w9, [sp, #5336]
	lsl	w9, w9, #16
	str	w9, [sp, #5336]
LBB1_2716:
	ldr	w9, [sp, #5336]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_2718
; %bb.2717:
	ldr	w9, [sp, #5332]
	add	w9, w9, #8
	str	w9, [sp, #5332]
	ldr	w9, [sp, #5336]
	lsl	w9, w9, #8
	str	w9, [sp, #5336]
LBB1_2718:                              ; %countLeadingZeros32.exit154
	ldr	w9, [sp, #5336]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #5332]
	add	w9, w10, w9
	str	w9, [sp, #5332]
	ldr	w9, [sp, #5332]
	sub	w9, w9, #8
	str	w9, [sp, #5308]
	ldr	w9, [sp, #5328]
	ldr	w10, [sp, #5308]
	lsl	w9, w9, w10
	ldr	x10, [x8, #5120]
	str	w9, [x10]
	ldr	w9, [sp, #5308]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #5128]
	str	w9, [x10]
LBB1_2719:
	ldr	w9, [sp, #5088]
	cbnz	w9, LBB1_2727
; %bb.2720:
	ldr	w9, [sp, #5076]
	cbnz	w9, LBB1_2722
; %bb.2721:
	ldr	w9, [sp, #5096]
	str	w9, [sp, #5304]
	str	wzr, [sp, #5300]
	str	wzr, [sp, #5296]
	ldr	w9, [sp, #5304]
	ldr	w10, [sp, #5300]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #5296]
	add	w9, w9, w10
	str	w9, [sp, #5116]
	b	LBB1_2767
LBB1_2722:
	ldr	w9, [sp, #5076]
	str	w9, [sp, #5284]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #992
	str	x9, [x8, #5080]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #980
	str	x9, [x8, #5072]
	ldr	w9, [sp, #5284]
	str	w9, [sp, #5292]
	str	wzr, [sp, #5288]
	ldr	w9, [sp, #5292]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_2724
; %bb.2723:
	ldr	w9, [sp, #5288]
	add	w9, w9, #16
	str	w9, [sp, #5288]
	ldr	w9, [sp, #5292]
	lsl	w9, w9, #16
	str	w9, [sp, #5292]
LBB1_2724:
	ldr	w9, [sp, #5292]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_2726
; %bb.2725:
	ldr	w9, [sp, #5288]
	add	w9, w9, #8
	str	w9, [sp, #5288]
	ldr	w9, [sp, #5292]
	lsl	w9, w9, #8
	str	w9, [sp, #5292]
LBB1_2726:                              ; %countLeadingZeros32.exit153
	ldr	w9, [sp, #5292]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #5288]
	add	w9, w10, w9
	str	w9, [sp, #5288]
	ldr	w9, [sp, #5288]
	sub	w9, w9, #8
	str	w9, [sp, #5260]
	ldr	w9, [sp, #5284]
	ldr	w10, [sp, #5260]
	lsl	w9, w9, w10
	ldr	x10, [x8, #5072]
	str	w9, [x10]
	ldr	w9, [sp, #5260]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #5080]
	str	w9, [x10]
LBB1_2727:
	ldr	w9, [sp, #5092]
	ldr	w10, [sp, #5088]
	add	w9, w9, w10
	sub	w9, w9, #127
	str	w9, [sp, #5084]
	ldr	w9, [sp, #5080]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #7
	str	w9, [sp, #5080]
	ldr	w9, [sp, #5076]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #8
	str	w9, [sp, #5076]
	ldr	w9, [sp, #5080]
	ldr	w10, [sp, #5076]
	str	w9, [sp, #5256]
	str	w10, [sp, #5252]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #976
	str	x9, [x8, #5048]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #972
	str	x9, [x8, #5040]
	ldr	w9, [sp, #5256]
	strh	w9, [sp, #5228]
	ldr	w9, [sp, #5256]
	lsr	w9, w9, #16
	strh	w9, [sp, #5230]
	ldr	w9, [sp, #5252]
	strh	w9, [sp, #5224]
	ldr	w9, [sp, #5252]
	lsr	w9, w9, #16
	strh	w9, [sp, #5226]
	ldrh	w9, [sp, #5228]
	ldrh	w10, [sp, #5224]
	mul	w9, w9, w10
	str	w9, [sp, #5208]
	ldrh	w9, [sp, #5228]
	ldrh	w10, [sp, #5226]
	mul	w9, w9, w10
	str	w9, [sp, #5216]
	ldrh	w9, [sp, #5230]
	ldrh	w10, [sp, #5224]
	mul	w9, w9, w10
	str	w9, [sp, #5212]
	ldrh	w9, [sp, #5230]
	ldrh	w10, [sp, #5226]
	mul	w9, w9, w10
	str	w9, [sp, #5220]
	ldr	w9, [sp, #5212]
	ldr	w10, [sp, #5216]
	add	w9, w10, w9
	str	w9, [sp, #5216]
	ldr	w9, [sp, #5216]
	ldr	w10, [sp, #5212]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #5216]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #5220]
	add	w9, w10, w9
	str	w9, [sp, #5220]
	ldr	w9, [sp, #5216]
	lsl	w9, w9, #16
	str	w9, [sp, #5216]
	ldr	w9, [sp, #5216]
	ldr	w10, [sp, #5208]
	add	w9, w10, w9
	str	w9, [sp, #5208]
	ldr	w9, [sp, #5208]
	ldr	w10, [sp, #5216]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #5220]
	add	w9, w10, w9
	str	w9, [sp, #5220]
	ldr	w9, [sp, #5208]
	ldr	x10, [x8, #5040]
	str	w9, [x10]
	ldr	w9, [sp, #5220]
	ldr	x10, [x8, #5048]
	str	w9, [x10]
	ldr	w9, [sp, #5068]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	ldr	w10, [sp, #5072]
	orr	w9, w10, w9
	str	w9, [sp, #5072]
	ldr	w9, [sp, #5072]
	cmp	wzr, w9, lsl #1
	b.gt	LBB1_2729
; %bb.2728:
	ldr	w9, [sp, #5072]
	lsl	w9, w9, #1
	str	w9, [sp, #5072]
	ldr	w9, [sp, #5084]
	sub	w9, w9, #1
	str	w9, [sp, #5084]
LBB1_2729:
	ldr	w9, [sp, #5096]
	ldr	w10, [sp, #5084]
	ldr	w11, [sp, #5072]
	str	w9, [sp, #5148]
	str	w10, [sp, #5144]
	str	w11, [sp, #5140]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #5136]
	ldr	w9, [sp, #5136]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #5132]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #5128]
	ldr	w9, [sp, #5132]
	cbnz	w9, LBB1_2741
; %bb.2730:
	ldr	w9, [sp, #5136]
	cmp	w9, #1
	b.ne	LBB1_2732
; %bb.2731:
	str	wzr, [sp, #5128]
	b	LBB1_2740
LBB1_2732:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #5128]
	ldr	w9, [sp, #5148]
	cbz	w9, LBB1_2736
; %bb.2733:
	ldr	w9, [sp, #5136]
	cmp	w9, #3
	b.ne	LBB1_2735
; %bb.2734:
	str	wzr, [sp, #5128]
LBB1_2735:
	b	LBB1_2739
LBB1_2736:
	ldr	w9, [sp, #5136]
	cmp	w9, #2
	b.ne	LBB1_2738
; %bb.2737:
	str	wzr, [sp, #5128]
LBB1_2738:
	b	LBB1_2739
LBB1_2739:
	b	LBB1_2740
LBB1_2740:
	b	LBB1_2741
LBB1_2741:
	ldr	w9, [sp, #5140]
	and	w9, w9, #0x7f
	str	w9, [sp, #5124]
	ldr	w9, [sp, #5144]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_2761
; %bb.2742:
	ldr	w9, [sp, #5144]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_2745
; %bb.2743:
	ldr	w9, [sp, #5144]
	cmp	w9, #253
	b.ne	LBB1_2746
; %bb.2744:
	ldr	w9, [sp, #5140]
	ldr	w10, [sp, #5128]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_2746
LBB1_2745:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #5204]
	ldr	w9, [sp, #5204]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #5148]
	str	w9, [sp, #5200]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #5196]
	str	wzr, [sp, #5192]
	ldr	w9, [sp, #5200]
	ldr	w10, [sp, #5196]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #5192]
	add	w9, w9, w10
	ldr	w10, [sp, #5128]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #5152]
	b	LBB1_2766
LBB1_2746:
	ldr	w9, [sp, #5144]
	tbz	w9, #31, LBB1_2760
; %bb.2747:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_2750
; %bb.2748:
	ldr	w10, [sp, #5144]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_2750
; %bb.2749:
	ldr	w9, [sp, #5140]
	ldr	w10, [sp, #5128]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_2750:
	and	w9, w9, #0x1
	str	w9, [sp, #5120]
	ldr	w9, [sp, #5140]
	ldr	w10, [sp, #5144]
	neg	w10, w10
	str	w9, [sp, #5188]
	str	w10, [sp, #5184]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #1044
	str	x9, [x8, #4984]
	ldr	w9, [sp, #5184]
	cbnz	w9, LBB1_2752
; %bb.2751:
	ldr	w9, [sp, #5188]
	str	w9, [sp, #5172]
	b	LBB1_2756
LBB1_2752:
	ldr	w9, [sp, #5184]
	cmp	w9, #32
	b.ge	LBB1_2754
; %bb.2753:
	ldr	w9, [sp, #5188]
	ldr	w10, [sp, #5184]
	lsr	w9, w9, w10
	ldr	w10, [sp, #5188]
	ldr	w11, [sp, #5184]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #5172]
	b	LBB1_2755
LBB1_2754:
	ldr	w9, [sp, #5188]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #5172]
LBB1_2755:
	b	LBB1_2756
LBB1_2756:                              ; %shift32RightJamming.exit152
	ldr	w9, [sp, #5172]
	ldr	x10, [x8, #4984]
	str	w9, [x10]
	str	wzr, [sp, #5144]
	ldr	w9, [sp, #5140]
	and	w9, w9, #0x7f
	str	w9, [sp, #5124]
	ldr	w9, [sp, #5120]
	cbz	w9, LBB1_2759
; %bb.2757:
	ldr	w9, [sp, #5124]
	cbz	w9, LBB1_2759
; %bb.2758:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #5168]
	ldr	w9, [sp, #5168]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2759:
	b	LBB1_2760
LBB1_2760:
	b	LBB1_2761
LBB1_2761:
	ldr	w9, [sp, #5124]
	cbz	w9, LBB1_2763
; %bb.2762:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2763:
	ldr	w9, [sp, #5140]
	ldr	w10, [sp, #5128]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #5140]
	ldr	w9, [sp, #5124]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #5132]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #5140]
	and	w9, w10, w9
	str	w9, [sp, #5140]
	ldr	w9, [sp, #5140]
	cbnz	w9, LBB1_2765
; %bb.2764:
	str	wzr, [sp, #5144]
LBB1_2765:
	ldr	w9, [sp, #5148]
	ldr	w10, [sp, #5144]
	ldr	w11, [sp, #5140]
	str	w9, [sp, #5164]
	str	w10, [sp, #5160]
	str	w11, [sp, #5156]
	ldr	w9, [sp, #5164]
	ldr	w10, [sp, #5160]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #5156]
	add	w9, w9, w10
	str	w9, [sp, #5152]
LBB1_2766:                              ; %roundAndPackFloat32.exit151
	ldr	w9, [sp, #5152]
	str	w9, [sp, #5116]
LBB1_2767:                              ; %float32_mul.exit150
	ldr	w9, [sp, #5116]
	fmov	s0, w9
	str	s0, [sp, #20]
	ldr	s0, [sp, #20]
	ldr	s1, [sp, #48]
	fmov	w9, s1
	str	w9, [sp, #4392]
	mov	w9, #1129447424                 ; =0x43520000
	str	w9, [sp, #4388]
	ldr	w9, [sp, #4392]
	str	w9, [sp, #5064]
	ldr	w9, [sp, #5064]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #4360]
	ldr	w9, [sp, #4392]
	str	w9, [sp, #5060]
	ldr	w9, [sp, #5060]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #4372]
	ldr	w9, [sp, #4392]
	str	w9, [sp, #5056]
	ldr	w9, [sp, #5056]
	lsr	w9, w9, #31
	str	w9, [sp, #4384]
	ldr	w9, [sp, #4388]
	str	w9, [sp, #5052]
	ldr	w9, [sp, #5052]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #4356]
	ldr	w9, [sp, #4388]
	str	w9, [sp, #5048]
	ldr	w9, [sp, #5048]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #4368]
	ldr	w9, [sp, #4388]
	str	w9, [sp, #5044]
	ldr	w9, [sp, #5044]
	lsr	w9, w9, #31
	str	w9, [sp, #4380]
	ldr	w9, [sp, #4384]
	ldr	w10, [sp, #4380]
	eor	w9, w9, w10
	str	w9, [sp, #4376]
	ldr	w9, [sp, #4372]
	cmp	w9, #255
	b.ne	LBB1_2827
; %bb.2768:
	ldr	w9, [sp, #4360]
	cbz	w9, LBB1_2796
; %bb.2769:
	ldr	w9, [sp, #4392]
	ldr	w10, [sp, #4388]
	str	w9, [sp, #5016]
	str	w10, [sp, #5012]
	ldr	w9, [sp, #5016]
	str	w9, [sp, #5040]
	ldr	w9, [sp, #5040]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #5008]
	ldr	w9, [sp, #5016]
	str	w9, [sp, #5036]
	ldr	w9, [sp, #5036]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2771
; %bb.2770:
	ldr	w9, [sp, #5036]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2771:                              ; %float32_is_signaling_nan.exit149
	and	w9, w9, #0x1
	str	w9, [sp, #5004]
	ldr	w9, [sp, #5012]
	str	w9, [sp, #5032]
	ldr	w9, [sp, #5032]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #5000]
	ldr	w9, [sp, #5012]
	str	w9, [sp, #5028]
	ldr	w9, [sp, #5028]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2773
; %bb.2772:
	ldr	w9, [sp, #5028]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2773:                              ; %float32_is_signaling_nan.exit148
	and	w9, w9, #0x1
	str	w9, [sp, #4996]
	ldr	w9, [sp, #5016]
	orr	w9, w9, #0x400000
	str	w9, [sp, #5016]
	ldr	w9, [sp, #5012]
	orr	w9, w9, #0x400000
	str	w9, [sp, #5012]
	ldr	w9, [sp, #5004]
	ldr	w10, [sp, #4996]
	orr	w9, w9, w10
	cbz	w9, LBB1_2775
; %bb.2774:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #5024]
	ldr	w9, [sp, #5024]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2775:
	ldr	w9, [sp, #5004]
	cbz	w9, LBB1_2782
; %bb.2776:
	ldr	w9, [sp, #4996]
	cbz	w9, LBB1_2778
; %bb.2777:
	b	LBB1_2786
LBB1_2778:
	ldr	w9, [sp, #5000]
	cbz	w9, LBB1_2780
; %bb.2779:
	ldr	w9, [sp, #5012]
	b	LBB1_2781
LBB1_2780:
	ldr	w9, [sp, #5016]
LBB1_2781:
	str	w9, [sp, #5020]
	b	LBB1_2795
LBB1_2782:
	ldr	w9, [sp, #5008]
	cbz	w9, LBB1_2794
; %bb.2783:
	ldr	w9, [sp, #4996]
	ldr	w10, [sp, #5000]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2785
; %bb.2784:
	ldr	w9, [sp, #5016]
	str	w9, [sp, #5020]
	b	LBB1_2795
LBB1_2785:
	b	LBB1_2786
LBB1_2786:
	ldr	w9, [sp, #5016]
	lsl	w9, w9, #1
	ldr	w10, [sp, #5012]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2788
; %bb.2787:
	ldr	w9, [sp, #5012]
	str	w9, [sp, #5020]
	b	LBB1_2795
LBB1_2788:
	ldr	w9, [sp, #5012]
	lsl	w9, w9, #1
	ldr	w10, [sp, #5016]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2790
; %bb.2789:
	ldr	w9, [sp, #5016]
	str	w9, [sp, #5020]
	b	LBB1_2795
LBB1_2790:
	ldr	w9, [sp, #5016]
	ldr	w10, [sp, #5012]
	cmp	w9, w10
	b.hs	LBB1_2792
; %bb.2791:
	ldr	w9, [sp, #5016]
	b	LBB1_2793
LBB1_2792:
	ldr	w9, [sp, #5012]
LBB1_2793:
	str	w9, [sp, #5020]
	b	LBB1_2795
LBB1_2794:
	ldr	w9, [sp, #5012]
	str	w9, [sp, #5020]
LBB1_2795:                              ; %propagateFloat32NaN.exit147
	ldr	w9, [sp, #5020]
	str	w9, [sp, #4396]
	b	LBB1_2932
LBB1_2796:
	ldr	w9, [sp, #4368]
	cmp	w9, #255
	b.ne	LBB1_2826
; %bb.2797:
	ldr	w9, [sp, #4356]
	cbz	w9, LBB1_2825
; %bb.2798:
	ldr	w9, [sp, #4392]
	ldr	w10, [sp, #4388]
	str	w9, [sp, #4968]
	str	w10, [sp, #4964]
	ldr	w9, [sp, #4968]
	str	w9, [sp, #4992]
	ldr	w9, [sp, #4992]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #4960]
	ldr	w9, [sp, #4968]
	str	w9, [sp, #4988]
	ldr	w9, [sp, #4988]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2800
; %bb.2799:
	ldr	w9, [sp, #4988]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2800:                              ; %float32_is_signaling_nan.exit146
	and	w9, w9, #0x1
	str	w9, [sp, #4956]
	ldr	w9, [sp, #4964]
	str	w9, [sp, #4984]
	ldr	w9, [sp, #4984]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #4952]
	ldr	w9, [sp, #4964]
	str	w9, [sp, #4980]
	ldr	w9, [sp, #4980]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2802
; %bb.2801:
	ldr	w9, [sp, #4980]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2802:                              ; %float32_is_signaling_nan.exit145
	and	w9, w9, #0x1
	str	w9, [sp, #4948]
	ldr	w9, [sp, #4968]
	orr	w9, w9, #0x400000
	str	w9, [sp, #4968]
	ldr	w9, [sp, #4964]
	orr	w9, w9, #0x400000
	str	w9, [sp, #4964]
	ldr	w9, [sp, #4956]
	ldr	w10, [sp, #4948]
	orr	w9, w9, w10
	cbz	w9, LBB1_2804
; %bb.2803:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #4976]
	ldr	w9, [sp, #4976]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2804:
	ldr	w9, [sp, #4956]
	cbz	w9, LBB1_2811
; %bb.2805:
	ldr	w9, [sp, #4948]
	cbz	w9, LBB1_2807
; %bb.2806:
	b	LBB1_2815
LBB1_2807:
	ldr	w9, [sp, #4952]
	cbz	w9, LBB1_2809
; %bb.2808:
	ldr	w9, [sp, #4964]
	b	LBB1_2810
LBB1_2809:
	ldr	w9, [sp, #4968]
LBB1_2810:
	str	w9, [sp, #4972]
	b	LBB1_2824
LBB1_2811:
	ldr	w9, [sp, #4960]
	cbz	w9, LBB1_2823
; %bb.2812:
	ldr	w9, [sp, #4948]
	ldr	w10, [sp, #4952]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2814
; %bb.2813:
	ldr	w9, [sp, #4968]
	str	w9, [sp, #4972]
	b	LBB1_2824
LBB1_2814:
	b	LBB1_2815
LBB1_2815:
	ldr	w9, [sp, #4968]
	lsl	w9, w9, #1
	ldr	w10, [sp, #4964]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2817
; %bb.2816:
	ldr	w9, [sp, #4964]
	str	w9, [sp, #4972]
	b	LBB1_2824
LBB1_2817:
	ldr	w9, [sp, #4964]
	lsl	w9, w9, #1
	ldr	w10, [sp, #4968]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2819
; %bb.2818:
	ldr	w9, [sp, #4968]
	str	w9, [sp, #4972]
	b	LBB1_2824
LBB1_2819:
	ldr	w9, [sp, #4968]
	ldr	w10, [sp, #4964]
	cmp	w9, w10
	b.hs	LBB1_2821
; %bb.2820:
	ldr	w9, [sp, #4968]
	b	LBB1_2822
LBB1_2821:
	ldr	w9, [sp, #4964]
LBB1_2822:
	str	w9, [sp, #4972]
	b	LBB1_2824
LBB1_2823:
	ldr	w9, [sp, #4964]
	str	w9, [sp, #4972]
LBB1_2824:                              ; %propagateFloat32NaN.exit144
	ldr	w9, [sp, #4972]
	str	w9, [sp, #4396]
	b	LBB1_2932
LBB1_2825:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #4944]
	ldr	w9, [sp, #4944]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #4396]
	b	LBB1_2932
LBB1_2826:
	ldr	w9, [sp, #4376]
	str	w9, [sp, #4940]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #4936]
	str	wzr, [sp, #4932]
	ldr	w9, [sp, #4940]
	ldr	w10, [sp, #4936]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #4932]
	add	w9, w9, w10
	str	w9, [sp, #4396]
	b	LBB1_2932
LBB1_2827:
	ldr	w9, [sp, #4368]
	cmp	w9, #255
	b.ne	LBB1_2857
; %bb.2828:
	ldr	w9, [sp, #4356]
	cbz	w9, LBB1_2856
; %bb.2829:
	ldr	w9, [sp, #4392]
	ldr	w10, [sp, #4388]
	str	w9, [sp, #4904]
	str	w10, [sp, #4900]
	ldr	w9, [sp, #4904]
	str	w9, [sp, #4928]
	ldr	w9, [sp, #4928]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #4896]
	ldr	w9, [sp, #4904]
	str	w9, [sp, #4924]
	ldr	w9, [sp, #4924]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2831
; %bb.2830:
	ldr	w9, [sp, #4924]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2831:                              ; %float32_is_signaling_nan.exit143
	and	w9, w9, #0x1
	str	w9, [sp, #4892]
	ldr	w9, [sp, #4900]
	str	w9, [sp, #4920]
	ldr	w9, [sp, #4920]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #4888]
	ldr	w9, [sp, #4900]
	str	w9, [sp, #4916]
	ldr	w9, [sp, #4916]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2833
; %bb.2832:
	ldr	w9, [sp, #4916]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2833:                              ; %float32_is_signaling_nan.exit142
	and	w9, w9, #0x1
	str	w9, [sp, #4884]
	ldr	w9, [sp, #4904]
	orr	w9, w9, #0x400000
	str	w9, [sp, #4904]
	ldr	w9, [sp, #4900]
	orr	w9, w9, #0x400000
	str	w9, [sp, #4900]
	ldr	w9, [sp, #4892]
	ldr	w10, [sp, #4884]
	orr	w9, w9, w10
	cbz	w9, LBB1_2835
; %bb.2834:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #4912]
	ldr	w9, [sp, #4912]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2835:
	ldr	w9, [sp, #4892]
	cbz	w9, LBB1_2842
; %bb.2836:
	ldr	w9, [sp, #4884]
	cbz	w9, LBB1_2838
; %bb.2837:
	b	LBB1_2846
LBB1_2838:
	ldr	w9, [sp, #4888]
	cbz	w9, LBB1_2840
; %bb.2839:
	ldr	w9, [sp, #4900]
	b	LBB1_2841
LBB1_2840:
	ldr	w9, [sp, #4904]
LBB1_2841:
	str	w9, [sp, #4908]
	b	LBB1_2855
LBB1_2842:
	ldr	w9, [sp, #4896]
	cbz	w9, LBB1_2854
; %bb.2843:
	ldr	w9, [sp, #4884]
	ldr	w10, [sp, #4888]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2845
; %bb.2844:
	ldr	w9, [sp, #4904]
	str	w9, [sp, #4908]
	b	LBB1_2855
LBB1_2845:
	b	LBB1_2846
LBB1_2846:
	ldr	w9, [sp, #4904]
	lsl	w9, w9, #1
	ldr	w10, [sp, #4900]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2848
; %bb.2847:
	ldr	w9, [sp, #4900]
	str	w9, [sp, #4908]
	b	LBB1_2855
LBB1_2848:
	ldr	w9, [sp, #4900]
	lsl	w9, w9, #1
	ldr	w10, [sp, #4904]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2850
; %bb.2849:
	ldr	w9, [sp, #4904]
	str	w9, [sp, #4908]
	b	LBB1_2855
LBB1_2850:
	ldr	w9, [sp, #4904]
	ldr	w10, [sp, #4900]
	cmp	w9, w10
	b.hs	LBB1_2852
; %bb.2851:
	ldr	w9, [sp, #4904]
	b	LBB1_2853
LBB1_2852:
	ldr	w9, [sp, #4900]
LBB1_2853:
	str	w9, [sp, #4908]
	b	LBB1_2855
LBB1_2854:
	ldr	w9, [sp, #4900]
	str	w9, [sp, #4908]
LBB1_2855:                              ; %propagateFloat32NaN.exit141
	ldr	w9, [sp, #4908]
	str	w9, [sp, #4396]
	b	LBB1_2932
LBB1_2856:
	ldr	w9, [sp, #4376]
	str	w9, [sp, #4880]
	str	wzr, [sp, #4876]
	str	wzr, [sp, #4872]
	ldr	w9, [sp, #4880]
	ldr	w10, [sp, #4876]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #4872]
	add	w9, w9, w10
	str	w9, [sp, #4396]
	b	LBB1_2932
LBB1_2857:
	ldr	w9, [sp, #4368]
	cbnz	w9, LBB1_2867
; %bb.2858:
	ldr	w9, [sp, #4356]
	cbnz	w9, LBB1_2862
; %bb.2859:
	ldr	w9, [sp, #4372]
	ldr	w10, [sp, #4360]
	orr	w9, w9, w10
	cbnz	w9, LBB1_2861
; %bb.2860:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #4868]
	ldr	w9, [sp, #4868]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #4396]
	b	LBB1_2932
LBB1_2861:
	mov	w9, #8                          ; =0x8
	str	w9, [sp, #4864]
	ldr	w9, [sp, #4864]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #4376]
	str	w9, [sp, #4860]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #4856]
	str	wzr, [sp, #4852]
	ldr	w9, [sp, #4860]
	ldr	w10, [sp, #4856]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #4852]
	add	w9, w9, w10
	str	w9, [sp, #4396]
	b	LBB1_2932
LBB1_2862:
	ldr	w9, [sp, #4356]
	str	w9, [sp, #4840]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #272
	str	x9, [x8, #4640]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #260
	str	x9, [x8, #4632]
	ldr	w9, [sp, #4840]
	str	w9, [sp, #4848]
	str	wzr, [sp, #4844]
	ldr	w9, [sp, #4848]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_2864
; %bb.2863:
	ldr	w9, [sp, #4844]
	add	w9, w9, #16
	str	w9, [sp, #4844]
	ldr	w9, [sp, #4848]
	lsl	w9, w9, #16
	str	w9, [sp, #4848]
LBB1_2864:
	ldr	w9, [sp, #4848]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_2866
; %bb.2865:
	ldr	w9, [sp, #4844]
	add	w9, w9, #8
	str	w9, [sp, #4844]
	ldr	w9, [sp, #4848]
	lsl	w9, w9, #8
	str	w9, [sp, #4848]
LBB1_2866:                              ; %countLeadingZeros32.exit140
	ldr	w9, [sp, #4848]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #4844]
	add	w9, w10, w9
	str	w9, [sp, #4844]
	ldr	w9, [sp, #4844]
	sub	w9, w9, #8
	str	w9, [sp, #4820]
	ldr	w9, [sp, #4840]
	ldr	w10, [sp, #4820]
	lsl	w9, w9, w10
	ldr	x10, [x8, #4632]
	str	w9, [x10]
	ldr	w9, [sp, #4820]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #4640]
	str	w9, [x10]
LBB1_2867:
	ldr	w9, [sp, #4372]
	cbnz	w9, LBB1_2875
; %bb.2868:
	ldr	w9, [sp, #4360]
	cbnz	w9, LBB1_2870
; %bb.2869:
	ldr	w9, [sp, #4376]
	str	w9, [sp, #4816]
	str	wzr, [sp, #4812]
	str	wzr, [sp, #4808]
	ldr	w9, [sp, #4816]
	ldr	w10, [sp, #4812]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #4808]
	add	w9, w9, w10
	str	w9, [sp, #4396]
	b	LBB1_2932
LBB1_2870:
	ldr	w9, [sp, #4360]
	str	w9, [sp, #4796]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #276
	str	x9, [x8, #4592]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #264
	str	x9, [x8, #4584]
	ldr	w9, [sp, #4796]
	str	w9, [sp, #4804]
	str	wzr, [sp, #4800]
	ldr	w9, [sp, #4804]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_2872
; %bb.2871:
	ldr	w9, [sp, #4800]
	add	w9, w9, #16
	str	w9, [sp, #4800]
	ldr	w9, [sp, #4804]
	lsl	w9, w9, #16
	str	w9, [sp, #4804]
LBB1_2872:
	ldr	w9, [sp, #4804]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_2874
; %bb.2873:
	ldr	w9, [sp, #4800]
	add	w9, w9, #8
	str	w9, [sp, #4800]
	ldr	w9, [sp, #4804]
	lsl	w9, w9, #8
	str	w9, [sp, #4804]
LBB1_2874:                              ; %countLeadingZeros32.exit139
	ldr	w9, [sp, #4804]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #4800]
	add	w9, w10, w9
	str	w9, [sp, #4800]
	ldr	w9, [sp, #4800]
	sub	w9, w9, #8
	str	w9, [sp, #4772]
	ldr	w9, [sp, #4796]
	ldr	w10, [sp, #4772]
	lsl	w9, w9, w10
	ldr	x10, [x8, #4584]
	str	w9, [x10]
	ldr	w9, [sp, #4772]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #4592]
	str	w9, [x10]
LBB1_2875:
	ldr	w9, [sp, #4372]
	ldr	w10, [sp, #4368]
	sub	w9, w9, w10
	add	w9, w9, #125
	str	w9, [sp, #4364]
	ldr	w9, [sp, #4360]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #7
	str	w9, [sp, #4360]
	ldr	w9, [sp, #4356]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #8
	str	w9, [sp, #4356]
	ldr	w9, [sp, #4356]
	ldr	w10, [sp, #4360]
	ldr	w11, [sp, #4360]
	add	w10, w10, w11
	cmp	w9, w10
	b.hi	LBB1_2877
; %bb.2876:
	ldr	w9, [sp, #4360]
	lsr	w9, w9, #1
	str	w9, [sp, #4360]
	ldr	w9, [sp, #4364]
	add	w9, w9, #1
	str	w9, [sp, #4364]
LBB1_2877:
	ldr	w9, [sp, #4360]
	ldr	w10, [sp, #4356]
	str	w9, [sp, #4644]
	str	wzr, [sp, #4640]
	str	w10, [sp, #4636]
	ldr	w9, [sp, #4636]
	ldr	w10, [sp, #4644]
	cmp	w9, w10
	b.hi	LBB1_2879
; %bb.2878:
	mov	w9, #-1                         ; =0xffffffff
	str	w9, [sp, #4648]
	b	LBB1_2889
LBB1_2879:
	ldr	w9, [sp, #4636]
	lsr	w9, w9, #16
	str	w9, [sp, #4632]
	ldr	w9, [sp, #4632]
	lsl	w9, w9, #16
	ldr	w10, [sp, #4644]
	cmp	w9, w10
	b.hi	LBB1_2881
; %bb.2880:
	mov	w9, #-65536                     ; =0xffff0000
	b	LBB1_2882
LBB1_2881:
	ldr	w9, [sp, #4644]
	ldr	w10, [sp, #4632]
	udiv	w9, w9, w10
	lsl	w9, w9, #16
LBB1_2882:
	str	w9, [sp, #4608]
	ldr	w9, [sp, #4636]
	ldr	w10, [sp, #4608]
	str	w9, [sp, #4768]
	str	w10, [sp, #4764]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #520
	str	x9, [x8, #4560]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #516
	str	x9, [x8, #4552]
	ldr	w9, [sp, #4768]
	strh	w9, [sp, #4740]
	ldr	w9, [sp, #4768]
	lsr	w9, w9, #16
	strh	w9, [sp, #4742]
	ldr	w9, [sp, #4764]
	strh	w9, [sp, #4736]
	ldr	w9, [sp, #4764]
	lsr	w9, w9, #16
	strh	w9, [sp, #4738]
	ldrh	w9, [sp, #4740]
	ldrh	w10, [sp, #4736]
	mul	w9, w9, w10
	str	w9, [sp, #4720]
	ldrh	w9, [sp, #4740]
	ldrh	w10, [sp, #4738]
	mul	w9, w9, w10
	str	w9, [sp, #4728]
	ldrh	w9, [sp, #4742]
	ldrh	w10, [sp, #4736]
	mul	w9, w9, w10
	str	w9, [sp, #4724]
	ldrh	w9, [sp, #4742]
	ldrh	w10, [sp, #4738]
	mul	w9, w9, w10
	str	w9, [sp, #4732]
	ldr	w9, [sp, #4724]
	ldr	w10, [sp, #4728]
	add	w9, w10, w9
	str	w9, [sp, #4728]
	ldr	w9, [sp, #4728]
	ldr	w10, [sp, #4724]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #4728]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #4732]
	add	w9, w10, w9
	str	w9, [sp, #4732]
	ldr	w9, [sp, #4728]
	lsl	w9, w9, #16
	str	w9, [sp, #4728]
	ldr	w9, [sp, #4728]
	ldr	w10, [sp, #4720]
	add	w9, w10, w9
	str	w9, [sp, #4720]
	ldr	w9, [sp, #4720]
	ldr	w10, [sp, #4728]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #4732]
	add	w9, w10, w9
	str	w9, [sp, #4732]
	ldr	w9, [sp, #4720]
	ldr	x10, [x8, #4552]
	str	w9, [x10]
	ldr	w9, [sp, #4732]
	ldr	x10, [x8, #4560]
	str	w9, [x10]
	ldr	w9, [sp, #4644]
	ldr	w10, [sp, #4640]
	ldr	w11, [sp, #4616]
	ldr	w12, [sp, #4612]
	str	w9, [sp, #4716]
	str	w10, [sp, #4712]
	str	w11, [sp, #4708]
	str	w12, [sp, #4704]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #528
	str	x9, [x8, #4504]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #524
	str	x9, [x8, #4496]
	ldr	w9, [sp, #4712]
	ldr	w10, [sp, #4704]
	sub	w9, w9, w10
	ldr	x10, [x8, #4496]
	str	w9, [x10]
	ldr	w9, [sp, #4716]
	ldr	w10, [sp, #4708]
	sub	w9, w9, w10
	ldr	w10, [sp, #4712]
	ldr	w11, [sp, #4704]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	sub	w9, w9, w10
	ldr	x10, [x8, #4504]
	str	w9, [x10]
LBB1_2883:                              ; =>This Inner Loop Header: Depth=1
	ldr	w9, [sp, #4624]
	tbz	w9, #31, LBB1_2885
; %bb.2884:                             ;   in Loop: Header=BB1_2883 Depth=1
	ldr	w9, [sp, #4608]
	sub	w9, w9, #16, lsl #12            ; =65536
	str	w9, [sp, #4608]
	ldr	w9, [sp, #4636]
	lsl	w9, w9, #16
	str	w9, [sp, #4628]
	ldr	w9, [sp, #4624]
	ldr	w10, [sp, #4620]
	ldr	w11, [sp, #4632]
	ldr	w12, [sp, #4628]
	str	w9, [sp, #4684]
	str	w10, [sp, #4680]
	str	w11, [sp, #4676]
	str	w12, [sp, #4672]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #528
	str	x9, [x8, #4472]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #524
	str	x9, [x8, #4464]
	ldr	w9, [sp, #4680]
	ldr	w10, [sp, #4672]
	add	w9, w9, w10
	str	w9, [sp, #4652]
	ldr	w9, [sp, #4652]
	ldr	x10, [x8, #4464]
	str	w9, [x10]
	ldr	w9, [sp, #4684]
	ldr	w10, [sp, #4676]
	add	w9, w9, w10
	ldr	w10, [sp, #4652]
	ldr	w11, [sp, #4680]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	add	w9, w9, w10
	ldr	x10, [x8, #4472]
	str	w9, [x10]
	b	LBB1_2883
LBB1_2885:
	ldr	w9, [sp, #4624]
	ldr	w10, [sp, #4620]
	lsr	w10, w10, #16
	orr	w9, w10, w9, lsl #16
	str	w9, [sp, #4624]
	ldr	w9, [sp, #4632]
	lsl	w9, w9, #16
	ldr	w10, [sp, #4624]
	cmp	w9, w10
	b.hi	LBB1_2887
; %bb.2886:
	mov	w9, #65535                      ; =0xffff
	b	LBB1_2888
LBB1_2887:
	ldr	w9, [sp, #4624]
	ldr	w10, [sp, #4632]
	udiv	w9, w9, w10
LBB1_2888:
	ldr	w10, [sp, #4608]
	orr	w9, w10, w9
	str	w9, [sp, #4608]
	ldr	w9, [sp, #4608]
	str	w9, [sp, #4648]
LBB1_2889:                              ; %estimateDiv64To32.exit138
	ldr	w9, [sp, #4648]
	str	w9, [sp, #4352]
	ldr	w9, [sp, #4352]
	and	w9, w9, #0x3f
	cmp	w9, #2
	b.hi	LBB1_2894
; %bb.2890:
	ldr	w9, [sp, #4356]
	ldr	w10, [sp, #4352]
	str	w9, [sp, #4604]
	str	w10, [sp, #4600]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #244
	str	x9, [x8, #4400]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #240
	str	x9, [x8, #4392]
	ldr	w9, [sp, #4604]
	strh	w9, [sp, #4580]
	ldr	w9, [sp, #4604]
	lsr	w9, w9, #16
	strh	w9, [sp, #4582]
	ldr	w9, [sp, #4600]
	strh	w9, [sp, #4576]
	ldr	w9, [sp, #4600]
	lsr	w9, w9, #16
	strh	w9, [sp, #4578]
	ldrh	w9, [sp, #4580]
	ldrh	w10, [sp, #4576]
	mul	w9, w9, w10
	str	w9, [sp, #4560]
	ldrh	w9, [sp, #4580]
	ldrh	w10, [sp, #4578]
	mul	w9, w9, w10
	str	w9, [sp, #4568]
	ldrh	w9, [sp, #4582]
	ldrh	w10, [sp, #4576]
	mul	w9, w9, w10
	str	w9, [sp, #4564]
	ldrh	w9, [sp, #4582]
	ldrh	w10, [sp, #4578]
	mul	w9, w9, w10
	str	w9, [sp, #4572]
	ldr	w9, [sp, #4564]
	ldr	w10, [sp, #4568]
	add	w9, w10, w9
	str	w9, [sp, #4568]
	ldr	w9, [sp, #4568]
	ldr	w10, [sp, #4564]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #4568]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #4572]
	add	w9, w10, w9
	str	w9, [sp, #4572]
	ldr	w9, [sp, #4568]
	lsl	w9, w9, #16
	str	w9, [sp, #4568]
	ldr	w9, [sp, #4568]
	ldr	w10, [sp, #4560]
	add	w9, w10, w9
	str	w9, [sp, #4560]
	ldr	w9, [sp, #4560]
	ldr	w10, [sp, #4568]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #4572]
	add	w9, w10, w9
	str	w9, [sp, #4572]
	ldr	w9, [sp, #4560]
	ldr	x10, [x8, #4392]
	str	w9, [x10]
	ldr	w9, [sp, #4572]
	ldr	x10, [x8, #4400]
	str	w9, [x10]
	ldr	w9, [sp, #4360]
	ldr	w10, [sp, #4340]
	ldr	w11, [sp, #4336]
	str	w9, [sp, #4556]
	str	wzr, [sp, #4552]
	str	w10, [sp, #4548]
	str	w11, [sp, #4544]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #252
	str	x9, [x8, #4344]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #248
	str	x9, [x8, #4336]
	ldr	w9, [sp, #4552]
	ldr	w10, [sp, #4544]
	sub	w9, w9, w10
	ldr	x10, [x8, #4336]
	str	w9, [x10]
	ldr	w9, [sp, #4556]
	ldr	w10, [sp, #4548]
	sub	w9, w9, w10
	ldr	w10, [sp, #4552]
	ldr	w11, [sp, #4544]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	sub	w9, w9, w10
	ldr	x10, [x8, #4344]
	str	w9, [x10]
LBB1_2891:                              ; =>This Inner Loop Header: Depth=1
	ldr	w9, [sp, #4348]
	tbz	w9, #31, LBB1_2893
; %bb.2892:                             ;   in Loop: Header=BB1_2891 Depth=1
	ldr	w9, [sp, #4352]
	sub	w9, w9, #1
	str	w9, [sp, #4352]
	ldr	w9, [sp, #4348]
	ldr	w10, [sp, #4344]
	ldr	w11, [sp, #4356]
	str	w9, [sp, #4524]
	str	w10, [sp, #4520]
	str	wzr, [sp, #4516]
	str	w11, [sp, #4512]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #252
	str	x9, [x8, #4312]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #248
	str	x9, [x8, #4304]
	ldr	w9, [sp, #4520]
	ldr	w10, [sp, #4512]
	add	w9, w9, w10
	str	w9, [sp, #4492]
	ldr	w9, [sp, #4492]
	ldr	x10, [x8, #4304]
	str	w9, [x10]
	ldr	w9, [sp, #4524]
	ldr	w10, [sp, #4516]
	add	w9, w9, w10
	ldr	w10, [sp, #4492]
	ldr	w11, [sp, #4520]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	add	w9, w9, w10
	ldr	x10, [x8, #4312]
	str	w9, [x10]
	b	LBB1_2891
LBB1_2893:
	ldr	w9, [sp, #4344]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	ldr	w10, [sp, #4352]
	orr	w9, w10, w9
	str	w9, [sp, #4352]
LBB1_2894:
	ldr	w9, [sp, #4376]
	ldr	w10, [sp, #4364]
	ldr	w11, [sp, #4352]
	str	w9, [sp, #4428]
	str	w10, [sp, #4424]
	str	w11, [sp, #4420]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #4416]
	ldr	w9, [sp, #4416]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #4412]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #4408]
	ldr	w9, [sp, #4412]
	cbnz	w9, LBB1_2906
; %bb.2895:
	ldr	w9, [sp, #4416]
	cmp	w9, #1
	b.ne	LBB1_2897
; %bb.2896:
	str	wzr, [sp, #4408]
	b	LBB1_2905
LBB1_2897:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #4408]
	ldr	w9, [sp, #4428]
	cbz	w9, LBB1_2901
; %bb.2898:
	ldr	w9, [sp, #4416]
	cmp	w9, #3
	b.ne	LBB1_2900
; %bb.2899:
	str	wzr, [sp, #4408]
LBB1_2900:
	b	LBB1_2904
LBB1_2901:
	ldr	w9, [sp, #4416]
	cmp	w9, #2
	b.ne	LBB1_2903
; %bb.2902:
	str	wzr, [sp, #4408]
LBB1_2903:
	b	LBB1_2904
LBB1_2904:
	b	LBB1_2905
LBB1_2905:
	b	LBB1_2906
LBB1_2906:
	ldr	w9, [sp, #4420]
	and	w9, w9, #0x7f
	str	w9, [sp, #4404]
	ldr	w9, [sp, #4424]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_2926
; %bb.2907:
	ldr	w9, [sp, #4424]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_2910
; %bb.2908:
	ldr	w9, [sp, #4424]
	cmp	w9, #253
	b.ne	LBB1_2911
; %bb.2909:
	ldr	w9, [sp, #4420]
	ldr	w10, [sp, #4408]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_2911
LBB1_2910:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #4488]
	ldr	w9, [sp, #4488]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #4428]
	str	w9, [sp, #4484]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #4480]
	str	wzr, [sp, #4476]
	ldr	w9, [sp, #4484]
	ldr	w10, [sp, #4480]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #4476]
	add	w9, w9, w10
	ldr	w10, [sp, #4408]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #4432]
	b	LBB1_2931
LBB1_2911:
	ldr	w9, [sp, #4424]
	tbz	w9, #31, LBB1_2925
; %bb.2912:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_2915
; %bb.2913:
	ldr	w10, [sp, #4424]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_2915
; %bb.2914:
	ldr	w9, [sp, #4420]
	ldr	w10, [sp, #4408]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_2915:
	and	w9, w9, #0x1
	str	w9, [sp, #4400]
	ldr	w9, [sp, #4420]
	ldr	w10, [sp, #4424]
	neg	w10, w10
	str	w9, [sp, #4472]
	str	w10, [sp, #4468]
	add	x9, sp, #1, lsl #12             ; =4096
	add	x9, x9, #324
	str	x9, [x8, #4264]
	ldr	w9, [sp, #4468]
	cbnz	w9, LBB1_2917
; %bb.2916:
	ldr	w9, [sp, #4472]
	str	w9, [sp, #4452]
	b	LBB1_2921
LBB1_2917:
	ldr	w9, [sp, #4468]
	cmp	w9, #32
	b.ge	LBB1_2919
; %bb.2918:
	ldr	w9, [sp, #4472]
	ldr	w10, [sp, #4468]
	lsr	w9, w9, w10
	ldr	w10, [sp, #4472]
	ldr	w11, [sp, #4468]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #4452]
	b	LBB1_2920
LBB1_2919:
	ldr	w9, [sp, #4472]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #4452]
LBB1_2920:
	b	LBB1_2921
LBB1_2921:                              ; %shift32RightJamming.exit137
	ldr	w9, [sp, #4452]
	ldr	x10, [x8, #4264]
	str	w9, [x10]
	str	wzr, [sp, #4424]
	ldr	w9, [sp, #4420]
	and	w9, w9, #0x7f
	str	w9, [sp, #4404]
	ldr	w9, [sp, #4400]
	cbz	w9, LBB1_2924
; %bb.2922:
	ldr	w9, [sp, #4404]
	cbz	w9, LBB1_2924
; %bb.2923:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #4448]
	ldr	w9, [sp, #4448]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2924:
	b	LBB1_2925
LBB1_2925:
	b	LBB1_2926
LBB1_2926:
	ldr	w9, [sp, #4404]
	cbz	w9, LBB1_2928
; %bb.2927:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2928:
	ldr	w9, [sp, #4420]
	ldr	w10, [sp, #4408]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #4420]
	ldr	w9, [sp, #4404]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #4412]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #4420]
	and	w9, w10, w9
	str	w9, [sp, #4420]
	ldr	w9, [sp, #4420]
	cbnz	w9, LBB1_2930
; %bb.2929:
	str	wzr, [sp, #4424]
LBB1_2930:
	ldr	w9, [sp, #4428]
	ldr	w10, [sp, #4424]
	ldr	w11, [sp, #4420]
	str	w9, [sp, #4444]
	str	w10, [sp, #4440]
	str	w11, [sp, #4436]
	ldr	w9, [sp, #4444]
	ldr	w10, [sp, #4440]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #4436]
	add	w9, w9, w10
	str	w9, [sp, #4432]
LBB1_2931:                              ; %roundAndPackFloat32.exit136
	ldr	w9, [sp, #4432]
	str	w9, [sp, #4396]
LBB1_2932:                              ; %float32_div.exit135
	ldr	w9, [sp, #4396]
	fmov	s1, w9
	fmov	w9, s1
	mov	w10, #1065353216                ; =0x3f800000
	str	w10, [sp, #3564]
	str	w9, [sp, #3560]
	ldr	w9, [sp, #3564]
	str	w9, [sp, #4332]
	ldr	w9, [sp, #4332]
	lsr	w9, w9, #31
	str	w9, [sp, #3556]
	ldr	w9, [sp, #3560]
	str	w9, [sp, #4328]
	ldr	w9, [sp, #4328]
	lsr	w9, w9, #31
	str	w9, [sp, #3552]
	ldr	w9, [sp, #3556]
	ldr	w10, [sp, #3552]
	cmp	w9, w10
	b.ne	LBB1_3097
; %bb.2933:
	ldr	w9, [sp, #3564]
	ldr	w10, [sp, #3560]
	ldr	w11, [sp, #3556]
	str	w9, [sp, #3968]
	str	w10, [sp, #3964]
	str	w11, [sp, #3960]
	ldr	w9, [sp, #3968]
	str	w9, [sp, #4324]
	ldr	w9, [sp, #4324]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #3944]
	ldr	w9, [sp, #3968]
	str	w9, [sp, #4320]
	ldr	w9, [sp, #4320]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #3956]
	ldr	w9, [sp, #3964]
	str	w9, [sp, #4316]
	ldr	w9, [sp, #4316]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #3940]
	ldr	w9, [sp, #3964]
	str	w9, [sp, #4312]
	ldr	w9, [sp, #4312]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #3952]
	ldr	w9, [sp, #3956]
	ldr	w10, [sp, #3952]
	sub	w9, w9, w10
	str	w9, [sp, #3932]
	ldr	w9, [sp, #3944]
	lsl	w9, w9, #7
	str	w9, [sp, #3944]
	ldr	w9, [sp, #3940]
	lsl	w9, w9, #7
	str	w9, [sp, #3940]
	ldr	w9, [sp, #3932]
	cmp	wzr, w9
	b.ge	LBB1_2935
; %bb.2934:
	ldr	w9, [sp, #3956]
	cmp	w9, #255
	b.eq	LBB1_3014
	b	LBB1_3043
LBB1_2935:
	ldr	w9, [sp, #3932]
	tbz	w9, #31, LBB1_2937
; %bb.2936:
	ldr	w9, [sp, #3952]
	cmp	w9, #255
	b.eq	LBB1_2974
	b	LBB1_3003
LBB1_2937:
	ldr	w9, [sp, #3956]
	cmp	w9, #255
	b.ne	LBB1_2967
; %bb.2938:
	ldr	w9, [sp, #3944]
	ldr	w10, [sp, #3940]
	orr	w9, w9, w10
	cbz	w9, LBB1_2966
; %bb.2939:
	ldr	w9, [sp, #3968]
	ldr	w10, [sp, #3964]
	str	w9, [sp, #4284]
	str	w10, [sp, #4280]
	ldr	w9, [sp, #4284]
	str	w9, [sp, #4308]
	ldr	w9, [sp, #4308]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #4276]
	ldr	w9, [sp, #4284]
	str	w9, [sp, #4304]
	ldr	w9, [sp, #4304]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2941
; %bb.2940:
	ldr	w9, [sp, #4304]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2941:                              ; %float32_is_signaling_nan.exit134
	and	w9, w9, #0x1
	str	w9, [sp, #4272]
	ldr	w9, [sp, #4280]
	str	w9, [sp, #4300]
	ldr	w9, [sp, #4300]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #4268]
	ldr	w9, [sp, #4280]
	str	w9, [sp, #4296]
	ldr	w9, [sp, #4296]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2943
; %bb.2942:
	ldr	w9, [sp, #4296]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2943:                              ; %float32_is_signaling_nan.exit133
	and	w9, w9, #0x1
	str	w9, [sp, #4264]
	ldr	w9, [sp, #4284]
	orr	w9, w9, #0x400000
	str	w9, [sp, #4284]
	ldr	w9, [sp, #4280]
	orr	w9, w9, #0x400000
	str	w9, [sp, #4280]
	ldr	w9, [sp, #4272]
	ldr	w10, [sp, #4264]
	orr	w9, w9, w10
	cbz	w9, LBB1_2945
; %bb.2944:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #4292]
	ldr	w9, [sp, #4292]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2945:
	ldr	w9, [sp, #4272]
	cbz	w9, LBB1_2952
; %bb.2946:
	ldr	w9, [sp, #4264]
	cbz	w9, LBB1_2948
; %bb.2947:
	b	LBB1_2956
LBB1_2948:
	ldr	w9, [sp, #4268]
	cbz	w9, LBB1_2950
; %bb.2949:
	ldr	w9, [sp, #4280]
	b	LBB1_2951
LBB1_2950:
	ldr	w9, [sp, #4284]
LBB1_2951:
	str	w9, [sp, #4288]
	b	LBB1_2965
LBB1_2952:
	ldr	w9, [sp, #4276]
	cbz	w9, LBB1_2964
; %bb.2953:
	ldr	w9, [sp, #4264]
	ldr	w10, [sp, #4268]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2955
; %bb.2954:
	ldr	w9, [sp, #4284]
	str	w9, [sp, #4288]
	b	LBB1_2965
LBB1_2955:
	b	LBB1_2956
LBB1_2956:
	ldr	w9, [sp, #4284]
	lsl	w9, w9, #1
	ldr	w10, [sp, #4280]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2958
; %bb.2957:
	ldr	w9, [sp, #4280]
	str	w9, [sp, #4288]
	b	LBB1_2965
LBB1_2958:
	ldr	w9, [sp, #4280]
	lsl	w9, w9, #1
	ldr	w10, [sp, #4284]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2960
; %bb.2959:
	ldr	w9, [sp, #4284]
	str	w9, [sp, #4288]
	b	LBB1_2965
LBB1_2960:
	ldr	w9, [sp, #4284]
	ldr	w10, [sp, #4280]
	cmp	w9, w10
	b.hs	LBB1_2962
; %bb.2961:
	ldr	w9, [sp, #4284]
	b	LBB1_2963
LBB1_2962:
	ldr	w9, [sp, #4280]
LBB1_2963:
	str	w9, [sp, #4288]
	b	LBB1_2965
LBB1_2964:
	ldr	w9, [sp, #4280]
	str	w9, [sp, #4288]
LBB1_2965:                              ; %propagateFloat32NaN.exit132
	ldr	w9, [sp, #4288]
	str	w9, [sp, #3972]
	b	LBB1_3096
LBB1_2966:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #4260]
	ldr	w9, [sp, #4260]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #3972]
	b	LBB1_3096
LBB1_2967:
	ldr	w9, [sp, #3956]
	cbnz	w9, LBB1_2969
; %bb.2968:
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #3956]
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #3952]
LBB1_2969:
	ldr	w9, [sp, #3940]
	ldr	w10, [sp, #3944]
	cmp	w9, w10
	b.hs	LBB1_2971
; %bb.2970:
	b	LBB1_3053
LBB1_2971:
	ldr	w9, [sp, #3944]
	ldr	w10, [sp, #3940]
	cmp	w9, w10
	b.hs	LBB1_2973
; %bb.2972:
	b	LBB1_3013
LBB1_2973:
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	cmp	w9, #2
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #4256]
	str	wzr, [sp, #4252]
	str	wzr, [sp, #4248]
	ldr	w9, [sp, #4256]
	ldr	w10, [sp, #4252]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #4248]
	add	w9, w9, w10
	str	w9, [sp, #3972]
	b	LBB1_3096
LBB1_2974:
	ldr	w9, [sp, #3940]
	cbz	w9, LBB1_3002
; %bb.2975:
	ldr	w9, [sp, #3968]
	ldr	w10, [sp, #3964]
	str	w9, [sp, #4220]
	str	w10, [sp, #4216]
	ldr	w9, [sp, #4220]
	str	w9, [sp, #4244]
	ldr	w9, [sp, #4244]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #4212]
	ldr	w9, [sp, #4220]
	str	w9, [sp, #4240]
	ldr	w9, [sp, #4240]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2977
; %bb.2976:
	ldr	w9, [sp, #4240]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2977:                              ; %float32_is_signaling_nan.exit131
	and	w9, w9, #0x1
	str	w9, [sp, #4208]
	ldr	w9, [sp, #4216]
	str	w9, [sp, #4236]
	ldr	w9, [sp, #4236]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #4204]
	ldr	w9, [sp, #4216]
	str	w9, [sp, #4232]
	ldr	w9, [sp, #4232]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_2979
; %bb.2978:
	ldr	w9, [sp, #4232]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_2979:                              ; %float32_is_signaling_nan.exit130
	and	w9, w9, #0x1
	str	w9, [sp, #4200]
	ldr	w9, [sp, #4220]
	orr	w9, w9, #0x400000
	str	w9, [sp, #4220]
	ldr	w9, [sp, #4216]
	orr	w9, w9, #0x400000
	str	w9, [sp, #4216]
	ldr	w9, [sp, #4208]
	ldr	w10, [sp, #4200]
	orr	w9, w9, w10
	cbz	w9, LBB1_2981
; %bb.2980:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #4228]
	ldr	w9, [sp, #4228]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_2981:
	ldr	w9, [sp, #4208]
	cbz	w9, LBB1_2988
; %bb.2982:
	ldr	w9, [sp, #4200]
	cbz	w9, LBB1_2984
; %bb.2983:
	b	LBB1_2992
LBB1_2984:
	ldr	w9, [sp, #4204]
	cbz	w9, LBB1_2986
; %bb.2985:
	ldr	w9, [sp, #4216]
	b	LBB1_2987
LBB1_2986:
	ldr	w9, [sp, #4220]
LBB1_2987:
	str	w9, [sp, #4224]
	b	LBB1_3001
LBB1_2988:
	ldr	w9, [sp, #4212]
	cbz	w9, LBB1_3000
; %bb.2989:
	ldr	w9, [sp, #4200]
	ldr	w10, [sp, #4204]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_2991
; %bb.2990:
	ldr	w9, [sp, #4220]
	str	w9, [sp, #4224]
	b	LBB1_3001
LBB1_2991:
	b	LBB1_2992
LBB1_2992:
	ldr	w9, [sp, #4220]
	lsl	w9, w9, #1
	ldr	w10, [sp, #4216]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2994
; %bb.2993:
	ldr	w9, [sp, #4216]
	str	w9, [sp, #4224]
	b	LBB1_3001
LBB1_2994:
	ldr	w9, [sp, #4216]
	lsl	w9, w9, #1
	ldr	w10, [sp, #4220]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_2996
; %bb.2995:
	ldr	w9, [sp, #4220]
	str	w9, [sp, #4224]
	b	LBB1_3001
LBB1_2996:
	ldr	w9, [sp, #4220]
	ldr	w10, [sp, #4216]
	cmp	w9, w10
	b.hs	LBB1_2998
; %bb.2997:
	ldr	w9, [sp, #4220]
	b	LBB1_2999
LBB1_2998:
	ldr	w9, [sp, #4216]
LBB1_2999:
	str	w9, [sp, #4224]
	b	LBB1_3001
LBB1_3000:
	ldr	w9, [sp, #4216]
	str	w9, [sp, #4224]
LBB1_3001:                              ; %propagateFloat32NaN.exit129
	ldr	w9, [sp, #4224]
	str	w9, [sp, #3972]
	b	LBB1_3096
LBB1_3002:
	ldr	w9, [sp, #3960]
	eor	w9, w9, #0x1
	str	w9, [sp, #4196]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #4192]
	str	wzr, [sp, #4188]
	ldr	w9, [sp, #4196]
	ldr	w10, [sp, #4192]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #4188]
	add	w9, w9, w10
	str	w9, [sp, #3972]
	b	LBB1_3096
LBB1_3003:
	ldr	w9, [sp, #3956]
	cbnz	w9, LBB1_3005
; %bb.3004:
	ldr	w9, [sp, #3932]
	add	w9, w9, #1
	str	w9, [sp, #3932]
	b	LBB1_3006
LBB1_3005:
	ldr	w9, [sp, #3944]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #3944]
LBB1_3006:
	ldr	w9, [sp, #3944]
	ldr	w10, [sp, #3932]
	neg	w10, w10
	str	w9, [sp, #4184]
	str	w10, [sp, #4180]
	add	x9, sp, #3944
	str	x9, [x8, #3976]
	ldr	w9, [sp, #4180]
	cbnz	w9, LBB1_3008
; %bb.3007:
	ldr	w9, [sp, #4184]
	str	w9, [sp, #4164]
	b	LBB1_3012
LBB1_3008:
	ldr	w9, [sp, #4180]
	cmp	w9, #32
	b.ge	LBB1_3010
; %bb.3009:
	ldr	w9, [sp, #4184]
	ldr	w10, [sp, #4180]
	lsr	w9, w9, w10
	ldr	w10, [sp, #4184]
	ldr	w11, [sp, #4180]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #4164]
	b	LBB1_3011
LBB1_3010:
	ldr	w9, [sp, #4184]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #4164]
LBB1_3011:
	b	LBB1_3012
LBB1_3012:                              ; %shift32RightJamming.exit128
	ldr	w9, [sp, #4164]
	ldr	x10, [x8, #3976]
	str	w9, [x10]
	ldr	w9, [sp, #3940]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #3940]
LBB1_3013:
	ldr	w9, [sp, #3940]
	ldr	w10, [sp, #3944]
	sub	w9, w9, w10
	str	w9, [sp, #3936]
	ldr	w9, [sp, #3952]
	str	w9, [sp, #3948]
	ldr	w9, [sp, #3960]
	eor	w9, w9, #0x1
	str	w9, [sp, #3960]
	b	LBB1_3054
LBB1_3014:
	ldr	w9, [sp, #3944]
	cbz	w9, LBB1_3042
; %bb.3015:
	ldr	w9, [sp, #3968]
	ldr	w10, [sp, #3964]
	str	w9, [sp, #4136]
	str	w10, [sp, #4132]
	ldr	w9, [sp, #4136]
	str	w9, [sp, #4160]
	ldr	w9, [sp, #4160]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #4128]
	ldr	w9, [sp, #4136]
	str	w9, [sp, #4156]
	ldr	w9, [sp, #4156]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3017
; %bb.3016:
	ldr	w9, [sp, #4156]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3017:                              ; %float32_is_signaling_nan.exit127
	and	w9, w9, #0x1
	str	w9, [sp, #4124]
	ldr	w9, [sp, #4132]
	str	w9, [sp, #4152]
	ldr	w9, [sp, #4152]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #4120]
	ldr	w9, [sp, #4132]
	str	w9, [sp, #4148]
	ldr	w9, [sp, #4148]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3019
; %bb.3018:
	ldr	w9, [sp, #4148]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3019:                              ; %float32_is_signaling_nan.exit126
	and	w9, w9, #0x1
	str	w9, [sp, #4116]
	ldr	w9, [sp, #4136]
	orr	w9, w9, #0x400000
	str	w9, [sp, #4136]
	ldr	w9, [sp, #4132]
	orr	w9, w9, #0x400000
	str	w9, [sp, #4132]
	ldr	w9, [sp, #4124]
	ldr	w10, [sp, #4116]
	orr	w9, w9, w10
	cbz	w9, LBB1_3021
; %bb.3020:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #4144]
	ldr	w9, [sp, #4144]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3021:
	ldr	w9, [sp, #4124]
	cbz	w9, LBB1_3028
; %bb.3022:
	ldr	w9, [sp, #4116]
	cbz	w9, LBB1_3024
; %bb.3023:
	b	LBB1_3032
LBB1_3024:
	ldr	w9, [sp, #4120]
	cbz	w9, LBB1_3026
; %bb.3025:
	ldr	w9, [sp, #4132]
	b	LBB1_3027
LBB1_3026:
	ldr	w9, [sp, #4136]
LBB1_3027:
	str	w9, [sp, #4140]
	b	LBB1_3041
LBB1_3028:
	ldr	w9, [sp, #4128]
	cbz	w9, LBB1_3040
; %bb.3029:
	ldr	w9, [sp, #4116]
	ldr	w10, [sp, #4120]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3031
; %bb.3030:
	ldr	w9, [sp, #4136]
	str	w9, [sp, #4140]
	b	LBB1_3041
LBB1_3031:
	b	LBB1_3032
LBB1_3032:
	ldr	w9, [sp, #4136]
	lsl	w9, w9, #1
	ldr	w10, [sp, #4132]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3034
; %bb.3033:
	ldr	w9, [sp, #4132]
	str	w9, [sp, #4140]
	b	LBB1_3041
LBB1_3034:
	ldr	w9, [sp, #4132]
	lsl	w9, w9, #1
	ldr	w10, [sp, #4136]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3036
; %bb.3035:
	ldr	w9, [sp, #4136]
	str	w9, [sp, #4140]
	b	LBB1_3041
LBB1_3036:
	ldr	w9, [sp, #4136]
	ldr	w10, [sp, #4132]
	cmp	w9, w10
	b.hs	LBB1_3038
; %bb.3037:
	ldr	w9, [sp, #4136]
	b	LBB1_3039
LBB1_3038:
	ldr	w9, [sp, #4132]
LBB1_3039:
	str	w9, [sp, #4140]
	b	LBB1_3041
LBB1_3040:
	ldr	w9, [sp, #4132]
	str	w9, [sp, #4140]
LBB1_3041:                              ; %propagateFloat32NaN.exit125
	ldr	w9, [sp, #4140]
	str	w9, [sp, #3972]
	b	LBB1_3096
LBB1_3042:
	ldr	w9, [sp, #3968]
	str	w9, [sp, #3972]
	b	LBB1_3096
LBB1_3043:
	ldr	w9, [sp, #3952]
	cbnz	w9, LBB1_3045
; %bb.3044:
	ldr	w9, [sp, #3932]
	sub	w9, w9, #1
	str	w9, [sp, #3932]
	b	LBB1_3046
LBB1_3045:
	ldr	w9, [sp, #3940]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #3940]
LBB1_3046:
	ldr	w9, [sp, #3940]
	ldr	w10, [sp, #3932]
	str	w9, [sp, #4112]
	str	w10, [sp, #4108]
	add	x9, sp, #3940
	str	x9, [x8, #3904]
	ldr	w9, [sp, #4108]
	cbnz	w9, LBB1_3048
; %bb.3047:
	ldr	w9, [sp, #4112]
	str	w9, [sp, #4092]
	b	LBB1_3052
LBB1_3048:
	ldr	w9, [sp, #4108]
	cmp	w9, #32
	b.ge	LBB1_3050
; %bb.3049:
	ldr	w9, [sp, #4112]
	ldr	w10, [sp, #4108]
	lsr	w9, w9, w10
	ldr	w10, [sp, #4112]
	ldr	w11, [sp, #4108]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #4092]
	b	LBB1_3051
LBB1_3050:
	ldr	w9, [sp, #4112]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #4092]
LBB1_3051:
	b	LBB1_3052
LBB1_3052:                              ; %shift32RightJamming.exit124
	ldr	w9, [sp, #4092]
	ldr	x10, [x8, #3904]
	str	w9, [x10]
	ldr	w9, [sp, #3944]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #3944]
LBB1_3053:
	ldr	w9, [sp, #3944]
	ldr	w10, [sp, #3940]
	sub	w9, w9, w10
	str	w9, [sp, #3936]
	ldr	w9, [sp, #3956]
	str	w9, [sp, #3948]
LBB1_3054:
	ldr	w9, [sp, #3948]
	sub	w9, w9, #1
	str	w9, [sp, #3948]
	ldr	w9, [sp, #3960]
	ldr	w10, [sp, #3948]
	ldr	w11, [sp, #3936]
	str	w9, [sp, #3988]
	str	w10, [sp, #3984]
	str	w11, [sp, #3980]
	ldr	w9, [sp, #3980]
	str	w9, [sp, #4088]
	str	wzr, [sp, #4084]
	ldr	w9, [sp, #4088]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_3056
; %bb.3055:
	ldr	w9, [sp, #4084]
	add	w9, w9, #16
	str	w9, [sp, #4084]
	ldr	w9, [sp, #4088]
	lsl	w9, w9, #16
	str	w9, [sp, #4088]
LBB1_3056:
	ldr	w9, [sp, #4088]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_3058
; %bb.3057:
	ldr	w9, [sp, #4084]
	add	w9, w9, #8
	str	w9, [sp, #4084]
	ldr	w9, [sp, #4088]
	lsl	w9, w9, #8
	str	w9, [sp, #4088]
LBB1_3058:                              ; %countLeadingZeros32.exit123
	ldr	w9, [sp, #4088]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #4084]
	add	w9, w10, w9
	str	w9, [sp, #4084]
	ldr	w9, [sp, #4084]
	sub	w9, w9, #1
	str	w9, [sp, #3976]
	ldr	w9, [sp, #3988]
	ldr	w10, [sp, #3984]
	ldr	w11, [sp, #3976]
	sub	w10, w10, w11
	ldr	w11, [sp, #3980]
	ldr	w12, [sp, #3976]
	lsl	w11, w11, w12
	str	w9, [sp, #4020]
	str	w10, [sp, #4016]
	str	w11, [sp, #4012]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #4008]
	ldr	w9, [sp, #4008]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #4004]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #4000]
	ldr	w9, [sp, #4004]
	cbnz	w9, LBB1_3070
; %bb.3059:
	ldr	w9, [sp, #4008]
	cmp	w9, #1
	b.ne	LBB1_3061
; %bb.3060:
	str	wzr, [sp, #4000]
	b	LBB1_3069
LBB1_3061:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #4000]
	ldr	w9, [sp, #4020]
	cbz	w9, LBB1_3065
; %bb.3062:
	ldr	w9, [sp, #4008]
	cmp	w9, #3
	b.ne	LBB1_3064
; %bb.3063:
	str	wzr, [sp, #4000]
LBB1_3064:
	b	LBB1_3068
LBB1_3065:
	ldr	w9, [sp, #4008]
	cmp	w9, #2
	b.ne	LBB1_3067
; %bb.3066:
	str	wzr, [sp, #4000]
LBB1_3067:
	b	LBB1_3068
LBB1_3068:
	b	LBB1_3069
LBB1_3069:
	b	LBB1_3070
LBB1_3070:
	ldr	w9, [sp, #4012]
	and	w9, w9, #0x7f
	str	w9, [sp, #3996]
	ldr	w9, [sp, #4016]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_3090
; %bb.3071:
	ldr	w9, [sp, #4016]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_3074
; %bb.3072:
	ldr	w9, [sp, #4016]
	cmp	w9, #253
	b.ne	LBB1_3075
; %bb.3073:
	ldr	w9, [sp, #4012]
	ldr	w10, [sp, #4000]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_3075
LBB1_3074:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #4080]
	ldr	w9, [sp, #4080]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #4020]
	str	w9, [sp, #4076]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #4072]
	str	wzr, [sp, #4068]
	ldr	w9, [sp, #4076]
	ldr	w10, [sp, #4072]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #4068]
	add	w9, w9, w10
	ldr	w10, [sp, #4000]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #4024]
	b	LBB1_3095
LBB1_3075:
	ldr	w9, [sp, #4016]
	tbz	w9, #31, LBB1_3089
; %bb.3076:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_3079
; %bb.3077:
	ldr	w10, [sp, #4016]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_3079
; %bb.3078:
	ldr	w9, [sp, #4012]
	ldr	w10, [sp, #4000]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_3079:
	and	w9, w9, #0x1
	str	w9, [sp, #3992]
	ldr	w9, [sp, #4012]
	ldr	w10, [sp, #4016]
	neg	w10, w10
	str	w9, [sp, #4064]
	str	w10, [sp, #4060]
	add	x9, sp, #4012
	str	x9, [x8, #3856]
	ldr	w9, [sp, #4060]
	cbnz	w9, LBB1_3081
; %bb.3080:
	ldr	w9, [sp, #4064]
	str	w9, [sp, #4044]
	b	LBB1_3085
LBB1_3081:
	ldr	w9, [sp, #4060]
	cmp	w9, #32
	b.ge	LBB1_3083
; %bb.3082:
	ldr	w9, [sp, #4064]
	ldr	w10, [sp, #4060]
	lsr	w9, w9, w10
	ldr	w10, [sp, #4064]
	ldr	w11, [sp, #4060]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #4044]
	b	LBB1_3084
LBB1_3083:
	ldr	w9, [sp, #4064]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #4044]
LBB1_3084:
	b	LBB1_3085
LBB1_3085:                              ; %shift32RightJamming.exit122
	ldr	w9, [sp, #4044]
	ldr	x10, [x8, #3856]
	str	w9, [x10]
	str	wzr, [sp, #4016]
	ldr	w9, [sp, #4012]
	and	w9, w9, #0x7f
	str	w9, [sp, #3996]
	ldr	w9, [sp, #3992]
	cbz	w9, LBB1_3088
; %bb.3086:
	ldr	w9, [sp, #3996]
	cbz	w9, LBB1_3088
; %bb.3087:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #4040]
	ldr	w9, [sp, #4040]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3088:
	b	LBB1_3089
LBB1_3089:
	b	LBB1_3090
LBB1_3090:
	ldr	w9, [sp, #3996]
	cbz	w9, LBB1_3092
; %bb.3091:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3092:
	ldr	w9, [sp, #4012]
	ldr	w10, [sp, #4000]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #4012]
	ldr	w9, [sp, #3996]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #4004]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #4012]
	and	w9, w10, w9
	str	w9, [sp, #4012]
	ldr	w9, [sp, #4012]
	cbnz	w9, LBB1_3094
; %bb.3093:
	str	wzr, [sp, #4016]
LBB1_3094:
	ldr	w9, [sp, #4020]
	ldr	w10, [sp, #4016]
	ldr	w11, [sp, #4012]
	str	w9, [sp, #4036]
	str	w10, [sp, #4032]
	str	w11, [sp, #4028]
	ldr	w9, [sp, #4036]
	ldr	w10, [sp, #4032]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #4028]
	add	w9, w9, w10
	str	w9, [sp, #4024]
LBB1_3095:                              ; %roundAndPackFloat32.exit121
	ldr	w9, [sp, #4024]
	str	w9, [sp, #3972]
LBB1_3096:                              ; %subFloat32Sigs.exit120
	ldr	w9, [sp, #3972]
	str	w9, [sp, #3568]
	b	LBB1_3254
LBB1_3097:
	ldr	w9, [sp, #3564]
	ldr	w10, [sp, #3560]
	ldr	w11, [sp, #3556]
	str	w9, [sp, #3608]
	str	w10, [sp, #3604]
	str	w11, [sp, #3600]
	ldr	w9, [sp, #3608]
	str	w9, [sp, #3928]
	ldr	w9, [sp, #3928]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #3584]
	ldr	w9, [sp, #3608]
	str	w9, [sp, #3924]
	ldr	w9, [sp, #3924]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #3596]
	ldr	w9, [sp, #3604]
	str	w9, [sp, #3920]
	ldr	w9, [sp, #3920]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #3580]
	ldr	w9, [sp, #3604]
	str	w9, [sp, #3916]
	ldr	w9, [sp, #3916]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #3592]
	ldr	w9, [sp, #3596]
	ldr	w10, [sp, #3592]
	sub	w9, w9, w10
	str	w9, [sp, #3572]
	ldr	w9, [sp, #3584]
	lsl	w9, w9, #6
	str	w9, [sp, #3584]
	ldr	w9, [sp, #3580]
	lsl	w9, w9, #6
	str	w9, [sp, #3580]
	ldr	w9, [sp, #3572]
	cmp	wzr, w9
	b.ge	LBB1_3138
; %bb.3098:
	ldr	w9, [sp, #3596]
	cmp	w9, #255
	b.ne	LBB1_3128
; %bb.3099:
	ldr	w9, [sp, #3584]
	cbz	w9, LBB1_3127
; %bb.3100:
	ldr	w9, [sp, #3608]
	ldr	w10, [sp, #3604]
	str	w9, [sp, #3888]
	str	w10, [sp, #3884]
	ldr	w9, [sp, #3888]
	str	w9, [sp, #3912]
	ldr	w9, [sp, #3912]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3880]
	ldr	w9, [sp, #3888]
	str	w9, [sp, #3908]
	ldr	w9, [sp, #3908]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3102
; %bb.3101:
	ldr	w9, [sp, #3908]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3102:                              ; %float32_is_signaling_nan.exit119
	and	w9, w9, #0x1
	str	w9, [sp, #3876]
	ldr	w9, [sp, #3884]
	str	w9, [sp, #3904]
	ldr	w9, [sp, #3904]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3872]
	ldr	w9, [sp, #3884]
	str	w9, [sp, #3900]
	ldr	w9, [sp, #3900]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3104
; %bb.3103:
	ldr	w9, [sp, #3900]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3104:                              ; %float32_is_signaling_nan.exit118
	and	w9, w9, #0x1
	str	w9, [sp, #3868]
	ldr	w9, [sp, #3888]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3888]
	ldr	w9, [sp, #3884]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3884]
	ldr	w9, [sp, #3876]
	ldr	w10, [sp, #3868]
	orr	w9, w9, w10
	cbz	w9, LBB1_3106
; %bb.3105:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #3896]
	ldr	w9, [sp, #3896]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3106:
	ldr	w9, [sp, #3876]
	cbz	w9, LBB1_3113
; %bb.3107:
	ldr	w9, [sp, #3868]
	cbz	w9, LBB1_3109
; %bb.3108:
	b	LBB1_3117
LBB1_3109:
	ldr	w9, [sp, #3872]
	cbz	w9, LBB1_3111
; %bb.3110:
	ldr	w9, [sp, #3884]
	b	LBB1_3112
LBB1_3111:
	ldr	w9, [sp, #3888]
LBB1_3112:
	str	w9, [sp, #3892]
	b	LBB1_3126
LBB1_3113:
	ldr	w9, [sp, #3880]
	cbz	w9, LBB1_3125
; %bb.3114:
	ldr	w9, [sp, #3868]
	ldr	w10, [sp, #3872]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3116
; %bb.3115:
	ldr	w9, [sp, #3888]
	str	w9, [sp, #3892]
	b	LBB1_3126
LBB1_3116:
	b	LBB1_3117
LBB1_3117:
	ldr	w9, [sp, #3888]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3884]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3119
; %bb.3118:
	ldr	w9, [sp, #3884]
	str	w9, [sp, #3892]
	b	LBB1_3126
LBB1_3119:
	ldr	w9, [sp, #3884]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3888]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3121
; %bb.3120:
	ldr	w9, [sp, #3888]
	str	w9, [sp, #3892]
	b	LBB1_3126
LBB1_3121:
	ldr	w9, [sp, #3888]
	ldr	w10, [sp, #3884]
	cmp	w9, w10
	b.hs	LBB1_3123
; %bb.3122:
	ldr	w9, [sp, #3888]
	b	LBB1_3124
LBB1_3123:
	ldr	w9, [sp, #3884]
LBB1_3124:
	str	w9, [sp, #3892]
	b	LBB1_3126
LBB1_3125:
	ldr	w9, [sp, #3884]
	str	w9, [sp, #3892]
LBB1_3126:                              ; %propagateFloat32NaN.exit117
	ldr	w9, [sp, #3892]
	str	w9, [sp, #3612]
	b	LBB1_3253
LBB1_3127:
	ldr	w9, [sp, #3608]
	str	w9, [sp, #3612]
	b	LBB1_3253
LBB1_3128:
	ldr	w9, [sp, #3592]
	cbnz	w9, LBB1_3130
; %bb.3129:
	ldr	w9, [sp, #3572]
	sub	w9, w9, #1
	str	w9, [sp, #3572]
	b	LBB1_3131
LBB1_3130:
	ldr	w9, [sp, #3580]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #3580]
LBB1_3131:
	ldr	w9, [sp, #3580]
	ldr	w10, [sp, #3572]
	str	w9, [sp, #3864]
	str	w10, [sp, #3860]
	add	x9, sp, #3580
	str	x9, [x8, #3656]
	ldr	w9, [sp, #3860]
	cbnz	w9, LBB1_3133
; %bb.3132:
	ldr	w9, [sp, #3864]
	str	w9, [sp, #3844]
	b	LBB1_3137
LBB1_3133:
	ldr	w9, [sp, #3860]
	cmp	w9, #32
	b.ge	LBB1_3135
; %bb.3134:
	ldr	w9, [sp, #3864]
	ldr	w10, [sp, #3860]
	lsr	w9, w9, w10
	ldr	w10, [sp, #3864]
	ldr	w11, [sp, #3860]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #3844]
	b	LBB1_3136
LBB1_3135:
	ldr	w9, [sp, #3864]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #3844]
LBB1_3136:
	b	LBB1_3137
LBB1_3137:                              ; %shift32RightJamming.exit116
	ldr	w9, [sp, #3844]
	ldr	x10, [x8, #3656]
	str	w9, [x10]
	ldr	w9, [sp, #3596]
	str	w9, [sp, #3588]
	b	LBB1_3212
LBB1_3138:
	ldr	w9, [sp, #3572]
	tbz	w9, #31, LBB1_3179
; %bb.3139:
	ldr	w9, [sp, #3592]
	cmp	w9, #255
	b.ne	LBB1_3169
; %bb.3140:
	ldr	w9, [sp, #3580]
	cbz	w9, LBB1_3168
; %bb.3141:
	ldr	w9, [sp, #3608]
	ldr	w10, [sp, #3604]
	str	w9, [sp, #3816]
	str	w10, [sp, #3812]
	ldr	w9, [sp, #3816]
	str	w9, [sp, #3840]
	ldr	w9, [sp, #3840]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3808]
	ldr	w9, [sp, #3816]
	str	w9, [sp, #3836]
	ldr	w9, [sp, #3836]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3143
; %bb.3142:
	ldr	w9, [sp, #3836]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3143:                              ; %float32_is_signaling_nan.exit115
	and	w9, w9, #0x1
	str	w9, [sp, #3804]
	ldr	w9, [sp, #3812]
	str	w9, [sp, #3832]
	ldr	w9, [sp, #3832]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3800]
	ldr	w9, [sp, #3812]
	str	w9, [sp, #3828]
	ldr	w9, [sp, #3828]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3145
; %bb.3144:
	ldr	w9, [sp, #3828]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3145:                              ; %float32_is_signaling_nan.exit114
	and	w9, w9, #0x1
	str	w9, [sp, #3796]
	ldr	w9, [sp, #3816]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3816]
	ldr	w9, [sp, #3812]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3812]
	ldr	w9, [sp, #3804]
	ldr	w10, [sp, #3796]
	orr	w9, w9, w10
	cbz	w9, LBB1_3147
; %bb.3146:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #3824]
	ldr	w9, [sp, #3824]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3147:
	ldr	w9, [sp, #3804]
	cbz	w9, LBB1_3154
; %bb.3148:
	ldr	w9, [sp, #3796]
	cbz	w9, LBB1_3150
; %bb.3149:
	b	LBB1_3158
LBB1_3150:
	ldr	w9, [sp, #3800]
	cbz	w9, LBB1_3152
; %bb.3151:
	ldr	w9, [sp, #3812]
	b	LBB1_3153
LBB1_3152:
	ldr	w9, [sp, #3816]
LBB1_3153:
	str	w9, [sp, #3820]
	b	LBB1_3167
LBB1_3154:
	ldr	w9, [sp, #3808]
	cbz	w9, LBB1_3166
; %bb.3155:
	ldr	w9, [sp, #3796]
	ldr	w10, [sp, #3800]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3157
; %bb.3156:
	ldr	w9, [sp, #3816]
	str	w9, [sp, #3820]
	b	LBB1_3167
LBB1_3157:
	b	LBB1_3158
LBB1_3158:
	ldr	w9, [sp, #3816]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3812]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3160
; %bb.3159:
	ldr	w9, [sp, #3812]
	str	w9, [sp, #3820]
	b	LBB1_3167
LBB1_3160:
	ldr	w9, [sp, #3812]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3816]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3162
; %bb.3161:
	ldr	w9, [sp, #3816]
	str	w9, [sp, #3820]
	b	LBB1_3167
LBB1_3162:
	ldr	w9, [sp, #3816]
	ldr	w10, [sp, #3812]
	cmp	w9, w10
	b.hs	LBB1_3164
; %bb.3163:
	ldr	w9, [sp, #3816]
	b	LBB1_3165
LBB1_3164:
	ldr	w9, [sp, #3812]
LBB1_3165:
	str	w9, [sp, #3820]
	b	LBB1_3167
LBB1_3166:
	ldr	w9, [sp, #3812]
	str	w9, [sp, #3820]
LBB1_3167:                              ; %propagateFloat32NaN.exit113
	ldr	w9, [sp, #3820]
	str	w9, [sp, #3612]
	b	LBB1_3253
LBB1_3168:
	ldr	w9, [sp, #3600]
	str	w9, [sp, #3792]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #3788]
	str	wzr, [sp, #3784]
	ldr	w9, [sp, #3792]
	ldr	w10, [sp, #3788]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #3784]
	add	w9, w9, w10
	str	w9, [sp, #3612]
	b	LBB1_3253
LBB1_3169:
	ldr	w9, [sp, #3596]
	cbnz	w9, LBB1_3171
; %bb.3170:
	ldr	w9, [sp, #3572]
	add	w9, w9, #1
	str	w9, [sp, #3572]
	b	LBB1_3172
LBB1_3171:
	ldr	w9, [sp, #3584]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #3584]
LBB1_3172:
	ldr	w9, [sp, #3584]
	ldr	w10, [sp, #3572]
	neg	w10, w10
	str	w9, [sp, #3780]
	str	w10, [sp, #3776]
	add	x9, sp, #3584
	str	x9, [x8, #3576]
	ldr	w9, [sp, #3776]
	cbnz	w9, LBB1_3174
; %bb.3173:
	ldr	w9, [sp, #3780]
	str	w9, [sp, #3764]
	b	LBB1_3178
LBB1_3174:
	ldr	w9, [sp, #3776]
	cmp	w9, #32
	b.ge	LBB1_3176
; %bb.3175:
	ldr	w9, [sp, #3780]
	ldr	w10, [sp, #3776]
	lsr	w9, w9, w10
	ldr	w10, [sp, #3780]
	ldr	w11, [sp, #3776]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #3764]
	b	LBB1_3177
LBB1_3176:
	ldr	w9, [sp, #3780]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #3764]
LBB1_3177:
	b	LBB1_3178
LBB1_3178:                              ; %shift32RightJamming.exit112
	ldr	w9, [sp, #3764]
	ldr	x10, [x8, #3576]
	str	w9, [x10]
	ldr	w9, [sp, #3592]
	str	w9, [sp, #3588]
	b	LBB1_3212
LBB1_3179:
	ldr	w9, [sp, #3596]
	cmp	w9, #255
	b.ne	LBB1_3209
; %bb.3180:
	ldr	w9, [sp, #3584]
	ldr	w10, [sp, #3580]
	orr	w9, w9, w10
	cbz	w9, LBB1_3208
; %bb.3181:
	ldr	w9, [sp, #3608]
	ldr	w10, [sp, #3604]
	str	w9, [sp, #3736]
	str	w10, [sp, #3732]
	ldr	w9, [sp, #3736]
	str	w9, [sp, #3760]
	ldr	w9, [sp, #3760]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3728]
	ldr	w9, [sp, #3736]
	str	w9, [sp, #3756]
	ldr	w9, [sp, #3756]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3183
; %bb.3182:
	ldr	w9, [sp, #3756]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3183:                              ; %float32_is_signaling_nan.exit111
	and	w9, w9, #0x1
	str	w9, [sp, #3724]
	ldr	w9, [sp, #3732]
	str	w9, [sp, #3752]
	ldr	w9, [sp, #3752]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3720]
	ldr	w9, [sp, #3732]
	str	w9, [sp, #3748]
	ldr	w9, [sp, #3748]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3185
; %bb.3184:
	ldr	w9, [sp, #3748]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3185:                              ; %float32_is_signaling_nan.exit110
	and	w9, w9, #0x1
	str	w9, [sp, #3716]
	ldr	w9, [sp, #3736]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3736]
	ldr	w9, [sp, #3732]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3732]
	ldr	w9, [sp, #3724]
	ldr	w10, [sp, #3716]
	orr	w9, w9, w10
	cbz	w9, LBB1_3187
; %bb.3186:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #3744]
	ldr	w9, [sp, #3744]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3187:
	ldr	w9, [sp, #3724]
	cbz	w9, LBB1_3194
; %bb.3188:
	ldr	w9, [sp, #3716]
	cbz	w9, LBB1_3190
; %bb.3189:
	b	LBB1_3198
LBB1_3190:
	ldr	w9, [sp, #3720]
	cbz	w9, LBB1_3192
; %bb.3191:
	ldr	w9, [sp, #3732]
	b	LBB1_3193
LBB1_3192:
	ldr	w9, [sp, #3736]
LBB1_3193:
	str	w9, [sp, #3740]
	b	LBB1_3207
LBB1_3194:
	ldr	w9, [sp, #3728]
	cbz	w9, LBB1_3206
; %bb.3195:
	ldr	w9, [sp, #3716]
	ldr	w10, [sp, #3720]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3197
; %bb.3196:
	ldr	w9, [sp, #3736]
	str	w9, [sp, #3740]
	b	LBB1_3207
LBB1_3197:
	b	LBB1_3198
LBB1_3198:
	ldr	w9, [sp, #3736]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3732]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3200
; %bb.3199:
	ldr	w9, [sp, #3732]
	str	w9, [sp, #3740]
	b	LBB1_3207
LBB1_3200:
	ldr	w9, [sp, #3732]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3736]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3202
; %bb.3201:
	ldr	w9, [sp, #3736]
	str	w9, [sp, #3740]
	b	LBB1_3207
LBB1_3202:
	ldr	w9, [sp, #3736]
	ldr	w10, [sp, #3732]
	cmp	w9, w10
	b.hs	LBB1_3204
; %bb.3203:
	ldr	w9, [sp, #3736]
	b	LBB1_3205
LBB1_3204:
	ldr	w9, [sp, #3732]
LBB1_3205:
	str	w9, [sp, #3740]
	b	LBB1_3207
LBB1_3206:
	ldr	w9, [sp, #3732]
	str	w9, [sp, #3740]
LBB1_3207:                              ; %propagateFloat32NaN.exit109
	ldr	w9, [sp, #3740]
	str	w9, [sp, #3612]
	b	LBB1_3253
LBB1_3208:
	ldr	w9, [sp, #3608]
	str	w9, [sp, #3612]
	b	LBB1_3253
LBB1_3209:
	ldr	w9, [sp, #3596]
	cbnz	w9, LBB1_3211
; %bb.3210:
	ldr	w9, [sp, #3600]
	ldr	w10, [sp, #3584]
	ldr	w11, [sp, #3580]
	add	w10, w10, w11
	lsr	w10, w10, #6
	str	w9, [sp, #3712]
	str	wzr, [sp, #3708]
	str	w10, [sp, #3704]
	ldr	w9, [sp, #3712]
	ldr	w10, [sp, #3708]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #3704]
	add	w9, w9, w10
	str	w9, [sp, #3612]
	b	LBB1_3253
LBB1_3211:
	ldr	w9, [sp, #3584]
	mov	w10, #1073741824                ; =0x40000000
	add	w9, w9, w10
	ldr	w10, [sp, #3580]
	add	w9, w9, w10
	str	w9, [sp, #3576]
	ldr	w9, [sp, #3596]
	str	w9, [sp, #3588]
	b	LBB1_3215
LBB1_3212:
	ldr	w9, [sp, #3584]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #3584]
	ldr	w9, [sp, #3584]
	ldr	w10, [sp, #3580]
	add	w9, w9, w10
	lsl	w9, w9, #1
	str	w9, [sp, #3576]
	ldr	w9, [sp, #3588]
	sub	w9, w9, #1
	str	w9, [sp, #3588]
	ldr	w9, [sp, #3576]
	tbz	w9, #31, LBB1_3214
; %bb.3213:
	ldr	w9, [sp, #3584]
	ldr	w10, [sp, #3580]
	add	w9, w9, w10
	str	w9, [sp, #3576]
	ldr	w9, [sp, #3588]
	add	w9, w9, #1
	str	w9, [sp, #3588]
LBB1_3214:
	b	LBB1_3215
LBB1_3215:
	ldr	w9, [sp, #3600]
	ldr	w10, [sp, #3588]
	ldr	w11, [sp, #3576]
	str	w9, [sp, #3644]
	str	w10, [sp, #3640]
	str	w11, [sp, #3636]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #3632]
	ldr	w9, [sp, #3632]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #3628]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #3624]
	ldr	w9, [sp, #3628]
	cbnz	w9, LBB1_3227
; %bb.3216:
	ldr	w9, [sp, #3632]
	cmp	w9, #1
	b.ne	LBB1_3218
; %bb.3217:
	str	wzr, [sp, #3624]
	b	LBB1_3226
LBB1_3218:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #3624]
	ldr	w9, [sp, #3644]
	cbz	w9, LBB1_3222
; %bb.3219:
	ldr	w9, [sp, #3632]
	cmp	w9, #3
	b.ne	LBB1_3221
; %bb.3220:
	str	wzr, [sp, #3624]
LBB1_3221:
	b	LBB1_3225
LBB1_3222:
	ldr	w9, [sp, #3632]
	cmp	w9, #2
	b.ne	LBB1_3224
; %bb.3223:
	str	wzr, [sp, #3624]
LBB1_3224:
	b	LBB1_3225
LBB1_3225:
	b	LBB1_3226
LBB1_3226:
	b	LBB1_3227
LBB1_3227:
	ldr	w9, [sp, #3636]
	and	w9, w9, #0x7f
	str	w9, [sp, #3620]
	ldr	w9, [sp, #3640]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_3247
; %bb.3228:
	ldr	w9, [sp, #3640]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_3231
; %bb.3229:
	ldr	w9, [sp, #3640]
	cmp	w9, #253
	b.ne	LBB1_3232
; %bb.3230:
	ldr	w9, [sp, #3636]
	ldr	w10, [sp, #3624]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_3232
LBB1_3231:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #3700]
	ldr	w9, [sp, #3700]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #3644]
	str	w9, [sp, #3696]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #3692]
	str	wzr, [sp, #3688]
	ldr	w9, [sp, #3696]
	ldr	w10, [sp, #3692]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #3688]
	add	w9, w9, w10
	ldr	w10, [sp, #3624]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #3648]
	b	LBB1_3252
LBB1_3232:
	ldr	w9, [sp, #3640]
	tbz	w9, #31, LBB1_3246
; %bb.3233:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_3236
; %bb.3234:
	ldr	w10, [sp, #3640]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_3236
; %bb.3235:
	ldr	w9, [sp, #3636]
	ldr	w10, [sp, #3624]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_3236:
	and	w9, w9, #0x1
	str	w9, [sp, #3616]
	ldr	w9, [sp, #3636]
	ldr	w10, [sp, #3640]
	neg	w10, w10
	str	w9, [sp, #3684]
	str	w10, [sp, #3680]
	add	x9, sp, #3636
	str	x9, [x8, #3480]
	ldr	w9, [sp, #3680]
	cbnz	w9, LBB1_3238
; %bb.3237:
	ldr	w9, [sp, #3684]
	str	w9, [sp, #3668]
	b	LBB1_3242
LBB1_3238:
	ldr	w9, [sp, #3680]
	cmp	w9, #32
	b.ge	LBB1_3240
; %bb.3239:
	ldr	w9, [sp, #3684]
	ldr	w10, [sp, #3680]
	lsr	w9, w9, w10
	ldr	w10, [sp, #3684]
	ldr	w11, [sp, #3680]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #3668]
	b	LBB1_3241
LBB1_3240:
	ldr	w9, [sp, #3684]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #3668]
LBB1_3241:
	b	LBB1_3242
LBB1_3242:                              ; %shift32RightJamming.exit108
	ldr	w9, [sp, #3668]
	ldr	x10, [x8, #3480]
	str	w9, [x10]
	str	wzr, [sp, #3640]
	ldr	w9, [sp, #3636]
	and	w9, w9, #0x7f
	str	w9, [sp, #3620]
	ldr	w9, [sp, #3616]
	cbz	w9, LBB1_3245
; %bb.3243:
	ldr	w9, [sp, #3620]
	cbz	w9, LBB1_3245
; %bb.3244:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #3664]
	ldr	w9, [sp, #3664]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3245:
	b	LBB1_3246
LBB1_3246:
	b	LBB1_3247
LBB1_3247:
	ldr	w9, [sp, #3620]
	cbz	w9, LBB1_3249
; %bb.3248:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3249:
	ldr	w9, [sp, #3636]
	ldr	w10, [sp, #3624]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #3636]
	ldr	w9, [sp, #3620]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #3628]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #3636]
	and	w9, w10, w9
	str	w9, [sp, #3636]
	ldr	w9, [sp, #3636]
	cbnz	w9, LBB1_3251
; %bb.3250:
	str	wzr, [sp, #3640]
LBB1_3251:
	ldr	w9, [sp, #3644]
	ldr	w10, [sp, #3640]
	ldr	w11, [sp, #3636]
	str	w9, [sp, #3660]
	str	w10, [sp, #3656]
	str	w11, [sp, #3652]
	ldr	w9, [sp, #3660]
	ldr	w10, [sp, #3656]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #3652]
	add	w9, w9, w10
	str	w9, [sp, #3648]
LBB1_3252:                              ; %roundAndPackFloat32.exit107
	ldr	w9, [sp, #3648]
	str	w9, [sp, #3612]
LBB1_3253:                              ; %addFloat32Sigs.exit106
	ldr	w9, [sp, #3612]
	str	w9, [sp, #3568]
LBB1_3254:                              ; %float32_sub.exit
	ldr	w9, [sp, #3568]
	fmov	s1, w9
	fmov	w9, s0
	fmov	w10, s1
	str	w9, [sp, #3160]
	str	w10, [sp, #3156]
	ldr	w9, [sp, #3160]
	str	w9, [sp, #3548]
	ldr	w9, [sp, #3548]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #3128]
	ldr	w9, [sp, #3160]
	str	w9, [sp, #3544]
	ldr	w9, [sp, #3544]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #3140]
	ldr	w9, [sp, #3160]
	str	w9, [sp, #3540]
	ldr	w9, [sp, #3540]
	lsr	w9, w9, #31
	str	w9, [sp, #3152]
	ldr	w9, [sp, #3156]
	str	w9, [sp, #3536]
	ldr	w9, [sp, #3536]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #3124]
	ldr	w9, [sp, #3156]
	str	w9, [sp, #3532]
	ldr	w9, [sp, #3532]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #3136]
	ldr	w9, [sp, #3156]
	str	w9, [sp, #3528]
	ldr	w9, [sp, #3528]
	lsr	w9, w9, #31
	str	w9, [sp, #3148]
	ldr	w9, [sp, #3152]
	ldr	w10, [sp, #3148]
	eor	w9, w9, w10
	str	w9, [sp, #3144]
	ldr	w9, [sp, #3140]
	cmp	w9, #255
	b.ne	LBB1_3288
; %bb.3255:
	ldr	w9, [sp, #3128]
	cbnz	w9, LBB1_3258
; %bb.3256:
	ldr	w9, [sp, #3136]
	cmp	w9, #255
	b.ne	LBB1_3285
; %bb.3257:
	ldr	w9, [sp, #3124]
	cbz	w9, LBB1_3285
LBB1_3258:
	ldr	w9, [sp, #3160]
	ldr	w10, [sp, #3156]
	str	w9, [sp, #3500]
	str	w10, [sp, #3496]
	ldr	w9, [sp, #3500]
	str	w9, [sp, #3524]
	ldr	w9, [sp, #3524]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3492]
	ldr	w9, [sp, #3500]
	str	w9, [sp, #3520]
	ldr	w9, [sp, #3520]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3260
; %bb.3259:
	ldr	w9, [sp, #3520]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3260:                              ; %float32_is_signaling_nan.exit105
	and	w9, w9, #0x1
	str	w9, [sp, #3488]
	ldr	w9, [sp, #3496]
	str	w9, [sp, #3516]
	ldr	w9, [sp, #3516]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3484]
	ldr	w9, [sp, #3496]
	str	w9, [sp, #3512]
	ldr	w9, [sp, #3512]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3262
; %bb.3261:
	ldr	w9, [sp, #3512]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3262:                              ; %float32_is_signaling_nan.exit104
	and	w9, w9, #0x1
	str	w9, [sp, #3480]
	ldr	w9, [sp, #3500]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3500]
	ldr	w9, [sp, #3496]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3496]
	ldr	w9, [sp, #3488]
	ldr	w10, [sp, #3480]
	orr	w9, w9, w10
	cbz	w9, LBB1_3264
; %bb.3263:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #3508]
	ldr	w9, [sp, #3508]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3264:
	ldr	w9, [sp, #3488]
	cbz	w9, LBB1_3271
; %bb.3265:
	ldr	w9, [sp, #3480]
	cbz	w9, LBB1_3267
; %bb.3266:
	b	LBB1_3275
LBB1_3267:
	ldr	w9, [sp, #3484]
	cbz	w9, LBB1_3269
; %bb.3268:
	ldr	w9, [sp, #3496]
	b	LBB1_3270
LBB1_3269:
	ldr	w9, [sp, #3500]
LBB1_3270:
	str	w9, [sp, #3504]
	b	LBB1_3284
LBB1_3271:
	ldr	w9, [sp, #3492]
	cbz	w9, LBB1_3283
; %bb.3272:
	ldr	w9, [sp, #3480]
	ldr	w10, [sp, #3484]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3274
; %bb.3273:
	ldr	w9, [sp, #3500]
	str	w9, [sp, #3504]
	b	LBB1_3284
LBB1_3274:
	b	LBB1_3275
LBB1_3275:
	ldr	w9, [sp, #3500]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3496]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3277
; %bb.3276:
	ldr	w9, [sp, #3496]
	str	w9, [sp, #3504]
	b	LBB1_3284
LBB1_3277:
	ldr	w9, [sp, #3496]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3500]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3279
; %bb.3278:
	ldr	w9, [sp, #3500]
	str	w9, [sp, #3504]
	b	LBB1_3284
LBB1_3279:
	ldr	w9, [sp, #3500]
	ldr	w10, [sp, #3496]
	cmp	w9, w10
	b.hs	LBB1_3281
; %bb.3280:
	ldr	w9, [sp, #3500]
	b	LBB1_3282
LBB1_3281:
	ldr	w9, [sp, #3496]
LBB1_3282:
	str	w9, [sp, #3504]
	b	LBB1_3284
LBB1_3283:
	ldr	w9, [sp, #3496]
	str	w9, [sp, #3504]
LBB1_3284:                              ; %propagateFloat32NaN.exit103
	ldr	w9, [sp, #3504]
	str	w9, [sp, #3164]
	b	LBB1_3376
LBB1_3285:
	ldr	w9, [sp, #3136]
	ldr	w10, [sp, #3124]
	orr	w9, w9, w10
	cbnz	w9, LBB1_3287
; %bb.3286:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #3476]
	ldr	w9, [sp, #3476]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #3164]
	b	LBB1_3376
LBB1_3287:
	ldr	w9, [sp, #3144]
	str	w9, [sp, #3472]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #3468]
	str	wzr, [sp, #3464]
	ldr	w9, [sp, #3472]
	ldr	w10, [sp, #3468]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #3464]
	add	w9, w9, w10
	str	w9, [sp, #3164]
	b	LBB1_3376
LBB1_3288:
	ldr	w9, [sp, #3136]
	cmp	w9, #255
	b.ne	LBB1_3320
; %bb.3289:
	ldr	w9, [sp, #3124]
	cbz	w9, LBB1_3317
; %bb.3290:
	ldr	w9, [sp, #3160]
	ldr	w10, [sp, #3156]
	str	w9, [sp, #3436]
	str	w10, [sp, #3432]
	ldr	w9, [sp, #3436]
	str	w9, [sp, #3460]
	ldr	w9, [sp, #3460]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3428]
	ldr	w9, [sp, #3436]
	str	w9, [sp, #3456]
	ldr	w9, [sp, #3456]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3292
; %bb.3291:
	ldr	w9, [sp, #3456]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3292:                              ; %float32_is_signaling_nan.exit102
	and	w9, w9, #0x1
	str	w9, [sp, #3424]
	ldr	w9, [sp, #3432]
	str	w9, [sp, #3452]
	ldr	w9, [sp, #3452]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3420]
	ldr	w9, [sp, #3432]
	str	w9, [sp, #3448]
	ldr	w9, [sp, #3448]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3294
; %bb.3293:
	ldr	w9, [sp, #3448]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3294:                              ; %float32_is_signaling_nan.exit101
	and	w9, w9, #0x1
	str	w9, [sp, #3416]
	ldr	w9, [sp, #3436]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3436]
	ldr	w9, [sp, #3432]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3432]
	ldr	w9, [sp, #3424]
	ldr	w10, [sp, #3416]
	orr	w9, w9, w10
	cbz	w9, LBB1_3296
; %bb.3295:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #3444]
	ldr	w9, [sp, #3444]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3296:
	ldr	w9, [sp, #3424]
	cbz	w9, LBB1_3303
; %bb.3297:
	ldr	w9, [sp, #3416]
	cbz	w9, LBB1_3299
; %bb.3298:
	b	LBB1_3307
LBB1_3299:
	ldr	w9, [sp, #3420]
	cbz	w9, LBB1_3301
; %bb.3300:
	ldr	w9, [sp, #3432]
	b	LBB1_3302
LBB1_3301:
	ldr	w9, [sp, #3436]
LBB1_3302:
	str	w9, [sp, #3440]
	b	LBB1_3316
LBB1_3303:
	ldr	w9, [sp, #3428]
	cbz	w9, LBB1_3315
; %bb.3304:
	ldr	w9, [sp, #3416]
	ldr	w10, [sp, #3420]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3306
; %bb.3305:
	ldr	w9, [sp, #3436]
	str	w9, [sp, #3440]
	b	LBB1_3316
LBB1_3306:
	b	LBB1_3307
LBB1_3307:
	ldr	w9, [sp, #3436]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3432]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3309
; %bb.3308:
	ldr	w9, [sp, #3432]
	str	w9, [sp, #3440]
	b	LBB1_3316
LBB1_3309:
	ldr	w9, [sp, #3432]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3436]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3311
; %bb.3310:
	ldr	w9, [sp, #3436]
	str	w9, [sp, #3440]
	b	LBB1_3316
LBB1_3311:
	ldr	w9, [sp, #3436]
	ldr	w10, [sp, #3432]
	cmp	w9, w10
	b.hs	LBB1_3313
; %bb.3312:
	ldr	w9, [sp, #3436]
	b	LBB1_3314
LBB1_3313:
	ldr	w9, [sp, #3432]
LBB1_3314:
	str	w9, [sp, #3440]
	b	LBB1_3316
LBB1_3315:
	ldr	w9, [sp, #3432]
	str	w9, [sp, #3440]
LBB1_3316:                              ; %propagateFloat32NaN.exit100
	ldr	w9, [sp, #3440]
	str	w9, [sp, #3164]
	b	LBB1_3376
LBB1_3317:
	ldr	w9, [sp, #3140]
	ldr	w10, [sp, #3128]
	orr	w9, w9, w10
	cbnz	w9, LBB1_3319
; %bb.3318:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #3412]
	ldr	w9, [sp, #3412]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #3164]
	b	LBB1_3376
LBB1_3319:
	ldr	w9, [sp, #3144]
	str	w9, [sp, #3408]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #3404]
	str	wzr, [sp, #3400]
	ldr	w9, [sp, #3408]
	ldr	w10, [sp, #3404]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #3400]
	add	w9, w9, w10
	str	w9, [sp, #3164]
	b	LBB1_3376
LBB1_3320:
	ldr	w9, [sp, #3140]
	cbnz	w9, LBB1_3328
; %bb.3321:
	ldr	w9, [sp, #3128]
	cbnz	w9, LBB1_3323
; %bb.3322:
	ldr	w9, [sp, #3144]
	str	w9, [sp, #3396]
	str	wzr, [sp, #3392]
	str	wzr, [sp, #3388]
	ldr	w9, [sp, #3396]
	ldr	w10, [sp, #3392]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #3388]
	add	w9, w9, w10
	str	w9, [sp, #3164]
	b	LBB1_3376
LBB1_3323:
	ldr	w9, [sp, #3128]
	str	w9, [sp, #3376]
	add	x9, sp, #3140
	str	x9, [x8, #3176]
	add	x9, sp, #3128
	str	x9, [x8, #3168]
	ldr	w9, [sp, #3376]
	str	w9, [sp, #3384]
	str	wzr, [sp, #3380]
	ldr	w9, [sp, #3384]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_3325
; %bb.3324:
	ldr	w9, [sp, #3380]
	add	w9, w9, #16
	str	w9, [sp, #3380]
	ldr	w9, [sp, #3384]
	lsl	w9, w9, #16
	str	w9, [sp, #3384]
LBB1_3325:
	ldr	w9, [sp, #3384]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_3327
; %bb.3326:
	ldr	w9, [sp, #3380]
	add	w9, w9, #8
	str	w9, [sp, #3380]
	ldr	w9, [sp, #3384]
	lsl	w9, w9, #8
	str	w9, [sp, #3384]
LBB1_3327:                              ; %countLeadingZeros32.exit99
	ldr	w9, [sp, #3384]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #3380]
	add	w9, w10, w9
	str	w9, [sp, #3380]
	ldr	w9, [sp, #3380]
	sub	w9, w9, #8
	str	w9, [sp, #3356]
	ldr	w9, [sp, #3376]
	ldr	w10, [sp, #3356]
	lsl	w9, w9, w10
	ldr	x10, [x8, #3168]
	str	w9, [x10]
	ldr	w9, [sp, #3356]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #3176]
	str	w9, [x10]
LBB1_3328:
	ldr	w9, [sp, #3136]
	cbnz	w9, LBB1_3336
; %bb.3329:
	ldr	w9, [sp, #3124]
	cbnz	w9, LBB1_3331
; %bb.3330:
	ldr	w9, [sp, #3144]
	str	w9, [sp, #3352]
	str	wzr, [sp, #3348]
	str	wzr, [sp, #3344]
	ldr	w9, [sp, #3352]
	ldr	w10, [sp, #3348]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #3344]
	add	w9, w9, w10
	str	w9, [sp, #3164]
	b	LBB1_3376
LBB1_3331:
	ldr	w9, [sp, #3124]
	str	w9, [sp, #3332]
	add	x9, sp, #3136
	str	x9, [x8, #3128]
	add	x9, sp, #3124
	str	x9, [x8, #3120]
	ldr	w9, [sp, #3332]
	str	w9, [sp, #3340]
	str	wzr, [sp, #3336]
	ldr	w9, [sp, #3340]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_3333
; %bb.3332:
	ldr	w9, [sp, #3336]
	add	w9, w9, #16
	str	w9, [sp, #3336]
	ldr	w9, [sp, #3340]
	lsl	w9, w9, #16
	str	w9, [sp, #3340]
LBB1_3333:
	ldr	w9, [sp, #3340]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_3335
; %bb.3334:
	ldr	w9, [sp, #3336]
	add	w9, w9, #8
	str	w9, [sp, #3336]
	ldr	w9, [sp, #3340]
	lsl	w9, w9, #8
	str	w9, [sp, #3340]
LBB1_3335:                              ; %countLeadingZeros32.exit98
	ldr	w9, [sp, #3340]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #3336]
	add	w9, w10, w9
	str	w9, [sp, #3336]
	ldr	w9, [sp, #3336]
	sub	w9, w9, #8
	str	w9, [sp, #3308]
	ldr	w9, [sp, #3332]
	ldr	w10, [sp, #3308]
	lsl	w9, w9, w10
	ldr	x10, [x8, #3120]
	str	w9, [x10]
	ldr	w9, [sp, #3308]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #3128]
	str	w9, [x10]
LBB1_3336:
	ldr	w9, [sp, #3140]
	ldr	w10, [sp, #3136]
	add	w9, w9, w10
	sub	w9, w9, #127
	str	w9, [sp, #3132]
	ldr	w9, [sp, #3128]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #7
	str	w9, [sp, #3128]
	ldr	w9, [sp, #3124]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #8
	str	w9, [sp, #3124]
	ldr	w9, [sp, #3128]
	ldr	w10, [sp, #3124]
	str	w9, [sp, #3304]
	str	w10, [sp, #3300]
	add	x9, sp, #3120
	str	x9, [x8, #3096]
	add	x9, sp, #3116
	str	x9, [x8, #3088]
	ldr	w9, [sp, #3304]
	strh	w9, [sp, #3276]
	ldr	w9, [sp, #3304]
	lsr	w9, w9, #16
	strh	w9, [sp, #3278]
	ldr	w9, [sp, #3300]
	strh	w9, [sp, #3272]
	ldr	w9, [sp, #3300]
	lsr	w9, w9, #16
	strh	w9, [sp, #3274]
	ldrh	w9, [sp, #3276]
	ldrh	w10, [sp, #3272]
	mul	w9, w9, w10
	str	w9, [sp, #3256]
	ldrh	w9, [sp, #3276]
	ldrh	w10, [sp, #3274]
	mul	w9, w9, w10
	str	w9, [sp, #3264]
	ldrh	w9, [sp, #3278]
	ldrh	w10, [sp, #3272]
	mul	w9, w9, w10
	str	w9, [sp, #3260]
	ldrh	w9, [sp, #3278]
	ldrh	w10, [sp, #3274]
	mul	w9, w9, w10
	str	w9, [sp, #3268]
	ldr	w9, [sp, #3260]
	ldr	w10, [sp, #3264]
	add	w9, w10, w9
	str	w9, [sp, #3264]
	ldr	w9, [sp, #3264]
	ldr	w10, [sp, #3260]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #3264]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #3268]
	add	w9, w10, w9
	str	w9, [sp, #3268]
	ldr	w9, [sp, #3264]
	lsl	w9, w9, #16
	str	w9, [sp, #3264]
	ldr	w9, [sp, #3264]
	ldr	w10, [sp, #3256]
	add	w9, w10, w9
	str	w9, [sp, #3256]
	ldr	w9, [sp, #3256]
	ldr	w10, [sp, #3264]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #3268]
	add	w9, w10, w9
	str	w9, [sp, #3268]
	ldr	w9, [sp, #3256]
	ldr	x10, [x8, #3088]
	str	w9, [x10]
	ldr	w9, [sp, #3268]
	ldr	x10, [x8, #3096]
	str	w9, [x10]
	ldr	w9, [sp, #3116]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	ldr	w10, [sp, #3120]
	orr	w9, w10, w9
	str	w9, [sp, #3120]
	ldr	w9, [sp, #3120]
	cmp	wzr, w9, lsl #1
	b.gt	LBB1_3338
; %bb.3337:
	ldr	w9, [sp, #3120]
	lsl	w9, w9, #1
	str	w9, [sp, #3120]
	ldr	w9, [sp, #3132]
	sub	w9, w9, #1
	str	w9, [sp, #3132]
LBB1_3338:
	ldr	w9, [sp, #3144]
	ldr	w10, [sp, #3132]
	ldr	w11, [sp, #3120]
	str	w9, [sp, #3196]
	str	w10, [sp, #3192]
	str	w11, [sp, #3188]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #3184]
	ldr	w9, [sp, #3184]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #3180]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #3176]
	ldr	w9, [sp, #3180]
	cbnz	w9, LBB1_3350
; %bb.3339:
	ldr	w9, [sp, #3184]
	cmp	w9, #1
	b.ne	LBB1_3341
; %bb.3340:
	str	wzr, [sp, #3176]
	b	LBB1_3349
LBB1_3341:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #3176]
	ldr	w9, [sp, #3196]
	cbz	w9, LBB1_3345
; %bb.3342:
	ldr	w9, [sp, #3184]
	cmp	w9, #3
	b.ne	LBB1_3344
; %bb.3343:
	str	wzr, [sp, #3176]
LBB1_3344:
	b	LBB1_3348
LBB1_3345:
	ldr	w9, [sp, #3184]
	cmp	w9, #2
	b.ne	LBB1_3347
; %bb.3346:
	str	wzr, [sp, #3176]
LBB1_3347:
	b	LBB1_3348
LBB1_3348:
	b	LBB1_3349
LBB1_3349:
	b	LBB1_3350
LBB1_3350:
	ldr	w9, [sp, #3188]
	and	w9, w9, #0x7f
	str	w9, [sp, #3172]
	ldr	w9, [sp, #3192]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_3370
; %bb.3351:
	ldr	w9, [sp, #3192]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_3354
; %bb.3352:
	ldr	w9, [sp, #3192]
	cmp	w9, #253
	b.ne	LBB1_3355
; %bb.3353:
	ldr	w9, [sp, #3188]
	ldr	w10, [sp, #3176]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_3355
LBB1_3354:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #3252]
	ldr	w9, [sp, #3252]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #3196]
	str	w9, [sp, #3248]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #3244]
	str	wzr, [sp, #3240]
	ldr	w9, [sp, #3248]
	ldr	w10, [sp, #3244]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #3240]
	add	w9, w9, w10
	ldr	w10, [sp, #3176]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #3200]
	b	LBB1_3375
LBB1_3355:
	ldr	w9, [sp, #3192]
	tbz	w9, #31, LBB1_3369
; %bb.3356:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_3359
; %bb.3357:
	ldr	w10, [sp, #3192]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_3359
; %bb.3358:
	ldr	w9, [sp, #3188]
	ldr	w10, [sp, #3176]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_3359:
	and	w9, w9, #0x1
	str	w9, [sp, #3168]
	ldr	w9, [sp, #3188]
	ldr	w10, [sp, #3192]
	neg	w10, w10
	str	w9, [sp, #3236]
	str	w10, [sp, #3232]
	add	x9, sp, #3188
	str	x9, [x8, #3032]
	ldr	w9, [sp, #3232]
	cbnz	w9, LBB1_3361
; %bb.3360:
	ldr	w9, [sp, #3236]
	str	w9, [sp, #3220]
	b	LBB1_3365
LBB1_3361:
	ldr	w9, [sp, #3232]
	cmp	w9, #32
	b.ge	LBB1_3363
; %bb.3362:
	ldr	w9, [sp, #3236]
	ldr	w10, [sp, #3232]
	lsr	w9, w9, w10
	ldr	w10, [sp, #3236]
	ldr	w11, [sp, #3232]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #3220]
	b	LBB1_3364
LBB1_3363:
	ldr	w9, [sp, #3236]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #3220]
LBB1_3364:
	b	LBB1_3365
LBB1_3365:                              ; %shift32RightJamming.exit97
	ldr	w9, [sp, #3220]
	ldr	x10, [x8, #3032]
	str	w9, [x10]
	str	wzr, [sp, #3192]
	ldr	w9, [sp, #3188]
	and	w9, w9, #0x7f
	str	w9, [sp, #3172]
	ldr	w9, [sp, #3168]
	cbz	w9, LBB1_3368
; %bb.3366:
	ldr	w9, [sp, #3172]
	cbz	w9, LBB1_3368
; %bb.3367:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #3216]
	ldr	w9, [sp, #3216]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3368:
	b	LBB1_3369
LBB1_3369:
	b	LBB1_3370
LBB1_3370:
	ldr	w9, [sp, #3172]
	cbz	w9, LBB1_3372
; %bb.3371:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3372:
	ldr	w9, [sp, #3188]
	ldr	w10, [sp, #3176]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #3188]
	ldr	w9, [sp, #3172]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #3180]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #3188]
	and	w9, w10, w9
	str	w9, [sp, #3188]
	ldr	w9, [sp, #3188]
	cbnz	w9, LBB1_3374
; %bb.3373:
	str	wzr, [sp, #3192]
LBB1_3374:
	ldr	w9, [sp, #3196]
	ldr	w10, [sp, #3192]
	ldr	w11, [sp, #3188]
	str	w9, [sp, #3212]
	str	w10, [sp, #3208]
	str	w11, [sp, #3204]
	ldr	w9, [sp, #3212]
	ldr	w10, [sp, #3208]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #3204]
	add	w9, w9, w10
	str	w9, [sp, #3200]
LBB1_3375:                              ; %roundAndPackFloat32.exit96
	ldr	w9, [sp, #3200]
	str	w9, [sp, #3164]
LBB1_3376:                              ; %float32_mul.exit
	ldr	w9, [sp, #3164]
	fmov	s0, w9
	fmov	w9, s0
	str	w9, [sp, #2440]
	mov	w9, #37990                      ; =0x9466
	movk	w9, #20409, lsl #16
	str	w9, [sp, #2436]
	ldr	w9, [sp, #2440]
	str	w9, [sp, #3112]
	ldr	w9, [sp, #3112]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #2408]
	ldr	w9, [sp, #2440]
	str	w9, [sp, #3108]
	ldr	w9, [sp, #3108]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #2420]
	ldr	w9, [sp, #2440]
	str	w9, [sp, #3104]
	ldr	w9, [sp, #3104]
	lsr	w9, w9, #31
	str	w9, [sp, #2432]
	ldr	w9, [sp, #2436]
	str	w9, [sp, #3100]
	ldr	w9, [sp, #3100]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #2404]
	ldr	w9, [sp, #2436]
	str	w9, [sp, #3096]
	ldr	w9, [sp, #3096]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #2416]
	ldr	w9, [sp, #2436]
	str	w9, [sp, #3092]
	ldr	w9, [sp, #3092]
	lsr	w9, w9, #31
	str	w9, [sp, #2428]
	ldr	w9, [sp, #2432]
	ldr	w10, [sp, #2428]
	eor	w9, w9, w10
	str	w9, [sp, #2424]
	ldr	w9, [sp, #2420]
	cmp	w9, #255
	b.ne	LBB1_3436
; %bb.3377:
	ldr	w9, [sp, #2408]
	cbz	w9, LBB1_3405
; %bb.3378:
	ldr	w9, [sp, #2440]
	ldr	w10, [sp, #2436]
	str	w9, [sp, #3064]
	str	w10, [sp, #3060]
	ldr	w9, [sp, #3064]
	str	w9, [sp, #3088]
	ldr	w9, [sp, #3088]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3056]
	ldr	w9, [sp, #3064]
	str	w9, [sp, #3084]
	ldr	w9, [sp, #3084]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3380
; %bb.3379:
	ldr	w9, [sp, #3084]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3380:                              ; %float32_is_signaling_nan.exit95
	and	w9, w9, #0x1
	str	w9, [sp, #3052]
	ldr	w9, [sp, #3060]
	str	w9, [sp, #3080]
	ldr	w9, [sp, #3080]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3048]
	ldr	w9, [sp, #3060]
	str	w9, [sp, #3076]
	ldr	w9, [sp, #3076]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3382
; %bb.3381:
	ldr	w9, [sp, #3076]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3382:                              ; %float32_is_signaling_nan.exit94
	and	w9, w9, #0x1
	str	w9, [sp, #3044]
	ldr	w9, [sp, #3064]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3064]
	ldr	w9, [sp, #3060]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3060]
	ldr	w9, [sp, #3052]
	ldr	w10, [sp, #3044]
	orr	w9, w9, w10
	cbz	w9, LBB1_3384
; %bb.3383:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #3072]
	ldr	w9, [sp, #3072]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3384:
	ldr	w9, [sp, #3052]
	cbz	w9, LBB1_3391
; %bb.3385:
	ldr	w9, [sp, #3044]
	cbz	w9, LBB1_3387
; %bb.3386:
	b	LBB1_3395
LBB1_3387:
	ldr	w9, [sp, #3048]
	cbz	w9, LBB1_3389
; %bb.3388:
	ldr	w9, [sp, #3060]
	b	LBB1_3390
LBB1_3389:
	ldr	w9, [sp, #3064]
LBB1_3390:
	str	w9, [sp, #3068]
	b	LBB1_3404
LBB1_3391:
	ldr	w9, [sp, #3056]
	cbz	w9, LBB1_3403
; %bb.3392:
	ldr	w9, [sp, #3044]
	ldr	w10, [sp, #3048]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3394
; %bb.3393:
	ldr	w9, [sp, #3064]
	str	w9, [sp, #3068]
	b	LBB1_3404
LBB1_3394:
	b	LBB1_3395
LBB1_3395:
	ldr	w9, [sp, #3064]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3060]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3397
; %bb.3396:
	ldr	w9, [sp, #3060]
	str	w9, [sp, #3068]
	b	LBB1_3404
LBB1_3397:
	ldr	w9, [sp, #3060]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3064]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3399
; %bb.3398:
	ldr	w9, [sp, #3064]
	str	w9, [sp, #3068]
	b	LBB1_3404
LBB1_3399:
	ldr	w9, [sp, #3064]
	ldr	w10, [sp, #3060]
	cmp	w9, w10
	b.hs	LBB1_3401
; %bb.3400:
	ldr	w9, [sp, #3064]
	b	LBB1_3402
LBB1_3401:
	ldr	w9, [sp, #3060]
LBB1_3402:
	str	w9, [sp, #3068]
	b	LBB1_3404
LBB1_3403:
	ldr	w9, [sp, #3060]
	str	w9, [sp, #3068]
LBB1_3404:                              ; %propagateFloat32NaN.exit93
	ldr	w9, [sp, #3068]
	str	w9, [sp, #2444]
	b	LBB1_3541
LBB1_3405:
	ldr	w9, [sp, #2416]
	cmp	w9, #255
	b.ne	LBB1_3435
; %bb.3406:
	ldr	w9, [sp, #2404]
	cbz	w9, LBB1_3434
; %bb.3407:
	ldr	w9, [sp, #2440]
	ldr	w10, [sp, #2436]
	str	w9, [sp, #3016]
	str	w10, [sp, #3012]
	ldr	w9, [sp, #3016]
	str	w9, [sp, #3040]
	ldr	w9, [sp, #3040]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3008]
	ldr	w9, [sp, #3016]
	str	w9, [sp, #3036]
	ldr	w9, [sp, #3036]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3409
; %bb.3408:
	ldr	w9, [sp, #3036]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3409:                              ; %float32_is_signaling_nan.exit92
	and	w9, w9, #0x1
	str	w9, [sp, #3004]
	ldr	w9, [sp, #3012]
	str	w9, [sp, #3032]
	ldr	w9, [sp, #3032]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #3000]
	ldr	w9, [sp, #3012]
	str	w9, [sp, #3028]
	ldr	w9, [sp, #3028]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3411
; %bb.3410:
	ldr	w9, [sp, #3028]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3411:                              ; %float32_is_signaling_nan.exit91
	and	w9, w9, #0x1
	str	w9, [sp, #2996]
	ldr	w9, [sp, #3016]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3016]
	ldr	w9, [sp, #3012]
	orr	w9, w9, #0x400000
	str	w9, [sp, #3012]
	ldr	w9, [sp, #3004]
	ldr	w10, [sp, #2996]
	orr	w9, w9, w10
	cbz	w9, LBB1_3413
; %bb.3412:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #3024]
	ldr	w9, [sp, #3024]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3413:
	ldr	w9, [sp, #3004]
	cbz	w9, LBB1_3420
; %bb.3414:
	ldr	w9, [sp, #2996]
	cbz	w9, LBB1_3416
; %bb.3415:
	b	LBB1_3424
LBB1_3416:
	ldr	w9, [sp, #3000]
	cbz	w9, LBB1_3418
; %bb.3417:
	ldr	w9, [sp, #3012]
	b	LBB1_3419
LBB1_3418:
	ldr	w9, [sp, #3016]
LBB1_3419:
	str	w9, [sp, #3020]
	b	LBB1_3433
LBB1_3420:
	ldr	w9, [sp, #3008]
	cbz	w9, LBB1_3432
; %bb.3421:
	ldr	w9, [sp, #2996]
	ldr	w10, [sp, #3000]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3423
; %bb.3422:
	ldr	w9, [sp, #3016]
	str	w9, [sp, #3020]
	b	LBB1_3433
LBB1_3423:
	b	LBB1_3424
LBB1_3424:
	ldr	w9, [sp, #3016]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3012]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3426
; %bb.3425:
	ldr	w9, [sp, #3012]
	str	w9, [sp, #3020]
	b	LBB1_3433
LBB1_3426:
	ldr	w9, [sp, #3012]
	lsl	w9, w9, #1
	ldr	w10, [sp, #3016]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3428
; %bb.3427:
	ldr	w9, [sp, #3016]
	str	w9, [sp, #3020]
	b	LBB1_3433
LBB1_3428:
	ldr	w9, [sp, #3016]
	ldr	w10, [sp, #3012]
	cmp	w9, w10
	b.hs	LBB1_3430
; %bb.3429:
	ldr	w9, [sp, #3016]
	b	LBB1_3431
LBB1_3430:
	ldr	w9, [sp, #3012]
LBB1_3431:
	str	w9, [sp, #3020]
	b	LBB1_3433
LBB1_3432:
	ldr	w9, [sp, #3012]
	str	w9, [sp, #3020]
LBB1_3433:                              ; %propagateFloat32NaN.exit90
	ldr	w9, [sp, #3020]
	str	w9, [sp, #2444]
	b	LBB1_3541
LBB1_3434:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #2992]
	ldr	w9, [sp, #2992]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #2444]
	b	LBB1_3541
LBB1_3435:
	ldr	w9, [sp, #2424]
	str	w9, [sp, #2988]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #2984]
	str	wzr, [sp, #2980]
	ldr	w9, [sp, #2988]
	ldr	w10, [sp, #2984]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #2980]
	add	w9, w9, w10
	str	w9, [sp, #2444]
	b	LBB1_3541
LBB1_3436:
	ldr	w9, [sp, #2416]
	cmp	w9, #255
	b.ne	LBB1_3466
; %bb.3437:
	ldr	w9, [sp, #2404]
	cbz	w9, LBB1_3465
; %bb.3438:
	ldr	w9, [sp, #2440]
	ldr	w10, [sp, #2436]
	str	w9, [sp, #2952]
	str	w10, [sp, #2948]
	ldr	w9, [sp, #2952]
	str	w9, [sp, #2976]
	ldr	w9, [sp, #2976]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #2944]
	ldr	w9, [sp, #2952]
	str	w9, [sp, #2972]
	ldr	w9, [sp, #2972]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3440
; %bb.3439:
	ldr	w9, [sp, #2972]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3440:                              ; %float32_is_signaling_nan.exit89
	and	w9, w9, #0x1
	str	w9, [sp, #2940]
	ldr	w9, [sp, #2948]
	str	w9, [sp, #2968]
	ldr	w9, [sp, #2968]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #2936]
	ldr	w9, [sp, #2948]
	str	w9, [sp, #2964]
	ldr	w9, [sp, #2964]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3442
; %bb.3441:
	ldr	w9, [sp, #2964]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3442:                              ; %float32_is_signaling_nan.exit88
	and	w9, w9, #0x1
	str	w9, [sp, #2932]
	ldr	w9, [sp, #2952]
	orr	w9, w9, #0x400000
	str	w9, [sp, #2952]
	ldr	w9, [sp, #2948]
	orr	w9, w9, #0x400000
	str	w9, [sp, #2948]
	ldr	w9, [sp, #2940]
	ldr	w10, [sp, #2932]
	orr	w9, w9, w10
	cbz	w9, LBB1_3444
; %bb.3443:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #2960]
	ldr	w9, [sp, #2960]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3444:
	ldr	w9, [sp, #2940]
	cbz	w9, LBB1_3451
; %bb.3445:
	ldr	w9, [sp, #2932]
	cbz	w9, LBB1_3447
; %bb.3446:
	b	LBB1_3455
LBB1_3447:
	ldr	w9, [sp, #2936]
	cbz	w9, LBB1_3449
; %bb.3448:
	ldr	w9, [sp, #2948]
	b	LBB1_3450
LBB1_3449:
	ldr	w9, [sp, #2952]
LBB1_3450:
	str	w9, [sp, #2956]
	b	LBB1_3464
LBB1_3451:
	ldr	w9, [sp, #2944]
	cbz	w9, LBB1_3463
; %bb.3452:
	ldr	w9, [sp, #2932]
	ldr	w10, [sp, #2936]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3454
; %bb.3453:
	ldr	w9, [sp, #2952]
	str	w9, [sp, #2956]
	b	LBB1_3464
LBB1_3454:
	b	LBB1_3455
LBB1_3455:
	ldr	w9, [sp, #2952]
	lsl	w9, w9, #1
	ldr	w10, [sp, #2948]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3457
; %bb.3456:
	ldr	w9, [sp, #2948]
	str	w9, [sp, #2956]
	b	LBB1_3464
LBB1_3457:
	ldr	w9, [sp, #2948]
	lsl	w9, w9, #1
	ldr	w10, [sp, #2952]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3459
; %bb.3458:
	ldr	w9, [sp, #2952]
	str	w9, [sp, #2956]
	b	LBB1_3464
LBB1_3459:
	ldr	w9, [sp, #2952]
	ldr	w10, [sp, #2948]
	cmp	w9, w10
	b.hs	LBB1_3461
; %bb.3460:
	ldr	w9, [sp, #2952]
	b	LBB1_3462
LBB1_3461:
	ldr	w9, [sp, #2948]
LBB1_3462:
	str	w9, [sp, #2956]
	b	LBB1_3464
LBB1_3463:
	ldr	w9, [sp, #2948]
	str	w9, [sp, #2956]
LBB1_3464:                              ; %propagateFloat32NaN.exit87
	ldr	w9, [sp, #2956]
	str	w9, [sp, #2444]
	b	LBB1_3541
LBB1_3465:
	ldr	w9, [sp, #2424]
	str	w9, [sp, #2928]
	str	wzr, [sp, #2924]
	str	wzr, [sp, #2920]
	ldr	w9, [sp, #2928]
	ldr	w10, [sp, #2924]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #2920]
	add	w9, w9, w10
	str	w9, [sp, #2444]
	b	LBB1_3541
LBB1_3466:
	ldr	w9, [sp, #2416]
	cbnz	w9, LBB1_3476
; %bb.3467:
	ldr	w9, [sp, #2404]
	cbnz	w9, LBB1_3471
; %bb.3468:
	ldr	w9, [sp, #2420]
	ldr	w10, [sp, #2408]
	orr	w9, w9, w10
	cbnz	w9, LBB1_3470
; %bb.3469:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #2916]
	ldr	w9, [sp, #2916]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #2444]
	b	LBB1_3541
LBB1_3470:
	mov	w9, #8                          ; =0x8
	str	w9, [sp, #2912]
	ldr	w9, [sp, #2912]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #2424]
	str	w9, [sp, #2908]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #2904]
	str	wzr, [sp, #2900]
	ldr	w9, [sp, #2908]
	ldr	w10, [sp, #2904]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #2900]
	add	w9, w9, w10
	str	w9, [sp, #2444]
	b	LBB1_3541
LBB1_3471:
	ldr	w9, [sp, #2404]
	str	w9, [sp, #2888]
	add	x9, sp, #2416
	str	x9, [x8, #2688]
	add	x9, sp, #2404
	str	x9, [x8, #2680]
	ldr	w9, [sp, #2888]
	str	w9, [sp, #2896]
	str	wzr, [sp, #2892]
	ldr	w9, [sp, #2896]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_3473
; %bb.3472:
	ldr	w9, [sp, #2892]
	add	w9, w9, #16
	str	w9, [sp, #2892]
	ldr	w9, [sp, #2896]
	lsl	w9, w9, #16
	str	w9, [sp, #2896]
LBB1_3473:
	ldr	w9, [sp, #2896]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_3475
; %bb.3474:
	ldr	w9, [sp, #2892]
	add	w9, w9, #8
	str	w9, [sp, #2892]
	ldr	w9, [sp, #2896]
	lsl	w9, w9, #8
	str	w9, [sp, #2896]
LBB1_3475:                              ; %countLeadingZeros32.exit86
	ldr	w9, [sp, #2896]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #2892]
	add	w9, w10, w9
	str	w9, [sp, #2892]
	ldr	w9, [sp, #2892]
	sub	w9, w9, #8
	str	w9, [sp, #2868]
	ldr	w9, [sp, #2888]
	ldr	w10, [sp, #2868]
	lsl	w9, w9, w10
	ldr	x10, [x8, #2680]
	str	w9, [x10]
	ldr	w9, [sp, #2868]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #2688]
	str	w9, [x10]
LBB1_3476:
	ldr	w9, [sp, #2420]
	cbnz	w9, LBB1_3484
; %bb.3477:
	ldr	w9, [sp, #2408]
	cbnz	w9, LBB1_3479
; %bb.3478:
	ldr	w9, [sp, #2424]
	str	w9, [sp, #2864]
	str	wzr, [sp, #2860]
	str	wzr, [sp, #2856]
	ldr	w9, [sp, #2864]
	ldr	w10, [sp, #2860]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #2856]
	add	w9, w9, w10
	str	w9, [sp, #2444]
	b	LBB1_3541
LBB1_3479:
	ldr	w9, [sp, #2408]
	str	w9, [sp, #2844]
	add	x9, sp, #2420
	str	x9, [x8, #2640]
	add	x9, sp, #2408
	str	x9, [x8, #2632]
	ldr	w9, [sp, #2844]
	str	w9, [sp, #2852]
	str	wzr, [sp, #2848]
	ldr	w9, [sp, #2852]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_3481
; %bb.3480:
	ldr	w9, [sp, #2848]
	add	w9, w9, #16
	str	w9, [sp, #2848]
	ldr	w9, [sp, #2852]
	lsl	w9, w9, #16
	str	w9, [sp, #2852]
LBB1_3481:
	ldr	w9, [sp, #2852]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_3483
; %bb.3482:
	ldr	w9, [sp, #2848]
	add	w9, w9, #8
	str	w9, [sp, #2848]
	ldr	w9, [sp, #2852]
	lsl	w9, w9, #8
	str	w9, [sp, #2852]
LBB1_3483:                              ; %countLeadingZeros32.exit85
	ldr	w9, [sp, #2852]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #2848]
	add	w9, w10, w9
	str	w9, [sp, #2848]
	ldr	w9, [sp, #2848]
	sub	w9, w9, #8
	str	w9, [sp, #2820]
	ldr	w9, [sp, #2844]
	ldr	w10, [sp, #2820]
	lsl	w9, w9, w10
	ldr	x10, [x8, #2632]
	str	w9, [x10]
	ldr	w9, [sp, #2820]
	mov	w10, #1                         ; =0x1
	sub	w9, w10, w9
	ldr	x10, [x8, #2640]
	str	w9, [x10]
LBB1_3484:
	ldr	w9, [sp, #2420]
	ldr	w10, [sp, #2416]
	sub	w9, w9, w10
	add	w9, w9, #125
	str	w9, [sp, #2412]
	ldr	w9, [sp, #2408]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #7
	str	w9, [sp, #2408]
	ldr	w9, [sp, #2404]
	orr	w9, w9, #0x800000
	lsl	w9, w9, #8
	str	w9, [sp, #2404]
	ldr	w9, [sp, #2404]
	ldr	w10, [sp, #2408]
	ldr	w11, [sp, #2408]
	add	w10, w10, w11
	cmp	w9, w10
	b.hi	LBB1_3486
; %bb.3485:
	ldr	w9, [sp, #2408]
	lsr	w9, w9, #1
	str	w9, [sp, #2408]
	ldr	w9, [sp, #2412]
	add	w9, w9, #1
	str	w9, [sp, #2412]
LBB1_3486:
	ldr	w9, [sp, #2408]
	ldr	w10, [sp, #2404]
	str	w9, [sp, #2692]
	str	wzr, [sp, #2688]
	str	w10, [sp, #2684]
	ldr	w9, [sp, #2684]
	ldr	w10, [sp, #2692]
	cmp	w9, w10
	b.hi	LBB1_3488
; %bb.3487:
	mov	w9, #-1                         ; =0xffffffff
	str	w9, [sp, #2696]
	b	LBB1_3498
LBB1_3488:
	ldr	w9, [sp, #2684]
	lsr	w9, w9, #16
	str	w9, [sp, #2680]
	ldr	w9, [sp, #2680]
	lsl	w9, w9, #16
	ldr	w10, [sp, #2692]
	cmp	w9, w10
	b.hi	LBB1_3490
; %bb.3489:
	mov	w9, #-65536                     ; =0xffff0000
	b	LBB1_3491
LBB1_3490:
	ldr	w9, [sp, #2692]
	ldr	w10, [sp, #2680]
	udiv	w9, w9, w10
	lsl	w9, w9, #16
LBB1_3491:
	str	w9, [sp, #2656]
	ldr	w9, [sp, #2684]
	ldr	w10, [sp, #2656]
	str	w9, [sp, #2816]
	str	w10, [sp, #2812]
	add	x9, sp, #2664
	str	x9, [x8, #2608]
	add	x9, sp, #2660
	str	x9, [x8, #2600]
	ldr	w9, [sp, #2816]
	strh	w9, [sp, #2788]
	ldr	w9, [sp, #2816]
	lsr	w9, w9, #16
	strh	w9, [sp, #2790]
	ldr	w9, [sp, #2812]
	strh	w9, [sp, #2784]
	ldr	w9, [sp, #2812]
	lsr	w9, w9, #16
	strh	w9, [sp, #2786]
	ldrh	w9, [sp, #2788]
	ldrh	w10, [sp, #2784]
	mul	w9, w9, w10
	str	w9, [sp, #2768]
	ldrh	w9, [sp, #2788]
	ldrh	w10, [sp, #2786]
	mul	w9, w9, w10
	str	w9, [sp, #2776]
	ldrh	w9, [sp, #2790]
	ldrh	w10, [sp, #2784]
	mul	w9, w9, w10
	str	w9, [sp, #2772]
	ldrh	w9, [sp, #2790]
	ldrh	w10, [sp, #2786]
	mul	w9, w9, w10
	str	w9, [sp, #2780]
	ldr	w9, [sp, #2772]
	ldr	w10, [sp, #2776]
	add	w9, w10, w9
	str	w9, [sp, #2776]
	ldr	w9, [sp, #2776]
	ldr	w10, [sp, #2772]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #2776]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #2780]
	add	w9, w10, w9
	str	w9, [sp, #2780]
	ldr	w9, [sp, #2776]
	lsl	w9, w9, #16
	str	w9, [sp, #2776]
	ldr	w9, [sp, #2776]
	ldr	w10, [sp, #2768]
	add	w9, w10, w9
	str	w9, [sp, #2768]
	ldr	w9, [sp, #2768]
	ldr	w10, [sp, #2776]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #2780]
	add	w9, w10, w9
	str	w9, [sp, #2780]
	ldr	w9, [sp, #2768]
	ldr	x10, [x8, #2600]
	str	w9, [x10]
	ldr	w9, [sp, #2780]
	ldr	x10, [x8, #2608]
	str	w9, [x10]
	ldr	w9, [sp, #2692]
	ldr	w10, [sp, #2688]
	ldr	w11, [sp, #2664]
	ldr	w12, [sp, #2660]
	str	w9, [sp, #2764]
	str	w10, [sp, #2760]
	str	w11, [sp, #2756]
	str	w12, [sp, #2752]
	add	x9, sp, #2672
	str	x9, [x8, #2552]
	add	x9, sp, #2668
	str	x9, [x8, #2544]
	ldr	w9, [sp, #2760]
	ldr	w10, [sp, #2752]
	sub	w9, w9, w10
	ldr	x10, [x8, #2544]
	str	w9, [x10]
	ldr	w9, [sp, #2764]
	ldr	w10, [sp, #2756]
	sub	w9, w9, w10
	ldr	w10, [sp, #2760]
	ldr	w11, [sp, #2752]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	sub	w9, w9, w10
	ldr	x10, [x8, #2552]
	str	w9, [x10]
LBB1_3492:                              ; =>This Inner Loop Header: Depth=1
	ldr	w9, [sp, #2672]
	tbz	w9, #31, LBB1_3494
; %bb.3493:                             ;   in Loop: Header=BB1_3492 Depth=1
	ldr	w9, [sp, #2656]
	sub	w9, w9, #16, lsl #12            ; =65536
	str	w9, [sp, #2656]
	ldr	w9, [sp, #2684]
	lsl	w9, w9, #16
	str	w9, [sp, #2676]
	ldr	w9, [sp, #2672]
	ldr	w10, [sp, #2668]
	ldr	w11, [sp, #2680]
	ldr	w12, [sp, #2676]
	str	w9, [sp, #2732]
	str	w10, [sp, #2728]
	str	w11, [sp, #2724]
	str	w12, [sp, #2720]
	add	x9, sp, #2672
	str	x9, [x8, #2520]
	add	x9, sp, #2668
	str	x9, [x8, #2512]
	ldr	w9, [sp, #2728]
	ldr	w10, [sp, #2720]
	add	w9, w9, w10
	str	w9, [sp, #2700]
	ldr	w9, [sp, #2700]
	ldr	x10, [x8, #2512]
	str	w9, [x10]
	ldr	w9, [sp, #2732]
	ldr	w10, [sp, #2724]
	add	w9, w9, w10
	ldr	w10, [sp, #2700]
	ldr	w11, [sp, #2728]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	add	w9, w9, w10
	ldr	x10, [x8, #2520]
	str	w9, [x10]
	b	LBB1_3492
LBB1_3494:
	ldr	w9, [sp, #2672]
	ldr	w10, [sp, #2668]
	lsr	w10, w10, #16
	orr	w9, w10, w9, lsl #16
	str	w9, [sp, #2672]
	ldr	w9, [sp, #2680]
	lsl	w9, w9, #16
	ldr	w10, [sp, #2672]
	cmp	w9, w10
	b.hi	LBB1_3496
; %bb.3495:
	mov	w9, #65535                      ; =0xffff
	b	LBB1_3497
LBB1_3496:
	ldr	w9, [sp, #2672]
	ldr	w10, [sp, #2680]
	udiv	w9, w9, w10
LBB1_3497:
	ldr	w10, [sp, #2656]
	orr	w9, w10, w9
	str	w9, [sp, #2656]
	ldr	w9, [sp, #2656]
	str	w9, [sp, #2696]
LBB1_3498:                              ; %estimateDiv64To32.exit
	ldr	w9, [sp, #2696]
	str	w9, [sp, #2400]
	ldr	w9, [sp, #2400]
	and	w9, w9, #0x3f
	cmp	w9, #2
	b.hi	LBB1_3503
; %bb.3499:
	ldr	w9, [sp, #2404]
	ldr	w10, [sp, #2400]
	str	w9, [sp, #2652]
	str	w10, [sp, #2648]
	add	x9, sp, #2388
	str	x9, [x8, #2448]
	add	x9, sp, #2384
	str	x9, [x8, #2440]
	ldr	w9, [sp, #2652]
	strh	w9, [sp, #2628]
	ldr	w9, [sp, #2652]
	lsr	w9, w9, #16
	strh	w9, [sp, #2630]
	ldr	w9, [sp, #2648]
	strh	w9, [sp, #2624]
	ldr	w9, [sp, #2648]
	lsr	w9, w9, #16
	strh	w9, [sp, #2626]
	ldrh	w9, [sp, #2628]
	ldrh	w10, [sp, #2624]
	mul	w9, w9, w10
	str	w9, [sp, #2608]
	ldrh	w9, [sp, #2628]
	ldrh	w10, [sp, #2626]
	mul	w9, w9, w10
	str	w9, [sp, #2616]
	ldrh	w9, [sp, #2630]
	ldrh	w10, [sp, #2624]
	mul	w9, w9, w10
	str	w9, [sp, #2612]
	ldrh	w9, [sp, #2630]
	ldrh	w10, [sp, #2626]
	mul	w9, w9, w10
	str	w9, [sp, #2620]
	ldr	w9, [sp, #2612]
	ldr	w10, [sp, #2616]
	add	w9, w10, w9
	str	w9, [sp, #2616]
	ldr	w9, [sp, #2616]
	ldr	w10, [sp, #2612]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #2616]
	lsr	w10, w10, #16
	add	w9, w10, w9, lsl #16
	ldr	w10, [sp, #2620]
	add	w9, w10, w9
	str	w9, [sp, #2620]
	ldr	w9, [sp, #2616]
	lsl	w9, w9, #16
	str	w9, [sp, #2616]
	ldr	w9, [sp, #2616]
	ldr	w10, [sp, #2608]
	add	w9, w10, w9
	str	w9, [sp, #2608]
	ldr	w9, [sp, #2608]
	ldr	w10, [sp, #2616]
	cmp	w9, w10
	cset	w9, lo
	and	w9, w9, #0x1
	ldr	w10, [sp, #2620]
	add	w9, w10, w9
	str	w9, [sp, #2620]
	ldr	w9, [sp, #2608]
	ldr	x10, [x8, #2440]
	str	w9, [x10]
	ldr	w9, [sp, #2620]
	ldr	x10, [x8, #2448]
	str	w9, [x10]
	ldr	w9, [sp, #2408]
	ldr	w10, [sp, #2388]
	ldr	w11, [sp, #2384]
	str	w9, [sp, #2604]
	str	wzr, [sp, #2600]
	str	w10, [sp, #2596]
	str	w11, [sp, #2592]
	add	x9, sp, #2396
	str	x9, [x8, #2392]
	add	x9, sp, #2392
	str	x9, [x8, #2384]
	ldr	w9, [sp, #2600]
	ldr	w10, [sp, #2592]
	sub	w9, w9, w10
	ldr	x10, [x8, #2384]
	str	w9, [x10]
	ldr	w9, [sp, #2604]
	ldr	w10, [sp, #2596]
	sub	w9, w9, w10
	ldr	w10, [sp, #2600]
	ldr	w11, [sp, #2592]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	sub	w9, w9, w10
	ldr	x10, [x8, #2392]
	str	w9, [x10]
LBB1_3500:                              ; =>This Inner Loop Header: Depth=1
	ldr	w9, [sp, #2396]
	tbz	w9, #31, LBB1_3502
; %bb.3501:                             ;   in Loop: Header=BB1_3500 Depth=1
	ldr	w9, [sp, #2400]
	sub	w9, w9, #1
	str	w9, [sp, #2400]
	ldr	w9, [sp, #2396]
	ldr	w10, [sp, #2392]
	ldr	w11, [sp, #2404]
	str	w9, [sp, #2572]
	str	w10, [sp, #2568]
	str	wzr, [sp, #2564]
	str	w11, [sp, #2560]
	add	x9, sp, #2396
	str	x9, [x8, #2360]
	add	x9, sp, #2392
	str	x9, [x8, #2352]
	ldr	w9, [sp, #2568]
	ldr	w10, [sp, #2560]
	add	w9, w9, w10
	str	w9, [sp, #2540]
	ldr	w9, [sp, #2540]
	ldr	x10, [x8, #2352]
	str	w9, [x10]
	ldr	w9, [sp, #2572]
	ldr	w10, [sp, #2564]
	add	w9, w9, w10
	ldr	w10, [sp, #2540]
	ldr	w11, [sp, #2568]
	cmp	w10, w11
	cset	w10, lo
	and	w10, w10, #0x1
	add	w9, w9, w10
	ldr	x10, [x8, #2360]
	str	w9, [x10]
	b	LBB1_3500
LBB1_3502:
	ldr	w9, [sp, #2392]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	ldr	w10, [sp, #2400]
	orr	w9, w10, w9
	str	w9, [sp, #2400]
LBB1_3503:
	ldr	w9, [sp, #2424]
	ldr	w10, [sp, #2412]
	ldr	w11, [sp, #2400]
	str	w9, [sp, #2476]
	str	w10, [sp, #2472]
	str	w11, [sp, #2468]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #2464]
	ldr	w9, [sp, #2464]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #2460]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #2456]
	ldr	w9, [sp, #2460]
	cbnz	w9, LBB1_3515
; %bb.3504:
	ldr	w9, [sp, #2464]
	cmp	w9, #1
	b.ne	LBB1_3506
; %bb.3505:
	str	wzr, [sp, #2456]
	b	LBB1_3514
LBB1_3506:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #2456]
	ldr	w9, [sp, #2476]
	cbz	w9, LBB1_3510
; %bb.3507:
	ldr	w9, [sp, #2464]
	cmp	w9, #3
	b.ne	LBB1_3509
; %bb.3508:
	str	wzr, [sp, #2456]
LBB1_3509:
	b	LBB1_3513
LBB1_3510:
	ldr	w9, [sp, #2464]
	cmp	w9, #2
	b.ne	LBB1_3512
; %bb.3511:
	str	wzr, [sp, #2456]
LBB1_3512:
	b	LBB1_3513
LBB1_3513:
	b	LBB1_3514
LBB1_3514:
	b	LBB1_3515
LBB1_3515:
	ldr	w9, [sp, #2468]
	and	w9, w9, #0x7f
	str	w9, [sp, #2452]
	ldr	w9, [sp, #2472]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_3535
; %bb.3516:
	ldr	w9, [sp, #2472]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_3519
; %bb.3517:
	ldr	w9, [sp, #2472]
	cmp	w9, #253
	b.ne	LBB1_3520
; %bb.3518:
	ldr	w9, [sp, #2468]
	ldr	w10, [sp, #2456]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_3520
LBB1_3519:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #2536]
	ldr	w9, [sp, #2536]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #2476]
	str	w9, [sp, #2532]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #2528]
	str	wzr, [sp, #2524]
	ldr	w9, [sp, #2532]
	ldr	w10, [sp, #2528]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #2524]
	add	w9, w9, w10
	ldr	w10, [sp, #2456]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #2480]
	b	LBB1_3540
LBB1_3520:
	ldr	w9, [sp, #2472]
	tbz	w9, #31, LBB1_3534
; %bb.3521:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_3524
; %bb.3522:
	ldr	w10, [sp, #2472]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_3524
; %bb.3523:
	ldr	w9, [sp, #2468]
	ldr	w10, [sp, #2456]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_3524:
	and	w9, w9, #0x1
	str	w9, [sp, #2448]
	ldr	w9, [sp, #2468]
	ldr	w10, [sp, #2472]
	neg	w10, w10
	str	w9, [sp, #2520]
	str	w10, [sp, #2516]
	add	x9, sp, #2468
	str	x9, [x8, #2312]
	ldr	w9, [sp, #2516]
	cbnz	w9, LBB1_3526
; %bb.3525:
	ldr	w9, [sp, #2520]
	str	w9, [sp, #2500]
	b	LBB1_3530
LBB1_3526:
	ldr	w9, [sp, #2516]
	cmp	w9, #32
	b.ge	LBB1_3528
; %bb.3527:
	ldr	w9, [sp, #2520]
	ldr	w10, [sp, #2516]
	lsr	w9, w9, w10
	ldr	w10, [sp, #2520]
	ldr	w11, [sp, #2516]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #2500]
	b	LBB1_3529
LBB1_3528:
	ldr	w9, [sp, #2520]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #2500]
LBB1_3529:
	b	LBB1_3530
LBB1_3530:                              ; %shift32RightJamming.exit84
	ldr	w9, [sp, #2500]
	ldr	x10, [x8, #2312]
	str	w9, [x10]
	str	wzr, [sp, #2472]
	ldr	w9, [sp, #2468]
	and	w9, w9, #0x7f
	str	w9, [sp, #2452]
	ldr	w9, [sp, #2448]
	cbz	w9, LBB1_3533
; %bb.3531:
	ldr	w9, [sp, #2452]
	cbz	w9, LBB1_3533
; %bb.3532:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #2496]
	ldr	w9, [sp, #2496]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3533:
	b	LBB1_3534
LBB1_3534:
	b	LBB1_3535
LBB1_3535:
	ldr	w9, [sp, #2452]
	cbz	w9, LBB1_3537
; %bb.3536:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3537:
	ldr	w9, [sp, #2468]
	ldr	w10, [sp, #2456]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #2468]
	ldr	w9, [sp, #2452]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #2460]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #2468]
	and	w9, w10, w9
	str	w9, [sp, #2468]
	ldr	w9, [sp, #2468]
	cbnz	w9, LBB1_3539
; %bb.3538:
	str	wzr, [sp, #2472]
LBB1_3539:
	ldr	w9, [sp, #2476]
	ldr	w10, [sp, #2472]
	ldr	w11, [sp, #2468]
	str	w9, [sp, #2492]
	str	w10, [sp, #2488]
	str	w11, [sp, #2484]
	ldr	w9, [sp, #2492]
	ldr	w10, [sp, #2488]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #2484]
	add	w9, w9, w10
	str	w9, [sp, #2480]
LBB1_3540:                              ; %roundAndPackFloat32.exit83
	ldr	w9, [sp, #2480]
	str	w9, [sp, #2444]
LBB1_3541:                              ; %float32_div.exit
	ldr	w9, [sp, #2444]
	fmov	s0, w9
	str	s0, [sp, #16]
	ldr	s0, [sp, #16]
	str	s0, [sp, #12]
	ldr	s0, [sp, #24]
	ldr	s1, [sp, #12]
	fmov	w9, s1
	fmov	w10, s0
	str	w9, [sp, #1620]
	str	w10, [sp, #1616]
	ldr	w9, [sp, #1620]
	str	w9, [sp, #2380]
	ldr	w9, [sp, #2380]
	lsr	w9, w9, #31
	str	w9, [sp, #1612]
	ldr	w9, [sp, #1616]
	str	w9, [sp, #2376]
	ldr	w9, [sp, #2376]
	lsr	w9, w9, #31
	str	w9, [sp, #1608]
	ldr	w9, [sp, #1612]
	ldr	w10, [sp, #1608]
	cmp	w9, w10
	b.ne	LBB1_3699
; %bb.3542:
	ldr	w9, [sp, #1620]
	ldr	w10, [sp, #1616]
	ldr	w11, [sp, #1612]
	str	w9, [sp, #2056]
	str	w10, [sp, #2052]
	str	w11, [sp, #2048]
	ldr	w9, [sp, #2056]
	str	w9, [sp, #2372]
	ldr	w9, [sp, #2372]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #2032]
	ldr	w9, [sp, #2056]
	str	w9, [sp, #2368]
	ldr	w9, [sp, #2368]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #2044]
	ldr	w9, [sp, #2052]
	str	w9, [sp, #2364]
	ldr	w9, [sp, #2364]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #2028]
	ldr	w9, [sp, #2052]
	str	w9, [sp, #2360]
	ldr	w9, [sp, #2360]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #2040]
	ldr	w9, [sp, #2044]
	ldr	w10, [sp, #2040]
	sub	w9, w9, w10
	str	w9, [sp, #2020]
	ldr	w9, [sp, #2032]
	lsl	w9, w9, #6
	str	w9, [sp, #2032]
	ldr	w9, [sp, #2028]
	lsl	w9, w9, #6
	str	w9, [sp, #2028]
	ldr	w9, [sp, #2020]
	cmp	wzr, w9
	b.ge	LBB1_3583
; %bb.3543:
	ldr	w9, [sp, #2044]
	cmp	w9, #255
	b.ne	LBB1_3573
; %bb.3544:
	ldr	w9, [sp, #2032]
	cbz	w9, LBB1_3572
; %bb.3545:
	ldr	w9, [sp, #2056]
	ldr	w10, [sp, #2052]
	str	w9, [sp, #2332]
	str	w10, [sp, #2328]
	ldr	w9, [sp, #2332]
	str	w9, [sp, #2356]
	ldr	w9, [sp, #2356]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #2324]
	ldr	w9, [sp, #2332]
	str	w9, [sp, #2352]
	ldr	w9, [sp, #2352]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3547
; %bb.3546:
	ldr	w9, [sp, #2352]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3547:                              ; %float32_is_signaling_nan.exit82
	and	w9, w9, #0x1
	str	w9, [sp, #2320]
	ldr	w9, [sp, #2328]
	str	w9, [sp, #2348]
	ldr	w9, [sp, #2348]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #2316]
	ldr	w9, [sp, #2328]
	str	w9, [sp, #2344]
	ldr	w9, [sp, #2344]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3549
; %bb.3548:
	ldr	w9, [sp, #2344]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3549:                              ; %float32_is_signaling_nan.exit81
	and	w9, w9, #0x1
	str	w9, [sp, #2312]
	ldr	w9, [sp, #2332]
	orr	w9, w9, #0x400000
	str	w9, [sp, #2332]
	ldr	w9, [sp, #2328]
	orr	w9, w9, #0x400000
	str	w9, [sp, #2328]
	ldr	w9, [sp, #2320]
	ldr	w10, [sp, #2312]
	orr	w9, w9, w10
	cbz	w9, LBB1_3551
; %bb.3550:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #2340]
	ldr	w9, [sp, #2340]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3551:
	ldr	w9, [sp, #2320]
	cbz	w9, LBB1_3558
; %bb.3552:
	ldr	w9, [sp, #2312]
	cbz	w9, LBB1_3554
; %bb.3553:
	b	LBB1_3562
LBB1_3554:
	ldr	w9, [sp, #2316]
	cbz	w9, LBB1_3556
; %bb.3555:
	ldr	w9, [sp, #2328]
	b	LBB1_3557
LBB1_3556:
	ldr	w9, [sp, #2332]
LBB1_3557:
	str	w9, [sp, #2336]
	b	LBB1_3571
LBB1_3558:
	ldr	w9, [sp, #2324]
	cbz	w9, LBB1_3570
; %bb.3559:
	ldr	w9, [sp, #2312]
	ldr	w10, [sp, #2316]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3561
; %bb.3560:
	ldr	w9, [sp, #2332]
	str	w9, [sp, #2336]
	b	LBB1_3571
LBB1_3561:
	b	LBB1_3562
LBB1_3562:
	ldr	w9, [sp, #2332]
	lsl	w9, w9, #1
	ldr	w10, [sp, #2328]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3564
; %bb.3563:
	ldr	w9, [sp, #2328]
	str	w9, [sp, #2336]
	b	LBB1_3571
LBB1_3564:
	ldr	w9, [sp, #2328]
	lsl	w9, w9, #1
	ldr	w10, [sp, #2332]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3566
; %bb.3565:
	ldr	w9, [sp, #2332]
	str	w9, [sp, #2336]
	b	LBB1_3571
LBB1_3566:
	ldr	w9, [sp, #2332]
	ldr	w10, [sp, #2328]
	cmp	w9, w10
	b.hs	LBB1_3568
; %bb.3567:
	ldr	w9, [sp, #2332]
	b	LBB1_3569
LBB1_3568:
	ldr	w9, [sp, #2328]
LBB1_3569:
	str	w9, [sp, #2336]
	b	LBB1_3571
LBB1_3570:
	ldr	w9, [sp, #2328]
	str	w9, [sp, #2336]
LBB1_3571:                              ; %propagateFloat32NaN.exit80
	ldr	w9, [sp, #2336]
	str	w9, [sp, #2060]
	b	LBB1_3698
LBB1_3572:
	ldr	w9, [sp, #2056]
	str	w9, [sp, #2060]
	b	LBB1_3698
LBB1_3573:
	ldr	w9, [sp, #2040]
	cbnz	w9, LBB1_3575
; %bb.3574:
	ldr	w9, [sp, #2020]
	sub	w9, w9, #1
	str	w9, [sp, #2020]
	b	LBB1_3576
LBB1_3575:
	ldr	w9, [sp, #2028]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #2028]
LBB1_3576:
	ldr	w9, [sp, #2028]
	ldr	w10, [sp, #2020]
	str	w9, [sp, #2308]
	str	w10, [sp, #2304]
	add	x9, sp, #2028
	str	x9, [x8, #2104]
	ldr	w9, [sp, #2304]
	cbnz	w9, LBB1_3578
; %bb.3577:
	ldr	w9, [sp, #2308]
	str	w9, [sp, #2292]
	b	LBB1_3582
LBB1_3578:
	ldr	w9, [sp, #2304]
	cmp	w9, #32
	b.ge	LBB1_3580
; %bb.3579:
	ldr	w9, [sp, #2308]
	ldr	w10, [sp, #2304]
	lsr	w9, w9, w10
	ldr	w10, [sp, #2308]
	ldr	w11, [sp, #2304]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #2292]
	b	LBB1_3581
LBB1_3580:
	ldr	w9, [sp, #2308]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #2292]
LBB1_3581:
	b	LBB1_3582
LBB1_3582:                              ; %shift32RightJamming.exit79
	ldr	w9, [sp, #2292]
	ldr	x10, [x8, #2104]
	str	w9, [x10]
	ldr	w9, [sp, #2044]
	str	w9, [sp, #2036]
	b	LBB1_3657
LBB1_3583:
	ldr	w9, [sp, #2020]
	tbz	w9, #31, LBB1_3624
; %bb.3584:
	ldr	w9, [sp, #2040]
	cmp	w9, #255
	b.ne	LBB1_3614
; %bb.3585:
	ldr	w9, [sp, #2028]
	cbz	w9, LBB1_3613
; %bb.3586:
	ldr	w9, [sp, #2056]
	ldr	w10, [sp, #2052]
	str	w9, [sp, #2264]
	str	w10, [sp, #2260]
	ldr	w9, [sp, #2264]
	str	w9, [sp, #2288]
	ldr	w9, [sp, #2288]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #2256]
	ldr	w9, [sp, #2264]
	str	w9, [sp, #2284]
	ldr	w9, [sp, #2284]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3588
; %bb.3587:
	ldr	w9, [sp, #2284]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3588:                              ; %float32_is_signaling_nan.exit78
	and	w9, w9, #0x1
	str	w9, [sp, #2252]
	ldr	w9, [sp, #2260]
	str	w9, [sp, #2280]
	ldr	w9, [sp, #2280]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #2248]
	ldr	w9, [sp, #2260]
	str	w9, [sp, #2276]
	ldr	w9, [sp, #2276]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3590
; %bb.3589:
	ldr	w9, [sp, #2276]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3590:                              ; %float32_is_signaling_nan.exit77
	and	w9, w9, #0x1
	str	w9, [sp, #2244]
	ldr	w9, [sp, #2264]
	orr	w9, w9, #0x400000
	str	w9, [sp, #2264]
	ldr	w9, [sp, #2260]
	orr	w9, w9, #0x400000
	str	w9, [sp, #2260]
	ldr	w9, [sp, #2252]
	ldr	w10, [sp, #2244]
	orr	w9, w9, w10
	cbz	w9, LBB1_3592
; %bb.3591:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #2272]
	ldr	w9, [sp, #2272]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3592:
	ldr	w9, [sp, #2252]
	cbz	w9, LBB1_3599
; %bb.3593:
	ldr	w9, [sp, #2244]
	cbz	w9, LBB1_3595
; %bb.3594:
	b	LBB1_3603
LBB1_3595:
	ldr	w9, [sp, #2248]
	cbz	w9, LBB1_3597
; %bb.3596:
	ldr	w9, [sp, #2260]
	b	LBB1_3598
LBB1_3597:
	ldr	w9, [sp, #2264]
LBB1_3598:
	str	w9, [sp, #2268]
	b	LBB1_3612
LBB1_3599:
	ldr	w9, [sp, #2256]
	cbz	w9, LBB1_3611
; %bb.3600:
	ldr	w9, [sp, #2244]
	ldr	w10, [sp, #2248]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3602
; %bb.3601:
	ldr	w9, [sp, #2264]
	str	w9, [sp, #2268]
	b	LBB1_3612
LBB1_3602:
	b	LBB1_3603
LBB1_3603:
	ldr	w9, [sp, #2264]
	lsl	w9, w9, #1
	ldr	w10, [sp, #2260]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3605
; %bb.3604:
	ldr	w9, [sp, #2260]
	str	w9, [sp, #2268]
	b	LBB1_3612
LBB1_3605:
	ldr	w9, [sp, #2260]
	lsl	w9, w9, #1
	ldr	w10, [sp, #2264]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3607
; %bb.3606:
	ldr	w9, [sp, #2264]
	str	w9, [sp, #2268]
	b	LBB1_3612
LBB1_3607:
	ldr	w9, [sp, #2264]
	ldr	w10, [sp, #2260]
	cmp	w9, w10
	b.hs	LBB1_3609
; %bb.3608:
	ldr	w9, [sp, #2264]
	b	LBB1_3610
LBB1_3609:
	ldr	w9, [sp, #2260]
LBB1_3610:
	str	w9, [sp, #2268]
	b	LBB1_3612
LBB1_3611:
	ldr	w9, [sp, #2260]
	str	w9, [sp, #2268]
LBB1_3612:                              ; %propagateFloat32NaN.exit76
	ldr	w9, [sp, #2268]
	str	w9, [sp, #2060]
	b	LBB1_3698
LBB1_3613:
	ldr	w9, [sp, #2048]
	str	w9, [sp, #2240]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #2236]
	str	wzr, [sp, #2232]
	ldr	w9, [sp, #2240]
	ldr	w10, [sp, #2236]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #2232]
	add	w9, w9, w10
	str	w9, [sp, #2060]
	b	LBB1_3698
LBB1_3614:
	ldr	w9, [sp, #2044]
	cbnz	w9, LBB1_3616
; %bb.3615:
	ldr	w9, [sp, #2020]
	add	w9, w9, #1
	str	w9, [sp, #2020]
	b	LBB1_3617
LBB1_3616:
	ldr	w9, [sp, #2032]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #2032]
LBB1_3617:
	ldr	w9, [sp, #2032]
	ldr	w10, [sp, #2020]
	neg	w10, w10
	str	w9, [sp, #2228]
	str	w10, [sp, #2224]
	add	x9, sp, #2032
	str	x9, [x8, #2024]
	ldr	w9, [sp, #2224]
	cbnz	w9, LBB1_3619
; %bb.3618:
	ldr	w9, [sp, #2228]
	str	w9, [sp, #2212]
	b	LBB1_3623
LBB1_3619:
	ldr	w9, [sp, #2224]
	cmp	w9, #32
	b.ge	LBB1_3621
; %bb.3620:
	ldr	w9, [sp, #2228]
	ldr	w10, [sp, #2224]
	lsr	w9, w9, w10
	ldr	w10, [sp, #2228]
	ldr	w11, [sp, #2224]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #2212]
	b	LBB1_3622
LBB1_3621:
	ldr	w9, [sp, #2228]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #2212]
LBB1_3622:
	b	LBB1_3623
LBB1_3623:                              ; %shift32RightJamming.exit75
	ldr	w9, [sp, #2212]
	ldr	x10, [x8, #2024]
	str	w9, [x10]
	ldr	w9, [sp, #2040]
	str	w9, [sp, #2036]
	b	LBB1_3657
LBB1_3624:
	ldr	w9, [sp, #2044]
	cmp	w9, #255
	b.ne	LBB1_3654
; %bb.3625:
	ldr	w9, [sp, #2032]
	ldr	w10, [sp, #2028]
	orr	w9, w9, w10
	cbz	w9, LBB1_3653
; %bb.3626:
	ldr	w9, [sp, #2056]
	ldr	w10, [sp, #2052]
	str	w9, [sp, #2184]
	str	w10, [sp, #2180]
	ldr	w9, [sp, #2184]
	str	w9, [sp, #2208]
	ldr	w9, [sp, #2208]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #2176]
	ldr	w9, [sp, #2184]
	str	w9, [sp, #2204]
	ldr	w9, [sp, #2204]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3628
; %bb.3627:
	ldr	w9, [sp, #2204]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3628:                              ; %float32_is_signaling_nan.exit74
	and	w9, w9, #0x1
	str	w9, [sp, #2172]
	ldr	w9, [sp, #2180]
	str	w9, [sp, #2200]
	ldr	w9, [sp, #2200]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #2168]
	ldr	w9, [sp, #2180]
	str	w9, [sp, #2196]
	ldr	w9, [sp, #2196]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3630
; %bb.3629:
	ldr	w9, [sp, #2196]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3630:                              ; %float32_is_signaling_nan.exit73
	and	w9, w9, #0x1
	str	w9, [sp, #2164]
	ldr	w9, [sp, #2184]
	orr	w9, w9, #0x400000
	str	w9, [sp, #2184]
	ldr	w9, [sp, #2180]
	orr	w9, w9, #0x400000
	str	w9, [sp, #2180]
	ldr	w9, [sp, #2172]
	ldr	w10, [sp, #2164]
	orr	w9, w9, w10
	cbz	w9, LBB1_3632
; %bb.3631:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #2192]
	ldr	w9, [sp, #2192]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3632:
	ldr	w9, [sp, #2172]
	cbz	w9, LBB1_3639
; %bb.3633:
	ldr	w9, [sp, #2164]
	cbz	w9, LBB1_3635
; %bb.3634:
	b	LBB1_3643
LBB1_3635:
	ldr	w9, [sp, #2168]
	cbz	w9, LBB1_3637
; %bb.3636:
	ldr	w9, [sp, #2180]
	b	LBB1_3638
LBB1_3637:
	ldr	w9, [sp, #2184]
LBB1_3638:
	str	w9, [sp, #2188]
	b	LBB1_3652
LBB1_3639:
	ldr	w9, [sp, #2176]
	cbz	w9, LBB1_3651
; %bb.3640:
	ldr	w9, [sp, #2164]
	ldr	w10, [sp, #2168]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3642
; %bb.3641:
	ldr	w9, [sp, #2184]
	str	w9, [sp, #2188]
	b	LBB1_3652
LBB1_3642:
	b	LBB1_3643
LBB1_3643:
	ldr	w9, [sp, #2184]
	lsl	w9, w9, #1
	ldr	w10, [sp, #2180]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3645
; %bb.3644:
	ldr	w9, [sp, #2180]
	str	w9, [sp, #2188]
	b	LBB1_3652
LBB1_3645:
	ldr	w9, [sp, #2180]
	lsl	w9, w9, #1
	ldr	w10, [sp, #2184]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3647
; %bb.3646:
	ldr	w9, [sp, #2184]
	str	w9, [sp, #2188]
	b	LBB1_3652
LBB1_3647:
	ldr	w9, [sp, #2184]
	ldr	w10, [sp, #2180]
	cmp	w9, w10
	b.hs	LBB1_3649
; %bb.3648:
	ldr	w9, [sp, #2184]
	b	LBB1_3650
LBB1_3649:
	ldr	w9, [sp, #2180]
LBB1_3650:
	str	w9, [sp, #2188]
	b	LBB1_3652
LBB1_3651:
	ldr	w9, [sp, #2180]
	str	w9, [sp, #2188]
LBB1_3652:                              ; %propagateFloat32NaN.exit72
	ldr	w9, [sp, #2188]
	str	w9, [sp, #2060]
	b	LBB1_3698
LBB1_3653:
	ldr	w9, [sp, #2056]
	str	w9, [sp, #2060]
	b	LBB1_3698
LBB1_3654:
	ldr	w9, [sp, #2044]
	cbnz	w9, LBB1_3656
; %bb.3655:
	ldr	w9, [sp, #2048]
	ldr	w10, [sp, #2032]
	ldr	w11, [sp, #2028]
	add	w10, w10, w11
	lsr	w10, w10, #6
	str	w9, [sp, #2160]
	str	wzr, [sp, #2156]
	str	w10, [sp, #2152]
	ldr	w9, [sp, #2160]
	ldr	w10, [sp, #2156]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #2152]
	add	w9, w9, w10
	str	w9, [sp, #2060]
	b	LBB1_3698
LBB1_3656:
	ldr	w9, [sp, #2032]
	mov	w10, #1073741824                ; =0x40000000
	add	w9, w9, w10
	ldr	w10, [sp, #2028]
	add	w9, w9, w10
	str	w9, [sp, #2024]
	ldr	w9, [sp, #2044]
	str	w9, [sp, #2036]
	b	LBB1_3660
LBB1_3657:
	ldr	w9, [sp, #2032]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #2032]
	ldr	w9, [sp, #2032]
	ldr	w10, [sp, #2028]
	add	w9, w9, w10
	lsl	w9, w9, #1
	str	w9, [sp, #2024]
	ldr	w9, [sp, #2036]
	sub	w9, w9, #1
	str	w9, [sp, #2036]
	ldr	w9, [sp, #2024]
	tbz	w9, #31, LBB1_3659
; %bb.3658:
	ldr	w9, [sp, #2032]
	ldr	w10, [sp, #2028]
	add	w9, w9, w10
	str	w9, [sp, #2024]
	ldr	w9, [sp, #2036]
	add	w9, w9, #1
	str	w9, [sp, #2036]
LBB1_3659:
	b	LBB1_3660
LBB1_3660:
	ldr	w9, [sp, #2048]
	ldr	w10, [sp, #2036]
	ldr	w11, [sp, #2024]
	str	w9, [sp, #2092]
	str	w10, [sp, #2088]
	str	w11, [sp, #2084]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #2080]
	ldr	w9, [sp, #2080]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #2076]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #2072]
	ldr	w9, [sp, #2076]
	cbnz	w9, LBB1_3672
; %bb.3661:
	ldr	w9, [sp, #2080]
	cmp	w9, #1
	b.ne	LBB1_3663
; %bb.3662:
	str	wzr, [sp, #2072]
	b	LBB1_3671
LBB1_3663:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #2072]
	ldr	w9, [sp, #2092]
	cbz	w9, LBB1_3667
; %bb.3664:
	ldr	w9, [sp, #2080]
	cmp	w9, #3
	b.ne	LBB1_3666
; %bb.3665:
	str	wzr, [sp, #2072]
LBB1_3666:
	b	LBB1_3670
LBB1_3667:
	ldr	w9, [sp, #2080]
	cmp	w9, #2
	b.ne	LBB1_3669
; %bb.3668:
	str	wzr, [sp, #2072]
LBB1_3669:
	b	LBB1_3670
LBB1_3670:
	b	LBB1_3671
LBB1_3671:
	b	LBB1_3672
LBB1_3672:
	ldr	w9, [sp, #2084]
	and	w9, w9, #0x7f
	str	w9, [sp, #2068]
	ldr	w9, [sp, #2088]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_3692
; %bb.3673:
	ldr	w9, [sp, #2088]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_3676
; %bb.3674:
	ldr	w9, [sp, #2088]
	cmp	w9, #253
	b.ne	LBB1_3677
; %bb.3675:
	ldr	w9, [sp, #2084]
	ldr	w10, [sp, #2072]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_3677
LBB1_3676:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #2148]
	ldr	w9, [sp, #2148]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #2092]
	str	w9, [sp, #2144]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #2140]
	str	wzr, [sp, #2136]
	ldr	w9, [sp, #2144]
	ldr	w10, [sp, #2140]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #2136]
	add	w9, w9, w10
	ldr	w10, [sp, #2072]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #2096]
	b	LBB1_3697
LBB1_3677:
	ldr	w9, [sp, #2088]
	tbz	w9, #31, LBB1_3691
; %bb.3678:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_3681
; %bb.3679:
	ldr	w10, [sp, #2088]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_3681
; %bb.3680:
	ldr	w9, [sp, #2084]
	ldr	w10, [sp, #2072]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_3681:
	and	w9, w9, #0x1
	str	w9, [sp, #2064]
	ldr	w9, [sp, #2084]
	ldr	w10, [sp, #2088]
	neg	w10, w10
	str	w9, [sp, #2132]
	str	w10, [sp, #2128]
	add	x9, sp, #2084
	str	x9, [x8, #1928]
	ldr	w9, [sp, #2128]
	cbnz	w9, LBB1_3683
; %bb.3682:
	ldr	w9, [sp, #2132]
	str	w9, [sp, #2116]
	b	LBB1_3687
LBB1_3683:
	ldr	w9, [sp, #2128]
	cmp	w9, #32
	b.ge	LBB1_3685
; %bb.3684:
	ldr	w9, [sp, #2132]
	ldr	w10, [sp, #2128]
	lsr	w9, w9, w10
	ldr	w10, [sp, #2132]
	ldr	w11, [sp, #2128]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #2116]
	b	LBB1_3686
LBB1_3685:
	ldr	w9, [sp, #2132]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #2116]
LBB1_3686:
	b	LBB1_3687
LBB1_3687:                              ; %shift32RightJamming.exit71
	ldr	w9, [sp, #2116]
	ldr	x10, [x8, #1928]
	str	w9, [x10]
	str	wzr, [sp, #2088]
	ldr	w9, [sp, #2084]
	and	w9, w9, #0x7f
	str	w9, [sp, #2068]
	ldr	w9, [sp, #2064]
	cbz	w9, LBB1_3690
; %bb.3688:
	ldr	w9, [sp, #2068]
	cbz	w9, LBB1_3690
; %bb.3689:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #2112]
	ldr	w9, [sp, #2112]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3690:
	b	LBB1_3691
LBB1_3691:
	b	LBB1_3692
LBB1_3692:
	ldr	w9, [sp, #2068]
	cbz	w9, LBB1_3694
; %bb.3693:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3694:
	ldr	w9, [sp, #2084]
	ldr	w10, [sp, #2072]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #2084]
	ldr	w9, [sp, #2068]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #2076]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #2084]
	and	w9, w10, w9
	str	w9, [sp, #2084]
	ldr	w9, [sp, #2084]
	cbnz	w9, LBB1_3696
; %bb.3695:
	str	wzr, [sp, #2088]
LBB1_3696:
	ldr	w9, [sp, #2092]
	ldr	w10, [sp, #2088]
	ldr	w11, [sp, #2084]
	str	w9, [sp, #2108]
	str	w10, [sp, #2104]
	str	w11, [sp, #2100]
	ldr	w9, [sp, #2108]
	ldr	w10, [sp, #2104]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #2100]
	add	w9, w9, w10
	str	w9, [sp, #2096]
LBB1_3697:                              ; %roundAndPackFloat32.exit70
	ldr	w9, [sp, #2096]
	str	w9, [sp, #2060]
LBB1_3698:                              ; %addFloat32Sigs.exit69
	ldr	w9, [sp, #2060]
	str	w9, [sp, #1624]
	b	LBB1_3863
LBB1_3699:
	ldr	w9, [sp, #1620]
	ldr	w10, [sp, #1616]
	ldr	w11, [sp, #1612]
	str	w9, [sp, #1664]
	str	w10, [sp, #1660]
	str	w11, [sp, #1656]
	ldr	w9, [sp, #1664]
	str	w9, [sp, #2016]
	ldr	w9, [sp, #2016]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #1640]
	ldr	w9, [sp, #1664]
	str	w9, [sp, #2012]
	ldr	w9, [sp, #2012]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #1652]
	ldr	w9, [sp, #1660]
	str	w9, [sp, #2008]
	ldr	w9, [sp, #2008]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #1636]
	ldr	w9, [sp, #1660]
	str	w9, [sp, #2004]
	ldr	w9, [sp, #2004]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #1648]
	ldr	w9, [sp, #1652]
	ldr	w10, [sp, #1648]
	sub	w9, w9, w10
	str	w9, [sp, #1628]
	ldr	w9, [sp, #1640]
	lsl	w9, w9, #7
	str	w9, [sp, #1640]
	ldr	w9, [sp, #1636]
	lsl	w9, w9, #7
	str	w9, [sp, #1636]
	ldr	w9, [sp, #1628]
	cmp	wzr, w9
	b.ge	LBB1_3701
; %bb.3700:
	ldr	w9, [sp, #1652]
	cmp	w9, #255
	b.eq	LBB1_3780
	b	LBB1_3809
LBB1_3701:
	ldr	w9, [sp, #1628]
	tbz	w9, #31, LBB1_3703
; %bb.3702:
	ldr	w9, [sp, #1648]
	cmp	w9, #255
	b.eq	LBB1_3740
	b	LBB1_3769
LBB1_3703:
	ldr	w9, [sp, #1652]
	cmp	w9, #255
	b.ne	LBB1_3733
; %bb.3704:
	ldr	w9, [sp, #1640]
	ldr	w10, [sp, #1636]
	orr	w9, w9, w10
	cbz	w9, LBB1_3732
; %bb.3705:
	ldr	w9, [sp, #1664]
	ldr	w10, [sp, #1660]
	str	w9, [sp, #1976]
	str	w10, [sp, #1972]
	ldr	w9, [sp, #1976]
	str	w9, [sp, #2000]
	ldr	w9, [sp, #2000]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1968]
	ldr	w9, [sp, #1976]
	str	w9, [sp, #1996]
	ldr	w9, [sp, #1996]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3707
; %bb.3706:
	ldr	w9, [sp, #1996]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3707:                              ; %float32_is_signaling_nan.exit68
	and	w9, w9, #0x1
	str	w9, [sp, #1964]
	ldr	w9, [sp, #1972]
	str	w9, [sp, #1992]
	ldr	w9, [sp, #1992]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1960]
	ldr	w9, [sp, #1972]
	str	w9, [sp, #1988]
	ldr	w9, [sp, #1988]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3709
; %bb.3708:
	ldr	w9, [sp, #1988]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3709:                              ; %float32_is_signaling_nan.exit67
	and	w9, w9, #0x1
	str	w9, [sp, #1956]
	ldr	w9, [sp, #1976]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1976]
	ldr	w9, [sp, #1972]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1972]
	ldr	w9, [sp, #1964]
	ldr	w10, [sp, #1956]
	orr	w9, w9, w10
	cbz	w9, LBB1_3711
; %bb.3710:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #1984]
	ldr	w9, [sp, #1984]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3711:
	ldr	w9, [sp, #1964]
	cbz	w9, LBB1_3718
; %bb.3712:
	ldr	w9, [sp, #1956]
	cbz	w9, LBB1_3714
; %bb.3713:
	b	LBB1_3722
LBB1_3714:
	ldr	w9, [sp, #1960]
	cbz	w9, LBB1_3716
; %bb.3715:
	ldr	w9, [sp, #1972]
	b	LBB1_3717
LBB1_3716:
	ldr	w9, [sp, #1976]
LBB1_3717:
	str	w9, [sp, #1980]
	b	LBB1_3731
LBB1_3718:
	ldr	w9, [sp, #1968]
	cbz	w9, LBB1_3730
; %bb.3719:
	ldr	w9, [sp, #1956]
	ldr	w10, [sp, #1960]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3721
; %bb.3720:
	ldr	w9, [sp, #1976]
	str	w9, [sp, #1980]
	b	LBB1_3731
LBB1_3721:
	b	LBB1_3722
LBB1_3722:
	ldr	w9, [sp, #1976]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1972]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3724
; %bb.3723:
	ldr	w9, [sp, #1972]
	str	w9, [sp, #1980]
	b	LBB1_3731
LBB1_3724:
	ldr	w9, [sp, #1972]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1976]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3726
; %bb.3725:
	ldr	w9, [sp, #1976]
	str	w9, [sp, #1980]
	b	LBB1_3731
LBB1_3726:
	ldr	w9, [sp, #1976]
	ldr	w10, [sp, #1972]
	cmp	w9, w10
	b.hs	LBB1_3728
; %bb.3727:
	ldr	w9, [sp, #1976]
	b	LBB1_3729
LBB1_3728:
	ldr	w9, [sp, #1972]
LBB1_3729:
	str	w9, [sp, #1980]
	b	LBB1_3731
LBB1_3730:
	ldr	w9, [sp, #1972]
	str	w9, [sp, #1980]
LBB1_3731:                              ; %propagateFloat32NaN.exit66
	ldr	w9, [sp, #1980]
	str	w9, [sp, #1668]
	b	LBB1_3862
LBB1_3732:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #1952]
	ldr	w9, [sp, #1952]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #1668]
	b	LBB1_3862
LBB1_3733:
	ldr	w9, [sp, #1652]
	cbnz	w9, LBB1_3735
; %bb.3734:
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #1652]
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #1648]
LBB1_3735:
	ldr	w9, [sp, #1636]
	ldr	w10, [sp, #1640]
	cmp	w9, w10
	b.hs	LBB1_3737
; %bb.3736:
	b	LBB1_3819
LBB1_3737:
	ldr	w9, [sp, #1640]
	ldr	w10, [sp, #1636]
	cmp	w9, w10
	b.hs	LBB1_3739
; %bb.3738:
	b	LBB1_3779
LBB1_3739:
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	cmp	w9, #2
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #1948]
	str	wzr, [sp, #1944]
	str	wzr, [sp, #1940]
	ldr	w9, [sp, #1948]
	ldr	w10, [sp, #1944]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #1940]
	add	w9, w9, w10
	str	w9, [sp, #1668]
	b	LBB1_3862
LBB1_3740:
	ldr	w9, [sp, #1636]
	cbz	w9, LBB1_3768
; %bb.3741:
	ldr	w9, [sp, #1664]
	ldr	w10, [sp, #1660]
	str	w9, [sp, #1912]
	str	w10, [sp, #1908]
	ldr	w9, [sp, #1912]
	str	w9, [sp, #1936]
	ldr	w9, [sp, #1936]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1904]
	ldr	w9, [sp, #1912]
	str	w9, [sp, #1932]
	ldr	w9, [sp, #1932]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3743
; %bb.3742:
	ldr	w9, [sp, #1932]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3743:                              ; %float32_is_signaling_nan.exit65
	and	w9, w9, #0x1
	str	w9, [sp, #1900]
	ldr	w9, [sp, #1908]
	str	w9, [sp, #1928]
	ldr	w9, [sp, #1928]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1896]
	ldr	w9, [sp, #1908]
	str	w9, [sp, #1924]
	ldr	w9, [sp, #1924]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3745
; %bb.3744:
	ldr	w9, [sp, #1924]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3745:                              ; %float32_is_signaling_nan.exit64
	and	w9, w9, #0x1
	str	w9, [sp, #1892]
	ldr	w9, [sp, #1912]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1912]
	ldr	w9, [sp, #1908]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1908]
	ldr	w9, [sp, #1900]
	ldr	w10, [sp, #1892]
	orr	w9, w9, w10
	cbz	w9, LBB1_3747
; %bb.3746:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #1920]
	ldr	w9, [sp, #1920]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3747:
	ldr	w9, [sp, #1900]
	cbz	w9, LBB1_3754
; %bb.3748:
	ldr	w9, [sp, #1892]
	cbz	w9, LBB1_3750
; %bb.3749:
	b	LBB1_3758
LBB1_3750:
	ldr	w9, [sp, #1896]
	cbz	w9, LBB1_3752
; %bb.3751:
	ldr	w9, [sp, #1908]
	b	LBB1_3753
LBB1_3752:
	ldr	w9, [sp, #1912]
LBB1_3753:
	str	w9, [sp, #1916]
	b	LBB1_3767
LBB1_3754:
	ldr	w9, [sp, #1904]
	cbz	w9, LBB1_3766
; %bb.3755:
	ldr	w9, [sp, #1892]
	ldr	w10, [sp, #1896]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3757
; %bb.3756:
	ldr	w9, [sp, #1912]
	str	w9, [sp, #1916]
	b	LBB1_3767
LBB1_3757:
	b	LBB1_3758
LBB1_3758:
	ldr	w9, [sp, #1912]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1908]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3760
; %bb.3759:
	ldr	w9, [sp, #1908]
	str	w9, [sp, #1916]
	b	LBB1_3767
LBB1_3760:
	ldr	w9, [sp, #1908]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1912]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3762
; %bb.3761:
	ldr	w9, [sp, #1912]
	str	w9, [sp, #1916]
	b	LBB1_3767
LBB1_3762:
	ldr	w9, [sp, #1912]
	ldr	w10, [sp, #1908]
	cmp	w9, w10
	b.hs	LBB1_3764
; %bb.3763:
	ldr	w9, [sp, #1912]
	b	LBB1_3765
LBB1_3764:
	ldr	w9, [sp, #1908]
LBB1_3765:
	str	w9, [sp, #1916]
	b	LBB1_3767
LBB1_3766:
	ldr	w9, [sp, #1908]
	str	w9, [sp, #1916]
LBB1_3767:                              ; %propagateFloat32NaN.exit63
	ldr	w9, [sp, #1916]
	str	w9, [sp, #1668]
	b	LBB1_3862
LBB1_3768:
	ldr	w9, [sp, #1656]
	eor	w9, w9, #0x1
	str	w9, [sp, #1888]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #1884]
	str	wzr, [sp, #1880]
	ldr	w9, [sp, #1888]
	ldr	w10, [sp, #1884]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #1880]
	add	w9, w9, w10
	str	w9, [sp, #1668]
	b	LBB1_3862
LBB1_3769:
	ldr	w9, [sp, #1652]
	cbnz	w9, LBB1_3771
; %bb.3770:
	ldr	w9, [sp, #1628]
	add	w9, w9, #1
	str	w9, [sp, #1628]
	b	LBB1_3772
LBB1_3771:
	ldr	w9, [sp, #1640]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #1640]
LBB1_3772:
	ldr	w9, [sp, #1640]
	ldr	w10, [sp, #1628]
	neg	w10, w10
	str	w9, [sp, #1876]
	str	w10, [sp, #1872]
	add	x9, sp, #1640
	str	x9, [x8, #1672]
	ldr	w9, [sp, #1872]
	cbnz	w9, LBB1_3774
; %bb.3773:
	ldr	w9, [sp, #1876]
	str	w9, [sp, #1860]
	b	LBB1_3778
LBB1_3774:
	ldr	w9, [sp, #1872]
	cmp	w9, #32
	b.ge	LBB1_3776
; %bb.3775:
	ldr	w9, [sp, #1876]
	ldr	w10, [sp, #1872]
	lsr	w9, w9, w10
	ldr	w10, [sp, #1876]
	ldr	w11, [sp, #1872]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #1860]
	b	LBB1_3777
LBB1_3776:
	ldr	w9, [sp, #1876]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #1860]
LBB1_3777:
	b	LBB1_3778
LBB1_3778:                              ; %shift32RightJamming.exit62
	ldr	w9, [sp, #1860]
	ldr	x10, [x8, #1672]
	str	w9, [x10]
	ldr	w9, [sp, #1636]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #1636]
LBB1_3779:
	ldr	w9, [sp, #1636]
	ldr	w10, [sp, #1640]
	sub	w9, w9, w10
	str	w9, [sp, #1632]
	ldr	w9, [sp, #1648]
	str	w9, [sp, #1644]
	ldr	w9, [sp, #1656]
	eor	w9, w9, #0x1
	str	w9, [sp, #1656]
	b	LBB1_3820
LBB1_3780:
	ldr	w9, [sp, #1640]
	cbz	w9, LBB1_3808
; %bb.3781:
	ldr	w9, [sp, #1664]
	ldr	w10, [sp, #1660]
	str	w9, [sp, #1832]
	str	w10, [sp, #1828]
	ldr	w9, [sp, #1832]
	str	w9, [sp, #1856]
	ldr	w9, [sp, #1856]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1824]
	ldr	w9, [sp, #1832]
	str	w9, [sp, #1852]
	ldr	w9, [sp, #1852]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3783
; %bb.3782:
	ldr	w9, [sp, #1852]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3783:                              ; %float32_is_signaling_nan.exit61
	and	w9, w9, #0x1
	str	w9, [sp, #1820]
	ldr	w9, [sp, #1828]
	str	w9, [sp, #1848]
	ldr	w9, [sp, #1848]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1816]
	ldr	w9, [sp, #1828]
	str	w9, [sp, #1844]
	ldr	w9, [sp, #1844]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3785
; %bb.3784:
	ldr	w9, [sp, #1844]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3785:                              ; %float32_is_signaling_nan.exit60
	and	w9, w9, #0x1
	str	w9, [sp, #1812]
	ldr	w9, [sp, #1832]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1832]
	ldr	w9, [sp, #1828]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1828]
	ldr	w9, [sp, #1820]
	ldr	w10, [sp, #1812]
	orr	w9, w9, w10
	cbz	w9, LBB1_3787
; %bb.3786:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #1840]
	ldr	w9, [sp, #1840]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3787:
	ldr	w9, [sp, #1820]
	cbz	w9, LBB1_3794
; %bb.3788:
	ldr	w9, [sp, #1812]
	cbz	w9, LBB1_3790
; %bb.3789:
	b	LBB1_3798
LBB1_3790:
	ldr	w9, [sp, #1816]
	cbz	w9, LBB1_3792
; %bb.3791:
	ldr	w9, [sp, #1828]
	b	LBB1_3793
LBB1_3792:
	ldr	w9, [sp, #1832]
LBB1_3793:
	str	w9, [sp, #1836]
	b	LBB1_3807
LBB1_3794:
	ldr	w9, [sp, #1824]
	cbz	w9, LBB1_3806
; %bb.3795:
	ldr	w9, [sp, #1812]
	ldr	w10, [sp, #1816]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3797
; %bb.3796:
	ldr	w9, [sp, #1832]
	str	w9, [sp, #1836]
	b	LBB1_3807
LBB1_3797:
	b	LBB1_3798
LBB1_3798:
	ldr	w9, [sp, #1832]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1828]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3800
; %bb.3799:
	ldr	w9, [sp, #1828]
	str	w9, [sp, #1836]
	b	LBB1_3807
LBB1_3800:
	ldr	w9, [sp, #1828]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1832]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3802
; %bb.3801:
	ldr	w9, [sp, #1832]
	str	w9, [sp, #1836]
	b	LBB1_3807
LBB1_3802:
	ldr	w9, [sp, #1832]
	ldr	w10, [sp, #1828]
	cmp	w9, w10
	b.hs	LBB1_3804
; %bb.3803:
	ldr	w9, [sp, #1832]
	b	LBB1_3805
LBB1_3804:
	ldr	w9, [sp, #1828]
LBB1_3805:
	str	w9, [sp, #1836]
	b	LBB1_3807
LBB1_3806:
	ldr	w9, [sp, #1828]
	str	w9, [sp, #1836]
LBB1_3807:                              ; %propagateFloat32NaN.exit59
	ldr	w9, [sp, #1836]
	str	w9, [sp, #1668]
	b	LBB1_3862
LBB1_3808:
	ldr	w9, [sp, #1664]
	str	w9, [sp, #1668]
	b	LBB1_3862
LBB1_3809:
	ldr	w9, [sp, #1648]
	cbnz	w9, LBB1_3811
; %bb.3810:
	ldr	w9, [sp, #1628]
	sub	w9, w9, #1
	str	w9, [sp, #1628]
	b	LBB1_3812
LBB1_3811:
	ldr	w9, [sp, #1636]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #1636]
LBB1_3812:
	ldr	w9, [sp, #1636]
	ldr	w10, [sp, #1628]
	str	w9, [sp, #1808]
	str	w10, [sp, #1804]
	add	x9, sp, #1636
	str	x9, [x8, #1600]
	ldr	w9, [sp, #1804]
	cbnz	w9, LBB1_3814
; %bb.3813:
	ldr	w9, [sp, #1808]
	str	w9, [sp, #1788]
	b	LBB1_3818
LBB1_3814:
	ldr	w9, [sp, #1804]
	cmp	w9, #32
	b.ge	LBB1_3816
; %bb.3815:
	ldr	w9, [sp, #1808]
	ldr	w10, [sp, #1804]
	lsr	w9, w9, w10
	ldr	w10, [sp, #1808]
	ldr	w11, [sp, #1804]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #1788]
	b	LBB1_3817
LBB1_3816:
	ldr	w9, [sp, #1808]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #1788]
LBB1_3817:
	b	LBB1_3818
LBB1_3818:                              ; %shift32RightJamming.exit58
	ldr	w9, [sp, #1788]
	ldr	x10, [x8, #1600]
	str	w9, [x10]
	ldr	w9, [sp, #1640]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #1640]
LBB1_3819:
	ldr	w9, [sp, #1640]
	ldr	w10, [sp, #1636]
	sub	w9, w9, w10
	str	w9, [sp, #1632]
	ldr	w9, [sp, #1652]
	str	w9, [sp, #1644]
LBB1_3820:
	ldr	w9, [sp, #1644]
	sub	w9, w9, #1
	str	w9, [sp, #1644]
	ldr	w9, [sp, #1656]
	ldr	w10, [sp, #1644]
	ldr	w11, [sp, #1632]
	str	w9, [sp, #1684]
	str	w10, [sp, #1680]
	str	w11, [sp, #1676]
	ldr	w9, [sp, #1676]
	str	w9, [sp, #1784]
	str	wzr, [sp, #1780]
	ldr	w9, [sp, #1784]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_3822
; %bb.3821:
	ldr	w9, [sp, #1780]
	add	w9, w9, #16
	str	w9, [sp, #1780]
	ldr	w9, [sp, #1784]
	lsl	w9, w9, #16
	str	w9, [sp, #1784]
LBB1_3822:
	ldr	w9, [sp, #1784]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_3824
; %bb.3823:
	ldr	w9, [sp, #1780]
	add	w9, w9, #8
	str	w9, [sp, #1780]
	ldr	w9, [sp, #1784]
	lsl	w9, w9, #8
	str	w9, [sp, #1784]
LBB1_3824:                              ; %countLeadingZeros32.exit57
	ldr	w9, [sp, #1784]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #1780]
	add	w9, w10, w9
	str	w9, [sp, #1780]
	ldr	w9, [sp, #1780]
	sub	w9, w9, #1
	str	w9, [sp, #1672]
	ldr	w9, [sp, #1684]
	ldr	w10, [sp, #1680]
	ldr	w11, [sp, #1672]
	sub	w10, w10, w11
	ldr	w11, [sp, #1676]
	ldr	w12, [sp, #1672]
	lsl	w11, w11, w12
	str	w9, [sp, #1716]
	str	w10, [sp, #1712]
	str	w11, [sp, #1708]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #1704]
	ldr	w9, [sp, #1704]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #1700]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #1696]
	ldr	w9, [sp, #1700]
	cbnz	w9, LBB1_3836
; %bb.3825:
	ldr	w9, [sp, #1704]
	cmp	w9, #1
	b.ne	LBB1_3827
; %bb.3826:
	str	wzr, [sp, #1696]
	b	LBB1_3835
LBB1_3827:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #1696]
	ldr	w9, [sp, #1716]
	cbz	w9, LBB1_3831
; %bb.3828:
	ldr	w9, [sp, #1704]
	cmp	w9, #3
	b.ne	LBB1_3830
; %bb.3829:
	str	wzr, [sp, #1696]
LBB1_3830:
	b	LBB1_3834
LBB1_3831:
	ldr	w9, [sp, #1704]
	cmp	w9, #2
	b.ne	LBB1_3833
; %bb.3832:
	str	wzr, [sp, #1696]
LBB1_3833:
	b	LBB1_3834
LBB1_3834:
	b	LBB1_3835
LBB1_3835:
	b	LBB1_3836
LBB1_3836:
	ldr	w9, [sp, #1708]
	and	w9, w9, #0x7f
	str	w9, [sp, #1692]
	ldr	w9, [sp, #1712]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_3856
; %bb.3837:
	ldr	w9, [sp, #1712]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_3840
; %bb.3838:
	ldr	w9, [sp, #1712]
	cmp	w9, #253
	b.ne	LBB1_3841
; %bb.3839:
	ldr	w9, [sp, #1708]
	ldr	w10, [sp, #1696]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_3841
LBB1_3840:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #1776]
	ldr	w9, [sp, #1776]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #1716]
	str	w9, [sp, #1772]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #1768]
	str	wzr, [sp, #1764]
	ldr	w9, [sp, #1772]
	ldr	w10, [sp, #1768]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #1764]
	add	w9, w9, w10
	ldr	w10, [sp, #1696]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #1720]
	b	LBB1_3861
LBB1_3841:
	ldr	w9, [sp, #1712]
	tbz	w9, #31, LBB1_3855
; %bb.3842:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_3845
; %bb.3843:
	ldr	w10, [sp, #1712]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_3845
; %bb.3844:
	ldr	w9, [sp, #1708]
	ldr	w10, [sp, #1696]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_3845:
	and	w9, w9, #0x1
	str	w9, [sp, #1688]
	ldr	w9, [sp, #1708]
	ldr	w10, [sp, #1712]
	neg	w10, w10
	str	w9, [sp, #1760]
	str	w10, [sp, #1756]
	add	x9, sp, #1708
	str	x9, [x8, #1552]
	ldr	w9, [sp, #1756]
	cbnz	w9, LBB1_3847
; %bb.3846:
	ldr	w9, [sp, #1760]
	str	w9, [sp, #1740]
	b	LBB1_3851
LBB1_3847:
	ldr	w9, [sp, #1756]
	cmp	w9, #32
	b.ge	LBB1_3849
; %bb.3848:
	ldr	w9, [sp, #1760]
	ldr	w10, [sp, #1756]
	lsr	w9, w9, w10
	ldr	w10, [sp, #1760]
	ldr	w11, [sp, #1756]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #1740]
	b	LBB1_3850
LBB1_3849:
	ldr	w9, [sp, #1760]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #1740]
LBB1_3850:
	b	LBB1_3851
LBB1_3851:                              ; %shift32RightJamming.exit56
	ldr	w9, [sp, #1740]
	ldr	x10, [x8, #1552]
	str	w9, [x10]
	str	wzr, [sp, #1712]
	ldr	w9, [sp, #1708]
	and	w9, w9, #0x7f
	str	w9, [sp, #1692]
	ldr	w9, [sp, #1688]
	cbz	w9, LBB1_3854
; %bb.3852:
	ldr	w9, [sp, #1692]
	cbz	w9, LBB1_3854
; %bb.3853:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #1736]
	ldr	w9, [sp, #1736]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3854:
	b	LBB1_3855
LBB1_3855:
	b	LBB1_3856
LBB1_3856:
	ldr	w9, [sp, #1692]
	cbz	w9, LBB1_3858
; %bb.3857:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3858:
	ldr	w9, [sp, #1708]
	ldr	w10, [sp, #1696]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #1708]
	ldr	w9, [sp, #1692]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #1700]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #1708]
	and	w9, w10, w9
	str	w9, [sp, #1708]
	ldr	w9, [sp, #1708]
	cbnz	w9, LBB1_3860
; %bb.3859:
	str	wzr, [sp, #1712]
LBB1_3860:
	ldr	w9, [sp, #1716]
	ldr	w10, [sp, #1712]
	ldr	w11, [sp, #1708]
	str	w9, [sp, #1732]
	str	w10, [sp, #1728]
	str	w11, [sp, #1724]
	ldr	w9, [sp, #1732]
	ldr	w10, [sp, #1728]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #1724]
	add	w9, w9, w10
	str	w9, [sp, #1720]
LBB1_3861:                              ; %roundAndPackFloat32.exit55
	ldr	w9, [sp, #1720]
	str	w9, [sp, #1668]
LBB1_3862:                              ; %subFloat32Sigs.exit54
	ldr	w9, [sp, #1668]
	str	w9, [sp, #1624]
LBB1_3863:                              ; %float32_add.exit53
	ldr	w9, [sp, #1624]
	fmov	s0, w9
	str	s0, [sp, #12]
	ldr	s0, [sp, #32]
	ldr	s1, [sp, #12]
	fmov	w9, s1
	fmov	w10, s0
	str	w9, [sp, #844]
	str	w10, [sp, #840]
	ldr	w9, [sp, #844]
	str	w9, [sp, #1604]
	ldr	w9, [sp, #1604]
	lsr	w9, w9, #31
	str	w9, [sp, #836]
	ldr	w9, [sp, #840]
	str	w9, [sp, #1600]
	ldr	w9, [sp, #1600]
	lsr	w9, w9, #31
	str	w9, [sp, #832]
	ldr	w9, [sp, #836]
	ldr	w10, [sp, #832]
	cmp	w9, w10
	b.ne	LBB1_4021
; %bb.3864:
	ldr	w9, [sp, #844]
	ldr	w10, [sp, #840]
	ldr	w11, [sp, #836]
	str	w9, [sp, #1280]
	str	w10, [sp, #1276]
	str	w11, [sp, #1272]
	ldr	w9, [sp, #1280]
	str	w9, [sp, #1596]
	ldr	w9, [sp, #1596]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #1256]
	ldr	w9, [sp, #1280]
	str	w9, [sp, #1592]
	ldr	w9, [sp, #1592]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #1268]
	ldr	w9, [sp, #1276]
	str	w9, [sp, #1588]
	ldr	w9, [sp, #1588]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #1252]
	ldr	w9, [sp, #1276]
	str	w9, [sp, #1584]
	ldr	w9, [sp, #1584]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #1264]
	ldr	w9, [sp, #1268]
	ldr	w10, [sp, #1264]
	sub	w9, w9, w10
	str	w9, [sp, #1244]
	ldr	w9, [sp, #1256]
	lsl	w9, w9, #6
	str	w9, [sp, #1256]
	ldr	w9, [sp, #1252]
	lsl	w9, w9, #6
	str	w9, [sp, #1252]
	ldr	w9, [sp, #1244]
	cmp	wzr, w9
	b.ge	LBB1_3905
; %bb.3865:
	ldr	w9, [sp, #1268]
	cmp	w9, #255
	b.ne	LBB1_3895
; %bb.3866:
	ldr	w9, [sp, #1256]
	cbz	w9, LBB1_3894
; %bb.3867:
	ldr	w9, [sp, #1280]
	ldr	w10, [sp, #1276]
	str	w9, [sp, #1556]
	str	w10, [sp, #1552]
	ldr	w9, [sp, #1556]
	str	w9, [sp, #1580]
	ldr	w9, [sp, #1580]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1548]
	ldr	w9, [sp, #1556]
	str	w9, [sp, #1576]
	ldr	w9, [sp, #1576]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3869
; %bb.3868:
	ldr	w9, [sp, #1576]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3869:                              ; %float32_is_signaling_nan.exit52
	and	w9, w9, #0x1
	str	w9, [sp, #1544]
	ldr	w9, [sp, #1552]
	str	w9, [sp, #1572]
	ldr	w9, [sp, #1572]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1540]
	ldr	w9, [sp, #1552]
	str	w9, [sp, #1568]
	ldr	w9, [sp, #1568]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3871
; %bb.3870:
	ldr	w9, [sp, #1568]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3871:                              ; %float32_is_signaling_nan.exit51
	and	w9, w9, #0x1
	str	w9, [sp, #1536]
	ldr	w9, [sp, #1556]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1556]
	ldr	w9, [sp, #1552]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1552]
	ldr	w9, [sp, #1544]
	ldr	w10, [sp, #1536]
	orr	w9, w9, w10
	cbz	w9, LBB1_3873
; %bb.3872:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #1564]
	ldr	w9, [sp, #1564]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3873:
	ldr	w9, [sp, #1544]
	cbz	w9, LBB1_3880
; %bb.3874:
	ldr	w9, [sp, #1536]
	cbz	w9, LBB1_3876
; %bb.3875:
	b	LBB1_3884
LBB1_3876:
	ldr	w9, [sp, #1540]
	cbz	w9, LBB1_3878
; %bb.3877:
	ldr	w9, [sp, #1552]
	b	LBB1_3879
LBB1_3878:
	ldr	w9, [sp, #1556]
LBB1_3879:
	str	w9, [sp, #1560]
	b	LBB1_3893
LBB1_3880:
	ldr	w9, [sp, #1548]
	cbz	w9, LBB1_3892
; %bb.3881:
	ldr	w9, [sp, #1536]
	ldr	w10, [sp, #1540]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3883
; %bb.3882:
	ldr	w9, [sp, #1556]
	str	w9, [sp, #1560]
	b	LBB1_3893
LBB1_3883:
	b	LBB1_3884
LBB1_3884:
	ldr	w9, [sp, #1556]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1552]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3886
; %bb.3885:
	ldr	w9, [sp, #1552]
	str	w9, [sp, #1560]
	b	LBB1_3893
LBB1_3886:
	ldr	w9, [sp, #1552]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1556]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3888
; %bb.3887:
	ldr	w9, [sp, #1556]
	str	w9, [sp, #1560]
	b	LBB1_3893
LBB1_3888:
	ldr	w9, [sp, #1556]
	ldr	w10, [sp, #1552]
	cmp	w9, w10
	b.hs	LBB1_3890
; %bb.3889:
	ldr	w9, [sp, #1556]
	b	LBB1_3891
LBB1_3890:
	ldr	w9, [sp, #1552]
LBB1_3891:
	str	w9, [sp, #1560]
	b	LBB1_3893
LBB1_3892:
	ldr	w9, [sp, #1552]
	str	w9, [sp, #1560]
LBB1_3893:                              ; %propagateFloat32NaN.exit50
	ldr	w9, [sp, #1560]
	str	w9, [sp, #1284]
	b	LBB1_4020
LBB1_3894:
	ldr	w9, [sp, #1280]
	str	w9, [sp, #1284]
	b	LBB1_4020
LBB1_3895:
	ldr	w9, [sp, #1264]
	cbnz	w9, LBB1_3897
; %bb.3896:
	ldr	w9, [sp, #1244]
	sub	w9, w9, #1
	str	w9, [sp, #1244]
	b	LBB1_3898
LBB1_3897:
	ldr	w9, [sp, #1252]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #1252]
LBB1_3898:
	ldr	w9, [sp, #1252]
	ldr	w10, [sp, #1244]
	str	w9, [sp, #1532]
	str	w10, [sp, #1528]
	add	x9, sp, #1252
	str	x9, [x8, #1328]
	ldr	w9, [sp, #1528]
	cbnz	w9, LBB1_3900
; %bb.3899:
	ldr	w9, [sp, #1532]
	str	w9, [sp, #1516]
	b	LBB1_3904
LBB1_3900:
	ldr	w9, [sp, #1528]
	cmp	w9, #32
	b.ge	LBB1_3902
; %bb.3901:
	ldr	w9, [sp, #1532]
	ldr	w10, [sp, #1528]
	lsr	w9, w9, w10
	ldr	w10, [sp, #1532]
	ldr	w11, [sp, #1528]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #1516]
	b	LBB1_3903
LBB1_3902:
	ldr	w9, [sp, #1532]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #1516]
LBB1_3903:
	b	LBB1_3904
LBB1_3904:                              ; %shift32RightJamming.exit49
	ldr	w9, [sp, #1516]
	ldr	x10, [x8, #1328]
	str	w9, [x10]
	ldr	w9, [sp, #1268]
	str	w9, [sp, #1260]
	b	LBB1_3979
LBB1_3905:
	ldr	w9, [sp, #1244]
	tbz	w9, #31, LBB1_3946
; %bb.3906:
	ldr	w9, [sp, #1264]
	cmp	w9, #255
	b.ne	LBB1_3936
; %bb.3907:
	ldr	w9, [sp, #1252]
	cbz	w9, LBB1_3935
; %bb.3908:
	ldr	w9, [sp, #1280]
	ldr	w10, [sp, #1276]
	str	w9, [sp, #1488]
	str	w10, [sp, #1484]
	ldr	w9, [sp, #1488]
	str	w9, [sp, #1512]
	ldr	w9, [sp, #1512]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1480]
	ldr	w9, [sp, #1488]
	str	w9, [sp, #1508]
	ldr	w9, [sp, #1508]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3910
; %bb.3909:
	ldr	w9, [sp, #1508]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3910:                              ; %float32_is_signaling_nan.exit48
	and	w9, w9, #0x1
	str	w9, [sp, #1476]
	ldr	w9, [sp, #1484]
	str	w9, [sp, #1504]
	ldr	w9, [sp, #1504]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1472]
	ldr	w9, [sp, #1484]
	str	w9, [sp, #1500]
	ldr	w9, [sp, #1500]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3912
; %bb.3911:
	ldr	w9, [sp, #1500]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3912:                              ; %float32_is_signaling_nan.exit47
	and	w9, w9, #0x1
	str	w9, [sp, #1468]
	ldr	w9, [sp, #1488]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1488]
	ldr	w9, [sp, #1484]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1484]
	ldr	w9, [sp, #1476]
	ldr	w10, [sp, #1468]
	orr	w9, w9, w10
	cbz	w9, LBB1_3914
; %bb.3913:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #1496]
	ldr	w9, [sp, #1496]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3914:
	ldr	w9, [sp, #1476]
	cbz	w9, LBB1_3921
; %bb.3915:
	ldr	w9, [sp, #1468]
	cbz	w9, LBB1_3917
; %bb.3916:
	b	LBB1_3925
LBB1_3917:
	ldr	w9, [sp, #1472]
	cbz	w9, LBB1_3919
; %bb.3918:
	ldr	w9, [sp, #1484]
	b	LBB1_3920
LBB1_3919:
	ldr	w9, [sp, #1488]
LBB1_3920:
	str	w9, [sp, #1492]
	b	LBB1_3934
LBB1_3921:
	ldr	w9, [sp, #1480]
	cbz	w9, LBB1_3933
; %bb.3922:
	ldr	w9, [sp, #1468]
	ldr	w10, [sp, #1472]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3924
; %bb.3923:
	ldr	w9, [sp, #1488]
	str	w9, [sp, #1492]
	b	LBB1_3934
LBB1_3924:
	b	LBB1_3925
LBB1_3925:
	ldr	w9, [sp, #1488]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1484]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3927
; %bb.3926:
	ldr	w9, [sp, #1484]
	str	w9, [sp, #1492]
	b	LBB1_3934
LBB1_3927:
	ldr	w9, [sp, #1484]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1488]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3929
; %bb.3928:
	ldr	w9, [sp, #1488]
	str	w9, [sp, #1492]
	b	LBB1_3934
LBB1_3929:
	ldr	w9, [sp, #1488]
	ldr	w10, [sp, #1484]
	cmp	w9, w10
	b.hs	LBB1_3931
; %bb.3930:
	ldr	w9, [sp, #1488]
	b	LBB1_3932
LBB1_3931:
	ldr	w9, [sp, #1484]
LBB1_3932:
	str	w9, [sp, #1492]
	b	LBB1_3934
LBB1_3933:
	ldr	w9, [sp, #1484]
	str	w9, [sp, #1492]
LBB1_3934:                              ; %propagateFloat32NaN.exit46
	ldr	w9, [sp, #1492]
	str	w9, [sp, #1284]
	b	LBB1_4020
LBB1_3935:
	ldr	w9, [sp, #1272]
	str	w9, [sp, #1464]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #1460]
	str	wzr, [sp, #1456]
	ldr	w9, [sp, #1464]
	ldr	w10, [sp, #1460]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #1456]
	add	w9, w9, w10
	str	w9, [sp, #1284]
	b	LBB1_4020
LBB1_3936:
	ldr	w9, [sp, #1268]
	cbnz	w9, LBB1_3938
; %bb.3937:
	ldr	w9, [sp, #1244]
	add	w9, w9, #1
	str	w9, [sp, #1244]
	b	LBB1_3939
LBB1_3938:
	ldr	w9, [sp, #1256]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #1256]
LBB1_3939:
	ldr	w9, [sp, #1256]
	ldr	w10, [sp, #1244]
	neg	w10, w10
	str	w9, [sp, #1452]
	str	w10, [sp, #1448]
	add	x9, sp, #1256
	str	x9, [x8, #1248]
	ldr	w9, [sp, #1448]
	cbnz	w9, LBB1_3941
; %bb.3940:
	ldr	w9, [sp, #1452]
	str	w9, [sp, #1436]
	b	LBB1_3945
LBB1_3941:
	ldr	w9, [sp, #1448]
	cmp	w9, #32
	b.ge	LBB1_3943
; %bb.3942:
	ldr	w9, [sp, #1452]
	ldr	w10, [sp, #1448]
	lsr	w9, w9, w10
	ldr	w10, [sp, #1452]
	ldr	w11, [sp, #1448]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #1436]
	b	LBB1_3944
LBB1_3943:
	ldr	w9, [sp, #1452]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #1436]
LBB1_3944:
	b	LBB1_3945
LBB1_3945:                              ; %shift32RightJamming.exit45
	ldr	w9, [sp, #1436]
	ldr	x10, [x8, #1248]
	str	w9, [x10]
	ldr	w9, [sp, #1264]
	str	w9, [sp, #1260]
	b	LBB1_3979
LBB1_3946:
	ldr	w9, [sp, #1268]
	cmp	w9, #255
	b.ne	LBB1_3976
; %bb.3947:
	ldr	w9, [sp, #1256]
	ldr	w10, [sp, #1252]
	orr	w9, w9, w10
	cbz	w9, LBB1_3975
; %bb.3948:
	ldr	w9, [sp, #1280]
	ldr	w10, [sp, #1276]
	str	w9, [sp, #1408]
	str	w10, [sp, #1404]
	ldr	w9, [sp, #1408]
	str	w9, [sp, #1432]
	ldr	w9, [sp, #1432]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1400]
	ldr	w9, [sp, #1408]
	str	w9, [sp, #1428]
	ldr	w9, [sp, #1428]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3950
; %bb.3949:
	ldr	w9, [sp, #1428]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3950:                              ; %float32_is_signaling_nan.exit44
	and	w9, w9, #0x1
	str	w9, [sp, #1396]
	ldr	w9, [sp, #1404]
	str	w9, [sp, #1424]
	ldr	w9, [sp, #1424]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1392]
	ldr	w9, [sp, #1404]
	str	w9, [sp, #1420]
	ldr	w9, [sp, #1420]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_3952
; %bb.3951:
	ldr	w9, [sp, #1420]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_3952:                              ; %float32_is_signaling_nan.exit43
	and	w9, w9, #0x1
	str	w9, [sp, #1388]
	ldr	w9, [sp, #1408]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1408]
	ldr	w9, [sp, #1404]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1404]
	ldr	w9, [sp, #1396]
	ldr	w10, [sp, #1388]
	orr	w9, w9, w10
	cbz	w9, LBB1_3954
; %bb.3953:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #1416]
	ldr	w9, [sp, #1416]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_3954:
	ldr	w9, [sp, #1396]
	cbz	w9, LBB1_3961
; %bb.3955:
	ldr	w9, [sp, #1388]
	cbz	w9, LBB1_3957
; %bb.3956:
	b	LBB1_3965
LBB1_3957:
	ldr	w9, [sp, #1392]
	cbz	w9, LBB1_3959
; %bb.3958:
	ldr	w9, [sp, #1404]
	b	LBB1_3960
LBB1_3959:
	ldr	w9, [sp, #1408]
LBB1_3960:
	str	w9, [sp, #1412]
	b	LBB1_3974
LBB1_3961:
	ldr	w9, [sp, #1400]
	cbz	w9, LBB1_3973
; %bb.3962:
	ldr	w9, [sp, #1388]
	ldr	w10, [sp, #1392]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_3964
; %bb.3963:
	ldr	w9, [sp, #1408]
	str	w9, [sp, #1412]
	b	LBB1_3974
LBB1_3964:
	b	LBB1_3965
LBB1_3965:
	ldr	w9, [sp, #1408]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1404]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3967
; %bb.3966:
	ldr	w9, [sp, #1404]
	str	w9, [sp, #1412]
	b	LBB1_3974
LBB1_3967:
	ldr	w9, [sp, #1404]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1408]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_3969
; %bb.3968:
	ldr	w9, [sp, #1408]
	str	w9, [sp, #1412]
	b	LBB1_3974
LBB1_3969:
	ldr	w9, [sp, #1408]
	ldr	w10, [sp, #1404]
	cmp	w9, w10
	b.hs	LBB1_3971
; %bb.3970:
	ldr	w9, [sp, #1408]
	b	LBB1_3972
LBB1_3971:
	ldr	w9, [sp, #1404]
LBB1_3972:
	str	w9, [sp, #1412]
	b	LBB1_3974
LBB1_3973:
	ldr	w9, [sp, #1404]
	str	w9, [sp, #1412]
LBB1_3974:                              ; %propagateFloat32NaN.exit42
	ldr	w9, [sp, #1412]
	str	w9, [sp, #1284]
	b	LBB1_4020
LBB1_3975:
	ldr	w9, [sp, #1280]
	str	w9, [sp, #1284]
	b	LBB1_4020
LBB1_3976:
	ldr	w9, [sp, #1268]
	cbnz	w9, LBB1_3978
; %bb.3977:
	ldr	w9, [sp, #1272]
	ldr	w10, [sp, #1256]
	ldr	w11, [sp, #1252]
	add	w10, w10, w11
	lsr	w10, w10, #6
	str	w9, [sp, #1384]
	str	wzr, [sp, #1380]
	str	w10, [sp, #1376]
	ldr	w9, [sp, #1384]
	ldr	w10, [sp, #1380]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #1376]
	add	w9, w9, w10
	str	w9, [sp, #1284]
	b	LBB1_4020
LBB1_3978:
	ldr	w9, [sp, #1256]
	mov	w10, #1073741824                ; =0x40000000
	add	w9, w9, w10
	ldr	w10, [sp, #1252]
	add	w9, w9, w10
	str	w9, [sp, #1248]
	ldr	w9, [sp, #1268]
	str	w9, [sp, #1260]
	b	LBB1_3982
LBB1_3979:
	ldr	w9, [sp, #1256]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #1256]
	ldr	w9, [sp, #1256]
	ldr	w10, [sp, #1252]
	add	w9, w9, w10
	lsl	w9, w9, #1
	str	w9, [sp, #1248]
	ldr	w9, [sp, #1260]
	sub	w9, w9, #1
	str	w9, [sp, #1260]
	ldr	w9, [sp, #1248]
	tbz	w9, #31, LBB1_3981
; %bb.3980:
	ldr	w9, [sp, #1256]
	ldr	w10, [sp, #1252]
	add	w9, w9, w10
	str	w9, [sp, #1248]
	ldr	w9, [sp, #1260]
	add	w9, w9, #1
	str	w9, [sp, #1260]
LBB1_3981:
	b	LBB1_3982
LBB1_3982:
	ldr	w9, [sp, #1272]
	ldr	w10, [sp, #1260]
	ldr	w11, [sp, #1248]
	str	w9, [sp, #1316]
	str	w10, [sp, #1312]
	str	w11, [sp, #1308]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #1304]
	ldr	w9, [sp, #1304]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #1300]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #1296]
	ldr	w9, [sp, #1300]
	cbnz	w9, LBB1_3994
; %bb.3983:
	ldr	w9, [sp, #1304]
	cmp	w9, #1
	b.ne	LBB1_3985
; %bb.3984:
	str	wzr, [sp, #1296]
	b	LBB1_3993
LBB1_3985:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #1296]
	ldr	w9, [sp, #1316]
	cbz	w9, LBB1_3989
; %bb.3986:
	ldr	w9, [sp, #1304]
	cmp	w9, #3
	b.ne	LBB1_3988
; %bb.3987:
	str	wzr, [sp, #1296]
LBB1_3988:
	b	LBB1_3992
LBB1_3989:
	ldr	w9, [sp, #1304]
	cmp	w9, #2
	b.ne	LBB1_3991
; %bb.3990:
	str	wzr, [sp, #1296]
LBB1_3991:
	b	LBB1_3992
LBB1_3992:
	b	LBB1_3993
LBB1_3993:
	b	LBB1_3994
LBB1_3994:
	ldr	w9, [sp, #1308]
	and	w9, w9, #0x7f
	str	w9, [sp, #1292]
	ldr	w9, [sp, #1312]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_4014
; %bb.3995:
	ldr	w9, [sp, #1312]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_3998
; %bb.3996:
	ldr	w9, [sp, #1312]
	cmp	w9, #253
	b.ne	LBB1_3999
; %bb.3997:
	ldr	w9, [sp, #1308]
	ldr	w10, [sp, #1296]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_3999
LBB1_3998:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #1372]
	ldr	w9, [sp, #1372]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #1316]
	str	w9, [sp, #1368]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #1364]
	str	wzr, [sp, #1360]
	ldr	w9, [sp, #1368]
	ldr	w10, [sp, #1364]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #1360]
	add	w9, w9, w10
	ldr	w10, [sp, #1296]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #1320]
	b	LBB1_4019
LBB1_3999:
	ldr	w9, [sp, #1312]
	tbz	w9, #31, LBB1_4013
; %bb.4000:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_4003
; %bb.4001:
	ldr	w10, [sp, #1312]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_4003
; %bb.4002:
	ldr	w9, [sp, #1308]
	ldr	w10, [sp, #1296]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_4003:
	and	w9, w9, #0x1
	str	w9, [sp, #1288]
	ldr	w9, [sp, #1308]
	ldr	w10, [sp, #1312]
	neg	w10, w10
	str	w9, [sp, #1356]
	str	w10, [sp, #1352]
	add	x9, sp, #1308
	str	x9, [x8, #1152]
	ldr	w9, [sp, #1352]
	cbnz	w9, LBB1_4005
; %bb.4004:
	ldr	w9, [sp, #1356]
	str	w9, [sp, #1340]
	b	LBB1_4009
LBB1_4005:
	ldr	w9, [sp, #1352]
	cmp	w9, #32
	b.ge	LBB1_4007
; %bb.4006:
	ldr	w9, [sp, #1356]
	ldr	w10, [sp, #1352]
	lsr	w9, w9, w10
	ldr	w10, [sp, #1356]
	ldr	w11, [sp, #1352]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #1340]
	b	LBB1_4008
LBB1_4007:
	ldr	w9, [sp, #1356]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #1340]
LBB1_4008:
	b	LBB1_4009
LBB1_4009:                              ; %shift32RightJamming.exit41
	ldr	w9, [sp, #1340]
	ldr	x10, [x8, #1152]
	str	w9, [x10]
	str	wzr, [sp, #1312]
	ldr	w9, [sp, #1308]
	and	w9, w9, #0x7f
	str	w9, [sp, #1292]
	ldr	w9, [sp, #1288]
	cbz	w9, LBB1_4012
; %bb.4010:
	ldr	w9, [sp, #1292]
	cbz	w9, LBB1_4012
; %bb.4011:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #1336]
	ldr	w9, [sp, #1336]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_4012:
	b	LBB1_4013
LBB1_4013:
	b	LBB1_4014
LBB1_4014:
	ldr	w9, [sp, #1292]
	cbz	w9, LBB1_4016
; %bb.4015:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_4016:
	ldr	w9, [sp, #1308]
	ldr	w10, [sp, #1296]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #1308]
	ldr	w9, [sp, #1292]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #1300]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #1308]
	and	w9, w10, w9
	str	w9, [sp, #1308]
	ldr	w9, [sp, #1308]
	cbnz	w9, LBB1_4018
; %bb.4017:
	str	wzr, [sp, #1312]
LBB1_4018:
	ldr	w9, [sp, #1316]
	ldr	w10, [sp, #1312]
	ldr	w11, [sp, #1308]
	str	w9, [sp, #1332]
	str	w10, [sp, #1328]
	str	w11, [sp, #1324]
	ldr	w9, [sp, #1332]
	ldr	w10, [sp, #1328]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #1324]
	add	w9, w9, w10
	str	w9, [sp, #1320]
LBB1_4019:                              ; %roundAndPackFloat32.exit40
	ldr	w9, [sp, #1320]
	str	w9, [sp, #1284]
LBB1_4020:                              ; %addFloat32Sigs.exit39
	ldr	w9, [sp, #1284]
	str	w9, [sp, #848]
	b	LBB1_4185
LBB1_4021:
	ldr	w9, [sp, #844]
	ldr	w10, [sp, #840]
	ldr	w11, [sp, #836]
	str	w9, [sp, #888]
	str	w10, [sp, #884]
	str	w11, [sp, #880]
	ldr	w9, [sp, #888]
	str	w9, [sp, #1240]
	ldr	w9, [sp, #1240]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #864]
	ldr	w9, [sp, #888]
	str	w9, [sp, #1236]
	ldr	w9, [sp, #1236]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #876]
	ldr	w9, [sp, #884]
	str	w9, [sp, #1232]
	ldr	w9, [sp, #1232]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #860]
	ldr	w9, [sp, #884]
	str	w9, [sp, #1228]
	ldr	w9, [sp, #1228]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #872]
	ldr	w9, [sp, #876]
	ldr	w10, [sp, #872]
	sub	w9, w9, w10
	str	w9, [sp, #852]
	ldr	w9, [sp, #864]
	lsl	w9, w9, #7
	str	w9, [sp, #864]
	ldr	w9, [sp, #860]
	lsl	w9, w9, #7
	str	w9, [sp, #860]
	ldr	w9, [sp, #852]
	cmp	wzr, w9
	b.ge	LBB1_4023
; %bb.4022:
	ldr	w9, [sp, #876]
	cmp	w9, #255
	b.eq	LBB1_4102
	b	LBB1_4131
LBB1_4023:
	ldr	w9, [sp, #852]
	tbz	w9, #31, LBB1_4025
; %bb.4024:
	ldr	w9, [sp, #872]
	cmp	w9, #255
	b.eq	LBB1_4062
	b	LBB1_4091
LBB1_4025:
	ldr	w9, [sp, #876]
	cmp	w9, #255
	b.ne	LBB1_4055
; %bb.4026:
	ldr	w9, [sp, #864]
	ldr	w10, [sp, #860]
	orr	w9, w9, w10
	cbz	w9, LBB1_4054
; %bb.4027:
	ldr	w9, [sp, #888]
	ldr	w10, [sp, #884]
	str	w9, [sp, #1200]
	str	w10, [sp, #1196]
	ldr	w9, [sp, #1200]
	str	w9, [sp, #1224]
	ldr	w9, [sp, #1224]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1192]
	ldr	w9, [sp, #1200]
	str	w9, [sp, #1220]
	ldr	w9, [sp, #1220]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_4029
; %bb.4028:
	ldr	w9, [sp, #1220]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_4029:                              ; %float32_is_signaling_nan.exit38
	and	w9, w9, #0x1
	str	w9, [sp, #1188]
	ldr	w9, [sp, #1196]
	str	w9, [sp, #1216]
	ldr	w9, [sp, #1216]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1184]
	ldr	w9, [sp, #1196]
	str	w9, [sp, #1212]
	ldr	w9, [sp, #1212]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_4031
; %bb.4030:
	ldr	w9, [sp, #1212]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_4031:                              ; %float32_is_signaling_nan.exit37
	and	w9, w9, #0x1
	str	w9, [sp, #1180]
	ldr	w9, [sp, #1200]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1200]
	ldr	w9, [sp, #1196]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1196]
	ldr	w9, [sp, #1188]
	ldr	w10, [sp, #1180]
	orr	w9, w9, w10
	cbz	w9, LBB1_4033
; %bb.4032:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #1208]
	ldr	w9, [sp, #1208]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_4033:
	ldr	w9, [sp, #1188]
	cbz	w9, LBB1_4040
; %bb.4034:
	ldr	w9, [sp, #1180]
	cbz	w9, LBB1_4036
; %bb.4035:
	b	LBB1_4044
LBB1_4036:
	ldr	w9, [sp, #1184]
	cbz	w9, LBB1_4038
; %bb.4037:
	ldr	w9, [sp, #1196]
	b	LBB1_4039
LBB1_4038:
	ldr	w9, [sp, #1200]
LBB1_4039:
	str	w9, [sp, #1204]
	b	LBB1_4053
LBB1_4040:
	ldr	w9, [sp, #1192]
	cbz	w9, LBB1_4052
; %bb.4041:
	ldr	w9, [sp, #1180]
	ldr	w10, [sp, #1184]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_4043
; %bb.4042:
	ldr	w9, [sp, #1200]
	str	w9, [sp, #1204]
	b	LBB1_4053
LBB1_4043:
	b	LBB1_4044
LBB1_4044:
	ldr	w9, [sp, #1200]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1196]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_4046
; %bb.4045:
	ldr	w9, [sp, #1196]
	str	w9, [sp, #1204]
	b	LBB1_4053
LBB1_4046:
	ldr	w9, [sp, #1196]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1200]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_4048
; %bb.4047:
	ldr	w9, [sp, #1200]
	str	w9, [sp, #1204]
	b	LBB1_4053
LBB1_4048:
	ldr	w9, [sp, #1200]
	ldr	w10, [sp, #1196]
	cmp	w9, w10
	b.hs	LBB1_4050
; %bb.4049:
	ldr	w9, [sp, #1200]
	b	LBB1_4051
LBB1_4050:
	ldr	w9, [sp, #1196]
LBB1_4051:
	str	w9, [sp, #1204]
	b	LBB1_4053
LBB1_4052:
	ldr	w9, [sp, #1196]
	str	w9, [sp, #1204]
LBB1_4053:                              ; %propagateFloat32NaN.exit36
	ldr	w9, [sp, #1204]
	str	w9, [sp, #892]
	b	LBB1_4184
LBB1_4054:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #1176]
	ldr	w9, [sp, #1176]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	mov	w9, #-4194304                   ; =0xffc00000
	str	w9, [sp, #892]
	b	LBB1_4184
LBB1_4055:
	ldr	w9, [sp, #876]
	cbnz	w9, LBB1_4057
; %bb.4056:
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #876]
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #872]
LBB1_4057:
	ldr	w9, [sp, #860]
	ldr	w10, [sp, #864]
	cmp	w9, w10
	b.hs	LBB1_4059
; %bb.4058:
	b	LBB1_4141
LBB1_4059:
	ldr	w9, [sp, #864]
	ldr	w10, [sp, #860]
	cmp	w9, w10
	b.hs	LBB1_4061
; %bb.4060:
	b	LBB1_4101
LBB1_4061:
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	cmp	w9, #2
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #1172]
	str	wzr, [sp, #1168]
	str	wzr, [sp, #1164]
	ldr	w9, [sp, #1172]
	ldr	w10, [sp, #1168]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #1164]
	add	w9, w9, w10
	str	w9, [sp, #892]
	b	LBB1_4184
LBB1_4062:
	ldr	w9, [sp, #860]
	cbz	w9, LBB1_4090
; %bb.4063:
	ldr	w9, [sp, #888]
	ldr	w10, [sp, #884]
	str	w9, [sp, #1136]
	str	w10, [sp, #1132]
	ldr	w9, [sp, #1136]
	str	w9, [sp, #1160]
	ldr	w9, [sp, #1160]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1128]
	ldr	w9, [sp, #1136]
	str	w9, [sp, #1156]
	ldr	w9, [sp, #1156]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_4065
; %bb.4064:
	ldr	w9, [sp, #1156]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_4065:                              ; %float32_is_signaling_nan.exit35
	and	w9, w9, #0x1
	str	w9, [sp, #1124]
	ldr	w9, [sp, #1132]
	str	w9, [sp, #1152]
	ldr	w9, [sp, #1152]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1120]
	ldr	w9, [sp, #1132]
	str	w9, [sp, #1148]
	ldr	w9, [sp, #1148]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_4067
; %bb.4066:
	ldr	w9, [sp, #1148]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_4067:                              ; %float32_is_signaling_nan.exit34
	and	w9, w9, #0x1
	str	w9, [sp, #1116]
	ldr	w9, [sp, #1136]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1136]
	ldr	w9, [sp, #1132]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1132]
	ldr	w9, [sp, #1124]
	ldr	w10, [sp, #1116]
	orr	w9, w9, w10
	cbz	w9, LBB1_4069
; %bb.4068:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #1144]
	ldr	w9, [sp, #1144]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_4069:
	ldr	w9, [sp, #1124]
	cbz	w9, LBB1_4076
; %bb.4070:
	ldr	w9, [sp, #1116]
	cbz	w9, LBB1_4072
; %bb.4071:
	b	LBB1_4080
LBB1_4072:
	ldr	w9, [sp, #1120]
	cbz	w9, LBB1_4074
; %bb.4073:
	ldr	w9, [sp, #1132]
	b	LBB1_4075
LBB1_4074:
	ldr	w9, [sp, #1136]
LBB1_4075:
	str	w9, [sp, #1140]
	b	LBB1_4089
LBB1_4076:
	ldr	w9, [sp, #1128]
	cbz	w9, LBB1_4088
; %bb.4077:
	ldr	w9, [sp, #1116]
	ldr	w10, [sp, #1120]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_4079
; %bb.4078:
	ldr	w9, [sp, #1136]
	str	w9, [sp, #1140]
	b	LBB1_4089
LBB1_4079:
	b	LBB1_4080
LBB1_4080:
	ldr	w9, [sp, #1136]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1132]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_4082
; %bb.4081:
	ldr	w9, [sp, #1132]
	str	w9, [sp, #1140]
	b	LBB1_4089
LBB1_4082:
	ldr	w9, [sp, #1132]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1136]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_4084
; %bb.4083:
	ldr	w9, [sp, #1136]
	str	w9, [sp, #1140]
	b	LBB1_4089
LBB1_4084:
	ldr	w9, [sp, #1136]
	ldr	w10, [sp, #1132]
	cmp	w9, w10
	b.hs	LBB1_4086
; %bb.4085:
	ldr	w9, [sp, #1136]
	b	LBB1_4087
LBB1_4086:
	ldr	w9, [sp, #1132]
LBB1_4087:
	str	w9, [sp, #1140]
	b	LBB1_4089
LBB1_4088:
	ldr	w9, [sp, #1132]
	str	w9, [sp, #1140]
LBB1_4089:                              ; %propagateFloat32NaN.exit33
	ldr	w9, [sp, #1140]
	str	w9, [sp, #892]
	b	LBB1_4184
LBB1_4090:
	ldr	w9, [sp, #880]
	eor	w9, w9, #0x1
	str	w9, [sp, #1112]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #1108]
	str	wzr, [sp, #1104]
	ldr	w9, [sp, #1112]
	ldr	w10, [sp, #1108]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #1104]
	add	w9, w9, w10
	str	w9, [sp, #892]
	b	LBB1_4184
LBB1_4091:
	ldr	w9, [sp, #876]
	cbnz	w9, LBB1_4093
; %bb.4092:
	ldr	w9, [sp, #852]
	add	w9, w9, #1
	str	w9, [sp, #852]
	b	LBB1_4094
LBB1_4093:
	ldr	w9, [sp, #864]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #864]
LBB1_4094:
	ldr	w9, [sp, #864]
	ldr	w10, [sp, #852]
	neg	w10, w10
	str	w9, [sp, #1100]
	str	w10, [sp, #1096]
	add	x9, sp, #864
	str	x9, [x8, #896]
	ldr	w9, [sp, #1096]
	cbnz	w9, LBB1_4096
; %bb.4095:
	ldr	w9, [sp, #1100]
	str	w9, [sp, #1084]
	b	LBB1_4100
LBB1_4096:
	ldr	w9, [sp, #1096]
	cmp	w9, #32
	b.ge	LBB1_4098
; %bb.4097:
	ldr	w9, [sp, #1100]
	ldr	w10, [sp, #1096]
	lsr	w9, w9, w10
	ldr	w10, [sp, #1100]
	ldr	w11, [sp, #1096]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #1084]
	b	LBB1_4099
LBB1_4098:
	ldr	w9, [sp, #1100]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #1084]
LBB1_4099:
	b	LBB1_4100
LBB1_4100:                              ; %shift32RightJamming.exit32
	ldr	w9, [sp, #1084]
	ldr	x10, [x8, #896]
	str	w9, [x10]
	ldr	w9, [sp, #860]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #860]
LBB1_4101:
	ldr	w9, [sp, #860]
	ldr	w10, [sp, #864]
	sub	w9, w9, w10
	str	w9, [sp, #856]
	ldr	w9, [sp, #872]
	str	w9, [sp, #868]
	ldr	w9, [sp, #880]
	eor	w9, w9, #0x1
	str	w9, [sp, #880]
	b	LBB1_4142
LBB1_4102:
	ldr	w9, [sp, #864]
	cbz	w9, LBB1_4130
; %bb.4103:
	ldr	w9, [sp, #888]
	ldr	w10, [sp, #884]
	str	w9, [sp, #1056]
	str	w10, [sp, #1052]
	ldr	w9, [sp, #1056]
	str	w9, [sp, #1080]
	ldr	w9, [sp, #1080]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1048]
	ldr	w9, [sp, #1056]
	str	w9, [sp, #1076]
	ldr	w9, [sp, #1076]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_4105
; %bb.4104:
	ldr	w9, [sp, #1076]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_4105:                              ; %float32_is_signaling_nan.exit31
	and	w9, w9, #0x1
	str	w9, [sp, #1044]
	ldr	w9, [sp, #1052]
	str	w9, [sp, #1072]
	ldr	w9, [sp, #1072]
	mov	w10, #-16777216                 ; =0xff000000
	cmp	w10, w9, lsl #1
	cset	w9, lo
	and	w9, w9, #0x1
	str	w9, [sp, #1040]
	ldr	w9, [sp, #1052]
	str	w9, [sp, #1068]
	ldr	w9, [sp, #1068]
	lsr	w9, w9, #22
	and	w9, w9, #0x1ff
	cmp	w9, #510
	mov	w9, #0                          ; =0x0
	b.ne	LBB1_4107
; %bb.4106:
	ldr	w9, [sp, #1068]
	and	w9, w9, #0x3fffff
	cmp	w9, #0
	cset	w9, ne
LBB1_4107:                              ; %float32_is_signaling_nan.exit30
	and	w9, w9, #0x1
	str	w9, [sp, #1036]
	ldr	w9, [sp, #1056]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1056]
	ldr	w9, [sp, #1052]
	orr	w9, w9, #0x400000
	str	w9, [sp, #1052]
	ldr	w9, [sp, #1044]
	ldr	w10, [sp, #1036]
	orr	w9, w9, w10
	cbz	w9, LBB1_4109
; %bb.4108:
	mov	w9, #16                         ; =0x10
	str	w9, [sp, #1064]
	ldr	w9, [sp, #1064]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_4109:
	ldr	w9, [sp, #1044]
	cbz	w9, LBB1_4116
; %bb.4110:
	ldr	w9, [sp, #1036]
	cbz	w9, LBB1_4112
; %bb.4111:
	b	LBB1_4120
LBB1_4112:
	ldr	w9, [sp, #1040]
	cbz	w9, LBB1_4114
; %bb.4113:
	ldr	w9, [sp, #1052]
	b	LBB1_4115
LBB1_4114:
	ldr	w9, [sp, #1056]
LBB1_4115:
	str	w9, [sp, #1060]
	b	LBB1_4129
LBB1_4116:
	ldr	w9, [sp, #1048]
	cbz	w9, LBB1_4128
; %bb.4117:
	ldr	w9, [sp, #1036]
	ldr	w10, [sp, #1040]
	cmp	w10, #0
	cset	w10, ne
	eor	w10, w10, #0x1
	and	w10, w10, #0x1
	orr	w9, w9, w10
	cbz	w9, LBB1_4119
; %bb.4118:
	ldr	w9, [sp, #1056]
	str	w9, [sp, #1060]
	b	LBB1_4129
LBB1_4119:
	b	LBB1_4120
LBB1_4120:
	ldr	w9, [sp, #1056]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1052]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_4122
; %bb.4121:
	ldr	w9, [sp, #1052]
	str	w9, [sp, #1060]
	b	LBB1_4129
LBB1_4122:
	ldr	w9, [sp, #1052]
	lsl	w9, w9, #1
	ldr	w10, [sp, #1056]
	cmp	w9, w10, lsl #1
	b.hs	LBB1_4124
; %bb.4123:
	ldr	w9, [sp, #1056]
	str	w9, [sp, #1060]
	b	LBB1_4129
LBB1_4124:
	ldr	w9, [sp, #1056]
	ldr	w10, [sp, #1052]
	cmp	w9, w10
	b.hs	LBB1_4126
; %bb.4125:
	ldr	w9, [sp, #1056]
	b	LBB1_4127
LBB1_4126:
	ldr	w9, [sp, #1052]
LBB1_4127:
	str	w9, [sp, #1060]
	b	LBB1_4129
LBB1_4128:
	ldr	w9, [sp, #1052]
	str	w9, [sp, #1060]
LBB1_4129:                              ; %propagateFloat32NaN.exit29
	ldr	w9, [sp, #1060]
	str	w9, [sp, #892]
	b	LBB1_4184
LBB1_4130:
	ldr	w9, [sp, #888]
	str	w9, [sp, #892]
	b	LBB1_4184
LBB1_4131:
	ldr	w9, [sp, #872]
	cbnz	w9, LBB1_4133
; %bb.4132:
	ldr	w9, [sp, #852]
	sub	w9, w9, #1
	str	w9, [sp, #852]
	b	LBB1_4134
LBB1_4133:
	ldr	w9, [sp, #860]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #860]
LBB1_4134:
	ldr	w9, [sp, #860]
	ldr	w10, [sp, #852]
	str	w9, [sp, #1032]
	str	w10, [sp, #1028]
	add	x9, sp, #860
	str	x9, [x8, #824]
	ldr	w9, [sp, #1028]
	cbnz	w9, LBB1_4136
; %bb.4135:
	ldr	w9, [sp, #1032]
	str	w9, [sp, #1012]
	b	LBB1_4140
LBB1_4136:
	ldr	w9, [sp, #1028]
	cmp	w9, #32
	b.ge	LBB1_4138
; %bb.4137:
	ldr	w9, [sp, #1032]
	ldr	w10, [sp, #1028]
	lsr	w9, w9, w10
	ldr	w10, [sp, #1032]
	ldr	w11, [sp, #1028]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #1012]
	b	LBB1_4139
LBB1_4138:
	ldr	w9, [sp, #1032]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #1012]
LBB1_4139:
	b	LBB1_4140
LBB1_4140:                              ; %shift32RightJamming.exit28
	ldr	w9, [sp, #1012]
	ldr	x10, [x8, #824]
	str	w9, [x10]
	ldr	w9, [sp, #864]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #864]
LBB1_4141:
	ldr	w9, [sp, #864]
	ldr	w10, [sp, #860]
	sub	w9, w9, w10
	str	w9, [sp, #856]
	ldr	w9, [sp, #876]
	str	w9, [sp, #868]
LBB1_4142:
	ldr	w9, [sp, #868]
	sub	w9, w9, #1
	str	w9, [sp, #868]
	ldr	w9, [sp, #880]
	ldr	w10, [sp, #868]
	ldr	w11, [sp, #856]
	str	w9, [sp, #908]
	str	w10, [sp, #904]
	str	w11, [sp, #900]
	ldr	w9, [sp, #900]
	str	w9, [sp, #1008]
	str	wzr, [sp, #1004]
	ldr	w9, [sp, #1008]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_4144
; %bb.4143:
	ldr	w9, [sp, #1004]
	add	w9, w9, #16
	str	w9, [sp, #1004]
	ldr	w9, [sp, #1008]
	lsl	w9, w9, #16
	str	w9, [sp, #1008]
LBB1_4144:
	ldr	w9, [sp, #1008]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_4146
; %bb.4145:
	ldr	w9, [sp, #1004]
	add	w9, w9, #8
	str	w9, [sp, #1004]
	ldr	w9, [sp, #1008]
	lsl	w9, w9, #8
	str	w9, [sp, #1008]
LBB1_4146:                              ; %countLeadingZeros32.exit27
	ldr	w9, [sp, #1008]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #1004]
	add	w9, w10, w9
	str	w9, [sp, #1004]
	ldr	w9, [sp, #1004]
	sub	w9, w9, #1
	str	w9, [sp, #896]
	ldr	w9, [sp, #908]
	ldr	w10, [sp, #904]
	ldr	w11, [sp, #896]
	sub	w10, w10, w11
	ldr	w11, [sp, #900]
	ldr	w12, [sp, #896]
	lsl	w11, w11, w12
	str	w9, [sp, #940]
	str	w10, [sp, #936]
	str	w11, [sp, #932]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #928]
	ldr	w9, [sp, #928]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #924]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #920]
	ldr	w9, [sp, #924]
	cbnz	w9, LBB1_4158
; %bb.4147:
	ldr	w9, [sp, #928]
	cmp	w9, #1
	b.ne	LBB1_4149
; %bb.4148:
	str	wzr, [sp, #920]
	b	LBB1_4157
LBB1_4149:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #920]
	ldr	w9, [sp, #940]
	cbz	w9, LBB1_4153
; %bb.4150:
	ldr	w9, [sp, #928]
	cmp	w9, #3
	b.ne	LBB1_4152
; %bb.4151:
	str	wzr, [sp, #920]
LBB1_4152:
	b	LBB1_4156
LBB1_4153:
	ldr	w9, [sp, #928]
	cmp	w9, #2
	b.ne	LBB1_4155
; %bb.4154:
	str	wzr, [sp, #920]
LBB1_4155:
	b	LBB1_4156
LBB1_4156:
	b	LBB1_4157
LBB1_4157:
	b	LBB1_4158
LBB1_4158:
	ldr	w9, [sp, #932]
	and	w9, w9, #0x7f
	str	w9, [sp, #916]
	ldr	w9, [sp, #936]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_4178
; %bb.4159:
	ldr	w9, [sp, #936]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_4162
; %bb.4160:
	ldr	w9, [sp, #936]
	cmp	w9, #253
	b.ne	LBB1_4163
; %bb.4161:
	ldr	w9, [sp, #932]
	ldr	w10, [sp, #920]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_4163
LBB1_4162:
	mov	w9, #5                          ; =0x5
	str	w9, [sp, #1000]
	ldr	w9, [sp, #1000]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
	ldr	w9, [sp, #940]
	str	w9, [sp, #996]
	mov	w9, #255                        ; =0xff
	str	w9, [sp, #992]
	str	wzr, [sp, #988]
	ldr	w9, [sp, #996]
	ldr	w10, [sp, #992]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #988]
	add	w9, w9, w10
	ldr	w10, [sp, #920]
	cmp	w10, #0
	cset	w10, eq
	and	w10, w10, #0x1
	sub	w9, w9, w10
	str	w9, [sp, #944]
	b	LBB1_4183
LBB1_4163:
	ldr	w9, [sp, #936]
	tbz	w9, #31, LBB1_4177
; %bb.4164:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_4167
; %bb.4165:
	ldr	w10, [sp, #936]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_4167
; %bb.4166:
	ldr	w9, [sp, #932]
	ldr	w10, [sp, #920]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_4167:
	and	w9, w9, #0x1
	str	w9, [sp, #912]
	ldr	w9, [sp, #932]
	ldr	w10, [sp, #936]
	neg	w10, w10
	str	w9, [sp, #984]
	str	w10, [sp, #980]
	add	x9, sp, #932
	str	x9, [x8, #776]
	ldr	w9, [sp, #980]
	cbnz	w9, LBB1_4169
; %bb.4168:
	ldr	w9, [sp, #984]
	str	w9, [sp, #964]
	b	LBB1_4173
LBB1_4169:
	ldr	w9, [sp, #980]
	cmp	w9, #32
	b.ge	LBB1_4171
; %bb.4170:
	ldr	w9, [sp, #984]
	ldr	w10, [sp, #980]
	lsr	w9, w9, w10
	ldr	w10, [sp, #984]
	ldr	w11, [sp, #980]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #964]
	b	LBB1_4172
LBB1_4171:
	ldr	w9, [sp, #984]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #964]
LBB1_4172:
	b	LBB1_4173
LBB1_4173:                              ; %shift32RightJamming.exit26
	ldr	w9, [sp, #964]
	ldr	x10, [x8, #776]
	str	w9, [x10]
	str	wzr, [sp, #936]
	ldr	w9, [sp, #932]
	and	w9, w9, #0x7f
	str	w9, [sp, #916]
	ldr	w9, [sp, #912]
	cbz	w9, LBB1_4176
; %bb.4174:
	ldr	w9, [sp, #916]
	cbz	w9, LBB1_4176
; %bb.4175:
	mov	w9, #2                          ; =0x2
	str	w9, [sp, #960]
	ldr	w9, [sp, #960]
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w10, [x10]
	orr	w9, w10, w9
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_4176:
	b	LBB1_4177
LBB1_4177:
	b	LBB1_4178
LBB1_4178:
	ldr	w9, [sp, #916]
	cbz	w9, LBB1_4180
; %bb.4179:
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w9, w9, #0x1
	adrp	x10, l_movlite_inline_float_exception_flags@PAGE
	add	x10, x10, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w9, [x10]
LBB1_4180:
	ldr	w9, [sp, #932]
	ldr	w10, [sp, #920]
	add	w9, w9, w10
	lsr	w9, w9, #7
	str	w9, [sp, #932]
	ldr	w9, [sp, #916]
	eor	w9, w9, #0x40
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	ldr	w10, [sp, #924]
	and	w9, w9, w10
	mov	w10, #-1                        ; =0xffffffff
	eor	w9, w9, w10
	ldr	w10, [sp, #932]
	and	w9, w10, w9
	str	w9, [sp, #932]
	ldr	w9, [sp, #932]
	cbnz	w9, LBB1_4182
; %bb.4181:
	str	wzr, [sp, #936]
LBB1_4182:
	ldr	w9, [sp, #940]
	ldr	w10, [sp, #936]
	ldr	w11, [sp, #932]
	str	w9, [sp, #956]
	str	w10, [sp, #952]
	str	w11, [sp, #948]
	ldr	w9, [sp, #956]
	ldr	w10, [sp, #952]
	lsl	w10, w10, #23
	add	w9, w10, w9, lsl #31
	ldr	w10, [sp, #948]
	add	w9, w9, w10
	str	w9, [sp, #944]
LBB1_4183:                              ; %roundAndPackFloat32.exit25
	ldr	w9, [sp, #944]
	str	w9, [sp, #892]
LBB1_4184:                              ; %subFloat32Sigs.exit24
	ldr	w9, [sp, #892]
	str	w9, [sp, #848]
LBB1_4185:                              ; %float32_add.exit23
	ldr	w9, [sp, #848]
	fmov	s0, w9
	str	s0, [sp, #12]
	ldr	s0, [sp, #40]
	ldr	s1, [sp, #12]
	fmov	w9, s1
	fmov	w10, s0
	str	w9, [sp, #68]
	str	w10, [sp, #64]
	ldr	w9, [sp, #68]
	str	w9, [sp, #828]
	ldr	w9, [sp, #828]
	lsr	w9, w9, #31
	str	w9, [sp, #60]
	ldr	w9, [sp, #64]
	str	w9, [sp, #824]
	ldr	w9, [sp, #824]
	lsr	w9, w9, #31
	str	w9, [sp, #56]
	ldr	w9, [sp, #60]
	ldr	w10, [sp, #56]
	cmp	w9, w10
	b.ne	LBB1_4343
; %bb.4186:
	ldr	w9, [sp, #68]
	ldr	w10, [sp, #64]
	ldr	w11, [sp, #60]
	str	w9, [sp, #504]
	str	w10, [sp, #500]
	str	w11, [sp, #496]
	ldr	w9, [sp, #504]
	str	w9, [sp, #820]
	ldr	w9, [sp, #820]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #480]
	ldr	w9, [sp, #504]
	str	w9, [sp, #816]
	ldr	w9, [sp, #816]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #492]
	ldr	w9, [sp, #500]
	str	w9, [sp, #812]
	ldr	w9, [sp, #812]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #476]
	ldr	w9, [sp, #500]
	str	w9, [sp, #808]
	ldr	w9, [sp, #808]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #488]
	ldr	w9, [sp, #492]
	ldr	w10, [sp, #488]
	sub	w9, w9, w10
	str	w9, [sp, #468]
	ldr	w9, [sp, #480]
	lsl	w9, w9, #6
	str	w9, [sp, #480]
	ldr	w9, [sp, #476]
	lsl	w9, w9, #6
	str	w9, [sp, #476]
	ldr	w9, [sp, #468]
	cmp	wzr, w9
	b.ge	LBB1_4227
; %bb.4187:
	ldr	w9, [sp, #492]
	cmp	w9, #255
	b.ne	LBB1_4217
; %bb.4188:
	ldr	w8, [sp, #480]
	cbz	w8, LBB1_4216
; %bb.4189:
	ldr	w8, [sp, #504]
	ldr	w9, [sp, #500]
	str	w8, [sp, #780]
	str	w9, [sp, #776]
	ldr	w8, [sp, #780]
	str	w8, [sp, #804]
	ldr	w8, [sp, #804]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #772]
	ldr	w8, [sp, #780]
	str	w8, [sp, #800]
	ldr	w8, [sp, #800]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4191
; %bb.4190:
	ldr	w8, [sp, #800]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4191:                              ; %float32_is_signaling_nan.exit22
	and	w8, w8, #0x1
	str	w8, [sp, #768]
	ldr	w8, [sp, #776]
	str	w8, [sp, #796]
	ldr	w8, [sp, #796]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #764]
	ldr	w8, [sp, #776]
	str	w8, [sp, #792]
	ldr	w8, [sp, #792]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4193
; %bb.4192:
	ldr	w8, [sp, #792]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4193:                              ; %float32_is_signaling_nan.exit21
	and	w8, w8, #0x1
	str	w8, [sp, #760]
	ldr	w8, [sp, #780]
	orr	w8, w8, #0x400000
	str	w8, [sp, #780]
	ldr	w8, [sp, #776]
	orr	w8, w8, #0x400000
	str	w8, [sp, #776]
	ldr	w8, [sp, #768]
	ldr	w9, [sp, #760]
	orr	w8, w8, w9
	cbz	w8, LBB1_4195
; %bb.4194:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #788]
	ldr	w8, [sp, #788]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_4195:
	ldr	w8, [sp, #768]
	cbz	w8, LBB1_4202
; %bb.4196:
	ldr	w8, [sp, #760]
	cbz	w8, LBB1_4198
; %bb.4197:
	b	LBB1_4206
LBB1_4198:
	ldr	w8, [sp, #764]
	cbz	w8, LBB1_4200
; %bb.4199:
	ldr	w8, [sp, #776]
	b	LBB1_4201
LBB1_4200:
	ldr	w8, [sp, #780]
LBB1_4201:
	str	w8, [sp, #784]
	b	LBB1_4215
LBB1_4202:
	ldr	w8, [sp, #772]
	cbz	w8, LBB1_4214
; %bb.4203:
	ldr	w8, [sp, #760]
	ldr	w9, [sp, #764]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_4205
; %bb.4204:
	ldr	w8, [sp, #780]
	str	w8, [sp, #784]
	b	LBB1_4215
LBB1_4205:
	b	LBB1_4206
LBB1_4206:
	ldr	w8, [sp, #780]
	lsl	w8, w8, #1
	ldr	w9, [sp, #776]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4208
; %bb.4207:
	ldr	w8, [sp, #776]
	str	w8, [sp, #784]
	b	LBB1_4215
LBB1_4208:
	ldr	w8, [sp, #776]
	lsl	w8, w8, #1
	ldr	w9, [sp, #780]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4210
; %bb.4209:
	ldr	w8, [sp, #780]
	str	w8, [sp, #784]
	b	LBB1_4215
LBB1_4210:
	ldr	w8, [sp, #780]
	ldr	w9, [sp, #776]
	cmp	w8, w9
	b.hs	LBB1_4212
; %bb.4211:
	ldr	w8, [sp, #780]
	b	LBB1_4213
LBB1_4212:
	ldr	w8, [sp, #776]
LBB1_4213:
	str	w8, [sp, #784]
	b	LBB1_4215
LBB1_4214:
	ldr	w8, [sp, #776]
	str	w8, [sp, #784]
LBB1_4215:                              ; %propagateFloat32NaN.exit20
	ldr	w8, [sp, #784]
	str	w8, [sp, #508]
	b	LBB1_4342
LBB1_4216:
	ldr	w8, [sp, #504]
	str	w8, [sp, #508]
	b	LBB1_4342
LBB1_4217:
	ldr	w9, [sp, #488]
	cbnz	w9, LBB1_4219
; %bb.4218:
	ldr	w9, [sp, #468]
	sub	w9, w9, #1
	str	w9, [sp, #468]
	b	LBB1_4220
LBB1_4219:
	ldr	w9, [sp, #476]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #476]
LBB1_4220:
	ldr	w9, [sp, #476]
	ldr	w10, [sp, #468]
	str	w9, [sp, #756]
	str	w10, [sp, #752]
	add	x9, sp, #476
	str	x9, [x8, #552]
	ldr	w9, [sp, #752]
	cbnz	w9, LBB1_4222
; %bb.4221:
	ldr	w9, [sp, #756]
	str	w9, [sp, #740]
	b	LBB1_4226
LBB1_4222:
	ldr	w9, [sp, #752]
	cmp	w9, #32
	b.ge	LBB1_4224
; %bb.4223:
	ldr	w9, [sp, #756]
	ldr	w10, [sp, #752]
	lsr	w9, w9, w10
	ldr	w10, [sp, #756]
	ldr	w11, [sp, #752]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #740]
	b	LBB1_4225
LBB1_4224:
	ldr	w9, [sp, #756]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #740]
LBB1_4225:
	b	LBB1_4226
LBB1_4226:                              ; %shift32RightJamming.exit19
	ldr	w9, [sp, #740]
	ldr	x10, [x8, #552]
	str	w9, [x10]
	ldr	w9, [sp, #492]
	str	w9, [sp, #484]
	b	LBB1_4301
LBB1_4227:
	ldr	w9, [sp, #468]
	tbz	w9, #31, LBB1_4268
; %bb.4228:
	ldr	w9, [sp, #488]
	cmp	w9, #255
	b.ne	LBB1_4258
; %bb.4229:
	ldr	w8, [sp, #476]
	cbz	w8, LBB1_4257
; %bb.4230:
	ldr	w8, [sp, #504]
	ldr	w9, [sp, #500]
	str	w8, [sp, #712]
	str	w9, [sp, #708]
	ldr	w8, [sp, #712]
	str	w8, [sp, #736]
	ldr	w8, [sp, #736]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #704]
	ldr	w8, [sp, #712]
	str	w8, [sp, #732]
	ldr	w8, [sp, #732]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4232
; %bb.4231:
	ldr	w8, [sp, #732]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4232:                              ; %float32_is_signaling_nan.exit18
	and	w8, w8, #0x1
	str	w8, [sp, #700]
	ldr	w8, [sp, #708]
	str	w8, [sp, #728]
	ldr	w8, [sp, #728]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #696]
	ldr	w8, [sp, #708]
	str	w8, [sp, #724]
	ldr	w8, [sp, #724]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4234
; %bb.4233:
	ldr	w8, [sp, #724]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4234:                              ; %float32_is_signaling_nan.exit17
	and	w8, w8, #0x1
	str	w8, [sp, #692]
	ldr	w8, [sp, #712]
	orr	w8, w8, #0x400000
	str	w8, [sp, #712]
	ldr	w8, [sp, #708]
	orr	w8, w8, #0x400000
	str	w8, [sp, #708]
	ldr	w8, [sp, #700]
	ldr	w9, [sp, #692]
	orr	w8, w8, w9
	cbz	w8, LBB1_4236
; %bb.4235:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #720]
	ldr	w8, [sp, #720]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_4236:
	ldr	w8, [sp, #700]
	cbz	w8, LBB1_4243
; %bb.4237:
	ldr	w8, [sp, #692]
	cbz	w8, LBB1_4239
; %bb.4238:
	b	LBB1_4247
LBB1_4239:
	ldr	w8, [sp, #696]
	cbz	w8, LBB1_4241
; %bb.4240:
	ldr	w8, [sp, #708]
	b	LBB1_4242
LBB1_4241:
	ldr	w8, [sp, #712]
LBB1_4242:
	str	w8, [sp, #716]
	b	LBB1_4256
LBB1_4243:
	ldr	w8, [sp, #704]
	cbz	w8, LBB1_4255
; %bb.4244:
	ldr	w8, [sp, #692]
	ldr	w9, [sp, #696]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_4246
; %bb.4245:
	ldr	w8, [sp, #712]
	str	w8, [sp, #716]
	b	LBB1_4256
LBB1_4246:
	b	LBB1_4247
LBB1_4247:
	ldr	w8, [sp, #712]
	lsl	w8, w8, #1
	ldr	w9, [sp, #708]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4249
; %bb.4248:
	ldr	w8, [sp, #708]
	str	w8, [sp, #716]
	b	LBB1_4256
LBB1_4249:
	ldr	w8, [sp, #708]
	lsl	w8, w8, #1
	ldr	w9, [sp, #712]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4251
; %bb.4250:
	ldr	w8, [sp, #712]
	str	w8, [sp, #716]
	b	LBB1_4256
LBB1_4251:
	ldr	w8, [sp, #712]
	ldr	w9, [sp, #708]
	cmp	w8, w9
	b.hs	LBB1_4253
; %bb.4252:
	ldr	w8, [sp, #712]
	b	LBB1_4254
LBB1_4253:
	ldr	w8, [sp, #708]
LBB1_4254:
	str	w8, [sp, #716]
	b	LBB1_4256
LBB1_4255:
	ldr	w8, [sp, #708]
	str	w8, [sp, #716]
LBB1_4256:                              ; %propagateFloat32NaN.exit16
	ldr	w8, [sp, #716]
	str	w8, [sp, #508]
	b	LBB1_4342
LBB1_4257:
	ldr	w8, [sp, #496]
	str	w8, [sp, #688]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #684]
	str	wzr, [sp, #680]
	ldr	w8, [sp, #688]
	ldr	w9, [sp, #684]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #680]
	add	w8, w8, w9
	str	w8, [sp, #508]
	b	LBB1_4342
LBB1_4258:
	ldr	w9, [sp, #492]
	cbnz	w9, LBB1_4260
; %bb.4259:
	ldr	w9, [sp, #468]
	add	w9, w9, #1
	str	w9, [sp, #468]
	b	LBB1_4261
LBB1_4260:
	ldr	w9, [sp, #480]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #480]
LBB1_4261:
	ldr	w9, [sp, #480]
	ldr	w10, [sp, #468]
	neg	w10, w10
	str	w9, [sp, #676]
	str	w10, [sp, #672]
	add	x9, sp, #480
	str	x9, [x8, #472]
	ldr	w9, [sp, #672]
	cbnz	w9, LBB1_4263
; %bb.4262:
	ldr	w9, [sp, #676]
	str	w9, [sp, #660]
	b	LBB1_4267
LBB1_4263:
	ldr	w9, [sp, #672]
	cmp	w9, #32
	b.ge	LBB1_4265
; %bb.4264:
	ldr	w9, [sp, #676]
	ldr	w10, [sp, #672]
	lsr	w9, w9, w10
	ldr	w10, [sp, #676]
	ldr	w11, [sp, #672]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #660]
	b	LBB1_4266
LBB1_4265:
	ldr	w9, [sp, #676]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #660]
LBB1_4266:
	b	LBB1_4267
LBB1_4267:                              ; %shift32RightJamming.exit15
	ldr	w9, [sp, #660]
	ldr	x10, [x8, #472]
	str	w9, [x10]
	ldr	w9, [sp, #488]
	str	w9, [sp, #484]
	b	LBB1_4301
LBB1_4268:
	ldr	w9, [sp, #492]
	cmp	w9, #255
	b.ne	LBB1_4298
; %bb.4269:
	ldr	w8, [sp, #480]
	ldr	w9, [sp, #476]
	orr	w8, w8, w9
	cbz	w8, LBB1_4297
; %bb.4270:
	ldr	w8, [sp, #504]
	ldr	w9, [sp, #500]
	str	w8, [sp, #632]
	str	w9, [sp, #628]
	ldr	w8, [sp, #632]
	str	w8, [sp, #656]
	ldr	w8, [sp, #656]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #624]
	ldr	w8, [sp, #632]
	str	w8, [sp, #652]
	ldr	w8, [sp, #652]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4272
; %bb.4271:
	ldr	w8, [sp, #652]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4272:                              ; %float32_is_signaling_nan.exit14
	and	w8, w8, #0x1
	str	w8, [sp, #620]
	ldr	w8, [sp, #628]
	str	w8, [sp, #648]
	ldr	w8, [sp, #648]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #616]
	ldr	w8, [sp, #628]
	str	w8, [sp, #644]
	ldr	w8, [sp, #644]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4274
; %bb.4273:
	ldr	w8, [sp, #644]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4274:                              ; %float32_is_signaling_nan.exit13
	and	w8, w8, #0x1
	str	w8, [sp, #612]
	ldr	w8, [sp, #632]
	orr	w8, w8, #0x400000
	str	w8, [sp, #632]
	ldr	w8, [sp, #628]
	orr	w8, w8, #0x400000
	str	w8, [sp, #628]
	ldr	w8, [sp, #620]
	ldr	w9, [sp, #612]
	orr	w8, w8, w9
	cbz	w8, LBB1_4276
; %bb.4275:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #640]
	ldr	w8, [sp, #640]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_4276:
	ldr	w8, [sp, #620]
	cbz	w8, LBB1_4283
; %bb.4277:
	ldr	w8, [sp, #612]
	cbz	w8, LBB1_4279
; %bb.4278:
	b	LBB1_4287
LBB1_4279:
	ldr	w8, [sp, #616]
	cbz	w8, LBB1_4281
; %bb.4280:
	ldr	w8, [sp, #628]
	b	LBB1_4282
LBB1_4281:
	ldr	w8, [sp, #632]
LBB1_4282:
	str	w8, [sp, #636]
	b	LBB1_4296
LBB1_4283:
	ldr	w8, [sp, #624]
	cbz	w8, LBB1_4295
; %bb.4284:
	ldr	w8, [sp, #612]
	ldr	w9, [sp, #616]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_4286
; %bb.4285:
	ldr	w8, [sp, #632]
	str	w8, [sp, #636]
	b	LBB1_4296
LBB1_4286:
	b	LBB1_4287
LBB1_4287:
	ldr	w8, [sp, #632]
	lsl	w8, w8, #1
	ldr	w9, [sp, #628]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4289
; %bb.4288:
	ldr	w8, [sp, #628]
	str	w8, [sp, #636]
	b	LBB1_4296
LBB1_4289:
	ldr	w8, [sp, #628]
	lsl	w8, w8, #1
	ldr	w9, [sp, #632]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4291
; %bb.4290:
	ldr	w8, [sp, #632]
	str	w8, [sp, #636]
	b	LBB1_4296
LBB1_4291:
	ldr	w8, [sp, #632]
	ldr	w9, [sp, #628]
	cmp	w8, w9
	b.hs	LBB1_4293
; %bb.4292:
	ldr	w8, [sp, #632]
	b	LBB1_4294
LBB1_4293:
	ldr	w8, [sp, #628]
LBB1_4294:
	str	w8, [sp, #636]
	b	LBB1_4296
LBB1_4295:
	ldr	w8, [sp, #628]
	str	w8, [sp, #636]
LBB1_4296:                              ; %propagateFloat32NaN.exit12
	ldr	w8, [sp, #636]
	str	w8, [sp, #508]
	b	LBB1_4342
LBB1_4297:
	ldr	w8, [sp, #504]
	str	w8, [sp, #508]
	b	LBB1_4342
LBB1_4298:
	ldr	w9, [sp, #492]
	cbnz	w9, LBB1_4300
; %bb.4299:
	ldr	w8, [sp, #496]
	ldr	w9, [sp, #480]
	ldr	w10, [sp, #476]
	add	w9, w9, w10
	lsr	w9, w9, #6
	str	w8, [sp, #608]
	str	wzr, [sp, #604]
	str	w9, [sp, #600]
	ldr	w8, [sp, #608]
	ldr	w9, [sp, #604]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #600]
	add	w8, w8, w9
	str	w8, [sp, #508]
	b	LBB1_4342
LBB1_4300:
	ldr	w9, [sp, #480]
	mov	w10, #1073741824                ; =0x40000000
	add	w9, w9, w10
	ldr	w10, [sp, #476]
	add	w9, w9, w10
	str	w9, [sp, #472]
	ldr	w9, [sp, #492]
	str	w9, [sp, #484]
	b	LBB1_4304
LBB1_4301:
	ldr	w9, [sp, #480]
	orr	w9, w9, #0x20000000
	str	w9, [sp, #480]
	ldr	w9, [sp, #480]
	ldr	w10, [sp, #476]
	add	w9, w9, w10
	lsl	w9, w9, #1
	str	w9, [sp, #472]
	ldr	w9, [sp, #484]
	sub	w9, w9, #1
	str	w9, [sp, #484]
	ldr	w9, [sp, #472]
	tbz	w9, #31, LBB1_4303
; %bb.4302:
	ldr	w9, [sp, #480]
	ldr	w10, [sp, #476]
	add	w9, w9, w10
	str	w9, [sp, #472]
	ldr	w9, [sp, #484]
	add	w9, w9, #1
	str	w9, [sp, #484]
LBB1_4303:
	b	LBB1_4304
LBB1_4304:
	ldr	w9, [sp, #496]
	ldr	w10, [sp, #484]
	ldr	w11, [sp, #472]
	str	w9, [sp, #540]
	str	w10, [sp, #536]
	str	w11, [sp, #532]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #528]
	ldr	w9, [sp, #528]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #524]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #520]
	ldr	w9, [sp, #524]
	cbnz	w9, LBB1_4316
; %bb.4305:
	ldr	w9, [sp, #528]
	cmp	w9, #1
	b.ne	LBB1_4307
; %bb.4306:
	str	wzr, [sp, #520]
	b	LBB1_4315
LBB1_4307:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #520]
	ldr	w9, [sp, #540]
	cbz	w9, LBB1_4311
; %bb.4308:
	ldr	w9, [sp, #528]
	cmp	w9, #3
	b.ne	LBB1_4310
; %bb.4309:
	str	wzr, [sp, #520]
LBB1_4310:
	b	LBB1_4314
LBB1_4311:
	ldr	w9, [sp, #528]
	cmp	w9, #2
	b.ne	LBB1_4313
; %bb.4312:
	str	wzr, [sp, #520]
LBB1_4313:
	b	LBB1_4314
LBB1_4314:
	b	LBB1_4315
LBB1_4315:
	b	LBB1_4316
LBB1_4316:
	ldr	w9, [sp, #532]
	and	w9, w9, #0x7f
	str	w9, [sp, #516]
	ldr	w9, [sp, #536]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_4336
; %bb.4317:
	ldr	w9, [sp, #536]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_4320
; %bb.4318:
	ldr	w9, [sp, #536]
	cmp	w9, #253
	b.ne	LBB1_4321
; %bb.4319:
	ldr	w9, [sp, #532]
	ldr	w10, [sp, #520]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_4321
LBB1_4320:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #596]
	ldr	w8, [sp, #596]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #540]
	str	w8, [sp, #592]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #588]
	str	wzr, [sp, #584]
	ldr	w8, [sp, #592]
	ldr	w9, [sp, #588]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #584]
	add	w8, w8, w9
	ldr	w9, [sp, #520]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #544]
	b	LBB1_4341
LBB1_4321:
	ldr	w9, [sp, #536]
	tbz	w9, #31, LBB1_4335
; %bb.4322:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_4325
; %bb.4323:
	ldr	w10, [sp, #536]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_4325
; %bb.4324:
	ldr	w9, [sp, #532]
	ldr	w10, [sp, #520]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_4325:
	and	w9, w9, #0x1
	str	w9, [sp, #512]
	ldr	w9, [sp, #532]
	ldr	w10, [sp, #536]
	neg	w10, w10
	str	w9, [sp, #580]
	str	w10, [sp, #576]
	add	x9, sp, #532
	str	x9, [x8, #376]
	ldr	w9, [sp, #576]
	cbnz	w9, LBB1_4327
; %bb.4326:
	ldr	w9, [sp, #580]
	str	w9, [sp, #564]
	b	LBB1_4331
LBB1_4327:
	ldr	w9, [sp, #576]
	cmp	w9, #32
	b.ge	LBB1_4329
; %bb.4328:
	ldr	w9, [sp, #580]
	ldr	w10, [sp, #576]
	lsr	w9, w9, w10
	ldr	w10, [sp, #580]
	ldr	w11, [sp, #576]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #564]
	b	LBB1_4330
LBB1_4329:
	ldr	w9, [sp, #580]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #564]
LBB1_4330:
	b	LBB1_4331
LBB1_4331:                              ; %shift32RightJamming.exit11
	ldr	w9, [sp, #564]
	ldr	x8, [x8, #376]
	str	w9, [x8]
	str	wzr, [sp, #536]
	ldr	w8, [sp, #532]
	and	w8, w8, #0x7f
	str	w8, [sp, #516]
	ldr	w8, [sp, #512]
	cbz	w8, LBB1_4334
; %bb.4332:
	ldr	w8, [sp, #516]
	cbz	w8, LBB1_4334
; %bb.4333:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #560]
	ldr	w8, [sp, #560]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_4334:
	b	LBB1_4335
LBB1_4335:
	b	LBB1_4336
LBB1_4336:
	ldr	w8, [sp, #516]
	cbz	w8, LBB1_4338
; %bb.4337:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_4338:
	ldr	w8, [sp, #532]
	ldr	w9, [sp, #520]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #532]
	ldr	w8, [sp, #516]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #524]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #532]
	and	w8, w9, w8
	str	w8, [sp, #532]
	ldr	w8, [sp, #532]
	cbnz	w8, LBB1_4340
; %bb.4339:
	str	wzr, [sp, #536]
LBB1_4340:
	ldr	w8, [sp, #540]
	ldr	w9, [sp, #536]
	ldr	w10, [sp, #532]
	str	w8, [sp, #556]
	str	w9, [sp, #552]
	str	w10, [sp, #548]
	ldr	w8, [sp, #556]
	ldr	w9, [sp, #552]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #548]
	add	w8, w8, w9
	str	w8, [sp, #544]
LBB1_4341:                              ; %roundAndPackFloat32.exit10
	ldr	w8, [sp, #544]
	str	w8, [sp, #508]
LBB1_4342:                              ; %addFloat32Sigs.exit
	ldr	w8, [sp, #508]
	str	w8, [sp, #72]
	b	LBB1_4507
LBB1_4343:
	ldr	w9, [sp, #68]
	ldr	w10, [sp, #64]
	ldr	w11, [sp, #60]
	str	w9, [sp, #112]
	str	w10, [sp, #108]
	str	w11, [sp, #104]
	ldr	w9, [sp, #112]
	str	w9, [sp, #464]
	ldr	w9, [sp, #464]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #88]
	ldr	w9, [sp, #112]
	str	w9, [sp, #460]
	ldr	w9, [sp, #460]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #100]
	ldr	w9, [sp, #108]
	str	w9, [sp, #456]
	ldr	w9, [sp, #456]
	and	w9, w9, #0x7fffff
	str	w9, [sp, #84]
	ldr	w9, [sp, #108]
	str	w9, [sp, #452]
	ldr	w9, [sp, #452]
	lsr	w9, w9, #23
	and	w9, w9, #0xff
	str	w9, [sp, #96]
	ldr	w9, [sp, #100]
	ldr	w10, [sp, #96]
	sub	w9, w9, w10
	str	w9, [sp, #76]
	ldr	w9, [sp, #88]
	lsl	w9, w9, #7
	str	w9, [sp, #88]
	ldr	w9, [sp, #84]
	lsl	w9, w9, #7
	str	w9, [sp, #84]
	ldr	w9, [sp, #76]
	cmp	wzr, w9
	b.ge	LBB1_4345
; %bb.4344:
	ldr	w9, [sp, #100]
	cmp	w9, #255
	b.eq	LBB1_4424
	b	LBB1_4453
LBB1_4345:
	ldr	w9, [sp, #76]
	tbz	w9, #31, LBB1_4347
; %bb.4346:
	ldr	w9, [sp, #96]
	cmp	w9, #255
	b.eq	LBB1_4384
	b	LBB1_4413
LBB1_4347:
	ldr	w9, [sp, #100]
	cmp	w9, #255
	b.ne	LBB1_4377
; %bb.4348:
	ldr	w8, [sp, #88]
	ldr	w9, [sp, #84]
	orr	w8, w8, w9
	cbz	w8, LBB1_4376
; %bb.4349:
	ldr	w8, [sp, #112]
	ldr	w9, [sp, #108]
	str	w8, [sp, #424]
	str	w9, [sp, #420]
	ldr	w8, [sp, #424]
	str	w8, [sp, #448]
	ldr	w8, [sp, #448]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #416]
	ldr	w8, [sp, #424]
	str	w8, [sp, #444]
	ldr	w8, [sp, #444]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4351
; %bb.4350:
	ldr	w8, [sp, #444]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4351:                              ; %float32_is_signaling_nan.exit9
	and	w8, w8, #0x1
	str	w8, [sp, #412]
	ldr	w8, [sp, #420]
	str	w8, [sp, #440]
	ldr	w8, [sp, #440]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #408]
	ldr	w8, [sp, #420]
	str	w8, [sp, #436]
	ldr	w8, [sp, #436]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4353
; %bb.4352:
	ldr	w8, [sp, #436]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4353:                              ; %float32_is_signaling_nan.exit8
	and	w8, w8, #0x1
	str	w8, [sp, #404]
	ldr	w8, [sp, #424]
	orr	w8, w8, #0x400000
	str	w8, [sp, #424]
	ldr	w8, [sp, #420]
	orr	w8, w8, #0x400000
	str	w8, [sp, #420]
	ldr	w8, [sp, #412]
	ldr	w9, [sp, #404]
	orr	w8, w8, w9
	cbz	w8, LBB1_4355
; %bb.4354:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #432]
	ldr	w8, [sp, #432]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_4355:
	ldr	w8, [sp, #412]
	cbz	w8, LBB1_4362
; %bb.4356:
	ldr	w8, [sp, #404]
	cbz	w8, LBB1_4358
; %bb.4357:
	b	LBB1_4366
LBB1_4358:
	ldr	w8, [sp, #408]
	cbz	w8, LBB1_4360
; %bb.4359:
	ldr	w8, [sp, #420]
	b	LBB1_4361
LBB1_4360:
	ldr	w8, [sp, #424]
LBB1_4361:
	str	w8, [sp, #428]
	b	LBB1_4375
LBB1_4362:
	ldr	w8, [sp, #416]
	cbz	w8, LBB1_4374
; %bb.4363:
	ldr	w8, [sp, #404]
	ldr	w9, [sp, #408]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_4365
; %bb.4364:
	ldr	w8, [sp, #424]
	str	w8, [sp, #428]
	b	LBB1_4375
LBB1_4365:
	b	LBB1_4366
LBB1_4366:
	ldr	w8, [sp, #424]
	lsl	w8, w8, #1
	ldr	w9, [sp, #420]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4368
; %bb.4367:
	ldr	w8, [sp, #420]
	str	w8, [sp, #428]
	b	LBB1_4375
LBB1_4368:
	ldr	w8, [sp, #420]
	lsl	w8, w8, #1
	ldr	w9, [sp, #424]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4370
; %bb.4369:
	ldr	w8, [sp, #424]
	str	w8, [sp, #428]
	b	LBB1_4375
LBB1_4370:
	ldr	w8, [sp, #424]
	ldr	w9, [sp, #420]
	cmp	w8, w9
	b.hs	LBB1_4372
; %bb.4371:
	ldr	w8, [sp, #424]
	b	LBB1_4373
LBB1_4372:
	ldr	w8, [sp, #420]
LBB1_4373:
	str	w8, [sp, #428]
	b	LBB1_4375
LBB1_4374:
	ldr	w8, [sp, #420]
	str	w8, [sp, #428]
LBB1_4375:                              ; %propagateFloat32NaN.exit7
	ldr	w8, [sp, #428]
	str	w8, [sp, #116]
	b	LBB1_4506
LBB1_4376:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #400]
	ldr	w8, [sp, #400]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	mov	w8, #-4194304                   ; =0xffc00000
	str	w8, [sp, #116]
	b	LBB1_4506
LBB1_4377:
	ldr	w9, [sp, #100]
	cbnz	w9, LBB1_4379
; %bb.4378:
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #100]
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #96]
LBB1_4379:
	ldr	w9, [sp, #84]
	ldr	w10, [sp, #88]
	cmp	w9, w10
	b.hs	LBB1_4381
; %bb.4380:
	b	LBB1_4463
LBB1_4381:
	ldr	w9, [sp, #88]
	ldr	w10, [sp, #84]
	cmp	w9, w10
	b.hs	LBB1_4383
; %bb.4382:
	b	LBB1_4423
LBB1_4383:
	adrp	x8, l_movlite_inline_float_rounding_mode@PAGE
	add	x8, x8, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w8, [x8]
	cmp	w8, #2
	cset	w8, eq
	and	w8, w8, #0x1
	str	w8, [sp, #396]
	str	wzr, [sp, #392]
	str	wzr, [sp, #388]
	ldr	w8, [sp, #396]
	ldr	w9, [sp, #392]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #388]
	add	w8, w8, w9
	str	w8, [sp, #116]
	b	LBB1_4506
LBB1_4384:
	ldr	w8, [sp, #84]
	cbz	w8, LBB1_4412
; %bb.4385:
	ldr	w8, [sp, #112]
	ldr	w9, [sp, #108]
	str	w8, [sp, #360]
	str	w9, [sp, #356]
	ldr	w8, [sp, #360]
	str	w8, [sp, #384]
	ldr	w8, [sp, #384]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #352]
	ldr	w8, [sp, #360]
	str	w8, [sp, #380]
	ldr	w8, [sp, #380]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4387
; %bb.4386:
	ldr	w8, [sp, #380]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4387:                              ; %float32_is_signaling_nan.exit6
	and	w8, w8, #0x1
	str	w8, [sp, #348]
	ldr	w8, [sp, #356]
	str	w8, [sp, #376]
	ldr	w8, [sp, #376]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #344]
	ldr	w8, [sp, #356]
	str	w8, [sp, #372]
	ldr	w8, [sp, #372]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4389
; %bb.4388:
	ldr	w8, [sp, #372]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4389:                              ; %float32_is_signaling_nan.exit5
	and	w8, w8, #0x1
	str	w8, [sp, #340]
	ldr	w8, [sp, #360]
	orr	w8, w8, #0x400000
	str	w8, [sp, #360]
	ldr	w8, [sp, #356]
	orr	w8, w8, #0x400000
	str	w8, [sp, #356]
	ldr	w8, [sp, #348]
	ldr	w9, [sp, #340]
	orr	w8, w8, w9
	cbz	w8, LBB1_4391
; %bb.4390:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #368]
	ldr	w8, [sp, #368]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_4391:
	ldr	w8, [sp, #348]
	cbz	w8, LBB1_4398
; %bb.4392:
	ldr	w8, [sp, #340]
	cbz	w8, LBB1_4394
; %bb.4393:
	b	LBB1_4402
LBB1_4394:
	ldr	w8, [sp, #344]
	cbz	w8, LBB1_4396
; %bb.4395:
	ldr	w8, [sp, #356]
	b	LBB1_4397
LBB1_4396:
	ldr	w8, [sp, #360]
LBB1_4397:
	str	w8, [sp, #364]
	b	LBB1_4411
LBB1_4398:
	ldr	w8, [sp, #352]
	cbz	w8, LBB1_4410
; %bb.4399:
	ldr	w8, [sp, #340]
	ldr	w9, [sp, #344]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_4401
; %bb.4400:
	ldr	w8, [sp, #360]
	str	w8, [sp, #364]
	b	LBB1_4411
LBB1_4401:
	b	LBB1_4402
LBB1_4402:
	ldr	w8, [sp, #360]
	lsl	w8, w8, #1
	ldr	w9, [sp, #356]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4404
; %bb.4403:
	ldr	w8, [sp, #356]
	str	w8, [sp, #364]
	b	LBB1_4411
LBB1_4404:
	ldr	w8, [sp, #356]
	lsl	w8, w8, #1
	ldr	w9, [sp, #360]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4406
; %bb.4405:
	ldr	w8, [sp, #360]
	str	w8, [sp, #364]
	b	LBB1_4411
LBB1_4406:
	ldr	w8, [sp, #360]
	ldr	w9, [sp, #356]
	cmp	w8, w9
	b.hs	LBB1_4408
; %bb.4407:
	ldr	w8, [sp, #360]
	b	LBB1_4409
LBB1_4408:
	ldr	w8, [sp, #356]
LBB1_4409:
	str	w8, [sp, #364]
	b	LBB1_4411
LBB1_4410:
	ldr	w8, [sp, #356]
	str	w8, [sp, #364]
LBB1_4411:                              ; %propagateFloat32NaN.exit4
	ldr	w8, [sp, #364]
	str	w8, [sp, #116]
	b	LBB1_4506
LBB1_4412:
	ldr	w8, [sp, #104]
	eor	w8, w8, #0x1
	str	w8, [sp, #336]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #332]
	str	wzr, [sp, #328]
	ldr	w8, [sp, #336]
	ldr	w9, [sp, #332]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #328]
	add	w8, w8, w9
	str	w8, [sp, #116]
	b	LBB1_4506
LBB1_4413:
	ldr	w9, [sp, #100]
	cbnz	w9, LBB1_4415
; %bb.4414:
	ldr	w9, [sp, #76]
	add	w9, w9, #1
	str	w9, [sp, #76]
	b	LBB1_4416
LBB1_4415:
	ldr	w9, [sp, #88]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #88]
LBB1_4416:
	ldr	w9, [sp, #88]
	ldr	w10, [sp, #76]
	neg	w10, w10
	str	w9, [sp, #324]
	str	w10, [sp, #320]
	add	x9, sp, #88
	str	x9, [x8, #120]
	ldr	w9, [sp, #320]
	cbnz	w9, LBB1_4418
; %bb.4417:
	ldr	w9, [sp, #324]
	str	w9, [sp, #308]
	b	LBB1_4422
LBB1_4418:
	ldr	w9, [sp, #320]
	cmp	w9, #32
	b.ge	LBB1_4420
; %bb.4419:
	ldr	w9, [sp, #324]
	ldr	w10, [sp, #320]
	lsr	w9, w9, w10
	ldr	w10, [sp, #324]
	ldr	w11, [sp, #320]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #308]
	b	LBB1_4421
LBB1_4420:
	ldr	w9, [sp, #324]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #308]
LBB1_4421:
	b	LBB1_4422
LBB1_4422:                              ; %shift32RightJamming.exit3
	ldr	w9, [sp, #308]
	ldr	x10, [x8, #120]
	str	w9, [x10]
	ldr	w9, [sp, #84]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #84]
LBB1_4423:
	ldr	w9, [sp, #84]
	ldr	w10, [sp, #88]
	sub	w9, w9, w10
	str	w9, [sp, #80]
	ldr	w9, [sp, #96]
	str	w9, [sp, #92]
	ldr	w9, [sp, #104]
	eor	w9, w9, #0x1
	str	w9, [sp, #104]
	b	LBB1_4464
LBB1_4424:
	ldr	w8, [sp, #88]
	cbz	w8, LBB1_4452
; %bb.4425:
	ldr	w8, [sp, #112]
	ldr	w9, [sp, #108]
	str	w8, [sp, #280]
	str	w9, [sp, #276]
	ldr	w8, [sp, #280]
	str	w8, [sp, #304]
	ldr	w8, [sp, #304]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #272]
	ldr	w8, [sp, #280]
	str	w8, [sp, #300]
	ldr	w8, [sp, #300]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4427
; %bb.4426:
	ldr	w8, [sp, #300]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4427:                              ; %float32_is_signaling_nan.exit2
	and	w8, w8, #0x1
	str	w8, [sp, #268]
	ldr	w8, [sp, #276]
	str	w8, [sp, #296]
	ldr	w8, [sp, #296]
	mov	w9, #-16777216                  ; =0xff000000
	cmp	w9, w8, lsl #1
	cset	w8, lo
	and	w8, w8, #0x1
	str	w8, [sp, #264]
	ldr	w8, [sp, #276]
	str	w8, [sp, #292]
	ldr	w8, [sp, #292]
	lsr	w8, w8, #22
	and	w8, w8, #0x1ff
	cmp	w8, #510
	mov	w8, #0                          ; =0x0
	b.ne	LBB1_4429
; %bb.4428:
	ldr	w8, [sp, #292]
	and	w8, w8, #0x3fffff
	cmp	w8, #0
	cset	w8, ne
LBB1_4429:                              ; %float32_is_signaling_nan.exit
	and	w8, w8, #0x1
	str	w8, [sp, #260]
	ldr	w8, [sp, #280]
	orr	w8, w8, #0x400000
	str	w8, [sp, #280]
	ldr	w8, [sp, #276]
	orr	w8, w8, #0x400000
	str	w8, [sp, #276]
	ldr	w8, [sp, #268]
	ldr	w9, [sp, #260]
	orr	w8, w8, w9
	cbz	w8, LBB1_4431
; %bb.4430:
	mov	w8, #16                         ; =0x10
	str	w8, [sp, #288]
	ldr	w8, [sp, #288]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_4431:
	ldr	w8, [sp, #268]
	cbz	w8, LBB1_4438
; %bb.4432:
	ldr	w8, [sp, #260]
	cbz	w8, LBB1_4434
; %bb.4433:
	b	LBB1_4442
LBB1_4434:
	ldr	w8, [sp, #264]
	cbz	w8, LBB1_4436
; %bb.4435:
	ldr	w8, [sp, #276]
	b	LBB1_4437
LBB1_4436:
	ldr	w8, [sp, #280]
LBB1_4437:
	str	w8, [sp, #284]
	b	LBB1_4451
LBB1_4438:
	ldr	w8, [sp, #272]
	cbz	w8, LBB1_4450
; %bb.4439:
	ldr	w8, [sp, #260]
	ldr	w9, [sp, #264]
	cmp	w9, #0
	cset	w9, ne
	eor	w9, w9, #0x1
	and	w9, w9, #0x1
	orr	w8, w8, w9
	cbz	w8, LBB1_4441
; %bb.4440:
	ldr	w8, [sp, #280]
	str	w8, [sp, #284]
	b	LBB1_4451
LBB1_4441:
	b	LBB1_4442
LBB1_4442:
	ldr	w8, [sp, #280]
	lsl	w8, w8, #1
	ldr	w9, [sp, #276]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4444
; %bb.4443:
	ldr	w8, [sp, #276]
	str	w8, [sp, #284]
	b	LBB1_4451
LBB1_4444:
	ldr	w8, [sp, #276]
	lsl	w8, w8, #1
	ldr	w9, [sp, #280]
	cmp	w8, w9, lsl #1
	b.hs	LBB1_4446
; %bb.4445:
	ldr	w8, [sp, #280]
	str	w8, [sp, #284]
	b	LBB1_4451
LBB1_4446:
	ldr	w8, [sp, #280]
	ldr	w9, [sp, #276]
	cmp	w8, w9
	b.hs	LBB1_4448
; %bb.4447:
	ldr	w8, [sp, #280]
	b	LBB1_4449
LBB1_4448:
	ldr	w8, [sp, #276]
LBB1_4449:
	str	w8, [sp, #284]
	b	LBB1_4451
LBB1_4450:
	ldr	w8, [sp, #276]
	str	w8, [sp, #284]
LBB1_4451:                              ; %propagateFloat32NaN.exit
	ldr	w8, [sp, #284]
	str	w8, [sp, #116]
	b	LBB1_4506
LBB1_4452:
	ldr	w8, [sp, #112]
	str	w8, [sp, #116]
	b	LBB1_4506
LBB1_4453:
	ldr	w9, [sp, #96]
	cbnz	w9, LBB1_4455
; %bb.4454:
	ldr	w9, [sp, #76]
	sub	w9, w9, #1
	str	w9, [sp, #76]
	b	LBB1_4456
LBB1_4455:
	ldr	w9, [sp, #84]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #84]
LBB1_4456:
	ldr	w9, [sp, #84]
	ldr	w10, [sp, #76]
	str	w9, [sp, #256]
	str	w10, [sp, #252]
	add	x9, sp, #84
	str	x9, [x8, #48]
	ldr	w9, [sp, #252]
	cbnz	w9, LBB1_4458
; %bb.4457:
	ldr	w9, [sp, #256]
	str	w9, [sp, #236]
	b	LBB1_4462
LBB1_4458:
	ldr	w9, [sp, #252]
	cmp	w9, #32
	b.ge	LBB1_4460
; %bb.4459:
	ldr	w9, [sp, #256]
	ldr	w10, [sp, #252]
	lsr	w9, w9, w10
	ldr	w10, [sp, #256]
	ldr	w11, [sp, #252]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #236]
	b	LBB1_4461
LBB1_4460:
	ldr	w9, [sp, #256]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #236]
LBB1_4461:
	b	LBB1_4462
LBB1_4462:                              ; %shift32RightJamming.exit1
	ldr	w9, [sp, #236]
	ldr	x10, [x8, #48]
	str	w9, [x10]
	ldr	w9, [sp, #88]
	orr	w9, w9, #0x40000000
	str	w9, [sp, #88]
LBB1_4463:
	ldr	w9, [sp, #88]
	ldr	w10, [sp, #84]
	sub	w9, w9, w10
	str	w9, [sp, #80]
	ldr	w9, [sp, #100]
	str	w9, [sp, #92]
LBB1_4464:
	ldr	w9, [sp, #92]
	sub	w9, w9, #1
	str	w9, [sp, #92]
	ldr	w9, [sp, #104]
	ldr	w10, [sp, #92]
	ldr	w11, [sp, #80]
	str	w9, [sp, #132]
	str	w10, [sp, #128]
	str	w11, [sp, #124]
	ldr	w9, [sp, #124]
	str	w9, [sp, #232]
	str	wzr, [sp, #228]
	ldr	w9, [sp, #232]
	cmp	w9, #16, lsl #12                ; =65536
	b.hs	LBB1_4466
; %bb.4465:
	ldr	w9, [sp, #228]
	add	w9, w9, #16
	str	w9, [sp, #228]
	ldr	w9, [sp, #232]
	lsl	w9, w9, #16
	str	w9, [sp, #232]
LBB1_4466:
	ldr	w9, [sp, #232]
	mov	w10, #16777216                  ; =0x1000000
	cmp	w9, w10
	b.hs	LBB1_4468
; %bb.4467:
	ldr	w9, [sp, #228]
	add	w9, w9, #8
	str	w9, [sp, #228]
	ldr	w9, [sp, #232]
	lsl	w9, w9, #8
	str	w9, [sp, #232]
LBB1_4468:                              ; %countLeadingZeros32.exit
	ldr	w9, [sp, #232]
	lsr	w9, w9, #24
	ubfx	x9, x9, #0, #32
	adrp	x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGE
	add	x10, x10, l_movlite_inline_countLeadingZeros32.countLeadingZerosHigh@PAGEOFF
	mov	x11, #4                         ; =0x4
	madd	x9, x9, x11, x10
	ldr	w9, [x9]
	ldr	w10, [sp, #228]
	add	w9, w10, w9
	str	w9, [sp, #228]
	ldr	w9, [sp, #228]
	sub	w9, w9, #1
	str	w9, [sp, #120]
	ldr	w9, [sp, #132]
	ldr	w10, [sp, #128]
	ldr	w11, [sp, #120]
	sub	w10, w10, w11
	ldr	w11, [sp, #124]
	ldr	w12, [sp, #120]
	lsl	w11, w11, w12
	str	w9, [sp, #164]
	str	w10, [sp, #160]
	str	w11, [sp, #156]
	adrp	x9, l_movlite_inline_float_rounding_mode@PAGE
	add	x9, x9, l_movlite_inline_float_rounding_mode@PAGEOFF
	ldr	w9, [x9]
	str	w9, [sp, #152]
	ldr	w9, [sp, #152]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	str	w9, [sp, #148]
	mov	w9, #64                         ; =0x40
	str	w9, [sp, #144]
	ldr	w9, [sp, #148]
	cbnz	w9, LBB1_4480
; %bb.4469:
	ldr	w9, [sp, #152]
	cmp	w9, #1
	b.ne	LBB1_4471
; %bb.4470:
	str	wzr, [sp, #144]
	b	LBB1_4479
LBB1_4471:
	mov	w9, #127                        ; =0x7f
	str	w9, [sp, #144]
	ldr	w9, [sp, #164]
	cbz	w9, LBB1_4475
; %bb.4472:
	ldr	w9, [sp, #152]
	cmp	w9, #3
	b.ne	LBB1_4474
; %bb.4473:
	str	wzr, [sp, #144]
LBB1_4474:
	b	LBB1_4478
LBB1_4475:
	ldr	w9, [sp, #152]
	cmp	w9, #2
	b.ne	LBB1_4477
; %bb.4476:
	str	wzr, [sp, #144]
LBB1_4477:
	b	LBB1_4478
LBB1_4478:
	b	LBB1_4479
LBB1_4479:
	b	LBB1_4480
LBB1_4480:
	ldr	w9, [sp, #156]
	and	w9, w9, #0x7f
	str	w9, [sp, #140]
	ldr	w9, [sp, #160]
	uxth	w9, w9
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.gt	LBB1_4500
; %bb.4481:
	ldr	w9, [sp, #160]
	mov	w10, #253                       ; =0xfd
	cmp	w10, w9
	b.lt	LBB1_4484
; %bb.4482:
	ldr	w9, [sp, #160]
	cmp	w9, #253
	b.ne	LBB1_4485
; %bb.4483:
	ldr	w9, [sp, #156]
	ldr	w10, [sp, #144]
	add	w9, w9, w10
	tbz	w9, #31, LBB1_4485
LBB1_4484:
	mov	w8, #5                          ; =0x5
	str	w8, [sp, #224]
	ldr	w8, [sp, #224]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
	ldr	w8, [sp, #164]
	str	w8, [sp, #220]
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #216]
	str	wzr, [sp, #212]
	ldr	w8, [sp, #220]
	ldr	w9, [sp, #216]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #212]
	add	w8, w8, w9
	ldr	w9, [sp, #144]
	cmp	w9, #0
	cset	w9, eq
	and	w9, w9, #0x1
	sub	w8, w8, w9
	str	w8, [sp, #168]
	b	LBB1_4505
LBB1_4485:
	ldr	w9, [sp, #160]
	tbz	w9, #31, LBB1_4499
; %bb.4486:
	adrp	x9, l_movlite_inline_float_detect_tininess@PAGE
	add	x9, x9, l_movlite_inline_float_detect_tininess@PAGEOFF
	ldr	w10, [x9]
	mov	w9, #1                          ; =0x1
	cmp	w10, #1
	b.eq	LBB1_4489
; %bb.4487:
	ldr	w10, [sp, #160]
	mov	w9, #1                          ; =0x1
	cmn	w10, #1
	b.lt	LBB1_4489
; %bb.4488:
	ldr	w9, [sp, #156]
	ldr	w10, [sp, #144]
	add	w9, w9, w10
	mov	w10, #-2147483648               ; =0x80000000
	cmp	w9, w10
	cset	w9, lo
LBB1_4489:
	and	w9, w9, #0x1
	str	w9, [sp, #136]
	ldr	w9, [sp, #156]
	ldr	w10, [sp, #160]
	neg	w10, w10
	str	w9, [sp, #208]
	str	w10, [sp, #204]
	add	x9, sp, #156
	str	x9, [x8]
	ldr	w9, [sp, #204]
	cbnz	w9, LBB1_4491
; %bb.4490:
	ldr	w9, [sp, #208]
	str	w9, [sp, #188]
	b	LBB1_4495
LBB1_4491:
	ldr	w9, [sp, #204]
	cmp	w9, #32
	b.ge	LBB1_4493
; %bb.4492:
	ldr	w9, [sp, #208]
	ldr	w10, [sp, #204]
	lsr	w9, w9, w10
	ldr	w10, [sp, #208]
	ldr	w11, [sp, #204]
	neg	w11, w11
	and	w11, w11, #0x1f
	lsl	w10, w10, w11
	cmp	w10, #0
	cset	w10, ne
	and	w10, w10, #0x1
	orr	w9, w9, w10
	str	w9, [sp, #188]
	b	LBB1_4494
LBB1_4493:
	ldr	w9, [sp, #208]
	cmp	w9, #0
	cset	w9, ne
	and	w9, w9, #0x1
	str	w9, [sp, #188]
LBB1_4494:
	b	LBB1_4495
LBB1_4495:                              ; %shift32RightJamming.exit
	ldr	w9, [sp, #188]
	ldr	x8, [x8]
	str	w9, [x8]
	str	wzr, [sp, #160]
	ldr	w8, [sp, #156]
	and	w8, w8, #0x7f
	str	w8, [sp, #140]
	ldr	w8, [sp, #136]
	cbz	w8, LBB1_4498
; %bb.4496:
	ldr	w8, [sp, #140]
	cbz	w8, LBB1_4498
; %bb.4497:
	mov	w8, #2                          ; =0x2
	str	w8, [sp, #184]
	ldr	w8, [sp, #184]
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w9, [x9]
	orr	w8, w9, w8
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_4498:
	b	LBB1_4499
LBB1_4499:
	b	LBB1_4500
LBB1_4500:
	ldr	w8, [sp, #140]
	cbz	w8, LBB1_4502
; %bb.4501:
	adrp	x8, l_movlite_inline_float_exception_flags@PAGE
	add	x8, x8, l_movlite_inline_float_exception_flags@PAGEOFF
	ldr	w8, [x8]
	orr	w8, w8, #0x1
	adrp	x9, l_movlite_inline_float_exception_flags@PAGE
	add	x9, x9, l_movlite_inline_float_exception_flags@PAGEOFF
	str	w8, [x9]
LBB1_4502:
	ldr	w8, [sp, #156]
	ldr	w9, [sp, #144]
	add	w8, w8, w9
	lsr	w8, w8, #7
	str	w8, [sp, #156]
	ldr	w8, [sp, #140]
	eor	w8, w8, #0x40
	cmp	w8, #0
	cset	w8, eq
	and	w8, w8, #0x1
	ldr	w9, [sp, #148]
	and	w8, w8, w9
	mov	w9, #-1                         ; =0xffffffff
	eor	w8, w8, w9
	ldr	w9, [sp, #156]
	and	w8, w9, w8
	str	w8, [sp, #156]
	ldr	w8, [sp, #156]
	cbnz	w8, LBB1_4504
; %bb.4503:
	str	wzr, [sp, #160]
LBB1_4504:
	ldr	w8, [sp, #164]
	ldr	w9, [sp, #160]
	ldr	w10, [sp, #156]
	str	w8, [sp, #180]
	str	w9, [sp, #176]
	str	w10, [sp, #172]
	ldr	w8, [sp, #180]
	ldr	w9, [sp, #176]
	lsl	w9, w9, #23
	add	w8, w9, w8, lsl #31
	ldr	w9, [sp, #172]
	add	w8, w8, w9
	str	w8, [sp, #168]
LBB1_4505:                              ; %roundAndPackFloat32.exit
	ldr	w8, [sp, #168]
	str	w8, [sp, #116]
LBB1_4506:                              ; %subFloat32Sigs.exit
	ldr	w8, [sp, #116]
	str	w8, [sp, #72]
LBB1_4507:                              ; %float32_add.exit
	ldr	w8, [sp, #72]
	fmov	s0, w8
	str	s0, [sp, #12]
	ldr	s0, [sp, #12]
	add	sp, sp, #3, lsl #12             ; =12288
	add	sp, sp, #2288
	ldp	x28, x27, [sp], #16             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"sin(%.4f): %.4f\n"

	.section	__DATA,__data
	.p2align	4, 0x0                          ; @arm_lite_block_table_main
l_arm_lite_block_table_main:
	.quad	_main
	.quad	Ltmp0
	.quad	Ltmp1
	.quad	Ltmp2
	.quad	Ltmp3

	.p2align	3, 0x0                          ; @arm_lite_block_table_sin
l_arm_lite_block_table_sin:
	.quad	_sin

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
